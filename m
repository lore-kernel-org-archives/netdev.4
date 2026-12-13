Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124866;
	b=5VqiL9tMhL36TfaRtb+HI6d57GYdYtkPLGMyQS7xdrj/WgbUeL+NtNAS9kTBWrojtykR
	 ycc1+BCZleoaeaY25dk/4fHwk4tIAwQRpzRoqZ5s1+UNrs5U/stNt/fi+va/yES/GxOxW
	 6GHiGwC6BuJQRDR71MxDycDWUF2KQ4J1igaZF/31zHgtd4tlnZCR4XbyEbmg1JKbVIFZt
	 1UF4DWtXSrrBnd2+THMXzRhQTgxdwcKQd64hJTxGcly7BAiGtR2ObvdlJ7AGnpchAAKDd
	 HmjYSa1ng/LxRftoxmmMnrTyYjmOMPk2SZm627VjwltEmvJZOHNNZijtRS+Cu5D2Yvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124866;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/UaMt7LcZYNdNn0SCvPajdm6n+AQwpM8/EnwaSUA+Qw=;
	b=FH2aL6LdgTfLszoFyDVENcxs/mivo7wDwQojcQZ5yuTYEKoproxv7sGhn2MiE19CW5ad
	 d6BxZV0uBaJsf8iLEj5SzNkT7e/Tz1oOEXM+3y1j/lqx5Qt3Lc2gjEdCydzSH6g9NRQ0j
	 5zROnf8g+vV/G8OrQU/KsqswXcQAyM2GMIpYsnE4ISKIKBTv+xbfBdUcAGiOV8KAGU8AD
	 3A6mRfO+sPBLFaklw4b4QCoN8vci8srF4163Jgikf5FRxJHCV48NKZtXB+utjyivlo/Ro
	 yZmdrGAc7qzb+iXlLow8CF16VPJaZhdpa+QCGqY3T3bmqxgiF/whW1zHaA5DMenQ+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7DHMBMP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BEF606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7DHMBMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890AE1F00936;
	Sun, 13 Dec 2026 01:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124866;
	bh=/UaMt7LcZYNdNn0SCvPajdm6n+AQwpM8/EnwaSUA+Qw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=m7DHMBMPqanfHnNe3M8etwQJUodVP5Y42GbsNfmW2uLxvanqJ4PTWaG80tO8yoVrE
	 QOAUwblBAU/FSMOeZJWW3EKcngM2vLTwGLqKtQBG7NuUgDNj+HamIXtVuOu7quQCch
	 uLrX3taz8sP1W6GZ3R68vMKEAZ8sbTnMv5FHvxy4McgRZNtqIyUu+gWyh6m1LLuavw
	 crormZXQCoMagNupGhSvf3b50RmBmSAFXbNav4hstlgb83BHl/OazJE3CfGJNb9qsl
	 dSWreNBsnDMt7IJhljSoe7GSEVWQfHNzPwsh+J4YfQGYYdYUGj5ZvvDjUS2qgk96Nz
	 hg9OKfPzs2DGg==
Subject: Re: [PATCH net-next v8 10/15] iavf: use new opcodes to request more
 than 16 queues
From: netdev-bot+sashiko@kernel.org
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com, aleksandr.loktionov@intel.com,
 mschmidt@redhat.com, edumazet@kernel.org, horms@kernel.org,
 davem@davemloft.net, jiri@resnulli.us, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, andrew+netdev@lunn.ch,
 jacob.e.keller@intel.com, jedrzej.jagielski@intel.com, anzaki@gmail.com,
 brett.creeley@amd.com, poros@redhat.com, donald.hunter@gmail.com,
 cratiu@nvidia.com
Date: Sun, 13 Dec 2026 01:21:04 +0000
Message-ID: <179712486404.3136.6993462106348321195@kernel.org>
In-Reply-To: <20261211215053.87951-11-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-11-przemyslaw.kitszel@intel.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 7 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In LARGE mode, the init-time queue request has no limit on how
  often it repeats when a PF reset leaves fewer queues than requested.
