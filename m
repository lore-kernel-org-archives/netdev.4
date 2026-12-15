Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300854;
	b=AOIy3ah2c0dpa6IVpn5CLEhmpJFM9pTXD1Z/6/PoU/iovrB+Y6CQXyG5pi6zCeJsvZ4J
	 veQ+1PaPa2Pt/s0gpJd5Hp9z20Vphw+pMNX1MdLhKBMIer9i8T3QGVJO9d1W4GZ4Ls472
	 behOBtciiNPesuyMuqHMWyTvb250vZtIXVpaQIa979uU6i19qqRQOiUlEyKBeOUlZURml
	 xx4Nex1VQ5x/yc57mIzbecLOiQg2CyjGOhWldorrc7bq5J9pJO862J/TUcREcn0hmTdXa
	 PktPSLw99uvQSeSiyaqPdaKghsXgz3Xi0Rw6Fi10lMwybqg75c1r5xhH5LcF7EbGV1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300854;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=w7vRHHyz1Vj+xr7eiS1L2AY+ZrmneUdrGMaWzeTEmWA=;
	b=ydvi02/TLx6I8LayY/oItoEJNXaAd/k5YN7CJO2tDyvyojdkgbxFCZzMqoHxk9dXRom7
	 NwWwb5tB9XeY5J54YmdEOUIG2eLEeAzkvJHFVAqzsi8kqSjhmFGCnknPn2+jD2z/V2jcs
	 uEAkaNyCtYoDCyRkFhOfYPxMrI1W0c6VyxTbQzfKwOtYKIT9X9FKPXptRUDGiHWIrP4Of
	 4O2owdI9oQy1YaAsesX4Ejo453kOlr7/WyLBp46kvTFyEAwtBEFLBAyK7+cY9zFQI2IZl
	 TzEgwdYedToUEV2TbJzJMdqTrnxk4rO5WWFWZBp6h1CrFsH848KO7I+M29FF/EWfsRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiJ3f2uJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE4F606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiJ3f2uJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0286B1F00936;
	Tue, 15 Dec 2026 02:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300854;
	bh=w7vRHHyz1Vj+xr7eiS1L2AY+ZrmneUdrGMaWzeTEmWA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GiJ3f2uJJw5zJ888urs+hzr4B/RUh/pnxogf1+0nHIUsUtSdjoFYnLfRkpzkR8KsY
	 rLJbl7z/9V/t9bNLRNxp8UFyuZ7JxRUi6gd7giwOrDgV6BDXCuPki+5dvUidJeQmsq
	 0hF3O3DrxuB6OKIRE7bORr5sBCztSuJauWcEakmMEPODwUf6oHKbh4sQ8m+0zUaR0/
	 M2N5dlIrMbQAUU7zDpREJGCNp4NG5zZdWbMDPy+NRUyTvMpPJZUfOjPEmJp6xipXCw
	 7DiSwHfQF8jVbZMcdwl1Yu9o/xhSUniHWOlvV4Dtw6COUcW70nqM9/qP+IDkfCOptJ
	 gmMWBW6482Ymg==
Subject: Re: [PATCH net-next] tipc: remove dangling link in cluster_scope list
 in tipc_service_delete()
From: netdev-bot+sashiko@kernel.org
To: tung.quang.nguyen@est.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com
Date: Tue, 15 Dec 2026 02:14:13 +0000
Message-ID: <179730085357.3136.296018177827673176@kernel.org>
In-Reply-To: <20261214012221.44583-1-tung.quang.nguyen@est.tech>
References: <20261214012221.44583-1-tung.quang.nguyen@est.tech>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new list_del(&p->binding_node) in tipc_service_delete()
  (net/tipc/name_table.c) takes the self-node TIPC_NODE_STATE…
- [Low] The commit message calls this a fix for 'dangling list entries'
  in nt->cluster_scope but names no consequence, and the current code…

--

tipc: remove dangling link in cluster_scope list in tipc_service_delete()

This patch makes tipc_service_delete() take the self-node TIPC_NODE_STATE
publication off nt->cluster_scope before freeing it with kfree_rcu(). The
commit message says that without this, the entry is left dangling in the
cluster_scope list when the namespace is destroyed.

> - However, code inspection revealed that tipc_service_delete() does not
>   remove self-node TIPC_NODE_STATE publication from the cluster_scope list,
>   leaving dangling list entries:

