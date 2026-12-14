Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221099;
	b=HwFwruGEQYYBiRKscUEgxL0YpYezCVh9gYWv+U9rbiQGzsYE1KwWJAm68iea4Ck8GZBa
	 OdgxXDsdCmOF+tj9ACm7kvB/5y77Lo2u3IZ8J9+098NJTTCM+oSOLhDusVvhWIlGAipN0
	 098XR5kn3jdQD1NTf8pA3V1xQBn+JsAYW/rv8vb71qhW5CGJGupr0ynD+dFrAx/4v8hl8
	 iyZnLWTtGBJdaTpu+opfGPYmPPwfhMJIFrYmHKnvWG9mk6SmVnCITOe+5N6tfMYS0nqbM
	 CSv6+WTjkHuXYoILtmodaOpZxZ77gqlfbQLa9x9OSItebjV4KilbQ7D8XrNpXmiIC9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221099;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BC9tfXvgjAIUZZgzSs+vPjZ0cKxlDtz1iPL6TsofuD4=;
	b=EJpAs10MuGtlqcCmiBmcdiyQTmzLDHqAwBTkI09NfksIT59jaz0ipt6G75bQkn2GWkLo
	 elZniQYh1S/Gi5d9Q5EpYfFzzmkYZ4GD8Fe3kGK3MnDxsNS/g8b9YmNmmEwacEjkUw01f
	 NUzifs+qzu2aAVv9uw3rrpBcZgeVajBuOjiM+n/0fyXez+v/tLzVXXGPpZy88W40tRg8N
	 Wh5tKkv3u8SNNEuNn6PcDmkFwoSf62QOIzFfV7qJ69NNFxF5rt9XdRaoFCtVCZ6IpG5DS
	 ErDFhXLDuXNwfOuvqeUerrx3QPaqqpZh+w8Ddqik0l36SX1f/zTlGuUk0sjOdkuOKSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWuiwvY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D164606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 04:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWuiwvY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8D71F00936;
	Mon, 14 Dec 2026 04:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221099;
	bh=BC9tfXvgjAIUZZgzSs+vPjZ0cKxlDtz1iPL6TsofuD4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JWuiwvY7Rif+RHmH7wp9A8TQSn+FpzfJQ1T6kFBkRn7S/twiNckSn6SY65hriBXEB
	 cJWLSzmlVMB9Ln3xAUpXlttphdNqkTDayjyXdpsWZ57z18cNmGOPc+UOLzY7qnKQke
	 OYjYumk+vQU9r/3JM09BEUnXM1HedtO535rzLBV5qn56smfKWLr6gMySSB4ThDL8Wb
	 fxTU7Zv4HNFWWW1UKzuaZaCWNyHt1G7702B6oB+Vley8SdzzPVsiaKihEhh17khGpg
	 hwayBDIOlxYZgBfDog4Qw6TIJl6bhQlbFSzt88vt50DxuAjC/6YusMi6NaJNQUNJfa
	 akbTCR30Ci3Ng==
Subject: Re: [PATCH net v2] net/sched: taprio: check the usable txtime window
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 vedang.patel@intel.com
Date: Mon, 14 Dec 2026 04:04:58 +0000
Message-ID: <179722109831.3136.2747485702843712928@kernel.org>
In-Reply-To: <20261210-sched-taprio-v2c-v2-1-7042eb1abe72@certik.com>
References: <20261210-sched-taprio-v2c-v2-1-7042eb1abe72@certik.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new remainder normalisation in get_cycle_time_elapsed()
  (net/sched/sch_taprio.c:238-239) changes SO_TXTIME validation in every…
