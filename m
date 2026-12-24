Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098390;
	b=lnhT1ix+uee2eb31SC8GhtKohPGvPGxW6hnzFGGM6+McIUJKO2QSQZF7psrO2akHGn8X
	 4+QR+SRbE4LxXK/WTtYssfDeKA4h62/2rKqgYVIbcIXse/C10wlF0VmjUi0xmkmH46cRw
	 Bc/ENoZZ5psyjr7xQoHcsOg+spJPbdM8a5Ad4/YNGGAbz4mYySCx2lTgTh4ZpBPUG/E+T
	 YgCRF3W+SoReqZ1xw8GPuOdL2KUNibRGVQF4h4aHLaF2PoqI4JJcnzKOhiXQ6ZJdNDKXE
	 UH0ucd8UAhWKQMJxIq3wVEQPR2QRFRuzqhib3OLI/PwogWcc8ImdALkZC/2Oz0Jx2Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098390;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eV1zKnHdBPDb4TFT1kZgZFmAvGqqDaMz1DUSpO0AGFo=;
	b=5Ri8KiQIMU1f+8IkU5N9IQEfKCqxT//mLCNbFeetfbtdpmvItXp181+lapgnZfyI3P2D
	 UZpTMarvHC0A5IFuRjUgSEqozzyfSVXxA/O1NZXTPc1jrvWoIQfj3NxRRy5MkgUy5X01J
	 1NPbS356xxNhJdqnTl/oezmP1GPG9ZFfdjOLJHfXQMRMJUJyqz572sTX5O//5DhFBRNIV
	 IHMbx60MChiDvZR3L4miEboRJWYoSl9pZhv/y0W9I7/PhSzOPTzuRXacB15x1EGyT7CMO
	 xt5X3Ich6ys2HWaJqqCc0zdzLMewZW5d+hl2qF0YN9piASgFqQLxZubRUiq8BfylqdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0+aS+7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA53606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0+aS+7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E821F000D9;
	Thu, 24 Dec 2026 07:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098390;
	bh=eV1zKnHdBPDb4TFT1kZgZFmAvGqqDaMz1DUSpO0AGFo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f0+aS+7Q7u2KYfjuDVzzx2uVUC3z6cq5wMDXaTGbAOOAue1wKPWHSXOvAHw/4nEyW
	 SBX6i+1fzJNFtdL/huFkpIt+tx3uKHtllISTrQL71CepNKzZjRl/jrTlSrEI67fbO0
	 NTIPLB7Q7v9Fz/d9Ur0QvsLnMsmANIHXjMQCDgk0An//6+6VnzfNVNEqR88h0BleIj
	 POrLKorgHFGshFEg0hqmmn1Hj21Kj6Uakx7/03SWratVsMB3z3K+cGgSAGEs09kMrR
	 2xzO5H5zyLAOhO5Kmgpn3epmq8vGbGm5bax299XiVK0NOgTxxKWXK0iDJtxjAYzBJw
	 FVb1KQ41g9dQQ==
Subject: Re: [PATCH net] net/sched: cbs: update all instances on link changes
From: netdev-bot+sashiko@kernel.org
To: zhiqizhangg@gmail.com
Cc: vinicius.gomes@intel.com, netdev@vger.kernel.org, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Thu, 24 Dec 2026 07:46:29 +0000
Message-ID: <179809838966.179043.3670436986782052813@kernel.org>
In-Reply-To: <20261223044948.5912-1-zhiqizhangg@gmail.com>
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix does not update every CBS instance attached to the
  device.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but cbs_change()
  in net/sched/sch_cbs.c (lines 406-420) reconfigures a live CBS qdisc…
- [Medium] This problem wasn't introduced by this patch, but
  cbs_get_port_rate() in net/sched/sch_cbs.c (lines 334-338) assigns the…
- [Low] This problem wasn't introduced by this patch, but
  cbs_dequeue_soft() in net/sched/sch_cbs.c (lines 216-226) reads…

--

net/sched: cbs: update all instances on link changes

This commit makes cbs_dev_notifier() refresh port_rate on every CBS instance
attached to the notified device, instead of stopping at the first match in
cbs_list. The link speed is now read once outside cbs_list_lock by
cbs_get_port_rate(), and cbs_change() uses the same helper.

> diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
> index 9ef31ecdaa058..3dc4c1b4b6dbc 100644
> --- a/net/sched/sch_cbs.c
> +++ b/net/sched/sch_cbs.c

[ ... ]

> @@ -337,10 +337,10 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
>  skip:
>  	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;

[Severity: Medium]
This is a pre-existing issue, but can port_rate become negative here in
cbs_get_port_rate()?

The u32 ecmd.base.speed is assigned to a signed int, and only 0 and
SPEED_UNKNOWN are rejected:

net/sched/sch_cbs.c:cbs_get_port_rate() {
    ...
	if (ecmd.base.speed && ecmd.base.speed != SPEED_UNKNOWN)
		speed = ecmd.base.speed;
    ...
}

TUN/TAP can supply a speed above INT_MAX, because it stores the user-supplied
ethtool settings without checking the speed:

