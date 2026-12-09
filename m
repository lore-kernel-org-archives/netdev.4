Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838877;
	b=zYURA34q3ZrMf4SmB1WF4TJOQZW8vV3FNb0fetWFeksAh5v/681JawKm2JebVXk83Rxa
	 PUpDxpihBHxGECrDQJZIbK5Sz0mqurojMXAqITXlKympF6DM3ZGP0NZO4PWHRGHMiou2N
	 qNQP0oTUChtxAj3OrVQdgE0lnaMcYc26uhKfyKxcvuP5yeHkBeW2G4fpMZRkUN3KWU4J8
	 zh7w4BLUwx3LYTklCAaB+EgIZf+VL5694AjqXHlvQkTsVHp3UIZLPFBNjGZqk3qe1Baqn
	 1mEGNxJQD4E3xfQZU0pfMwHHvf0upv9Y+1O3G12dbr4yGDp++vWVTlApfU7Zxu82fTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838877;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=ow9aOCxfEJSiGF8gSpJK08HNaWFBaZwvgSgggPZIxI4=;
	b=1W15WbMqS0q2av/4ULwTyrbfO/Bg9ekKYWvJ+21mxWy+xfD61ujaOw9YoDzKb3QBxI+V
	 SU6Q9aB9JwDEbM/Kf2ajsj4PvJS+E44MUz1PPswXNhzCZgu5C+FhQ0P/xcDvvkYI/h47+
	 WJfKYculiIWbaNwC8GZqLxAp7G4gqcBBSjXH8MwyGBSGybFdiL7YN/Codpib4XcJuCXOh
	 pUZSgjrSoqBd7doTfOlRjgdIADtlQzQZGG6YEmsJ9mY/tsrasQ8UE3Gk4UdBDQ8RWJlUl
	 lSm6GKBr68ARwVQCUwEWVI42H7oz4SDXs8jqcRCtgHP2TmZ1TakWAi+yC3sGD+UNVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dWewZRXd;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54CB606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dWewZRXd
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f041f88577so8438555ad.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 09:54:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838876; x=1797443676;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ow9aOCxfEJSiGF8gSpJK08HNaWFBaZwvgSgggPZIxI4=;
        b=tv5LL08g2hryrfq0fL3kLTBYnRr2OWUQGBQ/xI98IKBfo/5xQFdiIzCcSp3LH/U4EB
         KNzOVHbjuL2oub8Kis6oMFrmXHaWzUMrRLaaKVSaLtSlCpLxr9OEQNzwS87jwgSPyzsP
         GKl9eQSIIxe3OJ8bejbOH8FT27fMeA2+QigjCGb2D3gbqF4SAxug2/7kgtzOBv+8TUr0
         Z/MtVhFiY2btSGQyTSwxHG2rg/mwpdMNtGrHX4ktBDyJ3ILhQiDs/UanKcaN7vgGU5mg
         GIo2zqXsaWUgtjKSsmWtI4JMX81RvFerJ3PPq2tcce/hecNmnyb7CQsHjqLgBUFvbeJQ
         L2cg==
X-Forwarded-Encrypted: i=1; AL+hErHk2PFK6leMAP66Y3fOYQ9dNWtgh6d6jbK+ygI5mgmovt/qEDTMIB+hF7mQ7OX7qyCbvkzX3WQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF07TLCM7USN20LUEScel8PFpTD0+4MMi9h/evQrS5wnA3i2l05
	eXg3/asc0uia53aLEjMn5DOl7sFBP2PQNyJXEXikKD46H2q2QKAc0P8dT3G2Cwj8wQd5x0Wsl2i
	hp00B0nksp3xSTheLM0QALFblpbYn+Ruy80K0tB+2vWiiZT5+D+YSm3wV7bvvAa7p2uK3Mo1L0h
	ci32uJXObKIXoj3egdWoY3uM4uIWHNggLx01/mT51a7OS+UDqJCsZVlghyvCHG7R13AN/vqaYLL
	s4EulArXz1Lk4bw
