Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206048;
	b=b9Irxp+eRPFW0v1xsG5Lr8sBoomqS/LdWew+aumfKmSH6G4yITTzy/DEqSwiVx4bM3cH
	 AmQ1OZWq0ittZIqE8cylr5/86kqHw0YsWpNaC7vXOblVhdGAgeRPoQh5nnAJU15cBOYn2
	 eN6tZ6lN2goWJ+dqMJrlDZGjMQyBc6GXUyV/GptF2fpw0yyUgjztFtBnmH8VkwvRSlLTe
	 FtCdOsE2yf+qg4jmkcjEW5Oj8lnGmbNVBxq5haYFOI8SfV3BSqC7rEEtdQ+B5PivicePo
	 FzipF2Yow/GSqZxAtu1nuTa1YwfFQ2VFa06+U3COwPjwkqrsCnGPJIPHgqv1PRx/t8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
	b=S4PdF16EKkrQjljlmspwOfbXu80P84XkQ1R2Wc1KOudrrCmUJ5fbQzMCoNtchMkkA1oV
	 5x3ScM+TP2vwVLrAxAKlBoUsSluxyOeEyNMlG9IqJ6D3tmLam4jN/gV0pw6PjSa1SSM2/
	 4VCkuEjwb0YC6gbjtveFCsXHRmo57C0y7DfI6kw4pmXnmq14Ew+npFAR+z2Ojb294jUKz
	 HPyhe9NCaBrmm4n9kQHmwKGgPACdoZD4syv5Pmtg5fd6Y8+/mEOMm1NFhJ2JX5Z+pRR+1
	 xM2iEhlHCDzKI+FqS9AdA7027yhdveo37jMEaKf/sTZ0caZQ+qbX3oAsHo67kpnNCTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntAaclRY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75079606A32C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75079606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntAaclRY
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4f4095a7aso24609807b3.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:54:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206047; cv=none;
        d=google.com; s=arc-20260327;
        b=X/oqiw/AbX1VsuHRhpmIUXKzjUVVZxYovOGCZCp/HqSUo595svwUtkoP7Tgpl3sEYU
         rvbvCCtdpC0WD7UVMxbtbNe/wtejH2fmWda3fxc/7BUOJZwoB85wRzdqDzWkry6HAH90
         +WITylTkK2t+wfCyOUm42locpjSbaaC3LduMFLK1hAnI1+szWGKv4X9vwCCw9KluUNsT
         HMNUjP/n/eBZXetIhX0yo8LuW6k3x6ubrv06E8DGmZvgzQBW41OlrDTtRBi1MM4EBor/
         ucWUHVfN6zNMPQ+jP2vhtlLB3vrpZE1uhlxqVK2+EpCAMWgsbTmznxI0G9K8bFANZKv+
         Sg3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=TuIdWSoNjHIoCVZJmrBmKI9VwOwsIWzwCn6cGqCdYtmIZFD97hv4IVorErCPzAZwa4
         pAulltm5EbYxJVfUf8/0C83Myk8eJFWF+7ExZOdv6Vf9VrDrScdsuYbLTBvLzsNn2Eub
         mnjuLSxIJyAbJjV3aA+0PS69B604JycVH9wfDDEo8f0OvAbg2bUSq5daPd/cfEBu8oTl
         8PCo10HCMkEZ3nyYJZMTEH+bF4tzmAMo8qnjnNTKoXqVqkapwwHdfT2Mo/9RSv5c471h
         T9Q+S2dr5Y8uldbJxvMcIsipISJgAcuZg7LzFR+Hr9iSCxQeaJAJP20qAiNqZLQ6YkPS
         FXSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206047; x=1797810847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        b=ntAaclRYF8py9qvK87GA0OJbS4I6THaMtJZfAhXDgPMSqA+vM7zdUYI7cgf+iytZoA
         SRsaTcUWvP9EJkzPMuWQNyFhRYOFpZlPAEy0qeI5vwmtd5ve/S3VxXVF8kgEn3N28NG/
         6Lo3MJnpCNOc6AHBPPjZrHUEQ5nlTfieZfG2cSNm16NdF5Y+QQRXFuLmfH1pZX16yOjB
         dvoNghLLrNrCHlEjaoTENDznW073KW3xl9+qhsYgPYpcw8Y8kmG/SKnw/OVLUA3c1tmS
         JNIvjEVtt0MKqO2Fr6WM2053dZiOxudPSAnYCmI+U7jxCK80830ugyIQ5MOgijJ87aoQ
         lJhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206047; x=1797810847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        b=Srm4wwd2bq3TpSEwESMPzi359LNuRm84Tr46/a1/BY6/jaUh2OhZqXIfnBXijCSSoV
         D5oMFJYwTbct7VNMZnoibIeaC+iPT1lNBUHDVYyIpu0RqveZKLOO2oAGYO+byx7tzquP
         R72Z5Bd0cTodNMLvPgGUqb52aOHfnN9aTxdS1Dm8eTeva2mDSJgsTLauKnOBDSmCi7if
         g8fYmMc39XlYpYPxlkYiQhX53/qy5k8X+Pghi/F2YaEit+aqks65Gj2eAlfs1SC7mSkd
         PzBTSL0OpqhKUfMYOQvTJdecW6I9nK7clcP5g7M6IWc4jZAo+vNaclxudT5GXextl7PQ
         hIEw==
