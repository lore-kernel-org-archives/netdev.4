Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055057;
	b=ZPU5ml2qsppzGr5PQMEfpgmcGePKSUL/bqQZNPCmQ6wUM85Or096cQKzv+bwocznzbWf
	 HqsygA4fwj+zuvoz4vavMgwsqJx5S1EWJczSo/sbLg1sRRx5UNgHxRSpwpmTaHQAR4Js1
	 2g8zioyjLpbkNkqSNeZzMjIdO7RaXn0BbGD6suYyV++Ti+yGybuNs9M2XyHEcaX0VRy1u
	 ChUKgr3qGUexLEg09+puFvGR2wldfoID6QuYbRWJerPgcz1RBZAmMIckYIoAMdQNoWh3Z
	 26Y9tRlHxOXEHfcmJUr6WyUrozX9LHvCVEe2HjW7jGXlCcphdmH13rUnQDW0DiKjs/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=t6Du18jihvsmZt69pvJIKzJ0N9x+NyNb2CAPYUdTPDQ=;
	b=hVE1QFfMcMTfH2nmTOKKzlU1ywXW8mGr8s+eDo+giLwNGRSo1x7V2+Hxbhj2QgFM3GbM
	 +YzpLtsQSLElVABTkrDC4AM1AR9Mofv5bKXpe1KXueL3y2KBn9+WrN6jtNFQflSFo12a2
	 r7OCG46QaI4LWXqrNFESv1/WylVbj9m5XN3+Qc6JDivE8e9EF1rdHPnQKiEqgUY/SaF/R
	 VA4Y2w76zLia++qLFlVFKs1bMp2nsDIMdGwhbyX8Th+0ByMaG1XF558fmwJ3g7y4DwMb7
	 x4Of0822UvMhSwijUvrbqPSzaCNhGxgsxxA31eweDDHIj62tkc7EXw8ztbEEmlSW1zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aHxLW8VH;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67823606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 05:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67823606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aHxLW8VH
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so2213454a91.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797055057; x=1797659857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t6Du18jihvsmZt69pvJIKzJ0N9x+NyNb2CAPYUdTPDQ=;
        b=aHxLW8VHVtJQfvc4aTNcxafDgsGMGWoDWWazUlUAhXly0owJ0o7YiDkDHPOUbvsyql
         ErKRh/n87aXb0VW8ntWCLU9uZQnqDrQxozcqFTJTGMQdcpDEPhUvL9WS582z1/oX4AlU
         ckDgDtQfuM4EsHgHJEibkvLz67hYZ+vv3XW7X8ssa5SMQuydkdxKxBNErsN/nAfYvBLC
         dLCU0Mi6cyCM0lBZXTYoqV+gAxjzd1WebdNLdG2QpGWPjWQsL3T1W7jULkCqd+zEefRY
         4TdhHECaCc4roWSwyfbJ1d6khdrzZZY3vGvRFbknr1EBQj3CYTV716RcKM4nqqjw1ZMA
         MiIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055057; x=1797659857;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6Du18jihvsmZt69pvJIKzJ0N9x+NyNb2CAPYUdTPDQ=;
        b=tz9FgFBOPTXa6byNjiufaOUHcTemWJ3zrteCSIaFnqtmuvDhAiXKnHrh6JtUajRitC
         oKJ5KJsdAzO8mybhshUgLJOYtR0EzzG+NP33kIEUMHB5vcQ2e+tY88PHNOCfrfOGkfdn
         mYz2hlkvTvEHc3/VsGwF6P5pl70p09xThCM2hA9TkHrCm/Iw1rRIB4TXWZRt8XjN65+X
         3CF7pTB4/3C7BVMz3TDMv9QjapIzdCkEXWjUFsd4r415deO0it6hQ4PNH/ll4qaOqbp4
         8Qf9W0UG0i+UCvNVvVxsPvZaKCPVzY65wSP4itxoAi3ZXpwusJaC3ZRXx8hRwVKNSX9p
         BEBw==
X-Forwarded-Encrypted: i=1; AL+hErFnI68YQmCfG86vuSuLknLpSEiTbbz/aAPidTjRPbNMwColEsRyAJYxUPqQbatG918UmRXypRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuRKvGarQTpHBAS0s1w4uEpucRlJC3TQYhGo83j1iy/JRIb0pU
	IggTfcQiuutFyYV8X6/n99UFoUw+eXoiHIsIeddtnQaxFVI5M/bUevd+38BIc8ACBrGwsL5eMeh
	5TQSZTQ==
