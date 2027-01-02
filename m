Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798917769;
	b=MocfsFJvsSBjwgvu4F7z6/cXIvadWfnv7WnOtVU35S5Y4wc4unUT4QvBlWDZnEhmwTH0
	 vw7FVIccwxMxII+bsrbUIMrMlMeBZ+IDl6/sxCxHZ4BKAg0zC0oHd8rrkX/wgwZR2tXCj
	 6ZX1g6RlTr/EIRaAXF57BNr32F7vX5gP/kzFkwq4hspj6823TvfXXf6LH7c1IR2TNeBlz
	 lt/rALGs1y29Lh8m/bEkIMYenoYYolNj0m5Xasub64mELTlmJR+OQaQIqNzOsOKyvQwtf
	 OymbORPwON9G5zIjqCCFNylVZSNIaHlkBP8AqUWu+bkMYiqgX4DinbtiK8DIO38OOYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qdE/cd7+M4g4x7T1ee6isTRxrvSrt5+PTl/Z1c2U2MY=;
	b=wv9a/YMTdPWbQyUwX2enFbfsAECSy6Frpkh1Q6VTXMtWVS5EhvN+PL+OVY5d0SVw8XqT
	 11Ezmq8oVvKC6tQbrBTJ19VVldrWG7UFmivYZuIJrmpdwYPBcf5/yBItO9P3lcZF9jwqt
	 NT0C8ZQ+6Im20cEnqu14xtNXoFnu2aQsPlK/bkKQX4uRDvmuBl7wftuElrB8HMP4Z6jM3
	 pkJ2TAoKSZkkhef9VahdxAcdYMeGWZro/03dAC8VsgSVH5ZfxKyRuH8osyhRRq/4oXiTC
	 LirLmwQ925IZeaeSVt7PORMVEBwGaiXQnKV6SpZaEyCMhPbOr1/XKttjKKoiCmPzLbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=lnlPk5X0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07343606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07343606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=lnlPk5X0
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2f59de176so6694568b3a.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 11:22:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798917768; cv=none;
        d=google.com; s=arc-20260327;
        b=BUh6XmXmD6zdtJjL4LPUrSqNQAei9kj97WbUbVlJntXyfJXB0EjH3Mwt8KJUjV7CS3
         aOqTJLAZy6U/h7mWz54LX8oSnLEPZLnPUTtbbMvZlw5PqafWmOqDZk6OxYZKntPavPdZ
         UzNY8Ir0f0fQn8SBp5TciMIiOjvEmfgw+D1BAE+hGJuGkOnyinBc7PxEm1xY5mRQv6Da
         VBIcMQ1ImPHRZBKMAL9yABdpkThIbYbtZ02+IrXZ6IIwhxQbng5FCC8wUdkFe4ayci/2
         zVliVeMePEtEpqRjeu0n2XDNzThh/oqRTiKeOaTeFByZKCvFbLgDU3x3SnuM4r0FfxvA
         5i5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qdE/cd7+M4g4x7T1ee6isTRxrvSrt5+PTl/Z1c2U2MY=;
        fh=OjFhvsztIOjGUfe6nvCohgiIzIxElr2o6rKYXmlf050=;
        b=naX+ccKw6TYuBgDpxiTMC04i+lKslFpViHTtyQ0DDkcpcY4NnVGFtFggvBzrlnCscc
         hTwUxtHmhF6rbACdcGUkycZrfy0BzVRVEJBaLlr5u4XBiQAW4G49Ej+GIa6pDqj2gEiN
         L676Rz6g5Z/TBa8xvhCQisSYOxlQzojpGzGY7O1K5eRcakR0xQkN6xc0dUn6mkYPAzJC
         qZM4AlXZ3csJU1/CwVs7ajktzfBYweD9X5Jw7J0z54emuXuVmDHeasJSJOn1Rp4nutpi
         p+Iiyl0XXQQrhDdXoYCA1X8tyaR1RjuEgUaugfCd/7mFOtdqTfihv3tx72/XZHonNWnc
         TvzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798917768; x=1799522568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qdE/cd7+M4g4x7T1ee6isTRxrvSrt5+PTl/Z1c2U2MY=;
        b=lnlPk5X05DUVYIWvZ6LW4fb4Xfe2vw4USYmFWD2jE7NwH6hrp+7T9WwhOW8kN9SGgS
         6CO0YNv9srkMSOAiAJCevHJjSXK5HxJSsl4whNZto19AmWLdOkpCoUXlFXiR4/pBNoTT
         ShsQ7X1xruM1iJFlJUseofX1I4FE9tuSz93v8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798917768; x=1799522568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdE/cd7+M4g4x7T1ee6isTRxrvSrt5+PTl/Z1c2U2MY=;
        b=Q1XyaZn977osdw7z09y5PnyVrXV7S9wdWX78fVtuzxJZyPdqFk+nxsS7loI4N9cl1Q
         a+DmvqLkDHAoAe3Vb0srUNXlk9fx+xk8fQQ/qphYCtxG71QOotmffigROpvJdgw1gZoj
         VB+JWYH6pg+8CWnC3eHFZ3BOftrT2Ahql66Zyi9F0a+jMfPPZPTWCCPg8gllkebWy3U9
         bkmC9ROrsr09WNeMQe/A+WxoFTPwA52RE1gwMThtyf3bdB3nTVDDWPm7T4+lfqePvGZr
         Gje6sf5i5pzbwCKz4FHysA4LvVj7IuxPh2/jW65zEQ1cwpYfkLwvLNRJ8n8a1Eca4CGo
         MBwQ==
