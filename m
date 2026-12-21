Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838855;
	b=IsxUPwaJ14IzZsu3n9TPgpk06e86tCq0KtVh9wucrXh/GqPGQwxUp3BoZ0Qcjkq3I/gI
	 DzvDzENoeNsmRtW+td6thMTXUzG17dmjBsoupnzkdhSz18MQS5Hi0GOqnkg1x3XLq1SBQ
	 dd1UJyrthhw8BMGzqHPiukBMNLPLpKvesRbqMs6A1NSrsLDFqFu7fil5P0iAUORGCPYiS
	 4wE6Gho6M5zdoOduYbgmO0WN5VZ4WnLWMqZC3iIuewMJUnohaV2eS6Qdm6226XCyBo0OY
	 1HtgszSyW34Bf5jArr1zwJpUdx4e1SpVgOicQ0ShsHzfsXieiWwykO7PjHFKUmHoBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838855;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=coNFhlzphxd+mTN38WTW/W6wo1q4rIooT3iq1aeVpKE=;
	b=VglAoWVHvbbikqkW3mSt9zSuqla6sfVWVoXEeoVYfzQE9Yu7GOwsS3HZz+4zlItV0Bwk
	 6CrlG6UlyVuxq3z2Lk7gOu5wZjtZBlJieWXkuvrO/2eFK2Vi4UnpPY2TkNjE8eJxQgG3E
	 2dkFKQb7WlxHo0VJQVuMYSyHeNc4tM8M+7yfLTj+IyhET2L3XKcTO2pVs7plCQOYwJVLc
	 q7mKeIjuTp+sV/HLbflu1aEkCClmotwXap6VGJZwTZrFnvyJMBE7pSBlzf9IQXLuAbBqk
	 PZ+glrQNXcb+pvlWn3HbRHfkmKMzEG2s3hCl75zcikwEN78T6FYM+qNkOC2GIvXXQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amqLZ02i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE02D606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amqLZ02i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80A21F000D9;
	Mon, 21 Dec 2026 07:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838855;
	bh=coNFhlzphxd+mTN38WTW/W6wo1q4rIooT3iq1aeVpKE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=amqLZ02itQdmTSvhhAHhoP0BHiEnrccu06tkjtT/zJtCfuQ+Zca71A4LYFBQwtKh+
	 kn+I9nZZMSwJDpW0ixLylcjUffSf6rLkBrgmJYTVt344qqJa6trKcqTWYYZn4ft589
	 H1OscOKPghTLtUzuInQCyJVfEvvZzsmM/gb6fyOY9MHbUjh89LdSKAXsdCrFHURCE5
	 ST87kDuafAImEQ8r3U92Tbc+qc21bsJBqpWyj6B1Snw4GpSWB47mXqNtC8i8B0lO3w
	 i4Jb37i2jzlvKrPRrCFmiMdRS7KPsBtDQCc7enXxsyzu/dJjPsueTJRV3YI6nxx6JV
	 dQXCjdZzCs4MQ==
Subject: Re: [PATCH net v3] net: gro: preserve TC CT and MRU metadata
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 jhs@mojatatu.com, jiri@resnulli.us
Date: Mon, 21 Dec 2026 07:40:54 +0000
Message-ID: <179783885424.3147.15840269577965051128@kernel.org>
In-Reply-To: <20261217-gro-tc-meta-v3-1-de274b6c1a26@certik.com>
References: <20261217-gro-tc-meta-v3-1-de274b6c1a26@certik.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 4 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The MRU half of the fix is incomplete.
- [Medium] The commit message and Fixes tag understate the scope.
- [Medium] TC CT metadata is not scrubbed when an skb crosses network
  namespaces.
- [Medium] When sch_frag refragments, skb->tc_ct_valid is not propagated
  to the fragments, so fragments of one packet are classified…
- [Medium] skb->tc_ct_valid is a persistent header bit, but the post_ct
  byte it is meant to validate lives in skb->cb, which later layers…
- [Low] The in-tree comment on tc_skb_cb.zone no longer matches the
  validity rule the code enforces.
- [Low] Two consumers of the same CT metadata now apply different
  validity rules within a single classifier invocation.
