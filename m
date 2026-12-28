Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492782;
	b=R9DRixX43/lMpsOlb7lRodaJmhCDnsbh8CrlxNyaTj6MUlKUQq0FxeAx3h9zEtopsfyf
	 7zgKR/RN2UywN5mZkOXO4ix0icLvY/qiTUzhZVOX64L5rALLd5QPJNEbYsY4V84VEJA6O
	 6WcUF/vAbiIzfv1FP8u6To6j0W18/SWSBaIx3NKgPxs9+gr7eGo1zUNVanKaKo1gE4pBr
	 MGf6Cp7EhCa4h4FuvWPOmsBVMsRjKSop8+Y9Hdg2kKZq75VRqBNQQVtMZfn3FR9QygHy5
	 hGSXWMeslLWedjW8XthxZRg0mm3uimZvGA+L/SdcGErPm4K3BXVY3dhicSrJr2g9YMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492782;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7aE7Vpj1tyAzYkg0doJ/2c0Bq+I/HjqMfcSpgnEF27s=;
	b=WOtejuFozgizs9ofcko/OFrtNIh/RvYUxRvZsK33/Zndwmcmu1QvRJSd4tFnPLmJt1+e
	 3oMysKDUOjVIqfr/Ma5l/OCUeSzQQjORp2p17e6iJv8UFSt5i6zIXS9J42xNCghXovWri
	 +7IUbyxKGG2kI00I7nhjZO6v/ZR1YLF+M7pl0agohBQhEjLyjMlYaHsdIzw7cGrPG5gqi
	 NIkvR2yZD0+So1qfC4/4Z0OXjBLvxfNc6RcK98YQGx0HchfrvYNJJXglYcYmgdNtaqd36
	 QBJ8LNOG/M6bqU0PX6C7dpzVyqmIx8OPOB3p69ju6HvKAexelF2x9f3s2HUg/cABW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5VryKs7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FC5606A689
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5VryKs7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAAC31F000D9;
	Mon, 28 Dec 2026 21:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492781;
	bh=7aE7Vpj1tyAzYkg0doJ/2c0Bq+I/HjqMfcSpgnEF27s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k5VryKs7I0Oy3OcSalA44Ux9ZI9DeJ7P3IRcMkgWkkMi0ljqJb7eHfwu5/FibCT83
	 Zq0raA83j9FNmtp98yifALkiGSe2KAHNsJup2ez60U2gNfL6PF133mRblCPoSNX5xW
	 jf0MvWDXKBxUQgA8G1hKADKNUYU2pFmm6IWO/iM1/k/tniuiyOWf62jB3Yv6U84WI+
	 F0wi5H2tUZbeJ418zyGYgendRVZ/p0BLrM6USOOogM2RwvhE+NPOSQkszpifYZGABy
	 ywEu8jGLiUahlm36A7mCQWZS+PEi7OyVuUmQsIjOI0tOFa5yjeFhK3Dqsrgmf78LXe
	 4w35baO2JrU7g==
Subject: Re: [PATCH net 1/6] bonding: restore the NULL check of xso.dev in
 bond_ipsec_dev()
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, razor@blackwall.org, leon@kernel.org, hangbin.liu@linux.dev,
 steffen.klassert@secunet.com, cratiu@nvidia.com, jianbol@nvidia.com,
 tariqt@nvidia.com, jarod@redhat.com, acassen@corp.free.fr, manbing3@gmail.com,
 pointerliu@126.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 21:19:40 +0000
