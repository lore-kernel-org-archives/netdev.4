Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991910;
	b=TvHrB8/ep4s+UlvS+DJxv5U9+jVUCH2mkCG0UNVrYnkOdBlwDAW7OIhA17dTgrFfrEWA
	 abmyEUcpJlBcWDkhjjKtPIFVEE18eP11nIbqF/0vuK2aToBxEyJVfxp7BpI1tAxuiGQr0
	 3Ga4SNgRECzQ6f1yVZw6sQ7UTe5vfi6s8xjUfM1L5iPOxaKTXzbeOb744tLmg4RGLvbjv
	 kQVRQDsQuxe3U8k/LaMa1ntbos8/NrWMrT2nQo0EUun2FtvYLa1G/gby1vrMN069RkCw4
	 0CwXaz53CnL4z4Pqm8rqg4rb8mVt2LGmxXjSy5OpusjXZrvf6d3/0sEJq1O533M8Vkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
	b=RlM5pHSJZ2Xgbyw/bRp3oyAv5BJ7plyt2ejn1QM9WWdJv8NMR1BuliDrbckQm0771jXw
	 h8BA2aFMX4xcF7qPq9so6HAyNKmxQ6nKCwo4xTNB9G15vdsKO/vq3Rpn4pyc417i9dIP+
	 vZGV/Eqf+26U9JQ6ZbLGHSlC5t4r4ANrS5+dsj9vVUOMZV0getkf8hxDRQm0bx3E+ONBw
	 GdlHPKKqh3DIzC1sgEX2h5K6x9mgHUBrsv5avaHpkiu3yQz6l9PKU34HiIFXHEjsFTV+A
	 6OaLvbUhtNVuyDhA8PIxLRFIaH3ovs88KXM74Bxi/fB7DBIqlw9oJz/Klk27piQtrXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6L+Cm5G;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D698606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D698606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6L+Cm5G
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94959217274so94114685a.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991908; x=1797596708; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
        b=V6L+Cm5Gnup9gnfY6ajfJk9ak1dy/Bx24mhf1cHyST4vf3lEAvy3p1/f+RpjWEoFB8
         sn3eTAx8jQF0CMDLfug40r7FNSfh4OxXxS9kXTsEbIGEet1+Gf6xXfvrH1EANEwszvMg
         oQ++IYmK47d02ajuRwyMRpRE7+6G5VUqRve/rWVo4zSSp+Ycx/Pwuh1MgvWamymhbO2F
         jNi0U2vCvE9R7TZFDuEEtCPpYqBSU3B2lbCqVWo2QQK0LqiM9aNoVjJ2TK7wBtawfmPX
         Ceeq5ZRGS0Q2bZRyob1KtcWiChkAbj3jolQe2JedF8xvgRSVM+s5DcCGNwwes2yUSCa9
         C8fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991908; x=1797596708;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qelzLOwLpNYg1lftV7K7WiIeH2kWWtmqlr75M0ZKjeo=;
        b=PCuazJcnckskkv9Ku7GWZTi+gwzpwTGjRT8FUCmLY5Gq25q6QzLeiGhfAEiMRCnJ4c
         9HmYC4gDAGQdtsXTkDPifHofJEXDBEZ3KuZjb3Q8oH6COv4uChDhqIRqvp971VBiD4Oe
         OPrDttxukv0ZbjrZiwMK1t+4mizaJlTyI2ZcbVvq0+WGq6rBGYFLhQjGM31IS/V+Zwwc
         M0NZA0C2BQ/m5YslT9ciIuTerIX6OHL3TettggOCGxOXLaoQFNLtMVqyC53EHB6xhT5D
         IguKGFDqOnB1zzYdDvF2/HuY14LVVHnxHgbgJSmEMXaIzYBMPUnb6QBaupnLuTtP+T0E
         TGYQ==
X-Forwarded-Encrypted: i=1; AL+hErHav9iRYBJnnZ70DF3/CphQZcLZyRqrPmbgArSzFRpfSMYTZ9axQ0xqKjtqEtHgXAk4XMVS7pM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9b/vjB95yBSn3XsoxCKYW86xMFxfg6cs30FobFMgE/9iW6Sspv
	EjugSfnsjETDihTId95hFKhvAIcH/0Cl18v3TwFi8qOE5tzhZdC/1OJm
X-Gm-Gg: AZFdTZcX+FvE6MRWw/FopBSIm1YOURrtPBXBahOShwLjLRzrYPrbSOpCCOKGZ7M6V6B
	ZA/TPumh600FW1V2cliJq80tHWEPaYE9Ih6jPEhnt65cXj410Bz0JL58Tp2dow9kVs9skn2Eaak
	eU9F1IAMLuRLx6DzEXqdfhvkmhbSYWjbfWjSjDizxgB0s4RgoAuvCBCncSKcEVvO2OeI8EbQ3CU
	Tn+BFPhZ5tvg3KEMjcvs/RdjOWNAzQOrFF3JZwozGxv6dw7IPnlnSMypX432PNQflj3/TfbBC65
	BmkM2hmuCUHEu41GA3G2qCgO96DKCkm/2tkcP+VgUf1zDuR3JfBOURnNmCUDkpiOFvQ5Y2zKxl8
	tvGVIACqHH6XaArX7h8sGzuDfXw/gfhzLL9Mgu0tU3bWc6qaU5359Jk+XpXqQ0P/mjw9iagourz
	imx6h4vEqqySDvfnFlUaSwvXbdLKoEWUMM1jR8rl75TFAzjBzT38BY1B/5Y/jnzQ4PTcmheh0l4
	WcppBI4rfO7mM6fIEutEtF58kvNj+9QLsw7wqmzEjIRWNK3QaHndgoKlRWgp43qvVZ3MeQpmMI2
	fPbepzEPVE+6+YQiwf9/u8C9dwolmMp3MA==
