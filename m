Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269360;
	b=g0If6obJm0o0qp3t+kgA6kUPKsn/jZxb3IS+bLQDETEeM5vueRmpn+C0qQakyR04dGWe
	 7SPr1sG7MGde/yB/+cnFIf8OJk7rnjG9ArmAiYMrKB70pq+tW8ztVYuOteI9C3EfLuGnX
	 5q5muU33jvDXBSp56h2mePbYqde1delgWC+4dxS2uZpyWaM+u3tv2B0tyqdzrMHZ9WdHN
	 /N+MPF0NbVsPYJ1T65apRQyD1n0M1FWgqFUEBXkJDCqiQIdXE0Od9xdRzNSSPu/unD/2V
	 nlSrmQxrnEVbkawrCilB+0OtDTzkQOMl0hwkZYhI3syDjm0kfNpevDNsiZdOH/yy6bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l2ewSeDSR2ewxgQzZCBYAMzUEOozDwfbDs6P/OemqGY=;
	b=ojVpPswGr97wVE2nIVQkRTYE8hFHfXlfGV1iSbkmzl4x91iA544WuEqHRbCAUv8TFHYB
	 yJFpO9nurb3+LZUIDVCnkb08NfttwR8/wqnE32WidAw1eM6pLLBwHI2Hh8rWBGvgXgaD8
	 cLdLn/sk7IJLlVaNR/QOQwlrif8gouM7k4biVDtAcdYsENuYjUyKBuRZ3kQcb/OH54l7B
	 TaLuFtKJuedr1Su6F51Ydv2rnSnmIBI0v0TugCZ+72uKhdZWwjViN3pJ8jPxWHVeBCC03
	 LBzTSPrreLge/Yve/sUo+9u3olcrDjITpLw/DheGWCj1k24u/BS7j5GZV8j+fna3cNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBlJKhku;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF50606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBlJKhku
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e647b688a3so174448b3a.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:29:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269359; cv=none;
        d=google.com; s=arc-20260327;
        b=Ikcad9NrRUFqvDGbfKSVzCueujBMbW1brT3ZP5qX201kOigMDvHaAT4qE/YBIioEMA
         IRzVMJMtrHjsNVIfNGKzfIdOVpzpt5GA3ql7F6snZQV3X423GJDQUqpYmZYVqKxNVnM6
         UuLiErw9tgZfUiGKfhtnSt3WTEICylV5TETR9qJLQp6lZI/ZOdbFaOo2gJ56LsjbhWTd
         xql/IkW0u+KjkOktZDuMFgX/NUfdo2ab4uuMDsu2wuMcMplFUtQBX8wXYRnAaft25oTt
         f4qZnZM5lHdb30kzx27ug5KQMSk6654T/1s36k2CjhkF+XP4kqFny0/hDON7DTYkrIue
         +K5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l2ewSeDSR2ewxgQzZCBYAMzUEOozDwfbDs6P/OemqGY=;
        fh=WXwPp8nvJhpNvNLo0CcVjSCkZH4XIFTKJBpSYSoRtJQ=;
        b=VA1KWNTmvUhHCnXwMFGuK2UuJ6pX1MSvILlNVKv9rjGLCc2ig5PhIamlT4e5EmBotK
         KSxC9Tz1KRBLVfbvdjVJmb/nZ1cuN0CuAEXaMYhhvX7rQDP0+EAt10Ys1owge8vsnQr4
         2x+SpIMv6hGl0GVaeYIMK/rfzcz3znos0vppsscN2Z9QwPre7Cxeb4qdnRSVvpU18Kox
         68suDsIta6htm/e+98KB4EX+chzxakYWy8HED8Jg5tRcFeNPE0fpMgpF3lAs0Fv6CNWS
         +ZTTltJDpmZd8dri1mRtbWlpoR0KdWocND8AKR5NCZwY8r3S+5FJEUnSatkFS3HJRs9y
         QyCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269359; x=1797874159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l2ewSeDSR2ewxgQzZCBYAMzUEOozDwfbDs6P/OemqGY=;
        b=bBlJKhkud0b3IIxMeGmdCanItw9HsKnJFa2UEsvOx0HgyYUOH7AEGkeaZRU0aPYmp/
         W3lUSEn5nImCvKfBdsF091NxaehuIrjBB48NyGob8LgmulOclXLO09EmXu0h+ISGjO/h
         yXqrKD218TONsg5ad2sEcOZYdMBzbu8LmtZn0Xr1UKHCS+jQyESyd3pqhoJYsdvnMHyk
         KWOJcraILwXEsHVgMVn8VCidDRcZVViOk+uTjFrsuuKX7EuqVdId6vhxqOP8bjlQmo7T
         9/ItQR+oKh3NPLaKH24BPBR1DKq/h4Bg8RKKb10rRMSx/lZ4bbRNSlj/5B1iug86dJYJ
         RAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269359; x=1797874159;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2ewSeDSR2ewxgQzZCBYAMzUEOozDwfbDs6P/OemqGY=;
        b=dVPdR33nR2i4WHsN0EPXx59pW5PBT9KXGuO95t633+ck+XqX8k8q1f319QZlRONpdN
         JIIcCERrx19DXzP4V5w6z+cxzrtZvPKCpKTxHLuPLtnMOWK7tfJo7yKQ2BlPTZgvyfrw
         GT+o+qrgdYDQsy19uxowntBk8nT+1jsR3VtiD6IPzQpwmAOhBtU1nY1nCadyXrv+7KIs
         ngxwwqa5HYdzA+OPJouF8eHmcUfeAAHlBSNyvaP4RIf7H3kDDzFp1y6fJStHnRlCN7oj
         LaN4pY5J/P4Pjtfn5Bjcz1SmBufmCbqlNiORrS7FAduNA9C2Z/ak2oVNmckgreLQjcmo
         c3Sg==
