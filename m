Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150555;
	b=C9ce1aZdIH57ts1lgtqY1aXPnmr7bZ5p7KFO0p+Coz81UIzLL5PFCCygCUhO88U+FQFq
	 1rtIvSXzuaNnf9RXKrngjQULABbk3ZDXZ01YdJXECVYJAisMLUMPCAbMsJfQbJrB3O6UL
	 JfMbca5B0nJ3aUKj5pSgr6jOvdxuzVOPOIr/M4FVZROth/tS1k9ZfW2/HDEle0MS90lUy
	 XoQBC0XcP79ufmdnMf3BvHBNGjebphvRyU263MbbRxtqEMK/6ztUGVT46E0VobMNFYovI
	 JgSQ4vl4ai4JO4SYOCU4iEmyTCWgz3oOcyU7loLUWh8oRzvKmBc6KhZlsOFISRRPPAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150555;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dcHNqyHIN+NM+o7WSybb4D9iSCSwgqwBdOLBbwi5stU=;
	b=RCxJSFXkGi52NJApjeMEFMZmaQFSVrO19fDTW+pKd7c/OZAL8RCcv6XHHn1LCA0cnbgb
	 pnfFD9Y0DKOlMgRLwsD2WSy30PniwEB1xgJZRFBT5mvOYNmBIwFZgMfJFy9SW142MQVuB
	 CXPSFlbkuhK9NNVnCMIeVuG9yfckNdtncJ4EI9pFQ+dsXibWEpOfr4tFeGuMpbT/c1ek8
	 ZGe8GETQOwH8ku3ahvyejHxDroOhod+HiwMNk2E7tw2VUtKqpZg37uFi75V66HixXA7TL
	 ZTDFie+/gSo4oe8IoNNMYMGv4VGvNuQO2Oc70LdvSwWr+qTJM+0EYY5P36P6cZj1Fqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmYV03x6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17082606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 08:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmYV03x6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEEC31F0156A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 08:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150554;
	bh=dcHNqyHIN+NM+o7WSybb4D9iSCSwgqwBdOLBbwi5stU=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=SmYV03x6CIoFei1WItz6S9XUk4NwAixKmYj9MglJ4qZYuMZtKElOlEV3BgSbKFliZ
	 6IsxSUvoiqTzeV3xDcy4a1xos93Qx34+JBeXXeS4tCLlwO6Q2aPll6tzs6CY8uwB6p
	 vbAcLgukEiXCvpVOEshQREOSC8E5MFgpa1cI16iXN9WqS5vIslQjiSrTGdHoGpDweU
	 ZE7Y6pInCGhVWXcbIRvaZddx0fvshJI6LD0T9dOHXgLmKDH0p0UbADlz2kTs2efEPN
	 GHuJxBaEkd4Tjp/WkF0qe+iLtRizKImWs8sgmn+OeP3Q/Suu1LyUs9KKSSNbqMbnG2
	 8DYXVlcHRuWgg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so3258632e87.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:29:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHrtzCZMXXhAyYFgxTd8Fd1EHk0gyspFYqhuYZ6luIBZZMS2VGMlg0pNuM45bjDrCx9wi3Dt2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGGz2VsbOUHJbVVTw02O9mbj20RoRueFYX2VUAR+m4IPAD9KFg
	nTL4PGZvgmL++Sgbja8lfMptduAyYdUgFC8RKXCIP0L5hic2C3WE/O8tjC+YZIpa4XRJFvQv87P
	/FyLJA9a6HWPBWB/4rJTab/EzA7qzlzA=
X-Received: by 2002:a05:6512:3988:b0:5c1:4ef7:d9d with SMTP id
 2adb3069b0e04-5c51897dafbmr486849e87.53.1797150552952; Sun, 13 Dec 2026
 00:29:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208145335.2357050-2-wens@kernel.org> <179695259614.3148.12767890861354021550@kernel.org>
In-Reply-To: <179695259614.3148.12767890861354021550@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 13 Dec 2026 16:28:59 +0800
X-Gmail-Original-Message-ID: <CAGb2v67FBjrLQNnOWiuSmOCn873Ug7ed5erzh=KyhidjYog3AQ@mail.gmail.com>
X-Gm-Features: Aa3M54o0jCZjWO8ErUBRQwfF2w0JReB-O_Zjom-CQWVzgkvA8NHjRZ-oADjFTac
Message-ID: <CAGb2v67FBjrLQNnOWiuSmOCn873Ug7ed5erzh=KyhidjYog3AQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	aiyengar1990@gmail.com, james.hilliard1@gmail.com, 
	lorenzo.bianconi@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:29=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 1 =C2=B7 High: 2 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Critical] RX regression for normal descriptors in ring mode: the
