Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640190;
	b=D6uIOmHGe5XyLCBoRh6bXsN/Vu1ec2x6pGZtT6tbpDg2Pn5l2fvTb/cak74LgW6GlRK9
	 TiN6135hNAjrwwdISz1vAtI2lEeNa1JOs+BfEO6axE+0d9vahLagu50CsLHFz8ndWSsCN
	 0wAoBUaQpFwm+EeWU50qLw+HVsd+TcF0lMSKskFKreR4gT1gKHVihzicjQ7GE8f8Ncy0d
	 PfaMa4VU11TLc0ITH17cxm1fJ+TC9SYa8c33fIfvPvmi6ByI+/kotCAb2JO6JPRq912qQ
	 l5/y7+AErbEha6KppmGhxB+70S6OOztoiUYSzmS0iYqvvuuVIEwTLbRUfTDnUrLAztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640190;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VVhzPHxipLBvvGDMTva/Nys3orQp+lBMNrSR5NkqT4g=;
	b=YIrkITXiq0SHgudSNyORc1vHT0dTiZ1ElduT3oOKQE0PDB/h5LDWSXLhpkoZSCNjRKn8
	 KQOdj044dFXHtILqtURvxFCfZef9uD/w2g1fbYy/8ShSXPM/VTsZJNB2CNVoyLN4ABYIp
	 odIfT1/OmJU2KqeCjDwEJAPKcil9DRWFeo+NS2+NH+8xRFeiNLnwD5Dx3HpDvqVxVd7FE
	 fU5zL3jvkpxEEnS5G9bBvNyql+fJjI6DrPY1AeNqMJm4vkcu4d02hMMChs0aTS1RUj5i2
	 VgQ27YuM0AEqp6g56BAuo/lamBQKHkyc96bE57fAf8mt0JSBLOEPQhbm3fs70IXn+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M0F+jIvR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P09eAimk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB45606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M0F+jIvR;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P09eAimk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796640188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VVhzPHxipLBvvGDMTva/Nys3orQp+lBMNrSR5NkqT4g=;
	b=M0F+jIvRKPffiNzwbzBi45Z61YDx4iO1KLuITYNMNcICuuNPCE+f5YlHQWgmeL9tjWOrVX
	uRC1GxKMn1llgWHP6OeQbcxeheudaBQL3cPybBN4+6BKtN4Gd1mYBUgz5qzE98mLh6PieM
	tg8ojpN5sPouVKNAvJy2WMmKa2RllF8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-424-K4uO0mKUMzaaFY0sfxUCww-1; Mon, 7 Dec 2026 10:43:06 +0000
X-MC-Unique: K4uO0mKUMzaaFY0sfxUCww-1
X-Mimecast-MFC-AGG-ID: K4uO0mKUMzaaFY0sfxUCww_1796640186
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-49090fde23aso2452817f8f.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796640185; x=1797244985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVhzPHxipLBvvGDMTva/Nys3orQp+lBMNrSR5NkqT4g=;
        b=P09eAimktjABLpcfxKTFyuf37AaPMypJmmdZRmEGJdVWJhadqMpDyDb8cBAlVm7y9m
         pzGhyQlX4ZMl9bhCTfFbZM3if6mOFXjRuRidKirHxrEGGh1OOYTTrwJmacix6Yj91lul
         SyIsbfy6smESjVmV5XIGMDxCtebnuMRY8wQlt+PL7xXvswmA7B7mpKMcmPHpGjxLA4d1
         Wk5InkCQWt/7mMYat1OCPHSjAqV7lzP++eqO+YDUMq+8wXvsTe3l2cTjWDELP1mzn3nb
         oRFBQUYuFSE1vhINHn94AmlNpEnr34Y6xauJ0gJlWxVJNQmsBe+Yo9VitZSlilPDf0ix
         8bsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640185; x=1797244985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVhzPHxipLBvvGDMTva/Nys3orQp+lBMNrSR5NkqT4g=;
        b=1jNOll3GcKtn2lGLJAFE0wEgk8ETPvNFGtdjvbAXfFM8fcSvtUMDpEX+GyE+hoctIt
         Dq+pq/6+yM1OOYqqlIxEXdb4qQmJvT+st39t/AXoTTgSNiHc8G+cdYjlfHsryuU/5XBN
         baLQ0bSez1WjjHvnEkgUjD376dtUNZdgRgR6v+dxGT8/oozUDhcksQO/SVUtvKXnGM9K
         a08DHsIxqlNpbSU6iZKFaMHejRog/rTJQlfCmL+15u+pVtXIIvsS/9SP/yEjyuD+XhnU
         +RrEaCptAmuEJMBYQhbuldGMFW5MVa5CIbxy6K7/DBzC9pT9nuoEiHexIvyW6LVRJ54J
         riZQ==
