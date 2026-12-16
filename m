Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453201;
	b=uCeRBbmkU77m+A5g5hGAVxTPqSd4randkhu2YQnQuBJ4fcF3kxXXxr5J+/fHhQpN632s
	 xH2N0bZbJqg6KYzGwh37Dp4hqQYfQmWMPSDoT/3VpbkS43BbG8Lmf4rtAT4Y1XSDHJPnQ
	 9OlwMVfL8ebeDUJ1YVtESDJBBmKHiCgu9a8as4/Rw3xUU3i/Z3J6NLU4vwzhM+CBdaNVo
	 oTxHw05YEgBvm4U6Ql0vP85usIesB8brYS443cNsuSluRpkvKYGpqGZEMcqz9LluoZR2O
	 J+xTJJjK1Um4kIHzWN0U5eWd0VWIQMpbtySOHxV4cbHfWt0xAHVQNAcnvi2i5q/JC9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453201;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=btZHkg3082FbM3pz3ojNrOuNbSlOp5iMRkHUEapKOyE=;
	b=WXE6ueD1j6e1NaRf7OFCjiLGiykeQTEXaswKryeu9Lw+FU/xIUL4bRl8adBkgtjJfijC
	 8VKPhsu+M3hwY4knar5aB+yZrUCC26l+0ZPnKXPRhy81txir0v2KzUgI9PmWVw4uz7+IO
	 bGzgXyhhY0BeuoF3oMMWELMy8PjZIHx/Xz4Pd+D2VMaTLgRAv30AeO83tTh1KjJpKpZuf
	 e3JNVpVveOCa0oNDhq7AUCHa6FZFPp6BLw0/URwk872KcDWsr3GQNExCLg4OldGSIdvzh
	 +R2FNjuwQiOyATEMpwrw6s4McoL81OB8SXLzyZCoAOKpU5ALodec8kvH6wCkc6fvXgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DipN+LlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D9260A2605
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DipN+LlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18B11F01567
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453200;
	bh=btZHkg3082FbM3pz3ojNrOuNbSlOp5iMRkHUEapKOyE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DipN+LlOYxYExpt+lHpZs7JCXA2FTLl0no4l3AF+809BNCsotQIg7LTDMZpHs9/Fr
	 Mx7ny4r/UeCV9bEA4p5rhVLdUXP0826+veYm9+joo0qkGjRbhDbi92K1QgTx1HskEv
	 ySAsETBHm3XU/5thMGteYz5XmkmbDyGWqOZW7dwGNheg/U1AxDv4uP8/4jvj3cV8ed
	 rEjQiAxU+paM9D74QuAxowm5yjpJeiG8QKuXCc4L6GdW3F84ySbIbAPP7kUE287HzJ
	 OOG4/aWvcKVkgnfcKMQ4ObpZZHAft7a8IFVX2uP7XepWAqGlGYVsA53wwWeutto8jS
	 k4lVa9t8xrquA==
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-48ed0b68895so4399fac.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:33:20 -0800 (PST)
X-Gm-Message-State: AB4q+uG50e6wWtfQYg/N/wC45WYmXculfTq0C2vLmtIWtTJRsbapJMic
	vIdjE3wwxP/+GvheDTMJKMjzVYqH7cNfQh8wu1evPfyxKQ6hVfZePXzmREPQOWDVumHBFWeAbSD
	sgOv9G7xcKKZWSxeYvirOqkM+rCcRyZ4=
X-Received: by 2002:a05:6870:c295:b0:4c8:7ea6:df38 with SMTP id
 586e51a60fabf-508c2e34ceamr4341251fac.29.1797453200230; Wed, 16 Dec 2026
 12:33:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216201304.3185090-1-mmyangfl@gmail.com> <20261216201304.3185090-2-mmyangfl@gmail.com>
In-Reply-To: <20261216201304.3185090-2-mmyangfl@gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 21:33:09 +0100
X-Gmail-Original-Message-ID: <CAL4WiioKT-UONyxQ_656JQnUvwYOhBpu6BuBhz__Vf625z80KQ@mail.gmail.com>
X-Gm-Features: Aa3M54q_cbnOtQx755rG-PKNBgg11tyMXJE_ws26FK1jt9r6OcwwImmHkeGfrX8
Message-ID: <CAL4WiioKT-UONyxQ_656JQnUvwYOhBpu6BuBhz__Vf625z80KQ@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] bng_en: Linearize TX SKB if the fragments
 exceed the max
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Vikas Gupta <vikas.gupta@broadcom.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jian Shen <shenjian15@huawei.com>, 
	Jijie Shao <shaojijie@huawei.com>, Rahul Gupta <rahul-rg.gupta@broadcom.com>, 
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>, 
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 21:13, David Yang <mmyangfl@gmail.com> a =
=C3=A9crit :
>
> ndo_features_check is not called for every skb that reaches
> ndo_start_xmit, and skbs produced by software GSO segmentation are not
> checked again. An skb with more than TX_MAX_FRAGS fragments gets its BD
> count silently truncated modulo 32, so the chip consumes fewer
> descriptors than the driver recorded and the completion accounting
> diverges.
>
> Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
> exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip can
> support, linearize the SKB and warn once to let the user know. Drop the
> SG check in ndo_features_check() as xmit will take care of it.

Why ?

Check in ndo_features_check() will avoid a big kmalloc() and use GSO instea=
d.

Big kmalloc() can fail under memory pressure.


>
> Fixes: bd5ad9c052c8 ("bng_en: Add TX support")
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  drivers/net/ethernet/broadcom/bnge/bnge_txrx.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c b/drivers/net=
/ethernet/broadcom/bnge/bnge_txrx.c
> index 472b02cc43b3..a97039b5507d 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
> @@ -1479,6 +1479,15 @@ netdev_tx_t bnge_start_xmit(struct sk_buff *skb, s=
truct net_device *dev)
>         txr =3D &bn->tx_ring[bn->tx_ring_map[i]];
>         prod =3D txr->tx_prod;
>
> +#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
> +       if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS) {
> +               netdev_warn_once(dev, "SKB has too many (%d) fragments, m=
ax supported is %d.  SKB will be linearized.\n",
> +                                skb_shinfo(skb)->nr_frags, TX_MAX_FRAGS)=
;
> +               if (skb_linearize(skb))
> +                       goto tx_free;
> +       }
> +#endif
> +
>         free_size =3D bnge_tx_avail(bn, txr);
>         if (unlikely(free_size < skb_shinfo(skb)->nr_frags + 2)) {
>                 /* We must have raced with NAPI cleanup */
> @@ -1651,10 +1660,6 @@ netdev_features_t bnge_features_check(struct sk_bu=
ff *skb,
>         u32 len;
>
>         features =3D vlan_features_check(skb, features);
> -#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
> -       if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS)
> -               features &=3D ~NETIF_F_SG;
> -#endif

Please keep this part.

pw-bot: cr

>
>         if (skb_is_gso(skb))
>                 len =3D bnge_get_gso_hdr_len(skb) + skb_shinfo(skb)->gso_=
size;
> --
> 2.53.0
>
