Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600513;
	b=Q7eGfEqJIX8ailVcW37Q0zd+seBg898Ymz9J85ucwUY8kH8pN591D1phlttz9YZC9NEW
	 +1f8FEbaW3yvZItpL5v9f5iF6r6NtyVwIaCDnNREeeWlplCWkRgqbcff6t5wpMEd3Eizr
	 AtaWh5nbN9CE4EJB7IT/guHzw+LFgGo1oX5N1IQkY6lERcbgQSfPOnHh/0D0LqE7xbbvJ
	 +kipeetq1PngnXcUxRXoo+6t5vg29Ib3+F+CBeg/qVXVAzM3sZHyubWYCNCHbo6U1qa/j
	 oUdSPtMLaWsjrKOFU7VpzHfLUk5zHa8lX7fgaehjimcd+N5wmyuEEOPZwWRbSibR/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600513;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BFvKslV5i5eIdJYnLxY8ZMkLBraAJiGIohU8jC7+Mbg=;
	b=ibp9yweuC5ZD1MK6goeeH8q7IqUaiuUiwgurOh6xqiVme2h2e8utm32UJRRpH/gurnQn
	 tdZ41PyV7tOdA/Wg+juQoYQmL2/Hy3ZxZzwzj0sNEwZOMxdNJ86g/4vUFLtR/vfSr0Vex
	 Y3qFsCsPDnUeB6Olifd8VTc8kXyTTBCfTo8OqU40p1iogbyW5iHL7bU/inP2f9yNCZKcO
	 ktWFOecgzxZG1Dv6jnJAoaZYwZx5Wh09sZLZqOhztnRBqLT7yeH25B8FzeJV1WgXzciCo
	 zamTDb28RSJIIpJSfC7DWHvCa5ZF1Riw0JMDgNzCn9IXIWsApZVfXk33focV3vYG2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2U8Cede;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A053606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2U8Cede
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 106DA1F000D9;
	Wed, 30 Dec 2026 03:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798600512;
	bh=BFvKslV5i5eIdJYnLxY8ZMkLBraAJiGIohU8jC7+Mbg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R2U8CedeqOZOoyBueOsX47smSXsIDK3zcghcqx6CGy5JRVGZOO9yTJTlQOIXK17ZI
	 Aib3pGINKBf8ZWfFgAJCtyXobWReXiBJLYsQ/SIBey5whu5GfH9fzJoWNpKKpgKf+Y
	 zTgvP4gTVsTYFiBdf7MVBLN64InA/YkEps9Q/nnEELL5AFL6DDXOrXUAaLMaSpcQxK
	 1dPVj+84pv4ObAtYxa8S2ah/nH9oavqpYqKa4DwsQxNXCQ4zvQUlyhn5pbSRtuScsf
	 rNqwiPjK+VOPgdOFct+vYiKuaaQ20cIUdoxIFb6Ykz6hQpD7fx457hVFQNb7qnVbHJ
	 kvMa6i+ezGgjg==
Subject: Re: [PATCH net v5] net/sched: taprio: check the usable txtime window
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Wed, 30 Dec 2026 03:15:11 +0000
Message-ID: <179860051156.2435140.3742294305959189295@kernel.org>
In-Reply-To: <20261227-sched-taprio-v5-v5-1-8a39f53715c0@certik.com>
References: <20261227-sched-taprio-v5-v5-1-8a39f53715c0@certik.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 4 (3) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new fallback in get_packet_txtime()
  (net/sched/sch_taprio.c:539-544) moves minimum_time to…
- [Medium] When get_interval_end_time() extends the last oper entry to
  the absolute time admin->base_time, find_entry_to_transmit()…