X-Forwarded-Encrypted: i=1; AL+hErGIFRHubyEWbLbYvhf9/7INWHZLDuwSh6OF+MUnlocANDyjmsXMQcJ7SB9j2drz/7OCjVhc7So=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUDlArfeXZNaoH0YGFTy8+nAl9mzjCKPa2yPlhIcebjcFiZr1d
	5k44Y7LODi+3TfGlcU4wQUk78nSmKMNFxkTVYCT0a4Wd2sRcNtGdzQPyErb2/R5OSimt5eDB9BV
	4tiw8UA7uc3bIcRuksBiWOqy6h4jpLZo=
X-Gm-Gg: AZFdTZcJnFQpBm215HvjkBOrvreHSOLr77mwkFFSyYaeQUQv2ARFK3OSOFmwoCV4une
	TTLhsbK+2ogW5NA7va/Z1pz60vpFJhqB5uNNn+M0HrtwFdHScTVAmirt9Vjxbee4TaMLpDqOCJB
	lDPrh6tU8s8iOd+eorxn8XW8wEmTZHDjG5e0R92Q7y2rN4zKn5G+vHgSKANY7x3gaiobSolUQF/
	O/59TdkpdHVKASC9qRAH9/oF8TqrhWFEXcJsYBGe2GqQo64ahIT1I8bJiMrTLXiRJC171WXQVtM
	O3ywup1ZD9jk5lSLNdTo9CzBaVA9+t26UYWEhj7rv40sn9/+krD3v+zJl0vDFJOHTPr1lj09nHM
	CldR+hzNrDTGnu7VqGbKoh9L2H3/jlx6rV1PfZlB3+F+AvgO5P7Tu4aBlKg==
X-Received: by 2002:a17:90b:1b0d:b0:3ac:3cdc:49c3 with SMTP id
 98e67ed59e1d1-3b92b48e9f6mr561678a91.21.1797269359181; Mon, 14 Dec 2026
 09:29:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com> <179726568202.3136.2282152950229257696@kernel.org>
In-Reply-To: <179726568202.3136.2282152950229257696@kernel.org>
From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Date: Mon, 14 Dec 2026 18:29:06 +0100
X-Gm-Features: Aa3M54qp4b5jqaVlTMCmrD46hl0GUrMotXDuhmQejg30h1Fh_da8yY9ztiazOqo
Message-ID: <CAMUy8CRc3mGLiYRO5f14DsFkn54mGu6xASDx3kWF9BGr7eVUcg@mail.gmail.com>
Subject: Re: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in
 the CN9K refill
