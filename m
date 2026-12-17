Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=wpKDiKV95fSbiaO95wiuw6vTANrI2eVOHuwqeqovcGH8EH4Wd8HHesSgaTrxc1FYwU98
	 fPiwB2UbqwTx7kyVf5z9kXWsjTk3GEDjcjp/560uX2kuD8FLjdB93BXdM26QWp8sjSvV1
	 DYGx8dD3bxFNTI33hnKpHMNLTgXKdsQxk1xZB/g9xERln8aCivS+bns/VbSbactinBD0M
	 owvhPi6+5UXfrO5NjX78cUoC8AfgWF4Sk9OAd4+EI449ZnBakAXjbje8EKbYqaAR1yUl5
	 ub83T+KMAS/qhaa80/i0YYeSoVdDXS9VN4+D7WzMHq4UcOd31MzrVvjM1c+32cRS4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yiZWT/SFlxevIIziNq4EHaGX9vRijfXHR2eNSGymTGk=;
	b=TA59QkoZPm68dhXGQPh9/6tJLLFX7DxWlnt8ERA9QoOlAwid2FDpjY9U7ZfanEKHybJG
	 qPAMIYv91rDM/Y6nhExxvsTpVEGQETvV7RDhz93zsY/3YwWLSA8WYdijkjVadyzsfCR7w
	 kXoATLxBPN1Wi/lQVD9+ju/VHEBZcBE/k9a+P9+/Uwq7yQ1A1kF1VCIA3jKWo/si6whN6
	 0iRFxojjlwonExYCxuyvEDYtZBwwBdoArzVNhWXJ/M0Cu+wExbDO3Nev991y8nN8+I4qy
	 FugLp4fob44mVz3nEnrzti6r/lhkZ3DCr9wzbiZZ1jNMrjSsOypHM17XAqWYXm5RNUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc0cpl4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9607C606A684
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc0cpl4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A42C1F00AEB;
	Thu, 17 Dec 2026 16:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523273;
	bh=yiZWT/SFlxevIIziNq4EHaGX9vRijfXHR2eNSGymTGk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Mc0cpl4NSfjI/VMrMrPxO9WL4Ygx1wZFnCsmOj38/t+RgMDUSfalVA+qDbCwqCRby
	 OJYoNCyAO5e5TR9HQuCcejk559/qYyl8sh8TJoh/+ISgs688SKwE6mVfPcwF4F8ufN
	 aopOmLe1XMr47eBnACzDIco2XC5ry9SRzdbUaTb6AL+dF2jBK2JlgZ13yUvUGT5aHQ
	 CfDG6n2n9PcQXCIu7Zvl27qP2vtEno9ZFH4RkMlEZGeTvWU1Tx1U313dbtz9tJh2Ld
	 2JC31XQq9RR2Wx97QG+Sovm4cygPMo90dtxG/pDp66Q6S8Ra87bz3GzStWJsejYoKI
	 h2kRTBeNeAYmw==
Subject: Re: [PATCH net-next v4 3/6] net/sched: fq_pie: skip empty rounds in
 the deficit refill loop
From: netdev-bot+sashiko@kernel.org
To: victor@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, pabeni@redhat.com,
 horms@kernel.org, jhs@mojatatu.com, sashiko-bot@kernel.org
Date: Thu, 17 Dec 2026 16:01:12 +0000
Message-ID: <179752327200.3147.737990592755677994@kernel.org>
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809-3@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809-3@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/sched: fq_pie: fq_pie_skip_rounds() runs after servable
  flow refill
- [Low] The patch is framed as a bug fix but has no Fixes: tag.

--

net/sched: fq_pie: skip empty rounds in the deficit refill loop

This patch adds fq_pie_skip_rounds(). It adds all the rounds still owed to
every flow on old_flows in one pass, instead of refilling the head flow one
quantum at a time. fq_pie_qdisc_dequeue() calls it after
FQ_PIE_SKIP_ROUNDS_THRESH refills. A dequeue then no longer spins for
milliseconds under the qdisc lock when a size table inflates packet lengths
far past the quantum.

