Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668759;
	b=QZbyh7zWwtVbH87Pwx+JlOXJHSkGiFBLr/lQptB46qPhWX3m4+mkvL9/oTk5pNPymlme
	 wDzjDxF/SfIp3MhqFCr3hsCVgM+e+u1cUdUzgMJY327j8qT2NW+AWugxlCTgsPOmqF8OX
	 mGTZ98oGt0iW9F6SBkhJPqqJt/x2LsV3MukPBjQaCvmNix8fJoRHNsTcP5ED2BHbNtZNA
	 0YxEZwxO3AoVCD0+tfYW2H2FY5+tQSjGFVlxcFUTUuNcLJ6tq4tV4yNB7J+pfgUOsKl/S
	 auWG8ekJ4uQTTsDiMD1hFD4qVvuELJ7B878EZTU8D3fKffeiYpwkvSV61tnLFjzufHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668759;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hjtSqjUvxhnJNmbRIIcXhQH8pmcBrjk7Bqv35XTaMpg=;
	b=CGHUmtFDCZFw7Y3ayERXInsn4AX73JTUgxEhK2dyz8R7u/GWn30OQHzlRnWEw9vvRknH
	 vIMoBFR/+FRs2qYMXWUGrDpsBVn2RgDPUm2tI7StdrRmnsQDFff1ldoQzCKuJYFlK//zM
	 R21PHjwTPggS/fqU8d2rKu/ZmN7GkzlwwyG8vy6A9tyfL80Vq4lIKKjym7Bvj0ofBNFoL
	 aO/ievsVyBdFYmw0Izn6Qe5SpxJjczRzotcfVQgphVLqlBEJxrox5N95BEXScXfoD5IIw
	 HB2sXNM1aaaHBGB/wP9Oy1H8TN+grDVRiza+6BLnGy+A4R2ECeDN5uvLe0e1ltRZZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QX//aB17";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817B5606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 22:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QX//aB17
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5580D1F000DC;
	Wed, 30 Dec 2026 22:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798668759;
	bh=hjtSqjUvxhnJNmbRIIcXhQH8pmcBrjk7Bqv35XTaMpg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QX//aB17Z6rkIIdiVoXgOQqeIoBSoVSFpPkGcbGK0kT/2K8ybzA26+Sv8Olf7y4Wm
	 MnztmvVKqxDaFpoR0R6UXvq9mod2H17BLSlmcI4diohFlltWtnSpBzK7biUyARHsBh
	 0VHZXkupPi1CIds5LJpGXPMKxLOHXSCSiEwWZOpcRBrO8Vq70hCTteJatQfCcjE8JY
	 X7Z7FqGEiMVdmtSmixo5BOMOYA0k+0u26Elxy8kLFnGn7WB+PiX/18iQzp6d/0Xqjd
	 7A2NE1isVCkyEOG7WG72Nfh/MAz0Obo38UXUdbNeArRv11qoemlXlxLtnqA79ALR+G
	 suoqo9PxCqVig==
Subject: Re: [PATCH net] net/sched: sfq: serialize the reset with the timer
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, victor@mojatatu.com, toke@redhat.com,
 netdev@vger.kernel.org
Date: Wed, 30 Dec 2026 22:12:37 +0000
Message-ID: <179866875782.2435140.1107751376816800529@kernel.org>
In-Reply-To: <20261228191049.371949-1-omermetekaya0@gmail.com>
References: <20261228191049.371949-1-omermetekaya0@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Incomplete fix: the SFQ perturbation timer can still rehash a
  populated SFQ while its hierarchy is being torn down, and this…
- [Low] The locking contract comment above qdisc_reset()
  (net/sched/sch_generic.c:1110) says "Under qdisc_lock(qdisc) and BH!",…

--

net/sched: sfq: serialize the reset with the timer

This patch adds a private reset_lock to struct sfq_sched_data and takes it in
both sfq_reset() and sfq_perturbation(). The aim is to stop sfq_rehash() from
moving packets between slots while sfq_reset() dequeues them on the destroy
path, where the root lock is not held.

> diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
> index 8bbcfc9e85d94..f4febcecbbd5d 100644
> --- a/net/sched/sch_sfq.c
> +++ b/net/sched/sch_sfq.c

