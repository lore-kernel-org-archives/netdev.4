Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682683;
	b=ISzob3imrwIBlu9KHurQvEohdNoPieWkzS2U0pcUNcA7ySE8ahPPN9OKtsgg+4OD0mw2
	 JC1VxD6LR9ePTzW7HgXz8IL9UXlgAnealNMNGk+rA3ZNzhkQQT0PEzgxFNXBLMJR60cH/
	 Cn21iL88ry2dbOCYb2G0H0hUe2gUoLhcMSCNuwoZP6j1a/0zaHKxaWZ/cq5Lvu3IytQM1
	 ioZAqVcBnvIz0Ixm3RSkWQrn2epO1fI/9VAH1ZoJTUFPE5imuFa2TyeI3nDlu3+g3uRcr
	 manz6KIgqkKI8PNIzv15Q5PN4Al8UJ2j+NZ01WvmEXqstmcB3LGZI9s9XXhA4GHaXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682683;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=j/7iH4MAgC6bv8iSJLzFA4F2GLRWNUtI751rPg8KZ9w=;
	b=dmP8ArK4bKgZEqOhmF8atOCC20z5tZiJOc1MAP03rY2d9rV4pXbJFeA6OxrlUT/i2zp3
	 +h70IdW5iHM+OyLTEP0LcFPFGSo163VnhO5KGjizr2yctGmMzqwFZbUlLDQRQQKVsQKF2
	 KHTyW/K9PxkY6olCmY3sMisoNI/ynSmAnroPAeECIHD3aZGJOLh6Xz0dJm/UDsoRRYFgt
	 /E1mq/mwiICQ3tXvJzUFUMSiRJ9IgAcRA9g70ooCvRZdsY+dVYXWs6sYEeCTAqxtL+oUt
	 hzhyPbUbWhKNdUAWWeaqgl2fPonqcevN1fgEbWfb6JQ1Wif3Z2suKN+Gq6yV+so3tAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Qez3Gpv5;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EE4606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Qez3Gpv5
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1633224a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:31:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682681; x=1797287481;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j/7iH4MAgC6bv8iSJLzFA4F2GLRWNUtI751rPg8KZ9w=;
        b=Uc9hTZPqPLkAXzO4j3iV6sI7AMBOJCVzBqrDAieQW3N3qG5uLCjRI3aFxeze9X1sgn
         QDrdW7b5/s1Q6kKFGgNKrU8iQdCVfur84sAfEw/Z8M+4F1julDwBo6vaC83z13E2w5EG
         PXypMCA1d5+sylh4AhIG2q3TpqFG59wXcyZ9Y2Xm2eQHb1x7OyFllg0C6ZUBrmHdnGvq
         G5awTgdEQjdhQVa8oMOZ7n5z8ob65qy2PDiNfXmxZ+c6wEWn/E4vb0PjqeB1BsS71BAD
         HNNypuFfyYRHIp3GyFdCapfJAtl9VLd0tjueoTuRlLZJsKItSGDaTzMR3j1iNSCeh5P0
         SK7A==
X-Forwarded-Encrypted: i=1; AL+hErEoAZillN94o7UsICzXhhL1QfiUgI2lsfv6pUm3sa3pzKgQeuf0JcoloAtKwRQLXmh2sgppl70=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPjBaQ41O78pisdYqr3ksqXFovUzMlLZ//Laswi0y6lWXrKwhz
	bFH//dlrpzC55byNnvosEQIaR5myJEakmWe9WV1q7gdiklJacKHgvC3i4E0Nb0WLKGOxD7lgHzE
	ngH+sqK+Mu03u5qsuSivHWkRPnYxRe5Z0wVV16+3+uG1oG1tWaDA4yzSZdQ1N+awYih+6buv1/L
	4CMdqiUAdsYqJxABc6u8Q1f2C9uYmym0Szq8QNYPSAMHOP/yUrQPS4lzeCPSsBXCL9RQv8afZoI
	Nrcdv5zWhSOMxtq
