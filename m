Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701077;
	b=utfXBGb9wi/qaTdHOSbhxxITa0iCdfGBsvp2ef118Sek1v4/VF+Z6c7F456seBoN9wSa
	 WXjiOnd27gZjsBwRI1X1r0CkNNeS65Ese5it3f50n6+MsVAMvoSxaHB/pFQheNpQhPuPD
	 xjRbbG3snSGAftzfO0cTkxG3Xche4oXeJH7GvGz/kG9v5gwewjO0OFFA6wqarW+bXrWFQ
	 BN5RxjywBw/ujKkYoBVeykBfN96/dsmdKaIgtu4rD5jL9LW29+zObjlTm56RFu6YqaxnT
	 mlFEKXta+ZqL2ENJJ1ZgPcIykS4G70XxLpyfKZpA2+FmeTa+q2sUXXiaC3DwMJ7pTlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701077;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=xUu75fvpqbZz73AMg3ZT6WY4NvaDA3toKROYSNKMyTQ=;
	b=XrMV/GMqmoCZK3SFFqrAKrmx9SgwFqfIbCuNalWiIZXF7Me+EzkV3dYCVhgKF7OrpT8H
	 6vgaANiBa5Pn3G4LTbmmVVJfekohnujPcoW1XIWkL5kK4ilwAVmIdZeaeCmVD249Nu2kb
	 Wloc8jLmAqlLYNOqOx1d83qWfB6PA4/cE7cCe1EKNJ9jrX/tPoliw1u4r3G81w1hf7Fx5
	 U9TRWZ/n1kEvMGmbTls4cMUXS3t9SJkFMHHYCASrzjsfLPtOo7s4qMOjwkl+jtkdxj7mz
	 IxGzyQoPOeEOaUXHnOnFWaRiAATC0o9P9DgV4LePJywahlltEgReziX5CF0fA7UrOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=E155Cuny;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A217E606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A217E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=E155Cuny
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797701074; bh=A+gEbv1gATRyJDyBK1uq/yesBFGdzAL1NGpWNm2Fyf0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=E155CunyZobyaB01al8zGyuiK255l8h8VUPdH6ZbHvD/IVoNE1EthB4rR2cpNpmmd
	 aDJKGXAuWI8n0jlcditvh2xqh14spo7pAfSq6ItK0o2/kUiGV1Sd3I6mAHCRoRlmXi
	 2/0vPesFDWIXGGFwhHwlNcRWBfbqQmx8fIoWOq6wcuhKQAZKn0F2H+x7dm3OqjICTX
	 O2+blNiqHOkqyHLHJI/gSpEGddNTipXE8lv+8JF0SSFvVNeTE0vA9/M8dRtDIYRURq
	 Er+S0wPQ4Od5SyhFBMRiF3XbcL/fuGCSC5yWqG/hLaVQrmit0B/kQDrTAv4sw6Q75A
	 elyq7onDkFT6g==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, Jonas =?utf-8?Q?K?=
 =?utf-8?Q?=C3=B6ppeler?=
 <j.koeppeler@tu-berlin.de>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri
 Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Victor Nogueira <victor@mojatatu.com>
Subject: Re: [PATCH net-next v4 4/4] net/sched: sch_cake: skip the
 dissection for a packet of an active flow
In-Reply-To: <20261218195718.2840290-5-julius@bairaktaris.de>
References: <20261218195718.2840290-1-julius@bairaktaris.de>
 <20261218195718.2840290-5-julius@bairaktaris.de>
Date: Sat, 19 Dec 2026 18:24:32 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87sdztb2un.fsf@toke.dk>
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

