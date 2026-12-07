Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665285;
	b=kTNYXYDeKMkXXwSQbcRA/HCTVOTihrW3DUkLs07ZLHPWz0u/4QXJdvZCFPco8EohPUr+
	 Bhlx2xtHEgugeYmUlkaedmQeyC5PRefqkX1o8q7D11PFRwxJObpRP5p2PfjoixTvUlh0L
	 HKSj9oAyX8Nl5d2LEnPtl+o56BIJlySdASawpIvD695O9LjCg9uYLwvEGZNtE4IHcjBvQ
	 eXomdeEMfasQ6jAHjHwkWAAqopcn9AC+KqlnuDiT9M6uwUDdguTv8SXsFz8456gcqyzEI
	 aH5r84wxoIbY5SMDTR0TgTeai4nC2iEiakO+6gO376nuiUmm2LqInnWFBZyFuqg/jNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665285;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=KUWtneTvpOrxcFgHUIeNj4FGaZ93cDW19NUxcKKoYbI=;
	b=rC6c75P7aMBBmYHwxj/lKgHKlH0FfhMVVzi7HnqfqsL8lqnAuGAuOeoXyqhd4z2Xn4VX
	 jkbV0pJraqphMDEbXB7Q4Ak7aqH2Ga5GAVoiGxQbnaFI24zQPy7mY3JA42pD07ZPsQ6Cv
	 viuQiJ2LnEIOOheGarp1gazwX08jHOSPati3AjSUVkjcEwfYHdlJagF0gs3IHAJma/SeB
	 7wWFbjKFZGN/S/RowRo5BxgLGhNYkuUl5/1ryo7WZscmApb4hjmHG5qBwGZlgP6h5OGr0
	 ervhOWpde2Txt7DQmB+IGmF9WkV5HY4dK6L1ERd5b9dXrq2O22jOq7F/sgLRZbpbRKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W78w3CTs;
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46F0606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C46F0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W78w3CTs
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b5981c4834so32221147b3.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:41:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665284; x=1797270084;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KUWtneTvpOrxcFgHUIeNj4FGaZ93cDW19NUxcKKoYbI=;
        b=djGlCub8Jr74+kUF3aQTTIsAG3i9wrgFk+tF3aNNK22jiKB6cNDLrPdipr5ZEeDZfc
         dx96DKAKrXQoLkH0TPC17LKMCMqGe9k40ckeVD7aZggpky8WtbT5V6mID0UOxGMutMxq
         bns6udPctaAFsi1Pb13/hCN7u+vbKlz9tyidjMNpwytV2pCUbViWe222d6CnHbWsgWCI
         j3LrvyFjAKlkVXv6a7u/h7R8G+OQ4eKvnS9XJQp5sGDBCqO5XPpRot7PCBp2oQgcOWIE
         AsSH8u3/Kxk471exveb0l98DwRKLnsVnNnznkzQtzjwzSarCpsxAygV2Z1tOLUzG3wde
         Y4rA==
X-Gm-Message-State: AB4q+uH2UCCV7oHqy0Dg68UHxzzMaiKY4sRVqhpIXFcySHwKs90wBlm+
	KX9u/V4oMhtYlKnAwmRaLRvMaTVTMfkA9HSzBXrsZpRvI8ByRbTBYiprDQo4sPxLwRiVbemqgnC
	Ax7MZQfUiMN3kAy1BBlPE7MFgZZThpoC7YLNkN/vYn85ZXaB+FHPZWFWZP71HutBze5J2Z2jhF+
	O7xwup/5qI+RneAYMK8lsynb/R8Sz+xEp0Q2TuUz5DiI2btOuWM/HprYFpUtPlFQ9C1le3HNiNi
	gUtO2+2d6jb7G+t
X-Gm-Gg: AZFdTZcns4vCP4+f+4azZTf7tl1zsYg5eIuEMI9U/pEOMsHtuySA6aN53A4r8VhJ3ue
	auZXrJDB3P96CHrqVVZacR6mN68ByQCEfsA07QeabBNgW0xGlYyySzoUJ0KxF6ESZ1cYOUl96QN
	oq+MTrcEuk3UgeIc/mWTEVaAOrpnkrfe5sazPwB3Ckbf/46RJPzq8RUPRxL29aweUiN0l/W4+El
	TWJ1ZkdhMkj/8gUjpIL4DmI54wLuQUDaIDQYA1JivEtmj4Sgap//8nLgHMQ4CUnXQg5DcA3ix4l
	tWrpCgczv4XrQNC9zHLu+LIjheCHwxp0f1vH/Jnp8BeOCI+SwCkmNis7kHYFlSTQ/vTlH7LIaRq
	RhHkKQdndwjlzrRCjyPOXONKYtSCVj2l/H7G3F2wDgSc6xrneu1RTltde6/I6nMA3d0QEGdsPnj
	/jOo6dUUhUj68Hl/TCHg2RL5STb3jVNyozPQeCk43F
