Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798918034;
	b=R4ikQep3mQ6hS1uB/lJmUl06EPklLwiEEsZABr0rlM+V5y406BPpjhNXZcL2N1l45LaM
	 A3pCyshkeyESI0pIZPLBFFi+6pt2ihQ+T8HE/HlR79qxM7AbOkmUc02jZQ7fhKmIkWaRR
	 LtRzGFHBBA7GbD84Nd76n/UT3bCFnsNIiHxQ1kJr31X24t081r/JgJTaEejf5eFezyLN0
	 NmsV04WlF5NTO9H7KEFaQ2MFZuuWxAcwL+WQ/xogqVZiDfteH6g8MFpgCt7XfjAqppKzG
	 t3+FXTw+Mh5wGYL+fk8X+DmTKA333D33VIb7tf0dOIgaq5QFU1kKo+TbOrg8uh01GmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qm9rqs6UoWOqU1Xc8C9CKsiOV2+ZzZJM9Abe3FAKRYM=;
	b=B+olkh0pL84Fe648J+wMnofv52YKlMsprEiymK/C5HTOAKfu+7rT6dKNGCe1d3WJ/5OT
	 hF6AGAPXliKF77C8Ls4d1bgjOgfKxCrSjxAu+RSIf840hyh1hVddxFIdzCiMUN7fhUcoR
	 0cyFEH0rKSETvPxHVnsTYIno6jH/e3FtF/6s6PfmQ1gO/9Jl0VDTGw9h1t7Ebu+fMKgIY
	 Kg8uxV0PUWzssXBIwb9Kce9FX3WaS1U6eURU5iOTALE6LiSt8TSJ7Sjdqq3qBdteohsRr
	 VVxXU1n8EK9nO2m5IvvWPBGMZci6SKBQQHuTnPUSbuYV0dmOysRaCh+XwCeFqr8JnRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=xdntG4yp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B46A606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B46A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=xdntG4yp
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so6464527b3a.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 11:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798918033; cv=none;
        d=google.com; s=arc-20260327;
        b=Ohgm2CZnqO8xDzTA2XYju77LE9jymReijom9IQJm+hR9bWsHiH07WtM+CSna51dMsP
         8DnAekUKhwD5MXrEbBVPHj0EWkdhB2mcS73HPLp22aOJizLZmbTOr5lOG2KnzyeyixHO
         MUrjdtwWvWmQCUKtOw1Ll4R1w8NoYtouIakmftz1O/TDmQsH8HqhI2A5o90ZygPitXL7
         ptKTzFRXIjB23EaoO5Id9OU2qoj9LL376FO6B4qJorzzi7kWoHMddqCu7HhnOAi6C22c
         qH/lLc/rzKjJOuvbnB52OBq5OcSlKYrMzWu0tx9Lhoh0xilTNDaU4t4midXZxWCIHLiT
         4fEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qm9rqs6UoWOqU1Xc8C9CKsiOV2+ZzZJM9Abe3FAKRYM=;
        fh=OjFhvsztIOjGUfe6nvCohgiIzIxElr2o6rKYXmlf050=;
        b=VhOA+Z6F8n/aqP8KPQuGpLCd9VXqzbkesE3jFDwBT9QOs/33tB8zdjqYG6mCXrjG45
         fq8R9Ypt05Fw6Sd3R/7PJhpMWQ4SprEbV0wPIWspI5IIKECOHuXgob6VNZYww76yFWf7
         kTpsHG+sENBF7R7UQbV6bFa/kEgBbl1RoLVQtHSkZ1NUSiFkJ4It1vQ8UHmThsgaMtvL
         Vq+r4lM2i9VMeqhQuhdWRn+vkdSDw/fXHvls8n2fNoSuX+LQQ6XayAswl3SB46DAArK4
         Ooe2pXxfxyPu/XGCod/Fnzxq5/+jYB9csKCPrEFiyC8mVfK24KLR596z6GI58gD5VY0m
         Gh8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798918033; x=1799522833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qm9rqs6UoWOqU1Xc8C9CKsiOV2+ZzZJM9Abe3FAKRYM=;
        b=xdntG4ypVD2cyDdPmRmefsQRq8QN/zyuY1r3pAMtTdadybDgn/csqd1dhalfbEgW69
         O4kF15AyfDPeSu5wYV7P4HtcA3Fm0W6eFcbQKPMZMUMgKtBZgZnR0SqCbpXjYpEEnEhY
         D3WcgAs8IZ3qDB+GDuiccm4vKLuSUBvBmdWA8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798918033; x=1799522833;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qm9rqs6UoWOqU1Xc8C9CKsiOV2+ZzZJM9Abe3FAKRYM=;
        b=NTAZVyXrEbtGhqrVjB/F5Z6yyPui6n8jphU6WweW3Ec0WYQEyNbq02G3BKDWtudYN2
         qycrdgNmxXg6I2H512HK2Y9eNnQac3I7HBSibYINZAzztLNfnZIxPkAfPA91s26zOUKX
         cZCxTPwY6psuWxW1QC6ONVKmZgxHfVQiCFkn8pqRSanzjZ0395gs5ydZ138/tw/reLZ1
         zInKkjHHZLQmcqeFimbZx/f0Wb1mRSgMQK53sURqDu/5yOpT4DXHc1pRxZRhqp0ZrRCC
         aAEq99pxcFwLa5z0I5mK+hkjl5gKGuAXvnmmkmABMd0ZpKqtW++yXOh93WzbpFZGMYsT
         i6wA==
