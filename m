Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840471;
	b=jsLw/QKo1DCMcawTI/dO8ZScBpSqaVqF/7hvuXFqxD1KsmxAG/f2jzQ8/DSQ19eAbnZW
	 D8PWCe5S7qzlIcj0FgF0wcsCLwPkmzx/LHPFxdjgLG3RxiOO8YKfcd1rs+DbzVv0W7xwo
	 KdHsb7/BkcfHnPm0H4zc5CsOIFRG+QlrGY1tCPp5K2rTGFFp7s2w+r2cSTohQTJdKnbXU
	 RR8/asIUOjIXqnV+/ulDEKeyszwWii8WOYADm5jRspi4yMv4rWgdazW6YSbek98nBN859
	 bdo4f1gQgZYd9QPJflxFwGHjuFzxQ65PZI3ItV1Q4NF31OelWbTOECQ6LCbTOGhAq+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840471;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=0tOTDULDtsfKR73IVfX+BQ083k8hCB00lB8ax4eIcyI=;
	b=xhgd/WyE/LM6K1QY76b/b1FzlrMMgkru3ioOXDgVT6/GWXkAyjMBO1uS5Nky2rKVDNtZ
	 0j0GYy0XJO0ZrMWuj2AeDd4+OF3PuZH1c2JRo42riKo1zqbczqEq4xZsEMG6FzcH0JLtn
	 kpi2P8DVe8VRw7txa/X3VLMst9fEBQifUnUfa3kEs0yqq0YAs1aNX0rn1olwHD0pCnBZq
	 LoD6BXhzLQdsCGH2E7bYJrwf+NK3ssCA2P0WwScolWGKcT+KNvc/Qg2UWKirSVkV4Nkej
	 3hCLg7P0NWUHGFuIewKMIfIMyEO7O4lXyvboBqZihuw5lJCN7RL30EWAHTrKCE26h9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DsNrXb+N;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3633606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3633606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DsNrXb+N
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso513766a91.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:21:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840470; x=1797445270;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0tOTDULDtsfKR73IVfX+BQ083k8hCB00lB8ax4eIcyI=;
        b=aDfhUf/m2TgPvJf7Ks3NnaFSwbuW7y/T8Kqa1xqG+hWIAZQ7+vRSH9Z+thjwo3eBuy
         6IwKaMj2eCDgu0MeGdEXvdotRRV6ee1xIeABaYf7638AchA7aSHUINIni8DVwEkbHcRH
         JejnYalTUEtKudT47zIBJqOlntBc18VLkZvlybwuG6K1S9/FcO/UtPZKLP7VCX0nxINm
         Bsk6B/7iyeftUffx9tExJqAbcVtbbp8OgpVtkrUzpA9F2uSYNU44IzfO4vqlr3Qzs48A
         1WSccsKO81keXz9+WqyOhnoG6gTlAIIRZf3Y3qX862S6znFylGEq5yRMZJkFN9KDy38u
         lvOQ==
X-Forwarded-Encrypted: i=1; AL+hErHnXrI6aPjDlucaoPvKyjsAr9jCfrGm6CFg5fihIUxhaxGvlxhV+Se52cS0BYbh6i2UiHlSKxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uENOVFKna5+aLz+SiATE8uYVND5CP1rxywsSuxctIoMuPjQkoIB
	glHFPnkHwgcWpGrELgS2ROzVzwqubYGYYXMTgn6OyvMpw2hEh1ARU8QG6fjX/0gdIzfy1sWwws7
	pHqgHfyg23m5xz7uZ6RVhd5vwfkvjW2HNVHhIfOTF4Ucy/91mQOlFsuecJSgu5VCNZHo07NFJZp
	WHf6+YiGC63pYe+xVBlTWuxGuH7v5olL5ZmV5Av9HDRejw9Xqa9OSgxn5L3Vp2TCkdaH5KHO279
	C/Cio1VhK5S3HZM
