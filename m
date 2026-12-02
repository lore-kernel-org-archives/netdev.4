Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239072;
	b=YujP6kyvqemNDKcZpxqKbhzEiriMTxCfYEh8p/YYOTELdwyATAKEJxSYUKH8E68xzJ2a
	 j6DSzb9mW9I/jo9nZxT2Q4PJUzXMcAd0UDSRyBlIKl7YS33c2JBvqaoC5ZwaiRHhs/Ltq
	 lw8c+1xNa6EhE8h1d+lEB7RG/yX/btM2FUypvTGdq89Bw07qLzaat3fHivDN2QgBgjfcP
	 CtHh1rHUCilwHarHZ40a1I+nyFi+c1wWWHKu3d8Bl/bZOZfjrhlOfvs1NUaAsY8aJ0HMg
	 aqT87+yl4gfZJmZpBkOCQ/wLkZJ2mRLLG1JoQGv2aam+8+g68vkbsH6/95D6hAWQFzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239072;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=vnig8L4+YxMZInEbmaQUfJ/j1s41m1/Vn08AXe31s1E=;
	b=pygx0oxfNm82bZaR9isBVJbB/deU51cllJvTIDqztcEagvEfD63utsD2efM0vbQ5BKrr
	 sE0qiM5Sm9OYTVv4j+NKl2ohP4USRfUOKStW2AnReReHB+whCjSb62fiWQNH16jPvadSw
	 FurHF+hk5rKjMNR5u4ZDiaBZGEx8TVTo/EKCJWCjHMkfKNqao9bXF1GUQUMLu+ec1HHW5
	 7RSQ290XBaQwV5ZfCQTA1ZuYoERDTJCQPs3IwWeJ3D8oXY3jQXCmVySIbpcyvdfnbt8p1
	 n0ZJUbxV6Rxh3qghg/qyf+xoXVag7rHn98Lk1Bnha2cprj6bej/84rfR/e3+Gb/FrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CdzBDAQE;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D97606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 19:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D97606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CdzBDAQE
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so2637289a91.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:17:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239071; x=1796843871;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vnig8L4+YxMZInEbmaQUfJ/j1s41m1/Vn08AXe31s1E=;
        b=OUhoOAxZ2zMltN1JRs+agX1TX3sODLI8eiFFLy7z4SqRqYixut0gjR8dpih+q51EHG
         gMUS882egrMEmcqiZvPmShNVsJ6f3Kd7FSo0AnD3qlp6un162Bdzidgu7JpLB5XdtOX8
         m8NesbithvSxR7CvFwZyLShbaUkYrZ/N51FDxZoJ0aidczuCPyn5ALbAJVfIOen6xuZO
         3ohpnkGG+i/bplVVDajCV5OlhT/dGsHc/p3jDx07diRmZ60dnytF3G/IiQsoR03nvvO0
         VVgzh0gr3mEDCYJ3OGIHbucqfgYkYHWx2LgIRD/zGSBcwVYGHCBXG+4LIfqmzCVCQDCu
         3jQQ==
X-Forwarded-Encrypted: i=1; AL+hErFYi4z/N45pmDYLWt7WLfxU3C8xeA+AMjMwYykmJEGc/3kQLh1ofWZYmpsKbhW5rppA1K/3EBg=@vger.kernel.org
X-Gm-Message-State: APuU4Z99rCMs2MnTF2t0KxN7K7O5CYV7Ua5Pk6H1VsTHf0GQtcF1M6wb
	o1WwX9J+YCtWt1KRwAkmHPXsYJg5lQs6XzoTGm4X+9IGvVNX+9cEt9jdFUUIXBsahBYHNriSHKQ
	dL9CBIFQQ5aOArk9Slf7M22+RZTmxuzx27coBmsAvOy3dFi1BYO7GzvbwWHVTX5IO4RKTxgZIj2
	bV4V+GD5P/xpC9D8ceY6p2rdmJrBllrPd0P/B7vUbXsOuoT9x3vwEv0l2WFsVJID1A9miunoz0m
	1Ot/VugvA996f38
