Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914003;
	b=aKhLkU9df1RQxwGJwIoFxY78nm/Pd6DWyLqIimS53lYlVyoJKx91Rrwx4WFlpJmlOJPe
	 c8ZqHOIsdK1RQsPj2fYYlBEPP7D5bTDz7+EuB2l+z1F8BGibnfPbA1X/VMlXCq47bucC5
	 uOw0iiMTT2JyYTqhu9UIq8OBqoamXcOw36W9+zVAaJUS9uCqTfHX5tumhNqptYc4VByEF
	 TyEbUrSFEmCjI53Nc8VmJHe9J8sNHZHhPICXhjZMeEaIva0wM+arFhPrOnx6kly3hlyP4
	 e+oPmkcSClNoVyq54uIZFB41wIbp5k+HkO3qeuUCaam0kB1JZQm9xqUDFfXcReCnElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914003;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MzIHL8jC12qijHkFxQan5QtzyVkVn9/MK6YGgGKkmXI=;
	b=AFw/NFgpheekehzvZZAr+s8cv0XOcPI7HZepC85QgtjXLMRjg9a3hO1oi7FKeWZ497nj
	 L6P1AD/ABkve7aCin8Dz3cfzA5ko7rCEaJZeR+YZUqm+Bl2ffe0ta1zGyROFilJtu+0Ps
	 XZZJaKLf8xEPdJ2ef6+LEsfeOMfgFpjaU6chQruZO/z2Yu98a6O8A7HhX8TRcF83L/QH/
	 rBA3Z39JAHau7MD6zauzyBs1iXa+0FcLeQJVOLKUOHGVFM9XrgwM/rERfWcedQiWAeW7T
	 lxdfNd/18//Q4eWa36XzUXWD4TgFXxr+Wu7TYTTWAHCjKCR65KzFgcP5KaZch1TVA7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VICz0+WD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3236606A31F;
	Sat,  2 Jan 2027 18:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VICz0+WD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC80D1F000C4;
	Sat,  2 Jan 2027 18:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914002;
	bh=MzIHL8jC12qijHkFxQan5QtzyVkVn9/MK6YGgGKkmXI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VICz0+WDZfoOjiozvAKGYlMzOSFqa6U0dxa0bqws7dSC4vRkEWHHPwhdGjgxuAQmL
	 6UJLySbEjfMEFA2U/fLC+znz1Vc6IxF0gQqciOJxWPwRtN4a1oxCwwaKYzt3DDjNYI
	 G1/JfVV3GOuoazcmyLISlsJyvbarG01TglPjDacenNPeG7DoTHv26pZYKqmTR9/lfk
	 hN61rYkZm+3Ab1QOVq0wTbuyjmLnSxii6O/4LabFU1lIkRzW2URD44qbzci2Z58FtF
	 e8DvxQ7TU0q0KCmEvk+r4xffjeUX4N2l3kxXJ0+xzm5lQ1K3iBYlV24PTUtgEhc+ir
	 F7yK1J6nVhQFg==
Subject: Re: [PATCH net v2 1/2] net/sched: sch_sfq: serialise perturbation
 rehash with reset
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, vinicius.gomes@intel.com, victor@mojatatu.com,
 toke@redhat.com, stable@vger.kernel.org,
 syzbot+9744ccaabe337c6fb123@syzkaller.appspotmail.com, sashiko-bot@kernel.org
Date: Sat, 02 Jan 2027 18:20:01 +0000
Message-ID: <179891400136.2435140.926908364476357248@kernel.org>
In-Reply-To: <SER-QDTR.v2.r0.20261229113907-1@mojatatu.com>
References: <SER-QDTR.v2.r0.20261229113907-1@mojatatu.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

New issues:
- [Low] The commit message says that sfq_change()'s limit-shrink
  sfq_drop() loop does not take perturb_lock and that, with HTB offload,…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  sfq_perturbation() can still rehash a live sfq under a stale root…
- [Low] This problem wasn't introduced by this patch, but the comment
  above qdisc_reset() (net/sched/sch_generic.c:1110) still says "Under…

--

net/sched: sch_sfq: serialise perturbation rehash with reset

This commit adds a private perturb_lock to sfq, taken around the rehash in
sfq_perturbation() and around the dequeue/free loop in sfq_reset(). It
prevents the perturbation timer from rehashing an sfq while
__qdisc_destroy() resets it without the root lock.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.74363-1-kylebot%40openai.com
Link: https://lore.kernel.org/netdev/cover.1795540952.git.kylebot@openai.com/
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/

> sfq_change()'s limit-shrink sfq_drop() loop does not take perturb_lock;
> with HTB offload it is left to the same separate fix as
> htb_offload_move_qdisc().

