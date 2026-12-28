Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798445480;
	b=qkFhBcpZyXrwNrzTff+cSqtHaG3oBfv6z0SROVVS793Myr+4qIc3XWCEMblEXUfKIAuz
	 0XSNcNRwmdul96DFv1UQgEyUJZBrHdigY0cSlC70w+QQ5z996ib9OSRjQhO7yyLZYjLZG
	 rz1ZxWGunv59QIFxCFrE198zNUn9VcHypzwKyYj69zKfNpy/8QztAQr0d/9LCGMP4RIq7
	 cRSfcpIMxZR9nwjIPW2cAufVyRikbn+rv0yxjtdqccdJV1txCJv4gtiZQFMJXg3v9nnn4
	 THNoANKSJqNNPqI+CCgZUrUv2XDu40QyxcPO9VcioCbDkd7ky3jRSlt5D8ZqP3HFShQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
	b=SUTyohHhgREa7zuw/hxzWZuXHdIpQWAe/86nrOOBNmWbGE7aLdfwx6ovqxz3PLYrxxAK
	 3vqvX7JItMskpedMR4L/erJSVT916iOR11ZQQeaIgCKL9yJm68tzMWGtX7e1tPZxuT5m+
	 PuYHHBAyvVqVnqJaXN4fjejCO/pkg+9kjWkShbCdxorBahXiXg7yx8oKV/ggHGMMvMjlA
	 zxvY5amoeqddmzlbiHj9hd5FE5uSRNLtGbhsf1MCIV2fhMSbvaVi7GfBTfP+fmrC6cxd1
	 PLvhY0xC4pnWXnnQOglb4Xs/dXR9TUjW6LPuXY3JbxuiuTgu3+crivBXATk0Jq4Zo6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UBfXM/oI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74816606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74816606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBfXM/oI
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b91f27840cso15317747b3.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 00:11:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798445479; cv=none;
        d=google.com; s=arc-20260327;
        b=dr9AvUTFLFCu/bQYIz5rdHTCa9BnXqyrbEsPnmgd1kWBH2/p7OtP94XEaQe/HPlHMf
         gac3InJKAg0t+4WYsglzcAk6z29AVrLrdCCNl/8+SYT9KOE+bUWTkuGCApZpYkv1bfH3
         Lnh1NQjv1NwENORxc1Ws6p66quY6a5/k3iwfE2+nlEpEstHxrM9LoXNCAFTKA2LS6dTg
         1gOm9hEhs2nNpWngitpRxuy8iyO8eoPYiGklVksakEW9v8HIVlNgjJ5lLOd8lD+AAzmF
         ofOdagjmpJJX8vvaCBLmykwO9g6Hl/vyoAhQR+aKJPeuvlVLyLYUlMzsGg37sSDtCVMz
         1XZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        fh=8yavorvdkQILl29qUxkLU8MuQKkCkT9/EynAaMSOo0Q=;
        b=mTvh7jaQlFbH8vKTC6vB8UKu2yDCaUGte+Eeb6WSJez+ymrvNvOKZd8uFcrdg2noDb
         XDKtTtsGiAKWJ1v2nGVk63Y9A9siLGwb0T3gWwbvfCC/tS9yxXeuUr/qygO86fzPpZba
         MZJgdd4NST/FKpjEosyTd8jIeOf6JZxvf1wHr9ZF19nqAVVx/KqnApY4eoAWWGm6E04m
         rCgICM/qQfY4TZQ050Sfm1fKG3ECU14rpwi6dY3Hc2pgatJtU/UoDQSxwSzPU5NyY4Qh
         1wsXr95IZNa05dbcUmWMMRaquR2ZDuRcn1pZikRbMxm7lKhsCMxSDSH6Hu/KO2juSPHl
         z1IA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445479; x=1799050279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        b=UBfXM/oIu2+6NsbbkvuGO88JkLJalXq467Nv7rWidO6ahH+wcpN8ps4ETbT/jtvPpr
         v1gtTV1RyejibUgiHkK3Exze1gw2QitgubaPh4QBPPtVnNckdwK9HTooHPhXoIK/qOb2
         N0RBFq2ygH0wBLAm9Pjq7f/TXJgPAyOpSN/RmC7nkFXvLgWMYVbVxwkgKbnpkD85Q9s/
         0KDnHfCZFgWY/GPY/3gUh1No4dDYDH9j2qQaj/kF+tqOylILolZ30ij616Xu46RMzvPh
         2mk6UgfgCWH2zkH8+Ax6QH0MXN/YM3pFjj0LupB2lX+zZ0vKxSetriPwbsyhkHaX0FM4
         MNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445479; x=1799050279;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        b=Xx6fIqkyNMzzUiqKBr+SFfDWb1KgdprSzHlU/RKCBKRvtew0HgMcfTMVkSCLQ7XpkF
         dcdT5NbMaMOkCk1pF8YQs+Gxh+Bti+Ov6nXRcGWkDQaZCzayMZCBI8qduIE0WCeEEGRy
         FPpb6giZWNKuoCNF7Tp4mMf7AkVCLXNxDyq8JYn9gFuHmmJvrqxORYZR6WsdufkhAMwF
         fqBI1rQTukG4GUFa1olxxKJB1xJvDd/nypcUxuCnwoqaTfNiWYWjI+68igLMpx54/+ZZ
         xHymyd54fAJtDYCmEo3s3jOht9Pi4rlvr028EdbU4AGBbzMwc1U1dFwDRB4P4hDthog6
         Tt7g==
