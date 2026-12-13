Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124870;
	b=RCrT+YPdtN6HSxXi8vWnFoUqQ0ivMMDpP4CO9o9+tg/LCIMDgXQnIWKq/doD/rCNB0uG
	 ZJTTTqVcMAD1TfgHN09OByrGRbwUnbHeQM2tGLNKovbO8E3IByWyP2V9pvL+RyiXQBA+y
	 r8FBS1Rmz4Sf1xi1Om4p9TVD/428+ABX+7b0N1do539qkHHUtKAZFrbFr2K4Iw/iO7aHW
	 KHDoOchljn+uv7wf7XsHtJLtD5K95LfWHLgIY6tVjRknE/ZX0E9WjwXAr7HC4dk7KSQpI
	 e2I7NRP4r3BYiHQOz3VqB4Q10MVt11nWmrfrHqDvTPkdeUVtmuzWvZqk8tot103q4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124870;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ONL3p2YSiwhMgFr+x3FzgONsBgI/yLXUxTj/LomCur4=;
	b=kVjotQtck9SfJvHsnsPMNZA3lQeSaW/oTYDAdaBMd46bcX/aJkPnKTtTNu2WAu2E2pcB
	 UgEDJrwiU9qJF1KoMMseD430Pw+uGJeghu91zkDMa/OQ1C6nm6zga8mWc5CzOgo5t9Tng
	 kPo5K1fJhTitJZuhae49zlEx/cyKD3nIid9fNu3fpY7oZMirSAf50tDOHa71LGoFDclhz
	 wE6fpE5TGr/WQbGep1e8+K2j2ME5J92fTLbnWa3LR1mcfy/H6mViYdSj5mewGmyBagG67
	 /8gOiY7AA+ZeantQLo8JH055JCRiQH4iPF5LUKYtFVCFkShmryY92PHPExldVhUe6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdBFtZtG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D762606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdBFtZtG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DADF1F00936;
	Sun, 13 Dec 2026 01:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124869;
	bh=ONL3p2YSiwhMgFr+x3FzgONsBgI/yLXUxTj/LomCur4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kdBFtZtG8ov+I5UDYT2DDI69+/pVjUvneMZJWX06dm3kq5XWj7W1cyvOTsd0lMVia
	 L1DPRTlw2TN37tZ3wZyse7Wxnr5o8bjCRu2Ibdlq0zSkZWm4XXSfIMxg/t5hMNvMLd
	 c57O3VAjMa8l4JHmkIxeUrwBcF6kpEN7RXmhEPPd7VW2v7skvfxPh80zndbsYz5wKb
	 FQuCPUyUcYmd/qhhiiyAuaClDzPTU236B/ZWHBlvYpJv9BxGG+ykc5G6OTBXakFjEo
	 ltzCFioHoFEveWOrdg1RKU7yB/CRoWptBvv4XYWMRviJNKhMTh7u+fn+AXI7T3chC0
	 vX6g8KmFUGeFg==
Subject:
 Re: [PATCH net-next v8 13/15] ice: represent RSS LUTs as devlink resources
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
Date: Sun, 13 Dec 2026 01:21:08 +0000
Message-ID: <179712486803.3136.11579925705458390442@kernel.org>
In-Reply-To: <20261211215053.87951-14-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-14-przemyslaw.kitszel@intel.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ice: premature devlink rate tree teardown in
  ice_setup_tc_mqprio_qdisc()
- [Low] The commit message body leaves out two behaviour changes that the
  patch makes; they are described only in the v7/v8 changelog below the…
- [Low] In dual-NAC mode, ice_devl_whole_dev_resources_register()
  (drivers/net/ethernet/intel/ice/devlink/resource.c:623) reports the…
- [Low] The new ADQ gate in ice_setup_tc_mqprio_qdisc() (ice_main.c:9212)
  calls ice_rss_lut_is_reassigned(), which returns true whenever…

--

ice: represent RSS LUTs as devlink resources

This commit exposes the E800 RSS LUTs as devlink resources. Each PF gets a
runtime "rss_lut" resource that switches it between its PF LUT and a global
LUT. The whole-device instance gets read-only rss_lut_512 and rss_lut_2048
counters. The PF LUT assignment is restored after a reset, and ADQ and LUT
reassignment are made mutually exclusive.

> diff --git a/drivers/net/ethernet/intel/ice/devlink/resource.c b/drivers/net/ethernet/intel/ice/devlink/resource.c
> new file mode 100644
> index 0000000000000..8a508f2f9b66a
> --- /dev/null
> +++ b/drivers/net/ethernet/intel/ice/devlink/resource.c
> @@ -0,0 +1,643 @@

[ ... ]

