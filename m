Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991898;
	b=gxkUK3AdHf9n57vAefxZSu8bqKXGkQWxGCvC9McyNbewkGYJJ4q4frgmD+t4H2FELr3Q
	 HHB3Ul3jnnfC981eq7IED/iTceUB7wstkahAzLb5Ni7aDMKlVcB09gr7pq6UxK6yfK44I
	 j4Y2LVryJvCxM1IiNGw4yzerc6oVApS6wPvRCgwJEnUD8ea5YwBS8SADaNdDISAZftxAA
	 qGpbE/nq81/MfbTonbZ2nl0tBQ1Xi4IWtk4Zpfc/Jyn+b0n14RxKW+JcLbfrYn5wiTxDK
	 mxIQc7a/IvZok/wEP5Ca66AIt3KZgnXriYaoAgnceXGNuTDMxlL3E5YpP3qig7QJGwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991898;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zh07dHHsy+HZlX7i7jGK1RSwkj01i8yxr7puxpgTDJc=;
	b=HdJEgMI99XPdFfdYve+z0FaDAItn7Mh7ZYmNfs1bNlaiswIJlzubn9jNxJOtSccflEd6
	 t+pgG8zAUcnnnO0lJdBcRVIy8++A7SGyRk1iTzJqknEvnd5RZVPpGjgWP5G276sShx0A/
	 SSywwzQGBBU2Nf+yaz6As98RX9kA46faUEVpF3Bo3mcmZdxN1U1cGtaHymwzXTWPB4l5w
	 qOJU2WTDkxZGsUUjyaTztORzT5RytlMx0rUihZLguoFYZypyGs0++NI000m+pbH6utg72
	 0tmfuDkbaorT3z1OTBLvxlwiB2lYioDSAInyzPDI1PE89K1KgR+aqftjxRG6V8lNjTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fruSiQ+z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEB0606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fruSiQ+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91871F000D9;
	Wed, 23 Dec 2026 02:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991897;
	bh=zh07dHHsy+HZlX7i7jGK1RSwkj01i8yxr7puxpgTDJc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fruSiQ+zOpj3jxott1ejf4Vlc8o7ehefcMAShqZzsa4wK7CiNYeDYpb/UTVsuSzFd
	 oKmJIQxHvrMndjsebX8q9VAoIKWat094va9uArTJr/93Ib2zVZvzTRz8SSlZeOF1D1
	 TjxVJY1GYcbr7u3CrMTkg7GE59HstC91EPE35vDmOLfT3zrd0yP78B45O+BahhR3Lg
	 6/RZQVRjf6+AN+MGPwOI0Vt+NEbpib4rGlxH4goGK/2Jj8nHPTLuzWaG/CEr8ezmR5
	 7kWS7jFiOy7a5v4GPcUvyOXPbggnGCRpjjs5WV7QnOHYEMofCVo6jr90z3Xt67v5ir
	 ty/8SKs4BQvcg==
Subject: Re: [PATCH net v3] net/sched: taprio: check the usable txtime window
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 vedang.patel@intel.com
Date: Wed, 23 Dec 2026 02:11:36 +0000
Message-ID: <179799189637.179043.339179860443463578@kernel.org>
In-Reply-To: <20261218-sched-taprio-txtime-v3-1-ab3d6f3adc4d@certik.com>
References: <20261218-sched-taprio-txtime-v3-1-ab3d6f3adc4d@certik.com>
X-sashiko-severity: Critical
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

Critical: 1 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] net/sched: taprio: s64 overflow in get_interval_end_time()
  causes BH lockup
- [High] The new extended-oper-cycle probe in get_packet_txtime()
  (net/sched/sch_taprio.c, lines 533-570) has no limit on how far ahead…
- [Medium] net/sched: taprio: get_packet_txtime() drops extended window
  for unfit entry

--

net/sched: taprio: check the usable txtime window

This patch changes the txtime-assist search in find_entry_to_transmit()
so that packets are compared against the usable window (truncated or
extended by the cycle) instead of entry->interval. It also passes a
single precomputed packet duration to both the search and the retry
loop. It adds a probe in get_packet_txtime() for the extended oper cycle
just before a pending admin schedule's base time, and tightens SO_TXTIME
validation in is_valid_interval().

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 79c00be6358be..eb6ade717ddf6 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c

[ ... ]

