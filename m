Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=XYFIZmzP4dl9UJo/KO9MSCwGCqz6irOOkdzh1QQfOX/sJDe4r+maUbNlxqaj9UCrWZ+l
	 SwpD8uF4lk62ok9U1ncTGOxvleDqtwpxfZ8Cv7/W4gpNbvgbXXdlBwVVXFLQ2Crrlo6Bn
	 +eFoyWnXpLx8LiNE9kGTx5BMUkfr9NtUZz5UUEYnFeBl8f/ZR8a8ky2/ParpZOwIcDzJZ
	 uLYpXjuVl0YnIJh804Dwy+lvhUtxbzrG9E2AvYew2IYYLUY85wmoxvpBBpcdMwssIiIXO
	 gsRbvfehsadA4JU8txeRbegtY5B/ByJCV7mGh7ZKKHE2nm0q1/nGNgwshjwmDwBsqZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bT28H8pZtIvoy6ScxxPI3WRTROgsuHQTPKlVeTOM+zM=;
	b=cgqEthh/IZNxdcJ1oRaW/bRVmmHdyxONVvyxVVg6vHtZ7dgHkknaSCBxOCUWaR5DPCjg
	 7yD7jNL4Fc4soH4WEGTq1zzFg+kQ3DRXfj/2dk5iiN1ScCocI3OmhcITyQ/52c4vV9kuC
	 VbciuQtjxj1YxBQJRwMZqgdDxnxyNHVXLQZgKSnwyoDHlIXoMBb5Qc7Hvx1kOSjbtEFbx
	 RJ4J1ktUkVRbho9nAXAA8f1ZxKl/M7HbwrbOpWtCy98Rcgw7ZLIvKxCPoGS0/3fi720iY
	 bnaAJZYzYASEM6mW67weWfPrteD+90ZBYInMwxV7yN24Y/hTc/jGj5p90ajWli3akpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sr84R/vQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC52606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sr84R/vQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B10E1F00AC4;
	Thu, 17 Dec 2026 16:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523271;
	bh=bT28H8pZtIvoy6ScxxPI3WRTROgsuHQTPKlVeTOM+zM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sr84R/vQKSKF8B56Hj7dBuBPzntwlnfDWNlbzmk8NRjnSEnjPdbvYVWXdpEIelbIU
	 soAepi8jUIWKEMLgV3TJfgqbKTkwzhYfZ91rXbeseEhvlUQvsxuqorJgFD/SjA/j3/
	 BHUyDH4DMnYq9JY/jmKZTieHkUNw5sIFBTvWR9L6Cnm9qMY9aPd15tPlloG8xlaVtC
	 jJJj+83fVS7EReQIklmjfrTpYp7X2rOqOdNCniJ94t9kyO6eKnTqUFTYgVVPHvqjEy
	 3PDfkCzqYa+vqykfnZ8eidmKnP4Hhzt8q23h0xfY75SnqcjhQ3DcRO/AZkqFrE1OLu
	 u4aJWrfbOd2CA==
Subject: Re: [PATCH net-next v4 2/6] net/sched: fq_codel: skip empty rounds in
 the deficit refill loop
From: netdev-bot+sashiko@kernel.org
To: victor@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, pabeni@redhat.com,
 horms@kernel.org, jhs@mojatatu.com, sashiko-bot@kernel.org
Date: Thu, 17 Dec 2026 16:01:10 +0000
Message-ID: <179752327079.3147.9886526406752794573@kernel.org>
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809-2@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809-2@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The bulk skip in __fq_codel_dequeue() (net/sched/sch_fq_codel.c)
  only bounds the work until the first flow can be served.
- [Medium] net/sched: futile O(N) scans in __fq_codel_dequeue() on mixed-
  deficit traffic
- [Low] The commit is a bug fix for a DoS reachable from an unprivileged
  user namespace.

--

net/sched: fq_codel: skip empty rounds in the deficit refill loop

This patch adds fq_codel_skip_rounds(). Once __fq_codel_dequeue() has done
FQ_CODEL_SKIP_ROUNDS_THRESH one-quantum refills, it adds all the owed
quantum rounds to every flow on old_flows in a single pass. The goal is to
avoid the long spin under the qdisc lock that happens when a size table
inflates packet lengths far beyond the quantum, and later scans are limited
by a refill counter local to the dequeue call.

Link: https://lore.kernel.org/netdev/179182028153.434549.4854377793269282267@kernel.org/
Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1@redhat.com/
Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/

> Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260819143213.57401-1-jhs@mojatatu.com

[Severity: Low]

Should this have a Fixes: tag?