- [Medium] In txtime-assist mode, when a future admin schedule is pending
  (installed via rcu_replace_pointer(q->admin_sched, new_admin) in…
- [Medium] net/sched: taprio: get_packet_txtime() retries expired oper
  past admin base

--

net/sched: taprio: check the usable txtime window

In txtime-assist mode, find_entry_to_transmit() now compares the packet
duration against the cycle-clipped window instead of entry->interval. It
also stops the search at the cycle boundary and takes one packet duration
from the caller. The patch normalises the cycle remainder in
get_cycle_time_elapsed() and clamps the admin search to admin->base_time.

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 4f69ef3d847a6..50edeaa3c0391 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -228,13 +228,15 @@ static void switch_schedules(struct taprio_sched *q,
>  }
>  
>  /* Get how much time has been already elapsed in the current cycle. */
> -static s32 get_cycle_time_elapsed(struct sched_gate_list *sched, ktime_t time)
> +static s64 get_cycle_time_elapsed(struct sched_gate_list *sched, ktime_t time)
>  {
>  	ktime_t time_since_sched_start;
> -	s32 time_elapsed;
> +	s64 time_elapsed;
>  
>  	time_since_sched_start = ktime_sub(time, sched->base_time);
> -	div_s64_rem(time_since_sched_start, sched->cycle_time, &time_elapsed);
> +	div64_s64_rem(time_since_sched_start, sched->cycle_time, &time_elapsed);
> +	if (time_elapsed < 0)
> +		time_elapsed += sched->cycle_time;

[Severity: Medium]

Does this normalisation also change SO_TXTIME validation outside
txtime-assist mode?

taprio_enqueue_one() calls is_valid_interval() for any full socket with
SOCK_TXTIME, whatever the taprio flags are:

	if (skb->sk && sk_fullsock(skb->sk) && sock_flag(skb->sk, SOCK_TXTIME)) {
		if (!is_valid_interval(skb, sch))
			return qdisc_drop(skb, sch, to_free);

is_valid_interval() then passes the raw skb->tstamp to
find_entry_to_transmit(). It never clamps it to sched->base_time.

Before the patch, if tstamp < oper->base_time, div_s64_rem() truncated
toward zero, so the remainder was in (-cycle, 0]. That made curr_intv_end
= tstamp - r >= tstamp. Every walked interval started at or after tstamp,
and the ktime_before(curr_intv_start, time) test in the validate branch
never matched. Those packets were always dropped.

After the patch the remainder is in [0, cycle). The walk now covers a
cycle before base_time that the schedule never runs. The packet is
accepted whenever (tstamp - base) mod cycle falls in an open gate window
for its TC.

This covers an SO_TXTIME socket that sends without SCM_TXTIME.
sockcm_init() leaves transmit_time = 0, so skb->tstamp == 0. It also
covers SO_TXTIME sockets that use a different clock from the qdisc.

In get_packet_txtime() the search time is already >= sched->base_time.
The oper schedule returns early, and the admin schedule gets the new
max_t() clamp. That leaves is_valid_interval() as the only caller that
reaches the new negative-remainder branch.

Was this change intended? The old rule (always drop) and the new one
(phase of a cycle that never runs) both differ from the "Until the
schedule starts, all the queues are open" rule in get_packet_txtime() and
taprio_dequeue().

If it is intended, could the commit message say that it affects SO_TXTIME
validation in every non-offloaded mode, not only txtime-assist?

>  
>  	return time_elapsed;
>  }

[ ... ]

> @@ -364,11 +361,11 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
>  		curr_intv_end = get_interval_end_time(sched, admin, entry,
>  						      curr_intv_start);
>  
> -		if (ktime_after(curr_intv_start, cycle_end))
> +		if (!ktime_before(curr_intv_start, cycle_end))
>  			break;
>  
>  		if (!(entry->gate_mask & BIT(tc)) ||
> -		    packet_transmit_time > entry->interval)
> +		    packet_transmit_time > ktime_sub(curr_intv_end, curr_intv_start))
>  			continue;

[Severity: Medium]
Can the retry loop in get_packet_txtime() now drop a packet that the
oper schedule could only fit by using cycle_time_extension?

When the first pass places the packet on oper before admin->base_time
but transmit_end_time runs past interval_end, the loop sets
minimum_time to transmit_end_time and searches oper again. Nothing
checks whether minimum_time has already reached admin->base_time.

Before the patch this was harmless. An oper entry whose
entry->interval was big enough was still returned. Its txtime was
then >= minimum_time >= admin->base_time, and the loop switched to
admin.

With the window check, the oper cycle that follows admin->base_time
is no longer extended. get_interval_end_time() only extends an
interval to admin->base_time when the base lies after cycle_end, so
the usable window drops back to the plain cycle clip.

If the packet only fit thanks to the extension, every oper entry is
skipped and find_entry_to_transmit() returns NULL. The packet then
goes down the txtime = 0 drop path before the switch to admin is
reached.

For example, take this oper schedule:

  - base_time 0, cycle_time 10000ns
  - cycle_time_extension 5000ns
  - E0: 8000ns, no gates open
  - E1: 8000ns, opens TC0

Admin has base_time 14000ns and a single 10000ns entry opening TC0.
E1 is clipped to 2000ns in the first cycle but extended to [8000,
14000). At 1Gbps a 500-byte packet needs 4000ns.

A first packet at minimum_time 8001 fits and moves E1->next_txtime
to 12001. A second packet at 8002 gets txtime 12001 and would end at
16001, which is past interval_end. The loop retries with minimum_time
16001.

In the unextended oper cycle [10000, 20000), E1 only has [18000,
20000), which is 2000ns. The search returns NULL and the packet is
dropped. Before the patch, E1 was returned with txtime 18000, the
loop switched to admin, and the packet was sent on admin.

This needs cycle_time_extension to be configured, and a packet that
fits the extended window but not the clipped one. It is a spurious
drop rather than a lockup, but it is a regression for schedule
changes that rely on the extension.

Would it be better to move sched to admin at the top of the loop,
before calling find_entry_to_transmit(), whenever admin != sched and
minimum_time is no longer before admin->base_time? That seems related
to the missing admin fallback when the oper search returns NULL, so
perhaps one change could cover both.

[Severity: Medium]

Can this drop packets during an oper-to-admin transition that used to be
scheduled into the pending admin schedule?

If entry->interval is long enough for the packet but the clipped window
is not, the entry is now skipped. When those entries were the only
candidates for the TC, find_entry_to_transmit() returns NULL. Then
get_packet_txtime() takes the drop path:

		if (!entry) {
			txtime = 0;
			goto done;
		}

The admin schedule is only checked after an oper entry has been found:

		if (admin && admin != sched &&
		    !ktime_before(txtime, admin->base_time)) {
			sched = admin;
			minimum_time = max_t(ktime_t, minimum_time, admin->base_time);

So when the oper search returns NULL, there is no fallback to a pending
admin schedule installed by taprio_change().

For example, take an oper schedule with an explicit cycle_time of 1000us.
parse_taprio_schedule() allows a value below the sum of the intervals. E0
opens TC0 for 500us and E1 opens TC1 for 600us, so E1's window is clipped
to 500us. A TC1 packet needs 550us, and a future admin base_time is close.

Before the patch, E1 was selected. The loop moved forward one cycle per
iteration until txtime >= admin->base_time, then switched to admin and
scheduled the packet there. After the patch, the packet is dropped
straight away.

The commit message says "A packet that fits no active entry takes the
existing drop path". During a transition, though, these packets never
reach the new admin clamp.

The missing admin fallback already existed for packets larger than every
oper entry->interval. This patch extends it to packets that were
previously deferred, and they are now dropped.

Should a NULL result from the oper search fall back to searching admin
when an admin schedule is pending?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-sched-taprio-v2c-v2-1-7042eb1abe72%40certik.com
