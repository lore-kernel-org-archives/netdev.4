Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444075;
	b=clyfAfpHD4T2XMA+0wGELozKHQtVfuF3/SedF2wsJvhtx8RLwGozAe22UrskpJzAIuXH
	 ZFjLrU3jWT+60QS6qMr3KwH27Yawpq2zPnTO9UT23s1fhuhBxbBMWQRp8F81ELEojvcJs
	 zI/mDsFrapzBOhTJ1ewi2YuxNpfrvmVdorA4FpLvDHZXvjTuN+Aqoi6Ld7hMcrDEFyldz
	 TQawRIXrpdg07WiRTNv1HBI+qx/d8OYXHSy7AKgLNRYvmVZG3z/TOh8gGP9+yNPxRbXCc
	 Us5o/N1q6X0wNBVzXn2neKEfVpbDJFzIHCkLUh6VsP0rlOgZ9prYWBN5VO3H4za+HnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444075;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Wf7Uq4ozmwocc0pOo/yZQreqitl0MGr/dhIxGNWTs2o=;
	b=Cxpe+DVvgVmTT4yDos82B3kl75rzs2KTqjHC8hlMCxKWjN1C9I47fvY1CFSxyk114Bc+
	 tGSaokMoWpxep805hW69J/AaWF2lFl95FswQo6EOiySWUh0LJduKGL6hi3d4CUDEn8VOK
	 Xpr84kDxbe+te/Q4bU1CY5NaxHImrNJlSag5c/s/WxOAUJ8NjSXhEO0iEkXzsbBdQsgDL
	 b6QKEgDXFhx2CaE/TA+Vx4c+mtrIF2pJfmryOhHgWE85/JbQGoECplllR+HnaTl4O0pOo
	 XBNHnPLfVIcNg23XktayXwWqDe0LpJpcIJqpi9fAGR6wQ/RPTh3dYJgZy0EjlZyOQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecwpWQIJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A209D606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecwpWQIJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978FC1F000D9;
	Mon, 28 Dec 2026 07:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444075;
	bh=Wf7Uq4ozmwocc0pOo/yZQreqitl0MGr/dhIxGNWTs2o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ecwpWQIJ7AsiHC+LN2D5ZmPvHMbEKby4lphxvxTqB3jYmt8tBdSjAf1UDjBlnP4pj
	 ESOwShIpWdRw80IrbEv1SumqbyGuT5AM1UFOmnyttUKQS71PgczlVuuYa6242+BKnA
	 Vu20gozUeyw9f6fdJdHLcBlCFFv5qNk4JIDK+U/YzMX5bpB8gc56bGeo3/YXZQKnYi
	 o40Esqury9og3PzeiwmRTll9MKT5uynNNQyH0G35vDS5Jqqq7KcmscEgU+tsKVmd//
	 f9kwhTDSY6Fge0shAmHhx0gCxYAN55n0+um60QBnT9YHHoUJQNII6QPZgehu89HM21
	 Ug1Ud0gyTW9kQ==
Subject:
 Re: [PATCH net v2 1/2] net/sched: cbs: update all instances on link changes
From: netdev-bot+sashiko@kernel.org
To: zhiqizhangg@gmail.com
Cc: vinicius.gomes@intel.com, netdev@vger.kernel.org, xuanqiang.luo@linux.dev,
 victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Date: Mon, 28 Dec 2026 07:47:54 +0000
Message-ID: <179844407417.179043.7046791387272600512@kernel.org>
In-Reply-To: <e09c9b0e17ef2d8fd63e9739cddc80c84b0ca073.1798096720.git.zhiqizhangg@gmail.com>
References: <e09c9b0e17ef2d8fd63e9739cddc80c84b0ca073.1798096720.git.zhiqizhangg@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] cbs_dev_notifier() in net/sched/sch_cbs.c does not update
  every CBS instance attached to the notified device, although the…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but cbs_change() in
  net/sched/sch_cbs.c updates live shaper state without excluding the…
- [Low] This problem wasn't introduced by this patch, but
  cbs_dequeue_soft() in net/sched/sch_cbs.c reads q->port_rate up to…

--

net/sched: cbs: update all instances on link changes

This commit makes cbs_dev_notifier() refresh port_rate in every CBS instance
attached to the notified device, instead of stopping at the first match. It
also drops cbs_list_lock in favour of RTNL, and splits the link-speed query
into cbs_get_port_rate() so one result can be reused across instances.

> diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
> index 9ef31ecdaa058..1b489da72a360 100644
> --- a/net/sched/sch_cbs.c
> +++ b/net/sched/sch_cbs.c

[ ... ]

