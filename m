Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676800;
	b=owKeTEBC9ITPnudOxthsYvY0AW7a1basKc4l/nbic+C9i1+0xasBWGJkLCxjKljPKEgn
	 Y380RL7Uf+ZgjrTmAU+ytlybT2VMU/Pq9GMoHb9kbBIQWjRqR7QAaK4GCRO6WPJPR3npD
	 H2MbJOeVDYsCOiKKj8VrucpyHxxTAcaxO40CQ1BwyLYX8TtNf0XIH8ovGVbyHvK+O4ikV
	 hYgAwyUALLiQFpFAtNX4j9aZeEIRSiqV2QZMo3S4njosznpGcpDP3FwvOVNA/61W5Bxcs
	 ee+V8sR5NCQ+pqsxQ1sioDAiD+6/ybsDNpafPgVaOR3f9Z7W12iF06lr4xXAjda7zdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676800;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tUdAtgrmCaKABPZ004JAHiys3Ux/ElmkpfGCl/+QMY4=;
	b=eGgerzWwUijvWgAdzl9UKPFNsXHBVLoLXMDcEZs0UpdwWWh4Y3vwRoGXic3xLxI+WNq7
	 lPzYCmc+Cuho7AeMQvTwUitguNZpZ0I7BaCHzf0qaVXA9bGGJKQLFd9yI2Fty9QEd7n1y
	 u2HcygOmyuQTP460wVV7XiZ/FRG2ffAuVuWcIJxng28YtGJ8Lm0olVmdrq9qUUFJ4vOrb
	 OA2G8Q19WS6PUNnEgtDApatffW6RpvrNCUnPH7ijVdVkkMGqNCuzrwKo6LajzADTed+Qh
	 RTq1QQJncq79IlapE+mCfhwFVo2xr+qB/p4Snpa9l9euiJ6Wf1EP7+2uXLswfWgP9Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYvvO7TE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF72606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYvvO7TE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BA5F1F000DA;
	Thu, 31 Dec 2026 00:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676800;
	bh=tUdAtgrmCaKABPZ004JAHiys3Ux/ElmkpfGCl/+QMY4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fYvvO7TEseCE5eby0cSal/eeeXxXnT0r8j/YRUFCfjxdSMssyztGa2v/y+6Vd8w83
	 B0cDO2eSMfur+aRcZgH7b8SwCOdD17KKYaCeDFrxD0UwxZIM/D7Z4XSRhEowLOgONf
	 gYn4vLl2RvHE14NKKqqMcbL1LVU5HoOKTIknetC7enrbNeIT6sEdYO4N8LkV7U6/Ag
	 ABxApZh5ylHfHYJ7j4bINkcEvXLvAfwlZL4bDAQzjzUQVQrj1PjIAuzqDew/6QJkTG
	 dmX/ZbQLjoZZSBomogTyTA/1O77Ba/LKVOPGr+17NWtQXu8g3t5SJjrzqx/VbcS7ua
	 GHlgelFFl3a9Q==
Subject: Re: [PATCH net] ixgbe: match redirect targets by net_device identity
From: netdev-bot+sashiko@kernel.org
To: lee@jaeyeong.cc
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Thu, 31 Dec 2026 00:26:38 +0000
Message-ID: <179867679883.2435140.15445661022446436851@kernel.org>
In-Reply-To: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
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

Critical: 0 · High: 1 (4) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ixgbe: missing mandatory Signed-off-by trailer in commit message
- [Low] The commit message understates what the change to
  handle_redirect_action() fixes.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  handle_redirect_action()…
- [High] This problem wasn't introduced by this patch, but
  get_macvlan_queue()…
- [High] This problem wasn't introduced by this patch, but the install
  and restore paths compute a VF redirect queue with different strides.
- [High] This problem wasn't introduced by this patch, but
  handle_redirect_action()…

--

ixgbe: match redirect targets by net_device identity

This commit passes the redirect target net_device, rather than its ifindex,
into handle_redirect_action() and compares device pointers for both VFs and
offloaded macvlans. This avoids selecting the wrong hardware queue when a VF
in another network namespace has the same ifindex as the redirect target.