The one-quantum refill loop in __fq_codel_dequeue() goes back to the
original fq_codel commit 4b549a2ef4be ("fq_codel: Fair Queue Codel AQM").
The commit this follows up, 8f735d64382d ("net/sched: bound qdisc_pkt_len
to prevent qdisc soft lockup"), has "Fixes: 1da177e4c3f4".

Without a Fixes: tag, stable trees that took 8f735d64382d might not pick
up this follow-up. The sibling patches for fq, fq_pie, drr and sfq also
seem to have no Fixes: tag.

> diff --git a/net/sched/sch_fq_codel.c b/net/sched/sch_fq_codel.c
> index e0fcda26ff621..81b27008febb3 100644
> --- a/net/sched/sch_fq_codel.c
> +++ b/net/sched/sch_fq_codel.c
> @@ -281,12 +281,81 @@ static void drop_func(struct sk_buff *skb, void *ctx)

[ ... ]

> +static bool fq_codel_skip_rounds(const struct fq_codel_sched_data *q,
> +				 unsigned int *scanned)
> +{

[ ... ]

> +	/* All flows have the same quantum: the non-empty flow with the
> +	 * highest deficit is the first one to get credit.
> +	 */
> +	if (max_deficit != INT_MIN)
> +		add = DIV_ROUND_UP(1U - (u32)max_deficit, quantum) * quantum;

[ ... ]

> @@ -298,6 +367,16 @@ static struct sk_buff *__fq_codel_dequeue(struct Qdisc *sch)
>  	flow = list_first_entry(head, struct fq_codel_flow, flowchain);
>  
>  	if (flow->deficit <= 0) {
> +		if (unlikely(++refills >= next_skip) &&
> +		    head == &q->old_flows) {
> +			unsigned int scanned;
> +			bool skipped = fq_codel_skip_rounds(q, &scanned);
> +
> +			/* Bound the cost of scans to the number of refills. */
> +			next_skip = refills + scanned;
> +			if (skipped)
> +				goto begin;
> +		}
>  		WRITE_ONCE(flow->deficit, flow->deficit + q->quantum);
>  		list_move_tail(&flow->flowchain, &q->old_flows);
>  		goto begin;

[Severity: Medium]
Can this make __fq_codel_dequeue() scan old_flows twice on ordinary
traffic, with no size table involved?

refills counts every deficit <= 0 head flow. That includes a flow the
one-quantum loop has just refilled to a positive deficit and moved to
the tail of old_flows. Once a non-empty flow with deficit > 0 sits at
the tail, this dequeue call already has a servable flow, so
fq_codel_skip_rounds() cannot change anything.

When refills reaches next_skip, fq_codel_skip_rounds() still walks
all the remaining flows of old_flows. It stops at that tail flow and
returns false. The one-quantum refill loop then walks the same flows a
second time.

Take the default fq_codel setup: flows 1024, quantum 1514, no stab.
Add eight or more backlogged TSO flows sitting at a deficit around
-64000 after a 64KB packet, plus one flow sending MTU sized packets.
Each time the list rotates, this happens:

  - the MTU flow at the head is refilled to > 0 and moved to the tail
  - the eighth refill starts a scan over all the TSO flows that stops
    at the MTU flow
  - the refill loop then visits those TSO flows again before it
    reaches the MTU flow

That roughly doubles the flow visits and flow struct cache misses
compared to the current loop. It runs under the qdisc root lock with
BH disabled, in the normal dequeue_skb() path. It repeats for the ~42
rounds the TSO flows need.

next_skip = refills + scanned does not help here. Both refills and
next_skip are locals that are reset on every call, so the backoff is
lost when __fq_codel_dequeue() returns. The next dequeue pays for the
same futile scan again.

The counter also advances while head is new_flows, because ++refills
is evaluated before the head == &q->old_flows test. If seven or more
exhausted new flows get refilled and moved to old_flows, the first
deficit <= 0 flow seen on old_flows triggers a scan right away. That
scan walks old_flows up to the flows just moved from new_flows, which
often already have a positive deficit.

Would it work to count only refills taken from old_flows, and to skip
the scan for the rest of the call once a refill has left a non-empty
flow with a positive deficit at the tail? Or is there another cheap
way to know the scan cannot help before starting it?

[Severity: High]

Is the work in a single __fq_codel_dequeue() call still bounded once CoDel
starts dropping packets?

fq_codel_skip_rounds() computes add from the non-empty flow with the
highest deficit. Only that flow's round class becomes positive. Every flow
ahead of it in old_flows stays <= 0, so each one still goes through the
one-quantum refill and list_move_tail() above. With
next_skip = refills + scanned, the next skip is only allowed after about n
more refills.

If codel_dequeue() then drops the packets of the flow that got credit, it
returns NULL. The existing !skb path in __fq_codel_dequeue() then jumps
back to begin within the same call:

	if (!skb) {
		/* force a pass through old_flows to prevent starvation */
		if ((head == &q->new_flows) && !list_empty(&q->old_flows))
			list_move_tail(&flow->flowchain, &q->old_flows);
		else
			list_del_init(&flow->flowchain);
		goto begin;
	}

The rotation gave the rotated flows one more quantum, so the next round
class is now positive at the tail, and the cycle repeats:

  fq_codel_skip_rounds() scan
  about n one-quantum refills + list_move_tail()
  codel_dequeue() drops the head class and returns NULL
  list_del_init(), goto begin

This can happen once per distinct round class, up to about
QDISC_PKT_LEN_MAX / quantum = 4096 classes, all inside one ->dequeue().

Here is one possible setup, reachable with unshare -Urn:

  - a root tbf with a stab that maps packet sizes to distinct inflated
    lengths
  - a child fq_codel with flows 65536, quantum 256, and target and interval
    set to 0 (fq_codel_change() has no lower bound on TCA_FQ_CODEL_TARGET
    or TCA_FQ_CODEL_INTERVAL)
  - two non-ECT packets per flow

The first packet of each flow is served from new_flows. That sets
cvars.first_above_time and leaves the flow on old_flows with a deficit of
256 - len. On the flow's next visit, the second packet takes the drop
branch in codel_dequeue().

Would the total cost then stay around K * n list operations? That is
about the same as the unpatched loop, or more once the scan passes are
counted, and it runs under the qdisc root lock with BH disabled.

Scaling from the 72.7 ms figure in the commit message, n = 65536 with
about 4096 classes would take hundreds of milliseconds per call.

The reproducer in the commit message sets target and interval to 100s so
the AQM never drops, so it would not exercise this path.

Would it work to compute the skip so the head flow itself gets credit, or
to cap the refills, drops or detaches per dequeue call?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
