Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495555;
	b=ON9K+syNK68WKJ5t6akGXTrG8DNWZDMQQogs0Gy5L8qnyMlYWeiEBay3HkYC540nQnHy
	 YujpyB2QLH+GWCENUHJpaylolkZtEpQ8v4MVcz2kU570Ny2QENyGH0S5Gp9SHIdWdAEJQ
	 Af7eebN6Y6kyZhzIO0PFRRhn5/Z3ZtAXqtOHokE/s/EQLfpOfbsK5+cf25pssfWvUVbKN
	 K41U+ra9T8EJU4qbTQqs8CKcggS5l9LS6qER/BFfEOr2kgFE+Kfw/iwSUQYkLnswvHg6W
	 4eogMwsY2CGYUvt6KvtI6aFMvPJ9ohn1ZEfK51z3oq2UYA/mrZ4Ul7DHynERnhBWB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495555;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zV9Q84TCi52XOR/MKzDYE1xuU3WjPacQXUe8M40xzTc=;
	b=Jhe+8p7A8mcqszIxO5GP50JCt/tul31D75yhC8F8kJT8fsADdQawzzCOp20ZkQQQs3/z
	 D6dsK2SDygdkx4FA2nuEw9zmQDt/doKFxyT8hW/17e/FC9F/RrKrIVD60TuR7RSMq+lS7
	 vWINuLNvY61kUk+FtedhCqx9SXhSFu+NRkrKDPJioANHT+v62loDNs9Lw/DvgADyZ9YAa
	 +VSudtkfDuOYOpyGPhP5wUqoB7+buUbJBrDl9CR9GSphAO4vzUqoHWa4ffMa/ytlooqsw
	 9BTaef6eN5gYDoHrlnfopBzPCcsM1TAEPgKmRC71G6NLztiXhvaE64jgKQgeU3CV8JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8sjHUA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1DA606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8sjHUA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEECB1F00936
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797495554;
	bh=zV9Q84TCi52XOR/MKzDYE1xuU3WjPacQXUe8M40xzTc=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=l8sjHUA4qqP3oPgt3nsJy9H6gk5HtrdN8ytWtsHtehJ13Bz6C+V2com5y/XWXG2N+
	 i6SoHdyEhstrBT4wsaNx3RxYMLj4bADV0um08YufB3H4HL+ChhZqqAav2Jnb/Okwm0
	 Bk1DyeeJMR2VG1wAPBOKku2E+ENL4M4gdDNbwvt+j1RmXaT8zLLIUOfXzqidjUYKES
	 OohZGOcOHSmnC5Zj8FDLRvrfqymfYN7DPmhSZ1CVg8Btpa24StJy+K+eUs4WA/1vin
	 pQzk+p5g4vAdSeeDKfmil1dClaZbWvUl8Q2+iYXVoqDcY69jsCze2JWaI2aXbOhYtW
	 Ocg1CTFBNI4Tw==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be4fea434bso828031e87.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:19:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGyy1aEsKVg1fCxG7k0uZLBMccZHRtF9CZz0JlKgOyMvfhHoMCMWNZTvjljiQM3mgLVNe75C4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJUatWagX26U9XmQo7M31Ef53w0DdbsGHP4ZZ3jVRysHzZdzeA
	DoUg95LJXUtH6fu6TILtVv0N14O+2QFZDVW9F5f0jZjAuINk29GDv7cazZdEDH9kHs3bOxbNPkU
	B/Z0UxBbTvUHnOFJrtKh0m+QOns8q+GA=
X-Received: by 2002:a05:6512:65d4:20b0:5c1:4ef6:ac11 with SMTP id
 2adb3069b0e04-5c5555a4215mr445821e87.42.1797495553299; Thu, 17 Dec 2026
 00:19:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213112607.477267-2-wens@kernel.org> <179744560788.3136.5042029879660244897@kernel.org>
In-Reply-To: <179744560788.3136.5042029879660244897@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 16:19:00 +0800
X-Gmail-Original-Message-ID: <CAGb2v66XN8R=5k+Xnk3SA_2D_v1RWfX+wmg9rGBVWs0soMKPYg@mail.gmail.com>
X-Gm-Features: Aa3M54rMJj72NEBlYTigfHDRWQiNR0Du1TSuMKTJSAS2DgxepR7nSlycNzTtRNQ
Message-ID: <CAGb2v66XN8R=5k+Xnk3SA_2D_v1RWfX+wmg9rGBVWs0soMKPYg@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	aiyengar1990@gmail.com, david.laight.linux@gmail.com, 
	james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:26=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] For normal descriptors, the patch hard-caps the RX buffer at
>   2032 bytes but leaves the MTU limits as they were.