X-Gm-Message-State: APuU4Z9FHoXZ1taDwEzs4y7NcTk5K0cwNwYrWV1ucKLrNPnNkf9KTFlj
	AwNoE4hAJRbjA1sB6lVdSYgHG2BJ/QUH8wAglSxyuWyzJSklsbPhjL7a0Cs/E8K9hxGAL1D25tr
	zipCp60j5crNcKf6c8b5GRYF7SZg6GGNqO9FF
X-Gm-Gg: AZFdTZd6LIZstjKpcOtQpK+XFSnGR9g7/jGLACtwO44oHbVjPQrdPe/UcUWsn61QUpd
	0YX3J85kD4Vsr6ags6uwZi7di8ESWOH9ZMTcJb6FlXkRSpueuxcEavgOjA1kIU927u8+TxEWi/O
	xlEnbqglCyNLaNLRIX6QlpmjhuHl1LehnCBMsB1rjvWBlugp2bN3zRps5Kn1DDFLNVTC0Fpm6Mq
	skhrinC/EZWg9RFrY7gkb+buowYqiTaYxI0kzJE3nCYZCaDIcZBhTnZbIyxnLVbp+ud2v0YMxEd
	kXsnxS+HY6XRFHzDHfazI76QA4UZumC0J/3ozn3JQP30+T4a3WBX6eXRwQt2R9fcmR8d1fG4edm
	UPvT669+9L3wdMEHlZK7py5tPT9nNpgSoN0LKJrj8SCZpFAQfMRCb64cGgueB+wkLniZzIuAg5K
	itgMtKbW7ESLUt9Jw7D6P1SxNrQaEPldMW3wyNjcxlQHKqn2YkAQEJaDWhvRK6qP52JnfuaMeKd
	tWmkzu4/gKaA2Sa4u2Hn6ldP8da8yF8V+Lh2tlKKQUYb/IBUVzRHSWEugomRi6r
X-Received: by 2002:a05:690e:1244:b0:67b:fe7e:3795 with SMTP id
 956f58d0204a3-680644e9e3bmr2072877d50.74.1797206047481; Sun, 13 Dec 2026
 15:54:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 15:54:06 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267297@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-3-a2e0513944e9@gmail.com> <sashiko-outbox-267297@kernel.org>
Date: Sun, 13 Dec 2026 15:54:06 -0800
X-Gm-Features: Aa3M54rrFmQ7CK-oJhmHUKDLNe2rpLoVT1snXsgJvsy_lN4_3BdQClm62nK2sHo
Message-ID: <CAKb52USw8mL6ktziFVGVDkGEDM_5SFZ_NKLVzDDDcw_4EJDMFw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can mtk_uses_mtk_oob() dereference a NULL dev->dsa_ptr when called
> from mtk_tx_map() or mtk_poll_rx()?

The second lookup had no RTNL protection. I removed it in v5. On
TX the driver checks for METADATA_HW_PORT_MUX, verifies that
lower_dev matches the fixed conduit and limits the port ID to 0-4.
On RX it uses ETH_P_XDSA from eth_type_trans().

Sequential unbind and rebind passed on the WE826-T2. I haven't
reproduced a concurrent NULL dereference.

> Does calling netif_keep_dst() unconditionally here add per-packet
> TX dst refcounting on MT7620 systems that do not use mtk-oob DSA?

skb_dst_force() takes a reference only for a no-ref dst. In v5
both netif_keep_dst() on MT7620 and RX metadata allocation are
guarded by IS_ENABLED(CONFIG_NET_DSA_TAG_MTK_OOB).

