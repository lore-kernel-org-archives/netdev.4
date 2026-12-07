Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671185;
	b=YVux/aP587IqiyZ6fiAgKkIz4jd1WuGfQ/EfW956iyC9ZDF9H5RaGSAgk/pFIADiiTpT
	 eY/Nw0C9qmqRRootwXT6tcHan8EJE0urCs7lrvyq9WSoAIxOxz5CXLGJILi1llOA2z/je
	 Lbkyk4JbiGOZEboQOar0yqkLJEj/jzcHebWUuNdYVZbZ0O1FMja2xp2v8qqLObREIm9CY
	 JG2v0TbCwdlCmB8AYhuZmUV5J7rB3+wXjgZ7kiDTt3doGp/uC5FCj5X5Ms20faX9ayM7q
	 xibjS1ihJTHWT8i+uvvh69+UcX0WDHAZER63GvjO50EMJ5nOPmyRrmSZmjppWmZ2r6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671185;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=EoyBnDHO9ZXZh0y0zO/n12OVra66ocrErGDQverVmTE=;
	b=qjIPJTKaSbxG5+1n6hz+fPQnnAsKGlthabvP5u9EOZdmgY1Xy1FW9JWI+AVSFl/tH8A8
	 qnhDb36nelNN2iv8Mzx8p2yQV3MIWv0A0t7rLsmqji8vxMrRvowUjbldj+tkIHnq9etHw
	 BIDRbe0d4QJTw+GeSap7QOmYWHTq7eIEwjTnRDZ/13bTN+RixlVoZ8TUd+Cm8QULHR2Xi
	 GK6J399xpQc6s8ti1ISTe96ZqFQZ8dYTFwaXpzUHW7pHH7SyclY7r4K75TBkXefAFtWQU
	 +7VN6fcUDJ+RVt585F8gdLzqh403YPX9IYHCBhPTbUWo5SMCMtUqvU0igWR6mt8v5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=cHmflHNw;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A095B606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A095B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=cHmflHNw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796671182; bh=EoyBnDHO9ZXZh0y0zO/n12OVra66ocrErGDQverVmTE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=cHmflHNwKc7aFoXd1I5oRSgT80dJ38BzDhDbuppgRasjXauRdZrtOvO7b6IgNaDyW
	 vljBUtgYWgv0APeXkoFOb+T5OzK3fY1KBBonHrcjIFGtAGfkZWo81eAG3vtWV0BHRL
	 /czXEgh7BatqCuHJL85xrPR01jIRu5Uwg5FVr3ekpYWsLTyNK410ywuOKoE7zIZ0iI
	 6le9FPlhP9VAbWmTDMMm2uK2VC9ELw/ev8vuypAAqsUn8KRrDSp/BFnmSoY09wRWob
	 jR12CXpdsa023PEc7J+dsP97l3xIkqcbH0TqTt4+9r4k3A2sSIHidRfMn4SjpAltcY
	 QYrsEDxb/RKvQ==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, Jamal Hadi Salim
 <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Victor Nogueira
 <victor@mojatatu.com>
Subject: Re: [PATCH net-next v2 3/4] net/sched: sch_cake: keep short GSO
 aggregates whole
In-Reply-To: <20261205151156.2702805-4-julius@bairaktaris.de>
References: <20261205151156.2702805-1-julius@bairaktaris.de>
 <20261205151156.2702805-4-julius@bairaktaris.de>
Date: Mon, 07 Dec 2026 20:19:39 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87o6awucdw.fsf@toke.dk>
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

