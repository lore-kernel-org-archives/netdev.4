Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622772;
	b=Whgh9qBJEpwpTYZuNmIkBUmBuTQDDcjGssK5xcCNAeHsP5x+wot/JhYDdUFVeoMp0k0Z
	 kJynBCfPcm4bEmOuC4DZqgKiCZqc6btM1vnbPMTlF5OFWLdfIi5iJcmuQ36bx2Gyprjy0
	 qZCgyOSs+NqtsBZpcqkS2Y5jbScib9Dri8mrlvJd99Hg0qUyvgFnEM6dRlzAOVW0zHwvj
	 rL9rNqhoZqGVVHpMEhJiK9oL64OKxgXbh5aNB6KYpVsfyv8k5EjAhbHz7/OIgxA3t9DwV
	 JcOfEIbBOQ3tQt06DMi1owto1SeDD+asdKggA/T3iMzKwar1gZDZnE4RHLMrHwoUucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622772;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6/0ufIOKBSMhwilxDQJTxYIMrml05EANkElJibKmbhQ=;
	b=X/ZqI/iubcf0EXE74m1tYG4pdqJ3TmQXjfNIxKtOydvJq6KcXqeyHQK2gRsbB9hkVMxM
	 mEzFGn8jqLEw+9biIzh22xZX2fAPYIZDXrA+wtegVoJvAib2tDwpEjzhZ4OFXVr0TflaM
	 PIfxqhOKgJlLyjoFDAsibTqpHPH3l7M7u3vNlDYX5Drk5OgeD5TWyHTqzIDQdWJjnJWkr
	 nZu/xhHHYjh1IGXsroInznea54uKaicArV/m6HrcAsAXEi5nXQfaGfA17Yh+W5rfhwv+N
	 Mz/MHFL3UfkGGWlzr2URETxEQfYt9ZckG7ELlk55A8Dq/KUWxvKi5e0EpWOtv4jR4bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jjdb4d0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7302E606A689
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jjdb4d0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33521F000DA;
	Wed, 30 Dec 2026 09:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622772;
	bh=6/0ufIOKBSMhwilxDQJTxYIMrml05EANkElJibKmbhQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Jjdb4d0dx09px7gIiqBhOZJ9Q/MqiIjggISAMLg0/UAJ24OPVkmFZVgOQXniTYX4x
	 YmwHKV/p9LlUPhHfgc1fgDwaDigJQEMgvY/1pbZmd8cNRNNx8xOPOFGctPxQyiGWO3
	 yJU9ifRYaqmCNUQEhQXzSD2G1Ws2rWuQ3BgRzAvMpgwoJeXcu9wVrR+K97fvgpsUAT
	 GphSUTmKT0tVMLhDIgf+SifiXXK13Xq++ckqXNQ2/fnq0BLDkFsrSBf+6ZMRHFQ16U
	 VAnptl/4C/lSM0uJky1eIoTOnCsgapEBXqQ0iPqftiVRM5TKXky+uvV5vPiTF9gWpu
	 gx0o8VKfysHog==
Subject: Re: [PATCH] net/sched: reject re-grafting existing qdiscs onto
 another TX queue
From: netdev-bot+sashiko@kernel.org
To: kernelresearch@proton.me
Cc:
 netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us, kuba@kernel.org
Date: Wed, 30 Dec 2026 09:26:11 +0000
Message-ID: <179862277117.2435140.15911764869388378851@kernel.org>
In-Reply-To: <7A-L0Vts7lD_c6_kIqAQGoW8RGKzQuxep8SUXWWuK09qoRSjTYP5xUEJ1MXu4r2g5pjlQlepGd_voPVshvTt4YrIlkDbPXfRDnI679Hiw5s=@proton.me>
References: <7A-L0Vts7lD_c6_kIqAQGoW8RGKzQuxep8SUXWWuK09qoRSjTYP5xUEJ1MXu4r2g5pjlQlepGd_voPVshvTt4YrIlkDbPXfRDnI679Hiw5s=@proton.me>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [High] The fix is incomplete.
- [Low] The re-graft check in __tc_modify_qdisc() does not handle a NULL
  return from qdisc_select_dev_queue() separately, so it can report the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  htb_offload_move_qdisc() in net/sched/sch_htb.c moves a live leaf…

