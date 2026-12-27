Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364796;
	b=iBdG0Y5dHqdH5UuEaNbgrudPwp8CTNgPwvjHdAIObkqZKLwIK0HjXDCazWJZbGQsx+yi
	 RK04f2TvaL5R2ilYbJNqjNA+rtXzDLoQmWzPE6zyQgRuF53VM/pl2g0TcA22IyXylpSv/
	 x9LL5g+eLgjdFsHnGTFHLpCU6bot9YQWd2bgaZdJHblvKG695gM+PsDELOYWEIFEiZ1e+
	 vRtSdt6YhpsRLwCz26nxH6NSrZOBdbNGKY6Jc8/nL9bfzEOBjluJgdrKv31ZCQj71hR/n
	 AaX6LMQQ9expIpQ3EZwaynejEL8Au04yJBUU2XFI7iEQdzLHQon1dCjLRGFC5Dmmh9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364796;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l8xQ8kAfsr38Zh83eAN5hxK/nBdXWwNr5PBzyjpCBUI=;
	b=Mve5VPfBEXtrlf++aJyuq8YEmbKhv19qWgoGBy0q+eQrAOe/RawfycNZ0lyhTMDlE8aJ
	 7gmp4XDunlEFJneZFDY4IEHkd6Bdeo3CktjTSn+gTm5lAa2OlVXE1byeQJYFoZgHXSmOM
	 CisT2L3eLOwxyRt+IFVCWbMiac0FEgR5ASyiT/xJy2c216PIHkJHTOzQ5ZKM6TBNpw4ZA
	 SNgVkklIXWs4aEf3+LhxGADL8kJrS/q3KyAMP04PPXxNIR/gjlAwC+wcRd5sxXUZotNOk
	 BNFYPRUR2/lWJj4EvyxjkiA0IwDZg0vr7uq+daxL2nBcc4uQ1YdNiexA871BgBCuE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy0UNQyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CC4606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 09:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy0UNQyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378831F000D9;
	Sun, 27 Dec 2026 09:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798364795;
	bh=l8xQ8kAfsr38Zh83eAN5hxK/nBdXWwNr5PBzyjpCBUI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Dy0UNQypmvbizTQDotE5in2D5a2xvREOAjljUvsdhkvvi5nrnS1flhmtjhrqLTN6x
	 v2h3XaxBu9/wz7m8rvFyfRANM3rM3UmROvWpVe2MQKxJXFTuSf6/91txYbl9EYraoN
	 qAFgQ/ea+YCXL5u2o0/Yn0u9M/Aj1KRNQIk8TO3xY5fl166fzpKlz9QNyd6iDQ0jW0
	 9xCE4f5K6A/kNQpL9oUQeMx1wULAMSJndP+4yyVbJ1nWtcjAsZ1NdXdeQUuQwm3Q5T
	 GF9E/88fdmgM5tpek29tImK3iBMsmLUEYcL+Cx5pga+YwM5girt85UrV8tqFkS4SWg
	 AMb3sHNiALCCA==
Subject: Re: [PATCH net v4] net/sched: taprio: check the usable txtime window
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 vedang.patel@intel.com
Date: Sun, 27 Dec 2026 09:46:34 +0000
Message-ID: <179836479473.179043.16571064963072652778@kernel.org>
In-Reply-To: <20261223-sched-taprio-v4-v4-1-9bd59cd70801@certik.com>
References: <20261223-sched-taprio-v4-v4-1-9bd59cd70801@certik.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (8) · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new usable-window check in find_entry_to_transmit()
  (net/sched/sch_taprio.c:390-394) is bypassed when get_packet_txtime()…
- [Medium] find_entry_to_transmit() now rejects an entry using only the
  current cycle's truncated window.
- [Low] The commit message claims an unprivileged lockup triggered by one
  packet, but gives no example configuration, no lockup trace and no…
- [Low] net/sched: taprio: signed overflow in find_entry_to_transmit()
  window check

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the per-TC
  max_frm_len/max_sdu limits do not match the limit…
