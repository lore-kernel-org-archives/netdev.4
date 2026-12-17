Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495342;
	b=UtqlVb4+xgQYnRVJF+uqdvMHF+d8qLvC7GheyvLtX5UBe8ds3uwgQbDUw0bXXv1llP17
	 /4T4HO4q5KGQYT0Bn5wQBGr9QsgakQUJTxP9frIPHOxDBmIXj0tSJzzEdfweFMXFagQ4W
	 cnQfKULC5bmmTg4HjAbNouoZljEHItJxPXGaC7Mxxmt2fZS/VuJ/huhx9FteZysc56JGf
	 5wTYtqh5OeGHVOGreOf470vGVmtKSKOsqWsfYivAKeCZkPoQN4rIdJePokVjmYzeYWt/D
	 9vTFIkMN5e4R9KkY1nlzdvimOS8moGmAPfsCC+zYsvXuqeKYEaklgRzMN2+pElGA1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495342;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1mYxuFf6pSWvqEf6bhti/vTH1NbdI2IkxhML0cNO8s0=;
	b=zysnxxZftIwCMECjaxvNu/uJMMu7n2x5PxZ1T46zAMz2QAK4G0NSNOUaGcDRJmOsXd74
	 jInVQqf8dJ5oa+4o5azvTlLW3CLREF8+OJZtFO3C2TPaDv+G2tZr2EFVZaiK0yqf3dZaJ
	 gvWLc46ZE9bpcbgY4X5sPcNJe+eaRsSQEzJZ6e1HskYVmIcHVcmG4ar0eQFUzwy2pfGON
	 KfRXX1ZLBHJXndqg/v7PyZFORPgnI273yTgp0YWhxaAne814Qbznk+GOSh4FwY2Qd1Kkc
	 SadglMSKNsUUjgWZsrdKl9nTCmEfHi5F3bxUZL1hMz7CqsobbtpFfLteWhX0KUlpozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6O7bcWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D773D606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6O7bcWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59C771F01567
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797495342;
	bh=1mYxuFf6pSWvqEf6bhti/vTH1NbdI2IkxhML0cNO8s0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=O6O7bcWWxN5XWbUniv0OB1WDHGLPrVKumU1LAIB84q1A6SoQ2+FNjV/t8btZthr3R
	 wGPJ9RYrODJzJJZlEt1VJQetSjyPAJMvmiY/+LyRsew+9JI8Zgw1LdceDZKP4aYUPW
	 J0i3HJ+0QgO9U9G/H2knMf6lrNFflC0gv+ds/np0SeRAYuMaZ3sFvFnD51w7bDqH+c
	 Jz4f6QMBohF6pykKmNC5hDQvyKVuAVN4OztSc91DUe+DZFhglMVrYc3wNv7N6tFnnG
	 CurhsqPlaqkei9dy2adyBEbvPDAShL8lMGEBEiyN/T5b22/2T2f7ApZGpmN2UoGU6J
	 5+RJjtUDh6beA==
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4d113bb814eso362497fac.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:15:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHURu7Za6cBRkDj/4jZUtay2FAqgODKpPp2gpFToHN83nAdDrJjiqzk17O0mGN7pdwGyjd08W0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/WQC6cVnoELNu/KDGY51C7Y4i4XWXDdq/7ppsyg9UH7+9FOim
	Iw4+GBKVWq9V6r1lnNXmT3hjhnzvpOisOzjcZMkf717wpuIcrMmvkJ5xAKcUGjnkQG6OgHnoemN
	4L206fdaz73MfWbCPZHKnby1kagYQ/OM=
X-Received: by 2002:a05:6870:1d1:b0:48f:e0f6:bd51 with SMTP id
 586e51a60fabf-50b534fb0acmr1558149fac.38.1797495341617; Thu, 17 Dec 2026
 00:15:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123184602.386372-1-edumazet@kernel.org> <179554612514.3135.4817357528010046097@kernel.org>
 <willemb.4900d4289b26@google.com>
In-Reply-To: <willemb.4900d4289b26@google.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 09:15:29 +0100
X-Gmail-Original-Message-ID: <CAL4WiioZ9aLB4=M_9QT2Byo3rQ=74wL121tJjj7Hba+wxD+Knw@mail.gmail.com>
X-Gm-Features: Aa3M54p7wyRBsEJuBYvS4-Yo2lmAJRczDLxB89nxJgW4KdYNjVcBQ4qJWwh2Zbg
Message-ID: <CAL4WiioZ9aLB4=M_9QT2Byo3rQ=74wL121tJjj7Hba+wxD+Knw@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: fq_pie: clear memory_usage and flow
 backlog in fq_pie_reset()