Link: https://lore.kernel.org/netdev/179182028153.434549.4854377793269282267@kernel.org/
Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1@redhat.com/
Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/

> This is a followup of commit 8f735d64382d ("net/sched: bound qdisc_pkt_len
> to prevent qdisc soft lockup") as reported by Sashiko.

[ ... ]

> Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260819143213.57401-1-jhs@mojatatu.com

[Severity: Low]
Should this commit have a Fixes: tag?

The commit has Reported-by: and Closes: tags. The message also describes a
spin with BH disabled under the qdisc lock that can be triggered with
CAP_NET_ADMIN from unshare -Urn.

The one-quantum refill loop changed in fq_pie_qdisc_dequeue() dates from the
original fq_pie commit ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet
scheduler"):

net/sched/sch_fq_pie.c:fq_pie_qdisc_dequeue() {
    ...
	if (flow->deficit <= 0) {
		flow->deficit += q->quantum;
		list_move_tail(&flow->flowchain, &q->old_flows);
		goto begin;
	}
    ...
}

This patch follows up 8f735d64382d, which has Fixes: 1da177e4c3f4
("Linux-2.6.12-rc2"), so 8f735d64382d will reach stable trees.

Without a tag such as Fixes: ec97ecf1ebe4, stable trees could pick up
8f735d64382d but not this patch. Those trees would keep the multi-millisecond
spin in fq_pie.

The other patches in the series have no Fixes: tag either. Leaving it out may
be deliberate if the series is aimed at net-next, but the commit message does
not say so.

[ ... ]

> diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
> --- a/net/sched/sch_fq_pie.c
> +++ b/net/sched/sch_fq_pie.c
> @@ -254,6 +322,16 @@ static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
>  	flow = list_first_entry(head, struct fq_pie_flow, flowchain);
>  	/* Flow has exhausted all its credits */
>  	if (flow->deficit <= 0) {
> +		if (unlikely(++refills >= next_skip) &&
> +		    head == &q->old_flows) {
> +			unsigned int scanned;
> +			bool skipped = fq_pie_skip_rounds(q, &scanned);
> +
> +			/* Bound the cost of scans to the number of refills. */
> +			next_skip = refills + scanned;
> +			if (skipped)
> +				goto begin;
> +		}
>  		flow->deficit += q->quantum;
>  		list_move_tail(&flow->flowchain, &q->old_flows);
>  		goto begin;

[Severity: Medium]
Can fq_pie_skip_rounds() be called here when it is already certain
to fail?

Take a non-empty flow at the head of old_flows whose deficit is only
slightly negative, between -quantum and zero. The first refill in
fq_pie_qdisc_dequeue() brings it above zero, and list_move_tail()
puts it at the end of old_flows. Because we hold the qdisc lock,
nothing can dequeue from that flow or lower its deficit before the
loop comes back to it.

Now suppose at least FQ_PIE_SKIP_ROUNDS_THRESH deeply negative flows
follow it. refills then reaches next_skip a few iterations later.
fq_pie_skip_rounds() walks almost all of old_flows, up to
flows_cnt - 7 entries, before it reaches that servable flow. It then
hits flow->deficit > 0 and returns false. After that, the main loop
refills the same flows one at a time anyway.

This does not need an unusual setup. A mixed-size workload is
enough, for example:

- a flow sending MTU-sized packets or ACKs at the default quantum,
  next to a handful of GSO flows, or
- small flows next to stab-inflated ones.

Once its packet is sent, the servable flow is back at or below zero
at the head of old_flows. The same failed scan then repeats on every
dequeue for as long as the big flows stay negative.

next_skip = refills + scanned limits this to one failed scan per
call, so it is not quadratic. Still, it roughly doubles the list
walk under the qdisc lock with BH disabled, compared to the code
before this patch. With flows 65536, that walk spans a large flow
array.

Would it make sense to stop trying fq_pie_skip_rounds() for the rest
of the dequeue call once a refill leaves the flow with both credit
and a packet? For example, next_skip could be set to UINT_MAX right
after the refill when flow->deficit > 0 and flow->head is set. The
same case applies when the refilled flow came from new_flows, since
it also lands at the tail of old_flows.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