- [Medium] This problem wasn't introduced by this patch, but the two
  callers of find_entry_to_transmit() disagree about times before the…
- [Medium] This problem wasn't introduced by this patch, but
  find_entry_to_transmit() shifts an extended interval end by whole…
- [Medium] This problem wasn't introduced by this patch, but
  get_interval_end_time() does not end the window at admin->base_time…
- [Medium] This problem wasn't introduced by this patch, but
  find_entry_to_transmit() handles window boundaries inconsistently.
- [Medium] This problem wasn't introduced by this patch, but
  find_entry_to_transmit() can skip a usable entry later in the current…
- [Medium] This problem wasn't introduced by this patch, but
  taprio_enqueue_one() adds the packet to the taprio qdisc's backlog and…
- [Medium] This problem wasn't introduced by this patch, but
  length_to_duration() truncates a 64-bit nanosecond value to int.
- [Low] This problem wasn't introduced by this patch, but the comment
  above find_entry_to_transmit() says that with validate_interval set…

--

net/sched: taprio: check the usable txtime window

This commit makes find_entry_to_transmit() compare the packet duration with
the usable, cycle-truncated window as well as the configured entry interval,
and stops the search at the cycle boundary. A packet that fits no entry is
dropped instead of being retried forever under the qdisc lock. The packet
duration is now computed once by the caller and passed in.

> An unprivileged user can trigger the lockup in a user and network
> namespace with one packet.
>
> A reproducer is available on request.

[Severity: Low]
This isn't a bug in the code, but could the commit message include the
schedule that triggers the lockup?

It describes a cycle ending an entry earlier, but doesn't say that the trigger
is an explicit cycle_time shorter than the sum of the entry intervals. There
is also no lockup trace, and no statement that this version was run against
the reproducer.

taprio.json in tc-testing already has txtime-assist cases (flags 0x1). Would a
regression test fit there?

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 9902a87c28fa5..50788289e4c2f 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -355,19 +355,18 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
>  						  ktime_t time,
>  						  ktime_t *interval_start,
>  						  ktime_t *interval_end,
> +						  ktime_t packet_transmit_time,
>  						  bool validate_interval)

[Severity: Low]
This is a pre-existing issue, but could the comment above
find_entry_to_transmit() in net/sched/sch_taprio.c be updated while the
signature is changing? It says:

/* Returns the entry corresponding to next available interval. If
 * validate_interval is set, it only validates whether the timestamp occurs
 * when the gate corresponding to the skb's traffic class is open.
 */

The function also rejects packets by duration in both modes, and this patch
extends that check to the usable window. The comment doesn't mention
packet_transmit_time or the NULL return when nothing fits.

The scenario list above get_packet_txtime() similarly says that a packet which
can't finish goes to the next open window, and never mentions the drop.

[ ... ]

> @@ -385,11 +384,13 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
>  		curr_intv_end = get_interval_end_time(sched, admin, entry,
>  						      curr_intv_start);

[Severity: Medium]
This is a pre-existing issue, but should get_interval_end_time() in
net/sched/sch_taprio.c also end the window at admin->base_time when the
handover falls inside the current oper cycle?

It uses admin->base_time only when that time is after cycle_end:

	if (ktime_before(intv_end, cycle_end))
		return intv_end;
	else if (admin && admin != sched &&
		 ktime_after(admin->base_time, cycle_end) &&
		 ktime_before(admin->base_time, cycle_ext_end))
		return admin->base_time;

get_packet_txtime() then compares only the start of transmission with
admin->base_time.

For example, take an oper entry open over [1700, 2000), an admin base of 1800,
a packet of duration 250, minimum_time 1701, and a next_txtime in the past.
The packet is accepted at 1701 and ends at 1951, although the admin schedule
applies from 1800.