To: netdev-bot+sashiko@kernel.org
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com, 
	sbhatta@marvell.com, bbhushan2@marvell.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, sumang@marvell.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the detailed review.

On the identity assumption ( pool->xdp[--xdp_top] ): agreed that it is
pre-existing, not introduced here. The stack exists because the NPA
pool is LIFO ( otx2_pf.c:3299 : "NPA's pool is a stack"), and tracking
buffers that way is shared across otx2_rq_aura_pool_init(), CN9K and
CN10K. Replacing that driver-wide tracking with a  cqe->sg.seg_addr
lookup is a separate change; this patch is intentionally scoped to
removing the spurious  + OTX2_HEAD_ROOM  offset in the CN9K refill
path so it matches init and CN10K.

On the commit message: agreed that the pre-fix DMA window started 128
bytes deeper in the UMEM chunk and could run past the chunk end when
combined with UMEM headroom; this patch removes that 128-byte shift,
while bounding  lpb_sizem1  by the XSK frame size is a separate issue.

On the pre-existing issues on the same path: I agree they are real,
and they matter more than the offset this patch removes. This fix is
simple and self-contained, whereas the zero-copy verdict bugs
(uninitialised  xdp , missing copy on  XDP_PASS , unconverted frame on
 XDP_TX , and missing  xsk_buff_free()  on a failed  XDP_REDIRECT )
are more involved and belong in a dedicated 3-patch series. I have
that series ready and will send it next; like this one, it is not
tested on hardware, only by reading the code and with the userspace
model. If you would rather review everything together, I will repost
this patch and those three as one series of four.

Reachability: confirmed, and thank you for checking it.  otx2_probe()
advertises  NETDEV_XDP_ACT_XSK_ZEROCOPY  on every device and the CN9K
ops table routes refills to  otx2_refill_pool_ptrs , so CN9K can reach
the code this patch changes.

Thanks,
Pierpaolo