--

net/sched: reject re-grafting existing qdiscs onto another TX queue

This patch makes __tc_modify_qdisc() refuse a handle-based re-graft when the
existing qdisc's dev_queue differs from the TX queue selected by the target
parent. The queue selection is factored out into qdisc_select_dev_queue(),
which is now shared with the qdisc creation path. The goal is to prevent
sch_tree_lock() and the datapath from using different root locks on the same
child qdisc.

> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> index c3ea91560b90a..82ba8893cf4c1 100644
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c
> @@ -1669,6 +1669,17 @@ static bool req_change(struct nlmsghdr *n)
>  		!(n->nlmsg_flags & NLM_F_EXCL));
>  }
>  
> +static struct netdev_queue *qdisc_select_dev_queue(struct net_device *dev,
> +						   struct Qdisc *p,
> +						   struct tcmsg *tcm)
> +{
> +	if (p && p->ops->cl_ops && p->ops->cl_ops->select_queue)
> +		return p->ops->cl_ops->select_queue(p, tcm);
> +	if (p)
> +		return p->dev_queue;

[Severity: High]
This is a pre-existing issue, but can p->dev_queue already be stale here when
p is nested below an offloaded HTB leaf?

When an offloaded HTB class is deleted and the driver reports that another
class was relocated into the freed queue (mlx5e_htb_leaf_del() does this),
the call chain is:

htb_delete()
  htb_destroy_class_offload()
    htb_offload_move_qdisc()

and only the leaf itself is updated:

net/sched/sch_htb.c:htb_offload_move_qdisc() {
    ...
	if (!(cl_old->leaf.q->flags & TCQ_F_BUILTIN))
		cl_old->leaf.q->dev_queue = queue_new;
	cl_old->leaf.offload_queue = queue_new;
    ...
}

If that leaf is a drr qdisc A with another drr qdisc B grafted under one of
its classes, B->dev_queue still points to queue_old.

sch_tree_lock(B) then locks queue_old->qdisc_sleeping, while the datapath
reaches B under A's lock on queue_new.

Could drr_delete_class() on a class of B then free the struct drr_class while
drr_enqueue() or drr_dequeue() is using it?

This is the same stale dev_queue condition the commit message describes, but
it is reached without a handle-based re-graft, so the new check does not cover
it.

> +	return netdev_get_tx_queue(dev, 0);
> +}
> +

[ ... ]

> @@ -1749,6 +1760,11 @@ static int __tc_modify_qdisc(struct sk_buff *skb, struct nlmsghdr *n,
>  					NL_SET_ERR_MSG(extack, "Ingress cannot graft directly");
>  					return -EINVAL;
>  				}
> +				if (q->dev_queue != qdisc_select_dev_queue(dev, p, tcm)) {
> +					NL_SET_ERR_MSG(extack,
> +						       "Cannot move an existing qdisc to a different TX queue");
> +					return -EINVAL;
> +				}

[Severity: Low]
Should a NULL return from qdisc_select_dev_queue() be handled separately in
__tc_modify_qdisc()?

mqprio_select_queue() returns NULL for traffic-class classids, which
mqprio_find() accepts as existing classes. htb_select_queue() returns NULL in
offload mode when the driver query fails or gives an out-of-range qid, for
example for a class that has become an inner node:

net/sched/sch_htb.c:htb_select_queue() {
    ...
	err = htb_offload(dev, &offload_opt);
	if (err || offload_opt.qid >= dev->num_tx_queues)
		return NULL;
    ...
}

If a retained qdisc's numeric parent matches such a class, the request is
still correctly refused with -EINVAL, but user space is told about a different
TX queue when no TX queue was selected.