>
> -		if (ktime_after(curr_intv_start, cycle_end))
> +		if (!ktime_before(curr_intv_start, cycle_end))
>  			break;
>
>  		if (!(entry->gate_mask & BIT(tc)) ||
> -		    packet_transmit_time > entry->interval)
> +		    packet_transmit_time > entry->interval ||
> +		    !ktime_after(curr_intv_end, curr_intv_start) ||
> +		    packet_transmit_time > ktime_sub(curr_intv_end, curr_intv_start))
>  			continue;

[Severity: Low]
Can the ktime_sub() in this new check in find_entry_to_transmit()
(net/sched/sch_taprio.c) overflow s64 and reject a window that is open?

The schedule base times and cycle_time_extension are unrestricted s64
netlink values, and taprio_validate_start_time() returns early in
txtime-assist mode. With a negative curr_intv_start and a
curr_intv_end close to KTIME_MAX, the difference wraps negative, so any
packet_transmit_time compares greater and the entry is skipped.

For example, take an oper schedule with base_time -50000, cycle_time
100000, cycle_time_extension S64_MAX and one open entry of interval
100000. The pending admin base_time is KTIME_MAX - 20000. An SO_TXTIME
packet has skb->tstamp 0 and a duration of 480:

  curr_intv_start is -50000, cycle_end is 50000
  cycle_ext_end saturates to KTIME_MAX
  get_interval_end_time() returns admin->base_time, KTIME_MAX - 20000
  ktime_sub() wraps to S64_MIN + 29999

is_valid_interval() then returns false and taprio_enqueue_one() drops
the packet. Before this patch the same packet was accepted.

These values are extreme and the only effect is a spurious drop, so this
is unlikely to matter for a real schedule. But the ktime_after() test
just above already guarantees that curr_intv_end is after
curr_intv_start, so an unsigned difference can't overflow. Would
something like this work?

	(u64)curr_intv_end - (u64)curr_intv_start

[Severity: Medium]
Can this new check in find_entry_to_transmit() (net/sched/sch_taprio.c) be
bypassed when get_packet_txtime() switches to the pending admin schedule?

The switch keeps the old minimum_time:

	if (admin && admin != sched &&
	    ktime_after(txtime, admin->base_time)) {
		sched = admin;
		sched_changed = true;
		continue;
	}

If minimum_time is more than one admin cycle before admin->base_time,
get_cycle_time_elapsed() returns a negative remainder for an entry that starts
partway through the cycle. get_interval_end_time() then computes a cycle_end
that is one cycle too late:

	cycle_end = ktime_add_ns(intv_start, sched->cycle_time - cycle_elapsed);

As an example, let the admin base be B0 with cycle_time 100. Entry A is closed
for 70, and entry B is open with interval 90, so the real window of B is 30.
The packet duration is 50 and minimum_time is B0-110.

  B starts at B0-30, cycle_elapsed is -30, cycle_end becomes B0+100
  computed window is [B0-30, B0+60), so both duration checks pass
  next_txtime is B0+70, projected interval is [B0+70, B0+160)
  packet gets txtime B0+70 and ends at B0+120

The real window closes at B0+100, so the packet runs into a closed gate
instead of taking the drop path described in the commit message.

Would normalizing the remainder into [0, cycle_time) in
get_cycle_time_elapsed() address this?

[Severity: Medium]
This is a pre-existing issue, but does the per-TC max_frm_len agree with the
limit applied here?

taprio_calculate_gate_durations() in net/sched/sch_taprio.c sums the
configured intervals without clipping them at cycle_time:

	if (cur->gate_mask & BIT(tc))
		entry->gate_duration[tc] += cur->interval;

taprio_update_queue_max_sdu() derives max_frm_len and the dumped max_sdu from
that sum.

With a single entry "S 01 1000000", cycle-time 100000 and a 1 Gbps link, the
usable window is 100 us, but max_open_gate_duration is 1 ms. A 64 KB GSO skb
needs about 524 us.

