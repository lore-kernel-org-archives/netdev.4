Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858360;
	b=gBHRvvUXHvPvMeyoFvjyTsYMj1OFfl+LDq1stXNiSZrdCJsLycfABDrV2UQ3j0zDveFN
	 iX504NyxKaWmhhYjIDTmKvRSoYqRAAvmBJKBeK8F48crvO3f5Hu/8K7s6YbiWzEVZoVqg
	 1H1bFEkveLMvGILRNjXO1vETPbWw2Y0VGxwYqFa3aq7dzsJQxoa87+OxdyrdxQdGBwuNk
	 5KWDMkRiBn13zkEZjR9fnjJdOxLhm0wzx/ihYBr+lYh2NAjysQDHl7KeyDh87zWRobF3A
	 3O5pUA1NyeyUh2srsAqrMQC5u+FVeQsLi8JJAG2qUzkZa6OKe6I+W+//g9mxtdy9BnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858360;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
	b=cvy1l4BBQU9RmodLgSRnOoU5LGywynlC35jius+1/gUnLouM1BzEeNZHy9+sLheB5mxl
	 KMySFonSnX2qMzhIscAi3/uHw2V48k+u7hPavwM6kWXz+Dczi2S9SnCkhu/vRTlmR61n4
	 5Y0cRJE32efu6MJRY9aTYqEiujE+RufhtSyz5+EkpMwGBsMkUv4qZ7IGfVkxm3nPRODFS
	 PZfzasTe4/LfqHJpy8TUnhsZaiP+NGx2bu9voCDZeHGGjJvQ7G1MljAjiKKSbv2YSvtFO
	 JBaPPwz3L0eGHlb5q4/JvXNZfcFJeblzBlW7iHfsA/QCrlsD80KwV8OYNsajSZW/t3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IJdar+ql;
	arc=none smtp.remote-ip=209.85.222.226
Received: from mail-qk1-f226.google.com (mail-qk1-f226.google.com [209.85.222.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1920606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 23:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1920606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IJdar+ql
Received: by mail-qk1-f226.google.com with SMTP id af79cd13be357-93f2f2edb19so151338085a.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 15:19:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858358; x=1797463158;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
        b=J5fF+ljkydj5Mz/cX4NFDs6Sh/lCqH6XofjgwaY5d2M61VpP+sZRELWrfvX0s1iP3N
         LH274H1yBX6UUJvbs9+tL9ODMQryvHvQ/f0LBOGMwQCj/8b1OrUnFrsiqsYBkiqysuzO
         hl/IpkUgCCTfnKtgBatU4hg3/fAgUNsPlKx82EExbX1OjiTkeR4vYL5nomRaz/eJz54H
         N4y5lUpJOtHPvDl9+/KGhTYbF4X96A7BOJHNuKlqo6b9c9ut9e0sEtFeH3aNfR+xcIIM
         aFN2jgpk9UAsW8bGkHfaT0ufBftb0uENj5rPnpNN/dwLupK3xxSgobnG5Y6uaRu7sDSB
         35Ew==
X-Forwarded-Encrypted: i=1; AL+hErE4XY36xBX51pufvR2keMhKGuJfTp2cDL1UV5xSpNQdI23k/4Ev9MO5041teZ9SlNGIzdbJaXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IWw3Ul6LifhIju6VB167+ExNCgLZADvTQ3SYdry+JBab+dGnA
	nLcZQyGpYkrLGcyP+tugkTZiab96P8+bN0pFNgmeNR/VuxgSGsThSEa3SDG1LwvVno/kkxQsGwy
	pbrRuzLYsamJWnDG1D9oVkyqsZR7Qn4++ixrhu/OaSnpfdxQEVx43ieCOzeP4CuZCQ3wbNB3qdt
	pKG+WhGqqEUy6MJGe9IZWTEvtODQPs61NcHX43bO6wY3yvQmOg+NUdhAbm9O6Q+4tMP0u2vM0s3
	RlKGnguS47NWgkb
X-Gm-Gg: AZFdTZcui5JtO+DvIwnY0OE+7AbSf7txGr1Lml0Q3F19cRIAlL49tMe3xivP+TQEH1H
	w/I5eDpxPOsAXPZvxRhpMnZqDUhRWKneIXoWZRARq6ozlkwzOhwDJZTyVMbSfRCb7gHIl6fR6ot
	fzDJsCKTQWs/OnB2LvG5DVhotAbft9aYLNtvRR57l6L3se41ISuskbaH5Y0XgQYjUwbBpzUIVBQ
	sPBtdSnSl57WkeirQkqJuC2opQFxA9T/3DHFEWfBAYI8D3ZAVXmg14cVIVLOk1pE0oKvJudN7h+
	7S8b18OuHf3boe75BHNwR6qG01fLM+D8LmALP1mojdmjRYWV7iUEhc5Y0RpZiTZIxe7TQILeNdW
	JePFq7WN6YEAfnhE7pDKrubLD+s+5u1inOWbYU/s6LjpvMqsdBYgLlHB6V3TekoDjjUaGGQo6GG
	xxP3ze/AJTH8Zgz6piRljPbXK3ozLIWNHYrlWQKIvU
X-Received: by 2002:a05:620a:4553:b0:949:816f:cff3 with SMTP id af79cd13be357-94ac2cc8dc0mr836443485a.5.1796858358410;
        Wed, 09 Dec 2026 15:19:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94ac435cbc8sm36078185a.7.2026.12.09.15.19.18
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 15:19:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dafa1ce6so36170616d6.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796858358; x=1797463158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
        b=IJdar+qlyXSQFBxSNNDsOd/MGkN2EK5qRC4CdEmcxfsCQKPs1q8r/YGw+WF8J+UgPf
         lanMTdBeC7mOQoJjXB5OcMQuTiXbB68iw7VcyaY6C3SGpRap1pOKPs1d0jV9iUIpECPV
         SRIsyqz+QAQfkZUoKffkE60i5o0DhB9vwawDc=
X-Forwarded-Encrypted: i=1; AL+hErHqeRZcS8ppjjvmWdK9eZ9LsdCCV3ygSfqA0ZX7oaiIt050m8oPXbMCWO1q9PaOz/Y2rO5ySNI=@vger.kernel.org
X-Received: by 2002:a05:620a:2987:b0:949:849d:e3c7 with SMTP id af79cd13be357-94ac2e81192mr767948985a.33.1796858357724;
        Wed, 09 Dec 2026 15:19:17 -0800 (PST)
X-Received: by 2002:a05:620a:2987:b0:949:849d:e3c7 with SMTP id af79cd13be357-94ac2e81192mr767946285a.33.1796858357285;
        Wed, 09 Dec 2026 15:19:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289e3sm296407985a.24.2026.12.09.15.19.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:19:16 -0800 (PST)
Message-ID: <119b908a-b29e-446f-8398-4e54cd2d096c@broadcom.com>
Date: Wed, 9 Dec 2026 15:19:13 -0800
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
Subject: Re: [PATCH net-next v2 1/4] dt-bindings: net: dsa: brcm,b53: Add
 reset-gpios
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
 <20261209213540.409737-2-wafgo01@gmail.com>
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
In-Reply-To: <20261209213540.409737-2-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 13:35, Wadim Mueller wrote:
> Some boards wire the switch reset to a SoC GPIO, for example the
> BCM53134 on ASUS RT-AX56U. Allow to describe it.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