X-Received: from pjvb7.prod.google.com ([2002:a17:90a:d887:b0:3b0:f7d8:3b91])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4e86:b0:3ac:ffb8:183b
 with SMTP id 98e67ed59e1d1-3b8ba808914mr3911637a91.51.1797055056536; Fri, 11
 Dec 2026 21:57:36 -0800 (PST)
Date: Sat, 12 Dec 2026 14:57:35 +0900
In-Reply-To: <179693700103.3148.6731362652962504022@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030745.2198852-9-kuniyu@google.com> <179693700103.3148.6731362652962504022@kernel.org>
Message-ID: <axzgVO6knqtcx-jN@google.com>
Subject: Re: [PATCH v3 net-next 08/10] tcp: Introduce Generic PLB.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 10 Dec 2026 21:10:01 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] Generic PLB (on by default, tcp_plb_loss_rehash_prob=3D128)
>   measures delivery-rate regression against tp->plb_max_rate.
> - [Low] The new tcp_plb_loss_rehash_prob entry in
>   Documentation/networking/ip-sysctl.rst uses "rehash" for both PLB and=
=E2=80=A6
>=20
> --
>=20
> tcp: Introduce Generic PLB.
>=20
> This commit adds Generic PLB, a PLB mode that works with any congestion
> control. It rehashes a flow based on loss recoveries and on how far the
> delivery rate has dropped below the flow's peak rate. It adds the per-net=
ns
> sysctl tcp_plb_loss_rehash_prob, enabled by default at 128.
>=20
> Link: https://gist.github.com/q2ven/c04b56477dea4d1a58f5eadc4b07f9e0
>=20
> > diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/net=
working/ip-sysctl.rst
> > index 17e0d1ea08d8c..acac6ddf2a632 100644
> > --- a/Documentation/networking/ip-sysctl.rst
> > +++ b/Documentation/networking/ip-sysctl.rst
>=20
> [ ... ]
>=20
> > @@ -1437,6 +1437,33 @@ tcp_plb_cong_thresh - INTEGER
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
> > +	upon PLB or RTO rehash.
> > +
> > +	The repath probability scales quadratically with delivery rate
> > +	regression relative to the flow's peak delivery rate (matching
> > +	the base probability at a 50% rate drop), bounded below by an
> > +	exploratory floor (1/2 of the base probability for the first
> > +	two rehashes and 1/8 thereafter).  Larger values make repathing
> > +	more aggressive.
>=20
> [Severity: Low]
>=20
> Which rehashes count toward "the first two rehashes" here?
>=20
> This entry also says the counter is reset "upon PLB or RTO rehash", so it
> calls RTO events rehashes too. However, tcp_plb_check_rehash_loss() picks
> the floor from tp->plb_rehash alone:
>=20
>     if (tp->plb_rehash < 2)
>         floor =3D base_prob >> 1;
>=20
> tp->plb_rehash is only incremented in tcp_plb_rehash(). RTO rehashes are
> counted in tp->timeout_rehash by tcp_write_timeout(), so they never lower
> the floor.
>=20
> tcp_get_info() also reports both counters as one value, and TCP_NLA_REHAS=
H
> does the same:
>=20
>     info->tcpi_rehash =3D tp->plb_rehash + tp->timeout_rehash;
>=20
> A user watching tcpi_rehash would expect the floor to drop after any two
> rehashes. Could the text say "the first two PLB rehashes" instead?

I can follow up or update this if v4 is needed for another reason.