X-Forwarded-Encrypted: i=1; AL+hErEdR4tYlWB+oIwxaX+IhTcJDirbjnkKej5Rq3bOJ5VjbHub7Qcg7FZiWRHgwY4nd9YyGI4f5+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHScMqTr6tdYteEX6K25lhJc8j3ZVQCCvpQaRUByuQmA0hrfeMF
	waN86ijwApjePQEaUzLEj9ECHlhzvwoHlfqFCGEof4DNOCacxeCs4n9X2Ub0NV03d8VEdIIjUZm
	JPuiWDaVFzQp1Pe8+lg8okiqjJIFoUDI=
X-Gm-Gg: AZFdTZdvKqAQOjENYwyjDC4TlpUzEd6MqSvHYylThuaFJa/3jwO5qSvoHE1KJSP2WdK
	3uTA7xljh070AsoU0mawmB3qaOy9RgACj7IZrclP4Gm4iymfSCrqT6Z95c0ZGLo2ln/xKE7M/H7
	ny43KdES91KPuqq33g9FtzjCAmgo1akcVX3KRAtAqH9J9Ribr+hgb96TIj1TSZefJUd5ZqctCQD
	xoPRCmkk/Wbya7yoHpKlDXWfnfwplFe7mtKyf3AtzYdPd0I6z7u9xh54XOZ8C7Bxo/CEBtOADN7
	7WfyHIF6JWrvHwDz8yzT7nsDe4k1HYGA6TbOJoh3NIXD7ajiyBb9OtNbDmm4PtCsPUu1wF0l94u
	bZKX9hhcrO6fCa/hJ/R9DYCe9Piu/Y0KjVZFyeBRTnLhcbXL7h7i3Qaj/qtI=
X-Received: by 2002:a05:690c:304:b0:8b9:2178:efdb with SMTP id
 00721157ae682-8b9217931edmr55165487b3.43.1798445479464; Mon, 28 Dec 2026
 00:11:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179801484151.179043.13385521005262785384@kernel.org>
