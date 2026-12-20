Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756080;
	b=plBw+p+gJhcCtNGLcy89TAflhd1LrmdDbqdz4VUg5spUPKjfTAuLidG06TIcDWWAPNOT
	 isl/OVsoJDz++8VpLpGaci70bEeoavPog1FtUutbfjGrhsfUtAHVwarOZ1A/GkJ8WUCVd
	 hop8EapU51vEJ9H6N6BlmIFiH0apAGe90pibrQ3hdX733uJLs/ntAaRIlmr7UrpvzhsjW
	 He2ARWSoWee8U5hr6N3VRX59OkaX5rZ+JJS55kChI6xF6hqF3FxmPKRKgB/ZlSoyAlvyQ
	 FDBh2qZ0xwMBaw2XfHpDRO3qY/JEgbosPOWoJavjrOIfJUV8ux397lzIPkpNxNq3IhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756080;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oIcX65baq8cDfqdJg1dKuPTo8e4SqNr4VDXcf1dTvHw=;
	b=jLZlFDbF4ExZ2EDbUf1HW6uk2cU74k+BfPfDij5WqGpHBeSd58iJwyCYFZtLfoJ2KH8Q
	 Cn3v1zUqaAZIhtCBCWUMyPVpxrUMVI6VJj8MDR+p1QdjChlq3Lqy8cWudCmxESzovKBEV
	 GFyQ/cBStUk9WmfSmXwZPO/ELounX8Ms9GOD6UDjkd7tyxmxiHVqRiI3Vi8z3YuwqJwyq
	 GPkRArf4dCR/rIrz2Nwx9TbsdcmIq1JU89+jXPxuu/meYIpwiQumYwfW+MDk7KlbubzDF
	 l9GjIQe0s6eHsYDOJXDm+kRkf882eSA4GcMhFDpLtokksBfypx4ze6aJL2KMenSfW9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHZmvWxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F135E606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHZmvWxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68D31F000D9;
	Sun, 20 Dec 2026 08:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797756079;
	bh=oIcX65baq8cDfqdJg1dKuPTo8e4SqNr4VDXcf1dTvHw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RHZmvWxn/1GUj3HbM6Q37f+Ro10RGN95S4oxm4U4qaNfyZGvMFl8QzXyPIwyd50Sc
	 yMAa+/6BF8zErCThQ9n3U2mPtnkolNBVLUlLSoDIQzyrGBqrooq9nsGrQ70efp0Aoy
	 GuOcrwxN0FW9SLmcjklJKalU9vuVV0+PcJzWkoXy/pdjnMptnC9aSBuAvgavGWfIU2
	 PHJYKNNr1s+LMmaouCJw2uAiIVGmlP33Gi+te1MjpjMwjXK9LGySZZs7YJ4HFtr2lS
	 ZSHK/dTgdnA/vcr0xv3t/CjCLdd6WDfymr8y5EP+cQrqwrgxwlbp6kc+75YB8YZYpU
	 AQd0rcpYAaKyA==
Subject: Re: [PATCH net] net/sched: act_ct: restore tc_at_ingress after
 defragmentation
From: netdev-bot+sashiko@kernel.org
To: z2ad0nam@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, marcelo.leitner@gmail.com,
 paulb@mellanox.com, yossiku@mellanox.com
Date: Sun, 20 Dec 2026 08:41:18 +0000
Message-ID: <179775607848.3147.167475227040967877@kernel.org>
In-Reply-To: <20261216082959.90885-1-z2ad0nam@gmail.com>
References: <20261216082959.90885-1-z2ad0nam@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net/sched: act_ct: missing nf_skip_egress restore breaks
  skb_at_tc_egress()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch only
  partly handles it, and the commit message claims more than the patch…

--

net/sched: act_ct: restore tc_at_ingress after defragmentation

This patch saves skb->tc_at_ingress before tcf_ct_handle_fragments()
calls nf_ct_handle_fragments(), and restores it together with the tc
control block. This fixes a use-after-free. The trigger is a datagram
whose first fragment was queued at tc ingress and which is completed at
clsact egress, so a later mirred redirect takes the ingress path.

> diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
> index 7602733d7f6b3..96df055d80e11 100644
> --- a/net/sched/act_ct.c
> +++ b/net/sched/act_ct.c

[ ... ]

