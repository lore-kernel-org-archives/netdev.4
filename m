Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028463;
	b=XOf1VW1BwPCW0m6GYO92Lc59SvvHrRhGh2CtnkDYlB1u5LPciUuvMpNWkYhTt0afiEzm
	 qOfZI5PQcVlcnqikGxjZ5BO2TBdG1Qnm9j+Ck80VY4YT1XCtqrdL9Mxw5pu4Tjs85G3yK
	 6K6DRLr1odR/bP52tPhFsTPwDI8U/xouQ3Ob2nU1A5EID5nwOgDlqGJ8vd+z7j13h7eEb
	 nWjWSDsyx/PlS5GHUFnr+VRC14u5gMtUBwhgXQI5nBrjWUcvXlVgI27Q0IbnYk9obChvi
	 eWtwqQDIjX+sPS+GZ3qlY9g9/GG1Xjh2LVtk8nLzlxLZM6ivlqz1Fi1Xn8ViKqbijCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YGjMQnnfhaozsXbu4YMVvHlQAD1PAYU5LVepR3HjSgw=;
	b=Chx92OHAHtp41S2Ny0irYzz8Fu9eGXWq4bKnpnFuOofn9R3GLkm/vsxcnb3t7UlqscLf
	 zIzlXdL+7beCn1Pq6YP/N+wqUYL07W81PqLv6/lmHO/uuIhjNrPRFDTaWJz74zpCyHWrO
	 BMDjBy8qVkgHGpfnmWFqRvcLQagySEBo7w9REl4FBHeE6AgxkYqIkaxssptbKkHAeLq8F
	 0WBAJ3GTWSKRJjLE4OZNk2iQtqK2fUBtUcuhSE5L/H+DjjzPu5SUZvj6RRCaBs3ojEtR8
	 sPHasmidBHtxiFvteYEyvBax7nZcXb0Fnw+qeptV7uX87sDwc/nr5/vmyyy61ckRxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVknFv64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949F6606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVknFv64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97A71F000DE;
	Wed, 23 Dec 2026 12:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028463;
	bh=YGjMQnnfhaozsXbu4YMVvHlQAD1PAYU5LVepR3HjSgw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VVknFv64wOoCyJk6jKl/vGHJ8eVJsrcI8TxxQa5VVl25BChS/wZalK9/q1YtU1ifd
	 gtO1QBuxut3eEV9j0IM//mXkrzbRA+zp5lfZfiQcwxPy/zMnv5RBnOh/shsx6xoTHn
	 dLs6b96G4iMMzSCFDczxxufx05BsdJysk4OUtkemhYCz5KXvIFFLrUI/wK+Cwt5xy2
	 b9V/DgwuwlWbF9opShZbQ+4y9dWDjs7kqmR4NTM6mU3lO++vH+eD+MoOWS4S+h7mO9
	 R+yjKbmdwQnmB8rz/7PkAB85SjTTZZfARGqIoJQn3y8BTMpPR/xLg0CSmrTGULwPKg
	 GiIJRIECXtdUQ==
Subject: Re: [PATCH net] tipc: reject message whose source address is local
 node's address in tipc_rcv()
From: netdev-bot+sashiko@kernel.org
To: tung.quang.nguyen@est.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com
Date: Wed, 23 Dec 2026 12:21:02 +0000
Message-ID: <179802846223.179043.4059612213361755105@kernel.org>
In-Reply-To: <20261222114233.402555-1-tung.quang.nguyen@est.tech>
References: <20261222114233.402555-1-tung.quang.nguyen@est.tech>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new check in tipc_rcv() (`if (unlikely(in_own_node(net,
  msg_orignode(hdr)))) goto discard;`, net/tipc/node.c:2152-2156) drops…
- [High] The fix only checks the outer link-level header, so a peer can
  still deliver messages with a local or zero source address.
- [Low] The commit carries a Fixes: tag (b97bf3fd8f6a) but describes no
  concrete failure.

--

tipc: reject message whose source address is local node's address in tipc_rcv()

This patch adds checks to tipc_rcv() and tipc_node_bc_rcv(). Both now drop
incoming messages whose msg_orignode() is the local node's address or zero,
before any other processing. The commit message notes that tipc_disc_rcv()
already rejects such discovery messages, but other message types could
still get through tipc_rcv().

> Author: Tung Nguyen <tung.quang.nguyen@est.tech>
> Date:   Tue Dec 22 11:42:07 2026 +0000
>
>     tipc: reject message whose source address is local node's address in tipc_rcv()

[ ... ]

>     tipc_disc_rcv(), which is called by tipc_rcv(), rejects discovery
>     messages whose source uses this node's address. However, code
>     inspection revealed that other message types that use this node's
>     address as source can still pass through tipc_rcv(), which is an
>     unexpected design.

[ ... ]

>     Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")

[Severity: Low]

The commit has a Fixes: tag, but the message describes an "unexpected
design" rather than a concrete failure.

The code does show a failure a peer can trigger. A remote NAME_DISTRIBUTOR
message whose orignode is the receiver's address reaches
tipc_named_rcv()->tipc_update_nametbl(). That path can insert or withdraw
bindings attributed to the local node. With WITHDRAWAL it can kfree_rcu() a
publication that a local socket still links through binding_sock.

The message also doesn't say that the new drops happen before link-level
sequence processing, which is tipc_link_rcv() in tipc_rcv() and
tipc_bcast_rcv() in tipc_node_bc_rcv().

Could the commit message describe the actual impact? That would let stable
backporters tell whether this is a security fix or hardening, and weigh the
regression risk.

> diff --git a/net/tipc/node.c b/net/tipc/node.c
> index d84b0274fefc4..8317f2698499d 100644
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

