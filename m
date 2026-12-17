Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=IX2IC+n9YkVqJPrlAMePgPlgsifAhB5ongSkPQtZspbmQAsNON7qC6P0O4OlrAGjyd58
	 s8/eTR3sEs1zilUWAeTiWZ3SlXLuFUB/AiuzslH5S3T5YBPTOHeGTYtBQK/X0JVCoLSSw
	 1gjAu3elslxIeYOx9lXJkg+17tIk7t6GkfQ9Szm5DYlyam5XzZjA+YQqYa61iDdoG0PWN
	 9m4gXEOb4vpT+u91a/5+Q8Bl8eSzN+ZPF5L8uvsJa382Lu02FL226yeFF58P+WRIgBfrj
	 YFemvu254g3L0diroK9okBncLYNuJmgZ8E0I43OUKlc1NzeEOciZcyvVREYVwVB2+1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=L98CDI2Q0poOaNc0EhEPYx47knTqzklG8Q7PvS2Cg/A=;
	b=PhcoEaSv1ul4ZK7NvBdjXBYPOOMi1FyEBMZjecfId4yQ/C04dMRTDdansrBSb1kqtMrD
	 gPhxqsl3udN4YDmuWnqgXQnTjOxoD8Hq4eWSd33GFVNl+RKvT8j00ILOqGdMlwRuvn9ZI
	 tgmHx7XQVK+vZ5RfMMrW5mOSG1zwyJol5zPjWJZXJVnm7pVjOtiKrjFkoiYMNUx3Q+xev
	 ShpsDenH5CWT7xMr9AaruARfFRngA7ObeAPqh8zo3RssWnfzTCz22S1fIbxM8YtODdmGZ
	 HK2NrdEofFmiQPMFXcEefDmNvSeC4oek7uHyG+aiMZg6Fquz1OrjR4bSFayV3pYzwOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjLLO3AS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F29606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjLLO3AS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E5F1F000E7;
	Thu, 17 Dec 2026 16:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523270;
	bh=L98CDI2Q0poOaNc0EhEPYx47knTqzklG8Q7PvS2Cg/A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MjLLO3ASWPA9K02Oe5IAYws7+eDE692BBSzKD9IYdZkDK/RYFM21fNE9VYcjcKHfM
	 FqudUgxlZO0njNQ+W3Z3f6Fh6Cd9/sSz24EKAHhqpXrz3XCtPmfKT+Go72F86pZ5Fr
	 ZWQhNj5nao5l+OHycYFfvGkC5d5xDmMh5j9/zRmz1PQOsI++GKU7FZIzxKqEM6enAw
	 QDOgo3F69l5ZbTWwPVnjOsa6fEJw6mQTgoE381/OKbcVZxmNBjVP6PSZEJGoWJ7G7r
	 ehLacJwFauB8RNYJqhD5T0p1J9tCpGvUA0o+Mv7ki66UruWQ8HDWALdoiTDV6kSFPi
	 mfnyRdxBsbHoA==
Subject: Re: [PATCH net-next v4 1/6] net/sched: fq: skip empty rounds in the
 deficit refill loop
From: netdev-bot+sashiko@kernel.org
To: victor@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, pabeni@redhat.com,
 horms@kernel.org, jhs@mojatatu.com, sashiko-bot@kernel.org
Date: Thu, 17 Dec 2026 16:01:09 +0000
Message-ID: <179752326962.3147.2137905408830304758@kernel.org>
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809-1@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809-1@mojatatu.com>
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

- [High] In fq_dequeue() (net/sched/sch_fq.c), the bulk pass does not
  bound the refill loop when flows that become eligible are throttled…
- [Medium] net/sched: fq_dequeue() triggers wasted O(N) scan after early
  positive refill
- [Low] The comment above FQ_SKIP_ROUNDS_THRESH in net/sched/sch_fq.c
  says it is the 'Number of one-quantum refills in fq_dequeue() before…

--

net/sched: fq: skip empty rounds in the deficit refill loop

The patch adds fq_skip_rounds(), which fq_dequeue() calls after a few
one-quantum refills of the head flow. It computes how many rounds are still
owed and adds that credit to every flow in old_flows in one pass. The cost
of the scans is capped by the number of refills done since the last scan.

Link: https://lore.kernel.org/netdev/179182028153.434549.4854377793269282267@kernel.org/
Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1@redhat.com/
Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/

> diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
> index a282812c192ee..27a2962e79df1 100644
> --- a/net/sched/sch_fq.c
> +++ b/net/sched/sch_fq.c
> @@ -732,12 +732,84 @@ static struct fq_flow_head *fq_pband_head_select(struct fq_perband_flows *pband)

[ ... ]