> @@ -348,26 +354,30 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
>  {
>  	struct net_device *dev = netdev_notifier_info_to_dev(ptr);
>  	struct cbs_sched_data *q;

[ ... ]

> -	spin_lock(&cbs_list_lock);
>  	list_for_each_entry(q, &cbs_list, cbs_list) {
> -		qdev = qdisc_dev(q->qdisc);
> -		if (qdev == dev) {
> +		if (qdisc_dev(q->qdisc) != dev)
> +			continue;

[Severity: Medium]
Can this check in cbs_dev_notifier() still skip a CBS instance that is
attached to the notified device? The commit message says the rate is stored
"in every CBS instance attached to the notified device", but q->qdisc is the
replaceable child qdisc, not the CBS qdisc itself.

When the child is deleted and the default FIFO can't be allocated,
cbs_graft() installs the global noop_qdisc:

net/sched/sch_cbs.c:cbs_graft() {
	...
	if (!new) {
		new = qdisc_create_dflt(sch->dev_queue, &pfifo_qdisc_ops,
					sch->handle, NULL);
		if (!new)
			new = &noop_qdisc;
	}

	*old = qdisc_replace(sch, new, &q->qdisc);
	...
}

noop_qdisc uses noop_netdev_queue in net/sched/sch_generic.c, which has no
.dev initializer, so qdisc_dev(q->qdisc) returns NULL and never matches dev.

If the link speed changes while noop_qdisc is the child, port_rate keeps the
old speed. Grafting a working child later only replaces q->qdisc and doesn't
refresh port_rate.

Would cbs_dequeue_soft() then compute credits and transmission time from the
stale rate until the next link event or a software-mode tc qdisc change?

Could cbs_sched_data store a pointer to sch, so the loop can test qdisc_dev()
on the CBS qdisc itself? taprio_dev_notifier() does something similar with
q->root.

> +
> +		if (!found) {
> +			port_rate = cbs_get_port_rate(dev, &speed);
>  			found = true;
> -			break;
>  		}
> +
> +		atomic64_set(&q->port_rate, port_rate);

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can
cbs_dequeue_soft() in net/sched/sch_cbs.c use two different rates for the same
packet?

The new rate is published here, and in cbs_set_port_rate(), under RTNL, which
doesn't exclude the dequeue path. cbs_dequeue_soft() reads port_rate up to
three separate times per packet:

net/sched/sch_cbs.c:cbs_dequeue_soft() {
	...
	credits = credits_from_len(len, q->sendslope,
				   atomic64_read(&q->port_rate));
	...
	if (unlikely(atomic64_read(&q->port_rate) == 0))
		q->last = now;
	else
		q->last = now + div64_s64(len * NSEC_PER_SEC,
					  atomic64_read(&q->port_rate));
	...
}

If the link goes from 100 Mbps to 1 Gbps between these reads, the credits
would be computed with the old rate and q->last with the new one.

Would it make sense to read port_rate once into a local s64 and use that value
throughout?

>  	}
> -	spin_unlock(&cbs_list_lock);

[ ... ]

> @@ -428,9 +438,7 @@ static int cbs_init(struct Qdisc *sch, struct nlattr *opt,
>  	if (!q->qdisc)
>  		return -ENOMEM;
>  
> -	spin_lock(&cbs_list_lock);
>  	list_add(&q->cbs_list, &cbs_list);
> -	spin_unlock(&cbs_list_lock);
>  
>  	qdisc_hash_add(q->qdisc, false);
>  

[Severity: Low]
This isn't a bug introduced by this patch, but should cbs_change() in
net/sched/sch_cbs.c, which cbs_init() calls and which also handles tc qdisc
change on a live qdisc, exclude the packet path while it updates the shaper
state?

It switches q->enqueue and q->dequeue through cbs_enable_offload() or
cbs_disable_offload(), and then stores the parameters one by one, holding only
RTNL:

net/sched/sch_cbs.c:cbs_change() {
	...
	WRITE_ONCE(q->hicredit, qopt->hicredit);
	WRITE_ONCE(q->locredit, qopt->locredit);
	WRITE_ONCE(q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
	...
}

cbs_dequeue_soft() reads the same parameters with plain loads under the qdisc
root lock, and cbs_enqueue() and cbs_dequeue() load the callbacks the same
way. That lock doesn't exclude RTNL holders.

During tc qdisc change on an active CBS qdisc, can a packet be accounted with
new credit limits and old slopes? On 32-bit systems, can the s64 slopes also
be read torn?

Would taking sch_tree_lock(sch) around the parameter and callback updates
close this race?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798096720.git.zhiqizhangg%40gmail.com