> @@ -504,12 +517,63 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
>  	packet_transmit_time = length_to_duration(q, len);
>  
>  	do {
> +		struct sched_entry *extended_entry;
> +		ktime_t extended_start, extended_end, extended_txtime;
> +		ktime_t extended_cycle, next_cycle, candidate_txtime;
> +
>  		sched_changed = false;
> +		if (admin && admin != sched &&
> +		    !ktime_before(minimum_time, admin->base_time))
> +			sched = admin;

[Severity: Critical]
Can get_interval_end_time() overflow ktime_t here and defeat the new
usable-window check?

TCA_TAPRIO_ATTR_SCHED_BASE_TIME is only checked as NLA_S64, so a
pending admin schedule can have a base_time close to S64_MAX. When
TCA_TAPRIO_ATTR_SCHED_CYCLE_TIME is given explicitly,
parse_taprio_schedule() also does not check entry->interval against
cycle_time, so an entry can have an interval of U32_MAX in a
48ns cycle.

For such an entry, get_interval_end_time() computes
ktime_add_ns(intv_start, entry->interval), which wraps to a large
negative value once intv_start is within U32_MAX of S64_MAX.
ktime_before(intv_end, cycle_end) is then true, and the wrapped value
comes back as curr_intv_end. The new check subtracts curr_intv_start
from it, wraps a second time, and gets entry->interval back. The entry
passes and is returned with a negative interval_end.

The new fallback in get_packet_txtime() is what makes this reachable
with one packet. If the oper search returns NULL, for example
because the oper gate for the TC is closed, minimum_time jumps straight
to admin->base_time. Before this patch minimum_time always came from
the current clock or the TCP timestamp, so it could not get near
S64_MAX.

>From there txtime is never before interval_end. Each pass of the loop
moves entry->next_txtime and minimum_time forward by one cycle_time and
retries, with the qdisc root lock held and BH disabled. On a 10Gbps
veth with cycle_time 48 and admin->base_time S64_MAX - 4294967200, that
is about 89 million iterations before cycle_end itself overflows and
the search returns NULL. entry->next_txtime is left wrapped, so the
next packet does it again. This is the same unbounded retry the patch
sets out to remove, and it is reachable from an unprivileged user and
network namespace.

Should get_interval_end_time() limit the interval to what is left of
the cycle before adding it, so intv_end can never pass cycle_end? Or
should taprio reject base_time and interval values at configuration
time that can overflow ktime_t during the search? The cycle_end and
cycle_ext_end additions look like they have the same problem near
KTIME_MAX.

>  
>  		entry = find_entry_to_transmit(skb, sch, sched, admin,
>  					       minimum_time,
>  					       &interval_start, &interval_end,
> -					       false);
> +					       packet_transmit_time, false);
> +		if (admin && admin != sched && sched->cycle_time_extension > 0) {
> +			extended_cycle = admin->base_time - sched->cycle_time_extension;
> +			extended_cycle -= get_cycle_time_elapsed(sched, extended_cycle);
> +			next_cycle = minimum_time;
> +			next_cycle -= get_cycle_time_elapsed(sched, minimum_time);
> +			next_cycle += sched->cycle_time;
> +			extended_cycle = max_t(ktime_t, extended_cycle, next_cycle);
> +			if (ktime_before(extended_cycle, admin->base_time)) {
> +				extended_entry = find_entry_to_transmit(skb, sch, sched,
> +									admin, extended_cycle,
> +									&extended_start,
> +									&extended_end,
> +									packet_transmit_time,
> +									false);
> +				if (extended_entry) {
> +					extended_txtime = max3(extended_entry->next_txtime,
> +							       extended_cycle, extended_start);
> +					candidate_txtime = KTIME_MAX;
> +					if (entry) {
> +						candidate_txtime = max3(entry->next_txtime,
> +									minimum_time,
> +									interval_start);
> +					}
> +					if (ktime_before(extended_txtime, admin->base_time) &&
> +					    ktime_before(extended_txtime, extended_end) &&
> +					    !ktime_after(ktime_add(extended_txtime,
> +								   packet_transmit_time),
> +							  extended_end) &&
> +					    (!entry || ktime_before(extended_txtime,
> +								      candidate_txtime))) {
> +						entry = extended_entry;
> +						interval_start = extended_start;
> +						interval_end = extended_end;
> +						minimum_time = extended_cycle;
> +					}

[Severity: Medium]
Does this comparison need to know whether the normal candidate fits?

candidate_txtime is where the normal entry would start, but nothing
checks that it is before interval_end, or that candidate_txtime plus
packet_transmit_time stays within interval_end. When the normal entry
is a projected one that cannot hold the packet, the probe still
rejects a fitting extended window whenever extended_txtime is not
before candidate_txtime.

As an example, take an oper schedule with base_time 0, cycle_time
1000ns and cycle_time_extension 500ns, where E0=[0,600) and
E1=[600,1000) are both open for TC0. The pending admin schedule has
base_time 2100 and has TC0 closed, so E1 in oper cycle 1 is extended
to [1600,2100).

  - Earlier 500ns TC0 packets leave E0->next_txtime at 1600.

  - A new 500ns TC0 packet arrives with minimum_time 100. E1 in cycle
    0 is only 400ns long, so the normal search projects E0 to
    [1000,1600) and candidate_txtime is 1600. That candidate cannot
    fit.

  - The probe from extended_cycle 1000 finds E1 at [1600,2100), where
    the packet fits. extended_txtime is 1600, which is not before
    candidate_txtime, so the probe result is thrown away.

  - The ordinary path then fails on E0 and moves minimum_time to 2100.
    The next pass switches to admin, finds TC0 closed and returns 0,
    so the packet is dropped although E1 had room for it.

If E0->next_txtime is 1500 instead, the unfit candidate wins outright.
The retry moves minimum_time to 2000, and the packet gets txtime 2000
in an oper cycle that admin replaces at 2100, where TC0 is closed.

Should a normal candidate that cannot fit in [interval_start,
interval_end) be treated as KTIME_MAX here, or compared by the time its
retry would actually succeed?

[Severity: High]
Is there a limit on how far past minimum_time this probe can look in
get_packet_txtime()?

The only bound is extended_cycle < admin->base_time. The user who
configures the pending schedule can set admin->base_time arbitrarily far
in the future.

Suppose the packet fits no ordinary window for its TC, so the normal
find_entry_to_transmit() call returns NULL. The probe then accepts the
far-future extended window, and minimum_time becomes extended_cycle.
After the loop, the result is stored in the shared oper entry:

	entry->next_txtime = transmit_end_time;

next_txtime is one cursor shared by every TC in the entry's gate_mask.
For later packets on that entry, find_entry_to_transmit() sees
next_txtime >= time and takes the projection branch:

		} else if (ktime_before(txtime, earliest_txtime) &&
			   !entry_available) {
			earliest_txtime = txtime;
			entry_found = entry;
			n = div_s64(ktime_sub(txtime, curr_intv_start), cycle);
			*interval_start = ktime_add(curr_intv_start, n * cycle);

That branch moves those packets into the far-future extended cycle. It
skips every window in between, including ones they would fit.

As an example, let C be a cycle_time of 1000us. E0=[0,500) is for TC0,
E1=[500,1000) is for TC1, cycle_time_extension is 300us, and
admin->base_time is K*C + 200us with K large. The extended E1 window is
then [(K-1)C+500, KC+200), which is 700us long.

  - A TC1 packet needing 600us does not fit the 500us normal window, so
    the normal search returns NULL. The probe accepts it at
    (K-1)C+500, ending at KC+100, and E1->next_txtime becomes KC+100.

  - The next TC1 packet, needing 100us, is projected into
    [(K-1)C+500, KC+200). The probe does not replace it because
    extended_txtime == candidate_txtime. It is scheduled at KC+100
    instead of in the current E1 window.

  - Later packets get txtime >= admin->base_time and move to admin.

Before this patch, the 600us packet failed the
packet_transmit_time > entry->interval check and was dropped, and
next_txtime was left alone.

Can one packet sent without SO_TXTIME now stall all traffic on that oper
entry until admin->base_time?

The per-TC max_frm_len limit does not seem to prevent this. It comes
from max_open_gate_duration, which can span several consecutive entries.
It is also U32_MAX when the derived frame length exceeds dev->max_mtu or
when the gate never closes.

Separately, n in find_entry_to_transmit() is an int. With a small
cycle_time and a distant admin->base_time, could
(next_txtime - curr_intv_start) / cycle exceed INT_MAX? If so, it would
be truncated and the projected interval would be wrong.

> +				}
> +			}
> +		}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-sched-taprio-txtime-v3-1-ab3d6f3adc4d%40certik.com