>   hardware is given a 2032-byte buffer 2 with no valid address.
> - [High] TX regression for normal descriptors in ring mode.
> - [High] The TX fix the commit message claims is in unreachable code, and
>   the reachable overflow is left unchanged.
> - [Medium] RX regression for normal descriptors in chain mode (for
>   example dwmac-sun8i, which forces chain mode): frames of 2033..2044=E2=
=80=A6
>
> --
>
> net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor fie=
ld
>
> This commit changes BUF_SIZE_2KiB from 2048 to 2032 so it fits in the
> 11-bit normal descriptor buffer size field and is 16-byte aligned. It
> also drops the "- 1" workarounds in ndesc_init_rx_desc(),
> ndesc_rx_set_on_ring() and norm_set_tx_desc_len_on_ring().
>
> > - chain_mode.c and ring_mode.c set bmax =3D BUF_SIZE_2KiB (2048) for
> >   normal descriptors, which overflows the 11-bit TDES1_BUFFER1_SIZE_MAS=
K
> >   to 0 in norm_set_tx_desc_len_on_chain().
>
> [Severity: High]
> Can normal descriptors actually reach the bmax =3D BUF_SIZE_2KiB code in
> jumbo_frm() in chain_mode.c and ring_mode.c?
>
> stmmac_xmit() is the only caller of stmmac_jumbo_frm(), and it only
> computes is_jumbo when enh_desc is set:
>
> drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_xmit() {
>     ...
>         if (enh_desc)
>                 is_jumbo =3D stmmac_is_jumbo_frm(priv, skb->len, enh_desc=
);
>     ...
> }
>
> With enh_desc =3D=3D 0, the !enh_desc branches of is_jumbo_frm() and the
> bmax =3D BUF_SIZE_2KiB paths look like dead code.
>
> In chain mode, normal descriptors take this path instead:
>
> stmmac_xmit() non-jumbo branch
>   stmmac_prepare_tx_desc(priv, first_desc, 1, nopaged_len, ...)
>     ndesc_prepare_tx_desc()
>       norm_set_tx_desc_len_on_chain()
>
> That function still masks the full linear length and never splits it:
>
> static inline void norm_set_tx_desc_len_on_chain(struct dma_desc *p, int =
len)
> {
>         p->des1 |=3D cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);
> }
>
> max_mtu is SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), about 3.7K. Take
> dwmac-sun8i, which forces chain mode. Wouldn't a 2048-byte linear head
> still get a length of 0 there, and a 3000-byte head get 952?
>
> The truncation predates this patch. Still, the commit message says this
> patch fixes the overflow. Could the fix cap or split the head in the
> non-jumbo path, or enable the jumbo path for !enh_desc? The other option
> is to drop that claim from the commit message.

Will drop the claim.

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
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/=
net/ethernet/stmicro/stmmac/descs_com.h
> > index 9d1a94a4fa49c..2aca5d6af1092 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > @@ -57,10 +57,10 @@ static inline void enh_set_tx_desc_len_on_ring(stru=
ct dma_desc *p, int len)
> >  /* Normal descriptors */
> >  static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, i=
nt bfsize)
> >  {
> > -     if (bfsize >=3D BUF_SIZE_2KiB) {
> > +     if (bfsize > BUF_SIZE_2KiB) {
> >               int bfsize2;
> >
> > -             bfsize2 =3D min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB=
 - 1);
> > +             bfsize2 =3D min(bfsize - BUF_SIZE_2KiB, BUF_SIZE_2KiB);
> >               p->des1 |=3D cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MA=
SK,
> >                                                 bfsize2));
> >       }
>
> [Severity: Critical]
> With normal descriptors in ring mode, does this give the MAC a 2032-byte
> buffer 2 with no valid buffer 2 address?
>
> stmmac_set_bfsize() also uses BUF_SIZE_2KiB as a threshold:
>
>         else if (len > BUF_SIZE_2KiB)
>                 ret =3D BUF_SIZE_4KiB;
>
> With the new value, len in 2033..2048 (MTU 2007..2022) now selects
> dma_buf_sz =3D BUF_SIZE_4KiB instead of 2048. For bfsize =3D=3D 4096,
> ndesc_init_rx_desc() programs RBS1 =3D 2032. This function then programs
> RBS2 =3D min(4096 - 2032, 2032) =3D 2032.
>
> In that case RDES3 is never set to a buffer address:
>
> drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_init_rx_buffers(=
) {
>     ...
>         if (dma_conf->dma_buf_sz =3D=3D BUF_SIZE_16KiB)
>                 stmmac_init_desc3(priv, p);
>     ...
> }
>
> refill_desc3() in ring_mode.c only handles BUF_SIZE_16KiB as well.
> ndesc_ops has no set_sec_addr, so stmmac_rx_check_buf2_cap() returns
> false.
>
> So RDES3 stays 0 from the coherent ring allocation, or holds a timestamp
> the hardware wrote there. dwmac1000_core_init() sets GMAC_CONTROL_JE for
> mtu > 2000, so a remote host can send a frame of 2033 bytes or more.
> Would the MAC then DMA the tail of that frame to bus address 0, or fault
> under an IOMMU?
>
> The frame still completes in one last descriptor, so stmmac_rx_buf1_len()
> returns plen:
>
>         return min_t(unsigned int, priv->dma_conf.dma_buf_sz, plen - len)=
;
>
> stmmac_rx() would then build the skb with bytes 2032..plen taken from
> stale page_pool memory. With RX COE, the skb may also be marked
> CHECKSUM_UNNECESSARY.
>
> Before this patch these MTUs used bfsize 2048 (RBS1 2047, RBS2 1).
> Oversized frames spilled into the next descriptor and were discarded.
> The missing buffer 2 address already existed for MTU > 2022 (RBS2 =3D
> 2047). This change extends it to MTU 2007..2022.
>
> Should RBS2 stay 0 here unless a buffer 2 address is programmed?