X-Gm-Message-State: AB4q+uElTVezJN4oy4iMOkgg+76oVmF9pH1sxDa8/aXcnyjWPzAKcDLx
	rIQQRung4+w6ScrCmxo/WlsnBKyJSJfdsxemfkiIDI2R7cq2PyRnsZ92bBsrxwVUYoU8bs5V271
	x6cETE/T4zUtrunqld6WhNAi19ZhqBsRPlibnGLRC
X-Gm-Gg: AZFdTZcXsfm8ESQBM9gjpUNN3MTv4Hf10exYtJ/QyPczhXsfc0JUJuLr3PYvpsMll9y
	zsTNS1sGESnUSeuenUAQMNBM8sd/T+tmIIq+XBnKSIrMAd5Gz1Q4MvTYz4l6dDr4AwUK4+mjndZ
	BaACoS2yIug7MkbOSjUqlcLAR6zxXUnIhdoPoOpJ/okhd2RUR2LuZPeWPMRB8bX1NM2OI3s5GBL
	C2DKK+GrnOTOymuMU8eb8K+uQ/dTQoM5R5q7H5v0u5vXnS7NlZr7MV4aivUwH51WuGkQroq9wE1
	sFvRL8dX1xfNODBABVGqmfucg9rOJGl7ukJMC+OD9ATRibEzLLc7c6vgMRm6+GEUB1hI2SS6Zv+
	fr6t8q69s1Pz8vtqGk/yXKnLtYqc2qzsML0BZJ7NOmyxMCzD+7XUzywxduRq3j/ch8wJC3VWvER
	DHxdro55tyObEh2IqxiZ8BkPSZiU37+jd0ngGCwXpTpjTBMI0/Zm43tfCb8U0RlU4S8l+wsybQ4
	g6sBF/1DwhCKaSZFT3otzqkf3HK84N1CsBcq8NTI+Dr9qBpcQ==
X-Received: by 2002:a05:6a00:420c:b0:886:31d3:51a2 with SMTP id
 d2e1a72fcca58-8f274e01fb9mr26171308b3a.39.1798918032813; Sat, 02 Jan 2027
 11:27:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <SER-QDTR.v2.r0.20261229113907-2@mojatatu.com> <179891400282.2435140.13469115711754166831@kernel.org>
In-Reply-To: <179891400282.2435140.13469115711754166831@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sat, 2 Jan 2027 14:27:01 -0500
X-Gm-Features: Aa3M54pXxT1EpryMj41tk9g9pkV_UhJKj4vYEJ-jfXVVluGcSWYfQx9xfqyzjdU
Message-ID: <CAM0EoMkyCzsMfLkctSvVG6aCj3_qFcmku-rFyr2OwqL88hDy4w@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] net/sched: reset the replaced qdisc before
 unlinking it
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
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 (1) =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [Medium] net/sched: qdisc_graft() resets shared TX root qdisc
>   num_tx_queues times
>

This is a performance/latency consequence of the pre-existing
dev_deactivate_many(reset_needed=3Dtrue) behavior, which is already
reachable today via device close and carrier-down linkwatch. IOW, it
is a hardening issue which belongs in net-next.