> When the flow mode hashes flows and the skb carries an L4 hash,
> cake_hash() takes skb->hash as the flow hash. In the dual-srchost,
> dual-dsthost and triple-isolate modes it still dissects every packet and
> runs flow_hash_from_keys() twice for the host hashes, although its set
> lookup only reads those when the flow is given a queue it does not hold
> yet. Once the flow's tag is in its set and that queue is still in use,
> the lookup ends at the queue and leaves the host indices and counts as
> they are.
>
> Check for such a queue first and skip the dissection when the flow has
> one. In nat mode a conntrack tuple rewrites the keys, and the flow hash
> is then a hash of the rewritten keys rather than skb->hash, so the tuple
> is now looked up ahead of the dissection, once per packet as before, and
> a packet that has one takes the full path. A packet nat mode leaves
> alone, IPv6 or an IPv4 packet without a conntrack entry, can take the
> shortcut.
>
> Each packet ends up in the queue, with the host indices and the
> counters, that the full path gives it: per-flow and per-host isolation
> are unchanged, and two flows with the same skb->hash share one queue as
> they did before. A packet that misses scans the set twice, eight tag
> compares. With nat and no host hashing, a packet without a conntrack
> tuple now skips the dissection with no queue check, which picks the
> queue the full path picked.
>
> In nat mode most IPv4 packets of a NAT router have a conntrack tuple, so
> they save nothing; IPv6 packets and the modes without nat do. Under QEMU,
> with eight TCP flows from local sockets forwarded through CAKE in
> dual-dsthost mode at 300 Mbit/s, cake_hash() took 261-369 ns per call
> against 1020-1342 ns before (ftrace function profiler, four runs each).
>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> Changes in v4: none.
>
> Changes in v3:
> - Message: a measurement after the change replaces the profile taken
>   before it, which ran in nat mode, where an IPv4 packet with a
>   conntrack entry takes the full path (Sashiko).
>
>  net/sched/sch_cake.c | 72 ++++++++++++++++++++++++++++++++++++--------
>  1 file changed, 60 insertions(+), 12 deletions(-)
>
> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index 02d8ab9fb4a8c..2d46074aa1a69 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c
> @@ -596,26 +596,41 @@ static enum qdisc_drop_reason cobalt_should_drop(struct cobalt_vars *vars,
>  	return reason;
>  }
>  
> +/* The conntrack tuple nat mode takes a packet's addresses and ports from */
> +struct cake_nat_tuple {
> +#if IS_ENABLED(CONFIG_NF_CONNTRACK)
> +	struct nf_conntrack_tuple tuple;
> +#endif
> +};
> +
> +static bool cake_nat_lookup(struct cake_nat_tuple *nat,
> +			    const struct sk_buff *skb)
> +{
> +#if IS_ENABLED(CONFIG_NF_CONNTRACK)
> +	if (skb_protocol(skb, true) != htons(ETH_P_IP))
> +		return false;
> +
> +	return nf_ct_get_tuple_skb(&nat->tuple, skb);
> +#else
> +	return false;
> +#endif
> +}
> +
>  static bool cake_update_flowkeys(struct flow_keys *keys,
> +				 const struct cake_nat_tuple *nat,
>  				 const struct sk_buff *skb)
>  {
>  #if IS_ENABLED(CONFIG_NF_CONNTRACK)
> -	struct nf_conntrack_tuple tuple = {};
> +	const struct nf_conntrack_tuple *tuple = &nat->tuple;
>  	bool rev = !skb->_nfct, upd = false;
>  	__be32 ip;
>  
> -	if (skb_protocol(skb, true) != htons(ETH_P_IP))
> -		return false;
> -
> -	if (!nf_ct_get_tuple_skb(&tuple, skb))
> -		return false;
> -
> -	ip = rev ? tuple.dst.u3.ip : tuple.src.u3.ip;
> +	ip = rev ? tuple->dst.u3.ip : tuple->src.u3.ip;
>  	if (ip != keys->addrs.v4addrs.src) {
>  		keys->addrs.v4addrs.src = ip;
>  		upd = true;
>  	}
> -	ip = rev ? tuple.src.u3.ip : tuple.dst.u3.ip;
> +	ip = rev ? tuple->src.u3.ip : tuple->dst.u3.ip;
>  	if (ip != keys->addrs.v4addrs.dst) {
>  		keys->addrs.v4addrs.dst = ip;
>  		upd = true;
> @@ -624,12 +639,12 @@ static bool cake_update_flowkeys(struct flow_keys *keys,
>  	if (keys->ports.ports) {
>  		__be16 port;
>  
> -		port = rev ? tuple.dst.u.all : tuple.src.u.all;
> +		port = rev ? tuple->dst.u.all : tuple->src.u.all;
>  		if (port != keys->ports.src) {
>  			keys->ports.src = port;
>  			upd = true;
>  		}
> -		port = rev ? tuple.src.u.all : tuple.dst.u.all;
> +		port = rev ? tuple->src.u.all : tuple->dst.u.all;
>  		if (port != keys->ports.dst) {
>  			keys->ports.dst = port;
>  			upd = true;
> @@ -713,6 +728,25 @@ static u16 cake_get_flow_quantum(struct cake_tin_data *q,
>  		(u16)prandom_u32_state(&q->dither)) >> 16;
>  }
>  
> +/* Whether the flow with @hash holds a queue of @q that is still in use. Its
> + * tag is then in that queue's set once, and cake_hash() resolves to that
> + * queue without allocating, so it reads no host hash.
> + */

Drop the comment.

> +static bool cake_flow_active(const struct cake_tin_data *q, u32 hash)
> +{
> +	u32 reduced_hash = hash % CAKE_QUEUES;
> +	u32 inner_hash = reduced_hash % CAKE_SET_WAYS;
> +	u32 outer_hash = reduced_hash - inner_hash;
> +	u32 i, k;
> +
> +	for (i = 0, k = inner_hash; i < CAKE_SET_WAYS;
> +	     i++, k = (k + 1) % CAKE_SET_WAYS)
> +		if (q->tags[outer_hash + k] == hash)
> +			return q->flows[outer_hash + k].set != CAKE_SET_NONE;
> +
> +	return false;
> +}
> +
>  static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
>  		     int flow_mode, u16 flow_override, u16 host_override)
>  {
> @@ -723,6 +757,8 @@ static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
>  	u16 reduced_hash, srchost_idx, dsthost_idx;
>  	struct flow_keys keys, host_keys;
>  	bool use_skbhash = skb->l4_hash;
> +	struct cake_nat_tuple nat;
> +	bool nat_found = false;
>  
>  	if (unlikely(flow_mode == CAKE_FLOW_NONE))
>  		return 0;
> @@ -734,11 +770,23 @@ static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
>  	if ((!hash_flows || (use_skbhash && !nat_enabled)) && !hash_hosts)
>  		goto skip_hash;
>  
> +	if (nat_enabled)
> +		nat_found = cake_nat_lookup(&nat, skb);
> +
> +	/* Without a conntrack tuple to rewrite the keys from, the SKB hash is
> +	 * the flow hash. The host hashes are only read when a queue is newly
> +	 * allocated to the flow, so a packet of a flow that already holds an
> +	 * active queue needs neither them nor the dissection.
> +	 */

And this one.

-Toke
