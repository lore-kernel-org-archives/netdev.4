Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699944;
	b=DxT35xbzrjIaqm4KZcx68gscZqqqO2eYsdefwSZabsVAf+B5TMxPmbUi5Eapmv/FLy/T
	 9Ptw2AO2YlWICPbDQU6rQBGVl6gd0qxvWkURRzjn3wEFVXw1EJ5nB5i7XbKB/NMJqiRXN
	 sKl2z1JjJsUe9Ow/YFLBOikUgM3wESEXOiOJeNm9p/q0i3YPBO2eH0CkP9q7ERM739zB8
	 Ae9usiMKdEJmIz2TIgLY3E9MDXY6tZUQe+hldCBgm69dF8qTps4wFe5cuo4p31Ltx2uqc
	 ztGbcBLhtO7KfIq2GA1l2qxAtQimQR9qXORUulbvOv54Bb8LHbkCrEZqIIvMI3dL+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699944;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=uiQvQwMi/UQCxMzYXKqEgIaeVpkNfOoAFwzVvgBZH7o=;
	b=heQwcHZmFQCAOyN5ofhmxqwFfikOt5+b3zMmeMFAmCIp/4r0hdKbc1218I5VDe4/R6L3
	 O6dcjPKTkdHFs2kpWET68pPD97rZufFxFeKuypkT1Q0/Ej5n7bERXVqfk0QOJJSByMcX1
	 fQ4R2HFwKgJciV/XRHzF5FCjrT7CvvUsXeGe0bo2Kh6PulVpe9FAEAVmD94KOqt+RXNK1
	 /bWzVw6Ho1NMKo2Xo590pI635QtBTTCT68TPH9dU2xy+OVQIvGYQWf7Js4pkOWjq8qf3t
	 dYKoUYOPVelaYx8xdIvLWPDjgDcX0nrwrNzQ8Z/8QbUBpuDHWX4A3NVtBI55dEP+1PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=pSIk27Vi;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AB5606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AB5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=pSIk27Vi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797699941; bh=7eRmWyC9h40GpVHJUVLvf/wl8kJ8tefW3oJnugcQmL0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=pSIk27ViOKwQJCNXFO1dE68avfZmuf2nkfXaZY2KAdAYg16pJmAbJCLhX0kbzBZuF
	 +Xzdj8jJFLY6+Oo74TW3tvbcSDIL8WojEougCVZJXPww11Csz7XGkrXVdzA9LUTXqM
	 zudkfURmwFUIpvMERICSYnAz0BybTWJZzJnqg4f5mbp8GK3vRd7T29tay5h3ox3oZd
	 qqfydE1PvnNgc16nRPKRaZYAQLui3KCNbBGlnlE4m0/ESwppW341JNPUGseNZf8qvq
	 ixqa3cbCbEJYywvx6LE2ZEnfTujsKzvtyKRKn7m8XtMcchLveWjuNUg8eFY4o1aJje
	 GmigqfWmL2Q5Q==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, Jonas =?utf-8?Q?K?=
 =?utf-8?Q?=C3=B6ppeler?=
 <j.koeppeler@tu-berlin.de>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri
 Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Victor Nogueira <victor@mojatatu.com>
Subject: Re: [PATCH net-next v4 1/4] net/sched: sch_cake: annotate the reads
 of the shared cake_mq config
In-Reply-To: <20261218195718.2840290-2-julius@bairaktaris.de>
References: <20261218195718.2840290-1-julius@bairaktaris.de>
 <20261218195718.2840290-2-julius@bairaktaris.de>
Date: Sat, 19 Dec 2026 18:05:40 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <871p7dciaj.fsf@toke.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Julius Bairaktaris <julius@bairaktaris.de> writes:

> cake_mq_change() updates the configuration that all cake_mq sub-qdiscs
> share by calling cake_config_change(), which holds only RTNL. Its stores
> are WRITE_ONCE(), but each sub-qdisc reads the same fields in its enqueue
> and dequeue path under its own qdisc lock with plain loads: the flow and
> diffserv modes, the rate flags, the overhead, MPU and ATM settings, the
> ACK filter mode, the fwmark mask and shift, and target and interval when
> the shared rate is split again between the sub-qdiscs. These loads race
> with the stores, and a function that reads a field more than once can
> see both the old and the new value for the same packet.