- [Medium] When the region width changes, the
  VIRTCHNL_OP_GET_MAX_RSS_QREGION case in iavf_virtchnl_completion()…
- [Medium] iavf_close() copies adapter->aq_required into aq_to_restore,
  masks aq_required down to IAVF_FLAG_AQ_GET_CONFIG, and calls…
- [Medium] VIRTCHNL_OP_MAP_QUEUE_VECTOR is sent in several chunks, one
  per watchdog run, from iavf_map_queue_vector().
- [Medium] iavf: incomplete in-flight queue request check in
  iavf_set_channels()
- [Medium] iavf: high-order kzalloc_objs() for rings and q_vectors with
  256 queues
- [Medium] iavf: queued queue request runs after ADq enable in
  iavf_process_aq_command()
- [Low] The commit message leaves out several user-visible changes that
  apply when VIRTCHNL_VF_LARGE_NUM_QPAIRS is negotiated.
- [Low] iavf_reset_step() now clears IAVF_FLAG_REINIT_MSIX_NEEDED after
  every successful reset, not only inside the `if (running)` branch.
- [Low] The new virtchnl.h ABI comment defines the RSS queue region as
  2^qregion_width and does not reserve 0, so qregion_width == 0 is a…
- [Low] In LARGE mode, iavf_get_rx_ring_count() returns
  min(num_active_queues, BIT(qregion_width)) rather than the number of…
- [Low] The comment on iavf_init_send_max_rss_qregion() says the function
  'Must clear IAVF_EXTENDED_CAP_RECV_RSS_QREGION if the message is not…

Pre-existing issues:
- [High] This bug was not introduced by this patch, but the new V2 path
  inherits it.

--

iavf: use new opcodes to request more than 16 queues

This patch adds the VIRTCHNL_VF_LARGE_NUM_QPAIRS capability and new
virtchnl opcodes (ENABLE/DISABLE_QUEUES_V2, MAP_QUEUE_VECTOR and
GET_MAX_RSS_QREGION) so iavf can use more than 16 queue pairs. At init it
asks the PF for one queue pair per CPU, up to 256, and ethtool -L becomes
an asynchronous queue request that the watchdog sends. It also clears
IAVF_FLAG_REINIT_MSIX_NEEDED on resets while the VF is down.

> Use the new iavf_request_queues() for ethtool -L.
> It's not only for elegance, but it enables our brittle handcoded state
> machine to go through requesting the queues before PF driver reallocates
> queue-related arrays. This is done only with VIRTCHNL_VF_LARGE_NUM_QPAIRS,
> and ethtool -L returns right after queuing the request, the watchdog
> sends it once no other op is in flight: PF resets the VF to grant it,
> a denial is only logged.

[Severity: Low]
iavf_set_channels() also requires VIRTCHNL_VF_OFFLOAD_REQ_QUEUES for this
path. Without it, the channel count is still set locally as before. Could
the message say so?

The message also leaves out several user-visible changes in LARGE mode:

- iavf_fill_rss_lut() limits the RSS LUT to the first BIT(qregion_width)
  queues, so queues above the PF RSS region get no RSS traffic
- ethtool -l max_combined, via iavf_max_channels(), changes from the VF
  allocation to max(BIT(width), vsi_res->num_queue_pairs)
- ETHTOOL_GRXRINGS, via iavf_get_rx_ring_count(), reports
  min(num_active_queues, BIT(width))
- ethtool -X rejects indirection entries at or above BIT(width)

These changes appear only in the version changelog below the --- line,
which is dropped when the patch is applied. Could they be added to the
commit message?

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
> index 888ea006c8504..2887227ee3929 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
> @@ -1643,6 +1643,11 @@ static int iavf_set_rxnfc(struct net_device *netdev, struct ethtool_rxnfc *cmd)
>  static u32 iavf_get_rx_ring_count(struct net_device *netdev)
>  {
>  	struct iavf_adapter *adapter = netdev_priv(netdev);
> +	u16 width = adapter->max_rss_qregion.qregion_width;
> +
> +	/* RSS can use only the PF RSS region, see iavf_fill_rss_lut() */
> +	if (LARGE_NUM_QPAIRS_SUPPORT(adapter) && width)
> +		return min_t(u32, adapter->num_active_queues, BIT(width));
>  
>  	return adapter->num_active_queues;
>  }