This is covered by Arun's patch "net: stmmac: Limit the MTU of normal
descriptors to one RX buffer", but it targets net-next and has changes
request.

Either way RX MTU > 2040 or 2044 is already broken due to size
alignment issues, as mentioned in the commit message.

> - [Low] Lowering the shared BUF_SIZE_2KiB constant from 2048 to 2032
>   (common.h:526) also changes RX buffer sizing on enhanced-descriptor,=E2=
=80=A6

Functionality is not affected, but memory usage is. I think a follow
up patch excluding stmmac_get_bfsize() use from normal descriptors and
then cleaning up the buffer size macros would make this cleaner.

> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch
>   edits the affected function and leaves it broken.

This is fixed by Arun's patch "net: stmmac: Drop TX buffers too long for
normal descriptors":
https://lore.kernel.org/r/20261128-stmmac-ndesc-tx-len-v1-1-69f737224dc0@gm=
ail.com

> --
>
> net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor fie=
ld
>
> This patch lowers BUF_SIZE_2KiB from 2048 to 2032 so it fits the 11-bit
> normal descriptor size field and is aligned to the DMA bus width. It drop=
s
> the "- 1" workaround and the RBS2 programming for normal RX descriptors, =
and
> caps dma_buf_sz at BUF_SIZE_2KiB for normal descriptors. The normal
> descriptor TX ring split stays at 2047.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index a972bee66504b..aa0f6c1f4bfb8 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -523,7 +523,7 @@ struct dma_features {
> >  #define BUF_SIZE_16KiB 16368
> >  #define BUF_SIZE_8KiB 8188
> >  #define BUF_SIZE_4KiB 4096
> > -#define BUF_SIZE_2KiB 2048
> > +#define BUF_SIZE_2KiB 2032
>
> [Severity: Low]
> Does lowering the shared constant also change RX buffer sizing on enhance=
d
> descriptor, GMAC4 and XGMAC cores?
>
> Those cores still go through stmmac_set_bfsize() in the else branch of
> stmmac_setup_dma_desc():
>
>         else if (len > BUF_SIZE_2KiB)
>                 ret =3D BUF_SIZE_4KiB;
>         else if (len > DEFAULT_BUFSIZE)
>                 ret =3D BUF_SIZE_2KiB;
>
> For len 2033..2048 (MTU 2007..2022), they now get dma_buf_sz =3D 4096 ins=
tead
> of 2048. Then __alloc_dma_rx_desc_resources() computes:
>
>         dma_buf_sz_pad =3D stmmac_rx_offset(priv) + dma_conf->dma_buf_sz =
+
>                          SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
>         num_pages =3D DIV_ROUND_UP(dma_buf_sz_pad, PAGE_SIZE);
>
> With 4K pages that goes from one page to two, and the page_pool switches =
to
> order-1 allocations.
>
> 2048 is already a multiple of 4, 8 and 16, and it fits the enhanced, GMAC=
4
> and XGMAC size fields. The commit message says:
>
>   Because stmmac_set_bfsize() is shared across all cores (including 64-
>   and 128-bit DMA cores), BUF_SIZE_2KiB must be 16-byte aligned just like
>   DEFAULT_BUFSIZE (1536), BUF_SIZE_4KiB (4096), and BUF_SIZE_16KiB
>   (16368).
>
> but 2048 already meets that requirement. Only the 11-bit normal descripto=
r
> field needs a smaller value.
>
> The patch already adds a normal-descriptor-only branch in
> stmmac_setup_dma_desc() and a cap in ndesc_init_rx_desc(). Could the 2032
> limit stay local to normal descriptors? If not, could the commit message
> mention the change for the other cores?
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/=
net/ethernet/stmicro/stmmac/descs_com.h
> > index 9d1a94a4fa49c..9ac37f53d556f 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
>
> [ ... ]
>
> > @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct d=
ma_desc *p, int end)
> >  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
> >  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, in=
t len)
> >  {
> > -     unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> > +     unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SIZE_=
MASK);
> >
> >       if (unlikely(len > buffer1_max_length)) {
> >               p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MA=
SK,
>
> [Severity: High]
> This isn't a bug introduced by this patch, but this function is being
> modified here. Can a normal descriptor TX buffer longer than 2047 bytes
> reach this split without a valid TDES3?
>
> stmmac_xmit() only checks for jumbo frames on enhanced descriptors:
>
>         if (enh_desc)
>                 is_jumbo =3D stmmac_is_jumbo_frm(priv, skb->len, enh_desc=
);
>
> So the normal descriptor jumbo handling in chain_mode.c and ring_mode.c i=
s
> never reached, even though it holds the TX-side BUF_SIZE_2KiB users. The
> non-jumbo head and fragment paths only set des2 with
> stmmac_set_desc_addr(). They then pass nopaged_len or the fragment size,
> which can be above 2047, to stmmac_prepare_tx_desc().
>
> In ring mode, ndesc_prepare_tx_desc()->norm_set_tx_desc_len_on_ring()
> programs TBS1 =3D 2047 and TBS2 =3D len - 2047. ndesc_ops has no
> set_sec_addr(), and ring_mode.c jumbo_frm() is the only TX writer of des3=
.
> TDES3 therefore stays 0, or whatever clean_desc3() left there.
>
> Would the MAC then fetch len - 2047 bytes from a bus address the driver n=
ever
> mapped and send them on the wire? With an IOMMU, would it fault instead?
>
> In chain mode, norm_set_tx_desc_len_on_chain() does:
>
>         p->des1 |=3D cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);
>
> A 2048 byte buffer is therefore programmed as 0 bytes, and 2049..4095 byt=
es
> wrap modulo 2048.
>
> The MTU path does not seem to prevent this. Normal descriptor cores get
> max_mtu =3D SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), around 3.7K with 4K
> pages. stmmac_change_mtu() only checks txfifosz and BUF_SIZE_16KiB. With =
an
> MTU above about 2033, an ordinary UDP send can build a linear skb head
> larger than 2047 bytes.
>
> This looks like the TX counterpart of the RBS2-without-RDES3 problem that
> this patch removes from ndesc_rx_set_on_ring(). The v2 changelog also
> mentions TX spilling into an uninitialized TDES3.
>
> Would one of these options work?
>
> - program TDES3 =3D des2 + 2047 in ring mode
> - send normal descriptor TX through a working split path
> - cap max_mtu for normal descriptors so TX buffers cannot exceed 2047 byt=
es
>
> The follow-up commit "net: stmmac: align BUF_SIZE_8KiB to 16 bytes within
> 13-bit descriptor field" does not change this, so it is still present aft=
er
> that commit.
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..82b15f1c673e3 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -4125,13 +4125,22 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv,=
 unsigned int mtu)
