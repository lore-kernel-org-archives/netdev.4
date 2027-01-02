Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922827;
	b=gNcJ9cYbH8DmbyclCgBd99idn6nXEvvgIkwTgmcRQktCnITraKil1KVtzBCZ4uVJWzp0
	 JEDWqRRF+OwRQPGPgtD+0SDLdakzOTI0x++wP7D6dwqmSZ3K4xFsPKkdrenShUzP8vf7K
	 zBS/V8hnWkJrcHAEw1TJewgORAKFLsGYI6TzFXWfM/mH6PXlLOyr6JIF1GpWRVMpjbGqA
	 1ELIcOHuiepEeUWZSGnSEZ7LYInUhDua3prmhrMV+VZoSqo1XCTPWj+BEN4OWkIfDPJwC
	 WKPQyieB1M8R0yBZyGqARl1kbEIiZNxOz8MhxIlJOXWLbsbNj4syTSOCia6fNwMzFCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922827;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tHxsm4EYXWQ3j3F0tfuQZFXG7BZEQt57soc1i0lvW3A=;
	b=cxQ3caXuany1Fwmma3cIowEDwsrYbSXQItnth/JuyZbXr8M5ejdP/3+vaKjlSRet6N9/
	 nIPh5dp5SUYfy1DTPCOl77Ov3MBuL0EhqMU3t9hEK6IDi4frH+CUKkIpTdCgiHEut0DpR
	 fYxzvkIuvFlWxCuY8vqhBKbBbgiwF3M6LTPdFuViL7GS8oN9GNiYTOKKw8RwqQSL3pCyL
	 xhPBpFfnaV5RQKukVZyjo15cMqB0CKa58k+qrvX5yKWBEOUWzpeUytiG7C/wchTqOkHHP
	 ie0fDhdydwRljNUohHqqOKvLgVB6q8GNBjWivvuJikzvOz2uiWZBG9s3g9AsfnM38Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJhgDwjV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B141606A31F;
	Sat,  2 Jan 2027 20:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJhgDwjV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83B151F000C4;
	Sat,  2 Jan 2027 20:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798922827;
	bh=tHxsm4EYXWQ3j3F0tfuQZFXG7BZEQt57soc1i0lvW3A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AJhgDwjV/13wMBHDHMvjHb411pT35su5/50+Mih95YyZDrDcYn9R0E02DKATJ9SqO
	 nSphArE+DM54yKtXDtkAMGWB+T8TfRYlIrh3V3gpR3lhEgADqRPx31zqetIX7Vs3DF
	 PYDB6CLkb+Qrx2OoTXfq752l0IPZFtEZiuRMn1jQBS92zh4Nao7n68LvJfagN6uAYG
	 zGO/yQvOnfNDmSo3pHyU+VekTme6Q8Hhj9STuNz+dTsNfMPRnPXknxkPtTDd75BIfw
	 srI/rf2c2p+Sxkcp1SlXcunDFYZKNJ/02YOZuckaLnLI3h7tx+5K/oezdp/DH84Ld3
	 9n8FH3WMRedMw==
Subject: Re: [PATCH net] net_sched: gen_estimator: avoid stats lock deadlock
 when stopping old timer
From: netdev-bot+sashiko@kernel.org
To: wang-p23@mails.tsinghua.edu.cn
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, vladbu@nvidia.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 20:47:06 +0000
Message-ID: <179892282606.2435140.12124226554487819695@kernel.org>
In-Reply-To: <20261229203148.96035-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261229203148.96035-1-wang-p23@mails.tsinghua.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1 (3)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the deadlock occurs when an estimator
  is replaced "via tcf_police_init() -> gen_replace_estimator() passing…
- [Medium] gen_new_estimator() (net/core/gen_estimator.c) now copies
  old->avbps/avpps while old->timer is still live, so a completed rate…
- [Low] The in-tree paths that actually replace an existing estimator are
  qdisc_change() and the class-change paths in sch_drr, sch_hfsc,…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  for gen_new_estimator() (net/core/gen_estimator.c) says the estimated…
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  for gen_replace_estimator() (net/core/gen_estimator.c) says it works…
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/gen_stats.rst shows gen_new_estimator() with…

--

net_sched: gen_estimator: avoid stats lock deadlock when stopping old timer