X-Received: by 2002:a05:620a:1729:b0:93e:bcbf:4ad with SMTP id af79cd13be357-94ae6e5ac4amr316029585a.33.1796991907966;
        Fri, 11 Dec 2026 04:25:07 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f6394sm221869285a.39.2026.12.11.04.25.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:25:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 07:25:06 -0500
Message-Id: <DNHWGTD06MPP.TSWQ79XENVBI@gmail.com>
Cc: <alexanderduyck@fb.com>, <kuba@kernel.org>, <kernel-team@meta.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <pabeni@redhat.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <hawk@kernel.org>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <dimitri.daskalakis1@gmail.com>, <mohsin.bashr@gmail.com>,
 <edumazet@kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, <daskald@meta.com>
Subject: Re: [PATCH net-next 2/4] eth: mpnic: report per-skb Rx hashes
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <netdev-bot+sashiko@kernel.org>, <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261209-mpnic-rss-v1-2-76f5baa71327@gmail.com>
 <179698941267.3148.15430380908599657479@kernel.org>
In-Reply-To: <179698941267.3148.15430380908599657479@kernel.org>

On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] mpnic_rx_hash() in drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>   only ever reports PKT_HASH_TYPE_L4 or PKT_HASH_TYPE_NONE.
>
> --
>
> eth: mpnic: report per-skb Rx hashes
>
> This commit turns on NETIF_F_RXHASH for mpnic. It fills in the skb hash
> from the 32b RSS hash in the Rx metadata completion descriptor.
> mpnic_rss_write() builds a bitmap of RCD packet types that are hashed on
> the full 4-tuple, and mpnic_rx_hash() uses it to decide when to report
> PKT_HASH_TYPE_L4.
>
>> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/=
ethernet/meta/mpnic/mpnic_txrx.c
>> index 90bb37fab8cad..c5b606e390901 100644
>> --- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
>> @@ -831,6 +831,21 @@ static void mpnic_rx_csum(u64 rcd, struct sk_buff *=
skb,
>>  	}
>>  }
>> =20
>> +static void mpnic_rx_hash(u64 rcd, struct sk_buff *skb)
>> +{
>> +	unsigned int pkt_type =3D FIELD_GET(MPNIC_RCD_META_PKT_TYPE, rcd);
>> +	struct mpnic_net *mpn =3D netdev_priv(skb->dev);
>> +	enum pkt_hash_types type =3D PKT_HASH_TYPE_NONE;
>> +
>> +	if (unlikely(!(skb->dev->features & NETIF_F_RXHASH)))
>> +		return;
>> +
>> +	if (READ_ONCE(mpn->rss_l4_hash_mask) & BIT(pkt_type))
>> +		type =3D PKT_HASH_TYPE_L4;
>> +
>> +	skb_set_hash(skb, FIELD_GET(MPNIC_RCD_META_RSS_HASH, rcd), type);
>
> [Severity: Low]
> When the driver already knows the hash layer, should this also report
> PKT_HASH_TYPE_L3 (and PKT_HASH_TYPE_L2)?
>
> As written, mpnic_rx_hash() only ever picks PKT_HASH_TYPE_L4 or
> PKT_HASH_TYPE_NONE.
>
> mpnic_pkt_hash_opt[] maps the IPV4, IPV6, V6V4 and V6V6 packet types to
> MPNIC_IPV4_HASH_OPT and MPNIC_IPV6_HASH_OPT. mpnic_rss_init() sets both
> of those to an L3 hash:
>
> drivers/net/ethernet/meta/mpnic/mpnic_rpc.c:mpnic_rss_init() {
>     ...
> 	u32 l3 =3D RXH_IP_SRC | RXH_IP_DST;
>     ...
> 	mpn->rss_flow_hash[MPNIC_ETHER_HASH_OPT] =3D RXH_L2DA;
> 	mpn->rss_flow_hash[MPNIC_IPV4_HASH_OPT] =3D l3;
> 	mpn->rss_flow_hash[MPNIC_IPV6_HASH_OPT] =3D l3;
>     ...
> }
>
> So those frames get PKT_HASH_TYPE_NONE, which skbuff.h describes as
> "Undefined type". The same is true for OTHER frames, which are hashed on
> RXH_L2DA.
>
> The comment above enum pkt_hash_types says "A driver should set the most
> specific hash possible". It only allows a less specific type if the
> driver "can't unambiguously determine" the layer.
>
> mpnic_rss_write() already walks rss_flow_hash[] to build
> rss_l4_hash_mask. Could it build L3 and L2 masks the same way? For
> comparison, fbnic_skb_hash_type() in the fbnic driver reports L4, L3 and
> L2.
>
> skb_set_hash() only checks for type =3D=3D PKT_HASH_TYPE_L4, and mpnic do=
es
> not implement xmo_rx_hash. That means the resulting skb hash fields are
> the same either way. The only effect is that the reported type is less
> specific than it could be.
>
> The later patches in the series don't change mpnic_rx_hash(), so this is
> still the case at the end of the series.
>

The idea is that this is more work than is necessary, considering the
stack distills the type down into l4 or not anyway.

>> +}
>> +
>
> [ ... ]

