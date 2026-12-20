Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728051;
	b=vmjwU7BYQ8SCUR4fIteiEWTc/JvSS49E6PY8GIAOPNu1PHmayYs2B7aeVj7jP/lcV5NN
	 2b5WE8kUPihUn+DdpeqwNENtO3eA7VtsTU5Zk4R99k2cXgnNxe/o8Jb14k1mwLEoKYvaZ
	 W2WRmOJ8jlQHGt44dD5D1tfGv3RfHzGpVkbBhXmWtMjdlF8AViG8ItTXnDdu4jEthtQHY
	 TAHrl+JBaY6ebbVdPRA9NZDtvB3zzV+vNeGaHrA+6NveTCW0+DbOLJLmaX6N75wJ1oTtY
	 Xq1NbC0kZX2L6wR4eK8OU4kMCiNvK80NYX0mzqTrFmGsV0uGeiaBXpGgSDc5XgNLVDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728051;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CNsGeZ1133vph6mw/PBcyGQknYAyymwW8nbwO1g/vdo=;
	b=A6YOQveOzSJbfFOJ7VehYiNirI5BWdtFwRXxqVeSxjq1UHWjOGJdx+/8EnTGQzkfNjA9
	 qslCn09kTLR9JdH3kRPnc5DPemlazYjxUa9jYEIdyIC0AXj0MK4EHcmDtGWEzaEIUZVfN
	 sVTJ3fw3WyRamaUl1lZ8QkdStuNdbC6GYTltcqDVkH5KqXB6/Cc2gMw269j7MQ8rmIn+8
	 AXvXE9JUy7KZfrYxrZ7v50Jab1ktNy5bdUILyG6ycVR2p591ibzLCohNQpLyfwaot6fcM
	 pIOZ5dqAIG1U9n5HahRnxRsarQHoxYMZPRyZYPqsyFspaiy01rklz09rWZcr7Xcc7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV8H2b87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76667606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV8H2b87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69DB61F000DE;
	Sun, 20 Dec 2026 00:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728051;
	bh=CNsGeZ1133vph6mw/PBcyGQknYAyymwW8nbwO1g/vdo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QV8H2b87JQsBLMuRvg80jP8a6WvopmIqEe0BACCZ2M+wjrA8R30oiA2pVgxEEMRH/
	 bpwiUqS+NBJhlA2KI6q5n2QjIAmyNm/P80E97nXf6dS2fX0XxguxAjaM6ThJIXfwx6
	 S8s12uug+ixcUyq2tY5e8iUxXgk4/iDyBAnkqBw3c51NqHG7/m7huj7pRVfFrtbX2J
	 9ck5SvZfrI9fIpivoIaf4la5RBRV2TwfnVWqKzhhXtiLRtW8GtIZrYflbQFKz25/6Z
	 vb72ZaG9GBGTOPV/L54cRpShDJYKfBbksU9ZAjMEFnaeGuvhvZmzT0FYIljSbOZZP4
	 tSkMnYGrSuETg==
Subject: Re: [PATCH net-next v8 12/13] bnxt_en: Fix ring accounting/validation
 when rings are constrained by FW
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Sun, 20 Dec 2026 00:54:09 +0000
Message-ID: <179772804994.3147.12803229447067041820@kernel.org>
In-Reply-To: <20261218041645.3889945-13-michael.chan@broadcom.com>
References: <20261218041645.3889945-13-michael.chan@broadcom.com>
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

- [High] In combined mode (BNXT_FLAG_SHARED_RINGS), bnxt_adj_rings() now
  clamps RX to TX even when no XDP program is attached:…
- [Medium] When FW grants fewer rings than requested,
  __bnxt_reserve_rings() copies the grant into hw_resc->resv_*…

--

bnxt_en: Fix ring accounting/validation when rings are constrained by FW

This patch changes how the driver handles firmware ring grants that are
smaller than requested. bnxt_adj_tx_rings() becomes bnxt_adj_rings(). It
scales TX rings evenly across TCs and XDP and, in combined channel mode,
clamps RX and TX to match even without XDP. bnxt_rings_ok() now checks
for a minimum viable configuration, and __bnxt_reserve_rings() only
calls bnxt_adj_rings() when bp->bnapi has not been allocated.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 508245eb1cfbc..5e5c1cad64e72 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -8328,49 +8355,67 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)

