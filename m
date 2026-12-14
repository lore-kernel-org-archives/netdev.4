Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797252394;
	b=pQNA6XKLwkjKGYmM+QXyjPXyXFOxVLTcL35OKaIe1dQY17n880QSOu5hrWojrb7u7oSa
	 KbFvR2vwCXrSvETr0o1+kF6Df/+JSg2esnaYCv1ruNMFhBB7cW565RVUEvzb5OYvnCr6V
	 XE3oRkBZ5kyg1l5QSHA1Z0JZ1ISDv/mxc/zTjVwyKGgzEC/kzJVRyMGOee8ZWjteC1A/K
	 ExKNK60i47wb+X9U5q6e55scJ11G9eKjxWRJWWXVpPllq8uy6xuP2IecRwRRtjumI8qyg
	 CQLXJLN51uxdzyLb10bi0tYEr3cD+9qsK3h8BVqnzIS5F1J4HpX8GAfLVtUEvmqn0kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Vqi00WKRHdAL1qD407cmsWZ9Mk4aLJrdi/wwcqdzRVI=;
	b=rAl/OKCi5sprkJnsG1VTlaBV/628S+Anm6j8DutyQT0fkyATXGq6MXcHQqsqYbVrYXMq
	 GG/PkcBvH8GcGa1Fluo8DcVZzcfe8LlfPdZDzHp/qSwwVJkqSrcVLxO/PZT/tU18MQu++
	 JajE2Gv81shH2uHElGI45nD3tOXq+QC2bbsfX6nPV8apld8oG2+2W0Hui1eZKozCts998
	 4+QoQvulDa2tDv8gOyqlZVGcCaam0EMPnyMnZfb8E2CbDmaaOt+n2RaTNtLTnV05LSqF/
	 feiKQreAOZuITgKGLs9Amovz87nXjyQLbAAaQnKbBQjtId97VrTvnNOX17VzBTur3QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=L1VMbGmK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535EE606A32D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 12:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=L1VMbGmK
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so1346932a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 04:46:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797252393; cv=none;
        d=google.com; s=arc-20260327;
        b=qByePslAzdE7xcNUFFX5nkmOv9t1bKZLGo1sTsFE+LldhZ2V44EMN86dmg+i2rtz1Z
         EaVYDR03lnOt09v3bXFvQymCJ0sAZF3BJ8VrvaOaHhXCgdAAMfDY2nX4Wgy/+S3mvM9B
         qnfwtoUI3hUawC4ggeYeiWKiJvhCKRAeg85po95IhNCd2RWRAWiqWjfq7wFKYXbjw2U0
         HSXOj6+uWdWJnlFHUWUVGvhoNqTxWgax6WcBXzgfbdFIFZTfekDAOFq0zWr3dUD7Q0Cl
         pZEHB+36q/5hFjmasm5xF8VwtrmKqLbo0z0SX5JmK4P2ZjNEK7Bk1w4r1i8FvveXRTKD
         ZxqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vqi00WKRHdAL1qD407cmsWZ9Mk4aLJrdi/wwcqdzRVI=;
        fh=VWWE10+GeO9OEPdnVmk2LhFeOYa8gosVXUZXTlxNrOI=;
        b=N96Fqmf5k0CsRJ/t2PKfSPtzTGNksTqDTAFUGaIQaJaAuEPp3e/cLJ9xccrP4I26kv
         QwhMOOMlcMwm4gtoR+Hci9reXKOwzaqYTJQPw1cEf+oK1KI10Xe9VHEfHDofJ+oEm0OG
         QO0jgTozLmxbsof2XrV8LuTbxJppKEQA5Gelr01yQZ9tnmszYsJByyIs5oWORqEy10J2
         BHNCmstgIahCTCcU4fUehSH/Hd7As1pBT01RNPR79JpLp6oimERc/FMbfKZ18KeYn8n+
         9ooAGT1EhCC+tAIZD2PtSYzarekBgXV5ycNFUcmzHt/yejt8gu3owJdSRLxHV2nrzfKP
         bz6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797252393; x=1797857193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vqi00WKRHdAL1qD407cmsWZ9Mk4aLJrdi/wwcqdzRVI=;
        b=L1VMbGmKM8YflBRbNnXzMbX48yPazPfupCgn35xge7Zh8rZKsioFY4qIwJBgfaid1Z
         kWvGkOY5zd3D+CiDHIHj5TNNQB0kL0MFelKbgbU2/cANR6dUxs6U1WTPFst/jBBnNIsO
         Xa/X3Oj9HrDHVsfm9oPey0LlHxC5khOJZRbnY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252393; x=1797857193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vqi00WKRHdAL1qD407cmsWZ9Mk4aLJrdi/wwcqdzRVI=;
        b=LR+ST/w0JP5KR39tgdFlk2R3MdBI9cwfM9NwY5R2RyxnuZXl+DoBfQ0OKqsITwd1h0
         F/yrKu+//f8ouNZtQTYdGvzSD5WaKfxphfo/RK0dzMWDkmP5IHJM2N1NNMFNiRuAQqxp
         j1eNM3Ad1Eg6fgEuaSMrRBOXPu34GH/NehsZw/Qq202ZkulANQ73AVl+sMSG2C9uYzPO
         piPc+KjOo2zABqqGSyDmaOvvPMhpOzhOvVCVwwuquyD6aU+eAbEvpBNekyh66SjyAy8O
         Q8ATm5+B2Apt8VCORfrWA/tlsBAJUb1xIywRk4a//I70IDIzqQwRmlKCXw/kC3Npx9Mr
         RbCg==