X-Gm-Message-State: APuU4Z+8H+MYejSaYVte5E5TIHw8cPyVSgDmB1CuAuNcZEK6pjmlYldE
	S5coOmGszt5FPtkz0UdHWK0FAAwcJlsTHJynFXAAF7/1wcUA7HtQBux8lnQ0IT9nds8psJ7MXx5
	NKKX+c0sGUyOrXk/NdpAICuybf0SbczpUEZsbHg1TGNkKlkpDdufbuoxZsA==
X-Gm-Gg: AZFdTZdsiiI5J4kWocLG/+0aio7LpkDTIyKKRmkrbO6LKJ7nhCx2V9fO+K73QuWeZJS
	ldOgKAWiwMLrq4rBt7OofItmNe6ET98lJQ3OVo8iiGWFPKVe1rldvfo45NytuRovMpZkGwVc7jp
	cNyUaKjs+plINfG9iyIjxEJazhClkePx5ky7tXG6ZaWKi5UBHG/9yJU98RfLB4G/AFVB1Yh5l7W
	Q/EN+MSkK/fNNSwkyTYs2ECYjFaT/FfvB1Y+V7Na/pZO6z9rLrPPOPCVXCCJwUEGAJxgNGL4RNq
	03GHYxWSCnO/6iwU7KG3Ut5ZYV8g0ZJJ7eMWCLXUfmqJ0FinEVkrm3ydvcp7rx6EjaXudT+A1eW
	GCOOl5upBKgGg3MWzOpSf81MZBqyJCkoi07AH67EJlIQPHyqSAPSzo5DkWKxqUTwaqsITDbDVKS
	4fQMr1YSdUEnCHUJkNf1kF6fs19uBLOBGn8nR1sUt5RWo=
X-Received: by 2002:a05:600c:4f0f:b0:4bb:9a6c:8712 with SMTP id 5b1f17b1804b1-4bbecdd6bf2mr250399835e9.12.1796640185605;
        Mon, 07 Dec 2026 02:43:05 -0800 (PST)
X-Received: by 2002:a05:600c:4f0f:b0:4bb:9a6c:8712 with SMTP id 5b1f17b1804b1-4bbecdd6bf2mr250399245e9.12.1796640185148;
        Mon, 07 Dec 2026 02:43:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b07dsm22815066f8f.30.2026.12.07.02.43.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:43:04 -0800 (PST)
Message-ID: <ab0137f3-f892-423b-b73a-34186dc07588@redhat.com>
Date: Mon, 7 Dec 2026 11:43:03 +0100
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
Subject: Re: [PATCH v4 3/3] net: atlantic: AQC113: Fix
 hw_atl2_hw_packet_filter_set for L2 filter base index > 0
To: Janne Grunau <j@jannau.net>, Sukhdeep Singh <sukhdeeps@marvell.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
 <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-3-a3dcbe04967d@jannau.net>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-3-a3dcbe04967d@jannau.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 18:32, Janne Grunau wrote:
