Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106991;
	b=wHeBp6lPPwdlT990h6UjwYgyruaQKgoZ4LmrA4piV3eLusLxHpoQwWMHhCRacwR8j4zQ
	 DtNuLy3HhhDcSk18x1iUjKYJCl8Hl9ExZMLSH8swzFITREW8bqBl9M6mTSSkKqO5aEB/2
	 +nSZnY91dNKM+4LjHJTmKBk1tvVVJiqBJHbUUYg7D1BsW2/03h6zupZLXc6nmo9X2ziKH
	 GaWgsGYzNUftEnMXfUe8T4M2uf+jrsJ7fUcBakPA9d370mlZpGJzd3cuImOBKqmRDHmft
	 5GMnPPs4jGGN7sBJTweUaJHrFhvVbqswJTuWlkXH7p0QsMRwDx45fqlIxkQjpk8BMEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106991;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HG0JZjM2aJE6MHrUm7LJCyRvPhWqyJBVWOMxF51tJJI=;
	b=Sgr84IOfNteI8wpdkGfhm95McI2QA0fK5jtNU+k+/d4bl2guk2mrXZr9XGRQt8my4aiH
	 J/nVHOigKI0E5lBKc7uhkG5Bue2TynxuX7Ab0UChahqjSWm1XOhzat63CI6YbIcY9WHe+
	 CML1rfIERjUDM3WSa5dvQGbM31Tq+5f03nbwzU4a/lhQZn09gMDMgO2nW/N6Qkf2hVx1y
	 AZtbWWceH551quSq7ukdIFGls2kG0dOkXFh1XlbaoyFP4BWARWTIGSgRQl1Ip9lVosXBJ
	 r9R86+9SCyT6T3YF6xfWIUuKZxnNVxHs8e0rp2c1E+V3gg2utZcTAfMQ2I2XCxNMEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Klm06NGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7841F606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Klm06NGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7E21F000D9;
	Thu, 24 Dec 2026 10:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106991;
	bh=HG0JZjM2aJE6MHrUm7LJCyRvPhWqyJBVWOMxF51tJJI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Klm06NGi2RcAxV3tmLYYRMneqhVdlEqSIfCOzRFf7jbqglxuF7OGSbK6ROQvtsfYF
	 enzCKyttMePljM0Mwr9mtBhNyo3uvTpQoZMNzAFZC9cvHEa9cP+PK48ZYixv7W9px6
	 JX2O/10L1xBXnXz1GZ7IT89TkPO9oyYTtHzdqLT0bNESqi1euTispcS1OjAL4wqRJR
	 TavbIsO0p8zCqDKSMp/0WNZjiky+/wJDJwtC93/LbLFFx4a4ijTHMcooyVSLqQFx4z
	 Ha0D4Gk+5IfhGp6FUIpvOItgjDYVMAbBrL+4WsGhAyO5HxF3Oz7gXlM9rA7CR/Jn/O
	 4bs0rbv2mLMpg==
Subject: Re: [PATCH net] tipc: don't distribute an empty bulk publication list
From: netdev-bot+sashiko@kernel.org
To: zhenwenliang@google.com
Cc: netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net,
 jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Date: Thu, 24 Dec 2026 10:09:50 +0000
Message-ID: <179810699004.179043.8709515198370154910@kernel.org>
In-Reply-To: <20261221100715.2136192-1-zhenwenliang@google.com>
References: <20261221100715.2136192-1-zhenwenliang@google.com>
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

- [High] The patch removes the NULL dereference but leaves the peer's
  name-distribution stream unopened, so the commit message's claim that…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it causes the
  same desync through a path the patch leaves alone.

--

tipc: don't distribute an empty bulk publication list

This commit adds an early return to named_distribute() for an empty bulk
publication list. It also makes tipc_named_node_up() skip tipc_node_xmit()
in that case. The goal is to avoid a NULL pointer dereference when
tipc_net_finalize() fails to publish TIPC_NODE_STATE and cluster_scope is
still empty when a peer comes up.

