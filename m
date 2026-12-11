Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957672;
	b=NIUpMS/OE0+BvKlu9VosTWCsNP80kO//HDNrvZ+6t+VpLx0fKVAW0XcGR4m0yjdqOL12
	 6e/QCOZ+gfltcobJK3Jw8hvnjZxRsl13H1vsaQ3AO1wv+aYAD0JMkCNrWYYjCfE2CAVcF
	 1cMhGShd7MZDnFJVuvuDmScWMpIHwumV4YzeO8ahqCjZfwS6WZTmpkySLjsM+TTQkFbDR
	 HZrWHMWFnGr6xGx4IA6n2GUj3VsyauXQ0cFUOEoZT+VMjt0piOoyQdu3IA3xt4a3e0B0C
	 MBF/jDmNjq9WYMvFt8Fo/dw2yFveGPPk+uQdoursSDEbiENvjNVKN5ysCN7jx1Lmopg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=;
	b=hHO6wZxGsPWS4vnVakUJFloD407BHu/8uCqEMyEjP6caiRfOPjPCFGqwqKY2H75bh2pF
	 qxX/NYZB8/v8ta6rYUP8+0NFRF4oESv7BItYc00K3ZqMWegDjsd5nMtBLI90kYaNDS7eB
	 O032IIWKSyVofRwXlylG1PQ9tx8EoO/KWMmA0dGNLYqase8JoCLVF0BNL3LNXb/Z5rKOh
	 XZjNlxhV27Ub4A3PP+onN01/GKU/qjkIthqbfBeUcYDb84nBZWQq4Gv2LAAwH/3IZw4sl
	 ILR2kXFH/Qxf7CQ7odb7oWxuRFs7W0R3uzCg7Pz6goNyaSluSR1XshToli4GYgNh4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eefoT8I7;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCABA606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCABA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eefoT8I7
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so88959285a.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796957671; x=1797562471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=;
        b=eefoT8I7S3djPzO9oxzdPMGm9ONXTwpsD5znISK8X0JH1Aps4oZOTg3EhBURyq6f6M
         hvezg4vkRptAG0q5bB1DPd6CeenXeUSIRdzUw6VpdlsoxLu+k2lY9jS4INDiQwikpYa3
         yltOJ0hZKCcj7l3IiwAiLLtv0qFvbTY0dBkFm3G20+614hkq4i857rGvWn7hGnztKQi4
         juHUQ6K7OtgMTEFQE98wJ8PXY7348rrhD62sk7ay3XXW3O90NSPRqDWRkd+h2moQIZ3H
         s++CcpvXhtG/NVVxgD9+/hwOUIcgHTUiPKNGDbYhGlC+C6VkbjQqwCiSU1zWiBJUSP9Y
         TVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957671; x=1797562471;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=;
        b=Sdj9WK00hp0bUass74hwrVpkFxdCA73b3HujF2eJ+W6eQ8x6+hqwZniXjusXyxaTtg
         IH1p8v0+6PvOgf7LnE+7Ro3YX3sdPMl70Z3K1NRl0xa3bNE2bPUxAiSjv7XkZs/0wUWd
         EYjqZMsp7C16VeeXQzo7J18fOVDKw5fAtArrtl1ZByVTTUsg7Z5zBzyN/UfrucZ85/h2
         QZgYfg9oscGMmZzkcnKy4BcIEU+TqMIHRIaYO8fOSCIcHQng5ZvDyO5R1xt/h51yuZFQ
         fmIcnpS4dN/2NzhQhrtcvhGst5NZgnE8GxN8Bd3Tcw7Bo8v+vetxnAMf8GbWC8K9X0pk
         NhXw==
X-Forwarded-Encrypted: i=1; AL+hErGHwAV9UmTr/b4P9XZviJ8JmzKGeAgH1X6YUKNsdFZN0AyJEvju3vMbXoA528FiG7PdSAeIIYw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8U6ntdfVjdY9IFNn5VJwoY5D3dV6e0EoxRRTtbUquE8VoDKgB9
	zfOi8xZrbdw2qSsESrEM2HYkjfQjLWiRRtZ/tub4TTcS8nusUG0NaPQha3pjHefUfggGIiRt1Bk
	t/RP8xkmISw==
