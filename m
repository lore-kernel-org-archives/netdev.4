Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914004;
	b=0ob2QO0g3lvodV7Fc8PJIFg6k+hhhpbT7rZzV38Rj9Niuo0dZeDM1t2ta57F7vDzjacN
	 4TGwHrDlpfxWy62sNbOVc8tsiFET87ZLiXZdDp3bA/ysCqQ+wM5oorGAPv5bf1lKTZWPQ
	 EEs4g8fk0DWQrGk2y1eJlT4ukIV11BhfOMryeA548ObVHrvJFS1nSVjSgbqAXkmC+VTxO
	 /sSCxFimxNBOTiuuArPVb2KnipZm0Z17ztIXgPsQmSyYqeacXl9z5/GuRQVs+jxLl8D8r
	 +01YKyKd81pz3lfuyhSJ6ODY6H23urZO8ptG3Zs0G60OzK0HZ0B8Qx8q/47YqM/vquQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914004;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vICP3NMg3kNjoyEgpEqLKv/Dnr9HbelpF74/E23VQ8w=;
	b=c9CW23KJokB8lxQkBj5+O111lfCNQeErxM4jgtT/LRHJS2Zgj13saE5bN786DwmSgSg2
	 q16Sb7Iq9tjsBVoIp6fEl4/e3lUdnSDL3dtZZzeb0viEH2Q7ZkvnzJWJp/URqE7/C6TQn
	 I4pqxSy7htSHzaRS+lFrrIV9+3OG/ldhk/NEwKxIraZuMXY48bbFp8s0o43R+RJR3Bont
	 DB61YWvLBI5wJPo69CgRzebiD6coQufmOIdPAYOPV79NBwdy0GqzCqssoCCLK45c96qVb
	 InJSIqW/g0TevXiPZkwTqJfgzm+rzmHblbPml6a4IUCe4BUq8LprzQy6WTaqXvFO4rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOv7PP+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8D8606A68E;
	Sat,  2 Jan 2027 18:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOv7PP+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3742D1F000C4;
	Sat,  2 Jan 2027 18:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914003;
	bh=vICP3NMg3kNjoyEgpEqLKv/Dnr9HbelpF74/E23VQ8w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XOv7PP+Fp08l1AbqbPEorWG206MI1xRlVU6xtC5/W7jpc5LABUkJJaWgx3MgEU8GJ
	 8IR7Jlb/3WHUavkPk//bAHJhvU0Xv9/xkWiVsNyp4iTKZKRjpf7sVg6T8oLv9gchxc
	 yef/rU5md1AjHgsk8TiiX7viydCKmCaIBy9wAdLehTskgxZuSyxB7FgHCWB3dTVYue
	 4jJ8yJ3MHsdJVYaWqsDX+V5xwYrbK3wjq1iG1woT3iC2G/zKTLhTMF439w/rcTig3f
	 W4OWuSw8zIIoM+Tx0e2RUlzmX6H+5NP1JXM/0XJYFbM+w87dmDgMIWt28eLvoxHGd7
	 8Q1q6Y+IIxZbQ==
Subject: Re: [PATCH net v2 2/2] net/sched: reset the replaced qdisc before
 unlinking it
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, vinicius.gomes@intel.com, victor@mojatatu.com,
 toke@redhat.com, stable@vger.kernel.org,
 syzbot+9744ccaabe337c6fb123@syzkaller.appspotmail.com, sashiko-bot@kernel.org
Date: Sat, 02 Jan 2027 18:20:02 +0000
Message-ID: <179891400282.2435140.13469115711754166831@kernel.org>
In-Reply-To: <SER-QDTR.v2.r0.20261229113907-2@mojatatu.com>
References: <SER-QDTR.v2.r0.20261229113907-2@mojatatu.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] net/sched: qdisc_graft() resets shared TX root qdisc
  num_tx_queues times

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but in software
  mode taprio_graft() replaces q->qdiscs[cl - 1] without holding the…
- [Medium] This problem wasn't introduced by this patch, but in software
  (non-full-offload) mode taprio_graft() drains the replaced child with…

--

net/sched: reset the replaced qdisc before unlinking it

This commit drains a qdisc that is being replaced under its sleeping-root
lock before it is unlinked, so that child timers such as sfq_perturbation()
cannot run against a removed or replaced parent. It covers transmit root
replacement and the mq, mqprio and taprio graft paths, partly restoring the
reset removed by commit 47e8dbb6e763.

Link: https://sashiko.dev/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/
Link: https://sashiko.dev/#/patchset/SER-QDTR.v1.r0.20261224151213-2%40mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v1.r0.20261224151213%40mojatatu.com
Link: https://lore.kernel.org/netdev/179849185414.2435140.11426003585430629905@kernel.org/