[Severity: Low]
ethtool_get_rxrings() in net/ethtool/ioctl.c passes this value to
userspace as the ETHTOOL_GRXRINGS ring count. A VF with 128 active queues
and a 64 queue RSS region would report 64 rings.

The flow director / ntuple validation in iavf still accepts any q_index
below num_active_queues, so the driver gives two different answers for
how many RX queues it has.

Since iavf_set_rxfh() and iavf_fill_rss_lut() already enforce the region
limit, should the ring count keep reporting num_active_queues?

[ ... ]

> @@ -1730,15 +1754,29 @@ static int iavf_set_channels(struct net_device *netdev,
>  	/* All of these should have already been checked by ethtool before this
>  	 * even gets to us, but just to be sure.
>  	 */
> -	if (num_req == 0 || num_req > adapter->vsi_res->num_queue_pairs)
> +	if (num_req == 0 || num_req > iavf_max_channels(adapter))
>  		return -EINVAL;
>  
> -	if (num_req == adapter->num_active_queues)
> -		return 0;
> -
>  	if (ch->rx_count || ch->tx_count || ch->other_count != NONQ_VECS)
>  		return -EINVAL;
>  
> +	/* PF has not answered our previous request yet */
> +	if (adapter->current_op == VIRTCHNL_OP_REQUEST_QUEUES)
> +		return -EBUSY;
> +
> +	if (num_req == adapter->num_active_queues) {
> +		adapter->aq_required &= ~IAVF_FLAG_AQ_REQUEST_QUEUES;
> +		return 0;
> +	}
> +
> +	if (LARGE_NUM_QPAIRS_SUPPORT(adapter) &&
> +	    adapter->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_REQ_QUEUES) {
> +		/* the watchdog sends it once no other op is in flight */
> +		adapter->num_req_queues_next = num_req;
> +		iavf_schedule_aq_request(adapter, IAVF_FLAG_AQ_REQUEST_QUEUES);
> +		return 0;
> +	}

[Severity: Medium]
iavf_set_channels() refuses to change the channel count while ADq is
active. In LARGE mode, though, it only queues the request and returns.

Suppose an mqprio qdisc is configured before the watchdog sends the
request. __iavf_setup_tc() sets num_tc, ch_config.total_qps and
IAVF_FLAG_AQ_ENABLE_CHANNELS, but leaves IAVF_FLAG_AQ_REQUEST_QUEUES
set.

This function handles IAVF_FLAG_AQ_ENABLE_CHANNELS earlier, so ADq is
enabled first and the VF is reset. iavf_reset_step() now keeps
IAVF_FLAG_AQ_REQUEST_QUEUES across that reset. After it, this block
sends VIRTCHNL_OP_REQUEST_QUEUES with num_req_queues_next while num_tc
is non-zero.

If the PF grants it, iavf_alloc_queues() checks num_req_queues before
the ADq case, which uses ch_config.total_qps. The VF then comes up with
the ethtool -L count rather than the ADq count, while the TCs are still
configured on the netdev. That is the combination iavf_set_channels()
is meant to prevent.

Should a pending queue request be dropped when ADq is enabled? Or should
__iavf_setup_tc() return -EBUSY while one is pending, or this path check
num_tc before sending?

[Severity: Medium]
The only in-flight check here is current_op. current_op does not stay
VIRTCHNL_OP_REQUEST_QUEUES for as long as the request is pending.

Once iavf_request_queues() has sent the request, num_req_queues holds
the requested count. num_active_queues keeps the old count until the
reset that applies it. current_op goes back to VIRTCHNL_OP_UNKNOWN while
num_req_queues is still set in at least these places:

- iavf_watchdog_step(), when it sees the PF reset that grants the
  request. The netdev lock is dropped before iavf_reset_task() runs.
- iavf_down(), which cancels the current operation even if the PF has
  not answered the request yet.
- iavf_parse_vf_resource_msg(), which sets num_req_queues to
  vsi_res->num_queue_pairs and schedules a reset.

In those windows iavf_get_channels() reports num_req_queues as
combined_count. So an ethtool -L back to num_active_queues is not a
no-op in the ethtool core and reaches this function. It then hits
num_req == num_active_queues and returns 0 without touching
num_req_queues or IAVF_FLAG_REINIT_ITR_NEEDED. The pending reset still
allocates the count the user has just reverted.

An ethtool -L to a third count also gets past the -EBUSY check. It
queues a second VIRTCHNL_OP_REQUEST_QUEUES on top of the first, which
the PF may still answer or grant.

Should the pending check depend on num_req_queues (or
IAVF_FLAG_REINIT_ITR_NEEDED) rather than current_op? Then a request
would count as pending until the reset that applies it has run.

[Severity: Medium]
Can a cancelled queue request come back through iavf_close()? iavf_close()
saves aq_required and restores it after a window in which the netdev lock
is dropped:

iavf_close() {
	aq_to_restore = adapter->aq_required;
	adapter->aq_required &= IAVF_FLAG_AQ_GET_CONFIG;
	...
	netdev_unlock(netdev);
	...
	netdev_lock(netdev);

	adapter->aq_required |= aq_to_restore;
}

IAVF_FLAG_AQ_REQUEST_QUEUES is not excluded from aq_to_restore. iavf is an
ops-locked netdev, so ETHTOOL_MSG_CHANNELS_SET takes only the instance
lock (need_rtnl is false in ethnl_default_set_doit()). That lets this
path run inside the window.

During the window the flag is missing from aq_required, so
iavf_get_channels() reports num_active_queues. An ethtool -L back to that
count can then be a no-op in the ethtool core and never reach
iavf_set_channels().

The restore then puts back the stale flag with the old
num_req_queues_next, and the watchdog sends a request the user cancelled.
If a new ethtool -L runs in the window instead, the restored flag leads
to a duplicate request and an extra VF reset.

Should IAVF_FLAG_AQ_REQUEST_QUEUES be masked out of aq_to_restore?

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index beccfabff2004..c47cead348e94 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -1827,10 +1828,15 @@ static int iavf_rss_lut_resize(struct iavf_adapter *adapter, u8 *lut, u16 size)
>   *
>   * Keep the lut set by the user, unless it uses a queue out of range.
>   **/
> -static void iavf_fill_rss_lut(struct iavf_adapter *adapter)
> +void iavf_fill_rss_lut(struct iavf_adapter *adapter)
>  {
> +	struct virtchnl_max_rss_qregion *qregion = &adapter->max_rss_qregion;
>  	int max = adapter->num_active_queues;
>  
> +	/* width == 0: PF has not told us the region yet */
> +	if (LARGE_NUM_QPAIRS_SUPPORT(adapter) && qregion->qregion_width)
> +		max = min(max, (int)BIT(qregion->qregion_width));
> +

[Severity: Low]
The new comment in virtchnl.h says "The maximum RSS queue region is
2^qregion_width" and does not reserve 0. That makes qregion_width == 0 a
valid reply meaning one queue.

This function, iavf_get_rx_ring_count(), iavf_set_rxfh() and
iavf_max_channels() all treat 0 as "not known yet" and apply no limit.
iavf_init_recv_max_rss_qregion() also memsets the struct to 0, and
iavf_get_max_rss_qregion() keeps 0 on a short reply. So "unknown" and
"one queue" can't be told apart.

Would a PF that replies with width 0 end up with a LUT spread across
every active queue? The completion handler also never refills the LUT on
a 0 to 0 transition. The ice PF in this series always replies with at
least 6, so this would only affect other PFs.

Would a separate "region known" flag help here, or documenting 0 as
reserved in virtchnl.h?

[ ... ]

> @@ -2544,6 +2559,18 @@ int iavf_parse_vf_resource_msg(struct iavf_adapter *adapter)
>  	}
>  	adapter->vsi_res = vsi_res;
>  
> +	/* in LARGE mode we ask PF at init for more queues, up to one per CPU */
> +	if (adapter->state == __IAVF_INIT_GET_RESOURCES &&
> +	    LARGE_NUM_QPAIRS_SUPPORT(adapter) &&
> +	    adapter->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_REQ_QUEUES)
> +		init_req = true;
> +
> +	/* PF resets us to grant the request, but other resets could come
> +	 * first, then we have a different count and need to ask again
> +	 */
> +	if (init_req && num_req_queues != adapter->vsi_res->num_queue_pairs)
> +		num_req_queues = 0;
> +

[ ... ]

> @@ -2620,6 +2647,18 @@ int iavf_parse_vf_resource_msg(struct iavf_adapter *adapter)
>  		adapter->rss_lut_size = lut_size;
>  	}
>  
> +	if (init_req) {
> +		qnum = min_t(int, num_online_cpus(), IAVF_MAX_REQ_QUEUES);
> +		/* granted, or we have enough */
> +		if (num_req_queues || qnum <= adapter->vsi_res->num_queue_pairs)
> +			return 0;
> +
> +		adapter->current_op = VIRTCHNL_OP_UNKNOWN;
> +		adapter->extended_caps |= IAVF_EXTENDED_CAP_RECV_REQ_QUEUES;
> +
> +		return iavf_request_queues(adapter, qnum);
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
What limits this init-time request if the PF resets the VF but then
reports a count different from the one requested? The sequence looks
like this:

iavf_parse_vf_resource_msg()
  iavf_request_queues(adapter, qnum)
    adapter->num_req_queues = qnum;
PF resets the VF
iavf_reset_step()
  state <= __IAVF_INIT_FAILED, restart from __IAVF_STARTUP
iavf_parse_vf_resource_msg()
  num_req_queues (qnum) != vsi_res->num_queue_pairs (X)
    num_req_queues = 0;
  qnum > X
    iavf_request_queues(adapter, qnum) again

qnum is lowered only on the reply path in iavf_init_recv_req_queues(),
never on the reset path. The __IAVF_COMM_FAILED recovery in
iavf_watchdog_step() also resets both aq_wait_count and num_req_queues.

Could a PF that answers REQUEST_QUEUES with a reset but grants fewer
queues keep the VF cycling through init and VF resets indefinitely? The
in-tree ice PF grants exactly the requested count, so this depends on
other PF behaviour or on rebuild failures.

[ ... ]

> @@ -2745,6 +2827,65 @@ static void iavf_init_recv_offload_vlan_v2_caps(struct iavf_adapter *adapter)
>  	iavf_change_state(adapter, __IAVF_INIT_FAILED);
>  }
>  
> +/*
> + * iavf_init_send_max_rss_qregion - part of querying for RSS max queue region
> + * @adapter: board private structure
> + *
> + * Function processes send of the VIRTCHNL_OP_GET_MAX_RSS_QREGION to the PF.
> + * Must clear IAVF_EXTENDED_CAP_RECV_RSS_QREGION if the message is not sent, e.g.
> + * due to the PF not negotiating VIRTCHNL_VF_LARGE_NUM_QPAIRS.
> + */
> +static void iavf_init_send_max_rss_qregion(struct iavf_adapter *adapter)
> +{
> +	int ret;
> +
> +	WARN_ON(!(adapter->extended_caps & IAVF_EXTENDED_CAP_SEND_RSS_QREGION));
> +
> +	ret = iavf_send_max_rss_qregion(adapter);
> +	if (ret == -EOPNOTSUPP) {
> +		/* PF does not support VIRTCHNL_VF_LARGE_NUM_QPAIRS. In this
> +		 * case, we did not send the capability exchange message and do
> +		 * not expect a response.
> +		 */
> +		adapter->extended_caps &= ~IAVF_EXTENDED_CAP_RECV_RSS_QREGION;
> +	}
> +
> +	/* We sent the message, so move on to the next step */
> +	adapter->extended_caps &= ~IAVF_EXTENDED_CAP_SEND_RSS_QREGION;
> +}