X-Gm-Gg: AZFdTZeOyrYfi6JvIRGYffeFJ3HW0djne4N/StirdPoECqkQ8V7BvK3JOkyueHdO0is
	sBmoGekeWIeA6uIoSj3vWzw/7LXSsw331QCPYuPoeBz/xUl7EGSNlNIzgwj2P2ZdKzMVzy4hnBJ
	UmIV9+lmO9ZtpdcO4qVKzjnq2YsDTMPpjZT3QSpxQrRK2PnfOMrCCnShfDHHxd0epvIdnuOmbg3
	bFkO+FeU1Qtyr23LdYxqFS1wsVyeXrCfui+Hm2glEvOMPn5P7W/67wjwhRdGugVOXCY3JouAxDP
	D7y7HjooTPTqTmDuamn+ZPYU/wZUHGOj+4NXk6l519W+4Mjg8HqOKrQ4BGWRoYGtBayTjj2pDg0
	elVBz4hO2KD4L6UpF7Tyi3ATMu9i/VRtS+jXDRBh44dsZrhfsIWFemtZi1NO4WpOrUFJc6MNYRK
	AZXwfHVGsOzK75XM0liGHaoW16sNvuyIFR5ZXULJue
X-Received: by 2002:a17:90b:1641:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b5e0603d30mr11230730a91.24.1796682681364;
        Mon, 07 Dec 2026 14:31:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bdc121bsm471566a91.5.2026.12.07.14.31.20
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:31:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so3277999a91.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796682680; x=1797287480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/7iH4MAgC6bv8iSJLzFA4F2GLRWNUtI751rPg8KZ9w=;
        b=Qez3Gpv5Gqv1b5C7k0kasqxfcxTFq0B+hihpe8UIHSDAGoRkkOI3t72/uezErA/RvR
         loJORRVFlBsX0cMdUEZjHK6tdTiuIkMJxL9MZV6NxdHKMMkAtlv2A+pkWTEruQuvzqWQ
         IEoPBtXbU5iFqERE5Zwe94Y9V4YZMDTWhttuw=
X-Forwarded-Encrypted: i=1; AL+hErGntmBcwrm1tDgjNwDlrnCQBqcjb2hRKHHTWSw7f1atN22QFcbaFzCZp9C30/iyymF5QO2dtnU=@vger.kernel.org
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr11004939a91.5.1796682679652;
        Mon, 07 Dec 2026 14:31:19 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr11004909a91.5.1796682679189;
        Mon, 07 Dec 2026 14:31:19 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1609947e3sm696320a12.11.2026.12.07.14.31.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:31:18 -0800 (PST)
Message-ID: <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
Date: Mon, 7 Dec 2026 14:31:17 -0800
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
Subject: Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device
 tree
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-3-wafgo01@gmail.com>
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
In-Reply-To: <20261207221352.64396-3-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/7/26 14:13, Wadim Mueller wrote:
> The reset GPIO is only known on BCM47xx, from NVRAM. Read it from
> "reset-gpios" on all other platforms.
> 
> Use logical values for reset, so DT can give the polarity. The
> BCM47xx GPIO is marked active low to keep its behaviour.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>   drivers/net/dsa/b53/b53_common.c | 6 +++---
>   drivers/net/dsa/b53/b53_priv.h   | 8 ++++++--
>   2 files changed, 9 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c..8db025195218 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1020,15 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
>   {
>   	struct gpio_desc *gpio = dev->reset_gpio;
>   
> -	if (IS_ERR(gpio))
> +	if (IS_ERR_OR_NULL(gpio))
>   		return;
>   
>   	/* Reset sequence: RESET low(50ms)->high(20ms)
>   	 */
> -	gpiod_set_value(gpio, 0);
> +	gpiod_set_value(gpio, 1);

This is a pre-existing thing, but the GPIO could presumably be on a 
sleepable bus so we might need to convert this to 
gpiod_set_value_cansleep().

I was concerned this could introduce a regression on BCM47xx systems but 
those set GPIOF_OUT_INIT_HIGH and using gpiod_toggle_active_low() does 
what we would want.

Since this switch is likely on a MDIO bus, the MDIO core can already 
claim a "reset-gpios" GPIO, can this conflict with your code here?
-- 
Florian