drivers/net/tun.c:tun_set_link_ksettings() {
    ...
	memcpy(&tun->link_ksettings, cmd, sizeof(*cmd));
    ...
}

For example, a speed of 0xFFFFFF9C becomes -100, which gives a port_rate of
-12500000.

In cbs_dequeue_soft(), the negative sendslope divided by a negative port_rate
then adds credit for each packet sent, and q->last is set earlier than now.
Would software CBS stop throttling in that case?

With this patch, a link event applies the negative rate to all matching CBS
instances on the device rather than only the most recently created one.

Could speeds above INT_MAX be rejected, for example with
ethtool_validate_speed(), falling back to SPEED_10?

>  
> -	atomic64_set(&q->port_rate, port_rate);
>  	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
> -		   dev->name, (long long)atomic64_read(&q->port_rate),
> -		   speed);
> +		   dev->name, (long long)port_rate, speed);
> +
> +	return port_rate;
>  }

[ ... ]

> @@ -366,8 +367,17 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
>  	}
>  	spin_unlock(&cbs_list_lock);
>  
> -	if (found)
> -		cbs_set_port_rate(dev, q);
> +	if (!found)
> +		return NOTIFY_DONE;
> +
> +	port_rate = cbs_get_port_rate(dev);
> +
> +	spin_lock(&cbs_list_lock);
> +	list_for_each_entry(q, &cbs_list, cbs_list) {
> +		if (qdisc_dev(q->qdisc) == dev)

[Severity: Medium]
Can this loop in cbs_dev_notifier() still miss a CBS instance attached to the
device?

The match uses the device of the child qdisc, not of the CBS qdisc itself.
cbs_graft() can install noop_qdisc as that child when a child with a nonzero
handle is deleted and allocating the default replacement fails:

net/sched/sch_cbs.c:cbs_graft() {
    ...
	if (!new) {
		new = qdisc_create_dflt(sch->dev_queue, &pfifo_qdisc_ops,
					sch->handle, NULL);
		if (!new)
			new = &noop_qdisc;
	}
    ...
}

noop_qdisc.dev_queue points to the static noop_netdev_queue, which has no .dev
initializer, so qdisc_dev(q->qdisc) is NULL and never equals dev.

The CBS qdisc is still attached and still on cbs_list, but it is skipped on
NETDEV_UP and NETDEV_CHANGE. The earlier presence check uses the same match,
so if this is the only CBS instance on the device, the function returns at
!found.

If a working child is grafted later, cbs_graft() doesn't recompute port_rate.
Would cbs_dequeue_soft() then compute credits and transmission times from the
old link speed until the next link event or cbs_change()?

This sequence comes from reading the source and was not reproduced at runtime.

Could both loops match on the CBS qdisc's own device instead, for example with
a stored Qdisc back-pointer or q->watchdog.qdisc?

> +			atomic64_set(&q->port_rate, port_rate);

[Severity: Low]
This isn't a bug introduced by this patch, but can this store in
cbs_dev_notifier() land between the port_rate reads in cbs_dequeue_soft()?

The dequeue path reads port_rate three times for one packet:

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

The notifier holds only cbs_list_lock, which the dequeue path doesn't take.
NETDEV_CHANGE is delivered while IFF_UP is set, so the device can be
transmitting when the link speed changes.

A packet dequeued at that moment could have its credits computed with one link
speed and q->last with another.

Would reading port_rate once into a local s64 give a consistent snapshot?

> +	}
> +	spin_unlock(&cbs_list_lock);
>  
>  	return NOTIFY_DONE;
>  }
> @@ -394,7 +404,7 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
>  	qopt = nla_data(tb[TCA_CBS_PARMS]);
>  
>  	if (!qopt->offload) {
> -		cbs_set_port_rate(dev, q);
> +		atomic64_set(&q->port_rate, cbs_get_port_rate(dev));
>  		cbs_disable_offload(dev, q);

[Severity: Medium]
This is a pre-existing issue, but is it safe for cbs_change() to reconfigure a
live CBS qdisc without sch_tree_lock()?

It updates q->port_rate and the q->enqueue and q->dequeue callbacks, and then
stores the shaping parameters one at a time:

net/sched/sch_cbs.c:cbs_change() {
    ...
	WRITE_ONCE(q->hicredit, qopt->hicredit);
	WRITE_ONCE(q->locredit, qopt->locredit);
	WRITE_ONCE(q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
    ...
}

The caller, qdisc_change() in net/sched/sch_api.c, doesn't take the qdisc tree
lock either. cbs_dequeue_soft() reads the same fields under only the qdisc
root lock.

During a tc qdisc change under traffic, can a packet be accounted with a mix
of old and new parameters?

On 32-bit systems, can the s64 idleslope and sendslope values also be torn?
WRITE_ONCE() doesn't make a 64-bit store atomic there, and the datapath reads
are plain loads.

Could the parameters and callbacks be published under sch_tree_lock(), keeping
the link-settings query and ndo_setup_tc() outside it since they may sleep?

>  	} else {
>  		err = cbs_enable_offload(dev, q, qopt, extack);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223044948.5912-1-zhiqizhangg%40gmail.com