X-Gm-Message-State: AB4q+uGa4O0GRYH9uukE9EsZgtWz4tDHhofSei+6UQS83ukU8nkTacz/
	WqClTd06DsVGvJNJazSgstFm4JNbPu1PtJGlkReCPizXMYbRWixmGDnNz48YGOi9s0G9fQCP+Hc
	rHzBz/M5BcgThYpkTqO2NgxvWD19tc9i7x9Qwd8Vl
X-Gm-Gg: AZFdTZeJyvS7RWBQ1UtXMXmoinxPjPMKI8kd67FnO7/c2TqK3yRNQ/XmNqp8J8FspiI
	T4vObt452iwdQsS4ZGeRJwWZZ7I1VnM/mho4gmogvQ+B+3AGy7A90F8+wCemkdpom5chl5HIpez
	mYgJtzsTkuqnJNXdoNqTh1ILyVhni0n+5QzkjVAeJ/67HgVlksj3xiL+LPLgznW8ic21l/Dox/9
	D8XiY68vIrTxt5ZMlCB1To0HT7y953aEPCquesc0ZYEzMQ21FnKa3+2YxKpob8l81y8m4KjS+8t
	2jOKj/LIKVSIO/BKvS/tR1kYq2ibs38e0dDztERjt4A2sAI0rMunZwij3Ff85aDemk4Ru20IjHd
	J+l6LjJ9TcG4MxaMFw+gs2YqKKNVLk+BGeMJxPbrDchD+L6355uuBJVZAvcJrYddm44aiuCp+9u
	uvXFPT7oSXhTPC+utwsnVBFDs9aRf6oGl/Sbg4819CRfbhZKlrO4cendxCVZ72P9HLzO5wXBYb1
	nOuE/w=
X-Received: by 2002:a17:90b:3b52:b0:3b4:ab19:ae09 with SMTP id
 98e67ed59e1d1-3b8e0727d47mr4677792a91.52.1797252393591; Mon, 14 Dec 2026
 04:46:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <SER-FAOP.v1.r1.20261210035509-7@mojatatu.com> <179724133635.3136.1704584153445259954@kernel.org>
In-Reply-To: <179724133635.3136.1704584153445259954@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 14 Dec 2026 07:46:22 -0500
X-Gm-Features: Aa3M54rNdSbXXciZ0sP1VI8RFQFssK9CVRyCzBaYFZJsVJvmBxIgrDSeTrik4rA
Message-ID: <CAM0EoMk0GxPcZq1MbnMeVDgnh8ghrVL2ofyx4VYjtYAG0C9pMw@mail.gmail.com>
Subject: Re: [PATCH net-next 7/8 repost1] net/sched: taprio: commit per-TC
 max-sdu and fp only with the schedule
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jiri@resnulli.us, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, fejes@inf.elte.hu, 
	vladimir.oltean@nxp.com, shawnq1@163.com, victor@mojatatu.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:42=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In full-offload mode, taprio_change() programs the NIC with
>   the new per-TC queueMaxSDU and frame-preemption settings before the=E2=
=80=A6

Real.

pw-bot: cr