> +/* ethtool core sizes RSS buffers by rss_table_size under rtnl, and the new
> + * LUT is filled based on NETIF_F_RXHASH, which is also changed under rtnl
> + */
> +static int ice_rss_lut_pf_size_set(u64 size, struct netlink_ext_ack *extack,
> +				   void *priv)
> +{
> +	struct ice_pf *pf = priv;
> +	int err;
> +
> +	if (test_bit(ICE_FLAG_DEVLINK_RELOAD_INCOMPLETE, pf->flags))
> +		return -EBUSY;

[Severity: Low]
ice_devlink_reinit_down() sets ICE_FLAG_DEVLINK_RELOAD_INCOMPLETE, and only
a successful ice_devlink_reinit_up() clears it. So after a failed devlink
reload, every "devlink resource set ... path rss_lut" returns -EBUSY from
here.

Should this set an extack message, like the other rejections in
ice_rss_lut_set() do? Right now the user gets a bare EBUSY with no
explanation.

The commit message body doesn't mention this new flag. It also doesn't
mention that ice_setup_tc_mqprio_qdisc() now clears ICE_FLAG_TC_MQPRIO when
ADQ setup fails, both on the "Rebuild of main VSI failed again" path and on
the exit: error path:

	if (ret) {
		vsi->all_numtc = 0;
		vsi->all_enatc = 0;
		clear_bit(ICE_FLAG_TC_MQPRIO, pf->flags);
	}

Before this patch the flag stayed set after a failed mqprio offload.
ice_prepare_for_reset() and ice_rebuild_channels() both branch on it.

Both changes are described only in the v7/v8 changelog below the "---",
which is dropped when the patch is applied. Could they be described in the
commit message itself?

[ ... ]

> +void ice_devl_whole_dev_resources_register(const struct ice_hw *hw,
> +					   struct ice_adapter *adapter)
> +{
> +	struct devlink *devlink = adapter->devlink;
> +	int global_lut_cnt = ICE_NUM_GLOBAL_LUTS;
> +	int pf_lut_cnt = hw->dev_caps.num_funcs;
> +
> +	devl_assert_locked(devlink);
> +	/* see ice_devl_pf_id() and ice_devl_res_tbl() */
> +	if (ice_is_dual(hw)) {
> +		global_lut_cnt = 2 * ICE_NUM_GLOBAL_LUTS;
> +		pf_lut_cnt = 2 * ICE_PORTS_PER_QUAD;
> +	}

[Severity: Low]
In dual-NAC mode the rss_lut_2048 size is fixed at 2 * ICE_PORTS_PER_QUAD
(8). The non-dual branch uses hw->dev_caps.num_funcs. ice.rst describes this
size as "The number of PF LUTs of the device", with one PF LUT per PF.

ice_devl_pf_id() makes the same assumption when it offsets the PFs of the
secondary NAC:

	return hw->logical_pf_id + ICE_PORTS_PER_QUAD;

ICE_PORTS_PER_QUAD is a PHY quad lane constant, not a PF count, and nothing
checks it against num_funcs.

If a dual-NAC E825C NAC exposes fewer than 4 PFs, wouldn't the reported size
be larger than the real number of PF LUTs? occ could then never reach size.
It isn't clear whether such configurations exist. If they can, should
pf_lut_cnt come from the actual PF counts of the NACs?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 1f487905d0210..10007e40cff68 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -9191,8 +9208,14 @@ static int ice_setup_tc_mqprio_qdisc(struct net_device *netdev, void *type_data)
>  				   ret);
>  			return ret;
>  		}
> +		scoped_guard(ice_adapter_devl, pf->adapter) {
> +			if (ice_rss_lut_is_reassigned(pf)) {
> +				dev_err(dev, "RSS LUTs reassigned via devlink, can't configure ADQ\n");
> +				return -EOPNOTSUPP;
> +			}
> +			set_bit(ICE_FLAG_TC_MQPRIO, pf->flags);
> +		}

[Severity: Medium]
ice_tear_down_devlink_rate_tree() runs a few lines above this, before
the new ice_rss_lut_is_reassigned() check. It calls
devl_rate_leaf_destroy() for every VF rate leaf, and then
devl_rate_nodes_destroy() on the PF devlink instance.

Take a PF that holds a global LUT, or has given its PF LUT away. A
"tc qdisc add ... mqprio hw 1 mode channel" on it is rejected with
-EOPNOTSUPP, but only after the whole devlink rate tree of the PF has
been destroyed. Nothing restores it. The ADQ request failed, yet the
user still has to recreate the rate nodes and the VF tx_share and
tx_max settings by hand.

A failing ice_validate_mqprio_qopt() already had this ordering
problem. This patch adds a new rejection, though, and it hits the
setups the LUT reassignment is meant for: PFs that hand RSS LUTs to
their VFs. Those PFs are also the ones most likely to have VF rate
limits configured.

Could the reassignment check, together with the set_bit() of
ICE_FLAG_TC_MQPRIO under the adapter devl lock, move ahead of
ice_tear_down_devlink_rate_tree()? For example, right after
ice_validate_mqprio_qopt(). The teardown can't fail, so doing it
after the flag is set would still leave a consistent state. Or is
there a reason the teardown has to come first?

[Severity: Low]
Can this reject ADQ while a reset is running, even though nothing was
reassigned through devlink?

ice_rss_lut_is_reassigned() returns true whenever
pf_luts.owner[pf_id] != pf. During a reset, the PF VSI rebuild drops the PF
LUT and takes it back in two separate adapter devl sections:

ice_rebuild()
  ice_vsi_rebuild_by_type(pf, ICE_VSI_PF)
    ice_vsi_rebuild(vsi, ICE_VSI_FLAG_INIT)
      ice_vsi_decfg()
        ice_free_rss_lut_flr(pf)    <- owner[pf_id] = NULL
      ice_vsi_cfg_def()
        ice_take_rss_lut_pf(pf)     <- owner[pf_id] = pf

ice_rebuild() holds neither rtnl nor the adapter devl lock across this
sequence. ice_setup_tc_mqprio_qdisc() runs under rtnl and has no
ice_is_reset_in_progress() check.

So a "tc qdisc add ... mqprio hw 1 mode channel" that lands in this window
would fail with -EOPNOTSUPP and the message "RSS LUTs reassigned via
devlink". The devlink side already covers this case. ice_rss_lut_set()
returns -EBUSY during a reset, and ice_rss_lut_pf_size_get() treats the
transient state as a PF LUT.

Should the mqprio gate also check for a reset in progress, or otherwise tell
this window apart from a real devlink reassignment?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