> hw_atl2_hw_packet_filter_set() wraps hw_atl_b0_hw_packet_filter_set()
> which has no concept of `l2_filters_base_index` and enables/disables
> filters from `HW_ATL_B0_MAC_MIN` (1) to `HW_ATL_B0_MAC_MAX` (33). After
> commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter
> slot, MAC address") this may result in disabling filters set in
> hw_atl2.c including the l2 filter for the MAC address. This results in
> broken networking on Apple silicon systems with AQC113. The firmware in
> this systems report `l2_filters_base_index = 9`.
> Copy the formerly wrapped `hw_atl_b0_hw_packet_filter_set()` and modify
> it to handle this additional complexity on atl2 hardware.
> 
> Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
> Cc: stable@vger.kernel.org
> Signed-off-by: Janne Grunau <j@jannau.net>
> ---
>   .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c  |  4 +--
>   .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h  |  3 --
>   .../ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c   | 36 +++++++++++++++++++++-
>   3 files changed, 37 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
> index 639ec472aa0d..608ebad669c5 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
> @@ -1038,8 +1038,8 @@ int hw_atl_b0_hw_irq_read(struct aq_hw_s *self, u64 *mask)
>   
>   #define IS_FILTER_ENABLED(_F_) ((packet_filter & (_F_)) ? 1U : 0U)
>   
> -int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
> -				   unsigned int packet_filter)
> +static int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
> +					  unsigned int packet_filter)
>   {
>   	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
>   	unsigned int i = 0U;
> diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
> index 5298846dd9f7..35c43762c35a 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
> +++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
> @@ -69,7 +69,4 @@ int hw_atl_b0_hw_irq_enable(struct aq_hw_s *self, u64 mask);
>   int hw_atl_b0_hw_irq_disable(struct aq_hw_s *self, u64 mask);
>   int hw_atl_b0_hw_irq_read(struct aq_hw_s *self, u64 *mask);
>   
> -int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
> -				   unsigned int packet_filter);
> -
>   #endif /* HW_ATL_B0_H */
> diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
> index b6d16ea1e670..ddfec0fc9306 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
> @@ -759,9 +759,43 @@ static int hw_atl2_hw_ring_tx_init(struct aq_hw_s *self,
>   static int hw_atl2_hw_packet_filter_set(struct aq_hw_s *self,
>   					unsigned int packet_filter)
>   {
> +	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
> +	struct hw_atl2_priv *priv = self->priv;
> +	u32 base_location = priv->l2_filters_base_index + 1;
> +	unsigned int num_l2_filters = min_t(unsigned int,
> +					    HW_ATL2_MAC_MAX - base_location,
> +					    priv->l2_filter_count - 1);
> +	unsigned int i = 0U;
> +	u32 vlan_promisc;
> +	u32 l2_promisc;

Please respect the reverse christmas tree order above. Also avoud the unneeded
`i` initialization.

> +
>   	hw_atl2_hw_new_rx_filter_promisc(self, IS_FILTER_ENABLED(IFF_PROMISC));
>   
> -	return hw_atl_b0_hw_packet_filter_set(self, packet_filter);
> +	l2_promisc = IS_FILTER_ENABLED(IFF_PROMISC) ||
> +		     !!(cfg->priv_flags & BIT(AQ_HW_LOOPBACK_DMA_NET));
> +	vlan_promisc = l2_promisc || cfg->is_vlan_force_promisc;
> +
> +	hw_atl_rpfl2promiscuous_mode_en_set(self, l2_promisc);
> +
> +	hw_atl_rpf_vlan_prom_mode_en_set(self, vlan_promisc);
> +
> +	hw_atl_rpfl2multicast_flr_en_set(self,
> +					 IS_FILTER_ENABLED(IFF_ALLMULTI) &&
> +					 IS_FILTER_ENABLED(IFF_MULTICAST), 0);
> +
> +	hw_atl_rpfl2_accept_all_mc_packets_set(self,
> +					       IS_FILTER_ENABLED(IFF_ALLMULTI) &&
> +					       IS_FILTER_ENABLED(IFF_MULTICAST));
> +
> +	hw_atl_rpfl2broadcast_en_set(self, IS_FILTER_ENABLED(IFF_BROADCAST));
> +
> +	for (i = 0; i < num_l2_filters; ++i)
> +		hw_atl_rpfl2_uc_flr_en_set(self,
> +					   (cfg->is_mc_list_enabled &&
> +					    (i < cfg->mc_list_count)) ?
> +					   1U : 0U, base_location + i);

Too much duplicate code WRT hw_atl_b0_hw_packet_filter_set(). Please
factor out common shared helper.

/P