cheers,
jamal
> - [Low] The comment above taprio_update_queue_max_sdu() in
>   net/sched/sch_taprio.c (lines 294-297) still says the function takes=E2=
=80=A6
>
> --
>
> net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
>
> Before this patch, taprio_parse_tc_entries() wrote the parsed per-TC
> max-sdu and fp values into the qdisc before taprio_change() had finished
> validating the request. With this patch the parser fills caller-owned
> arrays, and the arrays are passed to taprio_update_queue_max_sdu() and
> taprio_enable_offload(). The values are committed to q->max_sdu[] and
> q->fp[] only after the start time has been validated.
>
> Link: https://lore.kernel.org/netdev/20261022144820.66976-1-shawnq1@163.c=
om/
>
> > diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> > index 5a1dca9d5e9de..da1558965ae1e 100644
> > --- a/net/sched/sch_taprio.c
> > +++ b/net/sched/sch_taprio.c
> > @@ -297,7 +297,8 @@ static int duration_to_length(struct taprio_sched *=
q, u64 duration)
> >   */
> >  static void taprio_update_queue_max_sdu(struct taprio_sched *q,
> >                                       struct sched_gate_list *sched,
> > -                                     struct qdisc_size_table *stab)
> > +                                     struct qdisc_size_table *stab,
> > +                                     const u32 *user_max_sdu)
> >  {
> >       struct net_device *dev =3D qdisc_dev(q->root);
> >       int num_tc =3D netdev_get_num_tc(dev);
> > @@ -307,7 +308,7 @@ static void taprio_update_queue_max_sdu(struct tapr=
io_sched *q,
> >       int tc;
> >
> >       for (tc =3D 0; tc < num_tc; tc++) {
> > -             max_sdu_from_user =3D q->max_sdu[tc] ?: U32_MAX;
> > +             max_sdu_from_user =3D user_max_sdu[tc] ?: U32_MAX;
>
> [Severity: Low]
> This isn't a bug, but the comment above taprio_update_queue_max_sdu()
> still describes the old input:
>
> /* Sets sched->max_sdu[] and sched->max_frm_len[] to the minimum between =
the
>  * q->max_sdu[] requested by the user and the max_sdu dynamically determi=
ned by
>  * the maximum open gate durations at the given link speed.
>  */
>
> The function now reads user_max_sdu[], and taprio_change() passes an
> uncommitted stack copy there. Should the comment be updated to name the
> new parameter?
>
> [ ... ]
>
> > @@ -1983,6 +1975,7 @@ static int taprio_change(struct Qdisc *sch, struc=
t nlattr *opt,
> >                        struct netlink_ext_ack *extack)
> >  {
> >       struct qdisc_size_table *stab =3D rtnl_dereference(sch->stab);
> > +     u32 max_sdu[TC_QOPT_MAX_QUEUE], fp[TC_QOPT_MAX_QUEUE];
> >       struct nlattr *tb[TCA_TAPRIO_ATTR_MAX + 1] =3D { };
> >       struct sched_gate_list *oper, *admin, *new_admin;
> >       struct taprio_sched *q =3D qdisc_priv(sch);
>
> [ ... ]
>
> > @@ -2088,10 +2086,10 @@ static int taprio_change(struct Qdisc *sch, str=
uct nlattr *opt,
> >       if (err < 0)
> >               goto free_sched;
> >
> > -     taprio_update_queue_max_sdu(q, new_admin, stab);
> > +     taprio_update_queue_max_sdu(q, new_admin, stab, max_sdu);
> >
> >       if (FULL_OFFLOAD_IS_ENABLED(q->flags))
> > -             err =3D taprio_enable_offload(dev, q, new_admin, extack);
> > +             err =3D taprio_enable_offload(dev, q, new_admin, max_sdu,=
 fp, extack);
> >       else
> >               err =3D taprio_disable_offload(dev, q, extack);
> >       if (err)
> > @@ -2127,6 +2125,11 @@ static int taprio_change(struct Qdisc *sch, stru=
ct nlattr *opt,
> >       if (err)
> >               goto unlock;
> >
> > +     for (i =3D 0; i < TC_QOPT_MAX_QUEUE; i++) {
> > +             WRITE_ONCE(q->max_sdu[i], max_sdu[i]);
> > +             WRITE_ONCE(q->fp[i], fp[i]);
> > +     }
> > +
>
> [Severity: Medium]
> In full-offload mode, can this leave q->fp[] and q->max_sdu[] out of sync
> with what the device was just programmed with?
>
> taprio_enable_offload() sends the local fp[] and max_sdu[] to the driver
> through ndo_setup_tc(TC_SETUP_QDISC_TAPRIO), as
> offload->mqprio.preemptible_tcs and offload->max_sdu[]. After that, the
> checks below can still jump to unlock and skip this commit loop:
>
>         if (tb[TCA_TAPRIO_ATTR_TXTIME_DELAY]) {
>                 if (!TXTIME_ASSIST_IS_ENABLED(q->flags)) {
>                         ...
>                         err =3D -EINVAL;
>                         goto unlock;
>                 }
>         ...
>         err =3D taprio_get_start_time(sch, new_admin, &start);
>         if (err < 0) {
>                 ...
>                 goto unlock;
>         }
>
> The txtime-delay check fails every time on a full-offload qdisc, because
> full offload and txtime-assist are mutually exclusive. So a change on a
> full-offload qdisc that carries TCA_TAPRIO_ATTR_TXTIME_DELAY along with
> new TC entries reprograms the device and then returns -EINVAL. When that
> happens, the hardware has the new preemptible TC mask and per-queue
> max-sdu, while q->fp[] and q->max_sdu[] keep the old values.
>
> taprio_dump_tc_entries() reports READ_ONCE(q->fp[tc]). User space would
> then see a TC as express while the MAC is preempting it.
>
> Before this patch, q->fp[] and q->max_sdu[] were written in
> taprio_parse_tc_entries(), before the offload. In this failure case they
> therefore matched the device.
>
> The commit message says:
>
>   "In full-offload mode the device is still programmed before the
>   last two checks, so a rejection from either of them leaves the device
>   running the new schedule; that rollback is tracked separately."
>
> The missing hardware rollback is not new. The software and hardware split
> of fp/max_sdu does come from moving the commit point, though.
>
> Could the txtime-delay check move ahead of taprio_enable_offload(), since
> it only validates configuration? Alternatively, could fp/max_sdu be
> committed right after a successful offload?
>
> >       setup_txtime(q, new_admin, start);
> >
> >       if (TXTIME_ASSIST_IS_ENABLED(q->flags)) {
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/SER-FAOP.v1.r1.20261210035509%40mojatatu.com
