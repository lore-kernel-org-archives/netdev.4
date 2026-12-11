Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990376;
	b=OqkdMxT5TyH7WnMb2pgyddgYiAWwX6vdZmAfZqJO1PL2BhL6r3NT64BVxpjnrY9vxHrp
	 U7QGaizXv28VTd1KOC5rV2wyrEFfVoFOXgmCYxyJU6zYzny8atxXKgqFAUYgCfEicjr0r
	 /PKK6VU32LUCtp46OjY3hhPqrr9pfoS945woicDSsJvgSbmM+WMqTKvrVbjJ0ebkEeiya
	 uTw9p4vo0aJnXcf3oultYrDapknxyPNdSk+ipRDZNJWT300QNcUM6D2aVg9xMaOnn7cbr
	 19gRQC0P1XOiUea+L+ablARg3cgPStCwFH6w8o2pSRkoOnghWRVIaJzfgftoHwzJieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990376;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/MoQfYaWYncQQUIRb99U0uCX66vcY42e8LSwxwScQxg=;
	b=TrWL4FFrf5+Rr9poDwN80tgssfnElB7TNl6kHQ0kdSUnWcNRcYVWxAOc5XPCq8rIWYR4
	 tA8YsZH0B8qVK1szl5WUMMuBV0Kr4AVLhzkFQKfyQwzBuFA3/99FkNMSHO0AuZ/6rEQ+m
	 c8OC9EqDEGnoy3NE7VLYNQ9P5D5tbOpRnUj6gWMxNaQaUI+aHJnr0uWCF2hEQCMAUPI/a
	 josAZoGvC7oco81hgRgAPVhdcCo3G/vLSTXoTStwlRqNkMJMkXMIwUYgjZIpqblwFfYxS
	 6I4pzOSbwonwyRYv8GFK8Z7q9rDBhQE3E+INhvbVrJ+Kg8Fa1r11Z1dEu7LfSh9VT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsA2g+Ok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5231606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsA2g+Ok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35F9D1F0092B;
	Fri, 11 Dec 2026 11:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990376;
	bh=/MoQfYaWYncQQUIRb99U0uCX66vcY42e8LSwxwScQxg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PsA2g+OknJ80H0p5fX3gtUekVBQy2W7s3ldNmT9YJZs4C1e3zpuupRJeDLzKZCEXL
	 G2KmCTaIZON6MHWuqIfy1z5Iuxu16/122dM59QykDtofRNMpR0vlwqmy6RpbTQgDb3
	 2LxDA9vUkZYhZM59Hys8v4KVKSqpRbVMRasn4276XqdfYdUQHx/JJnouuqviBkmOqS
	 dYtLnRDmMMGdSTyTJF1F0n5ohLepYbsLfibqURGS6LEbBooNxT/DjaKkcFd4GiTlPO
	 O9Pq3U9xABcljOgkm9BsHOC+mlkkzGLhNTdmgvZEZkr8fOUnqgNBUduGfp08AJfHjy
	 6xSXA7mCc0C+Q==