Indeed. RBS2 should stay 0 regardless. RX buffer size will be limited to
BUF_SIZE_2KiB.

> [ ... ]
>
> > @@ -77,10 +77,12 @@ static inline void ndesc_end_tx_desc_on_ring(struct=
 dma_desc *p, int end)
> >               p->des1 &=3D cpu_to_le32(~TDES1_END_RING);
> >  }
> >
> > -/* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
> > +/* The maximum buffer 1 size is BUF_SIZE_2KiB, limited by the mask and
> > + * bus width alignment.
> > + */
> >  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, in=
t len)
> >  {
> > -     unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> > +     unsigned int buffer1_max_length =3D BUF_SIZE_2KiB;
> >
> >       if (unlikely(len > buffer1_max_length)) {
> >               p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MA=
SK,
>
> [Severity: High]
> Can this corrupt 2033..2047 byte TX buffers for normal descriptors in
> ring mode?
>
> Before the patch, a linear head or frag of 2033..2047 bytes was sent from
> buffer 1 alone. Now it gets TBS1 =3D 2032 and TBS2 =3D len - 2032, which =
is
> 1..15 bytes.
>
> On TX, nothing sets a buffer 2 address for normal descriptors.
> stmmac_xmit() only calls stmmac_is_jumbo_frm() when enh_desc is set, so
> the non-jumbo path is used. That path only writes des2:
>
> drivers/net/ethernet/stmicro/stmmac/norm_desc.c:ndesc_set_addr() {
>         p->des2 =3D cpu_to_le32(addr);
> }
>
> In ring mode, jumbo_frm() in ring_mode.c is the only TX code that writes
> des3, and normal descriptors never reach it. clean_desc3() only clears
> des3.
>
> Would the MAC then read the last 1..15 bytes of the frame from the
> address in des3 (0 or stale) instead of from the skb data? With TX
> checksum insertion, the checksum would also be computed over those wrong
> bytes.
>
> This needs MTU >=3D ~2019, which max_mtu allows. A remote peer could
> trigger it, for example with an ICMP echo request whose reply is 2033..20=
47
> bytes. The RK3328 board used for ring mode testing uses enhanced
> descriptors, so the tests may not have exercised this path.
>
> The alignment rationale in the commit message only covers RX buffer
> sizes (RDES1 RBS1/RBS2). Is there a reason to lower the TX buffer 1 cap
> too?

No. Will switch to FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) as the buffer size
limit in the normal descriptor TX path.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/=
net/ethernet/stmicro/stmmac/norm_desc.c
> > index d19bf7ca4db38..624290cafa68c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> > @@ -115,7 +115,7 @@ static void ndesc_init_rx_desc(struct dma_desc *p, =
int disable_rx_ic,
> >
> >       p->des0 |=3D cpu_to_le32(RDES0_OWN);
> >
> > -     bfsize1 =3D min(bfsize, BUF_SIZE_2KiB - 1);
> > +     bfsize1 =3D min(bfsize, BUF_SIZE_2KiB);
> >       p->des1 |=3D cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
> >
> >       if (descriptor_mode =3D=3D STMMAC_CHAIN_MODE)
>
> [Severity: Medium]
> On chain mode cores with normal descriptors, such as dwmac-sun8i, are
> 2033..2044 byte frames that used to be received now dropped?

That is true. This is unfortunately a trade-off to comply with the largest
DMA bus width.

> In chain mode RDES3 holds the next-descriptor pointer, so buffer 1 is the
> only buffer. The H616 measurement in the commit message shows about 2044
> usable bytes with RBS1 =3D 2047. With RBS1 =3D 2032, these frames now spa=
n
> two descriptors.
>
> MTU 2007..2022 now also selects dma_buf_sz =3D 4096, but only 2032 bytes
> are programmed per descriptor.
>
> For a descriptor that is not the last one, ndesc_get_rx_status() does:
>
>         if (unlikely(!(rdes0 & RDES0_LAST_DESCRIPTOR))) {
>                 x->rx_length++;
>                 return discard_frame | rx_not_ls;
>         }
>
> stmmac_rx() then frees the skb once it reaches the last descriptor, so
> the whole frame is lost. At an MTU of about 2011 or higher, full-size
> frames are dropped, for example an untagged 2033-byte frame at MTU 2015.
> Couldn't that stall TCP connections that send full-size segments?

This issue already exists for higher MTU values. It will be fixed by either
Arun's patch capping the max MTU value, or by multi-descriptor RX support
that I plan to send later.


ChenYu

pw-bot: cr
