Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=eWFT19fVgclrLi0jawwG/Aidx7DsVakJmAatf1MzSB5ZA//DVgs+BWU8hDl++5xUo62b
	 X3quyfKRXf7hc/atgBzeFRFqNdpeio7yfpze0FDpBj5CteMGzjXA73rwt9jc+r7mZnS1c
	 FMrXyR3VLdLscYGNATqbieRSbV9aBacOE8y7s6+Ib2Yfdp+m6piAT/tlmLRcjMqvre3gw
	 uXJB78F7gfISC691ReDJoKrXGM189fMB1UdOA6quT8mvg59W1JbwcfJh5885TRlQbyyEw
	 10r3fuY8a8tAOoooFzLLNMLHXt9axAbXwUNCWd3gxTp7C4yAaqfaeARUfXAIQ2ADHIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=phD0t7iVeQxMApOXrgGx9SXzzIgz98O0F5W3tCM+Vlw=;
	b=3wqZiHcftCVkpSCeTGkHda5wJHSbJfjrD9Ki9uy7CZzNG7ublhGSjf+H68AuGyto/n0t
	 XVjG7qV77ABrOdaiwLND9YaSl0BCgVLX+FwrWrQKrqEjlgxNziSJVY235xVmAOKoa+K6a
	 rJFu7lsRALAD/sX6WPR/WAPyVDKxc7T9GPE6O/I8V3rRVcAxlEUzvq+LoglK77qO33h71
	 HJu6Mj47QMUTXU5u/yJ3x44rhIcaEH0nweRZem0O6+RT/aGRBe9nA5sbbzCksrpILYeXQ
	 pwBsuZ8wZscdHNAmw7ONIBRjmyOkiCshGsKKHGTTa8oWujZeTEdsYImhhtvr9ME03EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k4EzZ/Lk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD2D606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4EzZ/Lk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF731F000D9;
	Thu, 17 Dec 2026 16:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523275;
	bh=phD0t7iVeQxMApOXrgGx9SXzzIgz98O0F5W3tCM+Vlw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k4EzZ/LkIo2Q9jjUXPNGAQTN03wBrI/Lydz0+mAiSlVV0f7aPv+2mg3wRyVvyOKVX
	 Ke3a1iU3ayCoXJ+mx966TSfPQm89LVRC4bww7OAJ+7hlLdb7wWIWoO2mrKStuNpUUc
	 1/3+Sg+hnG0nfDE9oYpWxu4ypqxT8g7rbUaO6nNEgV/ok8AH71s0f1EPujGHCa1/3Y
	 NQ3+aiOtWE69ggjc1SuxA7iLAuOpIU2Fd6uCWq8Z6K80dOffBRjVHpIy1pm9YFs2SH
	 umRw1Fwq26cM6NYt6zQXGkRMWMNqzwxsYf8VFuF6LqdYQnlo4CVgb0OCzIgr0Sc8w7
	 Dva5X3W2FCCug==
Subject: Re: [PATCH net-next v4 5/6] net/sched: sfq: skip empty rounds in the
 deficit refill loop
From: netdev-bot+sashiko@kernel.org
To: victor@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, pabeni@redhat.com,
 horms@kernel.org, jhs@mojatatu.com, sashiko-bot@kernel.org
Date: Thu, 17 Dec 2026 16:01:14 +0000
Message-ID: <179752327448.3147.15349224535728627597@kernel.org>
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809-5@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809-5@mojatatu.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/sched: sfq: sfq_dequeue() triggers futile O(N) scan after
  credit refill
- [Low] The commit message of "net/sched: sfq: skip empty rounds in the
  deficit refill loop" has no Fixes: tag (and no Cc: stable).
- [Low] The comment above SFQ_SKIP_ROUNDS_THRESH in net/sched/sch_sfq.c
  says it is the "Number of one-quantum refills in sfq_dequeue() before…

--

net/sched: sfq: skip empty rounds in the deficit refill loop

This patch bounds the cost of the deficit refill loop in sfq_dequeue().
After a threshold of one-quantum refills, the new sfq_skip_rounds()
works out how many empty rounds are still owed. It then adds them to every
slot in the ring in one pass.

Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1@redhat.com/
Link: https://lore.kernel.org/netdev/CA+NMeC_kwd5yihR3SSqb+Z8wX+NuobntbvpKtAyOwjZ1Xa4mVg@mail.gmail.com/
Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/