Please trim the LLM word salad. This could be simply: "cake_mq_change()
updates the qdisc config under the RTNL, while sub-qdiscs read the
configuration under its own qdisc lock. This is racy, and a function
that reads a field more than once can see both the old and the new value
for the same packet."

> When the overhead changes, cake_mq_change() also resets the length
> statistics of each sub-qdisc before it takes that sub-qdisc's lock,
> while cake_calc_overhead() updates them under the lock.

That seems like a separate issue; please split this into its own patch.

> A plain cake qdisc commits its configuration and resets the statistics
> under the qdisc lock, so only cake_mq is affected.
>
> Read the shared fields with READ_ONCE(), and read a field once into a
> local where a function uses it more than once. Reset the length
> statistics inside the sch_tree_lock() section that cake_mq_change()
> already takes for each sub-qdisc; the stores stay WRITE_ONCE() for the
> lockless stats dump.
>
> The race goes back to commit 87826c01837c ("net/sched: sch_cake: Share
> config across cake_mq sub-qdiscs").

That should be a Fixes tag, then.

> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> New in v4. Sashiko's review of v3 1/3 pointed at the new reads in the
> slack calculation; the same race exists for every datapath reader of the
> shared configuration. Under QEMU (KVM, veth with 4 queues, cake_mq,
> 8 iperf3 streams, about 2100-2700 "tc qdisc change" calls on the cake_mq
> root in 60 s, KCSAN), the kernel reported 18-20 races between
> cake_config_change() and the datapath per run without this patch, plus
> the statistics reset, and none naming sch_cake with it (3 runs each).
>
>  net/sched/sch_cake.c | 136 +++++++++++++++++++++++++------------------
>  1 file changed, 79 insertions(+), 57 deletions(-)
>
> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index af8d820053962..6421aa0a10767 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c
> @@ -1220,7 +1220,8 @@ static bool cake_tcph_may_drop(const struct tcphdr *tcph,
>  static struct sk_buff *cake_ack_filter(struct cake_sched_data *q,
>  				       struct cake_flow *flow)
>  {
> -	bool aggressive = q->config->ack_filter == CAKE_ACK_AGGRESSIVE;
> +	bool aggressive = READ_ONCE(q->config->ack_filter) ==
> +			  CAKE_ACK_AGGRESSIVE;

This should is logically the same value as the one that guards the call
to cake_ack_filter in cake_enqueue(), so it should be passed in instead
of re-read.

There are a fer more of these below:

[...]

> @@ -1607,7 +1611,7 @@ static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
>  	WRITE_ONCE(flow->dropped, flow->dropped + 1);
>  	WRITE_ONCE(b->tin_dropped, b->tin_dropped + 1);
>  
> -	if (q->config->rate_flags & CAKE_FLAG_INGRESS)
> +	if (READ_ONCE(q->config->rate_flags) & CAKE_FLAG_INGRESS)

This is logically part of cake_enqueue(), so if we're going for
per-packet consistency, this should come from the caller (let's make
that an "advance_shaper" boolean).

>  		cake_advance_shaper(q, b, skb, now, true);
>  
>  	qdisc_drop_reason(skb, sch, to_free, QDISC_DROP_OVERLIMIT);
> @@ -1687,14 +1691,15 @@ static struct cake_tin_data *cake_select_tin(struct Qdisc *sch,
>  	 * using firewall marks or skb->priority. Call DSCP parsing early if
>  	 * wash is enabled, otherwise defer to below to skip unneeded parsing.
>  	 */
> -	mark = (skb->mark & q->fwmark_mask) >> q->fwmark_shft;
> -	wash = !!(q->rate_flags & CAKE_FLAG_WASH);
> +	mark = (skb->mark & READ_ONCE(q->fwmark_mask)) >>
> +	       READ_ONCE(q->fwmark_shft);
> +	wash = !!(READ_ONCE(q->rate_flags) & CAKE_FLAG_WASH);

Same here, this also comes from cake_enqueue().

-Toke

pw-bot: cr
