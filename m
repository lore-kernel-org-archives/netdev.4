Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286699;
	b=pIwODQl5C8BQC2FQ+X6iQREk7JGqCqmPr7Hd5D2yHy0SsHmsElQ+DyX/C29QreVgKiOT
	 5ynN1ZdTBSDRRoPbnIvRvdoaoEvagxTaLFGWqmU/S5vEc2D0dEJhTdN1iqAu6dq5Ggo2m
	 LqXMfrfpFDLUVKl4kRfzbO5slz7iRCeFs5MTEsjfFz8GIvPo29IwDN253lwt8F+1hk2lD
	 P9m3/z+tMQ01jhtxNbleTK/GfHGBsiJRVzhJ1sFezBfeTlcj0OBlKSjiqRa1SKYfNoAZw
	 V3w+gtNMNKgOcHcx9NjGW6low96JUUbB+l4Aspkg3k4ge4mzV3hBSqHvUFlGxovi14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286699;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=hW9ScWG3htgTtUzwO92U/ECHhVI1qeOxsqFr0hXWqeU=;
	b=D9xYLN+cQ8LMJZ4iEZlLfuB9wqVxmzKyJ2ZwfOcPhK7rQlpnMeaLfN3OJaJWUJD9dppv
	 gRL+IpcYpfVv/ZkJFjFPwmSDLnqeUPkDwigBkSpJ+drrXbEFEuj6SNuiK887252yf7oCA
	 bfob/OrRqgynHUdfGoyE8wXCmXkvHB8bfGjJ9E1Rt9UVBGjFkrixa0ZC2KtSMYdo0zgzU
	 3ao1u8GsJyyZJXQQiK4aWaD8Lhm4DaFZ6G0rXdyJ+DdnRkVK2Hh6vtsKdFHKWGSoFgW+7
	 XfJbrf9DU4Uw1g0+v5h65Wp+MqmH5Aj7r3fLhx45WOMKUQkduupoVXIx/YuxJqtQYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NBh6X5zY;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE3D606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 22:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NBh6X5zY
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so7414a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:18:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286698; x=1797891498;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hW9ScWG3htgTtUzwO92U/ECHhVI1qeOxsqFr0hXWqeU=;
        b=b6f2/csTibXyXXFK/aAHJJXrLgIREOf7SR0ZTeLdgJTNe04tpmU4lWVKPPjMMzpmhY
         8bmMm8rNb7bOvwLY3Y2AlXHtsv4Ky92pxh/bjYIhdl8YMVh8GSI8vUHmeSgEia/Io0H1
         MJCKYIGcPeGKLW92iGJIStxbzQCwk9n552+PtDtbAQrIYvAI5SeQt18xFHML56PMpeIc
         D7n6ODyK/T2VchPZ/OXwjHJGmzxUTsP+FpK2wDFwaatFp3/UaqQ8lFz+TA8uiQWpCVmp
         SlZKAu668vbzYUF4oFWweVOwCU3Cmgsh6DN5KsyK5EDL2JPzSDcE21FOzg33KWn+nxtC
         bV2w==
X-Gm-Message-State: AB4q+uFR9D/do8pj/aFkaOS1lz75KJC3c+NGR2yKtnC+3rDTq0FG5bRH
	qZtRCDZ4k4gOTb7vlyVf9l6XH2jG+OXqPi7cJSRps5vW+up4tTuugMjdvS9AEPTcW3mydoSaT0r
	+6WFiaD+dmfquxVCu4YgodAmniyssl2sczhaTFtTUSe0VAeq3S0yYiM3nLXYPxX0nE4WkX2CxV3
	8KFEmmgbsNSw3qg4ifuogWIwCdViJQnKHtfMJTlsqVSFLCPIvzBPtXqg0qjzNfge/o/RW9t7/W0
	s9bXRwzfQz6MJcS
X-Gm-Gg: AZFdTZeZytBgC2YuBDm8QO3G4vSXIEW9nuvNdjXzGxfM8Ta5f8+l3tDzLbraJiUnhtn
	hHD0zCp7CXEfrXp50eOUz0X/khEuVakZ5bWkUo53+vwrAHE9tF5D6B3lKzceCL9346+GN3cIYrJ
	Ccl9tw2Xd9yr+vBYHbRQ6USmxUqZVr3jC7uDiK27+FJbzMn9VO6XLG11wtla3dHiq9F42rbVYrs
	fsNR0i6ToDQ7eTT44f3BkorrhIcAjctcrSgFjYZzxBH39fgzeEYsP0C2QYTqrqyFCBwIzfggDFG
	lpyVihB6Q2mAYJTg4UYPd8Z7FPyqh+vCg69zWr7osNUnypWxHfF5XV6bOsDZQVd63z4A+6i+1R6
	ZQAXuTMIfDR7pu07IzWlqv+1OcEJnEoZTnzneTVcUin39F7cn71lcnTS6tC6ItGwjOGIFIvUMjr
	HgaCawcZatres4ZakavYOrjt6bTwxRg1ldxHtW7Q==
