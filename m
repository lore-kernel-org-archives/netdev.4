Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782405;
	b=YF+KZj2jXOPLiMAlxcPFoAtbQTgT8acKcCtyD5erDc3ZIxqNVghxNMf9sGUZ8kYwwZ/o
	 KeDHpQzWVHqOu1KafRQlBbjuv+1YhDPJYBs1TkbveoCVXBrHIBj20HMna9Mz8Eex3GDPX
	 /BO5iNOzDK62GZnHWAQ4XSvYuB6XUb5yopxBAFSRgBJDtlbqB0gDIJkrLLWd29KalCvGS
	 9T2v8V4+1skhoflvxYd3+6uBfB0VgmPcGYhzxeRKrcFL5aqRcgZdblKB4NbQOimy5JUeZ
	 pUvP7CXPHTJYsI78MSSs81ee5sV2Y5cLGsO8tuEeWuoLuNCDv12/tzyiEh9VxunlSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cktk0OXZ4ZwU6hKPky/IJwA7+/afu8PD/fR+vO5Wpcs=;
	b=jAhx+mYgHIdFj7oZRP/IjV+QtQrsoIPB67Rc+EkHpzGKYoH847bXuBXdglRACcuXLr+7
	 zFyXwh1HlH9xn9QxSJhW+yvvGMLU+fzQx8UCuPUlENnVjvrPicEdNsZX94TUfFxnV/eGc
	 CrRKzmWv+uhUt9UPY/sxGwdu2v2v0ffqyxWg4whycj4pkNXWi+Kq9y7daAwe/QP/l2OtB
	 Bvha4GY9Pyx4RoZNJZmXG74sfCqru8G4QVrn8ORG0/EFvmyECJyRCJZC8N70cmCJB168b
	 E8eaPESg/lnQ53oF6TKGki3MseXVU5qKFb3+lNqlTgD168s4wbr+RIKI6n+5q/Sm0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kl6YmN+B;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730CE606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 730CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kl6YmN+B
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso390787a91.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796782405; x=1797387205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cktk0OXZ4ZwU6hKPky/IJwA7+/afu8PD/fR+vO5Wpcs=;
        b=Kl6YmN+BoG0Fbapym+8AnNbr2iAMXVhMNEklSbphQhZtsSKtZWxv0/JrhSzr3zvlmY
         mvCunNp3+WZYHXHv+RC0ZMLm4o0aJkcTaZ8ZzNpyBl2Zaqd/xOEGJ5Sh/hu6YxsGYMYw
         rsWBITsFYGU03ZzXXb0MZ/Eba9zWA4Qq0rChJyy2/2M5mE2NlZP2DzhfDHyEE5eVDgXQ
         7vjZMJR0RoJY/hO37CqOrPGSMHR0umQ06T0fNTIIT79n1uRRp//wWuwPD7ksmu3IxcpG
         dUgYW3fuTycBOVaedMx6of15rcTH24ih8ktT3MLZx1KNe76STMwlmAkr9bxGcU/dz6Pg
         D+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782405; x=1797387205;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cktk0OXZ4ZwU6hKPky/IJwA7+/afu8PD/fR+vO5Wpcs=;
        b=1t28HSCyGH2DzQppv7FczDQ+Yc3/BR+zrY6iENAbXwPgxgJPSIsrFQ8/jXRZR3msra
         Hus8QzOQ/a1yY2yFwqo2SemgHFSQ0efPRUKR+IxL8aAKZOmxpn/Yq+bqjSEJMIbJJIua
         z7VJsiZbqR1S9PYq1mQUXf7BGPzpKVOe9ghWohKpZqTAo7F6oP9rNTOEhHtJN3Jeo1+D
         e+h7QODkFRYfCLtSK6/Krbio/dBTWBmFvaUFOi/khutPbtY8x/DjaPbiNxotFr6fEgqr
         v/1jSrG/OFS/aF+PRpHtLfcyVeD5g6jOfPX2r231TJNrUKIq8QRX3sJGQRC1xdAAbnK2
         TM6g==
X-Forwarded-Encrypted: i=1; AL+hErFysP4wE5SABXGVygBj5yRRqR9pte1L49CViBUwR2/TKHEDaH5KxNVoB6jDzmwG2YkwMaU5qvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpk8H/9FC9RVdaWiCg4GMq2tBt+DGE7DMrO/aLzb3O6St9KJoO
	CSggVM6L1AUBIrI31EL82LEoKKukCDLaEt8E50O4KvC/ErhD6IEw6vYyupkLbKIj1mZPie7+hGf
	SSXMKlA==