[Severity: Low]
The comment says RECV must be cleared if the message is not sent, but
only -EOPNOTSUPP clears it. If iavf_send_pf_msg() fails with another
error, nothing was sent but IAVF_EXTENDED_CAP_RECV_RSS_QREGION stays set.

iavf_init_recv_max_rss_qregion() then polls for a reply that never comes
and moves to __IAVF_INIT_FAILED, which uses up an aq_wait_count retry.
Should the comment or the code be changed to match the other?

Also, this comment starts with /* rather than /**, so kernel-doc does not
pick it up, unlike the one on iavf_init_recv_max_rss_qregion().

[ ... ]

> @@ -3448,8 +3619,6 @@ void iavf_reset_step(struct iavf_adapter *adapter)
>  			err = iavf_request_traffic_irqs(adapter, netdev->name);
>  			if (err)
>  				goto reset_err;
> -
> -			adapter->flags &= ~IAVF_FLAG_REINIT_MSIX_NEEDED;
>  		}
>  
>  		iavf_configure(adapter);

[ ... ]

> @@ -3467,7 +3636,8 @@ void iavf_reset_step(struct iavf_adapter *adapter)
>  		wake_up(&adapter->down_waitqueue);
>  	}
>  
> -	adapter->flags &= ~IAVF_FLAG_REINIT_ITR_NEEDED;
> +	adapter->flags &= ~(IAVF_FLAG_REINIT_MSIX_NEEDED |
> +			    IAVF_FLAG_REINIT_ITR_NEEDED);
>  
>  	return;
>  reset_err:

[Severity: Low]
This looks like a fix for an existing bug that affects every PF, not
only LARGE mode.

Before this patch, IAVF_FLAG_REINIT_MSIX_NEEDED was cleared only in the
running branch. If iavf_parse_vf_resource_msg() set it while the VF was
down, it stayed set. A later reset then rebuilt the interrupt scheme after
num_req_queues had been zeroed, which lost a channel count set with
ethtool -L while down.

Would it make sense to split this into its own patch with a Fixes: tag so
it can reach stable?

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> index fcfeca6b3f00a..e9b6f10f08bdc 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c

[ ... ]

> @@ -2570,6 +2785,18 @@ void iavf_virtchnl_completion(struct iavf_adapter *adapter,
>  			adapter->aq_required &= ~(IAVF_FLAG_AQ_CONFIGURE_QUEUES |
>  						   IAVF_FLAG_AQ_ENABLE_QUEUES);
>  			break;
> +		case VIRTCHNL_OP_MAP_QUEUE_VECTOR:
> +			dev_err(&adapter->pdev->dev, "Failed to map queues to vectors, error %s\n",
> +				iavf_stat_str(&adapter->hw, v_retval));
> +			/* don't send the remaining queues */
> +			adapter->aq_required &= ~IAVF_FLAG_AQ_MAP_VECTORS;
> +			break;