This commit changes gen_new_estimator() so that it no longer waits for the
old estimator's timer while holding the caller-supplied lock. The old rates
are copied with a seqcount reader loop, the new estimator is published, and
the old timer is shut down after the lock has been dropped.

Link: https://lore.kernel.org/r/179161061024.434549.7317813587026825277@kernel.org

> gen_new_estimator() holds the caller-supplied lock with spin_lock_bh()
> while calling timer_delete_sync(&old->timer). When an existing rate
> estimator is replaced, such as via tcf_police_init() ->
> gen_replace_estimator() passing &police->tcf_lock, est_timer() may
> already be running on another CPU and waiting in est_fetch_counters()
> for the same spinlock (e->stats_lock). Waiting synchronously for
> old->timer under lock deadlocks.

[Severity: Medium]
Can tcf_police_init() actually reach this state? The deadlock needs
gen_new_estimator() in net/core/gen_estimator.c to be entered with both
lock != NULL and *rate_est != NULL, and no in-tree caller seems to produce
that combination.

tcf_police_init() in net/sched/act_police.c only calls
gen_replace_estimator() when est is non-NULL. A non-NULL est only comes from
tcf_exts_validate_ex() in net/sched/cls_api.c, which sets
TCA_ACT_FLAGS_BIND on both its police and generic action branches.

With bind set, an existing action returns before the estimator is touched:

net/sched/act_police.c:tcf_police_init() {
    ...
	if (exists && bind)
		return ACT_P_BOUND;
    ...
}

A new action comes from tcf_idr_create() with a NULL est and zeroed memory,
so there is no old estimator in that case.

Standalone replace doesn't get there either, because tcf_action_add() in
net/sched/act_api.c passes NULL as the estimator:

	ret = tcf_action_init(net, NULL, nla, NULL, actions, init_res,
			      &attr_size, flags, 0, extack);

The callers that can have an old estimator, qdisc_change() and the
drr/hfsc/htb/qfq class changes, all pass lock == NULL.

Should the changelog describe this as a latent hazard in an exported helper
with no known in-tree trigger, and stop naming tcf_police_init() as a
triggering path? Is the Fixes: 51a9f5ae6539 tag still appropriate in that
case?

[ ... ]

> Tested with W=1 and sparse (C=1) builds, checkpatch.pl --strict, and
> 5-vCPU SMP QEMU (CONFIG_PROVE_LOCKING=y) concurrency regression runs via
> the kernel test module verifying both concurrent replacement without
> deadlock or lockdep warnings and pre/post-replacement avbps/avpps value
> preservation (tc kselftests were not run in this minimal initramfs VM).

[Severity: Low]
Could the changelog also mention the callers whose behavior changes here?

The in-tree paths that replace an existing estimator are qdisc_change() in
net/sched/sch_api.c and the class-change paths in sch_drr, sch_hfsc, sch_htb
and sch_qfq. They all pass lock == NULL, so they never had the deadlock:

net/sched/sch_api.c:qdisc_change() {
    ...
		gen_replace_estimator(&sch->bstats,
				      sch->cpu_bstats,
				      &sch->rate_est,
				      NULL,
				      true,
				      tca[TCA_RATE]);
    ...
}

With this patch, gen_new_estimator() no longer stops the old timer before
copying avbps/avpps for these callers, and the old and new timers can both
be armed for a short window.

The testing described above uses an out-of-tree module. Would it be possible
to also exercise tc qdisc change or tc class change with a rate estimator on
an object that already has one?

> diff --git a/net/core/gen_estimator.c b/net/core/gen_estimator.c
> index c34e58c6c3e66..1c4700c4da0a5 100644
> --- a/net/core/gen_estimator.c
> +++ b/net/core/gen_estimator.c

[ ... ]

