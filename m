Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217153;
	b=REi1VJ6df4I8pjRgdF1TrnQT6dcHOpLaIix6BqX7TRUlNJvQjpJLTBgCpO3wANbJZzC+
	 pAeWkkybxB9h3FamGqMq/6cm7L6o1GCIyL48zvhnWLPpPHbB7RyHadRy+bFVdHP6tUKDg
	 065l3a/qNBwsLc0P0jKtqysUESgbOa8Survp9vhueWVYza8YBb2qXpi+nxXjbC5l9Pw0J
	 u8ki4uyc5dQUD0IXWuObCN0kms2pq9xMD/JPQbnfQDcf1MpPkR9qeGhFJfn9stpnQ7hwp
	 k08hDGB2enckNMytp/aXTySPQJslbdEjNYj6KX2YcRjErS4YRAzwxckPQLjkEQuW1BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217153;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8TiZNd+hp2YFcenxijELIb9umIORyPO9+j4RFGq+6to=;
	b=qjoirpnRDNlpZqCcHdQZX6hHud/gVyZksaieyixnN0UDqyHQtn4Z2EBqDucuJzKWbK2r
	 q2ydJ2wgi8rZfjgajYpwNp9FkGtYOAzauwUbQEnhC9SW8rf7VV3cOtVEKsjoESu3axOi/
	 pgpRvlnKlT3fFbpqBdwkvM8+eQl2WR3DBDXzZNJJvhmHreLPqgGIqMmr3RMHF14UFsQ4V
	 tH+O+4+QZwG/Beyyt7m3df00OqByt5d61FfU0Mscn6OuMyp0F3dOQ0maGTVr3c3f4TjUx
	 TVLTcGDNSW1ODQd9NadxlK+hXa5HHbMgFkBUmBWL/R4mL+YzQCGdHsmCv+9ABO4UHkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb9JjDN4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FCF606A329
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 13:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb9JjDN4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C1E1F00896;
	Wed,  2 Dec 2026 13:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217153;
	bh=8TiZNd+hp2YFcenxijELIb9umIORyPO9+j4RFGq+6to=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Tb9JjDN4roi5J0nzhhJpqtPBxWvjeIe+KLLiJQc7AR9wv/SWwKIHOibmcUXUDsjbH
	 XDplp7hznwJliM1lfs9BdTf/CQhfY01JWYLBqF4CT1nzwIyQZXVNTfD44HTkVQ5Fgh
	 rLXfQwtP5ExN1odG3ae0bgmAQmUnobfNzfuwyAhjDiV0ewlR6imBz/L1nT4544i194
	 n3IvM5Nr/cKR6LtxLRUL3DLwUQoJUhpOeEB8/6qamVSdFx0szRlmtrtRUk94Za98MQ
	 /+goW33PVjV2kz6M0zj/USkt5h9fPMs4BQ4i/RsGoEOBSJosLovPiwLEdColUT406L
	 ATMqShfc9n89w==
Subject: Re: [PATCH 19/22] xfrm: Serialize device state teardown
From: netdev-bot+sashiko@kernel.org
To: steffen.klassert@secunet.com
Cc: davem@davemloft.net, kuba@kernel.org, herbert@gondor.apana.org.au,
 netdev@vger.kernel.org
Date: Wed, 02 Dec 2026 13:12:32 +0000
Message-ID: <179621715233.3146.12822374373454454587@kernel.org>
In-Reply-To: <20261201124252.1163254-20-steffen.klassert@secunet.com>
References: <20261201124252.1163254-20-steffen.klassert@secunet.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix for a NULL device in xfrm_dev_direct_output() only
  checks a local snapshot, so the NULL dereference is still reachable.
- [Medium] xfrm_dev_state_flush() can return while a state on
  xfrm_state_dev_gc_list still has xso->dev == dev, its driver SA and…

--

xfrm: Serialize device state teardown

This commit makes xfrm_dev_state_free() claim the device by clearing
xso->dev under x->lock and xfrm_state_dev_gc_lock. With that, only one
caller unlinks the state and drops the netdev reference. The device flush
now takes a state reference before collecting states from the device GC
list, and xfrm_dev_offload_ok() rejects offloaded states that have no
device.

Link: https://lore.kernel.org/netdev/20260908224854.1591115-1-kuba@kernel.org/

> diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
> index f153bf695b9dd..3bbb970cd337f 100644
> --- a/net/xfrm/xfrm_device.c
> +++ b/net/xfrm/xfrm_device.c
> @@ -422,11 +422,11 @@ bool xfrm_dev_offload_ok(struct sk_buff *skb, struct xfrm_state *x)
>  	int mtu;
>  	struct dst_entry *dst = skb_dst(skb);
>  	struct xfrm_dst *xdst = (struct xfrm_dst *)dst;
> -	struct net_device *dev = x->xso.dev;
> +	struct net_device *dev = READ_ONCE(x->xso.dev);
>  	bool check_tunnel_size;
>  
>  	if (!x->type_offload ||
> -	    (x->xso.type == XFRM_DEV_OFFLOAD_UNSPECIFIED && x->encap))
> +	    (x->xso.type == XFRM_DEV_OFFLOAD_UNSPECIFIED ? !!x->encap : !dev))
>  		return false;
>  
>  	if ((!dev || dev == xfrm_dst_path(dst)->dev) &&

[Severity: High]
The commit message says this check stops xfrm_output() from using "the
NULL device in xfrm_dev_direct_output()". Only the local snapshot of
x->xso.dev is checked here, so is that window really closed?

Nothing that runs after this check receives the snapshot. Take a tunnel
mode packet offload state with !skb->sk. xfrm_output() calls
xfrm_dev_direct_output(), which runs the LOCAL_OUT hooks and then loads
the pointer again:

net/xfrm/xfrm_output.c:xfrm_dev_direct_output() {
    ...
	err = skb_dst(skb)->ops->local_out(net, sk, skb);
	if (unlikely(err != 1))
		return err;
    ...
	skb->dev = x->xso.dev;
	__skb_push(skb, skb->dev->hard_header_len);
	return dev_queue_xmit(skb);
}

The driver callback at the end of xfrm_dev_offload_ok() is also passed x
rather than dev. For bonding, bond_ipsec_offload_ok()->bond_ipsec_dev()
loads the pointer again and dereferences it without a NULL check. This
happens for crypto offload as well:

drivers/net/bonding/bond_main.c:bond_ipsec_dev() {
	struct net_device *bond_dev = xs->xso.dev;
    ...
	bond = netdev_priv(bond_dev);
	if (BOND_MODE(bond) != BOND_MODE_ACTIVEBACKUP)
		return NULL;
    ...
}

The bond_ipsec_dev() re-read predates this patch. It is the same NULL
device use that the commit message says is handled.

Now that xso->type stays set after detach, can this sequence oops?

CPU1 (TX)                           CPU2 (NETDEV_DOWN/UNREGISTER)
xfrm_dev_offload_ok()
  dev = READ_ONCE(x->xso.dev)
  /* non-NULL, check passes */
                                    xfrm_dev_state_flush()
                                      xfrm_dev_state_free()
                                        WRITE_ONCE(xso->dev, NULL);
xfrm_output()
  xfrm_dev_direct_output()
    skb->dev = x->xso.dev;   /* NULL */
    skb->dev->hard_header_len

xfrm_dev_state_free() clears the pointer under x->lock and
xfrm_state_dev_gc_lock. The TX path takes neither lock.

A later patch in this series, "xfrm: Wait for an RCU grace period before
freeing device state", adds synchronize_rcu() before
xfrm_dev_state_free() in the flush. That makes the window smaller but
does not close it. xso->dev is cleared after the grace period rather than
unpublished before it.

A TX user that holds a counted bundle dst taken before the delete can
still enter xfrm_output() in a new RCU section after the grace period.
Two examples:

- a forwarded packet that is NF_QUEUE'd and reinjected later
- a UDP sender that sleeps while copying user data after its route
  lookup

Could dev be read once and passed down to xfrm_dev_direct_output() and
the driver callbacks? Alternatively, it could be checked again at each
use, or TX users could be kept from reaching x before xso->dev is
cleared.

> diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
> index 9c101be250ee8..6f98c5c1a823a 100644
> --- a/net/xfrm/xfrm_state.c
> +++ b/net/xfrm/xfrm_state.c

[ ... ]

> @@ -1012,21 +1021,29 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
>  
>  	mutex_lock(&xfrm_state_gc_mutex);
>  	spin_lock_bh(&xfrm_state_dev_gc_lock);
> -restart_gc:
>  	hlist_for_each_entry_safe(x, tmp, &xfrm_state_dev_gc_list, dev_gclist) {
>  		xso = &x->xso;
>  
>  		if (xso->dev == dev) {
> -			spin_unlock_bh(&xfrm_state_dev_gc_lock);
> -			xfrm_dev_state_free(x);
> -			spin_lock_bh(&xfrm_state_dev_gc_lock);
> -			goto restart_gc;
> +			if (!refcount_inc_not_zero(&x->refcnt))
> +				continue;

[Severity: Medium]
Can xfrm_dev_state_flush() return while a state on
xfrm_state_dev_gc_list still has xso->dev == dev, along with its driver
SA and its netdev reference?

This skip assumes the state GC already owns any state whose refcount is
zero, and that xfrm_flush_gc() at the end will wait for it. However,
xfrm_state_put() drops the refcount to zero before __xfrm_state_destroy()
queues the state and schedules the work:

xfrm_state_put()
  refcount_dec_and_test(&x->refcnt)   /* refcnt is now 0 */
  __xfrm_state_destroy()
    spin_lock_bh(&xfrm_state_gc_lock);
    hlist_add_head(&x->gclist, &xfrm_state_gc_list);
    spin_unlock_bh(&xfrm_state_gc_lock);
    schedule_work(&xfrm_state_gc_work);

If the flush walks the dev GC list between those two points, it skips
the state. xfrm_flush_gc() then calls flush_work() on a work item that is
neither pending nor running, so it returns at once.

Before this patch, the flush freed the device state of every matching
entry regardless of its refcount. Here the GC later calls
xdo_dev_state_free() on a device the flush has already reported as
clean. For unregister, netdev_wait_allrefs_any() has to wait for the
reference.

The later patch "xfrm: Wait for an RCU grace period before freeing device
state" only handles the case where the flush itself drops the last
reference. This skip is still there at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201124252.1163254-2-steffen.klassert%40secunet.com