[ ... ]

>  	tx_cp = bnxt_num_tx_to_cp(bp, hwr.tx, bp->tx_nr_rings_xdp, rx_rings);
>  	hwr.cp = sh ? max_t(int, tx_cp, rx_rings) : tx_cp + rx_rings;
> -	if (hwr.tx != bp->tx_nr_rings) {
> -		netdev_warn(bp->dev,
> -			    "Able to reserve only %d out of %d requested TX rings\n",
> -			    hwr.tx, bp->tx_nr_rings);
> +
> +	if (!bnxt_rings_ok(bp, &hwr)) {
> +		rc = -ENOMEM;
> +		goto reserve_rings_exit;
>  	}
>  	bp->tx_nr_rings = hwr.tx;
> +	bp->rx_nr_rings = rx_rings;
> +	bp->cp_nr_rings = hwr.cp;
> +
> +	if (!bp->bnapi)
> +		bnxt_adj_rings(bp);

[Severity: Medium]

By this point bnxt_copy_reserved_rings() has already stored the firmware
grant in hw_resc->resv_*. bnxt_adj_rings() can then reduce three counts
below that grant:

  - bp->tx_nr_rings, through integer division by tcs or tcs + 1
  - bp->rx_nr_rings, through the new combined-mode clamp
  - bp->cp_nr_rings

The commit message says:

    Any leftover rings after integer division are intentionally left unused
    and stay reserved until the next reservation.

On the __bnxt_open_nic() path, nothing reserves again after this. Only
bnxt_set_dflt_rings() calls __bnxt_reserve_rings() a second time. So while
the interface is up, the PF holds more rings in firmware than the driver
counts show.

Can this throw off the SR-IOV budget? The VF calculations use the driver
counts, not the PF's actual reservation:

drivers/net/ethernet/broadcom/bnxt/bnxt_sriov.c:bnxt_hwrm_func_vf_resc_cfg() {
    ...
	vf_tx_rings = hw_resc->max_tx_rings - bp->tx_nr_rings;
    ...
}

drivers/net/ethernet/broadcom/bnxt/bnxt_sriov.c:bnxt_sriov_enable() {
    ...
		if (hw_resc->max_tx_rings - bp->tx_nr_rings >= min_tx_rings &&
		    avail_cp >= min_tx_rings)
			tx_ok = 1;
    ...
}

On P5, bnxt_get_avail_cp_rings_for_en() also subtracts bp->rx_nr_rings
and bp->tx_nr_rings.

For example, with 4 TCs and 30 TX rings granted, bnxt_adj_rings() uses 28.
The PF still holds the other 2, but they are counted as free for VFs.

Under the default strategy these values go to firmware as min_tx_rings,
min_rx_rings and min_cmpl_rings. Could the VF minimums plus the PF
reservation then exceed the function maximum? If so,
HWRM_FUNC_VF_RESOURCE_CFG could fail and bnxt_cfg_hw_sriov() would enable
fewer VFs than requested. Depending on firmware policy, the guarantees
could also end up over-committed.

Before this patch, the FW-constrained path kept bp->tx_nr_rings and
bp->rx_nr_rings equal to the grant. The TC case went through the TC reset
path instead. So this mismatch looks new.

[ ... ]

> @@ -13371,13 +13429,30 @@ static void bnxt_set_xdp_tx_rings(struct bnxt *bp)
>  	bp->tx_nr_rings += bp->tx_nr_rings_xdp;
>  }
>  
> -static void bnxt_adj_tx_rings(struct bnxt *bp)
> +static void bnxt_adj_rings(struct bnxt *bp)
>  {
> -	/* Make adjustments if reserved TX rings are less than requested */
> -	bp->tx_nr_rings -= bp->tx_nr_rings_xdp;
> -	bp->tx_nr_rings_per_tc = bnxt_tx_nr_rings_per_tc(bp);
> -	if (bp->tx_nr_rings_xdp)
> -		bnxt_set_xdp_tx_rings(bp);
> +	int tcs = bp->num_tc ? bp->num_tc : 1;
> +	int rx = bp->rx_nr_rings;
> +
> +	/* Make adjustments to rings based on TC/XDP/shared rings policies */
> +	if (bp->tx_nr_rings_xdp) {
> +		tcs++;
> +		bp->tx_nr_rings_per_tc = bp->tx_nr_rings / tcs;
> +		bp->tx_nr_rings_xdp = bp->tx_nr_rings_per_tc;
> +	} else {
> +		bp->tx_nr_rings_per_tc = bnxt_tx_nr_rings_per_tc(bp);
> +	}
> +
> +	if (bp->flags & BNXT_FLAG_SHARED_RINGS) {
> +		bp->tx_nr_rings_per_tc = min(bp->tx_nr_rings_per_tc, rx);
> +		bp->rx_nr_rings = bp->tx_nr_rings_per_tc;

[Severity: High]

In combined mode this clamp now applies even with no XDP program
attached. Before this patch, a firmware shortfall that only affected TX
left bp->rx_nr_rings alone. For example, with 8 RX granted and only 4 of
8 TX granted, the old code kept rx=8/tx=4, while this drops RX to 4.

After this point only the default RSS table is rechecked, through
bnxt_check_rss_tbl_lost() and bnxt_reset_dflt_rss_tbl(). Two kinds of
stored RX index are not rechecked against the new count:

  - non-default ethtool RSS context indirection tables
  - user n-tuple filter rxq values

The ethtool core checked those against the channel count only when the
user set them.

bnxt_alloc_mem() then sizes bp->rx_ring[] (and bp->vnic_info[] when RFS is
on) from the reduced count. Later, __bnxt_open_nic() reprograms the
saved RSS contexts:

bnxt_hwrm_realloc_rss_ctx_vnic()
  __bnxt_setup_vnic_p5()
    bnxt_hwrm_vnic_set_rss_p5()
      bnxt_fill_hw_rss_tbl_p5()

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_fill_hw_rss_tbl_p5() {
    ...
		else if (vnic->flags & BNXT_VNIC_RSSCTX_FLAG)
			j = ethtool_rxfh_context_indir(vnic->rss_ctx)[i];
    ...
		rxr = &bp->rx_ring[j];

		ring_id = rxr->rx_ring_struct.fw_ring_id;
		*ring_tbl++ = cpu_to_le16(ring_id);
		ring_id = bnxt_cp_ring_for_rx(bp, rxr);
    ...
}

Can j be at or above the new bp->rx_nr_rings here? If so, this reads past
the end of bp->rx_ring[] and then dereferences rxr->rx_cpr loaded from
that memory.

The n-tuple replay has the same problem. On firmware without
BNXT_FW_CAP_CFA_RFS_RING_TBL_IDX_V2, the path is bnxt_cfg_usr_fltrs() ->
bnxt_cfg_one_usr_fltr() -> bnxt_hwrm_cfa_ntuple_filter_alloc():

	} else {
		vnic = &bp->vnic_info[fltr->base.rxq + 1];
		req->dst_id = cpu_to_le16(vnic->fw_vnic_id);
	}

Nothing checks the stored rxq against the smaller vnic_info[] array. With
V2, a stale ring index is sent to firmware instead.

The commit message says:

    As noted in the cover letter, we have similar existing issues
    regarding RSS tables for non-default RSS contexts and user defined
    n-tuple filters when RX rings shrink due to FW or MSI-X constraints.
    The fixes for these are deferred to a separate patchset.

The underlying problem already existed. What is new here is the trigger:
a TX-only shortfall in non-XDP combined mode now shrinks RX. The last
patch in the series ("bnxt_en: Fix ring accounting/validation when IRQs
are constrained") adds another caller, bnxt_adj_rings_to_irqs(), and it
also only rechecks the default table.

Could the non-XDP RX clamp be left out until the non-default RSS context
tables and n-tuple filters are rechecked against the new RX count?

> +		if (bp->tx_nr_rings_xdp)
> +			bp->tx_nr_rings_xdp = bp->tx_nr_rings_per_tc;
> +	}
> +
> +	bp->tx_nr_rings = bp->tx_nr_rings_per_tc * tcs;
> +	bnxt_set_cp_rings(bp, bp->flags & BNXT_FLAG_SHARED_RINGS);
> +	bnxt_reset_dflt_rss_tbl(bp);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218041645.3889945-1-michael.chan%40broadcom.com
