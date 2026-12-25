Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189042;
	b=qTnJ3YliB59BI9Aj1DhA0Jk73o1KQwNqPxsF9mJh9oJqJmyCHLev3G02eD0wm21akq4M
	 7C2FlsJbHX2+HsjzH/e1HEUoDo2p8U0KsGmcupVyEoiDnE+oDsUNj5CO+oE/iaSj9wj9h
	 UtdX3ADwWryBbhmdUVCLPKgnk4yk0EmPipTTlG1Uiy3RwWBRbpBFiGxBxSU1WUQTA3Io3
	 oTX1DkeNEJ1Io8FBUsOJcq30NuYs+YqiSDGu8zvRciIDB8Hk4xGWx3nAWYj1ai1PeWpYS
	 im1XNoZ86C0xAg690IU3urjl66yZOwMh9SzyRYO4mQ+00ePlXOMGDT8j+9drrTn15JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189042;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sNFd1fifsZ6toaZApVMTvVIkaQGP+BEWvv3yTg7Hnik=;
	b=wDIxX0zLb1ViN1tm+v+Xa0QVFeYQJzU8nb1RtRzzwhhFhu/0ZMkdFOqow5ixI+wM2w7R
	 lh66wCXHXRokRNc6hU1vG2LXTPpYBW9TaA/H37iPcpdI+P3Ob4byxI/WmUeRzoYuEAO3y
	 RLNcsC3Ruofwlf+n4g5qZ7cCziI1/nufj0pH3GTTLo+9ttOxxrA2REpSi/S/Fq794PRiN
	 bFLlpxlmCtZlPr6h7yRacX64z15L5LxmK3eeXDRHeoUanTtUAFyPd1LZ2ErXxvZQPTH9x
	 jJ06ua/SUdEfaTwrOXNMbrvLlFfGdvakRTr22efkl6FnpsFF6VX6zaviNrll1FyLZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah582inu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C54606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah582inu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3EBA1F000DA;
	Fri, 25 Dec 2026 08:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798189042;
	bh=sNFd1fifsZ6toaZApVMTvVIkaQGP+BEWvv3yTg7Hnik=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ah582inuhrZyQxv3C3z/jbuP8neBI+FGtY4WmlMXnXpJ0vKpJ7VfLfxGsua6qmA7V
	 7ejpVXLrPLdQDilrjlpjF0ijN3kGJS6obRQUuW2qBDlnPKR32KIXsk6olVeiDnxT/T
	 4VDVoEpv2rCMQk2dGv1Ish1ELIXCqkLrqpAAKSN5a89DnaYXOKeecqiqFhKLOOlnqQ
	 HWFGvVVSKKy5+B+3TUUR1nd9nFT3OzACZImfTkQZ60DUFPdSJtoArskq9P80pbAXXG
	 BzNV1hWGDL0Ax8p3xbcg3EB/EExOVFo0+Z4YM/hxa06nAez+AWpg9G67AxL1HcFyt0
	 dAm3M7zbr70LQ==
Subject: Re: [PATCH net v2] tipc: reject message whose source address is local
 node's address in tipc_rcv()
From: netdev-bot+sashiko@kernel.org
To: tung.quang.nguyen@est.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com
Date: Fri, 25 Dec 2026 08:57:21 +0000
Message-ID: <179818904134.179043.17528316271390632396@kernel.org>
In-Reply-To: <20261224083237.165750-1-tung.quang.nguyen@est.tech>
References: <20261224083237.165750-1-tung.quang.nguyen@est.tech>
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

Critical: 0 · High: 1 (1) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new source checks in tipc_rcv() and tipc_node_bc_rcv()
  (net/tipc/node.c) look only at the outer TIPC header, so the use-…
- [Medium] The rerouted-message exemption in tipc_rcv()
  (net/tipc/node.c:2155-2158) is too broad.
- [Medium] The new check in tipc_rcv() and tipc_node_bc_rcv() compares
  msg_orignode() with tn->node_addr once, at arrival.
- [Low] The commit message does not match the code in tipc_rcv()
  (net/tipc/node.c).

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  tipc_link_input() (net/tipc/link.c) leaks skbs that a remote peer can…

--

tipc: reject message whose source address is local node's address in tipc_rcv()