For this reason I am not planning to re-spin a v3.
The pre-existing issues are captured for future potential fixes.

cheers,
jamal

> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but in software
>   mode taprio_graft() replaces q->qdiscs[cl - 1] without holding the=E2=
=80=A6
> - [Medium] This problem wasn't introduced by this patch, but in software
>   (non-full-offload) mode taprio_graft() drains the replaced child with=
=E2=80=A6
>
> --
>
> net/sched: reset the replaced qdisc before unlinking it
>
> This commit drains a qdisc that is being replaced under its sleeping-root
> lock before it is unlinked, so that child timers such as sfq_perturbation=
()
> cannot run against a removed or replaced parent. It covers transmit root
> replacement and the mq, mqprio and taprio graft paths, partly restoring t=
he
> reset removed by commit 47e8dbb6e763.
>
> Link: https://sashiko.dev/#/patchset/20261106161455.2412769-1-edumazet%40=
kernel.org
> Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261106161455.=
2412769-1-edumazet%40kernel.org
> Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@ke=
rnel.org/
> Link: https://sashiko.dev/#/patchset/SER-QDTR.v1.r0.20261224151213-2%40mo=
jatatu.com
> Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v1.r0.=
20261224151213%40mojatatu.com
> Link: https://lore.kernel.org/netdev/179849185414.2435140.114260035854306=
29905@kernel.org/
>
> [ ... ]
>
> > diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> > index 9902a87c28fa5..0eaaa1446a173 100644
> > --- a/net/sched/sch_taprio.c
> > +++ b/net/sched/sch_taprio.c
> > @@ -2392,11 +2392,16 @@ static int taprio_graft(struct Qdisc *sch, unsi=
gned long cl,
>
> [ ... ]
>
> > +     } else if (*old && *old !=3D &noop_qdisc) {
> > +             sch_tree_lock(sch);
> > +             qdisc_reset(*old);
>
> [Severity: Medium]
> This isn't a bug introduced by this patch, but should the packets discard=
ed
> here also be subtracted from the taprio root's q.qlen and qstats.backlog?
>
> In software mode, taprio_enqueue_one() in net/sched/sch_taprio.c charges =
the
> root for every packet handed to a child:
>
>         qdisc_qstats_backlog_inc(sch, skb);
>         qdisc_qlen_inc(sch);
>
>         return qdisc_enqueue(skb, child, to_free);
>
> The matching decrement in taprio_dequeue_from_txq() only runs after a
> successful dequeue, and qdisc_reset() clears only the child's own counter=
s.
>
> If the old child holds N packets when it is replaced or deleted, the root
> keeps reporting those N packets and their bytes until the root itself is
> reset. Repeated child grafts under load add to the error.
>
> tc_fill_qdisc() then exports the stale values to userspace, and
> transition_one_qdisc() can schedule an empty tree:
>
>         if (!qdisc_is_empty(new_qdisc))
>                 netif_schedule_queue(dev_queue);
>
> The commit message says the root counts are already off "after a graft to=
day"
> and leaves this to a follow-up. Could it also mention that the drift come=
s
> from 47e8dbb6e763, the commit in the Fixes: tag?
>
> Before that commit, dev_deactivate() on an IFF_UP device reset each tx qu=
eue's
> qdisc_sleeping. In software mode that is the taprio root, so the root cou=
nters
> were cleared together with the children.
>
> This branch already holds the right lock, so could it snapshot the child'=
s
> qlen and backlog before the reset and subtract them from sch?
>
> Switching to qdisc_purge_queue() alone would not be enough for user-graft=
ed
> children. taprio_graft() sets TCQ_F_NOPARENT on them, and
> qdisc_tree_reduce_backlog() stops at that flag.
>
> > +             sch_tree_unlock(sch);
> >       }
> >
> >       q->qdiscs[cl - 1] =3D new;
>
> [Severity: High]
> This is a pre-existing issue, but can a software mode dequeue still pick =
up
> the old child between sch_tree_unlock() and this store, and then use it w=
hile
> it is being destroyed?
>
> taprio_dequeue_from_txq() in net/sched/sch_taprio.c loads and uses the sl=
ot
> under the root lock, while taprio_graft() writes it without that lock:
>
> CPU A                                CPU B
> taprio_graft()
>   sch_tree_lock(sch)
>   qdisc_reset(*old)
>   sch_tree_unlock(sch)
>                                      net_tx_action()
>                                        takes the root lock
>                                        taprio_dequeue_from_txq()
>                                          child =3D q->qdiscs[txq]
>                                          child->ops->peek(child)
>   q->qdiscs[cl - 1] =3D new
> notify_and_destroy()
>   qdisc_put(old)
>     old->ops->destroy()
>
> The window looks open when taprio was attached while the device was down =
or
> had no carrier. If the device is down, qdisc_graft() and taprio_graft() s=
kip
> dev_deactivate().
>
> Without carrier, dev_activate() returns early and dev_queue->qdisc stays
> noop_qdisc. A later qdisc_deactivate() then acts on noop_qdisc and return=
s:
>
>         if (qdisc->flags & TCQ_F_BUILTIN)
>                 return;
>
>         set_bit(__QDISC_STATE_DEACTIVATED, &qdisc->state);
>
> In both cases the taprio root never gets __QDISC_STATE_DEACTIVATED, and
> advance_sched() keeps scheduling it.
>
> struct Qdisc itself is freed after an RCU grace period, but a child's pri=
vate
> data may not be. With a multiq child, multiq_destroy() in
> net/sched/sch_multiq.c does this immediately:
>
>         kfree(q->queues);
>
> while multiq_peek() may still be walking that array without checking qlen=
, so
> having drained the child first does not help:
>
>         qdisc =3D q->queues[curband];
>         skb =3D qdisc->ops->peek(qdisc);
>
> Would that be a use-after-free of q->queues?
>
> Could the q->qdiscs[cl - 1] store move inside the sch_tree_lock() section=
,
> with the lock also taken when the old child is NULL or noop_qdisc?
>
> [ ... ]
>
> > diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> > --- a/net/sched/sch_api.c
> > +++ b/net/sched/sch_api.c
> > @@ -1198,7 +1198,7 @@ static int qdisc_graft(struct net_device *dev, st=
ruct Qdisc *parent,
> >               }
> >
> >               if (dev->flags & IFF_UP)
> > -                     dev_deactivate(dev, false);
> > +                     dev_deactivate(dev, !ingress);
> >
> >               qdisc_offload_graft_root(dev, new, old, extack);
> >
>
> [Severity: Medium]
> Does this reset a shared root qdisc once per tx queue?
>
> For a transmit root replacement or delete, reset_needed is now true, so
> dev_deactivate_many() in net/sched/sch_generic.c does:
>
>         netdev_for_each_tx_queue(dev, dev_reset_queue, NULL);
>
> dev_reset_queue() resets whatever dev_queue->qdisc_sleeping points to,
> and nothing checks whether the previous queue pointed to the same qdisc.
>
> A root without ->attach() (fq, fq_codel, hfsc, tbf, sfq, ...) is grafted
> onto every tx queue by the loop further down in qdisc_graft(). Software
> HTB and software taprio do the same from htb_attach_software() and
> taprio_attach(). In all of these cases the same ops->reset() runs
> dev->num_tx_queues times, each time under the root lock with BHs
> disabled, and all of it under RTNL.
>
> The repeated calls are not cheap just because the first one emptied the
> qdisc. fq_reset() walks all of its hash buckets again, fq_codel_reset()
> walks all of its flows, and htb_reset() walks the whole class hash and
> resets every leaf.
>
> Software taprio looks like the worst case, since taprio_reset() itself
> loops over all the children:
>
>         for (i =3D 0; i < dev->num_tx_queues; i++)
>                 if (q->qdiscs[i])
>                         qdisc_reset(q->qdiscs[i]);
>
> That makes the number of child resets quadratic in the number of tx
> queues: 4096 of them on a 64 queue device for a single root replace or
> delete.
>
> This is control path only, but it can add softirq latency and RTNL hold
> time on large multiqueue devices, and the baseline avoided it by passing
> false here.
>
> One reset of a shared root should be enough to drain it before it is
> unlinked. Could dev_deactivate_many() skip a queue whose qdisc_sleeping
> is the same as the previous queue's, or could qdisc_graft() reset the
> shared root once and keep the per-queue walk for roots like mq that have
> a distinct qdisc on each queue?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/SER-QDTR.v2.r0.20261229113907%40mojatatu.com