X-Gm-Gg: AZFdTZdaNLmPdPcI7tyRkE4f+JuWwamCZIbAGZgaAzrYQDHRalqwGidmn6lPZOM7rkR
	cMN7rJitVWLKEZ48F2PrYVyimKo2hl42bINmbYrNUZsMXyOJY1V+3xPklRnoJ8dugCTzp04Z5F7
	PfvWr4pJ8WN0dPHYrdU3ZqMPjWA/I13V//drztZ5SB4PkHB9emofsjeXjNR23aWWUiIW20AXM5r
	ys88ohp9U+FlK4ChI2+UkwzAOgvkBPWtaEW6nbNk8K1IWEMtawUALlfh/5gV+kw1NVwhSm2E1m3
	4xfui7s+VY038x0YhbxHuGP+uDZJkWqK32f3W3A9r3SWfHZmwrZWWtGarzeUBaZnF0TDBe2Sq+R
	dnFFGuRoJDXgCW8AggtFvDLbpGvlpyN7sSg51CH/VwTc1cUR2ryXcrc+IROFUyz0jrJqNWlYdvz
	tzHanYAiaCdTAzxN765ghfxWJE+FL+lFftzq1QQj+9er4=
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b532db0508mr21250537a91.53.1796239071163;
        Wed, 02 Dec 2026 11:17:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffad038sm11618848a91.3.2026.12.02.11.17.49
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:17:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so2578009685a.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796239069; x=1796843869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnig8L4+YxMZInEbmaQUfJ/j1s41m1/Vn08AXe31s1E=;
        b=CdzBDAQEDhh8SOxDtBzlKvir7I08T7GGFwbJqTeILwSeY2PYK2xpHFuW7KPBz8Pecv
         YeYrnjgw57IdqFdqSDE534gLNaGbfpEbkBNshLPXixtz+fk/yrbRIcLW4K6d6mPDSkp0
         Oh2kMLGguVxTMvaGOGB4zh0QzVpPdhd/uGV4I=
X-Forwarded-Encrypted: i=1; AL+hErGHwtuJityg1zEqJWl9P56Udbi5jbcdrGqNs3+CFiboJCEwdLnXtALAKzTiWUzTah985qFwGl0=@vger.kernel.org
X-Received: by 2002:a05:620a:198f:b0:949:5cb8:6be5 with SMTP id af79cd13be357-949bab27551mr7904356085a.76.1796239068829;
        Wed, 02 Dec 2026 11:17:48 -0800 (PST)
X-Received: by 2002:a05:620a:198f:b0:949:5cb8:6be5 with SMTP id af79cd13be357-949bab27551mr7904349985a.76.1796239068319;
        Wed, 02 Dec 2026 11:17:48 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3161670585a.11.2026.12.02.11.17.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:17:47 -0800 (PST)
Message-ID: <083b3df2-c589-4109-95e9-7ebd9408b009@broadcom.com>
Date: Wed, 2 Dec 2026 11:17:45 -0800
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
Subject: Re: [PATCH net 2/2] net: phy: broadcom: fix one-step P2P timestamping
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Jonathan Lemon <jonathan.lemon@gmail.com>, netdev@vger.kernel.org
References: <cover.1795772837.git.jjc@jclark.com>
 <729e09f62c40ac871cd6aba1a66f78db4706c61b.1795772837.git.jjc@jclark.com>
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
In-Reply-To: <729e09f62c40ac871cd6aba1a66f78db4706c61b.1795772837.git.jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 11/27/26 01:50, James Clark wrote:
> On a Raspberry Pi CM4 and CM5, with one-step P2P, the BCM54210PE PHY
> sends an incorrect Pdelay_Resp: its correctionField does not include
> the time between receiving the Pdelay_Req and sending the Pdelay_Resp.
> This is because the driver sets up the PHY as for two-step. The peer
> then measures a path delay that is tens of microseconds too large.
> 
> With one-step P2P, use mode 1 for Pdelay_Req on receive and for
> Pdelay_Resp on transmit; in this mode the PHY adds the time between the
> two to the correctionField. Also skip the normal processing of an RX
> timestamp for a Pdelay_Req, since in this mode the PHY does not insert
> one. Reject one-step P2P when the filter is HWTSTAMP_FILTER_NONE, since
> that filter turns off the PHY's processing of received messages, which
> would make the correctionField of Pdelay_Resp be incorrect.
> 
> With this patch, on the CM4, the path delay measured with one-step P2P
> is the same as with E2E, over L2 and UDPv4. The PHY keeps the UDP
> checksum of Pdelay_Resp valid over UDPv4 and UDPv6, still captures the
> TX timestamp of Pdelay_Resp, and handles a Pdelay_Req and Pdelay_Resp on
> either side of a second boundary.
> 
> Fixes: 39db6be781cd ("net: phy: broadcom: Add PTP support for some Broadcom PHYs.")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
