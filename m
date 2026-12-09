Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858502;
	b=H87X6X9SGb9P5w11A/zpIAMAe1VPPz1D0YHenSzOR5tdHac3EwOkwg4CmXjJ1QgphJEd
	 IvVY6LVUbePJEzccaNGnPmeD0XvL749xrIst1EiU5aAfgaoRsZDJEa5WOQbs/+pB5Ei4b
	 XT+iinqKjsDgoc8qF4ahKVsv++Gk/UrwJL+ELNg6L+r1C9K2/+yzfm3oJmgoFUMo7VBkp
	 L42l/hb6lbLZlQ5JlCkgLULFaDi16HamIRpuIvJlz6rAnh4yaHrEDraiR5SAM9IhrDIS0
	 /+kRCwa4bXKi4v27TU311FNVhazJgr3FADDo7mxZdt7pTIu3F4JfamxjHNSBBo1Mukg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858502;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=F6XRULmPCTL82075qhk/P0FlUVYqYlvBtyZsw1yy63A=;
	b=tGn0/FDpkvSSfa5qqpZ5KYuqpQbO9xmpE0hWpXL6rPvip6+axtfbmLDLY9dM4bxx/Xnf
	 nIcexFmd+mqx43wZjvxqKv/ryOKAEGBqsZOHrxQxQ4kQjZAgvI8fIs5Ol4nV7P03N6zK3
	 1uyNGhu2uhaDYQvZ0tbzKR7p3pJOj3Lbucu5RVAx/S8NxG91K5naeE5m42LgRhlkC8J5+
	 QoFOSPxFbXUPMM5p152UbL4FVl3tsUgz4jHg7Q7CXDNzTwlk1Q6jdQlYJhC3V/rYuta1l
	 Y3Ys0UByez1vmBlOJDy7rVBYKyXKjGHx8xO58EqzjZyEcE3DZ5nLxTEj7YfNms9X50g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JPtWHYdB;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061A3606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 23:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JPtWHYdB
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so13199a91.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 15:21:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858500; x=1797463300;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F6XRULmPCTL82075qhk/P0FlUVYqYlvBtyZsw1yy63A=;
        b=MjcpEB5kCkIPnmh51TusUfOr/U6/mcQQ6Sj2fYrwJd68q1TVzzui2wYZp5qHf4SE00
         9WigyoAa02XgoBwzvgQCBZ0eHGLsRwYXGXGVjUofq5MvFL5TgDDK704/bumj/plZa5l3
         /KoBY11hcNaZhZd7pbnBPhQKIN7f5muEPUueddcNR6fvmX61za1DWup0FiPos0izjHzB
         jIXCHKij4mAFhLWfsM/f/JWPFYsRfo1/qz3Jl3qF6rXFx/NpsqaJIUklwPQGCl4DvH4Q
         9/S8baf44ZmQaJl/wrGeaWKibMevFvPkCCvI8q+BLBThz5S17PDC3iEaj0ZnN9zVFy94
         33QQ==
X-Forwarded-Encrypted: i=1; AL+hErFq6hk5v8Ub0guEXEYkyTFjx4+ROjefk4vGz5dRe3YtZTNq8nKazCeBlFb16crbs9d/i7cbxVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs0P0wvTN+UR6ZSr7eTTJ6vB/gJxNX1h1FBpEqmfQ5ROZAElFj
	1hLkZDt51y0VrZAv1cuSHJVGtJyW026bfFACv7oGqSIdTcokvgfEVNmqT4Fk2wGrT24k+xjKBBJ
	wGzORZL2oIlElVR5kzvOWuNPFgB+AltoWGuS2cODHXc//9izI4/alVNcOw7HU4gBkFWHkmDElG8
	bGqvjAVJ4+bNe7vkC4Fulxx5/vu6+RkVuhStbWlnwGuhvQJDrSJ3zJDtwSq3LfjDPRk6bgD9AMT
	YfvGEZZnVxjr2Qz
