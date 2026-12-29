Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798576362;
	b=kXKIAwF1hfgRu+fq//6Al6eYZkoqHkhW0A/BGOo8BUGMUQd/S6UBhHut/hy5l8W3Ls/s
	 k/8K+HJpRfVHe+mKL0r8joCsk5SbJYNQSVSoxxsE+lFVGM6ANuDQkp5JQXRhfN04dl1VQ
	 fzd8ykQJCArTVUyvFEgcPwo2YTcPwNsGN5r3i24ogUQrxgz1vZMjwSMhub+P20187FJwc
	 cFg8m0mEV9+L7/DZozam0p1Stbgj+Tghk/uz5i3mQZvaO2nJdbRNpIch6RQMh0J+X5WWR
	 sQCfNSLV7tz/5IBL/3hhi5T3MMdI8Wygw/Bqv4osMfws3RSAZNE4kRt77iK33q/LbsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
	b=e6Y2J2nwDZ/R7O/tJ6RVS+3/RHM9SNvUVylHqmgmRlELrVbhMD0RTjiAdV14eT1HiHg1
	 DoY4r7jOoe+pf1L3vobEJHr8qbtKSTG4zcE8vjDdNfGhs2OKBu7Rtq0Gv7j379eNLTKBN
	 dp6Eh6ofDPQ8K+J9toM1kVJQGa1fEnNiKLyLok4/x03V4+O2iZrX8XtBzvZGgFOlouWLR
	 eWpc8jKB6RyTbYHHHSS/kjuHY2+zTLExAUgvl1F98Nb3Vf5sHZ7JmuUA2nZp6saIBCiXT
	 21nHaUgSMkx8WDrVWAc4ARMv/7pQ1jnlXFnviX2eC2j8xeNS7MsTC9ZJWRq9wAmnSWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8aKFebo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024C4606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 024C4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8aKFebo
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866a9a463b2so3278424a34.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798576361; cv=none;
        d=google.com; s=arc-20260327;
        b=b5OQZFEbxpVmq66ZkI6Nv+oHjZFZRy5PAq4IOfE3i2lywdrsG32rhYzcP2ijwJrFaE
         uDHHVFtWKovl8NKId5j2X6PswERYH6aKBRpT2Pb4pHISnW1YnM6O2W46r3NrDTB/iw7V
         8CjCTs6Oy0EPs9lm1nVzHqO+Yvbn1J+i1mKzVJ/E+xFI+R+6wdbQ7AS175SkGsmNCfps
         HM7OEr5EwL4mhivGm2f8vu6QJQml3Azyx2DJ02mzJtJIS9ORvuYwhbX7gTHHGY+O/sXe
         KdhCX/uOpZA/MnLh/E7iA2J9f9eRlDaV4hliNuWLGag31tptZLSB2/NXXxj7k2A/aXxI
         gPgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        fh=hjt8OiQcx7LgZxs5ocDFcUbtqnvn+zYhP5ruXb/i7Pc=;
        b=fj6tdw69olax/FIKmbGrN9qqsnqO1jhI4xcpt3WeunRX1eiVZBNf3Cs0aDmReIFR02
         wrSM4IFsyNk+UTv6GJyzriq4qqzf2jF0+BM8fCT0nbxDGZ2IJUpGh5gw1aHJ4zzJwePs
         JmT49yQCEfC+a/tJj/gVq1LIju5OF2LwHQE7dSmMTK8e6ehytzcdUwCfzlgLNspn3cG3
         hPC/Uxe2JovYArIXPqoNtEDD75NhAkOYbhmVJwivYg8HUULmwRLImiM/f8iVtokyxD9t
         nK6J/N124XNMtM0Pf2DpnLTmI1EuV+r5w7hoUi9lZiVYDEYvyH5kmXGufBIsNJCe0E3O
         O6+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798576361; x=1799181161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        b=A8aKFeboLUV1bZ61Gfyt1SQIEuAmRvgKWF/gIw9x9HqVpwg94y2z89W3IE7sB+jeY+
         0jBi37StzhvsxH+y1qohN4gbVNvE7ZLwCASHoCaV2PfWkmCaNqzyOVsy+S+McWHcIS6x
         giQ1EOwHO1bZox3Q7YjiSCslI1Jt3eGK4/KPo9U0Jn9eOJHGmChWPwBijKQlEkSDsoPh
         myG0Vu+tVE8Cr5txnVyyQfwzAxW5utIW6Bcr10nqbNLMhVldDNEfrurf0poczyZNYXXj
         QRYWf+CAf1fQjya2quiR3Mcu3PnDGO9Q7gKFtzEyvfUFRpZW+QrzqjAr+DYUdMqUbsOQ
         BOnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798576361; x=1799181161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        b=Zo6wPNe9LKNRECmC/yZjmX4OwyRA0dxvqOpgDnxK+m03NDbCrewAi8ze1uvR4QyXhA
         tdYpOWrQRCqa/D2Y6KxQpR9PPHvjw7J1dlAyYCh1VlRxkrZTVQmEd1ENXlECnMxR76SU
         gw/rhQF4OR7oZUG7CEA0aj+n5guCIMe7mB8JKdZ6CVLCynl2m+9yu6gFSoWGi3zr7Yxx
         NiNUFqxoaHUUQZOycecE3Wb/XHoa1xFwWBZ52Gv5NgPLPtC8uEEqrFBcPV4CQVyfP95c
         RnplHthdBWurDrBNAumVlelnSTa3nwcJ4zwJM3DX3wgLXX4Nr5t3YD1xhEA21TzepMJm
         3a0w==
