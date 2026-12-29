Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573137;
	b=Bqy9t17hpkf3zEzDAPe7KIiOuiZGc+RBRNsDWX8dxSZv8sTPfYu6z3Xc+9maqv1bRrSW
	 pEzOrtdlQJvczOBxsOotRRxC8kHNAV0ahSZhnCtqfTEYpXc1D1dRhA0+mBFNZijTINKSa
	 ZsMvABJ5b8hhq79KWaJdYBP8sgY5DwleLYcaCkwhUNxSUBdEx6hGnmcO32jL98hymasaP
	 u2ICNswkQGfNvUhP1koylA3pst6FJDHh+znoSXxlF0yBVSFd9r/FTMe6JW0/UvC7tVU6h
	 y5oKjsK3+yZAynAtMSW4pxNNUt25NXtvbP0WwORxrYu2E1RrNsJ7/e1EbP1YMN/s+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
	b=CWaP/FBWGsJLktdxrOH3Qw0p4pnSwcl5btCeyCIvahwI+lC4IVORPQ4Z1tCVhXW+MsrV
	 dcG8gkqQKTETqH/yHk9JD2n1YS/LVAsNxGLF0etXK7ls965V/YZuFR6M3pHJF4GdH96KA
	 U4VudD2u5k3dhQ94eL/G6BgjMdVBqLCkHjDVACiIAgrU+kqln5HXJdCewkF39JZzXTAgp
	 6mUAiOwiLPNQgbpF9DU0sKxC+NT9kIgkaTk0p8S5rdE6Kulm0DFC+hfx8ffny+P88LAtP
	 TzTyIh8eDD5gLLnAd1W+IUeksTvSFnifu69mJD1JDW3m6z411XcHAsa9LC8Z0x+BUcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faz4qRBG;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BEB606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BEB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faz4qRBG
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eae7c48b3so95281341cf.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798573135; x=1799177935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
        b=faz4qRBGA6CQk4QiKRyEUD16u4pieO1vga1gyjXO9ca1xWIz92s4M9hXGpKKOvjpKR
         4EVuo8leFJCRE08FGE/vYUxLEyMl2XZxybNqAnuBLlVJ9L3Hz75Lx6TS7P95biLptRMQ
         XWpna/VWThVbV0y9R44EzOoUddLq1Mr1HRZ0NVAOeqTs4ZeztqNFuVIlECyCBA4w9s4p
         CRiREYOAAyY8UZzAub5NaqWw401qvdA9sLF2fHkBBrbhO8o0IGrnAi4pgm6a76gjzLSG
         j9EQZlaWXaBy9xOdIScr/RZf3jtDje5Z8nIyLNJHDzccc/lKK8DKU6kHVYF71etAFaCV
         cNkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573135; x=1799177935;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
        b=UGO1+1WqwPlDOjraHufOSdW0ZCdvdQ0k1JloSEfMdwFdvroyIJnE5FXBeAYmtkOGUO
         uL4TpiELOy3/QaOcFtBRP6nMQfBVE4mcWR4K46kgeTF8z/EaYNEXez4/L9bsxEFahD1z
         8RSBQ5Yc58XzcbZvEkOcXGKIjfY2aUNk3rzCP/qximDkinvy4SDjnNnGrQeD6SQNgW0Q
         t2Na1yc0qgBQA/EOoMGMVshiUwV2zhL0l1GdokzaqmZIby+bhnFmpQp5P8doYqFs0hWc
         6KaLdFrSV9KVatIbu0RMY5g2/gDVW/1WqE15DNBhxKwiMxIDLxiU5lR0D2Al9Y4BNsBQ
         KJ0A==
X-Gm-Message-State: AB4q+uGQefGdDuyGMtrF3zfaWZ5i3g+zJl+/mXodjtWri2Kxb5AqfUx/
	f5iJbPPQnVV+MUYKgHqiGmdALIHnvr7LzRGA3EjZcaF8cUHm2gaQ4KywtUOMT+wxWbqGEo93hI0
	CaLmiolIBGw==