[Severity: Medium]
When the PF NACKs one chunk of the multi-message map, this stops the
remaining chunks. The chunks already accepted stay mapped on the PF, and
ice_vc_map_q_vector_msg() can also apply part of a chunk before it fails.

Unlike the VIRTCHNL_OP_CONFIG_VSI_QUEUES case just above,
IAVF_FLAG_AQ_ENABLE_QUEUES is left set here.

Would ENABLE_QUEUES_V2 then enable queues 0..num_active_queues-1,
including those that never had an interrupt cause programmed? Those
queues would raise no interrupts. Rx would stall and Tx completions would
not be cleaned until the Tx watchdog fires, while the q_vector ring lists
still show the queues as serviced.

iavf_map_queue_vector() also records progress before the send and
ignores the send result:

	adapter->map_qps_sent += qnum;
	if (adapter->map_qps_sent == adapter->num_active_queues)
		adapter->aq_required &= ~IAVF_FLAG_AQ_MAP_VECTORS;
	iavf_send_pf_msg(adapter, VIRTCHNL_OP_MAP_QUEUE_VECTOR,
			 (u8 *)qvmaps, len);

If iavf_send_pf_msg() fails, does that chunk get skipped silently?

[ ... ]

> @@ -2713,6 +2940,22 @@ void iavf_virtchnl_completion(struct iavf_adapter *adapter,
>  			aq_required;
>  		}
>  		break;
> +	case VIRTCHNL_OP_GET_MAX_RSS_QREGION: {
> +		u16 width = adapter->max_rss_qregion.qregion_width;
> +
> +		if (v_retval || msglen != sizeof(adapter->max_rss_qregion))
> +			break;
> +		memcpy(&adapter->max_rss_qregion, msg, msglen);
> +		adapter->max_rss_qregion.qregion_width =
> +			min(adapter->max_rss_qregion.qregion_width,
> +			    ilog2(IAVF_MAX_REQ_QUEUES));
> +		/* LUT was filled before this reply, for the old region */
> +		if (adapter->max_rss_qregion.qregion_width != width) {
> +			iavf_fill_rss_lut(adapter);
> +			iavf_config_rss(adapter);
> +		}
> +		break;
> +	}