X-Gm-Message-State: AB4q+uE7y2/tJgBp6FWeKzhyTLnRtQmP8KYvbsyv4WErtrF8tz4MNwzb
	KyKtiZU/6oNv42N79gUNx9kfCGXKgeozX77i97ajNbkAjdQB0KzReQkcHU8RQiyMTb7N6p5Wpzy
	VforGeKWLaZ8khgJKIGLnFRLQlT/pbPsgEMBbz4Yo
X-Gm-Gg: AZFdTZeciyLUZsqZvm6mQC8CUvDUSoiGysaeQpkevNGVgPIAD+v0WG0rPeVJZgbr+/z
	+nMfg9IczHIzJZdeNcbL7RUSTHQXF3ahMDXLtlTz+6gvKpiIItKWJDCJuaY7AI+dZA1vCl4jMhv
	ZhUBpngNfLCvLUsOe7h1CsJyAN5VrhNOrzezB50Zn5lzcRC582dZtzOJ4Y+xcq5WUoUeUxH6W18
	uOuxn+g+RxHBrm87bAm2XcUbBhSTTCrPiA+NsiDRh0pi+1zUvraKXx6kxjDHGYYwGHrFI1VcTwB
	sBmWb2rGHXvNP2zKNX79ah/+73EtJ9B4YqGcg2ZA+jOLbnC2m95+KTVf8EUkNBXEtcQvwuu+lM+
	ELjnXLbiaxeZdWmgxG1q81qaUIc6jolxWAERr0t9GE4Ofr7ctRq5SskdLlyjHzHVnQQgQ+ie1Q7
	gpoRw8Ax9IA3u92tfoCixqzsCO1Ib5xOTJ7eLjGHVZ/bYaQyD8SFkEmPMtruZIWJheFnzyKntic
	pdXCqHXbSdZJOiaETJ9UfzBedNv
X-Received: by 2002:a05:6a00:9095:b0:8f2:2cad:1d10 with SMTP id
 d2e1a72fcca58-8f274dd335emr29543022b3a.14.1798917768174; Sat, 02 Jan 2027
 11:22:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <SER-QDTR.v2.r0.20261229113907-1@mojatatu.com> <179891400136.2435140.926908364476357248@kernel.org>