> @@ -179,9 +180,11 @@ int gen_new_estimator(struct gnet_stats_basic_sync *bstats,
>  		spin_lock_bh(lock);
>  	old = rcu_dereference_protected(*rate_est, 1);
>  	if (old) {
> -		timer_delete_sync(&old->timer);
> -		est->avbps = old->avbps;
> -		est->avpps = old->avpps;
> +		do {
> +			seq = read_seqcount_begin(&old->seq);
> +			est->avbps = old->avbps;
> +			est->avpps = old->avpps;
> +		} while (read_seqcount_retry(&old->seq, seq));
>  	}

[Severity: Medium]
Can a completed rate update be lost here in gen_new_estimator()? The
seqcount loop gives a consistent snapshot, but old->timer is still live, so
est_timer() can commit another update after the copy.

For example, with tc qdisc change or tc class change and TCA_RATE on an
object that already has an estimator (lock == NULL):

CPU1
gen_new_estimator()
    est_fetch_counters(est, &b);
    est->last_bytes = u64_stats_read(&b.bytes);
    est->last_packets = u64_stats_read(&b.packets);
    copies old->avbps and old->avpps
    read_seqcount_retry() succeeds

CPU2
est_timer() for the old estimator
    est->avbps += brate;
    est->avpps += rate;

CPU1
    rcu_assign_pointer(*rate_est, est);
    timer_shutdown_sync(&old->timer);
    kfree_rcu(old, rcu);

The sample written by CPU2 is dropped with the old estimator. The new
estimator's last_bytes and last_packets were already taken from the current
counters, so the traffic in that sample isn't counted later either.

With ewma_log == 1 the dropped sample carries half the weight of the
estimate, and the rate stays stale until the new timer first fires, up to 8
seconds later at the longest interval.

If the update lands before rcu_assign_pointer(), can gen_estimator_read()
also return the newer rate and then go back to the older one?

Before this patch, timer_delete_sync() ran before the copy, so an in-flight
update was always included.

[Severity: Low]
This isn't a bug introduced by this patch, but could the kernel-doc for
gen_new_estimator() be updated to match the locking this loop relies on? It
currently says:

 * will be read from &bstats and the estimated rate will be stored in
 * &rate_est with the statistics lock grabbed during this period.

est_timer() doesn't store the rates under that lock. est_fetch_counters()
takes and releases stats_lock, and the rates are then updated under the
seqcount only:

net/core/gen_estimator.c:est_timer() {
    ...
	write_seqcount_begin(&est->seq);
	est->avbps += brate;
	est->avpps += rate;
	write_seqcount_end(&est->seq);
    ...
}

A reader who trusts the comment could remove the new retry loop as
redundant, since it runs with @lock held.

Could the comment say that @lock covers the counter fetch and the estimator
pointer replacement, that the rates are protected by the estimator's
seqcount, and that replacement waits for the old timer after dropping @lock?

[ ... ]

> @@ -191,8 +194,10 @@ int gen_new_estimator(struct gnet_stats_basic_sync *bstats,
>  	rcu_assign_pointer(*rate_est, est);
>  	if (lock)
>  		spin_unlock_bh(lock);
> -	if (old)
> +	if (old) {
> +		timer_shutdown_sync(&old->timer);
>  		kfree_rcu(old, rcu);
> +	}
>  	return 0;
>  }
>  EXPORT_SYMBOL(gen_new_estimator);

[Severity: Low]
This is a pre-existing issue, but does the kernel-doc for
gen_replace_estimator() in net/core/gen_estimator.c describe what the code
does? It says:

 * Replaces the configuration of a rate estimator by calling
 * gen_kill_estimator() and gen_new_estimator().

The body only calls gen_new_estimator(), which copies the old rates,
publishes the new estimator directly over the old one, and then shuts down
the old timer as shown above.

*rate_est is never cleared, and the old estimator stays in place when
gen_new_estimator() returns -EINVAL or -ENOBUFS. The documented sequence
would instead lose the accumulated rates and leave a window with no
estimator.

[Severity: Low]
This is also a pre-existing issue and not something this patch introduced,
but the Rate Estimator section of Documentation/networking/gen_stats.rst
looks out of date. It shows four arguments for gen_new_estimator() and two
for gen_kill_estimator():

    int ret = gen_new_estimator(my_basicstats,my_rate_est_stats,
	mystats_lock, attr_with_tcestimator_struct);

    Once you are done, call gen_kill_estimator(my_basicstats,
    my_rate_est_stats)

The prototypes in include/net/gen_stats.h take six arguments and one
argument respectively.

In addition, the @running description in the gen_new_estimator() kernel-doc
refers to @bstats_cpu, while the parameter is named @cpu_bstats. Could these
be updated in a follow-up?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229203148.96035-1-wang-p23%40mails.tsinghua.edu.cn