[Severity: Medium]
At this point adapter->current_op is still
VIRTCHNL_OP_GET_MAX_RSS_QREGION, because the completion clears it only at
the end. On the RSS_AQ path, iavf_config_rss()->iavf_config_rss_aq() bails
out early:

	if (adapter->current_op != VIRTCHNL_OP_UNKNOWN) {
		/* bail because we already have a command pending */
		...
		return -EBUSY;
	}

The return value is ignored here, and no aq_required flag is set to
retry.

Can the hardware keep the old LUT, possibly pointing at queues outside
the new PF RSS region, while the software LUT has already been rewritten?

[ ... ]

> @@ -2733,11 +2976,13 @@ void iavf_virtchnl_completion(struct iavf_adapter *adapter,
>  		iavf_virtchnl_ptp_get_time(adapter, msg, msglen);
>  		break;
>  	case VIRTCHNL_OP_ENABLE_QUEUES:
> +	case VIRTCHNL_OP_ENABLE_QUEUES_V2:
>  		/* enable transmits */
>  		iavf_irq_enable(adapter, true);
>  		adapter->flags &= ~IAVF_FLAG_QUEUES_DISABLED;
>  		break;
>  	case VIRTCHNL_OP_DISABLE_QUEUES:
> +	case VIRTCHNL_OP_DISABLE_QUEUES_V2:
>  		iavf_free_all_tx_resources(adapter);
>  		iavf_free_all_rx_resources(adapter);
>  		if (adapter->state == __IAVF_DOWN_PENDING) {

[Severity: High]
This bug was not introduced by this patch, but the new V2 opcodes
inherit it. The DISABLE_QUEUES completion frees all Tx and Rx rings
without checking v_retval.

iavf_enable_disable_queues_v2() now sends the Tx chunk first.
ice_vc_dis_qs_v2_msg() processes chunks in order and stops at the first
failure:

	else if (chunk->type == VIRTCHNL_QUEUE_TYPE_TX &&
		 ice_vc_dis_txq_chunk(vf, vsi, chunk))
		goto error_param;

If stopping a Tx queue fails, the Rx chunk is never processed and every
Rx queue stays enabled in hardware. Can the device then DMA received
frames into the Rx descriptor rings and buffer pages that
iavf_free_all_rx_resources() has just freed?

The ENABLE_QUEUES_V2 completion also calls iavf_irq_enable() and clears
IAVF_FLAG_QUEUES_DISABLED on an error reply. The legacy DISABLE_QUEUES
path has the same behaviour, because ice_vc_dis_qs_msg() also handles Tx
first and stops on error.

Should these completions check v_retval before freeing the rings or
enabling interrupts?

[ ... ]

> @@ -251,29 +252,46 @@ int iavf_send_vf_ptp_caps_msg(struct iavf_adapter *adapter)
>  				(u8 *)&hw_caps, sizeof(hw_caps));
>  }
>  
> +int iavf_send_max_rss_qregion(struct iavf_adapter *adapter)
> +{
> +	adapter->aq_required &= ~IAVF_FLAG_AQ_GET_MAX_RSS_QREGION;
> +
> +	if (!LARGE_NUM_QPAIRS_SUPPORT(adapter))
> +		return -EOPNOTSUPP;
> +
> +	adapter->current_op = VIRTCHNL_OP_GET_MAX_RSS_QREGION;
> +	return iavf_send_pf_msg(adapter, VIRTCHNL_OP_GET_MAX_RSS_QREGION,
> +				NULL, 0);
> +}
> +
>  /**
>   * iavf_validate_num_queues
>   * @adapter: adapter structure
>   *
>   * Validate that the number of queues the PF has sent in
>   * VIRTCHNL_OP_GET_VF_RESOURCES is not larger than the VF can handle.
>   **/
>  static void iavf_validate_num_queues(struct iavf_adapter *adapter)
>  {
> -	if (adapter->vf_res->num_queue_pairs > IAVF_MAX_REQ_QUEUES_VCV1) {
> -		struct virtchnl_vsi_resource *vsi_res;
> -		int i;
> +	u32 max_req_queues = IAVF_MAX_REQ_QUEUES;
> +
> +	if (!LARGE_NUM_QPAIRS_SUPPORT(adapter))
> +		max_req_queues = IAVF_MAX_VSI_QP;
>  
> +	if (adapter->vf_res->num_queue_pairs > max_req_queues) {
>  		dev_info(&adapter->pdev->dev, "Received %d queues, but can only have a max of %d\n",
>  			 adapter->vf_res->num_queue_pairs,
> -			 IAVF_MAX_REQ_QUEUES_VCV1);
> +			 max_req_queues);
>  		dev_info(&adapter->pdev->dev, "Fixing by reducing queues to %d\n",
> -			 IAVF_MAX_REQ_QUEUES_VCV1);
> -		adapter->vf_res->num_queue_pairs = IAVF_MAX_REQ_QUEUES_VCV1;
> -		for (i = 0; i < adapter->vf_res->num_vsis; i++) {
> -			vsi_res = &adapter->vf_res->vsi_res[i];
> -			vsi_res->num_queue_pairs = IAVF_MAX_REQ_QUEUES_VCV1;
> -		}
> +			 max_req_queues);
> +		adapter->vf_res->num_queue_pairs = max_req_queues;
> +	}
> +	for (int i = 0; i < adapter->vf_res->num_vsis; i++) {
> +		struct virtchnl_vsi_resource *vsi_res;
> +
> +		vsi_res = &adapter->vf_res->vsi_res[i];
> +		if (vsi_res->num_queue_pairs > max_req_queues)
> +			vsi_res->num_queue_pairs = max_req_queues;
>  	}
>  }
>  