To: willemb@google.com
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, jhs@mojatatu.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 30 nov. 2026 =C3=A0 16:15, <willemb@google.com> a =C3=A9crit :
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
>
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
>
> > - [High] This patch leaves the problem it gives as its reason for
> >    clearing `flow->backlog` in place for the default configuration.
>
> > --
>
> > net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset(=
)
>
> > This commit makes fq_pie_reset() clear q->memory_usage, matching
> > fq_codel_reset(), so tc statistics and the overmemory counter stay corr=
ect
> > after a non-empty qdisc is reset. It also clears flow->backlog, since
> > fq_pie_timer() keeps passing it to pie_calculate_probability() for flow=
s
> > that no longer hold packets.
>
> > > diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
> > > index 5982847df8f85..a5e2a83efb679 100644
> > > --- a/net/sched/sch_fq_pie.c
> > > +++ b/net/sched/sch_fq_pie.c
> > > @@ -547,10 +547,12 @@ static void fq_pie_reset(struct Qdisc *sch)
> > >             /* Removes all packets from flow */
> > >             rtnl_kfree_skbs(flow->head, flow->tail);
> > >             flow->head =3D NULL;
> > > +           flow->backlog =3D 0;
> > >
> > >             INIT_LIST_HEAD(&flow->flowchain);
> > >             pie_vars_init(&flow->vars);
>
> > [Severity: High]
> > Is clearing flow->backlog enough to stop fq_pie_timer() from feeding st=
ale
> > per-flow state into pie_calculate_probability()?
>
> > With the default dq_rate_estimator=3D0, pie_calculate_probability() doe=
s not
> > derive the delay from the backlog argument. It reads the cached values:
>
> > net/sched/sch_pie.c:pie_calculate_probability() {
> >      ...
> >       } else {
> >               qdelay =3D vars->qdelay;
> >               qdelay_old =3D vars->qdelay_old;
> >       }
> >      ...
> >       delta +=3D alpha * (qdelay - params->target);
> >       delta +=3D beta * (qdelay - qdelay_old);
> >      ...
> > }
>
> > In that mode backlog only gates update_prob when qdelay is 0.
>
> > pie_vars_init() only resets burst_time, dq_tstamp, accu_prob, dq_count =
and
> > avg_dq_rate. It leaves vars->qdelay, vars->qdelay_old, vars->prob and
> > vars->backlog_old as they were.
>
> > When the dequeue-time estimator is off, pie_process_dequeue() is the on=
ly
> > place that writes a fresh vars->qdelay. The reset frees the packets
> > without
> > going through it. If the flow was congested at reset time, vars->qdelay
> > therefore keeps the last sojourn time of the purged queue.
>
> > adapt_timer is only stopped in fq_pie_destroy(), so it keeps running af=
ter
> > a reset such as:
>
> > linkwatch -> dev_deactivate() -> dev_deactivate_many() ->
> > dev_reset_queue()
> >    -> qdisc_reset() -> fq_pie_reset()
>
> > If the stale qdelay is above target, can each tupdate round compute a
> > positive delta and keep raising prob for as long as the flow is idle? T=
he
> > decay branch for qdelay =3D=3D 0 && qdelay_old =3D=3D 0 never runs in t=
hat case.
> > prob is only clamped when the u64 wraps, so it looks like it can grow p=
ast
> > MAX_PROB.
>
> > When traffic hashed to that bucket comes back, the 150ms burst_time run=
s
> > out. After that, pie_drop_early() no longer takes this early return:
>
> >       if ((vars->qdelay < params->target / 2) &&
> >           (vars->prob < MAX_PROB / 5))
> >               return false;
>
> > Would that flow then see almost every packet dropped once its backlog
> > reaches 2 MTU? It looks like this would last until prob decays, which c=
an
> > take seconds or longer depending on how long the flow was idle.
>
> > Should the reset path also clear vars->qdelay, vars->qdelay_old,
> > vars->prob
> > and vars->backlog_old? That could go either in fq_pie_reset() or in a
> > full-reset helper. pie_reset() in sch_pie.c appears to have the same ga=
p.
>
> PTAL at this.
>

Ack, I am working on it.

> Looks like it can go in a separate follow-up.
>
> Applying this fix as is.

Thanks!