In-Reply-To: <179801484151.179043.13385521005262785384@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Mon, 28 Dec 2026 16:10:53 +0800
X-Gm-Features: Aa3M54qqHkH5q2EOk8u_4FGZ9_cJ3zYFIFZY715gjqgW8y5KARilOte4FSYrqUY
Message-ID: <CAAwbnpfZkcwQh0j+H+45g7V2b3EPTphpDU=_RjwKx+4wwaJ5_Q@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sashiko@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:34=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete, and its commit message gives a wrong
>   reason for leaving XDP_TX unchanged.
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch's
>   premise, "A failed redirect leaves ownership of the XSK buffer with=E2=
=80=A6
>
> --
>
> gve: free XSK buffer when DQO redirect fails
>
> This patch frees the XSK buffer in gve_xsk_done_dqo() when
> xdp_do_redirect() fails on a DQO AF_XDP zero-copy queue. The goal is to
> stop leaking the UMEM frame. The XDP_TX error path is left as it is.
>
> > Keep XDP_TX error handling unchanged because it has separate ownership
> > and conversion failure cleanup.
>
> [Severity: High]
> Is the XDP_TX path really fine here? The conversion failure cleanup in
> gve_xdp_tx_dqo() only runs when xdp_convert_buff_to_frame() returns NULL:
>
> drivers/net/ethernet/google/gve/gve_rx_dqo.c:gve_xdp_tx_dqo() {
>         xdpf =3D xdp_convert_buff_to_frame(xdp);
>         if (unlikely(!xdpf)) {
>                 if (rx->xsk_pool)
>                         xsk_buff_free(xdp);
>                 return -ENOSPC;
>         }
>         ...
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
>         return err;
> }
>
> In zero-copy mode the rxq memory model is MEM_TYPE_XSK_BUFF_POOL, so the
> conversion goes through xdp_convert_zc_to_xdp_frame(). That function:
>
>   - allocates a new page with dev_alloc_page()
>   - copies the packet into it
>   - sets mem_type to MEM_TYPE_PAGE_ORDER0
>   - calls xsk_buff_free(xdp) and returns the new xdpf
>
> After that, the caller owns the page.
>
> gve_xdp_xmit_one_dqo() can then fail without taking ownership of xdpf:
>
> drivers/net/ethernet/google/gve/gve_tx_dqo.c:gve_xdp_xmit_one_dqo() {
>         if (unlikely(!gve_has_tx_slots_available(tx, num_descs)))
>                 return -EBUSY;
>
>         pkt =3D gve_alloc_pending_packet(tx);
>         if (unlikely(!pkt))
>                 return -EBUSY;
>         ...
> err:
>         pkt->xdpf =3D NULL;
>         pkt->num_bufs =3D 0;
>         gve_free_pending_packet(tx, pkt);
>         return err;
> }
>
> On that error, gve_xsk_done_dqo() only increments xdp_tx_errors, and
> gve_rx_xsk_dqo() only calls gve_free_buf_state(). Nothing else keeps the
> xdpf pointer.
>
> Does this leak the page allocated by xdp_convert_zc_to_xdp_frame() on eve=
ry
> failed XDP_TX in zero-copy mode? One example is the XDP TX ring being ful=
l
> under load.
>
> The non-XSK path doesn't have this problem. There the xdpf lives inside
> the RX buffer, and gve_xdp_done_dqo() calls gve_free_buffer() on error.
>
> Could gve_xdp_tx_dqo() call xdp_return_frame(xdpf) when
> gve_xdp_xmit_one_dqo() fails and rx->xsk_pool is set? The commit message'=
s
> statement about XDP_TX would then need updating too.
>
> > diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net=
/ethernet/google/gve/gve_rx_dqo.c
> > index b4dbfb1ba39b0..349b42d60fc2d 100644
> > --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> > +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> > @@ -687,8 +687,10 @@ static void gve_xsk_done_dqo(struct gve_priv *priv=
, struct gve_rx_ring *rx,
> >                       goto err;
> >               break;
> >       case XDP_REDIRECT:
> > -             if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
> > +             if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
> > +                     xsk_buff_free(xdp);
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. The
> commit message says "A failed redirect leaves ownership of the XSK buffer
> with the driver". Is that true for every redirect target?
>
> It is true for XSKMAP redirects and for conversion failure (-EOVERFLOW).
> For DEVMAP, DEVMAP_HASH and ifindex redirects, xdp_do_redirect() converts
> the buffer first:
>
> net/core/filter.c:xdp_do_redirect() {
>         ...
>         return __xdp_do_redirect_frame(ri, dev, xdp_convert_buff_to_frame=
(xdp),
>                                        xdp_prog);
> }
>
> For a ZC buffer, this conversion allocates a new page and already calls
> xsk_buff_free(xdp).
>
> __xdp_do_redirect_frame() can still fail after that, with -ENOENT, -EINVA=
L
> for a missing ifindex, or -EBADRQC. __xdp_enqueue() can also fail:
>
>   - -EOPNOTSUPP when the target lacks NETDEV_XDP_ACT_NDO_XMIT
>   - -ENETDOWN or -EMSGSIZE from xdp_ok_fwd_dev()
>
> The error label only traces and returns:
>
> net/core/filter.c:__xdp_do_redirect_frame() {
>         ...
> err:
>         _trace_xdp_redirect_map_err(dev, xdp_prog, fwd, map_type, map_id,=
 ri->tgt_index, err);
>         return err;
> }
>
> Can this leak the copied page on each failed non-XSKMAP redirect from a
> zero-copy queue? The driver never sees xdpf, so it has no way to free it.
>
> In that case, the new xsk_buff_free(xdp) here frees an xskb that was
> already freed. It does no harm only because xp_free() returns early:
>
> net/xdp/xsk_buff_pool.c:xp_free() {
>         if (!list_empty(&xskb->list_node))
>                 return;
>         ...
> }
>
> The core redirect error path seems to have been written for drivers whose
> xdpf lives inside their own RX buffer. It doesn't handle frames that the
> core allocated during ZC conversion.
>
> >                       goto err;
> > +             }
> >               break;
> >       }
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261219082030.725312-1-l1za0.sec%40gmail.com

Thanks for the review. Both findings are valid.

The XDP_TX path does leak the page returned by
xdp_convert_zc_to_xdp_frame() when gve_xdp_xmit_one_dqo() fails after a
successful conversion. v2 now has a separate gve patch that calls
xdp_return_frame() on that error path for zero-copy queues only.

The second issue is a pre-existing issue in the non-XSKMAP frame
redirect path. v2 adds a separate xdp patch: xdp_do_redirect() copies a
zero-copy buffer without releasing the XSK buffer, returns the copied
frame on error, and releases the XSK buffer only after the frame has
been redirected. A failed redirect therefore leaves the original XSK
buffer owned by the caller. xdp_convert_zc_to_xdp_frame() keeps its
existing release semantics for XDP_TX users.

The redirect patch's commit message has also been rewritten to drop the
claim that every failed redirect leaves the XSK buffer with the driver
and the XDP_TX ownership claim.

v2 is a three-patch series. It was built and exercised with a restricted
GVE/XSK runtime harness (no GVE PCI function or real AF_XDP socket);
details are in the cover letter.

pw-bot: cr
