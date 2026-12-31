Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711859;
	b=WhuNE2AdQu+iustLHubhQSDn5a/5k16LT5d9eo7HbYh95P1yjcFy8O27GZZByRpxHv1Z
	 A1FR9xCXzBZ2BG4wMmk3PMu1b8Z9K2gkgwL0Q83PnkRNN7qO286XM0qd8oYzyYuMtylQr
	 mpEUG9BUD1LEzfnAKGWT71uzhJZ+CezRXNmJnt/AqNnV1VC+wk//gg9Cufi1676pY7AtE
	 ZlFJ5lHYckOkhTHKO1PAWLNaVr58wlaC0AOarahzZAzSgYBW24UwMykMt21O4hXWy5gam
	 g3uKDU5TdsHTSr8NB+S/QYlRpjg6i5btttHlDKmICh4oImqXCaGWssfHT13O5j+aQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711859;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C2ngWYDLgH15bjHnD+mJlNogOY6XsFRG2CHYklSmS0k=;
	b=3y2fD3/x3oxkL212PDJNyLUu7qRDhp/4PdBE5kDBnc9afHmg8YwGtC5GG+ra+k9PXVg+
	 mS8Eu+0eIPla8qnjamWCY5G0yL6JybGVhkmnEC1Z0rYloER8jdgVW7zru1iDqn6UgOwXT
	 vNUhJAQItJCcF31HfD5l/2Gg3KlE2sVBIZcAoeVIkiVgNbsAXz0a7k3l4+AJu8b+9NUA4
	 ycRzPVrhIVbSbKDihBlLYCcvrCldixSTDe2uNH4xZv2lH8UC9iaa5cxhBkZVsZKAaAefU
	 ZN1c73DdSCbuR77esuzIrfdfjnI6SBvyCK8FIm6NBNaCYf0iUjKH+3o1pCbPE+90kgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoivxUTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D47606A31F;
	Thu, 31 Dec 2026 10:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoivxUTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA68F1F000DA;
	Thu, 31 Dec 2026 10:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711858;
	bh=C2ngWYDLgH15bjHnD+mJlNogOY6XsFRG2CHYklSmS0k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NoivxUTFErzMqZghVYNhCAb2pHoupOsC+iGKiDcl3eRWBaJQSwSGYBvYILVNNQiRA
	 Ya5Ny5dTC6VMBKBeEwNBw8kzkpKRWrBZEmEcNhUQ7omTSi/mAZcZAWnGCkv+FHyT7y
	 hs2N8n1jY/h5lTrwsObHefv5VTAIrvcmRQFNVHon4tpB+rS6rDLehfXhL9h/dWnWqO
	 Pr5+YZm5YA+dW9L9B8Hwk4QkrywcDcFgcQ8yDd3FoFVOxkrTzzjmQ2uLVoi9yoGI7f
	 gVV31VQ3paDFiSFuUBJsWLyg+IZkDFJ8dPBRo7Ko1cHAnsJoP2KPeButSiWZw1yQXe
	 FAev2T+RtvHUQ==
Subject: Re: [PATCH ipsec] xfrm: drop a crypto offload packet on a device
 without its SA
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, jv@jvosburgh.net, andrew+netdev@lunn.ch,
 jarod@redhat.com, cratiu@nvidia.com, jianbol@nvidia.com, leon@kernel.org,
 tariqt@nvidia.com, sashal@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev
Date: Thu, 31 Dec 2026 10:10:57 +0000
Message-ID: <179871185724.2435140.7114818920365967681@kernel.org>
In-Reply-To: <20261229181011.3611142-1-acassen@corp.free.fr>
References: <20261229181011.3611142-1-acassen@corp.free.fr>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 3 (3) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new XFRM_XMIT branch in validate_xmit_xfrm() drops packets
  on pass-through devices such as ifb, which hold the skb briefly and…
- [High] The new check works only while the skb still carries its
  sec_path, and a TC redirect from the slave's egress hook to another…
- [High] The device check in validate_xmit_xfrm() is a one-time lockless
  test, and nothing keeps the SA bound to that device until the driver…
- [Medium] xmit_xfrm_dev_ok() makes the xfrm core a lockless reader of
  x->xso.real_dev on the TX fast path.
- [Low] The comment above xmit_xfrm_dev_ok() says 'Only xso.dev and the
  bonding slave that holds the SA encrypt the packet'.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but packet offload
  SAs have the same exposure and the existing check meant to stop it…
- [High] This problem wasn't introduced by this patch, but
  validate_xmit_xfrm() can hand back an unencrypted ESP skb that the…
- [High] This problem wasn't introduced by this patch, but
  xfrm_dev_state_flush() has its grace period on the wrong side of the…

--

xfrm: drop a crypto offload packet on a device without its SA

This commit makes validate_xmit_xfrm() check the device for packets that
already carry XFRM_XMIT. Such a packet is now dropped unless skb->dev is
xso.dev or xso.real_dev, so a TC redirect, a queue_id override or a bonding
failover cannot hand it to a device that does not hold the SA.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr [1]

> diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
> index 3bbb970cd337f..b2358fb8c6fc1 100644
> --- a/net/xfrm/xfrm_device.c
> +++ b/net/xfrm/xfrm_device.c
> @@ -112,6 +112,14 @@ static inline bool xmit_xfrm_check_overflow(struct sk_buff *skb)
>  	return false;
>  }
>  
> +/* Only xso.dev and the bonding slave that holds the SA encrypt the packet */

[Severity: Low]
This isn't a runtime bug, but is the comment above xmit_xfrm_dev_ok()
accurate for a bonded SA?

In that case xso.dev is the bond master, which does not encrypt anything.
bond_ipsec_add_sa() installs the SA on the slave:

	err = real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev, xs, extack);

and bond_dev_queue_xmit() only sets skb->dev = slave_dev and forwards the
packet.

Could the comment separate the logical offload device, which may carry the
packet, from the physical device that encrypts it?

> +static bool xmit_xfrm_dev_ok(const struct xfrm_state *x,
> +			     const struct net_device *dev)
> +{
> +	return dev == READ_ONCE(x->xso.dev) ||
> +	       dev == READ_ONCE(x->xso.real_dev);
> +}

[Severity: Medium]
Should the locking description and the writers of xso.real_dev be updated
along with this new lockless reader in xmit_xfrm_dev_ok()?