- [Low] net_sched: unpacked struct_group(ct_flags) breaks ARM OABI build

--

net: gro: preserve TC CT and MRU metadata

This commit moves GRO's network offsets, flags and proto within struct
napi_gro_cb so they no longer overlap the TC CT flags, zone and MRU in
skb->cb. It adds a post_ct_seen cb bit and a new skb->tc_ct_valid header
bit, and flower and the chain-miss export now check them before using
post_ct, the NAT results or zone. NAT result bits are also cleared at the
start of each miniq pass, at the first CT action of an invocation, and on
ct clear.

> Preserving byte 30 also preserves NAT result bits across a redirect
> through another device's GRO. A later non-NAT ct action must not
> inherit NAT history from a previous classifier invocation.

[ ... ]

> Kernels with the pre-b2a38f6df9da layout, including 6.12.y, need a
> separate fix for the MRU/checksum overlap introduced by 386f0cffae46.
> This GRO relocation applies to the post-b2a38f6df9da layout only.

[ ... ]

> Fixes: b2a38f6df9da ("net_sched: make room for (struct qdisc_skb_cb)->pkt_segs")

[Severity: Medium]
Is the scope of this Fixes tag accurate? Only the GRO cb relocation
depends on the post-b2a38f6df9da layout. Several of the other changes
fix older behaviour.

The post_ct_snat and post_ct_dnat bits date from 6f022c2ddbce (Jan 2022).
The base tc_run() cleared only mru and post_ct, and tcf_ct_act_nat() only
ever sets the NAT bits.

A mirred ingress redirect calls netif_receive_skb() directly, with no GRO
involved. The target device's tc_run() then keeps the stale NAT bits. A
later non-NAT ct followed by a chain miss exports post_ct=1 with the
inherited snat/dnat bits to tc_skb_ext.

The TCP alias that skb->tc_ct_valid targets also exists on the older
layout. There post_ct sat at byte 36, which is byte 4 of
tx.first_tx_mstamp. On little-endian that is bits 32-39 of a usec clock,
which become nonzero after roughly 71 minutes of uptime.

The message says pre-b2a38f6df9da kernels such as 6.12.y need a separate
fix only for the MRU/checksum overlap. It also presents the NAT clearing
as a consequence of preserving byte 30 across GRO.

Wouldn't stable tooling that follows this Fixes tag skip the NAT
inheritance and TCP false post_ct fixes for 6.12, 6.6 and 6.1? Could
those be split out with their own Fixes tags?

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index cf6a8e64b4031..3fdc2b825723d 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h

[ ... ]