X-Received: by 2002:a05:690c:9b09:b0:8b2:e0c3:1f4d with SMTP id 00721157ae682-8b660d533c3mr45668087b3.37.1796665283662;
        Mon, 07 Dec 2026 09:41:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b66066074csm665287b3.43.2026.12.07.09.41.23
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:41:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso561706685a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796665283; x=1797270083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KUWtneTvpOrxcFgHUIeNj4FGaZ93cDW19NUxcKKoYbI=;
        b=W78w3CTsEu/kNzuejlvccVP3imN36oxAifIWRLugUE2nyuNV/EiQzvWVN3J49+ScS0
         3rs+8EutM3LTZmOYzyhAaZK0U82uFTKNLqcNjhaJghekUMNZaxYThd7eMZXK918QxKPX
         1oHOEOArmLOaLeUt3lMhSrQSR1oubckLp7C+Y=
X-Received: by 2002:a05:620a:2a0b:b0:947:9410:f076 with SMTP id af79cd13be357-94a82e1a1bdmr1717678185a.55.1796665282839;
        Mon, 07 Dec 2026 09:41:22 -0800 (PST)
X-Received: by 2002:a05:620a:2a0b:b0:947:9410:f076 with SMTP id af79cd13be357-94a82e1a1bdmr1717674485a.55.1796665282367;
        Mon, 07 Dec 2026 09:41:22 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm980497085a.33.2026.12.07.09.41.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:41:21 -0800 (PST)
Message-ID: <67a9bd09-a78c-442c-809d-7d3c645f2984@broadcom.com>
Date: Mon, 7 Dec 2026 09:41:19 -0800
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
Subject: Re: [PATCH net-next 2/2] net: bcmgenet: add support for NETIF_F_RXFCS
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: netdev@vger.kernel.org, Doug Berger <opendmb@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
References: <20261204230048.3554713-1-florian.fainelli@broadcom.com>
 <20261204230048.3554713-3-florian.fainelli@broadcom.com>
 <c98622db162d9860a6c21455583fea52@tipi-net.de>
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
In-Reply-To: <c98622db162d9860a6c21455583fea52@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 04:23, Nicolai Buchwitz wrote:
> Hi Florian
> 
> On 5.12.2026 00:00, Florian Fainelli wrote:
> 
>> [...]
> 
>> @@ -814,14 +814,40 @@ static int bcmgenet_set_features(struct 
>> net_device *dev,
>>      u32 reg;
>>      int ret;
>>
>> +    /* Frames already queued in the RX rings were written with the 
>> old FCS
>> +     * setting and cannot be told apart from new ones, so refuse a live
>> +     * change. The request stays in wanted_features and is applied by
>> +     * bcmgenet_close(). Re-applying the current features from open and
>> +     * resume does not change the flag and is not affected.
>> +     */
>> +    if (netif_running(dev) && ((features ^ dev->features) & 
>> NETIF_F_RXFCS))
>> +        return -EBUSY;
> 
> -EBUSY never reaches userspace? ethtool reports OK, but dmesg an
> error. The change shows up at the next ifdown. Every other ethtool -K 
> fails too.
> 
> Maybe pin RXFCS in ndo_fix_features() while running instead?

Good catch, you are right. I added an ndo_fix_features() callback that 
keeps NETIF_F_RXFCS at its current value while the interface is running.
The request stays in wanted_features and is applied by the 
netdev_update_features() call in bcmgenet_close(). Other feature changes 
are no longer blocked and nothing is logged as an error.

> 
>> [...]
> 
>>      return ret;
>> @@ -2461,12 +2487,15 @@ static unsigned int bcmgenet_desc_rx(struct 
>> bcmgenet_rx_ring *ring,
>>          skb_reserve(skb, GENET_RSB_PAD);
>>          __skb_put(skb, len - GENET_RSB_PAD);
>>
>> -        if (priv->crc_fwd_en) {
>> +        /* Strip the FCS unless the user asked to receive it */
>> +        if (priv->crc_fwd_en && !(dev->features & NETIF_F_RXFCS))
> 
> Can this still hit? crc_fwd_en mirrors RXFCS now, so it could probably
> go away?

Agreed. CMD_CRC_FWD now simply follows NETIF_F_RXFCS, so the FCS is only 
forwarded when the user asked for it and there is nothing to trim. I 
removed priv->crc_fwd_en and the skb_trim() in bcmgenet_desc_rx(). The 
WoL exit path and init_umac() now read dev->features directly, which 
touches the code from patch 1 as well.

> 
>>              skb_trim(skb, skb->len - ETH_FCS_LEN);
>> -        }
>>
>> -        /* Set up checksum offload */
>> -        if (dev->features & NETIF_F_RXCSUM) {
>> +        /* Set up checksum offload. The hardware checksum excludes the
>> +         * FCS, so it cannot be used when the FCS is passed up.
>> +         */
>> +        if ((dev->features & NETIF_F_RXCSUM) &&
>> +            !(dev->features & NETIF_F_RXFCS)) {
> 
> Nit: ethtool -k still shows rx-checksumming on here. Clear RXCSUM in
> ndo_fix_features() while RXFCS is set (or csum_block_add() the FCS)?

Done, in the same callback. The extra RXFCS check in bcmgenet_desc_rx() 
is gone.

pw-bot: cr
-- 
Florian