The conduit can already be up when the switch binds, so I still
set the flag before registration. With the tagger configured, the
extra cost for a no-ref dst remains even if no switch attaches.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-3-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:21 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: mtk_eth_soc: unlocked dev->dsa_ptr double read in
>   mtk_uses_mtk_oob()
> - [Medium] net: mtk_eth_soc: unconditional netif_keep_dst() adds TX dst
>   atomics on MT7620
> --
>
> commit ee5f265b40b3059ffb2f7aa07d3c722125e361b6
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: ethernet: mtk_eth_soc: carry MT7620 DSA ports in DMA descriptors
>
> This commit wires MT7620 DMA descriptors to the mtk-oob DSA tagger by
> writing the destination port bitmap to TXD4 and attaching per-port
> METADATA_HW_PORT_MUX destinations from RXD4 on receive.  It also
> allocates the metadata destinations in a shared helper and calls
> netif_keep_dst() on MT7620 netdevs.
>
> > diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/=
ethernet/mediatek/mtk_eth_soc.c
> > index 28873d398cbdc..ca513af1df3d0 100644
> > --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> > +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
>
> [ ... ]
>
> > @@ -3733,6 +3764,16 @@ static bool mtk_uses_dsa(struct net_device *dev)
> >  #endif
> >  }
> >
> > +static bool mtk_uses_mtk_oob(struct net_device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_NET_DSA)
> > +	return netdev_uses_dsa(dev) &&
> > +	       dev->dsa_ptr->tag_ops->proto =3D=3D DSA_TAG_PROTO_MTK_OOB;
> > +#else
> > +	return false;
> > +#endif
> > +}
> > +
> >  static int mtk_device_event(struct notifier_block *n, unsigned long ev=
ent, void *ptr)
> >  {
> >  	struct mtk_mac *mac =3D container_of(n, struct mtk_mac, device_notifi=
er);
>
> [Severity: Medium]
> Can mtk_uses_mtk_oob() dereference a NULL dev->dsa_ptr when called from
> mtk_tx_map() or mtk_poll_rx()?
>
> Unlike mtk_uses_dsa(), which is only called from mtk_open() under
> rtnl_lock(), mtk_uses_mtk_oob() runs on the TX and NAPI RX paths without
> rtnl_lock() and reads dev->dsa_ptr twice without a READ_ONCE() snapshot.
> Unbinding the DSA switch while the conduit is up clears dev->dsa_ptr
> without closing the conduit:
>
> CPU0                              CPU1
> mtk_tx_map()                      dsa_tree_teardown_conduit()
>   mtk_uses_mtk_oob()                dsa_conduit_teardown()
>     netdev_uses_dsa(dev)
>                                       dev->dsa_ptr =3D NULL;
>     dev->dsa_ptr->tag_ops->proto  <-- NULL pointer dereference
>
> Separately, mtk_poll_rx() reads dev->dsa_ptr in eth_type_trans() and
> again in mtk_uses_mtk_oob(); if dsa_conduit_setup() installs
> dev->dsa_ptr between those reads, skb_dst_set_noref() attaches the
> port-mux destination to an skb whose skb->protocol is not ETH_P_XDSA.
>
> Snapshotting dev->dsa_ptr once with READ_ONCE() avoids the NULL
> dereference, and checking skb->protocol =3D=3D htons(ETH_P_XDSA) in
> mtk_poll_rx() avoids the RX protocol/metadata mismatch.
>
> [ ... ]
>
> > @@ -5295,6 +5350,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struc=
t device_node *np)
> >  	eth->netdev[id]->netdev_ops =3D &mtk_netdev_ops;
> >  	eth->netdev[id]->base_addr =3D (unsigned long)eth->base;
> >
> > +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
> > +		netif_keep_dst(eth->netdev[id]);
> > +
> >  	eth->netdev[id]->hw_features =3D eth->soc->hw_features;
> >  	if (eth->hwlro)
> >  		eth->netdev[id]->hw_features |=3D NETIF_F_LRO;
>
> [Severity: Medium]
> Does calling netif_keep_dst() unconditionally here add per-packet TX dst
> refcounting on MT7620 systems that do not use mtk-oob DSA?
>
> Clearing IFF_XMIT_DST_RELEASE switches __dev_queue_xmit() from the
> lockless skb_dst_drop() path to skb_dst_force(), adding an atomic
> dst_hold_safe() and deferred dst_release() on every transmitted packet
> even when CONFIG_NET_DSA is disabled or DSA is not attached.  VLAN and
> master upper devices stacked on the MT7620 netdev also inherit the
> cleared flag.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D3