[ ... ]

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 9902a87c28fa5..0eaaa1446a173 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -2392,11 +2392,16 @@ static int taprio_graft(struct Qdisc *sch, unsigned long cl,

[ ... ]

> +	} else if (*old && *old != &noop_qdisc) {
> +		sch_tree_lock(sch);
> +		qdisc_reset(*old);

[Severity: Medium]
This isn't a bug introduced by this patch, but should the packets discarded
here also be subtracted from the taprio root's q.qlen and qstats.backlog?

In software mode, taprio_enqueue_one() in net/sched/sch_taprio.c charges the
root for every packet handed to a child:

	qdisc_qstats_backlog_inc(sch, skb);
	qdisc_qlen_inc(sch);

	return qdisc_enqueue(skb, child, to_free);

The matching decrement in taprio_dequeue_from_txq() only runs after a
successful dequeue, and qdisc_reset() clears only the child's own counters.

If the old child holds N packets when it is replaced or deleted, the root
keeps reporting those N packets and their bytes until the root itself is
reset. Repeated child grafts under load add to the error.

tc_fill_qdisc() then exports the stale values to userspace, and
transition_one_qdisc() can schedule an empty tree:

	if (!qdisc_is_empty(new_qdisc))
		netif_schedule_queue(dev_queue);

The commit message says the root counts are already off "after a graft today"
and leaves this to a follow-up. Could it also mention that the drift comes
from 47e8dbb6e763, the commit in the Fixes: tag?

Before that commit, dev_deactivate() on an IFF_UP device reset each tx queue's
qdisc_sleeping. In software mode that is the taprio root, so the root counters
were cleared together with the children.

This branch already holds the right lock, so could it snapshot the child's
qlen and backlog before the reset and subtract them from sch?

Switching to qdisc_purge_queue() alone would not be enough for user-grafted
children. taprio_graft() sets TCQ_F_NOPARENT on them, and
qdisc_tree_reduce_backlog() stops at that flag.

> +		sch_tree_unlock(sch);
>  	}
>  
>  	q->qdiscs[cl - 1] = new;

[Severity: High]
This is a pre-existing issue, but can a software mode dequeue still pick up
the old child between sch_tree_unlock() and this store, and then use it while
it is being destroyed?

taprio_dequeue_from_txq() in net/sched/sch_taprio.c loads and uses the slot
under the root lock, while taprio_graft() writes it without that lock:

CPU A                                CPU B
taprio_graft()
  sch_tree_lock(sch)
  qdisc_reset(*old)
  sch_tree_unlock(sch)
                                     net_tx_action()
                                       takes the root lock
                                       taprio_dequeue_from_txq()
                                         child = q->qdiscs[txq]
                                         child->ops->peek(child)
  q->qdiscs[cl - 1] = new
notify_and_destroy()
  qdisc_put(old)
    old->ops->destroy()

The window looks open when taprio was attached while the device was down or
had no carrier. If the device is down, qdisc_graft() and taprio_graft() skip
dev_deactivate().

Without carrier, dev_activate() returns early and dev_queue->qdisc stays
noop_qdisc. A later qdisc_deactivate() then acts on noop_qdisc and returns:

	if (qdisc->flags & TCQ_F_BUILTIN)
		return;

	set_bit(__QDISC_STATE_DEACTIVATED, &qdisc->state);

In both cases the taprio root never gets __QDISC_STATE_DEACTIVATED, and
advance_sched() keeps scheduling it.

struct Qdisc itself is freed after an RCU grace period, but a child's private
data may not be. With a multiq child, multiq_destroy() in
net/sched/sch_multiq.c does this immediately:

	kfree(q->queues);

while multiq_peek() may still be walking that array without checking qlen, so
having drained the child first does not help:

	qdisc = q->queues[curband];
	skb = qdisc->ops->peek(qdisc);

Would that be a use-after-free of q->queues?

Could the q->qdiscs[cl - 1] store move inside the sch_tree_lock() section,
with the lock also taken when the old child is NULL or noop_qdisc?

[ ... ]

> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c
> @@ -1198,7 +1198,7 @@ static int qdisc_graft(struct net_device *dev, struct Qdisc *parent,
>  		}
>  
>  		if (dev->flags & IFF_UP)
> -			dev_deactivate(dev, false);
> +			dev_deactivate(dev, !ingress);
>  
>  		qdisc_offload_graft_root(dev, new, old, extack);
>  

[Severity: Medium]
Does this reset a shared root qdisc once per tx queue?

For a transmit root replacement or delete, reset_needed is now true, so
dev_deactivate_many() in net/sched/sch_generic.c does:

	netdev_for_each_tx_queue(dev, dev_reset_queue, NULL);

dev_reset_queue() resets whatever dev_queue->qdisc_sleeping points to,
and nothing checks whether the previous queue pointed to the same qdisc.

A root without ->attach() (fq, fq_codel, hfsc, tbf, sfq, ...) is grafted
onto every tx queue by the loop further down in qdisc_graft(). Software
HTB and software taprio do the same from htb_attach_software() and
taprio_attach(). In all of these cases the same ops->reset() runs
dev->num_tx_queues times, each time under the root lock with BHs
disabled, and all of it under RTNL.

The repeated calls are not cheap just because the first one emptied the
qdisc. fq_reset() walks all of its hash buckets again, fq_codel_reset()
walks all of its flows, and htb_reset() walks the whole class hash and
resets every leaf.

Software taprio looks like the worst case, since taprio_reset() itself
loops over all the children:

	for (i = 0; i < dev->num_tx_queues; i++)
		if (q->qdiscs[i])
			qdisc_reset(q->qdiscs[i]);

That makes the number of child resets quadratic in the number of tx
queues: 4096 of them on a 64 queue device for a single root replace or
delete.

This is control path only, but it can add softirq latency and RTNL hold
time on large multiqueue devices, and the baseline avoided it by passing
false here.

One reset of a shared root should be enough to drain it before it is
unlinked. Could dev_deactivate_many() skip a queue whose qdisc_sleeping
is the same as the previous queue's, or could qdisc_graft() reset the
shared root once and keep the per-queue walk for roots like mq that have
a distinct qdisc on each queue?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v2.r0.20261229113907%40mojatatu.com
