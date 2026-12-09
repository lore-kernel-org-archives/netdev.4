Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812666;
	b=oBjC52KFBln42WXWXpuTNRL0aE4iCgtr6mt/PCh7d7qEZJjBjMAT1lc9N2mrvooRY9EA
	 IslXt288agFxDBWW5HFPyjqxDUyw3nHBeQ8ByDhrgw6Mvab9IPRec0VZtbiE08XrFSt7J
	 wy7YY8JK6o+Cojnwhgx9La9nToBrqHyWCopFCjfPVJznps/01aAK9m67c/4UsgZKHSoPq
	 294vJoaL6vkS4MAk/NkIv1Cz+wBF39ZqGQVPyQ1gvmNYhqmbenT1aEEIJvNs9poE4waOD
	 ahFyI2ZZWqGAYuie8k4oG/nY5ViTx06aiPpQILX7GK8hAIR4I6gy8AUsjsY975x47mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812666;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VBobrXOzmUartExGNO2v3ZZnhimJWBrlTcS2NIbfFP8=;
	b=eDX5pVDRC5hh0B0ZczJTV281mDHg4ghEd5W2BSDhcoV1ugn/p27K7dfU3ACpJ4/8I3I4
	 TrLC3mE1XaMxIDdKY9+0n7S7iznfuI7sEqxRKucAToRh6moObxBHGdrnF8rbxiTIH1bjy
	 F92XBdd484KeOUgInMNsaR5U/oN9Pyr/2VTXbeLL8/gNcFYZ7yceOtdr2PrJehtEd/9AG
	 gTGZObNUuBOBxpWoxLqCtICqNyW1/ubYp5o+B1a1WpOVRCnMKGWRrCRl9QReHhYki1Vz7
	 1dfGr6Xsu24/whcSeRlwUvxlVLsbflhW7FQLoCNNSRBiKPehVG0AgT7JMuCF3mqUbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHrbH9Hz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FF5606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHrbH9Hz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45F11F0092B;
	Wed,  9 Dec 2026 10:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812666;
	bh=VBobrXOzmUartExGNO2v3ZZnhimJWBrlTcS2NIbfFP8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cHrbH9HzSP0H2IxUbLmFRQAb20iB3NaPVzpWTUHkfBS751x8RKStiGN8luT4VBm/r
	 e78nYVcGdfIB6+pnvsog09tIXIRuD5Mx6yMjKgE8YN0YX28xKmajXznK5BPcpS4aCk
	 8GPolYp6dZK9QfrXVYpWimc51MpTVQcWjX/WC49XMJ43VRiMi9QE+kxZA1JBmqoL31
	 dERVB5/RRElzVqb9747/wNUbVqH2GxIvOACkuu+eE3i9bCXdOXaSrC/GzzZwFWE71+
	 1iyfzA5rGmOp68JKK0ibiggwRgIZN0dzWPMJPPq2UF2UtCqhgZEA9UBLKXf+EOhzJ2
	 0In9Z6bBNRUnw==
Subject: Re: [PATCH net] net/sched: taprio: check the usable txtime window
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 vedang.patel@intel.com
Date: Wed, 09 Dec 2026 10:37:45 +0000
Message-ID: <179681266537.3148.2211606974000076172@kernel.org>
In-Reply-To: <20261205-sched-taprio2-v1-1-09c11317bcad@certik.com>
References: <20261205-sched-taprio2-v1-1-09c11317bcad@certik.com>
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

Critical: 0 · High: 1 · Medium: 0 (2) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch leaves the txtime-assist lockup reachable through a
  race on q->picos_per_byte.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  taprio_calculate_gate_durations() still adds up raw entry->interval…
- [Medium] This problem wasn't introduced by this patch, but
  get_interval_end_time() miscomputes the cycle end when intv_start is…
- [Low] This problem wasn't introduced by this patch, but the comment
  above find_entry_to_transmit() (net/sched/sch_taprio.c:326-329) says…

--

net/sched: taprio: check the usable txtime window

In txtime-assist mode, this patch changes find_entry_to_transmit() so the
entry search stops at the cycle boundary. The packet duration is now
compared against the usable window, which the cycle end can cut short,
instead of entry->interval. The goal is to stop get_packet_txtime() from
retrying forever under the qdisc lock when no entry can fit the packet.

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 4f69ef3d847a6..ee8a8a7022f87 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -364,11 +364,11 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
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

[Severity: High]
Can the lockup still happen if q->picos_per_byte changes while a packet
is being scheduled?

get_packet_txtime() computes the packet duration once, before its loop:

	len = qdisc_pkt_len(skb);
	packet_transmit_time = length_to_duration(q, len);

	do {
		...
	} while (sched_changed || ktime_after(transmit_end_time, interval_end));

find_entry_to_transmit() recomputes it on every call from a fresh read,
and the new fit check uses that fresh value:

	packet_transmit_time = length_to_duration(q, qdisc_pkt_len(skb));