[Severity: Low]
Can these dangling entries actually be reached?

The only caller of tipc_service_delete() is tipc_nametbl_stop(). Right
after the service loop, it frees the whole name table, including the
cluster_scope list head:

net/tipc/name_table.c:tipc_nametbl_stop() {
    ...
	spin_unlock_bh(&tn->nametbl_lock);

	/* TODO: clear tn->nametbl, implement proper RCU rules ? */
	kfree_rcu(nt, rcu);
}

Only two functions walk cluster_scope: tipc_named_reinit() and
tipc_named_node_up().

tipc_named_reinit() runs under tn->nametbl_lock. It is only reached
through tipc_net_finalize(), and tipc_exit_net() flushes that work with
cancel_work_sync(&tn->work) before calling tipc_nametbl_stop().

If tipc_named_node_up() ran after this point, it would be using a freed
nt in any case.

The commit message names no failure mode (use-after-free, list corruption,
a CONFIG_DEBUG_LIST splat), and there is no Fixes: tag. Could it say
whether this is defensive cleanup, a fix for a reachable bug, or groundwork
for later changes that keep the table alive? That would make the patch
easier to classify for stable.

> diff --git a/net/tipc/name_table.c b/net/tipc/name_table.c
> index 6fda36ab17669..73b032ba2f8d0 100644
> --- a/net/tipc/name_table.c
> +++ b/net/tipc/name_table.c

[ ... ]

> @@ -941,6 +942,13 @@ static void tipc_service_delete(struct net *net, struct tipc_service *sc)
>  	rbtree_postorder_for_each_entry_safe(sr, tmpr, &sc->ranges, tree_node) {
>  		list_for_each_entry_safe(p, tmp, &sr->all_publ, all_publ) {
>  			tipc_service_remove_publ(sr, &p->sk, p->key);
> +			if (p->sr.type == TIPC_NODE_STATE &&
> +			    p->sr.lower == tn->node_addr &&
> +			    p->sr.upper == tn->node_addr &&
> +			    p->key == tn->node_addr &&
> +			    p->sk.ref == 0 && p->sk.node == tn->node_addr)
> +				list_del(&p->binding_node);

[Severity: Medium]
Should this list_del() be done under nt->cluster_scope_lock?

The kernel-doc for struct name_table in name_table.h says:

 * @cluster_scope_lock: lock for accessing @cluster_scope

Both other writers of the list take this lock. For example:

net/tipc/name_distr.c:tipc_named_withdraw() {
    ...
	write_lock_bh(&nt->cluster_scope_lock);
	list_del(&p->binding_node);
	write_unlock_bh(&nt->cluster_scope_lock);
    ...
}

At this point, only tn->nametbl_lock (taken by tipc_nametbl_stop()) and
sc->lock are held.

tipc_named_node_up() drops tn->nametbl_lock before walking the list, and
holds only the read lock during the walk:

net/tipc/name_distr.c:tipc_named_node_up() {
    ...
	spin_unlock_bh(&tn->nametbl_lock);

	read_lock_bh(&nt->cluster_scope_lock);
	named_distribute(net, &head, dnode, &nt->cluster_scope, seqno);
    ...
}

tipc_node_write_unlock() calls it after releasing n->lock. Nothing in
tipc_exit_net() waits for callers that are already running.

Could a walker race with teardown like this?

CPU1 (link up, softirq)
tipc_node_write_unlock()
  tipc_named_node_up()
    read_lock_bh(&nt->cluster_scope_lock)
    named_distribute()
      publ = first entry on cluster_scope

CPU2
tipc_exit_net()
  tipc_nametbl_stop()
    tipc_service_delete()
      list_del(&p->binding_node)    /* next = LIST_POISON1 */

CPU1
      list_next_entry(publ) loads LIST_POISON1
      publ_to_item() dereferences the poisoned entry

Before this patch, such a walker could only see a stale entry. That entry
stayed valid, because the publication is freed with kfree_rcu(). With this
patch, the walker can follow LIST_POISON1 instead.

Would wrapping the list_del() in write_lock_bh(&nt->cluster_scope_lock) and
write_unlock_bh(), the same way tipc_named_withdraw() does, close this
window?

> +
>  			kfree_rcu(p, rcu);
>  		}
>  		rb_erase_augmented(&sr->tree_node, &sc->ranges, &sr_callbacks);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214012221.44583-1-tung.quang.nguyen%40est.tech