> >
> >       len =3D mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
> >
> > -     /* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring m=
ode */
> > -     bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> > -     if (bfsize < 0)
> > -             bfsize =3D 0;
> > +     if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_des=
c) {
> > +             /* Normal descriptors have an 11-bit buffer size field an=
d RX
> > +              * DMA requires a bus-width multiple. Cap dma_buf_sz to a
> > +              * single aligned buffer1 (BUF_SIZE_2KiB) since normal
> > +              * descriptors do not program a buffer2 address.
> > +              */
> > +             bfsize =3D min(stmmac_set_bfsize(len), BUF_SIZE_2KiB);
>
> [Severity: Medium]
> With dma_buf_sz capped at BUF_SIZE_2KiB here, and ndesc_init_rx_desc() no
> longer programming RBS2, a normal descriptor RX buffer holds at most 2032
> bytes. The MTU limits for these cores are unchanged, though. max_mtu is
> still SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), and stmmac_change_mtu() o=
nly
> does:
>
>         if ((txfifosz < new_mtu) || (new_mtu > BUF_SIZE_16KiB))
>                 return -EINVAL;
>
> So MTUs above about 2014 (about 2006 with the double VLAN allowance) are
> still accepted. Won't every received frame over 2032 bytes then spill int=
o a
> second descriptor and be dropped by ndesc_get_rx_status()?
>
>         if (unlikely(!(rdes0 & RDES0_LAST_DESCRIPTOR))) {
>                 x->rx_length++;
>                 return discard_frame | rx_not_ls;
>         }
>
> The only visible sign is the rx_length counter. Chain mode devices such a=
s
> sun8i used RBS1 =3D 2047 and received 2033..2044 byte frames in a single
> descriptor. Those frames are now always dropped.
>
> The commit message documents this trade-off. Could max_mtu for normal
> descriptors, or the check in stmmac_change_mtu(), be lowered to match the=
 new
> single buffer limit? That would reject the configuration instead of losin=
g
> traffic silently. This is still present at the end of the series.
>
> > +     } else {
> > +             /* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 o=
r ring mode */
> > +             bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> > +             if (bfsize < 0)
> > +                     bfsize =3D 0;
> >
> > -     if (bfsize < BUF_SIZE_16KiB)
> > -             bfsize =3D stmmac_set_bfsize(len);
> > +             if (bfsize < BUF_SIZE_16KiB)
> > +                     bfsize =3D stmmac_set_bfsize(len);
> > +     }
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261213112607.477267-1-wens%40kernel.org