X-Received: from qvwl2.prod.google.com ([2002:ad4:4bc2:0:b0:923:b353:e8f5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2987:b0:949:75f1:e5fe
 with SMTP id af79cd13be357-94ae6f0c192mr168198785a.73.1796957670547; Thu, 10
 Dec 2026 18:54:30 -0800 (PST)
Date: Thu, 10 Dec 2026 21:54:29 -0500
In-Reply-To: <axRasA7KMW4sZXZ2@lore-desk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204-stmmac-rx-mb-v14-5-5506796fd39e@oss.qualcomm.com>
 <179646788378.3146.10539328034123068463@kernel.org> <axRasA7KMW4sZXZ2@lore-desk>
Message-ID: <willemb.2f46da59961e7@google.com>
Subject: Re: [PATCH net-next v14 5/5] net: stmmac: rework stmmac_rx to support
 XDP rx multi-buff
From: Willem de Bruijn <willemb@google.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, 
	horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk, 
	willemb@google.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Lorenzo Bianconi wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] TX descriptor buffer-length field overflow on XDP_TX of a
> >   tail-grown fragment.
> > - [Low] net: stmmac: stale xdp_frags_truesize after
> >   xdp_buff_shrink_tail()
> >=20
> > Pre-existing issues:
> > - [High] Concurrent lockless page_pool direct recycling from a differen=
t
> >   NAPI context.
> >=20
> > --
> >=20
> > net: stmmac: rework stmmac_rx to support XDP rx multi-buff
> >=20
> > This commit reworks stmmac_rx() to collect every descriptor of a frame
> > in an xdp_buff kept in rx_q->state, so the XDP program sees the whole
> > frame, including any fragments. Fragmented frames only go to programs
> > loaded with BPF_F_XDP_HAS_FRAGS, and the skb is built with
> > xdp_build_skb_from_buff(). The xdp_rxq is now registered with the
> > page_pool page size as frag_size, so bpf_xdp_adjust_tail() can grow
> > fragments.
> >=20
> > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driv=
ers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > index c429cb9e1ccbe..0edc92d5fb306 100644
> > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> >=20
> > [ ... ]
> >=20
> > > @@ -2351,6 +2349,10 @@ static int __alloc_dma_rx_desc_resources(struc=
t stmmac_priv *priv,
> > >  		goto err_free_buf_pool;
> > >  	}
> > > =20
> > > +	rx_q->queue_index =3D queue;
> > > +	rx_q->priv_data =3D priv;
> > > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > > +
> > >  	if (priv->extend_desc)
> > >  		rx_q->dma_erx =3D addr;
> > >  	else
> > > @@ -2362,7 +2364,8 @@ static int __alloc_dma_rx_desc_resources(struct=
 stmmac_priv *priv,
> > >  	else
> > >  		napi_id =3D ch->rx_napi.napi_id;
> > > =20
> > > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id)=
;
> > > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_i=
d,
> > > +				 rx_q->napi_skb_frag_size);
> >=20
> > [Severity: Medium]
> > Registering a frag_size here turns on bpf_xdp_frags_increase_tail() for
> > this rxq. Can a frags-capable program now grow a fragment beyond what a
> > single TX descriptor can describe?
> >=20
> > stmmac_rx() attaches the buf2 payload as a fragment at offset 0:
> >=20
> >     if (!stmmac_build_xdp_frags(priv, rx_q, buf2_len,
> >                                 buf->sec_page, 0,
> >                                 dma_dir, &ctx.xdp)) {
> >=20
> > This happens on any core with buf2 capability (GMAC4/XGMAC), not only
> > with SPH. GMAC4 also sets GMAC_CONFIG_JE, so frames longer than
> > dma_buf_sz can use buf2 or several descriptors even at MTU 1500.
> >=20
> > With frag_size equal to PAGE_SIZE << order, bpf_xdp_adjust_tail() can
> > grow the last fragment to the full page_pool page. That is 16384 bytes
> > on 16K-page kernels and up to about 64K on 64K-page kernels.
> >=20
> > If the program then returns XDP_TX, stmmac_xdp_xmit_xdpf() puts each
> > fragment into one descriptor and never checks the length:
> >=20
> >     int len =3D frag ? skb_frag_size(frag) : xdpf->len;
> >     ...
> >     stmmac_prepare_tx_desc(priv, desc, !i, len, false, ...
> >=20
> > The descriptor helpers then mask the length to 14 bits:
> >=20
> > dwmac4_rd_prepare_tx_desc():
> >     p->des2 |=3D cpu_to_le32(len & TDES2_BUFFER1_SIZE_MASK);
> >=20
> > dwxgmac2_prepare_tx_desc():
> >     p->des2 |=3D cpu_to_le32(len & XGMAC_TDES2_B1L);
> >=20
> > Wouldn't a 16384-byte fragment be programmed as a 0-byte buffer, and
> > larger ones wrap modulo 16K? The descriptor would then disagree with th=
e
> > mapped length and with the total frame length in TDES3. That could put
> > truncated or malformed frames on the wire, or cause TX DMA errors.
> >=20
> > On 64K-page kernels the linear head could already hit this before this
> > patch. The fragment case is new.
> >=20
> > Should frag_size be capped, or should stmmac_xdp_xmit_xdpf() reject
> > buffers over the hardware per-buffer limit?
>=20
> This issue is real, but it has not been introduced by this patch since we=
 can
> have the same issue even on the head of the xdp_buff, not just on the fra=
gment.
> I think we should fix it with a dedicated patch.

This appears to not hold with 16K pages, running GMAC4 or XGMAC (14-bit
TDES2_BUFFER1_SIZE_MASK / XGMAC_TDES2_B1L, max 16383 bytes)

(Not sure how likely such a config is with this device.)