X-Received: from qtbnb9.prod.google.com ([2002:ac8:6549:0:b0:55d:45b5:2613])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5d16:0:b0:560:2320:8ab3
 with SMTP id d75a77b69052e-5608f42f170mr396301341cf.3.1798573135289; Tue, 29
 Dec 2026 11:38:55 -0800 (PST)
Date: Tue, 29 Dec 2026 14:38:54 -0500
In-Reply-To: <179770319285.3147.13571522478618520266@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072605.64955-1-devnexen@gmail.com> <179770319285.3147.13571522478618520266@kernel.org>
Message-ID: <willemb.26ccdb186d41b@google.com>
Subject: Re: [PATCH net] net: dst: release the child of an xfrm queueing bundle
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, devnexen@gmail.com, 
	steffen.klassert@secunet.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	herbert@gondor.apana.org.au, ipsec@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] net: dst: percpu_counter UAF in dst_count_dec() during IPv6
>   netns exit
>=20
> --
>=20
> > diff --git a/net/core/dst.c b/net/core/dst.c
> > --- a/net/core/dst.c
> > +++ b/net/core/dst.c
> > @@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
> > =20
> >  static void dst_destroy(struct dst_entry *dst)
> >  {
> > -	struct dst_entry *child =3D NULL;
> > +	struct dst_entry *child =3D xfrm_dst_child(dst);
> > =20
> >  	smp_rmb();
> > =20
> > -#ifdef CONFIG_XFRM
> > -	if (dst->xfrm) {
> > -		struct xfrm_dst *xdst =3D (struct xfrm_dst *) dst;
> > -
> > -		child =3D xdst->child;
> > -	}
> > -#endif
> >  	if (dst->ops->destroy)
> >  		dst->ops->destroy(dst);
> >  	netdev_put(dst->dev, &dst->dev_tracker);
>=20
> [Severity: High]
> This fixes the leak, but it also means the IPv6 child route of a
> queueing bundle is now released from inside dst_destroy_rcu(), and I
> think that can run after the per-netns IPv6 dst counter is gone.
>=20
> During netns teardown, xfrm_net_pre_exit() -> xfrm_policy_flush() ->
> xfrm_policy_kill() purges polq.hold_queue. Freeing those skbs drops
> the DST_XFRM_QUEUE bundles through dst_release(), which queues
> dst_destroy_rcu() with call_rcu_hurry(). ops_undo_list() then only
> does synchronize_rcu_expedited(), which does not wait for queued
> callbacks. It then goes on to ip6_route_net_exit(), where
> dst_entries_destroy(&net->ipv6.ip6_dst_ops) frees the percpu counter
> and clears fbc->counters. The rcu_barrier() in cleanup_net() only
> comes after ops_undo_list() returns.
>=20
> When dst_destroy_rcu() finally runs, xfrm6_dst_destroy() drops
> xdst->route, and the new dst_release_immediate(child) drops the last
> reference on a counted IPv6 route (for example one from
> ip6_rt_cache_alloc() without DST_NOCOUNT). dst_count_dec(child) then
> calls dst_entries_add() on net->ipv6.ip6_dst_ops, and
> percpu_counter_add_batch() dereferences freed or NULL per-cpu memory.
>=20
> Before this patch the child was simply leaked, so this path was never
> reached for queueing bundles. Commit ac888d58869b already pointed out
> the same gap for bundles with dst->xfrm set. This change extends it
> to DST_XFRM_QUEUE bundles, which only need xfrm_larval_drop=3D0 and an
> IPv6 policy without states. With user namespaces that looks reachable
> by an unprivileged user tearing down its own netns, and it would
> oops the host.

This sounds plausible, that the bug is real, but the fix increases
severity from mem leak to oops. PTAL.

pw-bot: cr

> Switching to dst_release() for the child would not help, since the
> count is still dropped from an RCU callback after
> ip6_route_net_exit(). How do you want to close this? Something like
> an rcu_barrier() before the IPv6 route counters are destroyed, or
> releasing the child outside the RCU callback? Either way I think this
> needs to be handled together with the leak fix rather than after it,
> given the stable tag.
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261218072605.64955-1-devnexen%40gmail.com