Message-ID: <179849278037.2435140.10782875329496652533@kernel.org>
In-Reply-To: <20261225031758.2043429-1-sashal@kernel.org>
References: <20261225031758.2043429-1-sashal@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message's test result is stated for 'this series'
  ('With this series and the same delay the pointer was gone 369 times…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the check-
  then-re-read of xso.dev that it fixes in bond_ipsec_dev() also exists…
- [High] This problem wasn't introduced by this patch, but at this commit
  xs->xso.real_dev can point to a freed slave net_device.
- [High] This problem wasn't introduced by this patch, but
  xfrm_dev_offload_ok() reads the net_device from x->xso.dev and later…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit bond_ipsec_dev() still loads xs->xso.real_dev up to three times…

--

bonding: restore the NULL check of xso.dev in bond_ipsec_dev()

This commit makes bond_ipsec_dev() read xs->xso.dev once with READ_ONCE()
and return NULL if xfrm_dev_state_free() has already cleared it. This avoids
a NULL pointer dereference when a packet is sent over an offloaded SA while
the bond goes down.

> down, and bond_ipsec_dev() takes a general protection fault. With this
> series and the same delay the pointer was gone 369 times without a
> fault. The selftests bond_ipsec_offload.sh and rtnetlink.sh (IPsec part)
> pass.

[Severity: Low]
This isn't a bug, but could the commit message say whether the 369-hit result
applies to this patch alone or only to the whole series?

This is the first of six bonding patches, so the series does exist. The tested
behavior, returning NULL when xso.dev is gone, appears to come entirely from
this patch, which someone backporting it on its own can't tell from the text.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 649741a9d8b31..ad0c0ffaa9afc 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -433,10 +433,14 @@ static int bond_vlan_rx_kill_vid(struct net_device *bond_dev,
>   **/
>  static struct net_device *bond_ipsec_dev(struct xfrm_state *xs)
>  {
> -	struct net_device *bond_dev = xs->xso.dev;
> +	struct net_device *bond_dev = READ_ONCE(xs->xso.dev);

[Severity: High]
This is a pre-existing issue, but can the same check-then-re-read of xso.dev
still cause a NULL pointer dereference in xfrm_dev_direct_output()?

xfrm_output() calls xfrm_dev_offload_ok(), which tests its own snapshot of
x->xso.dev. For a packet-offload tunnel-mode SA and an skb without a socket,
the pointer is then read again after ->local_out() has run:

net/xfrm/xfrm_output.c:xfrm_dev_direct_output() {
    ...
	err = skb_dst(skb)->ops->local_out(net, sk, skb);
	if (unlikely(err != 1))
		return err;
    ...
	skb->dev = x->xso.dev;
	__skb_push(skb, skb->dev->hard_header_len);
    ...
}

xfrm_dev_state_free() clears the pointer under x->lock, which the output path
does not hold:

net/xfrm/xfrm_state.c:xfrm_dev_state_free() {
    ...
	WRITE_ONCE(xso->dev, NULL);
    ...
}

The synchronize_rcu() in xfrm_dev_state_flush() only waits for earlier
readers. Could a forwarded packet that was queued to userspace from the
FORWARD hook be reinjected after that grace period, and reach this code while
the flush is clearing xso->dev?

nf_reinject()
  ip_forward_finish()
    dst_output()
      xfrm4_output()
        xfrm_output()
          xfrm_dev_offload_ok()       <- sees a non-NULL dev
          xfrm_dev_direct_output()    <- reads xso.dev again

The window is narrow, and this was derived from the code, not reproduced. This
site isn't reachable through a bond, since bond_xfrmdev_ops has no
xdo_dev_policy_add.

There is a related pattern later in xfrm_output(), which the bond
crypto-offload path does reach:

	if (x->xso.dev && x->xso.dev->features & NETIF_F_HW_ESP_TX_CSUM)
		goto out;

nfp_nfd3_ipsec_tx() and nfp_nfdk_ipsec_tx() have the same test and
dereference. These only fault if the compiler really emits two loads.

Would it make sense to read the pointer once with READ_ONCE() into a local,
test it, and use that local at all of these sites? No patch in the series
changes them.

[Severity: High]
This isn't a bug introduced by this patch, but can xfrm_dev_offload_ok() use
the net_device after it was freed, before bond_ipsec_dev() is even entered?

It takes a raw pointer with no reference and no rcu_read_lock(), then calls
through it later:

net/xfrm/xfrm_device.c:xfrm_dev_offload_ok() {
    ...
	struct net_device *dev = READ_ONCE(x->xso.dev);
    ...
	if (dev->xfrmdev_ops->xdo_dev_offload_ok)
		return dev->xfrmdev_ops->xdo_dev_offload_ok(skb, x);
    ...
}

On the locally generated IPv4 path, no caller seems to hold rcu_read_lock()
at that point:

udp_sendmsg()
  udp_send_skb()
    ip_send_skb()
      ip_local_out()
        dst_output()
          xfrm4_output()
            xfrm_output()
              xfrm_dev_offload_ok()

With preemptible RCU, a sender preempted after the READ_ONCE() does not hold
up the synchronize_rcu() in xfrm_dev_state_flush(). xfrm_dev_state_free() can
then drop the device reference held by the SA:

	netdev_put(dev, &xso->dev_tracker);

The dst does not appear to pin the device either, because rt_flush_dev() moves
its device reference to blackhole_netdev during unregistration.

If the offload device, such as a bond, is deleted while the sender stays
preempted, would the sender load xfrmdev_ops from freed memory and call
through it?

This was also derived from the code, not reproduced. Would holding
rcu_read_lock() in xfrm_dev_offload_ok() across the read and all uses of dev
close it? The series does not change net/xfrm.

>  	struct bonding *bond;
>  	struct slave *slave;
>  
> +	/* xfrm_dev_state_free() can clear it while packets still use the SA */
> +	if (!bond_dev)
> +		return NULL;
> +
>  	bond = netdev_priv(bond_dev);
>  	if (BOND_MODE(bond) != BOND_MODE_ACTIVEBACKUP)
>  		return NULL;

[Severity: Medium]
This is a pre-existing issue, but does xs->xso.real_dev need the same
treatment further down in bond_ipsec_dev()? It is loaded up to three times
without a lock or READ_ONCE():

drivers/net/bonding/bond_main.c:bond_ipsec_dev() {
    ...
	if (!xs->xso.real_dev)
		return NULL;

	if (xs->xso.real_dev != slave->dev)
		pr_warn_ratelimited("%s: (slave %s): not same with IPsec offload real dev %s\n",
				    bond_dev->name, slave->dev->name, xs->xso.real_dev->name);

	return slave->dev;
}

bond_ipsec_free_sa() and bond_ipsec_del_sa_all() can set real_dev to NULL
between these loads, using locks that this reader does not take.

Can this print a false mismatch warning and return slave->dev for an SA whose
slave offload has just been removed?

This looks to be fixed later in the series by "bonding: serialize adding an SA
with a failover", which leaves a single READ_ONCE() comparison here.

[Severity: High]
This isn't a bug introduced by this patch either, but can the
xs->xso.real_dev->name argument in that same warning in bond_ipsec_dev() read
from a freed slave net_device?

bond_ipsec_add_sa() stores the slave pointer and then drops its only
reference, taking ipsec_lock only around the list insertion:

drivers/net/bonding/bond_main.c:bond_ipsec_add_sa() {
    ...
		xs->xso.real_dev = real_dev;
    ...
		mutex_lock(&bond->ipsec_lock);
		list_add(&ipsec->list, &bond->ipsec_list);
		mutex_unlock(&bond->ipsec_lock);
    ...
	netdev_put(real_dev, &tracker);
    ...
}

If a failover completes after curr_active_slave was sampled but before the
list_add(), bond_ipsec_del_sa_all() and bond_ipsec_add_sa_all() both miss this
SA, and it stays bound to the old slave.

Releasing that slave later, when it is no longer the active one, does not
clear real_dev. Would the next packet that reaches the warning then read the
name from freed memory?

This also looks to be fixed later in the series by "bonding: serialize adding
an SA with a failover". Its commit message includes a KASAN report of the same
stale pointer in bond_ipsec_del_sa().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225031758.2043429-1-sashal%40kernel.org