X-Received: by 2002:a17:90a:c42:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b931cdd7c4mr91331a91.19.1797286698074;
        Mon, 14 Dec 2026 14:18:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc477501sm3054987a91.4.2026.12.14.14.18.16
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Mon, 14 Dec 2026 14:18:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55bb7f70b06so7966531cf.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797286695; x=1797891495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hW9ScWG3htgTtUzwO92U/ECHhVI1qeOxsqFr0hXWqeU=;
        b=NBh6X5zYoEUQNcK8gjrV2o/gVn97Ewe9AMfJOuYXEmQpcFO5XxL0h4zT8HfBlSSGAr
         OpIKhxzWQqD5Rynn4JebfPxFi/fU6iNee6pk+hyD2E5SPWFxKSVdnf43WNPEfBFh1YPI
         mS4ETBOCK0X2tTmVDsMt1O7TWDTn5NIkTPlUQ=
X-Received: by 2002:ac8:5fc2:0:b0:535:22e8:2fd3 with SMTP id d75a77b69052e-5602fff3055mr8012241cf.10.1797286695433;
        Mon, 14 Dec 2026 14:18:15 -0800 (PST)
X-Received: by 2002:ac8:5fc2:0:b0:535:22e8:2fd3 with SMTP id d75a77b69052e-5602fff3055mr8011941cf.10.1797286694953;
        Mon, 14 Dec 2026 14:18:14 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235d62d8sm2170386d6.14.2026.12.14.14.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:18:14 -0800 (PST)
Message-ID: <6cf59ea8-bbdb-4de5-8edb-c0db31346ed8@broadcom.com>
Date: Mon, 14 Dec 2026 14:18:11 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 4/5] net: phy: broadcom: Restore PTP
 timestamping config on PHY init
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc
References: <20261207194640.1454021-5-florian.fainelli@broadcom.com>
 <179693206044.3148.10928766594460034692@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <179693206044.3148.10928766594460034692@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/10/26 11:47, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 3 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] net: phy: broadcom: OOB priv->ptp deref via
>    bcm_ptp_restore_hwtstamp()

Agreed. bcm54616s_probe() stores a struct bcm54616s_phy_priv in 
phydev->priv, but the BCM54616S entry uses shared callbacks that expect 
struct bcm54xx_phy_priv (stats, ptp). v4 adds a patch ahead of this one 
that moves mode_1000bx_en into struct bcm54xx_phy_priv and has 
bcm54616s_probe() go through bcm54xx_phy_probe().

> - [Medium] bcm_ptp_restore_hwtstamp() rewrites only TX_EVENT_MODE,
>    RX_EVENT_MODE, SLICE_CTRL and TX_TS_CAPTURE.

Agreed. bcm54210e_cable_test_reset() now calls bcm54xx_ptp_stop() before 
the soft reset, as suspend does, so priv->nse_ctrl, pin_active and the 
workers match the hardware's reset state. The EXTTS/PEROUT outputs must 
be re-enabled by userspace afterwards, same as after a suspend/resume.


> - [Medium] bcm_ptp_restore_hwtstamp() reads priv->hwts_rx and
>    priv->tx_type and, through bcm_ptp_hwtstamp_program(), writes…

Agreed. Both now take priv->mutex around the cached state update and the 
register programming. The ptp_cancel_worker_sync() in 
bcm_ptp_hwtstamp_set() stays outside of it, since the aux worker takes 
the same mutex.

> - [Medium] net: phy: broadcom: bcm_ptp_restore_hwtstamp() fails to purge
>    priv->tx_queue

Agreed. The reset drops the pending captures, so 
bcm_ptp_restore_hwtstamp() now purges tx_queue before reprogramming.

> - [Low] The commit message presents this patch as groundwork for the
>    upcoming BCM54210E cable-test recovery.

Agreed, the commit message now mentions the resume case and carries a 
Fixes: tag.
-- 
Florian