It passes taprio_skb_exceeds_queue_max_sdu(), so taprio_enqueue() doesn't call
taprio_enqueue_segmented(). The check above then causes the whole skb to be
dropped, although each MTU-sized segment would fit.

>
>  		txtime = entry->next_txtime;

[Severity: Medium]
This is a pre-existing issue, but what happens in find_entry_to_transmit()
(net/sched/sch_taprio.c) when curr_intv_end is the one-off extension to
admin->base_time and the candidate is projected into a later cycle?

	n = div_s64(ktime_sub(txtime, curr_intv_start), cycle);
	*interval_start = ktime_add(curr_intv_start, n * cycle);
	*interval_end = ktime_add(curr_intv_end, n * cycle);

This moves the absolute handover deadline by whole cycles. The next-cycle
fallback shifts the end in the same way. get_packet_txtime() compares only the
start of transmission with admin->base_time.

Take a cycle of 10, a last entry starting at 4 with interval 6, an extension
of 6 and an admin base of 15, all in us:

  window is [4, 15)
  first packet, duration 5, minimum_time 9: sent 9 to 14, next_txtime = 14
  second packet, duration 5, minimum_time 9.5: n = 1, interval is [14, 25)
  txtime 14 is not after 15, and end 19 is not after 25

The second packet is accepted and overruns the handover by 4 us.

[Severity: Medium]
This is a pre-existing issue, but are the strict comparisons that follow in
find_entry_to_transmit() (net/sched/sch_taprio.c) intended?

	if ((ktime_before(curr_intv_start, time) &&
	     ktime_before(transmit_end_time, curr_intv_end)) ||
	    (ktime_after(curr_intv_start, time) && !validate_interval)) {

For an open window [4, 10), a timestamp of 4 with duration 2 fails the first
test. A timestamp of 6 with duration 4 fails the second.

With validate_interval set, is_valid_interval() returns false for both, and
taprio_enqueue_one() drops the SO_TXTIME packet. In txtime-assist mode with a
stale next_txtime, the same packets are deferred to a later opening.

The next_txtime projection path accepts both boundaries, because
get_packet_txtime() retries only on ktime_after(transmit_end_time,
interval_end).

[Severity: Medium]
This is a pre-existing issue, but can find_entry_to_transmit() in
net/sched/sch_taprio.c skip a usable entry later in the current cycle?

Once an expired entry sets entry_available and saves a next-cycle fallback,
the projection branch is disabled for all later entries:

	} else if (ktime_before(txtime, earliest_txtime) &&
		   !entry_available) {

Take a cycle of 10 us, with the class open in [0, 4), closed in [4, 7) and
open in [7, 10). setup_txtime() leaves next_txtime at 0 and 7 for the open
entries. A packet has minimum_time 6 and duration 2:

  first entry: next_txtime 0 is before 6, the fallback saves [10, 14)
  last entry: next_txtime 7 is not before 6, and entry_available is set

The last entry is ignored and the packet is delayed to 10, although the window
at 7 was usable.

> @@ -437,7 +438,8 @@ static bool is_valid_interval(struct sk_buff *skb, struct Qdisc *sch)
>  	admin = rcu_dereference(q->admin_sched);
>
>  	entry = find_entry_to_transmit(skb, sch, sched, admin, skb->tstamp,
> -				       &interval_start, &interval_end, true);
> +				       &interval_start, &interval_end,
> +				       length_to_duration(q, qdisc_pkt_len(skb)), true);

[Severity: Medium]
This is a pre-existing issue, but should is_valid_interval() in
net/sched/sch_taprio.c handle times before the schedule starts in the same way
as get_packet_txtime()?

get_packet_txtime() has this guard:

	/* Until the schedule starts, all the queues are open */
	if (!sched || ktime_before(minimum_time, sched->base_time)) {
		txtime = minimum_time;
		goto done;
	}

is_valid_interval() has no equivalent. If oper_sched is NULL, the helper
returns NULL. If skb->tstamp is before base_time, the first curr_intv_start is
at or after the timestamp, so no entry matches in validate mode.