X-Forwarded-Encrypted: i=1; AL+hErFHvK0oMJpbaYz0v0bGvYvEm211NI0uqUucih+I4NQBtl95ymDEf49Ep+p+Iic2PHvQeuTmYwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJrZO7M65sp98wMB0/yLsywDJPPY6h9uIZo4YVAGtUOb+tvTJ8
	s2DxjsIzkrRt846cZVzqvP44Fqm4r6fR0S4dnLj0tYM5JdjNZD7mkGH9rBtwugJ4n6jbuSO924h
	vrK8sdz0muLqfIDX4bM/mYY6TfX6rIL0=
X-Gm-Gg: AZFdTZdHshTC9OgmkHD2SRF8CXAQwztxaHdqUYlE2+5aTOzhl0t+rnTN3Gaixy1Lr7I
	PHndhxt8QzKLOrLzLRjcIeUZQkQtNFuXwO7KvTdWqlst51bNnxqWuZEYkhHvzByLxpMQ9K+pIXk
	ci8BUef0Jmy9EfGQyczDdfEvMOHmJoDZRwL8MWheXDBsANXKa/kWtGzPMYUahyVQfVr5e9gTmUQ
	7ZCdS3FfWeCCqlicwnpLAD4ZmU6emMMhvQkjNZkmeV3LwwewbPLVDereMAsTMBHWW6pfErHq0Xh
	N9dSRHDhz+Lv+CqWxkjNV1hdpRrWDTpARmj6PHn4SFgw+FkfxwweZExlwHZ/ulWag4Gt4uU5PTi
	qTLD5toHLYJtJ/bPhnlO+DQuOGT7gG9ui6AMp9M64vXIbvoxH5vmvb2+KBV2IgSihrLUpffEd3/
	vlNV9YEbtkpeyh
X-Received: by 2002:a05:6820:1891:b0:735:5e86:a959 with SMTP id
 006d021491bc7-73ac5248e57mr20400789eaf.38.1798576360713; Tue, 29 Dec 2026
 12:32:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218072605.64955-1-devnexen@gmail.com> <179770319285.3147.13571522478618520266@kernel.org>
 <willemb.26ccdb186d41b@google.com>
In-Reply-To: <willemb.26ccdb186d41b@google.com>
From: David CARLIER <devnexen@gmail.com>
Date: Tue, 29 Dec 2026 20:32:29 +0000
X-Gm-Features: Aa3M54riFj40IdqGZiyM7L_nQx5ZLLV4NCvtqZEfkP9UHSo4OrG6mRqJd_pXRH0
Message-ID: <CA+XhMqzp-XkyNiWBbD3TbvbC7j=4J5KJ5ZmCRMLuc2FG2+c8vg@mail.gmail.com>
Subject: Re: [PATCH net] net: dst: release the child of an xfrm queueing bundle
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, steffen.klassert@secunet.com, 
	netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	herbert@gondor.apana.org.au, ipsec@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 29 Dec 2026 at 19:38, Willem de Bruijn <willemb@google.com> wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] net: dst: percpu_counter UAF in dst_count_dec() during IPv6
