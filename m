Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737147;
	b=zF2WrhY5Aqh7wUwWbjxQqQ1w/E7ygEDwOQo7hl7ro1b9v1TSOLD+55nmxNW+1bWshh2e
	 LPtht5jiTTqwTYOYdL3o8Rfoe6qCEqc6uhoweGPlrj8HExEN38wxp+Vu1NkoKkWABQ1kf
	 ycqmoM1LLp2l89KUCLL2D3Bn0C2W7FuZLB9gXkrUcQBe3sPH+L3Oj1WigwXf8uxJiHFDN
	 nNeYQ9KRyjr1nHDh75Sh1TVW3qCU+UqS3gz41k3rR+f2///Ea7nAeKr5iEHCjLVie/JVJ
	 VTKuI1/O9Yxng6YUGOfbzu4ejysYUmYDVi0R7vDgTBgblG4bVsFaWtM1yzH+UVA2Q/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737147;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MFoFouNU6ZYJBv0v58LMJU729ShJpPRnsncrgE+czj4=;
	b=C+nyTtG8OmiSKOMc5GDWWqR/xh7UniS8lfJ1gjpduDoceqLEohwPDD3rQub5wM74O6hM
	 bLVDgErL8CgNcnpqqVTv36fuJ0JvtNoVTwILIfL/6vTG/ZVlcsHGrNm7jzCC9PySApYZq
	 wthB+uEgjrPPQiyg9XYkPmTlTppPikTyBYZz5zlYfSMQ4g8lIu+wp2q/5Vz+SOqRY1wkN
	 tc3WbRgyr3GKY8WDs1zfgIhQmO3/pDRLFu4vJ/cQCuewnlna9Zv+SLDHEnyBrHnDT+Tdn
	 FEILlYn8qmKJCD2NmZnqzN0e27pT6KVzt0sKb/8C3sTNLSi2/IFCHqOFVxY2jNKBohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miyj4u6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B82606A688
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miyj4u6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D8B1F000D3;
	Thu, 31 Dec 2026 17:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737147;
	bh=MFoFouNU6ZYJBv0v58LMJU729ShJpPRnsncrgE+czj4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=miyj4u6Rje3ktSAxEs4FSYlWtIH65aLSzK3WBp6g+dn9c0+DPHAhgBgh3gHGTOSIp
	 7Z4Vcq9vfnivFwgx2i/PaFeCCWyRaTr+CL1Q0OZogoDPvGiQEN1qxU6NIoRKVdW74q
	 +d8zhfSWP1yRnSPYlXlD0kItWLvoTCwn+3K9yyjKQUBWziux6d3dbUB7coLJ4vWygj
	 WCVgxVUV5t3EnBSBzAfCLScR/tz+wKXTdxUx1cmq4TP3gHzJEZRge5i9nx1NDznhTz
	 0QbCTCXQqIieAyGRQuswRCqnT6PO6TIH984nwPnMNmAfTuVQ55fW5Bfup2oSh5Xs3/
	 IoXoaepj7qzOw==
Subject: Re: [PATCH net] net: net_failover: accept only the primary while it
 is present
From: netdev-bot+sashiko@kernel.org
To: harshit.m.mogalapalli@oracle.com
Cc: sridhar.samudrala@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Thu, 31 Dec 2026 17:12:26 +0000
Message-ID: <179873714677.2435140.725201618248019887@kernel.org>
In-Reply-To: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>
References: <20261229171021.2457527-1-harshit.m.mogalapalli@oracle.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix closes the 'slave receives before slave_register()
  publishes it' window only for a standby.
- [Low] The commit message explains the mechanism (rx handler installed
  before standby_dev is published) but not which real event triggers it…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  net_failover_handle_frame() rejects standby frames whenever…
- [Medium] This problem wasn't introduced by this patch, but the slave
  register, unregister and link-change paths update the failover…

--

net: net_failover: accept only the primary while it is present

This commit changes net_failover_handle_frame() so that, while a primary is
attached, only packets received on that primary are passed to the failover
master. It is meant to cover a standby that receives packets while
slave_register() is opening it, before standby_dev has been published.

> The failover receive handler is installed before slave_register() opens
> a running master's standby. A packet received during that open can
> arrive before standby_dev is published. With a primary already attached,
> the old comparison misses the standby and passes its packet to the
> master.

[Severity: Low]
This isn't a bug, but could the commit message say which event triggers this
and what a user would see?

The obvious reading is a standby being registered from virtnet_probe(), but
that path doesn't seem able to deliver frames in this window. The standby is
opened and published from the NETDEV_REGISTER notifier, before the device is
made ready:

drivers/net/virtio_net.c:virtnet_probe() {
    ...
	rtnl_lock();

	err = register_netdevice(dev);
    ...
	virtio_device_ready(vdev);
    ...
}

The path that does appear to reach it is a live virtio_net standby being
re-registered when it moves between network namespaces, or is moved back by
netns teardown, while a primary is attached and the master is running:

__dev_change_net_namespace()
  call_netdevice_notifiers(NETDEV_REGISTER, dev)
    failover_slave_register()
      net_failover_slave_register()
        netif_open()