> Pass the target net_device through the lookup and compare device
> pointers in both the VF and macvlan paths. This also avoids dereferencing
> a NULL driver-data pointer when a VF has no bound driver. The pointer
> is used only during the existing action lookup and is not retained.

[Severity: Low]
This isn't a bug, but could the changelog also mention VFs that are bound to
a driver other than ixgbevf?

With vfio-pci, the driver data is not a struct net_device. From
drivers/vfio/pci/vfio_pci.c:vfio_pci_probe():

	dev_set_drvdata(&pdev->dev, vdev);

Here vdev is a struct vfio_pci_core_device, so the old upper->ifindex check
in handle_redirect_action() read an unrelated field of that structure and
compared it with the target ifindex.

The new pointer comparison fixes this case as well as the NULL one. Would it
make sense to describe both the oops and the type confusion?

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> index 9ab5336e152f2..3143ec7a8d97b 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c

[ ... ]

> @@ -10070,12 +10070,10 @@ static int get_macvlan_queue(struct net_device *upper,
>  		struct ixgbe_fwd_adapter *vadapter = macvlan_accel_priv(upper);
>  		struct ixgbe_adapter *adapter;
>  		struct upper_walk_data *data;
> -		int ifindex;
>  
>  		data = (struct upper_walk_data *)priv->data;
> -		ifindex = data->ifindex;
>  		adapter = data->adapter;
> -		if (vadapter && upper->ifindex == ifindex) {
> +		if (vadapter && upper == data->target) {
>  			data->queue = adapter->rx_ring[vadapter->rx_base_queue]->reg_idx;
>  			data->action = data->queue;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but should
data->action in get_macvlan_queue() hold the rx_ring index instead of
reg_idx?

The saved action is later decoded as a ring index and translated to reg_idx a
second time:

drivers/net/ethernet/intel/ixgbe/ixgbe_main.c:ixgbe_fdir_filter_restore() {
	...
	u32 ring = ethtool_get_flow_spec_ring(filter->action);
	...
	if (!vf && (ring >= adapter->num_rx_queues)) {
		...
		continue;
	}
	...
	if (!vf)
		queue = adapter->rx_ring[ring]->reg_idx;
	...
}

The filter list survives an MTU change:

ixgbe_change_mtu()
  ixgbe_reinit_locked()
    ixgbe_configure()
      ixgbe_fdir_filter_restore()

When reg_idx differs from the ring index, can the restore skip the macvlan
filter or program it to the wrong queue? The two differ when VFs are enabled,
or when RSS uses fewer queues than the pool stride.

For example, with no VFs and RSS limited to 2, the macvlan in pool 1 has ring
2 and reg_idx 4. The restore would then program rx_ring[4]->reg_idx, which is
8 and belongs to pool 2.

The ethtool rule dump in ixgbe_ethtool.c also reports this register index as
the ring_cookie:

	fsp->ring_cookie = rule->action;

Would storing vadapter->rx_base_queue in data->action, and keeping reg_idx
only in data->queue, match what these consumers expect?

>  			return 1;

[ ... ]

> @@ -10097,7 +10096,7 @@ static int handle_redirect_action(struct ixgbe_adapter *adapter, int ifindex,
>  	/* redirect to a SRIOV VF */
>  	for (vf = 0; vf < num_vfs; ++vf) {
>  		upper = pci_get_drvdata(adapter->vfinfo[vf].vfdev);

[Severity: High]
This isn't a bug introduced by this patch, but can vfdev be NULL when
handle_redirect_action() passes it to pci_get_drvdata()?

__ixgbe_enable_sriov() zero-allocates vfinfo and sets num_vfs before any
vfdev is populated. If pci_enable_sriov() then fails, num_vfs is not reset
and ixgbe_get_vfs() is never called:

drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c:ixgbe_pci_sriov_enable() {
	...
	err = pci_enable_sriov(dev, num_vfs);
	if (err) {
		e_dev_warn("Failed to enable PCI sriov: %d\n", err);
		return err;
	}
	ixgbe_get_vfs(adapter);
	...
}

The same state exists briefly on a successful enable, between
__ixgbe_enable_sriov() and ixgbe_get_vfs().

In either state, would adding an offloaded cls_u32 filter with action mirred
egress redirect on the PF oops here? The patch handles NULL driver data, but
not a NULL vfdev.

ixgbe_check_for_bad_vf() and ixgbe_disable_sriov() already skip these entries
when walking the same array:

	if (!vfdev)
		continue;

Could the same check be added to this loop?

[Severity: High]
This is also a pre-existing issue rather than something this patch
introduced, but what keeps adapter->vfinfo[] alive while
handle_redirect_action() walks it?

The tc offload path holds RTNL. Writing 0 to sriov_numvfs reaches
ixgbe_disable_sriov() under device_lock and the PCI rescan/remove lock, but
not RTNL.

handle_redirect_action() copies num_vfs to a local variable first, so
clearing adapter->num_vfs does not stop a walk already in progress:

CPU0 (tc filter add)                 CPU1 (echo 0 > sriov_numvfs)
handle_redirect_action()
  num_vfs = adapter->num_vfs;
                                     ixgbe_disable_sriov()
                                       adapter->num_vfs = 0;
                                       vfinfo[vf].vfdev = NULL;
                                       pci_dev_put(vfdev);
                                       kfree(adapter->vfinfo);
                                       adapter->vfinfo = NULL;
  pci_get_drvdata(
    adapter->vfinfo[vf].vfdev);

Can CPU0 read freed vfinfo memory, index a NULL vfinfo, or pass a NULL or
released pci_dev to pci_get_drvdata()?

ixgbe_remove() looks exposed in the same way, since it calls
ixgbe_disable_sriov() before unregister_netdev().

ixgbe_msg_task() holds adapter->vfs_lock across its VF loop and reads num_vfs
inside the lock. Could this loop do the same?

> -		if (upper->ifindex == ifindex) {
> +		if (upper == target) {
>  			*queue = vf * __ALIGN_MASK(1, ~vmdq->mask);

[Severity: High]
This is a pre-existing issue and not caused by this patch, but do the install
and restore paths agree on the queue for a VF redirect?

handle_redirect_action() uses the hardware pool stride taken from vmdq->mask.
After a reset, ixgbe_fdir_filter_restore() in the same file uses the number
of queues the PF uses per pool:

	queue = ((vf - 1) *
		adapter->num_rx_queues_per_pool) + ring;

In 32-pool mode, ixgbe_set_sriov_queues() fixes the mask at a 4 queue stride,
while num_rx_queues_per_pool can be 2 or 1, for example after
ethtool -L combined 2.

With num_rx_queues_per_pool at 2, a redirect to VF index 1 gives:

  install:  1 * 4           = queue 4
  restore:  (2 - 1) * 2 + 0 = queue 2, in the pool of VF index 0

After an MTU change goes through ixgbe_reinit_locked(), can traffic intended
for one VF be delivered to another?

Should the restore path use the same mask-derived stride as the install path?
ixgbe_add_ethtool_fdir_entry() in ixgbe_ethtool.c has the same mismatch.

>  			*action = vf + 1;
>  			*action <<= ETHTOOL_RX_FLOW_SPEC_RING_VF_OFF;

[ ... ]

[Severity: High]
This isn't a code issue, but the changelog has no Signed-off-by trailer.
The trailer block ends at the Fixes: tag, and the only text after it is
the note below the --- separator.

Documentation/process/submitting-patches.rst requires a Signed-off-by
from the submitter to certify the Developer's Certificate of Origin, and
the patch can't be applied without one. A maintainer can't add it on the
author's behalf.

Could you resend with your Signed-off-by placed after the Fixes: tag and
above the --- line? Anything below that separator is dropped when the
patch is applied with git am.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227.bug110.abb9718387bc16c1%40jaeyeong.cc