>=20
> [ ... ]
>=20
> > diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
> > index 59e4fe3bfaf14..27301fa1e07a6 100644
> > --- a/net/ipv4/tcp_plb.c
> > +++ b/net/ipv4/tcp_plb.c
>=20
> [ ... ]
>=20
> > @@ -96,6 +98,68 @@ void tcp_plb_check_rehash_ecn(struct sock *sk)
> >  }
> >  EXPORT_SYMBOL_GPL(tcp_plb_check_rehash_ecn);
> > =20
> > +void tcp_plb_check_rehash_loss(struct sock *sk)
> > +{
>=20
> [ ... ]
>=20
> > +	/* self-normalise MSS-per-usec rate, using the highest
> > +	 * observed rate.  More regression, more rehash.
> > +	 */
> > +	rate_prob =3D 0;
> > +	cur_rate =3D (u64)tp->rate_delivered << 20;
> > +	max_rate =3D tp->plb_max_rate * tp->rate_interval_us;
> > +	if (max_rate > cur_rate) {
> > +		u64 deficit;
> > +
> > +		deficit =3D mul_u64_u64_div_u64(max_rate - cur_rate,
> > +					      1 << 8, max_rate);
> > +		rate_prob =3D (4 * base_prob * deficit * deficit) >> 16;
> > +		rate_prob =3D min_t(u32, rate_prob, 255);
> > +
> > +		/* Don't decay plb_max_rate if the regression is
> > +		 * under 15% (38/256).
> > +		 */
> > +		if (deficit < 38)
> > +			tp->plb_stale_hops =3D 0;
> > +		else
> > +			degraded =3D true;
> > +	} else {
> > +		tp->plb_stale_hops =3D 0;
> > +	}
> > +
> > +	if (tp->plb_rehash < 2)
> > +		floor =3D base_prob >> 1;
> > +	else
> > +		floor =3D base_prob >> 3;
> > +
> > +	prob =3D max(rate_prob, floor);
> > +	if (get_random_u32_below(255) >=3D prob)
> > +		return;
> > +
> > +	if (!tcp_plb_rehash(sk))
> > +		return;
> > +
> > +	if (degraded) {
> > +		if (tp->plb_stale_hops < 2)
> > +			tp->plb_stale_hops++;
> > +		else
> > +			tp->plb_max_rate -=3D tp->plb_max_rate >> 3;
> > +	}
> > +}
>=20
> [Severity: Medium]
>=20
> If a flow's rate drops because of competition and not because of a bad
> path, can it end up rehashing at every evaluation?
>=20
> tcp_rate_gen() only ever raises plb_max_rate:
>=20
>     tp->plb_max_rate +=3D (new_rate - tp->plb_max_rate) >> 3;
>=20
> The only decrease is the 7/8 decay above. It needs a successful
> tcp_plb_rehash(), deficit >=3D 38, and plb_stale_hops already at 2. Nothi=
ng
> based on time or rounds ages the peak.
>=20
> Two ordinary cases can push cur_rate / plb_max_rate below about 0.29:
>=20
>   - more flows join a shared bottleneck, e.g. incast onto one receiver
>     downlink, where every ECMP path shares that bottleneck
>   - an earlier overestimated sample inflated the peak

Overestimation from transient bursts is already damped by the
1/8 upward EWMA in tcp_rate_gen().


>=20
> Below that ratio, deficit is about 181 or more, and with the default
> base_prob of 128:
>=20
>     rate_prob =3D (4 * base_prob * deficit * deficit) >> 16;
>=20
> saturates at 255. get_random_u32_below(255) only returns values in
> [0, 254], so every 5th loss recovery rehashes for certain. Each one
> changes txhash and, on IPv6, calls __sk_dst_reset().
>=20
> Take a flow at 1/10 of its solo peak. It needs 2 certain rehashes to brin=
g
> plb_stale_hops to 2, then about 8 more decays before rate_prob leaves
> saturation. After that it keeps rehashing at a falling rate. None of this
> helps, because every path shares the same bottleneck.
>=20
> The commit message mentions the "all paths share lower bandwidth" case.
> None of the benchmarks cover a shared bottleneck or a drop to fair share,
> though. Has the cost of these forced rehashes been measured?

On a shared bottleneck, the sender cannot tell whether all paths
are congested without trying alternative paths first.

Evaluation only runs once per 5 loss recoveries, so those ~10 rehashes
are spread across 50 loss recoveries, and a flow already suffering
that many losses sees negligible overhead from changing txhash and
doing a route lookup once every 5 recoveries.

Then plb_stale_hops decays plb_max_rate down to the new fair share
so rehashing settles on its own.

In the unpaced benchmarks in the commit message (scenario c), all
paths are saturated and continuously dropping packets, and aggregate
goodput shows no regression compared to PLB off.


>=20
> Separately, the field comment in include/linux/tcp.h says:
>=20
>     u64	plb_max_rate;	/* PLB est. recent max rate
>=20
> The code applies no recency window, and the comment in this function says
> "highest observed rate". Should the field comment be fixed, or should the
> peak be aged over time?

Time-based aging is intentionally avoided because it would forget
the good-path peak during app-limited/idle periods or while a flow
is on a degraded path in asymmetric ECMP, weakening evacuation.

"recent" in the comment refers to plb_stale_hops decaying the peak
toward current capacity, though I can clarify the comment if v4
is needed.