The create path passes the same NULL to qdisc_alloc(), which reports "No
device queue given" instead.

>  				qdisc_refcount_inc(q);
>  				goto graft;

[Severity: High]
Is comparing dev_queue enough to make this re-graft safe when q was previously
a child of mq, mqprio, taprio or offloaded HTB?

Those parents mark the child, for example:

net/sched/sch_mq.c:mq_graft() {
    ...
	if (new)
		new->flags |= TCQ_F_ONETXQUEUE | TCQ_F_NOPARENT;
    ...
}

and nothing appears to clear TCQ_F_NOPARENT afterwards. Consider this sequence
on a multiqueue device:

  - create root mq 1: with child 10: at parent 1:1, so 10: uses txq0
  - delete the root while an in-flight RTM_NEWTFILTER holds a reference
    on 10:
  - create root drr 1: (also txq0) and add class 1:1
  - replace parent 1:1 with handle 10:

The numeric parent matches and both dev_queue pointers are txq0, so the new
check passes. The stale flag then stops the walk in
qdisc_tree_reduce_backlog() before the new parent is notified:

net/sched/sch_api.c:qdisc_tree_reduce_backlog() {
    ...
		if (sch->flags & TCQ_F_NOPARENT)
			break;
    ...
			cops->qlen_notify(sch, cl);
    ...
}

If class 1:1 is deleted with packets queued, drr_delete_class() relies on that
notification to unlink cl->alist from the active list.

Does this leave the freed struct drr_class on drr_sched.active, so that the
next drr_dequeue() dereferences it here?

	cl = list_first_entry(&q->active, struct drr_class, alist);
	skb = cl->qdisc->ops->peek(cl->qdisc);

The commit message says re-grafting within the selected queue is unaffected,
but this looks like a use-after-free of the same object without a TX queue
change.

Would refusing to re-graft a detached qdisc be a better fit than comparing TX
queues?

[Severity: High]
Can q still be linked under its original parent when __tc_modify_qdisc() takes
this reference and jumps to graft?

The new check does not verify that q was unlinked from its previous parent.
With everything on txq0, this sequence seems possible:

CPU0                                CPU1
RTM_NEWTFILTER on parent 1:
  __tcf_qdisc_find()
    takes a reference on
    old root drr 1: (P1)
                                    delete root P1
                                      P1 stays alive, its class 1:1
                                      still points to q (10:)
                                    create new root drr 1: (P2)
                                    add class 1:1
                                    replace parent 1:1 handle 10:
                                      both checks pass, q is now
                                      under P1 and P2
drops the last reference on P1
  __qdisc_destroy(P1)
    qdisc_reset(P1)
      drr_reset_qdisc(P1)
        qdisc_reset(q)

The window on CPU0 can be wide, since tcf_proto_lookup_ops() drops rtnl around
request_module() while the qdisc reference is still held.

drr_reset_qdisc() resets every child without a qdisc root lock held:

net/sched/sch_drr.c:drr_reset_qdisc() {
    ...
			if (cl->qdisc->q.qlen)
				list_del_init(&cl->alist);
			qdisc_reset(cl->qdisc);
    ...
}

Meanwhile a transmitting CPU can enqueue to and dequeue from q under P2's root
lock. For a fifo child, __qdisc_reset_queue() passes qh->head and qh->tail to
rtnl_kfree_skbs() and clears them.

Can this corrupt the skb list of q and cause a use-after-free or double free
of the queued skbs?

As with the previous comment, would rejecting re-grafts of detached or
still-owned qdiscs close this, given that the TX queue comparison does not?

>  			} else {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/7A-L0Vts7lD_c6_kIqAQGoW8RGKzQuxep8SUXWWuK09qoRSjTYP5xUEJ1MXu4r2g5pjlQlepGd_voPVshvTt4YrIlkDbPXfRDnI679Hiw5s%3D%40proton.me