> @@ -1039,6 +1040,7 @@ struct sk_buff {
>  #endif
>  	__u8			unreadable:1;
>  	__u8			tc_depth:2;
> +	__u8			tc_ct_valid:1;
>  #if defined(CONFIG_NET_SCHED) || defined(CONFIG_NET_XGRESS)
>  	__u16			tc_index;	/* traffic control index */
>  #endif

[Severity: Medium]
Should tc_ct_valid, and the cb CT fields it validates, be scrubbed when an
skb crosses network namespaces?

A tc ct action in an unprivileged user/net namespace sets post_ct,
tc_ct_valid and a zone of its choosing. One example is a ct action on the
egress clsact of its own veth end. The veth path then runs:

veth_xmit()
  __dev_forward_skb()
    ____dev_forward_skb()
      skb_scrub_packet(skb, xnet)

skb_scrub_packet() resets dst, extensions, nfct, trace, offload marks,
ipvs, mark and tstamp, but not skb->cb or tc_ct_valid:

net/core/skbuff.c:skb_scrub_packet() {
	skb->pkt_type = PACKET_HOST;
	skb->skb_iif = 0;
	skb->ignore_df = 0;
	skb_dst_drop(skb);
	skb_ext_scrub(skb);
	nf_reset_ct(skb);
	...
}

In the host namespace, a root classful qdisc reaches tcf_classify()
without going through tc_run(), and ip_rcv() clears only cb bytes 0-23.
fl_classify() then accepts tc_ct_valid && post_ct.

Since nfct was cleared, skb_flow_dissect_ct() takes its !ct branch. It
reports +trk+inv with the zone the container chose.

The cb part of this leak already existed on veth's default non-GRO path.
This patch adds a new validity bit that a foreign namespace can set. GRO
also no longer clears byte 30 or bytes 36-39; before, the zeroed group at
offset 28 was cleared on every GRO pass.

Doesn't that let the foreign state also survive GRO on the receiving
device, for example on a GRO-enabled veth?

> diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> index 1acaadb3e2cf0..f5ff9684aea21 100644
> --- a/include/net/sch_generic.h
> +++ b/include/net/sch_generic.h
> @@ -460,9 +460,12 @@ struct qdisc_skb_cb {
>  	unsigned char		data[QDISC_CB_PRIV_LEN];
>  
>  	u16			slave_dev_queue_mapping;
> -	u8			post_ct:1;
> -	u8			post_ct_snat:1;
> -	u8			post_ct_dnat:1;
> +	struct_group(ct_flags,
> +		u8	post_ct:1;
> +		u8	post_ct_snat:1;
> +		u8	post_ct_dnat:1;
> +		u8	post_ct_seen:1;
> +	);
>  };

[Severity: Low]
Does wrapping the CT bitfields in an unpacked struct_group() change
the layout of struct qdisc_skb_cb on ARM OABI (CONFIG_AEABI=n)?

arch/arm/Makefile builds that configuration with -mapcs-32 or
-mabi=apcs-gnu. There GCC uses a STRUCTURE_SIZE_BOUNDARY of 32, so
every non-packed struct or union gets at least 4-byte alignment and a
size rounded up to a multiple of 4.

struct_group(ct_flags, ...) expands to an anonymous union of two
unpacked structs. Before this patch the three bitfields sat directly
at byte 30, and sizeof(struct qdisc_skb_cb) was 32. With the group,
OABI pads bytes 30-31 and places ct_flags at bytes 32-35, so struct
qdisc_skb_cb grows to 36 bytes. That shifts struct tc_skb_cb as well:
drop_reason moves to bytes 36-39, zone to 40-41 and mru to 42-43.

On that ABI struct napi_gro_cb still has csum at bytes 32-35 and
zeroed at bytes 40-43. The new GRO_TC_OVERLAP(csum, qdisc_cb.ct_flags),
GRO_TC_OVERLAP(zeroed, zone) and GRO_TC_OVERLAP(zeroed, mru) checks in
gro_complete() then evaluate true. net/core/gro.c stops building for
the legacy SA110/SA1100 OABI configurations.

Would struct_group_attr(ct_flags, __packed, ...) keep ct_flags at
byte 30 with 1-byte alignment on every ABI? Or is the named group
needed at all, given that it only exists to give the BUILD_BUG_ON
checks a range to test?

[Severity: Low]
This isn't a bug, but the comment on struct tc_skb_cb in the same header
still says:

	u16 zone; /* Only valid if qdisc_skb_cb(skb)->post_ct = true */

After this patch, fl_classify() reads zone only when skb->tc_ct_valid &&
post_ct. The chain-miss export in tcf_classify() also requires
post_ct_seen. Should the comment be updated to describe the new rule?

> diff --git a/net/core/dev.c b/net/core/dev.c
> index fc8b79d604ce5..3c05c6eefe440 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -4631,6 +4631,9 @@ static int tc_run(struct tcx_entry *entry, struct sk_buff *skb,
>  
>  	tc_skb_cb(skb)->mru = 0;
>  	qdisc_skb_cb(skb)->post_ct = false;
> +	qdisc_skb_cb(skb)->post_ct_snat = false;
> +	qdisc_skb_cb(skb)->post_ct_dnat = false;
> +	skb->tc_ct_valid = false;
>  	tcf_set_drop_reason(skb, *drop_reason);

[Severity: High]
Is the MRU half of the fix complete? tc_run() is still the only place mru
is reset, and root-qdisc classification never passes through it.
tc_ct_valid gates post_ct, the NAT bits and zone. Nothing similar gates
mru before sch_frag_xmit_hook() uses it:

net/sched/sch_frag.c:sch_frag_xmit_hook() {
	u16 mru = tc_skb_cb(skb)->mru;
	...
	if (mru && skb->len > mru + skb->dev->hard_header_len)
		err = sch_fragment(dev_net(skb->dev), skb, mru, xmit);
	...
}

Locally generated TCP can still supply a nonzero value here. In struct
tcp_skb_cb, tx.first_tx_mstamp (u64) occupies cb bytes 32-39.

__tcp_transmit_skb() clears only the first
max(sizeof(struct inet_skb_parm), sizeof(struct inet6_skb_parm)) bytes.
tcp_rate_skb_sent() fills tx.* after the first send, so retransmitted
clones carry a nonzero first_tx_mstamp. On big-endian, bytes 38-39 hold
the low 16 bits of that microsecond timestamp.

Consider a TCP retransmit (TSO/GSO, CHECKSUM_PARTIAL) on a big-endian
kernel with act_ct registered. Suppose it hits a root qdisc flower filter
that does a mirred egress redirect, and the device has no clsact or tcx:

__dev_queue_xmit()                /* no egress tc_run() */
  root qdisc tcf_classify()
    fl_classify() -> act_mirred
      tcf_mirred_to_dev()         /* skb_clone() keeps cb */
        tcf_dev_queue_xmit()
          sch_frag_xmit_hook()    /* mru read from cb bytes 38-39 */
            sch_fragment()
              ip_do_fragment()
                skb_checksum_help()
                  skb_warn_bad_offload()

The packet is dropped and a WARN fires, which panics with
panic_on_warn=1. That is the failure the commit message says this patch
removes.

xfrm input is a similar big-endian source. struct xfrm_spi_skb_cb puts
unsigned int family at bytes 36-39 on 64-bit, so decapsulated IPsec
traffic carries mru=2 or 10. GRO no longer touches those bytes either.

On little-endian, bytes 38-39 of the timestamp are bits 48-63 and are
effectively zero.

Should mru also be validated or reset on the root qdisc path?

[ ... ]

> diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
> index 7602733d7f6b3..e8cdad541372f 100644
> --- a/net/sched/act_ct.c
> +++ b/net/sched/act_ct.c

[ ... ]

> @@ -1144,6 +1155,7 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
>  	skb_push_rcsum(skb, nh_ofs);
>  
>  	qdisc_skb_cb(skb)->post_ct = true;
> +	skb->tc_ct_valid = true;
>  	tc_skb_cb(skb)->zone = p->zone;

[Severity: Medium]
tc_ct_valid is a persistent header bit, but post_ct lives in skb->cb,
which later layers overwrite. The bit is cleared only in tc_run(), at the
first tcf_ct_act() of an invocation, and on ct clear.

Can a later cb writer then produce a post_ct value that passes the gate
in fl_classify()?

One case: an ingress clsact act_ct on the outer device runs on an ESP
packet and sets tc_ct_valid. The packet is delivered locally to vti, and
vti_input() does:

	XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip4 = tunnel;

On 64-bit this stores a kernel pointer at cb bytes 24-31. Byte 30 becomes
pointer byte 6, which is 0xff for x86-64 kernel addresses. So post_ct,
post_ct_snat, post_ct_dnat and post_ct_seen all read as 1.

The family field of XFRM_SPI_SKB_CB at bytes 36-39 also lands on zone
(zone=2 on little-endian) and on mru (2 or 10 on big-endian).

xfrm_input() then passes the decapsulated skb to gro_cells_receive().
After this patch GRO no longer rewrites byte 30 or bytes 36-39; before,
the zeroed group at offset 28 was cleared.

Suppose the packet is received on vti with no clsact, forwarded (ip_rcv()
clears only bytes 0-23), and classified at a root qdisc. fl_classify()
sees tc_ct_valid && post_ct as true.

With nfct reset during decapsulation, skb_flow_dissect_ct() would report
+trk+inv with zone 2 for the inner flow, which never went through CT.

Doesn't this contradict the commit message's statement that the bit
records whether CT produced the control-block status?

> diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> index bd0d635fe3fed..50cfe746c788b 100644
> --- a/net/sched/cls_api.c
> +++ b/net/sched/cls_api.c

[ ... ]

> @@ -1887,10 +1889,13 @@ int tcf_classify(struct sk_buff *skb,
>  			}
>  			ext->chain = last_executed_chain;
>  			ext->mru = cb->mru;
> -			ext->post_ct = qdisc_skb_cb(skb)->post_ct;
> -			ext->post_ct_snat = qdisc_skb_cb(skb)->post_ct_snat;
> -			ext->post_ct_dnat = qdisc_skb_cb(skb)->post_ct_dnat;
> -			ext->zone = cb->zone;
> +			ext->post_ct = qdisc_skb_cb(skb)->post_ct_seen &&
> +				skb->tc_ct_valid && qdisc_skb_cb(skb)->post_ct;
> +			ext->post_ct_snat = ext->post_ct &&
> +				qdisc_skb_cb(skb)->post_ct_snat;
> +			ext->post_ct_dnat = ext->post_ct &&
> +				qdisc_skb_cb(skb)->post_ct_dnat;
> +			ext->zone = ext->post_ct ? cb->zone : 0;
>  		}
>  	}