> >   netns exit
> >
> > --
> >
> > > diff --git a/net/core/dst.c b/net/core/dst.c
> > > --- a/net/core/dst.c
> > > +++ b/net/core/dst.c
> > > @@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
> > >
> > >  static void dst_destroy(struct dst_entry *dst)
> > >  {
> > > -   struct dst_entry *child =3D NULL;
> > > +   struct dst_entry *child =3D xfrm_dst_child(dst);
> > >
> > >     smp_rmb();
> > >
> > > -#ifdef CONFIG_XFRM
> > > -   if (dst->xfrm) {
> > > -           struct xfrm_dst *xdst =3D (struct xfrm_dst *) dst;
> > > -
> > > -           child =3D xdst->child;
> > > -   }
> > > -#endif
> > >     if (dst->ops->destroy)
> > >             dst->ops->destroy(dst);
> > >     netdev_put(dst->dev, &dst->dev_tracker);
> >
> > [Severity: High]
> > This fixes the leak, but it also means the IPv6 child route of a
> > queueing bundle is now released from inside dst_destroy_rcu(), and I
> > think that can run after the per-netns IPv6 dst counter is gone.
> >
> > During netns teardown, xfrm_net_pre_exit() -> xfrm_policy_flush() ->
> > xfrm_policy_kill() purges polq.hold_queue. Freeing those skbs drops
> > the DST_XFRM_QUEUE bundles through dst_release(), which queues
> > dst_destroy_rcu() with call_rcu_hurry(). ops_undo_list() then only
> > does synchronize_rcu_expedited(), which does not wait for queued
> > callbacks. It then goes on to ip6_route_net_exit(), where
> > dst_entries_destroy(&net->ipv6.ip6_dst_ops) frees the percpu counter
> > and clears fbc->counters. The rcu_barrier() in cleanup_net() only
> > comes after ops_undo_list() returns.
> >
> > When dst_destroy_rcu() finally runs, xfrm6_dst_destroy() drops
> > xdst->route, and the new dst_release_immediate(child) drops the last
> > reference on a counted IPv6 route (for example one from
> > ip6_rt_cache_alloc() without DST_NOCOUNT). dst_count_dec(child) then
> > calls dst_entries_add() on net->ipv6.ip6_dst_ops, and
> > percpu_counter_add_batch() dereferences freed or NULL per-cpu memory.
> >
> > Before this patch the child was simply leaked, so this path was never
> > reached for queueing bundles. Commit ac888d58869b already pointed out
> > the same gap for bundles with dst->xfrm set. This change extends it
> > to DST_XFRM_QUEUE bundles, which only need xfrm_larval_drop=3D0 and an
> > IPv6 policy without states. With user namespaces that looks reachable
> > by an unprivileged user tearing down its own netns, and it would
> > oops the host.
>
> This sounds plausible, that the bug is real, but the fix increases
> severity from mem leak to oops. PTAL.
>
> pw-bot: cr
>
> > Switching to dst_release() for the child would not help, since the
> > count is still dropped from an RCU callback after
> > ip6_route_net_exit(). How do you want to close this? Something like
> > an rcu_barrier() before the IPv6 route counters are destroyed, or
> > releasing the child outside the RCU callback? Either way I think this
> > needs to be handled together with the leak fix rather than after it,
> > given the stable tag.
> >
> > --
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261218072605.64955-1-devnexen%40gmail.com
>
>

Hi Willem,

Thanks for looking. I had a closer look and I think the bot is wrong
here: it missed that unregistering loopback already does an
rcu_barrier() in netdev_run_todo(), after the hold queue is purged and
before ip6_route_net_exit(). So the bundles are long gone when the
counter is freed.

I also tried it in a KASAN VM, tearing down 40 netns with IPv6 packets
still queued. No splat, and every bundle was destroyed before the
counter. Without the patch, all those routes leak.

Happy to send a v2 with this in the commit message if you prefer.

Cheers