X-Gm-Gg: AZFdTZddBkzdJS2QNP2L7Y8p/1Oc5kvIGWnbt7/AyZClgH4kgwjFPxdoiIe7fDq5mqr
	gu120GPpEDwZFZ0b1HGIVPQkM582LYlKpq0+/JtjhSh2bhnIXyI9gtVCjwoPl5N8NzZe7v6lo1Z
	y/7J4Or5n9ywA6UYAgjCuHyhP2YCP2guUiZD+a3zf8VFQgtwsL4YFx0PQnftlpillNSnh2QHbgg
	EsB55CfbetAcZ3kDFeEaYLupHkPpKCZWuG8Hwsoj/3Lr7T/HC8qXlsN1fdQvcJep9on4d9T5+i7
	icY664NbtsfKtd6zw1CS2uQoViLNPY07ZJPhL8t2hI385Eiu5FYoeRd9+Icr8p8vMLZmOxsjODy
	iX+86fD9nHtGi1CfGmg3QA8tkD7UOIN8x9QxIUJRmGzo6nHfyUi5lLQJNJJBxs+AtKoR49q2bmP
	j1NCCkxyv6n4+3Avc8SWMAlrR7LHbc8yWaSAl6bIMd
X-Received: by 2002:a17:903:41cc:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f42c5835e4mr37928535ad.62.1796838875922;
        Wed, 09 Dec 2026 09:54:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c412cabsm1108895ad.56.2026.12.09.09.54.35
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 09:54:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-920fb8b9859so33719106d6.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 09:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796838874; x=1797443674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ow9aOCxfEJSiGF8gSpJK08HNaWFBaZwvgSgggPZIxI4=;
        b=dWewZRXd4xDEoRI/yE2nOqAQcgWL/nBwWDktCtZIKU7m8paAQvIZ1jWg5Jhq6uKNas
         qdo8eEQ37jcwmxYE3d3s7/H3R2q82bFwDQ841HCMeTBoSpeZiL+neww3vgAKFA271GIN
         Pla70Q38OLNabHbO8VWlUpx5NSZbtGh3+HtbE=
X-Forwarded-Encrypted: i=1; AL+hErE+5jINw8rFbmWH2gZqA4VjAIPC1jzkCnXJ9ul+e0XaLP0s01Zu/OdWrO6cZuZyvGmhqnQP5Ok=@vger.kernel.org
X-Received: by 2002:a05:6214:4a8d:b0:922:e5f6:8aad with SMTP id 6a1803df08f44-923c3699e10mr54697306d6.19.1796838874443;
        Wed, 09 Dec 2026 09:54:34 -0800 (PST)
X-Received: by 2002:a05:6214:4a8d:b0:922:e5f6:8aad with SMTP id 6a1803df08f44-923c3699e10mr54696786d6.19.1796838873854;
        Wed, 09 Dec 2026 09:54:33 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31a1ba5sm22918726d6.44.2026.12.09.09.54.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:54:33 -0800 (PST)
Message-ID: <1292f551-4865-4887-8711-51107c9d024a@broadcom.com>
Date: Wed, 9 Dec 2026 09:54:31 -0800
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
Subject: Re: [PATCH net-next 1/2] net: bcm4908_enet: fail open() when the RX
 ring cannot be filled
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261209152016.3293927-1-kudzo51@gmail.com>
 <20261209152016.3293927-2-kudzo51@gmail.com>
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
In-Reply-To: <20261209152016.3293927-2-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 07:20, Kordian Chmielewski wrote:
> bcm4908_enet_open() ignores the return value of bcm4908_enet_dma_init().
> When an RX buffer cannot be allocated or mapped, bcm4908_enet_dma_init()
> unmaps and frees the buffers it has already put in the ring and returns
> before bcm4908_enet_dma_ring_init(), but open() goes on. It enables the
> DMA and the RX channel with the descriptor base that
> bcm4908_enet_dma_reset() has just set to 0. The descriptors armed before
> the failure still hold the bus addresses of the freed buffers, and every
> slot of the ring is left without a buffer, so NAPI would pass NULL to
> build_skb() or skb_free_frag() for any descriptor it finds completed.
> 
> Free the IRQs and return the error instead.
> 
> Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
