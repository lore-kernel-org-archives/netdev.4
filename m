Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068245;
	b=qzJcSEv0mwpYbPlDCGq160JapasTzufer9g8O/AZN+ojz3FmDIPgrb414xLe9kpqmFG1
	 MJHabYVY8U294Gf+gqHwOTnsjfoCjPP11+1lmzCNwvCUY75n1Um+slOV/14Ukv2IceMLI
	 iwv289VqO3cpH9AflLhVpZ1dGF8jlG+ZRb5MRxdI8zWVZxMRRrQ/WMMsN+WMjvP4oOwED
	 QrDG4g66wUyZSLdaDOVRo086OYWFMmFajO4QSGA3vqcyoTtEYh3W+oFOAyKha1uBNYhL/
	 qB6QxhfJX2M4Y1mVUq4hNBj5WWj9BuooYa19Q3cwzkmcTqVzEp9bCplsRUfdcaHgN0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QLRZRj9qrpg2zBsllVsmo1aClQS5aLEHgI9wiierlFo=;
	b=uvTX97DVTlhup9sOe/o52oAOTvSGbzK1b9yhIxkMMzpzbkLBpCfu/8Q1hzeYkQYVoERj
	 FkpQVgAtVdt1RtAsTR/2Vv9ataGsXPWDkT3iKSFtM0joL5XPXZ+es+evTB9xucZSG8aYS
	 OclkfFm2GhNV3H3blgJS0as1g6s0ZBNAvGbgb+79iRlkpD9KQSeErr5smFEie6IRK182c
	 vhWe2eFy9fywipaPnMu2boRiGFwq7KfB8QozxClWYSTLvhGG6OImsRtgVIQ3pubRdGYA5
	 x+fCiCOz+f/FwGImnKfk+MaywdN03hhj9wy7CbgtP8Vhgfy9ltjqP3dY/HSjHSOgnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SJXQGM0H;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48531606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48531606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SJXQGM0H
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d03109f4cso3748695eec.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798068244; x=1798673044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLRZRj9qrpg2zBsllVsmo1aClQS5aLEHgI9wiierlFo=;
        b=SJXQGM0HzWeoRu1uiB1nKwXt9x9gPvSWc1LscFEeVsq3JizNGwOOSI/V/EH4JUWxGP
         Gq4qBNIJ0WTqPQILRS5V20AxbM5Bu0kumLmgg55nUr3uQW0elCVLYyIivQYTiXUyFr6s
         eJOIAOn2g0BReQf0a22MQw7YOOm7aZ0V27IWM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068244; x=1798673044;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLRZRj9qrpg2zBsllVsmo1aClQS5aLEHgI9wiierlFo=;
        b=s6yxuXSycwJY4i1zYKG3SMJmhsHkb/0fk50k2lU2Hc7Y4UjWOobSfM4x/cvScIq6Kw
         KWgOnAW0de8mTi5SnmE60v+gQ8D4H4Nhh8ZA/HhCC4YhJS5anzL8k7KzUK9Qr12se7Ez
         uHkIBKYZ85+toliJGJeczid/n94NeWqyGdVYvOzKzNQ9dzz3cyHQq+pAJf7mbHfVaBsX
         ASkIB9cc7WgnA/jSl8O4Urew51uWNr2dAJT5xzBNeansgntLcFpYdkdXOVH6ueX0QbxT
         84+h6C8akPpK3fMq6EhdSWHDAsbgTSW9uMxLKcF5d/cL1Ze08VYFkvoRkPSggcBwGmJo
         HPtw==
X-Forwarded-Encrypted: i=1; AL+hErF/iWdKTB9I53SHG18VRSf3JpVa1mBherNeon8qJqYXW78EMK5vxM1vtG+KBqKehWRdNrlSgrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVe4WKPqgmUDoy/FfgdUzWE9jmO/JO4OOQyV+2TiUJLyoqI+wC
	tLrC78sLYTgtlJM7dHKiwpQzQQku+MVnu3wGeB1XAiw7h5FCdjCgMKpxu/wqh4/JPw==
X-Gm-Gg: AZFdTZdV2BE8+iRwPws0PU5GDWR8PbM6w/P3gZ57GtMAyIKE08ZQqIoQsxCr7f3x1TD
	QErSshPiFehPyyKHUnHLTat/eRzZebP1t5KIb3/NOXJ7cQBRak8dmN0PUyYSFxFGMR9IPkZUUGo
	Uq3ydM863unz9ZvBNjSapPR1W3W/mjEVPESPpsafhQ+eYy6edi9vK9bMjY0fkR6l4bIk/MV7Zf5
	BvSmD8CWsKejIfiTEDcwKOR3BrVHkRR9pkf9/1Ksl/1hnOJ/yBYzGN9U07dLcLo9IewobWeEO0w
	9Ce3LlRjMpx5+3vI/Tmuuf9UWZjld/fn1vnOOpgdnE3aSh19cCRXmLSBX5eAJOa6DcREJHMdPSL
	A4rwTGsBhK7uUNzla55LDU3nG7GLRi2LYMxHM+6qnHt6xyQxDHHK0bYhZMUJfi6kZcXrEBaTfQL
	G1frlYn6NJLqllvB7oYn0wT2TOn8QD/By8GrzZTUX7rTDk4YfKcEf7XDntZp3yO/Xd18LfAOzQB
	MHRzRnhU7dZ/oQ+0HLnSXxJ8wRakfUEkyE86imSfCDzr3QBb3H6DUkF+F1ac3DjNKELnNAUx1LO
	Pj7JG8BNL5tVmxXby2fRzCR//NbphWKd6luhAYTYw0IAn9kqSxhqqSxsiAaO
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr9231465eec.30.1798068244273;
        Wed, 23 Dec 2026 15:24:04 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm45142623eec.27.2026.12.23.15.24.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 15:24:03 -0800 (PST)