[Severity: Low]
Does this make the chain-miss export disagree with the state that
fl_classify() matched on in the same invocation?

fl_classify() uses skb->tc_ct_valid && post_ct without checking
post_ct_seen. The export also requires post_ct_seen, which tcf_classify()
clears on entry.

Take a root qdisc or RED qevent invocation that runs no CT action. A
flower filter can match an inherited ct_state +trk and goto chain N, and
chain N then misses.

tcf_classify() then exports ext->chain=N with ext->post_ct=0 and
ext->zone=0. Yet the packet reached chain N only because it was treated
as tracked.

A consumer such as ovs_flow_key_extract() would rebuild recirc_id=N
without CT state. Before this patch, the export matched the state used
for matching.

> diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
> index 7b5a14cbddfa1..1e2696470993e 100644
> --- a/net/sched/cls_flower.c
> +++ b/net/sched/cls_flower.c
> @@ -322,8 +322,8 @@ TC_INDIRECT_SCOPE int fl_classify(struct sk_buff *skb,
>  				  struct tcf_result *res)
>  {
>  	struct cls_fl_head *head = rcu_dereference_bh(tp->root);
> -	bool post_ct = qdisc_skb_cb(skb)->post_ct;
> -	u16 zone = tc_skb_cb(skb)->zone;
> +	bool post_ct = skb->tc_ct_valid && qdisc_skb_cb(skb)->post_ct;
> +	u16 zone = post_ct ? tc_skb_cb(skb)->zone : 0;

[Severity: Medium]
Under this gate, are fragments produced by sch_frag classified
differently from the unfragmented packet?

sch_frag_prepare_frag() saves the qdisc cb, and sch_frag_xmit() restores
it into every fragment:

	data->cb = *qdisc_skb_cb(skb);
	...
	*qdisc_skb_cb(skb) = data->cb;

That restores post_ct, the NAT bits and post_ct_seen. Nothing restores
skb->tc_ct_valid, and neither ip_copy_metadata() nor ip6_copy_metadata()
copies it.

On the ip_do_fragment() slow path, every fragment is a newly allocated
skb and the original is consumed, so no fragment keeps tc_ct_valid.

On the frag_list fast path only the head keeps it. The other frag_list
skbs were queued by act_ct after the first CT action of the invocation
had set tc_ct_valid to false.

The path is:

tcf_ct_act()                       /* defrag, sets mru */
  -> mirred egress redirect        /* nf_reset_ct() */
    -> tcf_dev_queue_xmit()
      -> sch_frag_xmit_hook()
        -> sch_fragment()
          -> ip_do_fragment() / ip6_fragment()
            -> sch_frag_xmit()
              -> dev_queue_xmit()
                -> root qdisc fl_classify()

On the target device's root qdisc, fragments without tc_ct_valid get no
CT key. Unfragmented redirected packets and the fast-path head still
match as +trk+inv with the CT zone.

Before this patch, every fragment carried post_ct from the restored cb.
Should tc_ct_valid be saved and restored alongside data->cb?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gro-tc-meta-v3-1-de274b6c1a26%40certik.com