If that is the intended trigger, could the message name it? Could it also
describe the impact, for example duplicate broadcast or multicast frames
reaching the master for a short time?

> diff --git a/drivers/net/net_failover.c b/drivers/net/net_failover.c
> index c4d39f8b88025..7ade04a9f9163 100644
> --- a/drivers/net/net_failover.c
> +++ b/drivers/net/net_failover.c
> @@ -360,12 +360,12 @@ static rx_handler_result_t net_failover_handle_frame(struct sk_buff **pskb)
>  	struct sk_buff *skb = *pskb;
>  	struct net_device *dev = rcu_dereference(skb->dev->rx_handler_data);
>  	struct net_failover_info *nfo_info = netdev_priv(dev);
> -	struct net_device *primary_dev, *standby_dev;
> +	struct net_device *primary_dev;
>  
>  	primary_dev = rcu_dereference(nfo_info->primary_dev);
> -	standby_dev = rcu_dereference(nfo_info->standby_dev);
>  
> -	if (primary_dev && skb->dev == standby_dev)
> +	/* A standby can receive before slave_register() publishes it. */
> +	if (primary_dev && skb->dev != primary_dev)
>  		return RX_HANDLER_EXACT;

[Severity: High]
Does the same window remain open when the slave being registered is the
primary?

failover_slave_register() installs the rx handler before calling
fops->slave_register() for both slave types. If a VF is hot-added to a
running master that already has an active standby, the VF is opened well
before primary_dev is published:

drivers/net/net_failover.c:net_failover_slave_register() {
    ...
	if (netif_running(failover_dev)) {
		err = netif_open(slave_dev, NULL);
    ...
	err = vlan_vids_add_by_dev(slave_dev, failover_dev);
	if (err) {
    ...
		goto err_vlan_add;
	}
    ...
		rcu_assign_pointer(nfo_info->primary_dev, slave_dev);
    ...
}

Between netif_open() and rcu_assign_pointer(), net_failover_handle_frame()
sees a NULL primary_dev, so the new check is skipped for every slave.

Can a broadcast or multicast frame that arrives on both the new VF and the
standby then be delivered to the master twice?

If vlan_vids_add_by_dev() fails, the master may also have received frames
from a device that never became its slave.

Would it work to compare skb->dev with the published active slave, meaning
primary_dev if set and standby_dev otherwise? That would cover both cases,
but it needs the standby_dev read that this patch removes.

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the master lose receive when the primary is registered and not usable?

This check in net_failover_handle_frame() only looks at whether primary_dev
is set. The transmit side also checks that the primary is running and has
carrier, and falls back to the standby otherwise:

drivers/net/net_failover.c:net_failover_start_xmit() {
    ...
	xmit_dev = rcu_dereference_bh(nfo_info->primary_dev);
	if (!xmit_dev || !net_failover_xmit_ready(xmit_dev)) {
		xmit_dev = rcu_dereference_bh(nfo_info->standby_dev);
    ...
}

net_failover_slave_link_change() keeps the master's carrier on if the standby
is ready, and net_failover_lower_state_changed() reports rx_enabled as true
for a running standby when the primary is registered but not running:

	info.rx_enabled = info.tx_enabled;

After "ip link set <vf> down" with the standby link up, the master would keep
carrier and transmit through the standby. Frames arriving on the standby
would get RX_HANDLER_EXACT and never reach the master's protocol stack.

The same state can come from net_failover_slave_register(), which tolerates
-EBUSY from netif_open() and still publishes primary_dev.

Should the receive check use the same readiness test as the transmit path?

>  
>  	skb->dev = dev;

[Severity: Medium]
This isn't a bug introduced by this patch, but are the master's accumulated
statistics lost when a slave is unregistered?

net_failover_slave_unregister() passes the accumulator itself as the output
buffer, and net_failover_slave_link_change() does the same when no slave is
usable:

	dev_get_stats(failover_dev, &nfo_info->failover_stats);

dev_get_stats() clears that buffer before calling the driver:

net/core/dev.c:dev_get_stats() {
    ...
	if (ops->ndo_get_stats64) {
		memset(storage, 0, sizeof(*storage));
		ops->ndo_get_stats64(dev, storage);
    ...
}

net_failover_get_stats() then copies the zeroed failover_stats onto itself
and adds only the deltas since the last read:

	spin_lock(&nfo_info->stats_lock);
	memcpy(stats, &nfo_info->failover_stats, sizeof(*stats));

The memset() also runs outside stats_lock, so can a concurrent reader see
zeroed or partial totals?

There is a related ordering question in net_failover_slave_register(), which
publishes the slave before writing its baseline, also without stats_lock:

		rcu_assign_pointer(nfo_info->primary_dev, slave_dev);
		primary_dev = slave_dev;
		dev_get_stats(primary_dev, &nfo_info->primary_stats);

The standby branch has the same ordering. Could a concurrent
net_failover_get_stats() fold the slave's counters against a zero or stale
baseline and store an inflated total?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229171021.2457527-1-harshit.m.mogalapalli%40oracle.com