X-Gm-Gg: AZFdTZeEv9uMAR0kj1RuMv9F+XIXdaUHDqLq0C1bD4xR7ohkX6W0ObanFRQHnO0HeKk
	XXUD8MDJP+WQ6rbP3xb7PT5tyU/hJ90JKq/7ef9yZl52KG9ooUoeK8tfXNbWa1bbhFjprSzIUKF
	wB1HDoIrSzYxVIfMejGffhYkyNKv1LoPQOWmns7N+oKmRcZRAxXiXu5h6HUD5VYmTTUM4DlgoOV
	FQUePbEALLKaWqhnABlLbBcbW6NQ9b5tMggAUZP+4WDRPs5wUoxO8rRnmsn/5Kec3QezWj+qInT
	QdkbGLEWrKpAM691PhKzNRT3p/EXsD0UP7VsDJrgCIfGum2JBvn9j9se122FA3ffwwHIWbrIGC9
	z4XsYvmwbX95O54pAMHTKcM4cX3KotrddoY4p71ccdD6bzv1UgNC1XPokUzptpkIN
X-Received: by 2002:a17:90a:c2c8:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b86f3613f5mr4600807a91.18.1796858500397;
        Wed, 09 Dec 2026 15:21:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f5f417esm159722a91.0.2026.12.09.15.21.39
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 15:21:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a934be4c7so2933185a.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 15:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796858499; x=1797463299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6XRULmPCTL82075qhk/P0FlUVYqYlvBtyZsw1yy63A=;
        b=JPtWHYdBT+R7tbW/yoDPDZpht4d6sQMTKugV4LxW5iqJQqnHnWbKWnaXWB45TasnGc
         ceK24WOdjV4oepj2qPliSztlfWc8NwwgfYsyFg7zMX5jfNkbZDG23L/lg+CoBL48nwtb
         +J0w0NH6/LxrO42F6D1LLNYGyMUygq7ix3fjU=
X-Forwarded-Encrypted: i=1; AL+hErHUuW+9H/OrmOdccgD2RPZcGz/36A1eNm7CL1DQwXN6IZcwbNvrPmIcqcfYe2gEzONSy2loIyk=@vger.kernel.org
X-Received: by 2002:a05:620a:5383:20b0:94a:d2a3:8cb5 with SMTP id af79cd13be357-94ad2a38e94mr162370285a.77.1796858498910;
        Wed, 09 Dec 2026 15:21:38 -0800 (PST)
X-Received: by 2002:a05:620a:5383:20b0:94a:d2a3:8cb5 with SMTP id af79cd13be357-94ad2a38e94mr162367885a.77.1796858498491;
        Wed, 09 Dec 2026 15:21:38 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac442d3f5sm295752485a.21.2026.12.09.15.21.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:21:37 -0800 (PST)
Message-ID: <07e1cec5-047c-4348-80f6-b5647620fb94@broadcom.com>
Date: Wed, 9 Dec 2026 15:21:35 -0800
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
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes
 for 2.5G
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
References: <20261209213540.409737-1-wafgo01@gmail.com>
 <20261209213540.409737-5-wafgo01@gmail.com>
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
In-Reply-To: <20261209213540.409737-5-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 13:35, Wadim Mueller wrote:
> The IMP port of BCM53134 is a SerDes. Until now it worked only
> because CFE did set it up. After a switch reset it is in default
> mode and no traffic passes.
> 
> The SerDes is the same block as on Northstar Plus, but it is reached
> through the port 4 MII page and has only one lane. Use the existing
> b53_serdes PCS for it in the MDIO driver and add the 53134 specific
> setup from the vendor driver: set DETECT2P5_CTRL, put the SerDes in
> fiber mode, force 2.5G and restart the PLL sequencer. Check that the
> PLL locks.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---

[snip]

> +	/* The SerDes setup needs to know the chip */
> +	if (b53_switch_detect(dev))
> +		return dev_err_probe(&mdiodev->dev, -EINVAL,
> +				     "failed to detect switch\n");
> +
> +	if (dev->chip_id == BCM53134_DEVICE_ID)
> +		b53_serdes_init(dev, B53_CPU_PORT);

Not a huge fan of running the detection twice, once here, and once again 
in b53_switch_register(), maybe it would be acceptable to move 
b53_serdes_init() to b53_switch_register()?

The rest of the changes LGTM, thanks!
-- 
Florian
