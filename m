Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=AeNskRDPrFCm7CndOZigUxdraMy6zqeB40hUgy3xLT8KMZ2aAJBr7bbV6vZT6d9Rigzd
	 IcDLnLFpnMIpFBXHf+FR1OJQBPn3es/I8KZQLTXJF5FsiDO1oaaSYWPFfJF/BkZPhxe5Q
	 uZqcCuBAT6c1Hd5A5P1JGoV0IN8KuaKW8sig7iX1d84mE5BU4RJsjCn22j386Fk44hjbI
	 8D3Zd+qTiq8Ndmra03cU3tFzGv9EEeFF7dpjE8g7inCs7jKtbXRGAzsNivwDZSKdpgO1N
	 Ygr1Ekk0afxCdWEQAgAEGwo7HIgmqLOEwIUB+m8DHMXOcpRwfGFCcfH6U4i9Xez3KHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aRIrqPUXjc83iNUKSYywr6EHl0ytmPqv5yMgBJW2taE=;
	b=tM86sZauaWKRpf1cBny5B6RxLDxnOfdKrmSHqBQYtvCSHJ4yOa7Sq6FmII42N5B3MWq2
	 dd7zvyQTnqALR6c8wW/WZ3Ps+NdfxpFqhPr8XcONPfMtG0+xvk4GXOclpnAjjfZhrWnK5
	 U1SNvpJThACFSQRTGQu4sQRDPWrsrjBxSLihIZy1P0huvXqYS7fFTAIuK8zx73sGHne/m
	 YZHmQopx/NsYYloymZLP9pUDMzNZ4dqobt+35B/hU6b/Xh5k3TJA58A6p+MWLVnUtvfe3
	 DzohHdUPin7CiaKh3Ver+2ZG9iIj8iboc0rSqIkNsDn+jfsKHLLpfuxMGolusqt28iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/vB4oNJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD1F606A33E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/vB4oNJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C87A1F00AFB;
	Thu, 17 Dec 2026 16:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523276;
	bh=aRIrqPUXjc83iNUKSYywr6EHl0ytmPqv5yMgBJW2taE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a/vB4oNJ3XvQgtUzLmvqDuQxKY2wG/8mjcwY8kf6hDtn9GnGF/GEUgwMNz/RsbOVT
	 6gLbOYMY5MW2pAN+xedYQkqaHSoUDP/5R/hPs4FbZIN54jAnCfkLLMqehaDUkmLwXo
	 ILWxTFMyDIsCHQzruc3KVIOwQ3wSBAnfGI9r40OvoXqi/jqo13FzEltZiWI+if2oOd
	 PJom0kJJs4QuplqSdPyb8SBLq1bpFlRl1mNwsAu9ddtWg6UVkxoLj/wPwBJSWuX8ct
	 u2X+DCwEVllKCqZXhQ5Z743vHRx8Av2ozgv7toVoqNFwbWcmyxpO4v2NpJzAd4X8vd
	 6K1bNuMCDQ+Ug==
Subject: Re: [PATCH net-next v4 6/6] selftests: tc-testing: pin the DRR
 deficit refill semantics
From: netdev-bot+sashiko@kernel.org
To: victor@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, pabeni@redhat.com,
 horms@kernel.org, jhs@mojatatu.com, sashiko-bot@kernel.org
Date: Thu, 17 Dec 2026 16:01:15 +0000
Message-ID: <179752327560.3147.17271896306162067970@kernel.org>
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809-6@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809-6@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new tests do not cover the multi-class logic of
  drr_skip_rounds().
- [Medium] 6b1d's only assertion is `matchPattern: "deficit 0b"`, and an
  idle class also produces that output.
- [Low] The commit message describes 6b1d as "the same as 3f3e under a
  size table that inflates the packet to 1 MiB, so the refill takes 4096…
