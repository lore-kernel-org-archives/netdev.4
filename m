Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665317;
	b=2QxZRONvBSIIyLkO4LklOUIHGmUzrTw9tWQ4ka+3aXi5LMuWWkrj3br1qnS5E6dHzWMW
	 i0LMvZtvVvy/KLXckcgcmR5Pj5m63XS0Rmczpgv2EB0HBzPU2j6dv9JlGrC2vu5cy2sd6
	 Eqv2d9iAF2tZwdfd7ZAb+Ojt44+aLYxREkjtnE3jHuEsxr9IkDpAurLRWECtJ/TKbPrsO
	 Mgr71C+mL4sZVbqpSBHmIfNV9hN14imU42yRIwmUQr6MVc0jwKCQmhztpFU2dP/aUCT99
	 iBWLHhz7XqBKT5OC6YJSMz0URJqwAE39KAqIaRr1b8m2n+BNzeTK/Pb0U+BuwUU4KIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AxaLPLGNFmK7qr3XQc7t0gk/wkY0zvhnSvKgH0wEobo=;
	b=zflu/SxizvaAsuQ/zT1AEFNIbvVzlfiCVpGwzOwOXPTjQ73MVX0zpd+1pXMZGFEIAC9M
	 OKg+gq5xY2LMc4mm4IaZv8hh1WWb3KqI+8t/s9eomF1vu98B9UvlTEWyGQGlCB9YjNqbh
	 xs5H2MhkIeZbVPvHQeq0+XJGjfQEOSb2xidwyjFmsCGTSR+W5hxHhsvokhe9M4mZ3DYQR
	 0fO/B3V844JS1HTN09mD73auI0aWDnrXIDW2Vtb9Kkhcs266nh+B+HVwp8YgGRBr+m3N5
	 GKJRptYsUWex/2/n8lAxdhAtXUXLWOQe7tNPlgODCn03x8feZ5FjEVTsNZL3mwHqI0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8pidaEi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A57606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8pidaEi
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so5650682a12.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:15:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798665315; cv=none;
        d=google.com; s=arc-20260327;
        b=eMqI18KDTgn0PRk6eoG4mE+dUImC+Mgjtsa6Ix5XRNaSYvkPmyQHD+L/LUTf1PpNy0
         yI0L4V7BYFynAqdpkOVxO5l0cIHgoeBmMa6LLDYR+YuyyjZm+CltOHK7jTC1JzflNjSf
         yUeYccKKUSxAadFJb0hpMGWGjp1ETeND+oQ1bg582sm1rlVNMK+wVUz/CJGkJepbqCCR
         Nb4vjQ3XfpsZHshGQBK1h5VWiYHG27d4aDAFy74w/sSt1JCl+BCVYfWJdBMGJTJOZwyt
         kcp9/pB8SEH3nzmWprbc4ehBimhoYUud1Ms9+CrwJ4Tazq5XYg7XRFvLNI69qQQg9iz7
         EC0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AxaLPLGNFmK7qr3XQc7t0gk/wkY0zvhnSvKgH0wEobo=;
        fh=Yo6z+Dwlr3k+toQYRWVKiAu9NLg8QvZs3HdaOtEIi3s=;
        b=sPEkLn7XbWBJZ4JAzbhY8413D8vqAI/cOjk8SM2Ksx+jzQ4sYe8M175QtxpFm4p63r
         AycZSs21wekfziculx22E+IVA5SQG0Eu2UBC5jIgarAQnZUXt/9YgvQk2H9jde+mTSHk
         +AyQvGl9WFs1rIHcpTjk1xhB6TsK6I176RHLjNQ96XLlzxJ9p9g2WqNFYmjTCxvBGIvs
         xeWuPPb6G8ijNfi7wqz7/tl+6HAWn0iiBjSG3kTBSsqfn8TKf0/IlkgohbVXfo7K0qCR
         DhgviUGtxRzW8YJtANyechtZDOoqF3O1XH/UKiJKHUu0XVdxuJ8eOdBcCBDVx8NFoWcp
         52fA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798665315; x=1799270115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AxaLPLGNFmK7qr3XQc7t0gk/wkY0zvhnSvKgH0wEobo=;
        b=v8pidaEiYoxy6waV0QHlIQNY2gZb6RLjCgMzGVYm/+QxjJ0Ci3v2YqYzlMzR/Jr2X/
         Xku9pu4gA6tRjS8u3ndL8FAIW5oJoPiJ5eRE6uIeajWM1QG8sRMPgXUAPuvyZO/uQ/iJ
         8RtCziZX2dejdkG4/mWf8CTlIT9Jz4Q2kQRnm1dRyusggkKYACfM4vSM8+MOYkdaO42j
         0p7ox0IkxtpIJRdRsS10+c02kCXuC9hXY4umhkYdesdxE4dLpwcX/ptxMLMT2yl0kVT1
         w4iW6BOXiQeg6/vQKLo3LbyZpZqk76pEAMLGYbWEZB2w57xhFDXl3N/NHcmpA5IcxBO4
         GX+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665315; x=1799270115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AxaLPLGNFmK7qr3XQc7t0gk/wkY0zvhnSvKgH0wEobo=;
        b=bWl4BceJVXgSz4czOAfUiqMoU2DRLLG0MPLJ7wAltv6WSGWxsxaCbuLiw25xNG+jw1
         YbL8lKfhCi1i7+NpBDbjIjwvRTxfE+mwPjrUv0vHEnBLt0enQaiVkMZHZgFVu0y3SHa9
         FcpjTIvOU9o0AE2dVXxYEv2aLFKyYitjYs+uSjcLK3477vb3s92F1Izl0SzVVS5QZjYY
         N/Y1GTVqlNKZH/GVI5l4P0KMmaoRuti0oW2SQS8Q7i/Vvdw7bNRmyb/0Ema8dOxFd74M
         RPzLD94+umTTSEAdlhXlx/8GsrXegUUNgMlauJq9/lU6oSMSM0T4VhVmwZY6YzHAYVXX
         9S5g==