This commit makes tipc_rcv() and tipc_node_bc_rcv() discard messages whose
originating node is the local node or zero. The unicast path exempts named
data messages that carry a non-zero reroute count. Checking the source of
inner messages in bundles, fragments and tunnel messages is deferred to
separate patches.

> Reject invalid source addresses in tipc_rcv() and its broadcast
> message handler, tipc_node_bc_rcv(), by discarding messages whose
> source address belongs to the local node or is zero before they reach
> the link layer.

[Severity: Low]
This isn't a bug, but does this paragraph match the code in tipc_rcv() in
net/tipc/node.c?

The code lets one class of these messages through to the link layer:

	if (msg_isdata(hdr) && msg_named(hdr) &&
	    !msg_errcode(hdr) && msg_reroute_cnt(hdr))
		goto dest_check;

The exemption is only mentioned in the v2 notes below the --- line, which are
not part of the commit.

It is needed because tipc_msg_lookup_dest() on a peer can reroute a named
message back to its origin, leaving orignode unchanged:

net/tipc/msg.c:tipc_msg_lookup_dest() {
	...
	msg_incr_reroute_cnt(msg);
	if (sk.node != self)
		msg_set_prevnode(msg, self);
	...
}

Could the changelog describe the exemption, the reroute case that requires it,
and the fact that it relies on header bits set by the sender?