- [Low] 57a1 is named "DRR serves the class that fits its deficit first",
  but its expected stats for class 1:1 (bytes 0, packets 0, backlog…
- [Low] 57a1 passes only if the first backgrounded python3 sender
  (drr.json line 136) sends A1/B1 within roughly 0.5s of being launched.

--

selftests: tc-testing: pin the DRR deficit refill semantics

This adds three tc-testing cases to drr.json that check the DRR deficit
refill at a class quantum of 256. 3f3e and 57a1 use plain 1514- and
514-byte packets, and 6b1d uses a size table to inflate the packet to
1 MiB so that the refill takes thousands of rounds.

Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/

> diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
> index 2b61d8d79bde8..215baa86fdcfd 100644
> --- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
> +++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
> @@ -86,5 +86,114 @@

[ ... ]

> +    {
> +        "id": "57a1",
> +        "name": "DRR serves the class that fits its deficit first",

[ ... ]

> +            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1 &",
> +            "sleep 1",
> +            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1 &"
> +        ],
> +        "cmdUnderTest": "sleep 2.5",

[Severity: Low]
How much slack does this timing leave for the first sender?

The first python3 starts in the background at t0. Setup then runs
"sleep 1" and cmdUnderTest sleeps another 2.5s, so verifyCmd runs at
about t0+3.5s plus tdc overhead.

netem on 1:2 releases B1 at t0 + startup + 3s. Here startup is the time
ip netns exec and the python3 interpreter take to reach sendto().

If startup goes over about 0.5s, B1 is still inside netem when the stats
are read. Class 1:2 would then show bytes 0, packets 0, backlog 1028,
qlen 2 instead of the expected bytes 514, packets 1, backlog 514, qlen 1.

Could this become flaky under tdc.sh? It runs ./tdc.py -J"$(nproc)" and
puts nsPlugin tests in the parallel pool, so python3 may start slowly
under CPU contention, especially on debug or KASAN kernels.

> +        "expExitCode": "0",
> +        "verifyCmd": "$TC -j -s class show dev $DUMMY",
> +        "matchJSON": [
> +            {
> +                "class": "drr",
> +                "handle": "1:1",
> +                "root": true,
> +                "stats": {
> +                    "bytes": 0,
> +                    "packets": 0,
> +                    "backlog": 3028,
> +                    "qlen": 2
> +                }
> +            },

[Severity: Low]
Do these 1:1 stats check the ordering the test name describes, or the
head-of-line stall in drr_dequeue()?

Here is the trace from about t0+3s, with both deficits at 256. The two
classes alternate one-quantum refills. Class 1:2 reaches 768 >= 514 and
is served first, which leaves 1:1 at 1024.

Class 1:2 still holds B2, so it stays at the head of q->active. The next
dequeue then hits this without ever looking at 1:1:

net/sched/sch_drr.c:drr_dequeue() {
    ...
		skb = cl->qdisc->ops->peek(cl->qdisc);
		if (skb == NULL) {
			qdisc_warn_nonwc(__func__, cl->qdisc);
			goto out;
		}
    ...
}

Without that stall, 1:1 would be served about two refills later
(1024 -> 1280 -> 1536 >= 1514) and would show packets 1, bytes 1514. The
"serves the class that fits its deficit first" property would still
hold, but this matchJSON would fail.

The expectation also requires verifyCmd to run inside the 1s window
between the first and second netem releases.

Should the commit message say that 57a1 also pins the NULL-peek stop in
drr_dequeue()?

[ ... ]

> +    {
> +        "id": "6b1d",
> +        "name": "DRR bulk refill keeps the deficit of a stab-inflated packet",

[ ... ]

> +        "setup": [
> +            "$IP addr add 10.10.11.10/24 dev $DUMMY",
> +            "$TC qdisc add dev $DUMMY root handle 1: stab mtu 2048 tsize 0 overhead 1048576 drr",

[Severity: Low]
Is the commit message description of 6b1d accurate?

  "the same as 3f3e under a size table that inflates the packet to
  1 MiB, so the refill takes 4096 rounds; the deficit ends at 0"

With tsize 0, __qdisc_calculate_pkt_len() skips the table, so pkt_len is
1514 + 1048576 = 1050090. The clamp is what brings it to exactly 1 MiB:

net/sched/sch_api.c:__qdisc_calculate_pkt_len() {
    ...
	pkt_len = skb->len + stab->szopts.overhead;
	if (unlikely(!stab->szopts.tsize))
		goto out;
    ...
out:
    ...
	pkt_len = clamp_t(int, pkt_len, 1, QDISC_PKT_LEN_MAX);
    ...
}

Without commit 8f735d64382d ("net/sched: bound qdisc_pkt_len to prevent
qdisc soft lockup"), the class would need 4102 quanta (1050112). The
deficit would then end at 22, and 6b1d would fail on a kernel without
that commit.

The expected "deficit 0b" also holds only while QDISC_PKT_LEN_MAX
(1 << 20) is a multiple of 256.

Should the commit message mention that the test depends on the clamp?

A smaller point: from the initial deficit of 256, reaching 1048576 takes
4095 refills, not 4096 rounds.

> +            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 256",

[Severity: Medium]
Do any of the three cases exercise the multi-class logic in
drr_skip_rounds()?

drr_dequeue() calls drr_skip_rounds() only once ++refills >= next_skip,
and next_skip starts at DRR_SKIP_ROUNDS_THRESH (8).

3f3e needs 5 one-quantum refills (256 -> 1536 >= 1514). In 57a1, class
1:2 is served within 5 refills. Neither case reaches the bulk path.

6b1d is the only case that does, but q->active holds one class with
quantum 256. That means this min() only ever sees one candidate:

net/sched/sch_drr.c:drr_skip_rounds() {
    ...
		skb = cl->qdisc->ops->peek(cl->qdisc);
		if (!skb)
			goto out;
		pkt_len = qdisc_pkt_len(skb);
    ...
		rounds = min(rounds, DIV_ROUND_UP(pkt_len - cl->deficit,
						  READ_ONCE(cl->quantum)));
    ...
}

Per-class quanta are never mixed, and the "if (!skb) goto out" stop on
a non-head class cannot be reached.

An implementation that used the head class's rounds, max() instead of
min(), or the head's quantum for every class would still pass all three
tests.

That cross-class handling is the main design point of "net/sched: drr:
skip empty rounds in the deficit refill loop": "A class can have its own
quantum, so the scan derives the rounds for each class with one divide
and keeps the smallest".

The commit message says the tests exist "so a change to the refill loop
can't silently alter the result". Would a bulk-refill case with two or
more active classes of different quanta be needed to back that up?

> +            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 2s limit 10",
> +            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
> +            "ping -c 2 -s 1472 -i 1 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 &"
> +        ],
> +        "cmdUnderTest": "sleep 2.5",
> +        "expExitCode": "0",
> +        "verifyCmd": "$TC -s class show dev $DUMMY",
> +        "matchPattern": "deficit 0b",

[Severity: Medium]
Can this assertion tell a correct bulk refill apart from an empty class?

drr_dump_class_stats() reports the deficit only when the child has
packets queued:

net/sched/sch_drr.c:drr_dump_class_stats() {
    ...
	memset(&xstats, 0, sizeof(xstats));
	if (qlen)
		xstats.deficit = READ_ONCE(cl->deficit);
    ...
}

256 divides QDISC_PKT_LEN_MAX exactly, so the correct result is also 0.
"deficit 0b" would therefore also match in two other cases.

(a) The inflated packets never reached 1:1. This could come from a filter
mismatch, an enqueue drop, or a future change that drops oversized stab
packets instead of clamping them. Nobody would notice, because the ping
output goes to /dev/null.

(b) verifyCmd ran after the second ping had also been released and
dequeued, leaving qlen 0. This is more likely because tdc.sh runs
./tdc.py -J"$(nproc)" and nsPlugin tests run in the parallel pool.

3f3e and 57a1 don't have this weakness, but 6b1d is the only case that
reaches drr_skip_rounds().

Would either of these make the check meaningful?

- Assert qlen 1, packets 1 and bytes/backlog 1048576 with matchJSON.
- Use a quantum that does not divide 1 MiB. For example, 300 gives
  deficit 224 on both paths.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