[ ... ]

> @@ -519,10 +520,13 @@ sfq_dequeue(struct Qdisc *sch)
>  static void
>  sfq_reset(struct Qdisc *sch)
>  {
> +	struct sfq_sched_data *q = qdisc_priv(sch);
>  	struct sk_buff *skb;
>  
> +	spin_lock_bh(&q->reset_lock);
>  	while ((skb = sfq_dequeue(sch)) != NULL)
>  		rtnl_kfree_skbs(skb, skb);
> +	spin_unlock_bh(&q->reset_lock);
>  }

[Severity: Low]
This isn't a runtime bug, but should the locking comment above qdisc_reset()
be updated along with this change? It currently says:

net/sched/sch_generic.c:
    /* Under qdisc_lock(qdisc) and BH! */

    void qdisc_reset(struct Qdisc *qdisc)

The new spin_lock_bh() in sfq_reset() is needed because __qdisc_destroy()
calls qdisc_reset() without taking the qdisc lock or disabling BH. The commit
message says the same:

    sfq_reset() can run without the root lock when the qdisc is destroyed

The core comment and this ->reset() callback now describe opposite rules, and
another ->reset() implementation relying on the comment could hit the same
race with a timer.

Could the comment mention that the destroy path calls ->reset() without the
root lock, or could __qdisc_destroy() follow the documented rule instead?

[ ... ]

> @@ -614,8 +618,10 @@ static void sfq_perturbation(struct timer_list *t)
>  	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
>  	spin_lock(root_lock);
>  	q->perturbation = nkey;
> +	spin_lock(&q->reset_lock);
>  	if (!q->filter_list && q->tail)
>  		sfq_rehash(sch);
> +	spin_unlock(&q->reset_lock);
>  	spin_unlock(root_lock);

[Severity: High]
Can the timer still rehash a populated SFQ while its hierarchy is being torn
down, and trigger the WARN_ON_ONCE() in qdisc_tree_reduce_backlog()?

The slot use-after-free looks closed by reset_lock. However, the lock only
orders sfq_reset() against sfq_rehash(). It doesn't stop sfq_perturbation()
from running on an SFQ whose parent can no longer be looked up.

Consider an SFQ with perturb set, no filters and packets queued, below a
classful root such as prio 1: on an IFF_UP device. When that root is deleted
or replaced:

qdisc_graft()
    dev_deactivate(dev, false);        <- queues are not reset
    ...
    rcu_assign_pointer(dev->qdisc, new ? : &noop_qdisc);
                                       <- old root can't be found any more
    notify_and_destroy()
        qdisc_put()
            __qdisc_destroy()
                qdisc_reset()
                    prio_reset()
                        sfq_reset()    <- queue is finally drained

If the timer fires after dev->qdisc is switched and before sfq_reset() drains
the child, it takes an uncontended reset_lock, sees q->tail set and calls
sfq_rehash(). No overlap with sfq_reset() is needed.

sfq_rehash() always ends with this call, even when dropped is 0:

    qdisc_tree_reduce_backlog(sch, dropped, drop_len);

The parent lookup then fails there:

net/sched/sch_api.c:qdisc_tree_reduce_backlog() {
    ...
		sch = qdisc_lookup_rcu(qdisc_dev(sch), TC_H_MAJ(parentid));
		if (sch == NULL) {
			WARN_ON_ONCE(parentid != TC_H_ROOT);
			break;
		}
    ...
}

The child's parent is a class such as 1:1 rather than TC_H_ROOT, so the
warning fires, which is a panic with panic_on_warn.

There also seems to be a narrower variant for an SFQ below a classful qdisc
on an mq slot, because __qdisc_destroy() calls qdisc_hash_del() on the
intermediate parent before qdisc_reset() reaches the SFQ child.

This warning was already reachable before this patch, since 47e8dbb6e763
("net/sched: do not reset queues in graft operations"). But the commit
message describes the cause as the timer staying active while packets are
still queued during destroy, and that condition remains after this change.

Would it be better to drain the queues under the old root lock before the
hierarchy is unpublished, or to stop the timer from rehashing once teardown
begins? With the first option, reset_lock would no longer be needed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228191049.371949-1-omermetekaya0%40gmail.com