> With split-gso, CAKE segments every GSO aggregate at enqueue. That is
> one skb_gso_segment() per aggregate, then a queue operation, a COBALT
> pass, a shaper step and a transmit per segment, and the device receives
> single frames even when it segments TCP itself. All segments of an
> aggregate share one flow, one host pair and one tin, so what splitting
> buys is the grain at which the flow is served and signalled, not a
> different share.
>
> Queue an aggregate unsplit when the time its bytes need at the tin's or
> the global shaper rate, whichever is slower, is at most 1/8 of the tin's
> COBALT target: 625 us with the default 5 ms, about 25 kB at 320 Mbit/s.
> For TCP and UDP aggregates cake_overhead() sums the overhead of every
> segment from gso_size, so the shaper and the flow's deficit are charged
> what the split packets would have been charged, and the rate and the
> shares between flows and hosts are unchanged. SCTP aggregates
> (GSO_BY_FRAGS), whose segments differ in size, are split as before; for
> them, and on a qdisc with no rate, the aggregate's overhead is not
> computed. The tin counts every segment as a packet. The decision is
> taken where the aggregate would be split, once its tin is known, and
> marked on the skb: only an aggregate queued whole is split later, so the
> tin's count stays right when split-gso is switched at runtime, and one
> queued under no-split-gso leaves whole as before.
>
> At dequeue the head aggregate leaves whole only while it is still short
> at the current rate and COBALT has nothing to signal for any of its
> segments: no BLUE probability, not dropping, and its sojourn plus its
> own wire time within the target. COBALT signals only in the dropping
> state and enters it only for a packet whose sojourn exceeds the target,
> which then holds for no segment; a drop schedule still decaying from an
> earlier episode decays with the time, not with the packets, so it does
> not change the verdict either. That judges the segments as if they left
> back to back; with other flows in the tin they would leave later, and a
> signal that one of them would have started lands on the flow's next
> packet instead. A bulk flow at a standing queue near the target carries
> such a schedule almost all the time, so also requiring none would split
> nearly every aggregate: in one 12 s download on the router, 16329 of
> 133705 aggregates left whole with that test and 69969 of 130425 without
> it. Otherwise it is replaced by its segments first, with its enqueue
> time kept, and they are judged one at a time as before. The memory limit
> splits the same way, so that one segment is dropped and not the
> aggregate; drop_overlimit then counts the drops, not the change of the
> queue length, and the parents are told of the split apart from the
> drops, so that they count every drop.
>
> The aggregate is taken off its queue before it is segmented:
> skb_segment_list() returns a frame list's head as the first segment and
> links the others through its next pointer. The segments take its place
> in front of the packet that followed it. They are accounted by their own
> length, as at enqueue, so the backlog changes by their sum against the
> length the aggregate was queued with, and the split is refused where
> that would wrap the backlog. The autorate-ingress window keeps the
> length it counted when the aggregate arrived. The memory charge is moved
> from the aggregate to its segments in two steps, since the segments can
> carry less truesize than the GRO aggregate they came from. An aggregate
> that cannot be split stays at the head, counted as one packet, and is
> dropped by the path that wanted it split, with that path's counters: the
> memory limit's drop, or a drop at dequeue in place of COBALT's verdict.
> A frame list that fails half way has lost the segments it had cut, so it
> cannot be sent.
>
> The ACK filter does not run on a whole aggregate, as it does not run on
> segments split at enqueue.
>
> What differs: a flow's bytes of up to one aggregate leave in one step,
> at most target/8 ahead of where the shaper would have spread them, so a
> packet of another flow can wait that long behind it instead of one MTU.
> qlen counts a whole aggregate as one packet. Aggregates that need longer
> and everything on a qdisc with no rate are split as before, and
> no-split-gso is unchanged.
>
> On a Xiaomi AX3600 (IPQ8074, OpenWrt's 6.18 kernel), a TCP download
> shaped at 320 Mbit/s took 10.5 % and 9.9 % fewer cycles per received
> packet than with every aggregate split (69505 against 77660 and 62298
> against 69153, one run each on two test images, so only the ratio
> counts), with the probe's p99.9 delay rise at 1.8 and 4.3 ms against 3.0
> and 3.2 ms.
>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

Please drop this patch from the series. It's way too much complexity for
a somewhat-marginal performance optimisation.

-Toke

pw-bot: cr