> diff --git a/net/tipc/name_distr.c b/net/tipc/name_distr.c
> index 1dfe8475a75dc..72cee5c09c9df 100644
> --- a/net/tipc/name_distr.c
> +++ b/net/tipc/name_distr.c
> @@ -192,6 +192,8 @@ static void named_distribute(struct net *net, struct sk_buff_head *list,
>  		skb_trim(skb, INT_H_SIZE + (msg_dsz - msg_rem));
>  		__skb_queue_tail(list, skb);
>  	}
> +	if (skb_queue_empty(list))
> +		return;
>  	hdr = buf_msg(skb_peek_tail(list));
>  	msg_set_last_bulk(hdr);
>  	msg_set_named_seqno(hdr, seqno);

[Severity: High]
When cluster_scope is empty, this returns before msg_set_last_bulk() and
msg_set_named_seqno() run. tipc_named_node_up() then skips
tipc_node_xmit() entirely. Does that leave the peer's name distribution
stream for this node unopened for good?

On the receiving side, tipc_named_dequeue() is the only place that sets
named_open and named_rcv_nxt:

net/tipc/name_distr.c:tipc_named_dequeue() {
    ...
		if (msg_is_last_bulk(hdr)) {
			*rcv_nxt = seqno;
			*open = true;
		}
    ...
}

Later publications and withdrawals from this node are built by
tipc_named_publish() and tipc_named_withdraw(). Those messages get a
seqno from nt->snd_nxt++ and the non_legacy flag, but no bulk flag.

On the peer they fail both of these checks:

		if (msg_is_bulk(hdr) || msg_is_legacy(hdr)) {
		...
		if (*open && (*rcv_nxt == seqno)) {

They are freed only when less(seqno, *rcv_nxt) is true, and that never
happens for seqnos in the half window above rcv_nxt. Wouldn't they stay
in bc_entry.namedq until node_lost_contact() purges it?

If so, the peer's name table stops learning about this node's services.
Also, a local user who keeps binding and unbinding cluster scope services
would grow the peer's namedq without limit. tipc_named_rcv() walks and
skb_linearize()s that whole queue in softirq for every NAME_DISTRIBUTOR
message.

This also seems to contradict the commit message:

  "With this patch the same injected failure is harmless and the link
  comes up."

Would it be better to still send a PUBLICATION with zero items, marked
last_bulk and carrying the starting seqno? named_prepare_buf() accepts a
size of 0, and tipc_named_rcv() already handles a count of 0:

		count = msg_data_sz(hdr) / ITEM_SIZE;
		while (count--) {

Another option is to make sure TIPC_NODE_STATE always ends up in
cluster_scope. Either option would replace skipping the transmit rather
than add to it.

> @@ -219,7 +221,8 @@ void tipc_named_node_up(struct net *net, u32 dnode, u16 capabilities)
>  
>  	read_lock_bh(&nt->cluster_scope_lock);
>  	named_distribute(net, &head, dnode, &nt->cluster_scope, seqno);
> -	tipc_node_xmit(net, &head, dnode, 0);
> +	if (!skb_queue_empty(&head))
> +		tipc_node_xmit(net, &head, dnode, 0);
>  	read_unlock_bh(&nt->cluster_scope_lock);
>  }

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but a
non-empty list can also reach this point without a last_bulk marker. In
named_distribute(), a GFP_ATOMIC failure in the middle of the loop
returns early:

			skb = named_prepare_buf(net, PUBLICATION, msg_rem,
						dnode);
			if (!skb) {
				pr_warn("Bulk publication failure\n");
				return;
			}

Suppose cluster_scope holds more publications than fit in one MTU sized
buffer. Then at least one full buffer is already queued when this
happens. The early return also skips the msg_set_last_bulk() and
msg_set_named_seqno() calls at the end of named_distribute().

Those buffers pass the new !skb_queue_empty() check and are transmitted.
On the peer, tipc_named_dequeue() returns them through the msg_is_bulk()
branch but never sees a last_bulk message. named_open stays false, or
rcv_nxt keeps a stale value.

Could this cause the same stuck namedq and name table desync as the
empty list case? Always sending a final message marked last_bulk, empty
if needed, would seem to cover both cases.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221100715.2136192-1-zhenwenliang%40google.com