X-Gm-Gg: AZFdTZdZvkUHGod6RWHseb6cmsxV3F2e+MI+0qW3sUBOmCmPLe2Y5WqPTK6w1IocrcY
	PXrESBulpCUe3MdzXJrkhkDuwkGgJFK/2lG/pI5krghGPM/jszolu/6mrQnxPQPOYqTl1i0QSQU
	LKvRLcQ496puw7+LX3TfJlqqiHIuv2HcTTMARP4wLr00klbhFN/9f2mNI4XKTRvAnHoOsA9LENc
	WfaomRJbWXAdVinW4IZcgld3NJCxksjGzNMnIMLi49HkXVrbBVZ3QFa7CccJMKW/OOvpoN0NMRv
	3qSSwkHKzMY47SpP3QXM1tc9/VFu3l4B/V1dUl6O9qr4cXMrcx8bgpx7QiqrxwgeCm7l238nDf1
	VFnBaq8cTKwpNZA1I9b5VGkSj4o5mc86MO/2ixBua+kMdHiVgEC/xNTamAv7f21ZeOZosY7M1Au
	xgKJ1bEBpP36L1eZ+cI88PSXhyrUTrhOkABMODLDuO630=
X-Received: by 2002:a17:90b:5410:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b86f6b8e26mr3952325a91.21.1796840469931;
        Wed, 09 Dec 2026 10:21:09 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89d615b5csm106419a91.6.2026.12.09.10.21.09
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:21:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e2a69fd42so18433881cf.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796840468; x=1797445268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tOTDULDtsfKR73IVfX+BQ083k8hCB00lB8ax4eIcyI=;
        b=DsNrXb+NZv3Y+6Twaxkl7gnbYORhn/oN7XgVCeDVwNsrMD60pYCdsu5uHUdzj+pyqm
         Gq85UnICs+V+5CMl12B5Aa1pdFDReBST0RlSyTHOMnW+8cCcwyOSNTuqudBe+jE8qYVj
         MIR7Lai8ukbHu0EgYjabIZ9i2DkAIGpGTitw0=
X-Forwarded-Encrypted: i=1; AL+hErEmyrbs1kn7pniMMjoVHojPn5TlK9t4okH5CMtdbV8mlYEi9Ps6aoj32mIaF3sgIXKaFfDj/N0=@vger.kernel.org
X-Received: by 2002:a05:622a:1f1a:b0:55d:3201:308f with SMTP id d75a77b69052e-55e7d8cb409mr48634521cf.9.1796840468594;
        Wed, 09 Dec 2026 10:21:08 -0800 (PST)
X-Received: by 2002:a05:622a:1f1a:b0:55d:3201:308f with SMTP id d75a77b69052e-55e7d8cb409mr48634071cf.9.1796840468072;
        Wed, 09 Dec 2026 10:21:08 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm26118681cf.1.2026.12.09.10.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:21:07 -0800 (PST)
Message-ID: <73deb5ae-4254-4caf-8dd9-8adae8409a1f@broadcom.com>
Date: Wed, 9 Dec 2026 10:21:04 -0800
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
Subject: Re: [PATCH net-next 2/2] net: bcm4908_enet: disable BH while open()
 fills the RX ring
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261209152016.3293927-1-kudzo51@gmail.com>
 <20261209152016.3293927-3-kudzo51@gmail.com>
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
In-Reply-To: <20261209152016.3293927-3-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 07:20, Kordian Chmielewski wrote:
> bcm4908_enet_dma_alloc_rx_buf() allocates the RX buffers with
> napi_alloc_frag(), which takes them from a per-CPU cache meant for
> softirq context. NAPI calls it that way, but open() fills the whole ring
> through bcm4908_enet_dma_init() in process context with BH enabled, so
> a softirq that allocates from the same cache on the same CPU can
> interrupt an allocation. With lockdep, the lockdep_assert_in_softirq()
> of local_lock_nested_bh() in __napi_alloc_frag_align() also warns about
> such a call.
> 
> Disable BH around the loop that fills the ring, as
> __netdev_alloc_frag_align() does when it calls the same allocator from
> process context.
 > > Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>   drivers/net/ethernet/broadcom/bcm4908_enet.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
> index 21b228c197b1..10f0893fb1da 100644
> --- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
> +++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
> @@ -376,14 +376,18 @@ static int bcm4908_enet_dma_init(struct bcm4908_enet *enet)
>   	int err;
>   	int i;
>   
> +	/* napi_alloc_frag() must not be interrupted by a softirq */
> +	local_bh_disable();
>   	for (i = 0; i < rx_ring->length; i++) {
>   		err = bcm4908_enet_dma_alloc_rx_buf(enet, i);

Another option is pass a flag indicating whether we are calling this 
function from bcm4908_enet_dma_init() or bcm4908_enet_poll_rx() and use 
netdev_alloc_frag() in the first case and napi_alloc_frag() in the 
second. This would make the BH disabled section narrower, too.
-- 
Florian