taprio_set_picos_per_byte() writes the value with atomic64_set(). It is
called from taprio_dev_notifier() on NETDEV_UP/NETDEV_CHANGE with only
RTNL held. It is also called from taprio_change() before
spin_lock_bh(qdisc_lock(sch)) is taken. Neither path seems to be
serialized against enqueue.

Suppose the link gets faster after get_packet_txtime() has read the
duration. find_entry_to_transmit() can then return an entry whose usable
window fits the new, shorter duration but not the old one.

txtime is always at least interval_start. So txtime plus the old duration
stays past interval_end on every iteration. With no admin schedule, the
loop only moves next_txtime forward by one cycle and never exits, with BH
disabled and the root qdisc lock held.

The commit message's threat model is an unprivileged user in a user and
network namespace. That user can change a tun device's speed through
ethtool and raise NETDEV_CHANGE with TUNSETCARRIER while sending packets.
A physical link renegotiating to a faster speed under traffic would hit
the same window.

Would it be more robust to compute packet_transmit_time once in
get_packet_txtime() and pass it into find_entry_to_transmit()? Then the
fit check and the loop exit condition would use the same value.

[Severity: Medium]
This isn't a bug introduced by this patch, but
taprio_calculate_gate_durations() still adds up the raw intervals:

	if (cur->gate_mask & BIT(tc))
		entry->gate_duration[tc] += cur->interval;

The total is not capped at the cycle end, and entries that start at or
after cycle_time are still counted. When cycle_time is shorter than the
sum of the intervals, which is the configuration this patch targets,
gate_duration[] and max_open_gate_duration[] overstate the real open
time.

taprio_update_queue_max_sdu() turns those values into max_frm_len[] and
max_sdu[]. The limits come out too large, or unlimited once they exceed
max_mtu. A TC whose summed intervals exceed cycle_time also fails this
check, which is meant to detect a gate that never closes:

	if (sched->max_open_gate_duration[tc] == sched->cycle_time) {

Here is an example. Entries A(tc0, 600us) and B(tc1, 600us) with
cycle_time 1000us give B a real window of 400us, but
max_open_gate_duration[tc1] is 600us.

taprio_enqueue() uses max_frm_len to choose between segmenting and
dropping. find_entry_to_transmit() now uses the truncated window instead.
Will packets or GSO skbs that fit the inflated max_frm_len but not the
real window skip segmentation? get_packet_txtime() would then return 0
and they would be dropped. The max-sdu value in the dump would also be
wrong for such schedules.

[Severity: Medium]
This is a pre-existing issue, but the new fit check relies on
get_interval_end_time(). That helper seems to get the cycle end wrong
when intv_start is a full cycle or more before sched->base_time.

get_cycle_time_elapsed() uses div_s64_rem(), whose remainder keeps the
sign of the dividend:

	time_since_sched_start = ktime_sub(time, sched->base_time);
	div_s64_rem(time_since_sched_start, sched->cycle_time, &time_elapsed);

get_packet_txtime() switches to the admin schedule without moving
minimum_time forward:

		if (admin && admin != sched &&
		    ktime_after(txtime, admin->base_time)) {
			sched = admin;
			sched_changed = true;
			continue;
		}

So find_entry_to_transmit() can be called on the admin schedule with a
time earlier than admin->base_time - cycle. One way is an oper cycle
more than twice as long as the admin cycle.

Take an admin entry at offset off, with 0 < off < cycle. For that entry,
get_cycle_time_elapsed(intv_start) returns off - cycle, and
get_interval_end_time() computes:

	cycle_end = ktime_add_ns(intv_start, sched->cycle_time - cycle_elapsed);

That gives intv_start + 2*cycle - off, one full cycle too late. An admin
entry cut short by the cycle end then gets a window of
min(interval, 2*cycle - off) instead of min(interval, cycle - off).

Can the new fit check then accept a frame longer than the real window?
get_packet_txtime() would return txtime = base + off with
transmit_end_time past base + cycle, so the frame would run into the next
cycle's gates.

This does not hang, because the loop compares against the same inflated
interval_end. The old entry->interval check accepted even more of these
packets.

>  			continue;
>  
>  		txtime = entry->next_txtime;

[Severity: Low]
This isn't a bug introduced by this patch, but the comment above
find_entry_to_transmit() says:

 * validate_interval is set, it only validates whether the timestamp occurs
 * when the gate corresponding to the skb's traffic class is open.

In validate mode, the code also requires the whole frame to finish before
the window closes:

			if ((ktime_before(curr_intv_start, time) &&
			     ktime_before(transmit_end_time, curr_intv_end)) ||

As a result, is_valid_interval() and taprio_enqueue_one() drop SO_TXTIME
packets whose timestamp falls inside an open gate when the frame would
cross the gate close. This patch does not change validate-mode results.
Should the comment be updated to match what the code does?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-sched-taprio2-v1-1-09c11317bcad%40certik.com
