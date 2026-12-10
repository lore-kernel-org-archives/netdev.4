Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869523;
	b=oRQginKgVbyjvqKeAqCJVS7VAg34qkAzC1AVnQ7JORAnwwCwMsCSchmmGSecKc5D4owR
	 sRc5MDajaXg2gsl4H1F/EViaYylsHc0swHXxLXgmYB1/6OA5PVVPRl2tCA0Vygu+ft+eW
	 k0yXMHapo406ouJLbNQqlP9h+QSaWD9EprC5FrQqs03ZOVi9+QhOKxDdA6RHji1yYmgjB
	 KqBYM0c2lsBpQp/7L7wLgkS9Hbb537OPEeLVfIfn5HNmfEPyY8SDfUGVB9SxFmgND1/pH
	 FkiCOY6zYT0fzy1Q/WOWZJMsvPPD4UZrSByI0yVySL4TE0bDMQnMKg6bLkvwc7GwL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869523;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PZWUFKY3bI9tRzVy6dzpHIOmxujwtcb/bX6z3sxfs24=;
	b=xEW+IrjtSCXqjKKcf2BL720+Dxds/tlfylpg4S6pzQR8ayBeIVlQceAdDkpP+0rWEEmb
	 levhNJ6Qcm955vzbyrBxoaA7SzIJvZHiCDs9U1+aAMW3zU8I2OKI8DAnOeCjCR+Ckk9hb
	 3XjjZyPOpnkuV9YS/kJReA2Cr9pSFPBcmyZbuMxmq75T8Y18ViAvZG8YrbRG2Jk1CoFMw
	 KgyaTxeP03KKRoGC4f4skeuwWUr6s3ic4nieGQskol9z87YoMc/+4FSQW4A3d8s0CaIn/
	 BgN75+Inn0lhxy6NdimCwrxyl6FzV09KjeiB3/p6kOieybsT8dZ3euus1PD/9qvXMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6pRvCK2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C202C606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6pRvCK2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253A11F00936;
	Thu, 10 Dec 2026 02:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869523;
	bh=PZWUFKY3bI9tRzVy6dzpHIOmxujwtcb/bX6z3sxfs24=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z6pRvCK27+Bs9tgbH+l97R5v1QDDUJo+PdsNRSeZno34m6iRYG6LRh6qCihW5JOTM
	 N3e1LaoGIVr8HxPgtwhJxwpfWWHHsdtd4mTCllUEM/q7TmxslxD8Oghxl2Ur53CC5W
	 hmYokyu/Z/MwQiBMbMnuawWtTYlgvlYi/hrRacPvpWgPTtunw/fWbpJAxSqu39LQIo
	 0L5R76d+Ed/IUCA1D/Fr5iVX8Bx+EyeRiaH5d3mlM094nXV14eZHGrczwpk+8knX5P
	 k0snO1vIZvqszor+b5tWrBpdp3sB2fCmS3WpcL/o1eAwuQGoXh3eLyta68YWg/kWmP
	 mnbvA4afFwP4w==
Subject: Re: [PATCH net-next v2] net: qualcomm: rmnet: wait for RCU grace
 period before relinking endpoint
From: netdev-bot+sashiko@kernel.org
To: 18983559317@163.com
Cc: subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 02:25:22 +0000
Message-ID: <179686952268.3148.16284832476043913256@kernel.org>
In-Reply-To: <20261208022214.15031-1-18983559317@163.com>
References: <20261208022214.15031-1-18983559317@163.com>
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

- [Medium] The commit message describes reader-visible defects that this
  data structure cannot produce, and the patch carries a Fixes: tag that…
- [Low] rmnet_changelink() now calls a plain synchronize_rcu() while
  holding the RTNL mutex.

--

net: qualcomm: rmnet: wait for RCU grace period before relinking endpoint

This patch adds a synchronize_rcu() call to rmnet_changelink(). The call
sits between removing the endpoint from its old muxed_ep[] bucket and
adding it back to the new one. The stated goal is to keep concurrent
rmnet_get_endpoint() readers from following the relinked node into the
new bucket.

> Re-inserting a live RCU list node in place violates RCU traversal rules:
> concurrent readers in rmnet_get_endpoint() walking the old bucket via
> hlist_for_each_entry_rcu() can follow the overwritten ep->hlnode.next
> pointer into the new bucket and miss subsequent endpoints in the old
> bucket, as well as observe the updated ep->mux_id while still traversing
> the old bucket.

[ ... ]

> Fixes: 23790ef12082 ("net: qualcomm: rmnet: Allow to configure flags for existing devices")

[Severity: Medium]
Can this sequence happen, given how muxed_ep[] is filled?

port->muxed_ep[] is indexed directly by mux_id. Duplicate IDs are
rejected under RTNL, both when the device is created and in changelink:

drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c:rmnet_vnd_newlink() {
    ...
	if (rmnet_get_endpoint(port, id)) {
		NL_SET_ERR_MSG_MOD(extack, "MUX ID already exists");
		return -EBUSY;
	}
    ...
}

drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c:rmnet_changelink() {
    ...
			if (rmnet_get_endpoint(port, mux_id)) {
				NL_SET_ERR_MSG_MOD(extack,
						   "MUX ID already exists");
				return -EINVAL;
			}
    ...
}

So each bucket holds at most one endpoint, and the destination bucket is
always empty when the move happens. That means:

- The old bucket has no later endpoints that a reader could miss.

- hlist_add_head_rcu() sets ep->hlnode.next to the first entry of the
  empty bucket, which is NULL. That is the value it already had, so a
  reader still on the old bucket stops at NULL and never walks into the
  new bucket.

- A reader that sees the new mux_id fails this check in
  rmnet_get_endpoint() and returns NULL:

	hlist_for_each_entry_rcu(ep, &port->muxed_ep[mux_id], hlnode,
				 lockdep_rtnl_is_held()) {
		if (READ_ONCE(ep->mux_id) == mux_id)
			return ep;
	}

  That is the same result it gets once hlist_del_init_rcu() has
  completed. A reader that sees the old mux_id gets an ordinary stale RCU
  result, with or without this patch.

- Readers of the new bucket can only find ep after the
  rcu_assign_pointer() inside hlist_add_head_rcu(). That store is ordered
  after WRITE_ONCE(ep->mux_id).

If the added grace period changes nothing a reader can observe, could the
commit message describe the change as hardening against re-adding a live
RCU node, and not as a concrete bug? As written, the Fixes: tag would
send it to stable kernels as a bug fix.

> diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> index 5453bcafc14d0..cb3c7c6346cd8 100644
> --- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> +++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> @@ -336,6 +336,7 @@ static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
>  			}
>  
>  			hlist_del_init_rcu(&ep->hlnode);
> +			synchronize_rcu();

[Severity: Low]
rmnet_changelink() runs with RTNL held. With this call, every MUX ID
change holds RTNL for a full normal grace period.

If the grace period stays, would synchronize_net() be a better fit here?

net/core/dev.c:synchronize_net() {
	might_sleep();
	if (from_cleanup_net() || rtnl_is_locked())
		synchronize_rcu_expedited();
	else
		synchronize_rcu();
}

It waits for the same RX-path readers (__rmnet_map_ingress_handler() and
rmnet_map_command(), both through rmnet_get_endpoint()). The difference
is that it uses an expedited grace period when RTNL is held.

>  			WRITE_ONCE(ep->mux_id, mux_id);
>  			hlist_add_head_rcu(&ep->hlnode,
>  					   &port->muxed_ep[mux_id]);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208022214.15031-1-18983559317%40163.com