In-Reply-To: <179891400136.2435140.926908364476357248@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sat, 2 Jan 2027 14:22:35 -0500
X-Gm-Features: Aa3M54pG9OrbPBvKSJIwJ9fC7N8nLJTs5T2hRzk3RdO0wCg22iDrDuqhErtI9vc
Message-ID: <CAM0EoMm9EhC9uoJHESeuJkjDG=aNGJ8NzXBFMFr88hAYUYAJeQ@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net/sched: sch_sfq: serialise perturbation
 rehash with reset
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, vinicius.gomes@intel.com, victor@mojatatu.com, 
	toke@redhat.com, stable@vger.kernel.org, 
	syzbot+9744ccaabe337c6fb123@syzkaller.appspotmail.com, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jan 2, 2027 at 1:20=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> New issues:
> - [Low] The commit message says that sfq_change()'s limit-shrink
>   sfq_drop() loop does not take perturb_lock and that, with HTB offload,=
=E2=80=A6
>

I am not going to send another version to fix this prose and then wait
a week for another review.
The code is correct.

> Pre-existing issues:

Captured the pre-existing issues for future fixes consideration.

cheers,
jamal

> - [High] This problem wasn't introduced by this patch, but
>   sfq_perturbation() can still rehash a live sfq under a stale root=E2=80=
=A6
> - [Low] This problem wasn't introduced by this patch, but the comment
>   above qdisc_reset() (net/sched/sch_generic.c:1110) still says "Under=E2=
=80=A6
>
> --
>
> net/sched: sch_sfq: serialise perturbation rehash with reset
>
> This commit adds a private perturb_lock to sfq, taken around the rehash i=
n
> sfq_perturbation() and around the dequeue/free loop in sfq_reset(). It
> prevents the perturbation timer from rehashing an sfq while
> __qdisc_destroy() resets it without the root lock.
>
> Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.=
74363-1-kylebot%40openai.com
> Link: https://lore.kernel.org/netdev/cover.1795540952.git.kylebot@openai.=
com/
> Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@ke=
rnel.org/
>
> > sfq_change()'s limit-shrink sfq_drop() loop does not take perturb_lock;
> > with HTB offload it is left to the same separate fix as
> > htb_offload_move_qdisc().
>
> [Severity: Low]
> Can the limit-shrink loop in sfq_change() ever run on a populated sfq in =
this
> tree?
>
> sfq_qdisc_ops in net/sched/sch_sfq.c has no change callback:
>
>         .change         =3D       NULL,
>
> so qdisc_change() in net/sched/sch_api.c rejects option changes:
>
>         if (tca[TCA_OPTIONS]) {
>                 if (!sch->ops->change) {
>                         NL_SET_ERR_MSG(extack, "Change operation not supp=
orted by specified qdisc");
>                         return -EINVAL;
>                 }
>
> The only remaining caller is sfq_init(), before the slots are allocated a=
nd
> before any packet can be queued. sch->q.qlen is 0 at that point, so this
> loop in sfq_change() is never entered:
>
>         while (sch->q.qlen > q->limit) {
>                 dropped +=3D sfq_drop(sch, &to_free);
>
> Could this sentence, and the matching v2 changelog entry, be dropped or
> corrected so it isn't read as an outstanding dependency?
>
> > diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
> > index 8bbcfc9e85d94..62241d8b242c5 100644
> > --- a/net/sched/sch_sfq.c
> > +++ b/net/sched/sch_sfq.c
>
> [ ... ]
>
> > @@ -519,10 +520,14 @@ sfq_dequeue(struct Qdisc *sch)
> >  static void
> >  sfq_reset(struct Qdisc *sch)
> >  {
> > +     struct sfq_sched_data *q =3D qdisc_priv(sch);
> >       struct sk_buff *skb;
> >
> > +     /* A detached sfq can be reset without its root lock held. */
> > +     spin_lock_bh(&q->perturb_lock);
>
> [Severity: Low]
> This is a pre-existing issue and was not introduced by this patch, but sh=
ould
> the comment above qdisc_reset() in net/sched/sch_generic.c be updated as =
well?
>
> It still says:
>
>         /* Under qdisc_lock(qdisc) and BH! */
>
>         void qdisc_reset(struct Qdisc *qdisc)
>
> while __qdisc_destroy() calls qdisc_reset() without taking qdisc_lock() o=
r
> disabling BH:
>
>         gen_kill_estimator(&qdisc->rate_est);
>
>         qdisc_reset(qdisc);
>
> The new comment in sfq_reset() is accurate, but the two comments now desc=
ribe
> different locking rules for the same reset callback.
>
> Would it make sense for the qdisc_reset() comment to mention the destroy-=
time
> exception?
>
> >       while ((skb =3D sfq_dequeue(sch)) !=3D NULL)
> >               rtnl_kfree_skbs(skb, skb);
> > +     spin_unlock_bh(&q->perturb_lock);
> >  }
> >
> >  /*
> > @@ -613,9 +618,11 @@ static void sfq_perturbation(struct timer_list *t)
> >       rcu_read_lock();
> >       root_lock =3D qdisc_lock(qdisc_root_sleeping(sch));
> >       spin_lock(root_lock);
> > +     spin_lock(&q->perturb_lock);
> >       q->perturbation =3D nkey;
> >       if (!q->filter_list && q->tail)
> >               sfq_rehash(sch);
>
> [Severity: High]
> This isn't a bug introduced by this patch, but can sfq_perturbation() sti=
ll
> rehash a live sfq while holding a stale root lock?
>
> root_lock is sampled, then acquired, and never rechecked. With HTB offloa=
d,
> deleting another leaf class can move a live sfq leaf to a different queue
> through this path in net/sched/sch_htb.c:
>
>   htb_destroy_class_offload()
>     htb_offload_move_qdisc()
>
> If the perturb timer fires during the move, is this sequence possible?
>
> CPU0
> htb_offload_move_qdisc()
>     qdisc =3D dev_graft_qdisc(queue_old, NULL);
>
> CPU1
> sfq_perturbation()
>     root_lock =3D qdisc_lock(qdisc_root_sleeping(sch));
>     /* resolves to the noop_qdisc lock */
>
> CPU0
> htb_offload_move_qdisc()
>     cl_old->leaf.q->dev_queue =3D queue_new;
>     qdisc =3D dev_graft_qdisc(queue_new, cl_old->leaf.q);
>     dev_activate(dev);
>     /* the leaf is live again under its own lock */
>
> CPU1
> sfq_perturbation()
>     spin_lock(root_lock);
>     spin_lock(&q->perturb_lock);
>     sfq_rehash(sch);
>
> CPU0
> sfq_dequeue()
>     skb =3D slot_dequeue_head(slot);
>     sfq_dec(q, a);
>
> There is no grace period between the two grafts, so the rcu_read_lock() i=
n the
> timer doesn't prevent this.
>
> sfq_enqueue() and sfq_dequeue() on the live path hold only the leaf's own=
 root
> lock and don't take perturb_lock, so the two sides share no lock.
>
> Could that corrupt the slot skb lists, q->dep[] and q->tail, and lead to =
a
> use-after-free or double free of the queued skbs?
>
> The commit message defers htb_offload_move_qdisc() to a separate fix, but=
 the
> only uncovered sfq code it names is the sfq_change() loop. Could it also =
say
> that the live enqueue/dequeue path is exposed, and reference the separate=
 fix?
>
> Alternatively, would it work to re-read qdisc_root_sleeping() after takin=
g
> root_lock, and retry if the lock no longer matches?
>
> > +     spin_unlock(&q->perturb_lock);
> >       spin_unlock(root_lock);
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/SER-QDTR.v2.r0.20261229113907%40mojatatu.com