[Severity: Low]
Can the limit-shrink loop in sfq_change() ever run on a populated sfq in this
tree?

sfq_qdisc_ops in net/sched/sch_sfq.c has no change callback:

	.change		=	NULL,

so qdisc_change() in net/sched/sch_api.c rejects option changes:

	if (tca[TCA_OPTIONS]) {
		if (!sch->ops->change) {
			NL_SET_ERR_MSG(extack, "Change operation not supported by specified qdisc");
			return -EINVAL;
		}

The only remaining caller is sfq_init(), before the slots are allocated and
before any packet can be queued. sch->q.qlen is 0 at that point, so this
loop in sfq_change() is never entered:

	while (sch->q.qlen > q->limit) {
		dropped += sfq_drop(sch, &to_free);

Could this sentence, and the matching v2 changelog entry, be dropped or
corrected so it isn't read as an outstanding dependency?

> diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
> index 8bbcfc9e85d94..62241d8b242c5 100644
> --- a/net/sched/sch_sfq.c
> +++ b/net/sched/sch_sfq.c

[ ... ]

> @@ -519,10 +520,14 @@ sfq_dequeue(struct Qdisc *sch)
>  static void
>  sfq_reset(struct Qdisc *sch)
>  {
> +	struct sfq_sched_data *q = qdisc_priv(sch);
>  	struct sk_buff *skb;
>  
> +	/* A detached sfq can be reset without its root lock held. */
> +	spin_lock_bh(&q->perturb_lock);

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but should
the comment above qdisc_reset() in net/sched/sch_generic.c be updated as well?

It still says:

	/* Under qdisc_lock(qdisc) and BH! */

	void qdisc_reset(struct Qdisc *qdisc)

while __qdisc_destroy() calls qdisc_reset() without taking qdisc_lock() or
disabling BH:

	gen_kill_estimator(&qdisc->rate_est);

	qdisc_reset(qdisc);

The new comment in sfq_reset() is accurate, but the two comments now describe
different locking rules for the same reset callback.

Would it make sense for the qdisc_reset() comment to mention the destroy-time
exception?

>  	while ((skb = sfq_dequeue(sch)) != NULL)
>  		rtnl_kfree_skbs(skb, skb);
> +	spin_unlock_bh(&q->perturb_lock);
>  }
>  
>  /*
> @@ -613,9 +618,11 @@ static void sfq_perturbation(struct timer_list *t)
>  	rcu_read_lock();
>  	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
>  	spin_lock(root_lock);
> +	spin_lock(&q->perturb_lock);
>  	q->perturbation = nkey;
>  	if (!q->filter_list && q->tail)
>  		sfq_rehash(sch);

[Severity: High]
This isn't a bug introduced by this patch, but can sfq_perturbation() still
rehash a live sfq while holding a stale root lock?

root_lock is sampled, then acquired, and never rechecked. With HTB offload,
deleting another leaf class can move a live sfq leaf to a different queue
through this path in net/sched/sch_htb.c:

  htb_destroy_class_offload()
    htb_offload_move_qdisc()

If the perturb timer fires during the move, is this sequence possible?

CPU0
htb_offload_move_qdisc()
    qdisc = dev_graft_qdisc(queue_old, NULL);

CPU1
sfq_perturbation()
    root_lock = qdisc_lock(qdisc_root_sleeping(sch));
    /* resolves to the noop_qdisc lock */

CPU0
htb_offload_move_qdisc()
    cl_old->leaf.q->dev_queue = queue_new;
    qdisc = dev_graft_qdisc(queue_new, cl_old->leaf.q);
    dev_activate(dev);
    /* the leaf is live again under its own lock */

CPU1
sfq_perturbation()
    spin_lock(root_lock);
    spin_lock(&q->perturb_lock);
    sfq_rehash(sch);

CPU0
sfq_dequeue()
    skb = slot_dequeue_head(slot);
    sfq_dec(q, a);

There is no grace period between the two grafts, so the rcu_read_lock() in the
timer doesn't prevent this.

sfq_enqueue() and sfq_dequeue() on the live path hold only the leaf's own root
lock and don't take perturb_lock, so the two sides share no lock.

Could that corrupt the slot skb lists, q->dep[] and q->tail, and lead to a
use-after-free or double free of the queued skbs?

The commit message defers htb_offload_move_qdisc() to a separate fix, but the
only uncovered sfq code it names is the sfq_change() loop. Could it also say
that the live enqueue/dequeue path is exposed, and reference the separate fix?

Alternatively, would it work to re-read qdisc_root_sleeping() after taking
root_lock, and retry if the lock no longer matches?

> +	spin_unlock(&q->perturb_lock);
>  	spin_unlock(root_lock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v2.r0.20261229113907%40mojatatu.com
