Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818216;
	b=MgETt0zrWZXsjhklj+w+GsOwEpJ5X8GcZR1unGxMwQbcAI55TAmzqnUa9B+BUBzT9SdW
	 HTvKu2uIUIMup1qDTu6W2W6zv4KrLJ6pvYxddOtrKjaBJ7Wyztw8uNIU1ufp2xumEyApW
	 50dx0d2c75wJexSjo0h53CzckpRdAfWTfsyjo1v8DNN+IvnueCva0XtPF2DjZazqAWD0I
	 IBqVkYq0zZmTIGgF5CmuAMiffPZPWGox5AybpyXPsmxWrJMdF21KDfKHEbGKXi2pXKaGM
	 9V7oHmM3+DdfWnsqmwYIfoWHqzsRr9OV7rotsg6OYnl8SeJg01sbCsa5LK20zyQyM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818216;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SUt3bBs/s/QtbUjk42iOwZ1anH7Q+QYk1tLc8XzGGAY=;
	b=XhPhf7HOlnIQOgAGWs2xoVpwOa/iJY0k5I3/TcAw5rlZ3xvMidnNH8FFz65klFcZScQQ
	 AAXMT4NGpHELYwDk4Bbrq2IjhOcq4bAxmAEo0s/EnvEGul3BV63zORkd+y4LJosgSDqY3
	 eDCCgcdy+Jll8FDKtBEk0PV9yRGj0m8sZWRY4ptUO4Bj0JpbB0Q6v3s5Xms6z0mZKZsqd
	 3uPT1/IL8SNqKB6d0jcAQZ7KQM3AAbmP6u2nSStVSA7t6uzpUaZJXX3MDAuDL12ivTUzl
	 2ivmj9lb/S7z3e9dnDfhGjiYpiXCK5i1lMEiUU8JaPH8UjBUUCgQp9Lcq33MdMUl7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opKPy5Zu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C35606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opKPy5Zu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C32B1F00936;
	Wed,  9 Dec 2026 12:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818216;
	bh=SUt3bBs/s/QtbUjk42iOwZ1anH7Q+QYk1tLc8XzGGAY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=opKPy5Zu9uklDkKLuU75c5R7KFgL+tH1TudjVvQ/fyTHWJvBuEXLD5AZBF09+XME9
	 K4Iz1+NtcstvnNSjW7LbQz3SMEBFOXyvVVQRa7Z5ZYSaSrqxWKoO6IbFeYsZqsCqpf
	 Dn+PdsNEwtyzK/TzhtOttrAu8qPF4JH9BqXyxvxy3qHr7MSBa0MScmU4HLva2tPRZK
	 u642vWxcd7c5+YcuqntPLyj8A45tPk3/VsrgGMgAeI0Xm/VwaKGEAkPKnxLj2I+WoB
	 OaSzKu/iiAxr4/jUUps5v3WRaMWMhnxrQiqv8vz/7SHcgyNKM8VacLtq+Tvdu5BT/M
	 BFPOTtfTrrGkA==
Subject:
 Re: [PATCH net] net/sched: bound filter replay after action index collision
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, marcelo.leitner@gmail.com,
 vladbu@mellanox.com
Date: Wed, 09 Dec 2026 12:10:14 +0000
Message-ID: <179681821481.3148.9904971018236824287@kernel.org>
In-Reply-To: <20261205-sched-tfilter3-v1-1-ec7237e72988@certik.com>
References: <20261205-sched-tfilter3-v1-1-ec7237e72988@certik.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/sched/cls_api.c, tc_new_tfilter() now stops replaying
  after 2 * TCA_ACT_MAX_PRIO = 64 attempts, but the patch never detects…
- [Medium] In net/sched/cls_api.c, tc_new_tfilter() now gives every
  -EAGAIN source one fixed budget of 64 back-to-back attempts, with no…
- [Low] net/sched: inaccurate Fixes tag citing 0190c1d452a9 in
  tc_new_tfilter() fix

--

net/sched: bound filter replay after action index collision

This patch caps the -EAGAIN replay loop in tc_new_tfilter() at
2 * TCA_ACT_MAX_PRIO attempts. Without the cap, a filter request whose
actions collide on the same IDR index replays forever. The commit message
sizes the budget to cover one module load per action slot, plus classifier,
ematch and textsearch module loads and transient races.

> diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> index bd0d635fe3fed..0187442bf0f5c 100644
> --- a/net/sched/cls_api.c
> +++ b/net/sched/cls_api.c
> @@ -2291,6 +2291,7 @@ static int tc_new_tfilter(struct sk_buff *skb, struct nlmsghdr *n,
>  	int err;
>  	enum tcf_tp_insert_state tp_state;
>  	bool rtnl_held = false;
> +	int retries = 2 * TCA_ACT_MAX_PRIO;
>  	u32 flags;
>
>  replay:

[ ... ]

> @@ -2505,7 +2506,7 @@ static int tc_new_tfilter(struct sk_buff *skb, struct nlmsghdr *n,
>  	if (rtnl_held)
>  		rtnl_unlock();
>
> -	if (err == -EAGAIN) {
> +	if (err == -EAGAIN && --retries > 0) {

[Severity: Low]
Is 0190c1d452a9 the right commit for the Fixes tag?

The loop described in the commit message needs two things. First, the
earlier action's index must still be an ERR_PTR(-EBUSY) placeholder
when the later action is parsed. Second, tcf_idr_check_alloc() must
return -EAGAIN when it finds that placeholder.

As far as I can tell, neither was true at 0190c1d452a9. Each action's
init function still called tcf_idr_insert() before returning to
tcf_action_init(), so a later action in the same request found the
committed pointer, not a placeholder. Also, on IS_ERR(p),
tcf_idr_check_alloc() looped internally with goto again rather than
returning -EAGAIN to the caller.

Deferring the IDR commit to tcf_idr_insert_many() after the
tcf_action_init() loop came with 0fedc63fadf0 ("net_sched: commit
action insertions together"). That change leaves the request's own
placeholder in the IDR while later slots are parsed.

The -EAGAIN return on IS_ERR(p) came with d864319871b0 ("net/sched:
act_api: fix possible infinite loop in tcf_idr_check_alloc()"). That
change turned the self-collision into the unbounded replay in
tc_new_tfilter() that this patch caps.

Since this patch bounds the replay in tc_new_tfilter(), should the
tag point at d864319871b0 instead? If the self-collision were fixed
in act_api.c, 0fedc63fadf0 might be the better reference. With the
current tag, stable tooling would pick trees based on a commit that
did not have this behavior.

[Severity: Medium]

The commit message describes a self-collision case. Once retries runs out
in that case, is -EAGAIN the right errno to return to userspace?

The collision is deterministic. tcf_action_init() reserves the first slot
with an ERR_PTR(-EBUSY) placeholder. For the second slot,
tcf_idr_check_alloc() then reaches this check:

net/sched/act_api.c:tcf_idr_check_alloc() {
    ...
		if (IS_ERR(p)) {
			/* This means that another process allocated
			 * index but did not assign the pointer yet.
			 */
			rcu_read_unlock();
			return -EAGAIN;
		}
    ...
}

It does not check whether the placeholder belongs to the same request.
tcf_action_destroy() then removes the placeholder. Each replay therefore
rebuilds the same state and fails the same way.

With this patch the request still runs 64 full attempts. Each one covers
parsing, the qdisc/block/chain lookups, the classifier ->change() and
tcf_action_init() with up to 32 actions. The first replay sets
rtnl_held = true, so 63 of those attempts hold RTNL. The request then
returns a bare -EAGAIN with no extack message.

A client that retries on EAGAIN would loop forever in userspace, because
this request can never succeed.

Could the duplicate index be detected in tcf_action_init() instead? That
function sees every slot before tcf_idr_insert_many() commits them. The
request could then fail once with something like -EINVAL or -EEXIST and an
extack message. The bound would still be useful for other cases that make
no progress.

The kernel-doc above tcf_idr_check_alloc() also says:

 * May return -EAGAIN for binding actions in case of a parallel add/delete on
 * the requested index.

The code returns -EAGAIN for any placeholder, whatever the value of bind,
including the request's own reservation. That comment predates this patch.
It may explain why the replay loops treat this condition as transient.

>  		/* Take rtnl lock in case EAGAIN is caused by concurrent flush
>  		 * of target chain.
>  		 */

[Severity: Medium]

Can valid filter requests now fail with -EAGAIN under contention?

Every -EAGAIN source shares this one budget, and the replays run back to
back with no wait or backoff. Before this patch, a request that lost a
transient race kept replaying until the other party finished.

Unlocked classifiers such as flower on ingress/clsact (rtnl_held == false)
depend on that replay. For example, fl_check_assign_mask() inserts a
temporary mask node with refcnt zero. It then calls fl_create_new_mask(),
which does GFP_KERNEL allocations that can sleep. Meanwhile a concurrent
insert with the same mask key hits:

net/sched/cls_flower.c:fl_check_assign_mask() {
    ...
	} else if (!refcount_inc_not_zero(&fnew->mask->refcnt)) {
		/* Mask was deleted concurrently, try again */
		ret = -EAGAIN;
	}
    ...
}

There are other sources of -EAGAIN as well:

- an action index placeholder held by a concurrent request in
  tcf_idr_check_alloc()
- an action deleted concurrently, also in tcf_idr_check_alloc()
- the -ENOSPC to -EAGAIN conversion in fl_change(), whose comment says
  "Returning EAGAIN will cause cls_api to try to update concurrently
  inserted rule"
- the tp->deleting path in fl_change(), which counts on the caller to
  look up the proto again

Taking RTNL on replay does not make the replayer wait for an unlocked
holder, because that holder never takes RTNL. If the holder is preempted
or sleeping in reclaim, the replayer can use up all 64 attempts and return
-EAGAIN to userspace.

Module-load replays also come out of the same budget. A request that
loads many modules has less margin left for real races.

The commit message says the extra allowance covers "transient races", but
a fixed count with no wait cannot guarantee that.

Should the commit message mention this new failure mode? Alternatively,
could the bound apply only to cases that make no progress, such as the
self-collision?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-sched-tfilter3-v1-1-ec7237e72988%40certik.com