> diff --git a/net/tipc/node.c b/net/tipc/node.c
> index d066fd95c2a35..7ab29d211e4f9 100644
> --- a/net/tipc/node.c
> +++ b/net/tipc/node.c
> @@ -1890,6 +1890,14 @@ static void tipc_node_bc_rcv(struct net *net, struct sk_buff *skb, int bearer_id
>  	u32 dnode = msg_destnode(hdr);
>  	struct tipc_node *n;
>  
> +	/* Discard messages whose source address belongs to local node
> +	 * or is zero
> +	 */
> +	if (unlikely(in_own_node(net, msg_orignode(hdr)))) {
> +		kfree_skb(skb);
> +		return;
> +	}
> +

[ ... ]

> @@ -2141,6 +2149,18 @@ void tipc_rcv(struct net *net, struct sk_buff *skb, struct tipc_bearer *b)
>  			return tipc_node_bc_rcv(net, skb, bearer_id);
>  	}
>  
> +	/* Discard messages whose source address belongs to local node
> +	 * or is zero, and they are not rerouted messages
> +	 */
> +	if (unlikely(in_own_node(net, msg_orignode(hdr)))) {

[Severity: High]
Can the use-after-free described in the changelog still be reached with one
layer of encapsulation?

This check, and the matching one in tipc_node_bc_rcv(), only look at the outer
header. A peer with an established link could send a MSG_BUNDLER, a
MSG_FRAGMENTER train or a TUNNEL_PROTOCOL message with its own valid address
in the outer header. The inner NAME_DISTRIBUTOR WITHDRAWAL could then carry an
orignode equal to the receiver's address, or zero.

For a bundle, the inner message is delivered without a source check:

tipc_rcv()
  tipc_link_rcv()
    tipc_link_input()
      tipc_msg_extract()
      tipc_data_input()
        skb_queue_tail(l->namedq, skb);

Reassembled fragments in tipc_link_input() and tunnelled messages in
tipc_link_tnl_rcv() reach tipc_data_input() in the same way.

tipc_named_rcv() in net/tipc/name_distr.c then trusts the inner orignode:

	node = msg_orignode(hdr);
	...
	tipc_update_nametbl(net, item, node, msg_type(hdr));

and the WITHDRAWAL branch of tipc_update_nametbl() frees the local
publication:

	p = tipc_nametbl_remove_publ(net, &ua, &sk, key);
	if (p) {
		tipc_node_unsubscribe(net, &p->binding_node, node);
		kfree_rcu(p, rcu);

The publication is still linked through binding_sock and binding_node at that
point, so a later walk of tsk->publications in tipc_sk_withdraw() would
dereference freed memory.

A zero inner orignode also works, because tipc_service_remove_publ() treats
node == 0 as a wildcard:

	(node && node != p->sk.node))

The changelog defers inner message checks to separate patches, but no such
patch is present here.

Would an in_own_node(net, node) check in tipc_named_rcv() cover the direct,
bundled, fragmented, tunnelled and broadcast cases in one place?

[Severity: Medium]
Is checking orignode once at arrival enough when the message can be parked in
n->bc_entry.namedq and used later?

in_own_node() compares against tn->node_addr. After the address trial period
ends, node_addr stays 0 until tipc_net_finalize_work() gets rtnl_lock and
tipc_net_finalize() runs. In that window only orignode == 0 is rejected here,
so a message with orignode == tn->trial_addr is accepted.

tipc_disc_addr_trial_msg() already lets regular discovery messages through at
that stage, so a peer node and link can be created while self is 0.

Could this sequence happen with a crafted peer?

  trial period ends, node_addr == 0
  peer sends a discovery request, then a link ACTIVATE_MSG
  peer sends a non-bulk, non-legacy WITHDRAWAL with
      orignode == trial_addr, destnode == 0
  tipc_rcv() accepts it and it waits in namedq, as *open is false
  tipc_net_finalize()
      sets node_addr
      tipc_named_reinit() moves local publications to the new address
  peer sends the last bulk message, which opens the queue
  tipc_named_rcv()
      tipc_update_nametbl() matches a local publication and frees it
      while it is still linked

I have not shown at runtime that the packets fit in this window, but I found
no structural barrier, and rtnl_lock contention would lengthen it.

Would re-checking in_own_node(net, node) in tipc_named_rcv() under
nametbl_lock close this as well?

> +		if (msg_isdata(hdr) && msg_named(hdr) &&
> +		    !msg_errcode(hdr) && msg_reroute_cnt(hdr))
> +			goto dest_check;

[Severity: Medium]
Should this exemption in tipc_rcv() also apply when orignode is zero?

in_own_node() in net/tipc/addr.h is true for both cases:

	return addr == tipc_own_addr(net) || !addr;

A peer can send a TIPC_NAMED_MSG data message with orignode = 0, errcode = 0,
a non-zero reroute count, destnode = self and its own valid prevnode. That
message passes, although the comment above says zero sources are discarded.
tipc_node_bc_rcv() rejects a zero source unconditionally.

A genuine reroute does not appear to need this. tipc_msg_lookup_dest() leaves
orignode untouched, so a message returning to its sender has orignode == self
and a reroute count of 1.

If the message is a SYN to a listening socket, tipc_sk_filter_connect()
accepts it, and tipc_accept() in net/tipc/socket.c uses the zero address as
the peer node:

	tipc_sk_finish_conn(new_tsock, msg_origport(msg), msg_orignode(msg));

tipc_node_add_conn() then returns early without tying the connection to the
real peer. tipc_node_xmit() loops the accept ACK and later traffic back to a
local port number chosen by the remote sender.

Could the exemption require msg_orignode(hdr) == self, and perhaps a reroute
count of exactly 1?

Even then, all the tested fields are set by the sender, so a peer could still
make named data or SYN messages appear to come from the local node. Is that
remaining gap acceptable?

> +
> +		goto discard;
> +	}
> +
> +dest_check:
>  	/* Discard unicast link messages destined for another node */
>  	if (unlikely(!msg_short(hdr) && (msg_destnode(hdr) != self)))
>  		goto discard;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
tipc_link_input() in net/tipc/link.c leak the inner skb when
tipc_data_input() returns false?

tipc_data_input() neither queues nor frees the skb for these users:

	case MSG_BUNDLER:
	case TUNNEL_PROTOCOL:
	case MSG_FRAGMENTER:
	case BCAST_PROTOCOL:
		return false;

tipc_link_input() ignores the return value in the bundle loop:

	while (tipc_msg_extract(skb, &iskb, &pos))
		tipc_data_input(l, iskb, &tmpq);

The next tipc_msg_extract() call starts with *iskb = NULL, so the last
reference to the unconsumed skb is lost.

The fragment branch has the same problem with the reassembled skb:

	if (tipc_buf_append(reasm_skb, &skb)) {
		l->stats.recv_fragmented++;
		tipc_data_input(l, skb, inputq);

tipc_msg_extract() does not validate the inner user, so a peer with an
established link could repeat this without limit by sending bundles that
contain such inner messages. The new source checks do not affect this, since
the outer source address is valid.

Should both callers free the skb when tipc_data_input() returns false?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224083237.165750-1-tung.quang.nguyen%40est.tech