The comment on the field in struct xfrm_dev_offload (include/net/xfrm.h)
still says:

	/* This is a private pointer used by the bonding driver (and eventually
	 * should be moved there). Device drivers should not use it.
	 * Protected by xfrm_state.lock AND bond.ipsec_lock in most cases,

The transmit path takes neither lock. The stores in
drivers/net/bonding/bond_main.c are all plain assignments, so nothing pairs
with the READ_ONCE() here:

	bond_ipsec_add_sa():      xs->xso.real_dev = real_dev;
	bond_ipsec_add_sa_all():  ipsec->xs->xso.real_dev = real_dev;
	bond_ipsec_del_sa_all():  ipsec->xs->xso.real_dev = NULL;
	bond_ipsec_free_sa():     xs->xso.real_dev = NULL;

A real_dev match is now also taken to mean that xso.offload_handle is valid
for that device. In bond_ipsec_add_sa_all() the driver callback writes
offload_handle, and real_dev is stored afterwards without release semantics.

On a weakly ordered CPU, can the transmit path see the new real_dev and then
load a stale offload_handle?

> +
>  struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t features, bool *again)
>  {
>  	int err;
> @@ -124,14 +132,23 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
>  	struct net_device *dev = skb->dev;
>  	struct sec_path *sp;
>  
> -	if (!xo || (xo->flags & XFRM_XMIT))
> +	if (!xo)
>  		return skb;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but do
packet offload SAs have the same exposure at this early return in
validate_xmit_xfrm()?

For XFRM_DEV_OFFLOAD_PACKET, xfrm_output() returns before it reaches
secpath_set():

net/xfrm/xfrm_output.c:xfrm_output() {
	...
	if (x->xso.type == XFRM_DEV_OFFLOAD_PACKET) {
		...
		return xfrm_output_resume(sk, skb, 0);
	}
	...
		sp = secpath_set(skb);
	...
}

The skb then has no xfrm_offload metadata, so xo is NULL here and the
existing wrong-device drop further down is never reached:

	if (x->xso.type == XFRM_DEV_OFFLOAD_PACKET && x->xso.dev != dev) {
		kfree_skb(skb);

If a TC egress rule on the offload device redirects such a packet to another
device, does that device send the original packet in cleartext, without even
an ESP header?

[Severity: High]
Can a TC redirect to ingress get past the new check by removing the
sec_path?

The commit message lists "a TC redirect" as a covered case. The check in
validate_xmit_xfrm() only works while the skb still carries its sec_path.

With a clsact or tcx BPF program on the slave's egress hook that calls
bpf_redirect() or bpf_clone_redirect() with BPF_F_INGRESS, the path is:

	sch_handle_egress() on the slave, before its validate_xmit_skb()
	  __bpf_redirect()
	    __bpf_rx_skb() or __bpf_rx_skb_no_mac()
	      ____dev_forward_skb()
	        skb_scrub_packet()      <- drops the sec_path

If the target device then bridges or forwards the packet,
validate_xmit_xfrm() on the outgoing device sees xo == NULL and returns
here. The packet has an ESP header, but its payload is still plaintext.

Would that packet then leave on a device without the SA?

The mirred egress to ingress variant is narrower. tcf_mirred_forward() calls
netif_rx() with the sec_path intact, so a later forward is still caught, but
a receiver that consumes the packet on the receive path gets the plaintext
payload without any check.

>  
> +	sp = skb_sec_path(skb);
> +	x = sp->xvec[sp->len - 1];
> +	if (xo->flags & XFRM_XMIT) {
> +		if (likely(xmit_xfrm_dev_ok(x, dev)))
> +			return skb;

[Severity: High]
What keeps the SA bound to this device between the check in
validate_xmit_xfrm() and the driver's use of x->xso.offload_handle?

The commit message lists "a failover" as a covered case, but this looks like
a one-time lockless test that only narrows the window. With mlx5 slaves and
an active slave change under traffic:

CPU A (transmit on the old slave)
sch_direct_xmit()
  validate_xmit_skb_list()
    validate_xmit_xfrm()
      xmit_xfrm_dev_ok()                 true, dev == real_dev

CPU B (failover)
bond_change_active_slave()
  bond_ipsec_del_sa_all()
    ipsec->xs->xso.real_dev = NULL;
    xdo_dev_state_delete()
    xdo_dev_state_free()
      mlx5e_xfrm_free_state()
        kfree(sa_entry);                 offload_handle left dangling

CPU A
mlx5e_ipsec_handle_tx_skb()
  sa_entry = (struct mlx5e_ipsec_sa_entry *)x->xso.offload_handle;
  sa_entry->set_iv_op(skb, x, xo);

Can CPU A call set_iv_op() through the freed sa_entry here? If
bond_ipsec_add_sa_all() has already run, can it use the new slave's entry on
the old slave instead?

The skb's reference on the xfrm_state does not appear to help, because
failover frees the driver state while the xfrm_state is still referenced.

Would bonding need a grace period between clearing real_dev and freeing or
replacing the driver state?

Descriptors already posted to the old slave may need to complete first as
well. In the mlx5 eswitch transmit path, tx_create() sets the SA table miss
rule to forward to MLX5_VPORT_UPLINK. Could a descriptor processed after its
encrypt rule is removed leave unencrypted? That part depends on hardware
timing that was not confirmed.

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the check in validate_xmit_xfrm() also pass while xfrm_dev_state_flush() is
freeing the SA?

The grace period there comes before the device pointers are cleared:

xfrm_dev_state_flush()
  synchronize_rcu();
  xfrm_dev_state_free()
    WRITE_ONCE(xso->dev, NULL);
    bond_ipsec_free_sa()
      xs->xso.real_dev = NULL;
      real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev, xs);

When the bond goes down or is unregistered, XFRM_XMIT skbs can still be
queued on the slave's qdisc, since the slave is a separate device.

If one is dequeued after synchronize_rcu() returns but before real_dev is
cleared, does it pass xmit_xfrm_dev_ok() and reach the slave driver while or
after its SA entry is freed?

> +
> +		kfree_skb_list(skb);
> +		dev_core_stats_tx_dropped_inc(dev);
> +		return NULL;
> +	}

[Severity: High]
Does this drop in validate_xmit_xfrm() cause a regression for egress shaping
through ifb?

Take a crypto offload SA on an active-backup bond, with this kind of rule on
the active slave:

	tc filter ... egress ... action mirred egress redirect dev ifb0

tcf_mirred_to_dev() records the slave in skb_iif and moves the skb to ifb0:

	skb_to_send->skb_iif = skb->dev->ifindex;
	skb_to_send->dev = dev;

Before this patch, a non-GSO ESP packet with XFRM_XMIT passed ifb0
untouched. ifb_ri_tasklet() then gave it back to the slave, which holds the
SA, and the NIC encrypted it:

	skb->dev = dev_get_by_index_rcu(dev_net(txp->dev), skb->skb_iif);
	...
	dev_queue_xmit(skb);

Now validate_xmit_xfrm() runs with dev == ifb0, which is neither xso.dev nor
xso.real_dev, so all of these packets are freed before they return to the
slave. The only visible sign is the tx_dropped counter on ifb0.

The commit message says a device without the SA "sends it without encryption
or its driver oops on the SA handle", but neither happens with ifb.

Could devices that hand the skb back to the SA owner be allowed through, or
could the commit message mention that this configuration stops working?

> +
>  	if (!(features & NETIF_F_HW_ESP))
>  		esp_features = features & ~(NETIF_F_SG | NETIF_F_CSUM_MASK);
>  
> -	sp = skb_sec_path(skb);
> -	x = sp->xvec[sp->len - 1];
>  	if (xo->flags & XFRM_GRO || x->xso.dir == XFRM_DEV_OFFLOAD_IN)
>  		return skb;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the backlog test a little further down in validate_xmit_xfrm() let an
unencrypted ESP packet out on a noqueue device?

When this CPU's xfrm_backlog is not empty, the skb is returned without
calling type_offload->xmit():

	if (err) {
		*again = true;
		return skb;
	}

sch_direct_xmit() handles this by requeueing. The noqueue path in
__dev_queue_xmit() passes &again but never tests it:

net/core/dev.c:__dev_queue_xmit() {
	...
	skb = validate_xmit_skb(skb, dev, &again);
	...
	skb = dev_hard_start_xmit(skb, dev, txq, &rc);
	...
}

The backlog can be non-empty when an async crypto completion calls
xfrm_dev_resume() while the target transmit queue is stopped or busy.

If another ESP packet is sent on the same CPU through a noqueue device such
as veth in that window, does it go out with a plaintext payload? The new
device check would not catch it, because XFRM_XMIT was never set.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229181011.3611142-1-acassen%40corp.free.fr