> This is a followup of commit 8f735d64382d ("net/sched: bound qdisc_pkt_len
> to prevent qdisc soft lockup") as reported by Sashiko.

[Severity: Low]
Should this have a Fixes: tag, and maybe Cc: stable?

The trailers include Reported-by, Closes, Link, Suggested-by and
Signed-off-by, but there is no Fixes: line.

Commit 8f735d64382d has Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2"). Its
1 MiB cap on qdisc_pkt_len bounds the refill loop for a single flow. It
does not bound a full SFQ round over all slots.

In sfq_dequeue(), the one-quantum refill path:

    q->tail = slot;
    WRITE_ONCE(slot->allot, slot->allot + q->quantum);
    goto next_slot;

can run about maxflows * (QDISC_PKT_LEN_MAX / quantum) times in one
dequeue. That is roughly 65408 * 4096 iterations, all under the qdisc lock
with BH disabled.

sfq_change() allows a quantum as low as 256 and up to SFQ_MAX_FLOWS flows.
The reproducer in the commit message only needs CAP_NET_ADMIN inside a user
namespace.

Without a Fixes: tag, stable trees that take 8f735d64382d may not take this
follow-up. The sfq soft lockup would then still be reachable there.

The other qdisc patches in the series (fq, fq_codel, fq_pie, drr) don't
have the tag either.

> diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
> index 8bbcfc9e85d94..2514930e4362f 100644
> --- a/net/sched/sch_sfq.c
> +++ b/net/sched/sch_sfq.c
> @@ -475,13 +475,70 @@ sfq_enqueue(struct sk_buff *skb, struct Qdisc *sch, struct sk_buff **to_free)

[ ... ]

> +/* Number of one-quantum refills in sfq_dequeue() before sfq_skip_rounds()
> + * is tried.
> + */
> +#define SFQ_SKIP_ROUNDS_THRESH  8
> +
>  static struct sk_buff *
>  sfq_dequeue(struct Qdisc *sch)
>  {
> +	unsigned int next_skip = SFQ_SKIP_ROUNDS_THRESH;
>  	struct sfq_sched_data *q = qdisc_priv(sch);
> +	unsigned int refills = 0;
> +	struct sfq_slot *slot;
>  	struct sk_buff *skb;
>  	sfq_index a, next_a;
> -	struct sfq_slot *slot;

[ ... ]

> @@ -491,6 +548,15 @@ sfq_dequeue(struct Qdisc *sch)
>  	a = q->tail->next;
>  	slot = &q->slots[a];
>  	if (slot->allot <= 0) {
> +		if (unlikely(++refills >= next_skip)) {
> +			unsigned int scanned;
> +			bool skipped = sfq_skip_rounds(q, &scanned);
> +
> +			/* Bound the cost of scans to the number of refills. */
> +			next_skip = refills + scanned;
> +			if (skipped)
> +				goto next_slot;
> +		}
>  		q->tail = slot;
>  		WRITE_ONCE(slot->allot, slot->allot + q->quantum);
>  		goto next_slot;

[Severity: Medium]
Can sfq_skip_rounds() get called here after it can no longer succeed?

sfq_skip_rounds() returns false as soon as it finds any slot in the
ring with allot > 0. Each one-quantum refill in sfq_dequeue() also
moves q->tail to the refilled slot. If that refill made slot->allot
positive, the servable slot now sits at the far end of the ring from
q->tail->next.

Nothing else touches the allots while the dequeue runs. So every later
sfq_skip_rounds() call in the same dequeue has to walk all of the
remaining unfunded slots and then bail out on that slot.

This doesn't need a stab. Take the default quantum of 1514, more than
8 backlogged flows, and packets between quantum and 2 * quantum, for
example 2-MSS GSO packets around 3000 bytes. At a round boundary, say
s_{N-1} is at the head needing two refills and s_0..s_{N-2} each need
one:

  - iteration 1 refills s_{N-1}, which is still negative
  - iterations 2..7 refill s_0..s_5, which go positive
  - on the 8th visit sfq_skip_rounds() starts at s_6, scans about
    N - 5 slots, hits s_0 and returns false
  - sfq_dequeue() then visits s_6..s_{N-1} a second time to refill
    them before serving s_0

That takes the round-boundary dequeue from about N + 1 slot visits to
about 2N - 4, all under the qdisc lock with BH disabled. With up to
65408 flows the slots array is several MiB, so the extra pass is
mostly cache misses.

The next_skip = refills + scanned bound keeps the cost amortized. But
this is still a pass that can never pay off, and it hits ordinary
traffic, not only the inflated-stab case the patch is aimed at.

Would it make sense to stop trying once a refill makes the slot
positive, for example by setting next_skip to UINT_MAX at that point?
In the reproducer from the commit message no refill goes positive
before the bulk add, so the skip would still trigger there.

[Severity: Low]
This isn't a bug, but is the comment above SFQ_SKIP_ROUNDS_THRESH off by
one?

The comment says:

    Number of one-quantum refills in sfq_dequeue() before sfq_skip_rounds()
    is tried.

refills starts at 0 and next_skip starts at 8. The increment happens before
the refill.

Visits 1 through 7 each add a quantum. On the 8th visit, ++refills == 8, so
sfq_skip_rounds() is called before an 8th refill happens. That means only 7
one-quantum refills come before the first scan.

There is a similar mismatch when sfq_skip_rounds() returns true. The code
jumps to next_slot without adding a quantum, but refills has already been
incremented.

So the "Bound the cost of scans to the number of refills" comment really
counts visits to an unfunded head slot, not quanta added.

The amortized bound still holds when counted that way. Could the comments
or the counter name be adjusted to match?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