X-Forwarded-Encrypted: i=1; AL+hErEs4Qbqh5Gekw5wcwP6L1Pt7VautXtkCgjdHs3j/7Es0Xb1cUGa5cILYw9Nu+GAb6QNgMDJuWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQETTWfoAEToojzwNIpadcPypGZXxISoR0PWNX8ZLMYi4sXg7R
	tEi0A5sQgp557WmRy/hQJgmRA1OTS0Kkb1VlMVzIp4HOAhIS+yYwhIBtZMtZ37giHWdTNYsK4eg
	0nPEG75FOP1b0HP48GATKevuD8f/yv6E=
X-Gm-Gg: AZFdTZciZnmrsv9oiSdJAeI7hVCiPCUgk6SP3CXKfZulb/ur+yEKshSTX2fOxPDlZjB
	+DAnkfkT4aefsUG/P8jZpJrnD7agMGD1yjYEitgQwvw5X8o5zvGgXVAE1X01CRdbYArNDDs1pT0
	Bp29szPGRAX7tfhv8NL554m/bzFTNbP1lwy9VmxWkfSuNCuPVwc3pBRSncJbLKlVLmKV4ZCiAaP
	cxwtVUbzfzK1/430lVqIQWqjz1AatHf0j9oBIL6G8IbEj+4z44hPXRdKLx5ZM5sIVVriwQyKTw+
	raJvUTdY9AL9V4u+w47OGt4DaBKHj6Io87Xf6XFLgvLV6GXaQf0mWFFwtK5CurbWgAlV5lOa+ee
	PT07lj/nEgs43IAEsvEWoL9847UOj9JzdywZ5vL7VFummOqNh5n9gyw94hRs=
X-Received: by 2002:a05:6402:c710:20b0:6d6:ff4a:4c86 with SMTP id
 4fb4d7f45d1cf-6d6ff4a501cmr6053452a12.3.1798665315098; Wed, 30 Dec 2026
 13:15:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222010842.74289-1-juanagusnicco@gmail.com>
 <179811789614.179043.14579059464262118124@kernel.org> <willemb.14d821a89f200@google.com>
In-Reply-To: <willemb.14d821a89f200@google.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 30 Dec 2026 16:15:03 -0500
X-Gm-Features: Aa3M54p5XFGxSiptNnzgYjr3Ts813iJ57MhiwcfS64s7vIdn2IDnPTlGZAg2k6E
Message-ID: <CACQ4AchZ6J7R=bx639vzFt9bJL5Pt_T2yBd=bdncwx-Gru8KJg@mail.gmail.com>
Subject: Re: [PATCH net v2] l2tp: fix UAF of the tunnel socket's cached route
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	gnault@redhat.com, nicoyip.dev@gmail.com, bcrl@kvack.org, 
	jchapman@katalix.com, lucien.xin@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Willem de Bruijn wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 (1) =C2=B7 Low: 1 (1)
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [Medium] l2tp: per-packet atomic dst refcounting in
> >   l2tp_xmit_ipv4/ipv6()
>
> This issue is real, but also present in standard udp_sendmsg and L2TP
> already holds bh_lock_sock.
>
> It can be avoided with a noref RCU approach, but that is not without
> complexity and slightly different downstream behavior (e.g., when
> encountering dst_hold_safe(). Better left as optional follow-on for
> net-next.
>
>     rcu_read_lock();
>     dst =3D rcu_dereference(sk->sk_dst_cache);
>     if (dst && READ_ONCE(dst->obsolete) &&
>         dst->ops->check(dst, cookie) =3D=3D NULL) {
>         sk_dst_reset(sk); /* atomic xchg(sk_dst_cache, NULL) + dst_releas=
e(old) */
>         dst =3D NULL;
>     }
>     if (!dst) {
>         /* slow path: route lookup + atomic sk_dst_set() / ip6_dst_store(=
) */
>         ...
>         skb_dst_set(skb, dst);
>     } else {
>         /* fast path: zero atomics */
>         skb_dst_set_noref(skb, dst);
>     }
>     err =3D ip_queue_xmit(sk, skb, fl); /* or ip6_xmit(...) */
>     rcu_read_unlock();
>
>
> > - [Low] l2tp: unconditional security_sk_classify_flow() in
> >   l2tp_xmit_ipv6()
>
> This can easily be addressed. In particular security_sk_classify_flow()
> can trigger an unnecessary LSM hook call on every cache hit too.
>
> Juan, can you respin by moving that out of the hot path?
>

Will do
