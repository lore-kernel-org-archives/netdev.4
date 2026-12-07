Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671601;
	b=IwnYzsMWnCgBYmppRWJmhCIrti3eUaSNy8+muhXoKlahQuhVcYgSUNMVncny7DGK4ml1
	 39fLmjgwuRClDvf87UGiqWIwHAwYWRJPvDtzD7xaEUxD8Cq/1RF87TtizgPr7eDRJBymZ
	 u+M9yM+DyocZoeYNjoJo1FPRkslYjqVS+iZdiTWNtkERjCZIF+bKMtvYWPl9VAY00ThsS
	 A4A0DrFOr+ECAkSDg30lvPGW5rwj+H3RvIgn3Y54WfL28Sr5K+eNana67I5jvYImLqDB1
	 TjbVecWzO4x5D6I2naLyLEF9FodUg7RSRfq6lJ38m1tepFBAeQ39QvXCjREA2urXDfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671601;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Dp5lKPZwousAyTJkXunesimHOKkAmHRj9qnLuHX2nSk=;
	b=RCnGEAMc0ueOAsFROHoj5I+Ezk+XSdhxoCfpk+DenByAWslJ2QRI27lEgVzVPHhpTp8w
	 2g5s6eEvYvOvp/9Crcd1dgARF7wbXofsjxZmb7hYzWNket5FT12X9sZoalQZyYjbkI65c
	 rKQ4VYiGwNpAx8q4nBaavG1fQTMje7zvOnyRgY8XyxpfEaXHk8KCJatruYHG3HRHeAmeN
	 hB5Bsvtk0CBPP/UVq9vQTgj+RclBOMlkecZD687AjAwWeNHHnQjpDwqQ2QCb1NhZ7eIz3
	 Zri4QNNyASurlcULXuzEdPSWMGvyGoRGEWBofgeH0U86l8wGzARSCNgFwYDFr/k99fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J3yyqL9t;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B802C606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B802C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J3yyqL9t
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso1980891a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:26:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671600; x=1797276400;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Dp5lKPZwousAyTJkXunesimHOKkAmHRj9qnLuHX2nSk=;
        b=mbAMe2gy5gSCdagO84nNOakez+aFz2L/C/W9r/8LQ3E07bFJ8VZd0Plta0H1TNZs1o
         euHBsAhJBvD49h26hgdvpRREXwvKTzcrlg3EizDcnID3GW+aVpw60/VNcXRvkciO6W4Q
         3EANjz3OYw2AlxLAuGq9fHJ3z8BHBnG7ddQIPEFTfWWb4+Szw8aPWa47r0/HcqSmj0VT
         eb0qfctXnMnPyT+WP3ZOrpzuaCHCH3NIcLnNMI6MCD8RJSOWgICyeodw0utHXtsMEpho
         hu+/WH5uc5g8y2XMFsTNDCXJErJnChqYJlaMKENd2rpvHUNNmopiHY1QDmqMjoFRsP7A
         lFPQ==
X-Gm-Message-State: AB4q+uHU0gDRwAn0TSyr3MLr3zCi4jfGsXm0G5Yj8NeIjTRqi/9eenVJ
	nIc/+o0Wx60ccGIV1Qn1j+yNnlgt1nyx7hPPbVxj5/E3PY/s/3YlWCoogJLVy3yE58abSKLd8AE
	Wx0H1Di2GpWpNJzluZFi5pPe/UVBZb5ulwP3yycuuDhJlMgM9mp4nYG7gI+//a3cMP5FkaLT0EC
	8KMldmNzmclBsC7EsCR3QMvBHL5U7tnDJBzpQRjYgglf1Khc/fhj8HoOu6ft0+/ow7MqdB/QT1J
	DGVtTVa3/oHGf/6
X-Gm-Gg: AZFdTZfb6LggBwWKh9cgx84mqXjWieyn5pPen8vZQgFmq7f1YhLTQxHVwAvE2K9JvqF
	fqYWV+GbUbmQ89VlKIQgbHiySjH9eF9E7EoRb0/3Kb6XBhssoA4q9DrjziK2P7JR2fSsOTAr4mu
	xc4QO1/JasCtp8STUbTYcF1dk87k/d/sooqUWFf3gadJ39Xyy9Gvhx9tMdDWjall8vhg1JdN9Bx
	/Ui4zF5qiM+g8xAUHGIKfIf2oMI+C/o3vHK7iXdkyka+/hSQT0Ka+45giScVCEwvhIMsHvbfd8A
	92gLKk6GAgJQnUiQw//0uii/ogWKM8gpUWVaiq8zwOEgGQBWgbLt7ApLSEgctYcaXhCPxMLyooU
	ysvRUoUTBmR2KNKZWnjS38ri4Qx1rCZZ4K5f/HU5kKoz17LkwYOb1ZsZKKTAvlcddsac1RHx3mf
	0NAIA056BMvHY8TUkywGWG7BEIaN1sXGXhiIxFFGaZ
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr9994552a91.40.1796671599941;
        Mon, 07 Dec 2026 11:26:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e713427sm40430a91.3.2026.12.07.11.26.39
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:26:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d9a3a6edso76359726d6.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796671599; x=1797276399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dp5lKPZwousAyTJkXunesimHOKkAmHRj9qnLuHX2nSk=;
        b=J3yyqL9tM+udrHUipV27iippiTzM+qnVJk1yE3eqW36NspEy5B3FwcoJMkYD+n1cp1
         0mJ1sLzFZ8iwW7JOF69Kz68gj/RPi/IWTg0YjKYXoW+T8m+CadGgwiYTFGzpoJUrCnsx
         OF0+KBjtghqdjxx6BChLfQEaZh/t+O3qrZr2k=
X-Received: by 2002:a05:6214:d0c:b0:921:161a:b17e with SMTP id 6a1803df08f44-921e23b7d52mr176764136d6.3.1796671598660;
        Mon, 07 Dec 2026 11:26:38 -0800 (PST)
X-Received: by 2002:a05:6214:d0c:b0:921:161a:b17e with SMTP id 6a1803df08f44-921e23b7d52mr176763696d6.3.1796671598117;
        Mon, 07 Dec 2026 11:26:38 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e439sm96929116d6.22.2026.12.07.11.26.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:26:37 -0800 (PST)
Message-ID: <476d3927-e1c0-4cac-b4c6-f3e0693970b3@broadcom.com>
Date: Mon, 7 Dec 2026 11:26:35 -0800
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
Subject: Re: [PATCH net-next v2 3/4] net: phy: broadcom: Wire-up cable tests
 for BCM54210E
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
References: <20261204233633.3790143-4-florian.fainelli@broadcom.com>
 <179651565536.3148.15517909109675965375@kernel.org>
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
In-Reply-To: <179651565536.3148.15517909109675965375@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 16:07, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] On BCM53573 boards, one successful cable test on a BCM54210E
>    silently drops the forced-master setting.

Yes. _bcm_phy_cable_test_start() writes 0 to MII_CTRL1000 and nothing 
re-applied PHY_BRCM_EN_MASTER_MODE on the completion path, and 
genphy_config_aneg() does not restore it since the request comes from 
dev_flags. In v3 the master mode setup is factored out of 
bcm54210e_config_init() into bcm54210e_apply_master_mode(), which is now 
also called after a completed cable test and when 
bcm_phy_cable_test_start() fails after having cleared the register. The 
abort path is covered by phy_init_hw() re-running config_init(). The 
commit message describes this.

pw-bot: cr
-- 
Florian