Subject: Re: [PATCH net] net: gro: preserve TC CT and MRU metadata
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 jhs@mojatatu.com, jiri@resnulli.us
Date: Fri, 11 Dec 2026 11:59:35 +0000
Message-ID: <179699037580.3148.14112945270797621459@kernel.org>
In-Reply-To: <20261209-gro-tc-meta-v1-1-06e53a77c4ae@certik.com>
References: <20261209-gro-tc-meta-v1-1-06e53a77c4ae@certik.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The NAT-history fix is incomplete.
- [Medium] The commit message and Fixes tag say the MRU/GRO aliasing
  began with b2a38f6df9da ("net_sched: make room for (struct…
- [Medium] The new reset in tcf_qevent_handle() writes post_ct,
  post_ct_snat and post_ct_dnat to false directly in the skb's cb, with…
- [Low] The fix now depends on napi_gro_cb never writing cb bytes 28-31
  and 36-39, which hold qdisc_skb_cb.slave_dev_queue_mapping/post_ct*…

--

net: gro: preserve TC CT and MRU metadata

This patch rearranges struct napi_gro_cb so that GRO no longer writes
skb->cb bytes 28-31 and 36-39. TC uses those bytes for the post_ct bits,
zone and mru. The patch also clears post_ct_snat/post_ct_dnat in
tc_run(), in the ct clear path, and at the start of tcf_qevent_handle().

> GRO and traffic control share skb->cb. The change that added
> qdisc_skb_cb.pkt_segs placed tc_skb_cb.mru at bytes 38-39, where GRO
> stores inner_network_offset. It also moved the post_ct bits into byte
> 30, where GRO stores flow and checksum flags. The CT bits already
> overlapped GRO state before that change; it altered which GRO bits
> they alias.

[ ... ]

> Fixes: b2a38f6df9da ("net_sched: make room for (struct qdisc_skb_cb)->pkt_segs")

[Severity: Medium]
Did the MRU aliasing really begin with b2a38f6df9da?

Before that commit qdisc_skb_cb was 28 bytes. That put
tc_skb_cb.drop_reason at bytes 28-31, zone at 32-33 and mru at 34-35.

Since 386f0cffae46 ("net: gro: fix napi_gro_cb zeroed alignment"),
napi_gro_cb.csum has occupied bytes 32-35. So mru was the upper 16 bits
of the GRO checksum, and dev_gro_receive() writes that for every
CHECKSUM_COMPLETE packet:

	case CHECKSUM_COMPLETE:
		NAPI_GRO_CB(skb)->csum = skb->csum;
		NAPI_GRO_CB(skb)->csum_valid = 1;

IPCB/IP6CB only clear bytes 0-23 on input, so this value can reach an
egress root qdisc. There a mirred action goes through
tcf_dev_queue_xmit()->sch_frag_xmit_hook() while act_ct is loaded:

	u16 mru = tc_skb_cb(skb)->mru;
	...
	if (mru && skb->len > mru + skb->dev->hard_header_len)
		err = sch_fragment(dev_net(skb->dev), skb, mru, xmit);

If so, kernels from v6.10 up to b2a38f6df9da, including 6.12.y, would
have the same misfragmentation and drop regression. On those kernels it
would hit ordinary non-encapsulated CHECKSUM_COMPLETE traffic.

Should the commit message and tags say this? With only the current
Fixes tag, stable maintainers would consider only 6.19+. The older trees
would need a separate fix, because this layout change does not apply
there.

> diff --git a/net/core/gro.c b/net/core/gro.c
> index 1241b23d66efa..5dcb4f569d702 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -283,6 +283,9 @@ static void gro_complete(struct gro_node *gro, struct sk_buff *skb)
>  	int err = -ENOENT;
>  
>  	BUILD_BUG_ON(sizeof(struct napi_gro_cb) > sizeof(skb->cb));
> +	BUILD_BUG_ON(offsetof(struct napi_gro_cb, network_offsets) != 24);
> +	BUILD_BUG_ON(offsetof(struct napi_gro_cb, zeroed) != 40);
> +	BUILD_BUG_ON(offsetof(struct napi_gro_cb, proto) != 44);

[Severity: Low]
This isn't a bug, but these asserts only compare GRO offsets against
literals. Could they be tied to the TC side instead, for example to
offsetof(struct qdisc_skb_cb, slave_dev_queue_mapping),
offsetof(struct tc_skb_cb, zone) and offsetof(struct tc_skb_cb, mru)?

As written, a later change to qdisc_skb_cb or tc_skb_cb in
sch_generic.h could move TC metadata back onto GRO-written bytes
without a build failure. Changing QDISC_CB_PRIV_LEN or moving post_ct
would do it. That is how b2a38f6df9da created the overlap.

Also, the reserved slots in struct napi_gro_cb look like ordinary
padding:

	u32	pad0;
	...
	u32	pad1;

Nothing says TC owns those bytes. A new GRO field placed there would
bring the regression back, and all three asserts would still pass.
Would a comment there help?

[ ... ]

> diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> index bd0d635fe3fed..f02b39a38ce31 100644
> --- a/net/sched/cls_api.c
> +++ b/net/sched/cls_api.c
> @@ -4098,6 +4098,10 @@ struct sk_buff *tcf_qevent_handle(struct tcf_qevent *qe, struct Qdisc *sch, stru
>  	if (!qe->info.block_index)
>  		return skb;
>  
> +	qdisc_skb_cb(skb)->post_ct = false;
> +	qdisc_skb_cb(skb)->post_ct_snat = false;
> +	qdisc_skb_cb(skb)->post_ct_dnat = false;
> +

[Severity: High]
The commit message says the RED qevent needs this reset because it "can
run ct outside a miniq pass". Doesn't the same apply to the other
classful qdisc filter blocks?

htb_classify() and the prio, drr, ets, hfsc, qfq, multiq, sfb, sfq,
fq_codel, fq_pie, cake and dualpi2 classifiers all call
tcf_classify_qdisc()->tcf_classify(skb, NULL, ...) with no reset.
tcf_classify() exports the chain-miss extension whether or not block is
set:

net/sched/cls_api.c:tcf_classify() {
    ...
			ext->mru = cb->mru;
			ext->post_ct = qdisc_skb_cb(skb)->post_ct;
			ext->post_ct_snat = qdisc_skb_cb(skb)->post_ct_snat;
			ext->post_ct_dnat = qdisc_skb_cb(skb)->post_ct_dnat;
			ext->zone = cb->zone;
    ...
}

tcf_ct_act_nat() only ever sets the NAT bits:

	if (action & BIT(NF_NAT_MANIP_SRC))
		qdisc_skb_cb(skb)->post_ct_snat = 1;
	if (action & BIT(NF_NAT_MANIP_DST))
		qdisc_skb_cb(skb)->post_ct_dnat = 1;

So a sequence like this still seems to export a stale DNAT bit:

  device A ingress clsact: ct nat, so post_ct_dnat = 1
  mirred redirect to egress of device B
    (B has no clsact, so tc_run() never resets)
  B root HTB filter: ct without nat, goto chain N, chain miss
  tcf_classify() exports post_ct = 1 and post_ct_dnat = 1

The same can happen after veth and GRO, now that GRO preserves byte 30.

If B is an OVS internal port, ovs_flow_key_extract() uses that bit:

	post_ct_dnat = post_ct ? tc_ext->post_ct_dnat : false;
	...
	if (!post_ct_dnat)
		key->ct_state &= ~OVS_CS_F_DST_NAT;

and keeps OVS_CS_F_DST_NAT for a pass that did no NAT.

This also seems at odds with "Do not reset them at the GRO handoff:
they can still be valid for a root qdisc before a new TC pass begins",
since RED is a root qdisc as well.

Separately, GRO no longer writes bytes 28-31 and 36-39, so they now
hold whatever the previous cb owner left there. On TCP retransmits,
__tcp_transmit_skb() only clears the first 24 bytes:

	memset(skb->cb, 0, max(sizeof(struct inet_skb_parm),
			       sizeof(struct inet6_skb_parm)));

On those clones tcp_skb_cb.tx.delivered (bytes 28-31) overlaps
slave_dev_queue_mapping and the post_ct bits. Does the statement that
GRO paths now "leave valid TC status, zone and MRU untouched" still
hold in that case?

Should the reset be done at every qdisc classification entry point, or
should TC metadata be initialized somewhere else?

[Severity: Medium]
These stores go straight into the skb's cb, and nothing saves or
restores them around the qevent classification. On RED's mark path,
the skb is then enqueued into the child qdisc:

net/sched/sch_red.c:red_enqueue() {
    ...
			skb = tcf_qevent_handle(&q->qe_mark, sch, skb, to_free, &ret);
			if (!skb)
				return NET_XMIT_CN | ret;
    ...
	ret = qdisc_enqueue(skb, child, to_free);
    ...
}

Both RED_PROB_MARK and RED_HARD_MARK take this path. If an earlier valid
pass set post_ct, only the ECN-marked packets lose it before reaching
the child. That earlier pass could be an egress clsact act_ct or a
parent classful qdisc filter running ct.

In the child's flower filters, skb_flow_dissect_ct() reports +trk+inv
with the zone when nfct is NULL and post_ct is set. After this reset it
reports no ct key at all. A chain miss in the child would also record
post_ct = 0 in tc_skb_ext, but only for marked packets.

A typical mark qevent block, such as a mirred mirror to a monitoring
port, runs no ct, so nothing sets fresh metadata. Would saving and
restoring these bits around the qevent classification avoid the
difference between marked and unmarked packets?

>  	fl = rcu_dereference_bh(qe->filter_chain);
>  
>  	switch (tcf_classify_qdisc(skb, fl, &cl_res, false)) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-gro-tc-meta-v1-1-06e53a77c4ae%40certik.com