In both cases taprio_enqueue_one() drops the packet from the SO_TXTIME socket,
while packets from other sockets are accepted in txtime-assist mode.

[Severity: Medium]
This is a pre-existing issue, but can length_to_duration() in
net/sched/sch_taprio.c return a negative duration here?

	static int length_to_duration(struct taprio_sched *q, int len)
	{
		return div_u64(len * atomic64_read(&q->picos_per_byte), PSEC_PER_NSEC);
	}

The 64-bit result is truncated to int. At a reported link speed of 1 Mbps,
picos_per_byte is 8000000. If a size table inflates qdisc_pkt_len() to the
1 MiB cap, the result is 8388608000 ns, which becomes -201326592 as an int.
Speeds of 2 and 3 Mbps also give negative values.

A negative packet_transmit_time passes both upper-bound checks in
find_entry_to_transmit(), including the new usable-window check, so the packet
is treated as fitting any window. get_packet_txtime() stores the same
truncated value in an int, and entry->next_txtime can move backwards.

Would returning a 64-bit value, and storing it as one in get_packet_txtime(),
make the new check robust?

>  	rcu_read_unlock();
>
>  	return entry;
> @@ -530,7 +532,7 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
>  		entry = find_entry_to_transmit(skb, sch, sched, admin,
>  					       minimum_time,
>  					       &interval_start, &interval_end,
> -					       false);
> +					       packet_transmit_time, false);
>  		if (!entry) {
>  			txtime = 0;
>  			goto done;

[Severity: Medium]
With a pending admin schedule, does this now drop packets that were previously
delayed and sent?

find_entry_to_transmit() in net/sched/sch_taprio.c now rejects an entry using
only the current cycle's window. get_packet_txtime() then takes this !entry
exit before it reaches the only in-loop switch to admin.

This affects packets longer than the truncated window but no longer than
entry->interval, when no other oper entry fits them.

Extended last cycle, in us: the cycle is 100, the class is closed for 80 then
open with interval 40, the extension is 20 and the admin base is 215. A packet
of duration 30 arrives at 10.

  before: tries 80 to 100, retries, gets [180, 215), sent 180 to 210
  after:  sees a window of 20, gets NULL, dropped

Handover, in us: the cycle is 10, the class is closed for 7 then open with
interval 6, and the admin schedule is open for 10 from time 10. minimum_time
is 6 and the duration is 4.

  before: tries 7, projects to 17, switches to admin, scheduled at 11
  after:  gets NULL, admin is never consulted, dropped

The second case also happens when minimum_time equals admin->base_time,
because the initial switch_schedules() check uses a strict ktime_after().

The commit message says of the retry loop:

  "It never finds a window that fits."

Is that accurate when an admin schedule is pending? The v4 note that the
unpatched tree "already drops packets which fit only those extended windows"
also doesn't seem to hold for packets no longer than the configured interval.

If dropping is the intended trade-off against very long searches, could the
changelog above the "---" line say so? The removed fallback and the remaining
limitation are described only below it.

[Severity: Medium]
This is a pre-existing issue in a function the patch doesn't touch, but does
taprio_enqueue_one() in net/sched/sch_taprio.c leave the qlen and backlog
counters too high when the child qdisc rejects the packet?

	qdisc_qstats_backlog_inc(sch, skb);
	qdisc_qlen_inc(sch);

	return qdisc_enqueue(skb, child, to_free);

If a pfifo child is at its limit, pfifo_enqueue() returns NET_XMIT_DROP
through qdisc_drop() without adjusting the parent's counters. The matching
decrements are in taprio_dequeue_from_txq(), which is reached only for packets
the child accepted.

Each such drop appears to leave one extra qlen unit and the packet's bytes in
the taprio counters until the qdisc is reset. Should the increments happen
only after a successful child enqueue, or be undone on failure?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-sched-taprio-v4-v4-1-9bd59cd70801%40certik.com