[Severity: Medium]
This raises the VF queue limit from 16 to IAVF_MAX_REQ_QUEUES (256).
iavf_parse_vf_resource_msg() also now asks for one queue pair per
online CPU at init. Both make the arrays sized by the queue count much
larger than before.

iavf_alloc_queues() allocates tx_rings and rx_rings with kzalloc_objs().
struct iavf_ring is ____cacheline_internodealigned_in_smp and is a
few hundred bytes. At 256 queues each array is around 80KB, an order-5
allocation. iavf_alloc_q_vectors() comes out at about order 4 with 64
q_vectors. Both are above PAGE_ALLOC_COSTLY_ORDER. With the old 16
queue cap they were well below it.

These allocations do not happen only at probe.

iavf_reset_step() reaches them through iavf_reinit_interrupt_scheme()
on every reset that reinits the queues, with the netdev lock held. That
includes the reset that grants an ethtool -L request. On a fragmented
system a costly-order allocation can stall in compaction or fail. An
-ENOMEM there goes to reset_err and iavf_disable_vf(), which leaves the
VF disabled.

None of these arrays seem to need physically contiguous memory. Could
they use kvzalloc-style allocations, with kvfree() in iavf_free_queues()
and iavf_free_q_vectors()? Or does something rely on them being
kmalloc memory?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