Il giorno lun 14 dic 2026 alle ore 17:28
<netdev-bot+sashiko@kernel.org> ha scritto:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 (1) =C2=B7 High: 1 (2) =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix assumes the xdp_buff popped from the software stack
>   (`pool->xdp[--xdp_top]`, otx2_txrx.c:1518) is the buffer the NIX=E2=80=
=A6
> - [Low] The commit message understates what the CN9K bug did.
>
> Pre-existing issues:
> - [Critical] In otx2_xdp_rcv_pkt_handler() (otx2_txrx.c), `struct
>   xdp_buff xdp` is declared with no initializer (line 1505).
> - [High] Teardown frees stale XSK buffer slots.
> - [High] The NIX write window is not limited to the AF_XDP frame.
>
> --
>
> octeontx2-pf: Do not add headroom to XSK buffers in the CN9K refill
>
> When the RQ is backed by an xsk pool, this patch makes
> otx2_refill_pool_ptrs() push the raw XSK buffer address into the aura
> instead of bufptr + OTX2_HEAD_ROOM. This matches cn10k_refill_pool_ptrs()
> and otx2_rq_aura_pool_init(). The aim is for the CN9K zero-copy receive
> path to read packets from the address the hardware wrote to.
>
> > The zero-copy receive path ignores cqe->sg.seg_addr and uses xdp->data =
as
> > the start of the packet, so on CN9K every packet received after the fir=
st
> > refill is read 128 bytes before the address the hardware wrote to: the
> > program sees stale UMEM content at the front of the packet and data_end
> > cuts off the tail.
>
> [Severity: Low]
> Does this description leave out part of the pre-fix impact?
>
> Before this patch the NIX was handed xdp->data + 128. Separately,
> otx2_rq_init() tells the hardware each buffer holds DMA_BUFFER_LEN(rbsize=
)
> bytes, whatever the XSK frame size is:
>
> otx2_rq_init() {
>     ...
>         aq->rq.lpb_sizem1 =3D (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;
>     ...
> }
>
> Take a 2048-byte aligned chunk with any non-zero UMEM headroom. xdp->data
> is then at chunk + 384 or later, so the pre-fix write started at
> chunk + 512 or later.
>
> A full-size XDP frame is around 1530 bytes: MAX_XDP_MTU plus
> OTX2_ETH_HLEN, plus an 8-byte timestamp when enabled. So the device write
> could run past the end of the chunk into the next one.
>
> Jumbo MTUs don't trigger this, because otx2_xdp_setup() and
> otx2_change_mtu() cap the MTU at MAX_XDP_MTU while XDP is attached. The
> trigger is UMEM headroom.
>
> Could the commit message mention that the bug also caused device writes
> outside the UMEM chunk? It could also say that this patch reduces that
> overrun by 128 bytes rather than removing it. That would help stable
> triage.
>
> > diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/d=
rivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> > index 90af9b9044aa0..e0eca3e9126dd 100644
> > --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> > +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> > @@ -442,7 +442,9 @@ int otx2_refill_pool_ptrs(void *dev, struct otx2_cq=
_queue *cq)
> >       while (cq->pool_ptrs) {
> >               if (otx2_alloc_buffer(pfvf, cq, &bufptr))
> >                       break;
> > -             otx2_aura_freeptr(pfvf, cq->cq_idx, bufptr + OTX2_HEAD_RO=
OM);
> > +             otx2_aura_freeptr(pfvf, cq->cq_idx,
> > +                               cq->rbpool->xsk_pool ? bufptr :
> > +                               bufptr + OTX2_HEAD_ROOM);
>
> [Severity: High]
> Does this fully fix packets being read from the wrong address? The ZC
> receive path still picks the buffer by popping the software stack, not
> by looking at cqe->sg.seg_addr:
>
> otx2_xdp_rcv_pkt_handler() {
>     ...
>         if (pool->xsk_pool) {
>                 xsk_buff =3D pool->xdp[--cq->rbpool->xdp_top];
>     ...
> }
>
> otx2_xsk_pool_alloc_buf() tracks buffers only by their position on the
> stack:
>
>         pool->xdp[pool->xdp_top++] =3D xdp;
>
> The two only stay in step if the hardware consumes aura pointers in
> exactly the order software pops them.
>
> otx2_napi_handler() handles the pend_cqe count that
> otx2_nix_cq_op_status() snapshotted, and only then refills:
>
>         if (rx_cq && rx_cq->pool_ptrs)
>                 filled_cnt =3D pfvf->hw_ops->refill_pool_ptrs(pfvf, rx_cq=
);
>
> Suppose a packet arrives after the snapshot but before the refill. With
> the same LIFO aura model the test harness uses:
>
>   software stack [A,B,C], aura [A,B,C]
>   pkt1: hardware takes C, NAPI pops C
>   pkt2 arrives after the snapshot: hardware takes B, aura is [A]
>   refill allocates D: software [A,B,D], aura [A,D]
>   next poll: pkt2's CQE pops D, but pkt2 was written into B
>
> D then delivers stale UMEM content to the socket. Its DMA address is
> still posted in the aura, so the NIC can later write into a frame that
> userspace owns. If userspace reposts D through the fill ring, can it end
> up in the aura twice?
>
> Would looking up the xdp_buff from cqe->sg.seg_addr be more robust here?
> After this patch this applies to CN9K as well as CN10K.
>
> [Severity: High]
> This isn't a bug introduced by this patch. Now that CN9K also hands the
> hardware xdp->data directly, is the NIX write window bounded by the XSK
> frame size on either chip?
>
> otx2_rq_init() programs:
>
>         aq->rq.lpb_sizem1 =3D (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;
>
> otx2_get_rbuf_size() returns either ALIGN(rbuf_size, 2048) or
> rx-buf-len + 128. So the hardware assumes at least 1920 bytes per buffer,
> and xsk_pool_get_rx_frame_size() is never consulted.
>
> otx2_xsk_pool_alloc_buf() also rounds the start address up by as much as
> 127 bytes:
>
>         *dma =3D OTX2_DATA_ALIGN(xsk_buff_xdp_get_dma(xdp));
>
> xdp_umem_reg() allows UMEM headroom up to roughly 1344 bytes for
> 2048-byte chunks. With a headroom of 300, xdp->data lands at chunk + 640,
> which leaves 1408 bytes. A full-size XDP frame is around 1530 bytes.
>
> Can the NIC then DMA past the end of the chunk into the next chunk, or
> past the end of the page or the UMEM? Without an IOMMU that would land in
> an unrelated physical page.
>
> The ZC path also doesn't clamp data_end to the frame:
>
>         xsk_buff->data_end =3D xsk_buff->data + cqe->sg.seg_size;
>
> Could a BPF program then access memory up to data_end beyond the frame,
> possibly past the end of the UMEM vmap?
>
> [Severity: Critical]
> This is a pre-existing issue on the same ZC receive path. The XSK branch
> of otx2_xdp_rcv_pkt_handler() never initializes the local xdp:
>
>         struct xdp_buff xdp, *xsk_buff =3D NULL;
>         ...
>         if (pool->xsk_pool) {
>                 xsk_buff =3D pool->xdp[--cq->rbpool->xdp_top];
>                 ...
>                 act =3D bpf_prog_run_xdp(prog, xsk_buff);
>                 goto handle_xdp_verdict;
>         }
>
> The verdict code then uses xdp instead of xsk_buff:
>
>         case XDP_PASS:
>                 *metasize =3D xdp.data - xdp.data_meta;
>                 break;
>         case XDP_TX:
>                 ...
>                 xdpf =3D xdp_convert_buff_to_frame(&xdp);
>
> For XDP_TX, xdp_convert_buff_to_frame() dereferences xdp.rxq and writes
> an xdp_frame at xdp.data_hard_start. Both are uninitialized stack. Can
> this oops, or write to arbitrary kernel memory?
>
> XDP_PASS returns false, and so does a failed xdp_do_redirect() on
> xsk_buff. In both cases otx2_rcv_pkt_handler() goes on to build an skb
> from the UMEM page:
>
>   - otx2_skb_add_frag() calls skb_add_rx_frag() on that page without
>     get_page().
>   - The skb is marked for recycle.
>   - skb_metadata_set() gets the garbage metasize.
>
> The UMEM page isn't a page_pool page, so freeing the skb drops a page
> reference the driver never took. Can repeated XDP_PASS packets underflow
> the refcount of a pinned user page and free it while it is still mapped?
>
> The popped xsk_buff is also never freed or returned, so the UMEM frame
> appears to leak.
>
> XDP_PASS is the usual fallback in AF_XDP programs, for example
> bpf_redirect_map(&xsks_map, idx, XDP_PASS). So once a ZC socket is bound,
> ordinary remote traffic looks able to reach this.
>
> [Severity: High]
> This is also a pre-existing issue. Can teardown free XSK buffers that the
> driver no longer owns? The receive path pops a buffer without clearing
> its slot:
>
>         xsk_buff =3D pool->xdp[--cq->rbpool->xdp_top];
>
> otx2_free_aura_ptr() then frees every non-NULL slot up to xdp_cnt:
>
>         for (idx =3D 0 ; idx < pool->xdp_cnt; idx++) {
>                 if (!pool->xdp[idx])
>                         continue;
>
>                 xsk_buff_free(pool->xdp[idx]);
>         }
>
> Slots above xdp_top still point at buffers that were already redirected
> to the AF_XDP socket, or already freed. For a redirected buffer,
> xp_free() puts it back on pool->free_list.
>
> The XSK pool stays bound across ifdown/ifup, ethtool -G/-L and MTU
> changes. That gives this sequence:
>
>   otx2_stop()->otx2_free_hw_resources()->otx2_free_aura_ptr()
>   otx2_open()->otx2_rq_aura_pool_init()->xsk_buff_alloc()
>
> which can hand a user-owned chunk back to the NIC. Could the NIC then DMA
> into a frame that userspace is still reading? And if userspace also
> reposts that frame through the fill ring, could it be posted twice?
>
> In unaligned mode the same head might also be handed out twice. Releasing
> it twice could then push free_heads_cnt past the end of free_heads.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210155502.270174-1-pierpaoloiannelli18%40gmail.com