[Severity: High]

This check, and the matching one added to tipc_rcv() below, only look at
msg_orignode() of the outer header. Are inner messages covered?

Some inner messages never pass through tipc_rcv() again:

  - messages extracted from a MSG_BUNDLER
  - messages reassembled from MSG_FRAGMENTER packets by tipc_buf_append()
  - TUNNEL_PROTOCOL payloads handled by tipc_link_tnl_rcv()

For example:

net/tipc/link.c:tipc_link_input() {
    ...
		while (tipc_msg_extract(skb, &iskb, &pos))
			tipc_data_input(l, iskb, &tmpq);
    ...
}

tipc_msg_extract() and tipc_msg_validate() check the header format only.
Neither looks at the source address.

A peer could wrap a NAME_DISTRIBUTOR WITHDRAWAL in a bundle or fragment
whose outer orignode is the peer's own valid address. The inner orignode
would be the receiver's address, or 0. The outer header passes the new
check, and tipc_named_rcv() then takes the inner value:

net/tipc/name_distr.c:tipc_named_rcv() {
    ...
		node = msg_orignode(hdr);
    ...
}

In tipc_service_remove_publ(), node 0 acts as a wildcard and node == self
matches local publications. Only all_publ and local_publ are unlinked:

net/tipc/name_table.c:tipc_service_remove_publ() {
    ...
		if (p->key != key || p->sk.ref != sk->ref ||
		    (node && node != p->sk.node))
			continue;
		list_del(&p->all_publ);
		list_del(&p->local_publ);
    ...
}

tipc_node_unsubscribe() returns early for the own node, and then
tipc_update_nametbl() frees the publication:

net/tipc/name_distr.c:tipc_update_nametbl() {
    ...
		p = tipc_nametbl_remove_publ(net, &ua, &sk, key);
		if (p) {
			tipc_node_unsubscribe(net, &p->binding_node, node);
			kfree_rcu(p, rcu);
    ...
}

At that point the publication is still on the owning socket's
tsk->publications list through p->binding_sock. Wouldn't tipc_sk_withdraw()
walk freed memory when that socket later unbinds or closes?

The peer can learn the port and key from the normal PUBLICATION
distribution of cluster-scope bindings.

The use-after-free existed before this patch. This patch is meant to reject
exactly this class of source address, though, and the class is still
reachable through one layer of encapsulation.

Should the check also apply to inner messages, for example in
tipc_data_input(), tipc_link_input() or tipc_link_tnl_rcv()? Or should
tipc_named_rcv() and tipc_update_nametbl() reject node == self or 0?

> +
>  	__skb_queue_head_init(&xmitq);
>  
>  	/* If NACK for other node, let rcv link for that node peek into it */
> @@ -2141,6 +2149,12 @@ void tipc_rcv(struct net *net, struct sk_buff *skb, struct tipc_bearer *b)
>  			return tipc_node_bc_rcv(net, skb, bearer_id);
>  	}
>  
> +	/* Discard messages whose source address belongs to local node
> +	 * or is zero
> +	 */
> +	if (unlikely(in_own_node(net, msg_orignode(hdr))))
> +		goto discard;

[Severity: High]

Can this drop legitimate rerouted named messages?

When the destination port on a peer has gone away, tipc_sk_rcv() reroutes
the message through tipc_msg_lookup_dest(). The secondary lookup uses
sk.node = 0, and tipc_nametbl_lookup_anycast() round-robins over all_publ,
so it can return the originating node's own publication:

net/tipc/msg.c:tipc_msg_lookup_dest() {
    ...
	if (sk.node != self)
		msg_set_prevnode(msg, self);
	msg_set_destnode(msg, sk.node);
	msg_set_destport(msg, sk.ref);
    ...
}

This updates prevnode and destnode, but orignode stays the same. A possible
sequence:

  1. Node A sends a cluster-scope named message. The header is
     NAMED_H_SIZE, so word 6 holds orignode = A.
  2. A's round-robin lookup selects B's publication.
  3. On B, the socket is gone. The secondary lookup picks A's
     publication.
  4. B sends the message back with tipc_node_xmit_skb() as a sequenced
     unicast link packet, with prevnode = B, destnode = A, orignode = A.
  5. On A, tipc_rcv() now discards it because msg_orignode(hdr) == self.

Before this patch, A delivered this message to its local socket.

The discard also runs before tipc_link_rcv(), so A never advances rcv_nxt
past this packet. Later packets from B are deferred, A NACKs the gap, and B
retransmits the same packet, which A drops again. Doesn't that continue
until link_retransmit_failure() fires?

net/tipc/link.c:link_retransmit_failure() {
    ...
	if (!time_after(jiffies, TIPC_SKB_CB(skb)->retr_stamp +
			msecs_to_jiffies(r->tolerance * 10)))
		return false;
    ...
}

The link then resets. With a single link between A and B, the node goes
down and every connection between them is aborted.

The outcome also depends on framing. If B bundles the rerouted message,
tipc_msg_try_bundle() takes the outer orignode from the inner prevnode,
which is B:

net/tipc/msg.c:tipc_msg_try_bundle() {
    ...
	tipc_msg_init(msg_prevnode(inner), outer, MSG_BUNDLER, 0, INT_H_SIZE,
		      dnode);
    ...
}

So the bundled copy passes the new check and is delivered, and the
unbundled copy is dropped.

The commit message calls these messages an "unexpected design". Should it
mention this rerouting path and the risk of stalling the link?

> +
>  	/* Discard unicast link messages destined for another node */
>  	if (unlikely(!msg_short(hdr) && (msg_destnode(hdr) != self)))
>  		goto discard;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222114233.402555-1-tung.quang.nguyen%40est.tech