> +static bool fq_skip_rounds(const struct fq_sched_data *q,
> +			   const struct fq_perband_flows *pband,
> +			   unsigned int *scanned)
> +{

[ ... ]

> +	for (f = pband->old_flows.first; f; f = f->next) {
> +		n++;
> +		/* fq_flow_add_tail() would move f to another band. */
> +		if (f->band != q->band_nr)
> +			goto out;
> +		if (!f->qlen)
> +			continue;
> +		if (f->credit > 0)
> +			goto out;
> +		max_credit = max(max_credit, f->credit);
> +	}
> +
> +	/* All flows have the same quantum: the non-empty flow with the
> +	 * highest credit is the first one to get credit.
> +	 */
> +	if (max_credit != INT_MIN)
> +		add = DIV_ROUND_UP(1U - (u32)max_credit, quantum) * quantum;

[ ... ]

> +/* Number of one-quantum refills in fq_dequeue() before fq_skip_rounds()
> + * is tried.
> + */
> +#define FQ_SKIP_ROUNDS_THRESH  8

[Severity: Low]
This isn't a bug, but this comment and the commit message don't quite match
the code. The commit message says the bulk pass runs "once this dequeue call
has refilled the head flow FQ_SKIP_ROUNDS_THRESH times".

next_skip starts at FQ_SKIP_ROUNDS_THRESH, and fq_dequeue() uses a
pre-increment check:

    if (unlikely(++refills >= next_skip) &&
        head == &pband->old_flows) {

So only 7 one-quantum refills run. On the 8th visit to a flow with no
credit, fq_skip_rounds() is called instead of doing that refill.

Should the comment be reworded, or the check changed to match it?

[ ... ]

> @@ -782,6 +854,16 @@ static struct sk_buff *fq_dequeue(struct Qdisc *sch)
>  	f = head->first;
>  	retry = 0;
>  	if (f->credit <= 0) {
> +		if (unlikely(++refills >= next_skip) &&
> +		    head == &pband->old_flows) {
> +			unsigned int scanned;
> +			bool skipped = fq_skip_rounds(q, pband, &scanned);
> +
> +			/* Bound the cost of scans to the number of refills. */
> +			next_skip = refills + scanned;
> +			if (skipped)
> +				goto begin;
> +		}

[Severity: Medium]
Does this scan still run when it cannot succeed?

fq_dequeue() does not remember what the earlier refills in the same
call did. Take a band with N backlogged flows under default settings
(quantum 3028, no size table). N - 1 of them are bulk flows sending
64KB TSO packets, each needing about 21 rounds. The other is a flow
with 1500 byte packets whose credit is between -quantum and 0 when it
sits at the head of old_flows.

Refill 1 makes the small flow's credit positive, and
fq_flow_add_tail() moves it to the tail. Refills 2 to 7 rotate six
bulk flows behind it.

On refill 8, fq_skip_rounds() starts at the head and walks about
N - 6 flows before it reaches the small flow. There it sees a
non-empty flow with f->credit > 0 and bails out with changed ==
false. fq_dequeue() then does the same N - 7 one-quantum refills it
would have done without the scan.

So this call does roughly twice the work of the old loop and skips no
rounds. Each scanned flow also costs more than a refill. The refill
only touches the second cache line of struct fq_flow (credit, band,
next). The first loop in fq_skip_rounds() also reads f->qlen, which
sits at the end of the first cache line.

refills and next_skip are local to fq_dequeue(), so every call that
reaches 8 refills pays for the scan again. next_skip = refills +
scanned only limits repeats within one call.

This is an ordinary mixed workload and needs no special privileges.
It adds time under the qdisc lock with BH disabled. With N in the
thousands, that is hundreds of KB of extra cache lines per round.

Could fq_dequeue() remember that a refill in this call already gave a
flow credit > 0, and hold off the scan until that flow is back at the
head? An empty flow would also trigger that, but it is detached on its
next visit anyway. Or is there a cheaper check you would prefer here?

[Severity: High]
Can the long refill spin still happen when flows that become eligible get
throttled instead of served?

fq_skip_rounds() only adds enough credit to make the flows at the highest
non-empty credit level positive:

    add = DIV_ROUND_UP(1U - (u32)max_credit, quantum) * quantum;

Its first loop also stops early (goto out) at the first non-empty flow that
already has credit > 0. After a scan, next_skip = refills + scanned means
about L more one-quantum refills must run before the next scan, where L is
the length of old_flows.

If the head packet of a newly eligible flow is rate-delayed, fq_dequeue()
does not serve it. It throttles the flow and keeps looping in the same call:

    if (now + offload_horizon < time_next_packet) {
        head->first = f->next;
        f->time_next_packet = time_next_packet;
        fq_flow_set_throttled(q, f);
        goto begin;
    }

Suppose the deficits of the non-empty flows are spread densely over many
quantum levels. Then almost every round makes a few flows eligible, those
flows are throttled, and the rest get one quantum each.

In that case the bulk pass only skips the gaps between populated levels.
Later scans mostly stop early at a flow that was refilled but not yet
visited.

Wouldn't one fq_dequeue() call then still cost about O(L * K) refills,
where K is the number of deficit levels? That is about the same as before
the patch, plus the cost of the scans.

One possible trigger needs the same privileges as the reproducer in the
commit message:

  - root tbf with a stab that maps packet sizes to lengths spread from
    about 100 KiB to 1 MiB
  - child fq with quantum 256, and either maxrate set or
    SO_MAX_PACING_RATE on the sockets (above low_rate_threshold, so
    f->credit is not zeroed)
  - two packets in each of about 8192 flows, then release them

Each flow's first packet is served from new_flows. That leaves f->credit at
roughly -100K to -1M, and the rate block sets f->time_next_packet to
now + len (up to 1 second). The flow then moves to old_flows.

The next fq_dequeue() would then do about 8192 * 1850 (around 15M) refill
iterations before every flow is throttled and NULL is returned.

Could that hold the root qdisc lock with BH disabled for tens of
milliseconds? That would match or exceed the 11.2 ms the commit message
cites for the original problem.

The commit message says "while no flow of the old list can be served, a
round gives every flow one quantum ... so the rounds still owed can be
computed from the current head". In this case no flow is served during the
call, but the rounds still run one quantum at a time.

The later patches in the series don't appear to change net/sched/sch_fq.c,
so this case seems to stay open.

>  		f->credit += q->quantum;
>  		head->first = f->next;
>  		fq_flow_add_tail(q, f, OLD_FLOW);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