X-Received: from pjro16.prod.google.com ([2002:a17:90a:b890:b0:3b5:5f32:56de])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:f94f:b0:3b0:9bfa:72b1
 with SMTP id 98e67ed59e1d1-3b86f36147bmr1944402a91.49.1796782404626; Tue, 08
 Dec 2026 18:13:24 -0800 (PST)
Date: Wed, 9 Dec 2026 11:13:23 +0900
In-Reply-To: <179670353177.3148.7699337179100472227@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207031505.1813000-9-kuniyu@google.com> <179670353177.3148.7699337179100472227@kernel.org>
Message-ID: <axi4bUIt_MAzzWDI@google.com>
Subject: Re: [PATCH v2 net-next 08/10] tcp: Introduce Generic PLB.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 08 Dec 2026 04:18:51 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 2
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] tcp: missing plb_stale_hops reset in tcp_rate_gen() causes
>   premature decay
> - [Low] The new ip-sysctl.rst entry for tcp_plb_loss_rehash_prob presents
>   this sysctl as the only switch for Generic PLB ("Setting this to 0=E2=
=80=A6
> - [Low] In tcp_rate_gen() (net/ipv4/tcp_input.c), the new Generic PLB
>   peak-rate update evaluates `(u64)(tp->plb_max_rate + (tp->plb_max_rate=
=E2=80=A6
>=20
> --
>=20
> tcp: Introduce Generic PLB.
>=20
> This commit adds Generic PLB, a PLB mechanism that works with any
> congestion control. It considers a rehash on every 5th loss recovery
> (Fast Recovery or TLP loss recovery). The rehash probability comes from
> how far the current delivery rate has dropped below a tracked peak rate
> (tp->plb_max_rate), with an exploratory floor, and is controlled by the
> new per-netns sysctl net.ipv4.tcp_plb_loss_rehash_prob (default 128).
>=20
> Link: https://gist.github.com/q2ven/c04b56477dea4d1a58f5eadc4b07f9e0
>=20
> > diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/net=
working/ip-sysctl.rst
> > index 17e0d1ea08d8c..fc02cec147e60 100644
> > --- a/Documentation/networking/ip-sysctl.rst
> > +++ b/Documentation/networking/ip-sysctl.rst
>=20
> [ ... ]
>=20
> > @@ -1437,6 +1437,30 @@ tcp_plb_cong_thresh - INTEGER
> > =20
> >  	Default: 128
> > =20
> > +tcp_plb_loss_rehash_prob - INTEGER
> > +	Base probability for Generic PLB repathing, mapped from [0, 1]
> > +	to [0, 255].  Setting this to 0 disables Generic PLB.
> > +
> > +	Unlike tcp_plb_enabled which relies on ECN signals, Generic PLB
> > +	is congestion-control-agnostic and evaluates repathing on every
> > +	5th loss recovery (Fast Recovery or TLP loss recovery), reset
> > +	upon rehash or RTO.
>=20
> [Severity: Low]
> Should this entry mention that Generic PLB also needs txrehash enabled
> on the socket (net.core.txrehash / SO_TXREHASH)?

It's not mentioned in ECN-PLB knobs, but I can add it.


>=20
> The rehash goes through tcp_plb_check_rehash_loss() -> tcp_plb_rehash()
> -> __sk_rethink_txhash_reset_dst() -> sk_rethink_txhash(). The last of
> these only rehashes when:
>=20
> include/net/sock.h:sk_rethink_txhash() {
> 	if (sk->sk_txhash && sk->sk_txrehash =3D=3D SOCK_TXREHASH_ENABLED) {
> 	...
> }
>=20
> With net.core.txrehash=3D0 or SO_TXREHASH disabled, the feature looks
> enabled at the default of 128 but never repaths. It still updates
> plb_max_rate in tcp_rate_gen() and still counts recoveries.
>=20
> The "reset upon rehash or RTO" wording has the same dependency.
> tcp_write_timeout() only calls tcp_plb_update_state_upon_rto() when the
> rethink succeeds:
>=20
> net/ipv4/tcp_timer.c:tcp_write_timeout() {
> 	...
> 	if (__sk_rethink_txhash_reset_dst(sk)) {
> 		tcp_plb_update_state_upon_rto(sk);
> 	...
> }
>=20
> So in that configuration plb_loss_recoveries is not reset on RTO. The
> commit message mentions net.core.txrehash=3D1 only as an analogy.
>=20
> Could the documentation state this dependency?
>=20
> > diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> > index d2445dc259324..87c28b30ba914 100644
> > --- a/net/ipv4/tcp_input.c
> > +++ b/net/ipv4/tcp_input.c
> > @@ -1831,6 +1831,18 @@ static void tcp_rate_gen(struct sock *sk, u32 de=
livered, u32 lost,
> >  		tp->rate_delivered =3D rs->delivered;
> >  		tp->rate_interval_us =3D rs->interval_us;
> >  		tp->rate_app_limited =3D rs->is_app_limited;
> > +
> > +		if (READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_plb_loss_rehash_prob) &&
> > +		    (u64)tp->rate_delivered << 20 >
> > +		    (u64)(tp->plb_max_rate + (tp->plb_max_rate >> 3)) * tp->rate_int=
erval_us) {
> > +			u64 new_rate;
> > +
> > +			new_rate =3D div_u64((u64)tp->rate_delivered << 20, tp->rate_interv=
al_us);
> > +			if (!tp->plb_max_rate)
> > +				tp->plb_max_rate =3D new_rate;
> > +			else
> > +				tp->plb_max_rate +=3D (new_rate - tp->plb_max_rate) >> 3;
> > +		}
> >  	}
> >  }
>=20
> [Severity: Medium]
> Does plb_stale_hops need to be cleared when tcp_rate_gen() records a
> new peak?
>=20
> The commit message says plb_stale_hops counts consecutive rehashes
> that do not recover to within ~15% of the peak, and that decay only
> starts after two of them. However, only two places clear it:
> tcp_disconnect() and tcp_plb_check_rehash_loss() itself. The latter
> only runs its evaluation on every 5th loss recovery.
>=20
> Consider a flow that has already reached plb_stale_hops =3D=3D 2 and has
> decayed plb_max_rate. It then rehashes onto a healthy, faster path:
>=20
> - tcp_rate_gen() sees samples above 9/8 of the decayed peak and
>   raises plb_max_rate.
> - plb_stale_hops stays at 2. tcp_plb_rehash() reset
>   plb_loss_recoveries, and if fewer than 5 recoveries happen on the
>   healthy path, no evaluation runs to clear it.
>=20
> Later that path degrades. The first evaluation that sees
> deficit >=3D 38 and successfully rehashes goes straight to the else
> branch here. It cuts the freshly learned plb_max_rate by 1/8 on the
> first degraded hop, instead of after two consecutive stale hops.
> This erodes the good-path memory that the stale-hop counter is meant
> to protect during exploration on asymmetric ECMP.
>=20
> Would it make sense to reset plb_stale_hops whenever tcp_rate_gen()
> raises plb_max_rate? plb_stale_hops is not in the tcp_sock_write_rx
> group. Still, that branch only fires when the peak grows by more
> than 1/8, so the extra write should be rare.

I avoided updating it in the draft version where the
update was not rare, but right, it's okay to update it now.

I'll clear it in v3.


> Or is carrying the
> count across a new peak intended?
>=20
> [Severity: Low]
> Can the multiplication in this comparison wrap?
>=20
> plb_max_rate is stored as (packets/us) << 20 and can grow to about
> 2^52. rate_interval_us is a u32. Once plb_max_rate reaches about 2^32,
> a later accepted sample with a long interval can push this product past
> 2^64:
>=20
>   (plb_max_rate + (plb_max_rate >> 3)) * rate_interval_us
>=20
> If the wrapped value is below rate_delivered << 20, the test passes even
> though new_rate < plb_max_rate. Then this line underflows:
>=20
>   tp->plb_max_rate +=3D (new_rate - tp->plb_max_rate) >> 3;
>=20
> It adds roughly 2^61 to plb_max_rate, and the value stays there until
> tcp_disconnect().
>=20
> tcp_plb_check_rehash_loss() has the same unchecked product:
>=20
> 	max_rate =3D tp->plb_max_rate * tp->rate_interval_us;
>=20
> If plb_max_rate has wrapped or been corrupted, the deficit computed from
> it is meaningless. rate_prob is then usually pinned at 255, so the flow
> would rehash on almost every 5th loss recovery.
>=20
> This is unlikely to happen.

Right, it's very unlikely.

---
pw-bot: cr
