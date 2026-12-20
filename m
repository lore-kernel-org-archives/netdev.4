Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780172;
	b=h0iDKaj6+YwHb4i43WTspiSDa0RSiyHAovytpK4RgHZjTM4mwi8ur13UWVNpiX0AJ9/6
	 dqi3oCy8uVhp7garVlHLJaJDeRvYkwwCc9mXNjxqGFS1zUQs7v0S1QebkM8gpgyH6CQLX
	 ibCckTcxI2V94CkjeHegpSSil4/F9eLlYwjcpTgjisy6AZR9rNHlPyty2h1DydOcU79zK
	 e7V9ZDT2DwLmU3VamDXJKkLdTMlY5tnC9lOTdCpjPjnc4Dfv5FeKI8FdmWo4urG+3xR0U
	 z0NUrzq0ly2kaB+9w+Gd0xdr7x4mTwh8o58U7Fvvt3WF859wagXTroLWW9xHCMDmHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780172;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S85hihI6dgsNxz/Cz4UqcfH4//p+G3RPVhWEnS5dEYg=;
	b=XCEuKNbYvOUH07M7R6pozOFYzwV5lddts7u2sAM9B45H4Cy730yZwWL0HpygsW679E5/
	 HaFFUSFdNLXQfbDzfmAbSfUMkVIZyLqPX/X3xL+vU5HGTnDtrNGGAszr+yyzR01ZgCBtZ
	 hBQZ8ZsOi/NgO+RoxlV9SFpnf6hv5QAyXB/MChIETe5JrOqWk3+E0GBrPigrboBuRt4Ra
	 GCCAgilafzX13gJ3d3Y+u/lgLfeGTgU6suFeUx1c0QMR6PZE/78IvfVYSYA6PzMfjVYi4
	 7n66cG/XyJd+4cgoLpBPl1v0w1e4XLEroK51VUwTQOTcKEhF9i0h48VmBj+u2fOzxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwiPKF4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B24606A338
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwiPKF4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014801F000D9;
	Sun, 20 Dec 2026 15:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780172;
	bh=S85hihI6dgsNxz/Cz4UqcfH4//p+G3RPVhWEnS5dEYg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gwiPKF4f/qjlNFuIJkB42buTr0zw8ZFY18Qlfx9MgQNOgcfEEwcijwDeoN6swC4GQ
	 zFUPeFQHWWgAkxNDZKzMnurmponULEeMgeo+oAwoRGxSGzMamGvLh/LztxCuBeBf6+
	 HRtfJ4nQH9MO5tRNEAyE8QsJ+gxnoxx3yG+LrMtXu0vU8/r3rVo8A8VG1E4ayTrju+
	 GGP9AMfT7GGXMn3nwfidXEBOegNajQ6zJl1gSMSHO4XJ+8tD+CU7GQPM0sIKwbCU5N
	 XIViKjq0wU7XX+SuhH11AYQzApJ2GTctdhKwpLorzVuUHsexh1rekbzcxBqrROFLWn
	 KLcYj2hOE5RIw==
Subject: Re: [PATCH net] net/sched: sch_cake: initialize cobalt rec_inv_sqrt
 in cobalt_vars_init()
From: netdev-bot+sashiko@kernel.org
To: devnakx@gmail.com
Cc: toke@toke.dk, jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 15:22:51 +0000
Message-ID: <179778017155.3147.5957663301266957449@kernel.org>
In-Reply-To: <20261217202748.8783-1-devnakx@gmail.com>
References: <20261217202748.8783-1-devnakx@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

net/sched: sch_cake: initialize cobalt rec_inv_sqrt in cobalt_vars_init()

This patch makes cobalt_vars_init() set vars->rec_inv_sqrt to
inv_sqrt_cache[0] instead of leaving it as zero after memset(). The goal
is for the first over-target packet on a fresh flow bucket to schedule
drop_next at now + p->interval, so the first congestion signal waits a
full interval.

> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index c1652c0506e1c..ea539a34cabe4 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c
> @@ -428,6 +428,7 @@ static void cobalt_invsqrt(struct cobalt_vars *vars, u32 count)
>  static void cobalt_vars_init(struct cobalt_vars *vars)
>  {
>  	memset(vars, 0, sizeof(*vars));
> +	vars->rec_inv_sqrt = inv_sqrt_cache[0];
>  }

[Severity: High]

Does this give every fresh bucket a full interval before the first signal?

cobalt_vars_init() still leaves vars->drop_next at 0. It is only called
from cake_init(), so drop_next == 0 is how every flow bucket starts.

cobalt_should_drop() computes schedule from that old drop_next before the
!dropping branch updates it:

net/sched/sch_cake.c:cobalt_should_drop() {
    ...
	schedule = ktime_sub(now, vars->drop_next);
    ...
	count = vars->count;
	next_due = count && ktime_to_ns(schedule) >= 0;
    ...
	if (over_target) {
		if (!vars->dropping) {
			WRITE_ONCE(vars->dropping, true);
			WRITE_ONCE(vars->drop_next,
				   cobalt_control(now, p->interval,
						  vars->rec_inv_sqrt));
		}
		if (!count)
			count = 1;
    ...
}

Suppose the first packet ever dequeued from the bucket is over target.
Then schedule is now - 0, which is greater than 0. next_due is false
because count was 0.

With this patch, the !dropping branch sets drop_next to about
now + interval. The while (next_due) loop never runs, though, so schedule
is not recomputed.

reason stays QDISC_DROP_UNSPEC and count is now 1, so the activity
timeout tail takes its second branch:

	if (!count)
		WRITE_ONCE(vars->drop_next, ktime_add_ns(now, p->interval));
	else if (ktime_to_ns(schedule) > 0 && reason == QDISC_DROP_UNSPEC)
		WRITE_ONCE(vars->drop_next, now);

Doesn't this overwrite the now + interval value with now?

On the next over-target dequeue, count is 1 and schedule is >= 0, so
next_due is true. The packet is then CE marked, or dropped with
QDISC_DROP_CONGESTED, without waiting p->interval.

Before the patch the result is the same: rec_inv_sqrt == 0 set drop_next
to now directly. As far as I can tell, the patch only changes behavior for
fresh buckets where an earlier under-target dequeue went through the
if (!count) branch and left drop_next in the future.

Given that, is this part of the commit message accurate?

  "Initialize vars->rec_inv_sqrt to inv_sqrt_cache[0] in cobalt_vars_init()
  so fresh flow buckets wait a full interval before the first congestion
  signal as intended."

Could schedule be recomputed after the !dropping branch sets drop_next?
Another option is to not leave drop_next in the past at init. Either way,
the tail would no longer discard the drop_next value set earlier in the
same call.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217202748.8783-1-devnakx%40gmail.com