- [Medium] The patch made the first switch test in get_packet_txtime()
  inclusive (net/sched/sch_taprio.c:519, `!ktime_before(minimum_time,…
- [Medium] The new fallback in get_packet_txtime()
  (net/sched/sch_taprio.c:539-544) turns an immediate drop into a…
- [Medium] The new admin fallback in get_packet_txtime()
  (net/sched/sch_taprio.c:539-544) can enqueue a frame larger than the…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  is_valid_interval() (net/sched/sch_taprio.c:439-444) always validates…
- [Medium] This problem wasn't introduced by this patch, but
  get_packet_txtime() (net/sched/sch_taprio.c:513-520) lets one packet's…
- [Medium] This problem wasn't introduced by this patch, but
  find_entry_to_transmit() (net/sched/sch_taprio.c:402-404) rejects an…
- [Low] This problem wasn't introduced by this patch, but the comment
  above find_entry_to_transmit() (net/sched/sch_taprio.c:347-350) says…

--

net/sched: taprio: check the usable txtime window

This patch makes find_entry_to_transmit() stop at the cycle boundary and
require a usable window long enough for the packet, to fix an endless retry
loop in get_packet_txtime() in txtime-assist mode. When no oper entry fits,
it now retries against a pending admin schedule from its base time. It also
clamps the search time to the admin base time on both in-loop switch paths.

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 9902a87c28fa5..dc7a00f511d9f 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -355,19 +355,18 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
>  						  ktime_t time,
>  						  ktime_t *interval_start,
>  						  ktime_t *interval_end,
> +						  ktime_t packet_transmit_time,
>  						  bool validate_interval)

[Severity: Low]
This isn't a bug introduced by this patch, but could the comment above
find_entry_to_transmit() in net/sched/sch_taprio.c be updated while the
signature is changing? It currently says:

/* Returns the entry corresponding to next available interval. If
 * validate_interval is set, it only validates whether the timestamp occurs
 * when the gate corresponding to the skb's traffic class is open.
 */

With validate_interval set, the function also rejects packets that cannot
finish inside the window, and timestamps exactly at the gate opening.

The patch adds the packet_transmit_time parameter and a usable-window limit,
which the comment does not mention either.

>  {

[ ... ]

> @@ -385,11 +384,15 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
>  		curr_intv_end = get_interval_end_time(sched, admin, entry,
>  						      curr_intv_start);
>  
> -		if (ktime_after(curr_intv_start, cycle_end))
> +		if (!ktime_before(curr_intv_start, cycle_end))
>  			break;
>  
>  		if (!(entry->gate_mask & BIT(tc)) ||
> -		    packet_transmit_time > entry->interval)
> +		    packet_transmit_time > entry->interval ||
> +		    !ktime_after(curr_intv_end, curr_intv_start) ||
> +		    (packet_transmit_time >= 0 &&
> +		     (u64)packet_transmit_time >
> +		     (u64)curr_intv_end - (u64)curr_intv_start))
>  			continue;

[Severity: Medium]
Is this check in find_entry_to_transmit() (net/sched/sch_taprio.c) measuring
the window the packet will really use?

When the last oper entry is extended, get_interval_end_time() returns the
absolute time admin->base_time as curr_intv_end. The later code in
find_entry_to_transmit() still projects that end into another cycle:

	*interval_start = ktime_add_ns(curr_intv_start, cycle);
	*interval_end = ktime_add_ns(curr_intv_end, cycle);

The n * cycle branch does the same thing.

For example, take an oper schedule with a 1 ms cycle, one open 2 ms entry and
a 1 ms cycle_time_extension. The current cycle starts at K and
admin->base_time is K + 1.5 ms.

A 1.2 ms packet considered at K + 0.4 ms, with next_txtime in the past:

  - passes the new check, since the extended window is 1.5 ms
  - does not fit in the rest of the current window
  - is given the projected window from K + 1 ms to K + 2.5 ms
  - gets txtime K + 1 ms, which is not after admin->base_time, so there is
    no switch to admin

The packet then occupies K + 1.0 ms to K + 2.2 ms, across the admin start at
K + 1.5 ms, and never reaches the new admin fallback.

The commit message says:

    The bounded search avoids projecting
    an absolute admin handover deadline into a later cycle.

Does that hold for this case?

>  
>  		txtime = entry->next_txtime;

[Severity: Medium]
This is a pre-existing issue, but does find_entry_to_transmit() in
net/sched/sch_taprio.c reject an explicit SO_TXTIME timestamp that falls
exactly at the start of an open interval?

The code just after this point is:

	if ((ktime_before(curr_intv_start, time) &&
	     ktime_before(transmit_end_time, curr_intv_end)) ||
	    (ktime_after(curr_intv_start, time) && !validate_interval)) {
		...
	} else if (!entry_available && !validate_interval) {

With time == curr_intv_start and validate_interval set, none of these
branches is taken. is_valid_interval() returns false and
taprio_enqueue_one() drops the packet, even if all of it fits in the window.

The assisted path can assign this exact time, because setup_txtime()
initialises next_txtime to the entry start.

> @@ -437,7 +440,8 @@ static bool is_valid_interval(struct sk_buff *skb, struct Qdisc *sch)
>  	admin = rcu_dereference(q->admin_sched);
>  
>  	entry = find_entry_to_transmit(skb, sch, sched, admin, skb->tstamp,
> -				       &interval_start, &interval_end, true);
> +				       &interval_start, &interval_end,
> +				       length_to_duration(q, qdisc_pkt_len(skb)), true);

[Severity: Medium]
This isn't a bug introduced by this patch, but should is_valid_interval() in
net/sched/sch_taprio.c pick the schedule that applies at skb->tstamp?

It always passes q->oper_sched as sched, even when skb->tstamp is at or after
a pending admin->base_time. The admin argument only affects the cycle
extension in get_interval_end_time().

A timestamp in an open oper gate but a closed admin gate is then accepted,
and a timestamp in a closed oper gate but an open admin gate is dropped.

In txtime-assist mode taprio_dequeue_from_txq() jumps to skip_peek_checks, so
the gate is not checked again at dequeue.

>  	rcu_read_unlock();
>  
>  	return entry;
> @@ -512,7 +516,7 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
>  	rcu_read_lock();
>  	admin = rcu_dereference(q->admin_sched);
>  	sched = rcu_dereference(q->oper_sched);
> -	if (admin && ktime_after(minimum_time, admin->base_time))
> +	if (admin && !ktime_before(minimum_time, admin->base_time))
>  		switch_schedules(q, &admin, &sched);

[Severity: Medium]
This is a pre-existing issue, but can one packet's future TCP delivery time
switch the schedules for everyone here in get_packet_txtime()
(net/sched/sch_taprio.c)?

minimum_time includes the per-packet TCP timestamp:

	minimum_time = max_t(ktime_t, minimum_time, tcp_tstamp);

With pacing active, tcp_update_skb_after_send() moves tp->tcp_wstamp_ns ahead
of the clock, and __tcp_transmit_skb() stores it as the delivery time. If
that value reaches admin->base_time early, switch_schedules() replaces
q->oper_sched globally.

Later packets with an earlier minimum_time then take this branch, which
ignores the closed gates of the old schedule:

	/* Until the schedule starts, all the queues are open */
	if (!sched || ktime_before(minimum_time, sched->base_time)) {
		txtime = minimum_time;
		goto done;
	}

The patch only extends this from timestamps after the base time to timestamps
equal to it.

>  
>  	/* Until the schedule starts, all the queues are open */
> @@ -530,8 +534,14 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
>  		entry = find_entry_to_transmit(skb, sch, sched, admin,
>  					       minimum_time,
>  					       &interval_start, &interval_end,
> -					       false);
> +					       packet_transmit_time, false);
>  		if (!entry) {
> +			if (admin && admin != sched) {
> +				sched = admin;
> +				minimum_time = max(minimum_time, admin->base_time);

[Severity: High]
Can this new fallback in get_packet_txtime() (net/sched/sch_taprio.c) bring
back the retry-loop lockup when admin->base_time is close to KTIME_MAX?

In txtime-assist mode taprio_validate_start_time() returns 0 early, so any
s64 base_time is accepted:

	if (TXTIME_ASSIST_IS_ENABLED(q->flags) ||
	    FULL_OFFLOAD_IS_ENABLED(q->flags))
		return 0;

Consider an oper schedule whose gate is always closed for the packet's
traffic class, and a pending admin schedule with:

  base_time   B = KTIME_MAX - 2200000000
  cycle_time  C = 2147000000
  entry 1     closed, interval 4000000000
  entry 2     open, interval 100000000

The oper search returns NULL. The packet used to be dropped here, but now the
admin schedule is searched from B:

get_packet_txtime()
  find_entry_to_transmit()
    get_interval_end_time()
      intv_end = ktime_add_ns(intv_start, entry->interval);

For entry 1 this addition wraps to a negative value W, which is before
cycle_end and is returned as the interval end. For entry 2, curr_intv_start
is W, so the new cycle boundary check does not stop the walk. The window
looks positive and long enough, and interval_end is returned as
W + 100000000 + C, still negative.

The loop condition then stays true:

	} while (sched_changed || ktime_after(transmit_end_time, interval_end));

Each pass advances minimum_time only by the packet duration. If
length_to_duration() returns 0, does this loop ever end? That happens for a
42-byte frame at 400 Gb/s, or for a packet that a size table shrinks to 1
byte at 10 Gb/s.

With a non-zero duration it runs about cycle_time / packet_transmit_time
times, roughly 65 million for a 42-byte frame at 10 Gb/s. All of this is with
the root qdisc lock held and BH disabled.

Would it make sense to reject out-of-range base times in txtime-assist mode,
stop the walk when an interval end wraps, or bound the retries?

> +				sched_changed = true;
> +				continue;
> +			}

[Severity: Medium]
Should this fallback in get_packet_txtime() (net/sched/sch_taprio.c) have a
limit on how far ahead admin->base_time can be?

Before the patch, a NULL result from the oper search gave txtime 0 and
taprio_enqueue_one() dropped the packet. Now, while an admin schedule is
pending, any packet that no oper entry can carry but an admin entry can gets
a txtime at or after admin->base_time. This includes packets whose gate never
opens in oper.

With an ETF child using skip_sock_check, etf_enqueue_timesortedlist() inserts
packets with a valid future txtime without a queue limit. Can forwarded
traffic for such a class then accumulate in memory until the admin base time?

Each of these packets also advances the pending admin entry:

	entry->next_txtime = transmit_end_time;

This runs before the child enqueue, so airtime in the new schedule is used up
before it starts, even if the child then drops the packet.

[Severity: Medium]
Can the same fallback in get_packet_txtime() (net/sched/sch_taprio.c) enqueue
a frame larger than the pending schedule's queueMaxSDU?

The only size check is in taprio_skb_exceeds_queue_max_sdu(), and it looks at
the oper schedule:

	sched = rcu_dereference(q->oper_sched);
	if (sched && skb->len > sched->max_frm_len[tc])
		exceeds = true;

The fallback selects admin by duration alone and does not look at
admin->max_frm_len[tc].

For example, at 10 Mbit/s a 1500-byte frame needs about 1.2 ms. Oper has one
always-open 1 ms entry and no SDU limit, and the pending schedule has an open
2 ms entry with a 1000-byte max SDU. The frame passes the oper size check,
fits no oper entry, and is then placed in the admin schedule over its limit.

The older in-loop switch has the same omission, but frames like this one were
previously dropped.

>  			txtime = 0;
>  			goto done;
>  		}
> @@ -543,6 +553,7 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
>  		if (admin && admin != sched &&
>  		    ktime_after(txtime, admin->base_time)) {

[Severity: Medium]
Should this in-loop test in get_packet_txtime() (net/sched/sch_taprio.c) be
inclusive as well? The patch changed the first switch test to
!ktime_before(minimum_time, admin->base_time), but this one still excludes
txtime == admin->base_time.

Equality is likely when admin->base_time is aligned to an oper cycle boundary
T, because interval_start for the next cycle is then exactly T.

Say oper has one open 1 ms entry with a 1 ms cycle, and admin starts at T
with the gate closed. A 0.2 ms packet considered at T - 0.1 ms is projected
to the window starting at T. txtime is T, there is no switch, and the packet
is launched at T while its admin gate is closed.

The new fallback adds a second case. If admin instead has an open 2 ms entry,
a 1.2 ms packet that fits no oper entry reserves T in the admin schedule. A
later 0.2 ms packet can then also get T through the oper projection, without
looking at the admin reservation.

should_change_schedules() already treats equality as a switch:

	if (ktime_compare(next_base_time, end_time) <= 0)
		return true;

Would !ktime_before(txtime, admin->base_time) work here?

>  			sched = admin;
> +			minimum_time = max(minimum_time, admin->base_time);
>  			sched_changed = true;
>  			continue;
>  		}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227-sched-taprio-v5-v5-1-8a39f53715c0%40certik.com