> @@ -873,12 +874,14 @@ static int tcf_ct_handle_fragments(struct net *net, struct sk_buff *skb,
>  		return 0;
>  
>  	cb = *tc_skb_cb(skb);
> +	at_ingress = skb_at_tc_ingress(skb);
>  	err = nf_ct_handle_fragments(net, skb, zone, family, &proto, &cb.mru);
>  	if (err)
>  		return err;
>  
>  	*defrag = true;
>  	*tc_skb_cb(skb) = cb;
> +	skb->tc_at_ingress = at_ingress;

[Severity: High]
Does restoring tc_at_ingress alone leave the skb in a state that
skb_at_tc_egress() misreads?

skb_at_tc_egress() is:

    return skb->nf_skip_egress && !skb_at_tc_ingress(skb);

nf_skip_egress is also in the headers group. skb_morph() in
inet_frag_reasm_prepare() copies it from the first fragment, just like
tc_at_ingress. __netif_receive_skb_core() sets it around
sch_handle_ingress(), and __dev_queue_xmit() sets it around
sch_handle_egress(). A head queued by act_ct at clsact ingress
therefore carries tc_at_ingress = 1 and nf_skip_egress = 1.

act_ct can also run in a sch_red qevent block. tcf_qevent_init() binds
a shared block, and is_ingress_or_clsact() returns true for any shared
block, so tcf_ct_init() accepts it. In that case act_ct runs from
red_enqueue() via tcf_qevent_handle(). By then __dev_queue_xmit() has
already cleared nf_skip_egress and left the netdev_xmit_skip_txqueue()
save/restore window, so both bits are 0.

Suppose the head was queued at clsact ingress and the last fragment
completes the datagram in red_enqueue(). Before this patch both bits
came back as 1 and skb_at_tc_egress() was false. With this patch
tc_at_ingress is put back to 0 but nf_skip_egress stays 1. So
skb_at_tc_egress() now returns true inside red_enqueue().

A skbedit queue_mapping action later in the same qevent block then
does:

    if (skb_at_tc_egress(skb))
        netdev_xmit_skip_txqueue(true);

This happens outside any save/restore. __dev_queue_xmit() saves the
previous value and writes it back after sch_handle_egress(). Wouldn't
the stale true then stay latched in softnet_data.xmit.skip_txqueue (or
current->net_xmit on PREEMPT_RT)? A __dev_queue_xmit() nested inside
an outer sch_handle_egress(), for example via mirred, would hand it
back to the outer call. The outer call would then skip
netdev_core_pick_tx() and use whatever skb->queue_mapping the outer
packet has.

Separately, and not new with this patch, nf_skip_egress itself is left
at the first fragment's value.

If it stays 1 after red_enqueue() and the skb reaches
__dev_queue_xmit() again, nf_hook_egress() returns early and the
nftables netdev egress chains are skipped. A mirred egress redirect or
a tunnel xmit would get there.

The opposite direction is also possible. The head can be queued with
nf_skip_egress = 0 by red_enqueue(), netfilter PREROUTING or OVS. All
of these use the same IP_DEFRAG_CONNTRACK_IN + zone user for IPv4. If
the datagram is then completed at clsact egress, the bit is cleared.
skb_at_tc_egress() is then false for the rest of the egress hook, and
a mirred redirect runs the target's nf_hook_egress() again.

Should tcf_ct_handle_fragments() save and restore nf_skip_egress
together with tc_at_ingress under CONFIG_NET_EGRESS? Or would it be
cleaner to restore all of the tc/xgress-owned bits as a unit? That way
skb_at_tc_ingress() and skb_at_tc_egress() stay consistent with the
hook that is actually running.

Setting this up needs CAP_NET_ADMIN, but once it is configured the
fragments can come from any remote peer.

[Severity: High]
This isn't a bug introduced by this patch, but is tc_at_ingress the only
state inherited from the first fragment that matters here?

When a non-first fragment completes the datagram,
inet_frag_reasm_prepare() does:

    skb_morph(skb, head);

The skb returned here then also has the first fragment's data buffer and
headroom. It also has that fragment's mac and network header offsets,
mac_len, and the rest of the header group (tc_depth, mark, priority,
tstamp, ...).

After that, inet_frag_reasm_finish() leaves data at the first fragment's
network header:

    skb_push(head, head->data - skb_network_header(head));

tcf_ct_act() computes nh_ofs from the completing fragment before defrag.
It pushes the same value back afterwards:

    nh_ofs = skb_network_offset(skb);
    skb_pull_rcsum(skb, nh_ofs);
    err = tcf_ct_handle_fragments(net, skb, family, p->zone, &defrag,
                                  &skb_is_ours);
    ...
out_push:
    skb_push_rcsum(skb, nh_ofs);

The ip_defrag() queue key is made of these fields:

    saddr, daddr, user (IP_DEFRAG_CONNTRACK_IN + zone), vif, id, protocol

vif is 0 unless an L3 master device is involved. So fragments that act_ct
sees on different hooks, or on different devices in the same zone, end up
in the same reassembly queue.

What happens if the first fragment has less headroom than nh_ofs? Can
skb_push_rcsum() move data below skb->head and hit skb_under_panic()?

A locally generated fragment from raw_send_hdrinc() reserves only
LL_RESERVED_SPACE(dev), which is 16 bytes for Ethernet:

    hlen = LL_RESERVED_SPACE(rt->dst.dev);
    ...
    skb_reserve(skb, hlen);

Suppose the completing fragment passes act_ct in the same zone on the
egress of a device whose L2 header is longer than 16 bytes. Examples are a
GRE device with header_ops, or a VLAN device without tag offload and with
reorder_hdr off. nh_ofs would then be larger than the headroom available.

If there is enough headroom, the pushed bytes are whatever the first
fragment left there, not the header the egress path built.

Take the case this patch fixes: head queued at tc ingress, datagram
completed at clsact egress. Would the pushed bytes be the ingress frame's
Ethernet header, with our own MAC as the destination? For locally built
buffers, would they be uninitialised headroom?

The frame would then be transmitted, refragmented or mirred with stale L2
bytes. In the reverse direction (head queued at egress, datagram completed
at ingress), mac_len and mac_header come from the egress-side skb.

The commit message says:

    With this patch the reproducer shows no KASAN report, and the
    reassembled packet is cloned and redirected as it is when both
    fragments go through the egress hook.

Is this accurate beyond the mirred clone decision? The L2 layout of the
reassembled packet still seems to come from the first fragment.

Triggering this needs CAP_NET_ADMIN and CAP_NET_RAW over the netns, the
same requirement as for the use-after-free fixed here.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216082959.90885-1-z2ad0nam%40gmail.com