Message-ID: <94da4943-d87a-4170-99a4-3d25a5a79da8@mojatatu.com>
Date: Wed, 23 Dec 2026 20:23:59 -0300
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/sched: sch_qfq: handle reentrant qlen_notify in
 qfq_dequeue()
To: pikaball <pikaball@foxmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
References: <tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com>
Content-Language: en-US
From: Victor Nogueira <victor@mojatatu.com>
In-Reply-To: <tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 10:17, pikaball wrote:
> qfq_dequeue() caches q->in_serv_agg in a local pointer before calling
> qfq_peek_skb(), which invokes the active child qdisc's ->peek()
> callback. A child qdisc may drop its last queued packet during ->peek()
> (for instance sch_netem feeding a zero-limit child qdisc) and call
> qdisc_tree_reduce_backlog(), synchronously re-entering
> qfq_qlen_notify() -> qfq_deactivate_class() -> qfq_deactivate_agg().
> 
> When that occurs for the last active class of the current in-service
> aggregate, qfq_deactivate_agg() already charges it and selects a new
> q->in_serv_agg via qfq_choose_next_agg(), unlinking that newly chosen
> aggregate from its group slot with hlist_del() (setting pprev to
> LIST_POISON2) and advancing grp->S.
> 
> Once qfq_peek_skb() returns NULL (len == 0), qfq_dequeue() continues
> with its stale local in_serv_agg pointer and invokes
> qfq_choose_next_agg() a second time:
> 
> 1. If another aggregate is eligible, the second qfq_choose_next_agg()
>     overwrites q->in_serv_agg and strands the previously chosen
>     aggregate: it still holds active queued packets, is no longer
>     q->in_serv_agg, and has already been unlinked with LIST_POISON1/2.
>     Subsequent class deletion, qdisc reset, or netns teardown enters
>     qfq_slot_remove() and faults in hlist_del() on LIST_POISON2:
> 
>    [    5.827915] Oops: general protection fault, probably for non-canonical address 0xfbd59c0000000024: 0000 [#1] PREEMPT SMP KASAN NOPTI
>    [    5.830230] KASAN: maybe wild-memory-access in range [0xdead000000000120-0xdead000000000127]
>    [    5.832782] RIP: 0010:qfq_deactivate_agg+0x1a3/0xc40
>    [    5.842289]  <TASK>
>    [    5.842538]  qfq_qlen_notify+0x1b8/0x260
>    [    5.843489]  qdisc_tree_reduce_backlog+0x13f/0x440
>    [    5.844013]  qfq_delete_class+0x24a/0x530
>    [    5.845912]  tc_ctl_tclass+0xf5e/0x1230
>    [    5.851647]  rtnetlink_rcv_msg+0x37a/0xab0
> 
> 2. If no further aggregate is eligible on the second call,
>     qfq_choose_next_agg() returns NULL and qfq_peek_skb(NULL, ...)
>     dereferences a NULL pointer.
> 
> Reload q->in_serv_agg and retry whenever q->in_serv_agg changes or the
> peeked class becomes inactive across qfq_peek_skb() (bounded because
> each deactivation removes an active class and reduces sch->q.qlen), and
> return NULL when qfq_choose_next_agg() finds no eligible aggregate.
> 
> Discovered by an AI code review agent and reproduced in QEMU (KASAN) on
> an unmodified kernel without error injection: attach a root qfq qdisc
> with two classes on lo, place sch_netem (delay) feeding a zero-limit
> child pfifo under the first class and a normal pfifo under the second,
> enqueue one packet into each class, let the delayed packet expire on
> peek, and delete the second class.
> 
> Before this patch, deleting the second class faults on LIST_POISON2 in
> qfq_deactivate_agg(). Tested against the reproducer in QEMU after this
> patch, confirming clean packet delivery from the second class and clean
> class deletion and qdisc teardown; tc-testing selftests were not run.
> 
> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR cost")
> Cc: stable@vger.kernel.org
> Signed-off-by: pikaball <pikaball@foxmail.com>
> [...]
>   net/sched/sch_qfq.c | 19 +++++++++++++++----
>   1 file changed, 15 insertions(+), 4 deletions(-)
> 
> diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
> index 3e2b40b..bdade13 100644
> --- a/net/sched/sch_qfq.c
> +++ b/net/sched/sch_qfq.c
> [...]
> @@ -1151,7 +1158,11 @@ static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
>   		 * choose the new aggregate to serve.
>   		 */
>   		in_serv_agg = q->in_serv_agg = qfq_choose_next_agg(q);
> +		if (!in_serv_agg)
> +			return NULL;

Nit: can you add a DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) before the return?
Hitting it with packets still queued means a child notified that it was
empty while still holding packets, which means qfq will stall until that
class gets another enqueue.

Also please add a tdc test for this one.

cheers,
Victor
