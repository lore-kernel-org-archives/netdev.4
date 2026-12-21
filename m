Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848787;
	b=O4m1mqfrjRVthNk246AQAPcc+TzrKTGdS84p+wsPVDU7e6AwHEodz4/qD0C9v5QbhsCj
	 k2XvHv8HeiHibxW8+bg916yYwCE2fkFpiXbGfPnnwVsmNVWgT5wtQMmRJR3gPJe0TdSXA
	 NiJqUvyfAXjIKyOJ4y7pe8GN81Z+0MhXeyCKBEjVwLNDiwz3lhFpZKdQA7y0gnwiO6ZB+
	 ZCWVGx+jVmW2n/6HI3IPO0xvUW3SmJGY+R2IpFjmi6QeIH/hverWZkf+jYKVCo80lLzIp
	 +TTdaWQ8/JyhNrrdT9UTS3RbZiBsB1QTSqH/rYb3EuOVFmY3chvPjkIqQVSotmaJwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848787;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+JJ/yYUgdUPXKWviu8dyJpXiryiIR4Oi0PiZFrPtPuU=;
	b=HDKgEn9dByrhVCn1cj+Ds5S/qqgR5cMHGqwbdZkaKGaZvPmAPGBJ/I3RxObHI3yJBUO4
	 /OwKQ02QgOmCmmfA4mfFlX0NxsZ9niDz+IrtWK/flfJPmamiMYhXgP/XnIZIW6S4wJYH3
	 UjfE3lVe4E7hrOHDcW9Gbfzesv/9wb3tgberS0WXSlXy7kZm2GuoDSvYYhDPATejbSkgw
	 ivzt6slJaQQuseoS0BC7SFtJmCXHDRc3XYlE3eh7tUjijUHL6gQkQv+eXxUBUWF9xnNw4
	 GBD2ikdFB5WrT4b5HHCPfnJuk4Ac0JZvsRETwhGNh+xcjlbKwJ6x0D/v2YSLdqwsX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7jRAncE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE1F606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7jRAncE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA191F000D9;
	Mon, 21 Dec 2026 10:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848786;
	bh=+JJ/yYUgdUPXKWviu8dyJpXiryiIR4Oi0PiZFrPtPuU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P7jRAncE7yJO7rsfi+xTo65Ks8oWI42zZVpvZlIUMHdAe0nJ0swm7169aHy97wpjb
	 V7tJAR9bKYLAg6amn3K6xBk9aDmuxGvKQYxR3fGn3dfcHpa3PBtBNFd3LrFBJGS7FO
	 89zM4d7DM8Bw1zxZnTjNLcc+lQzFA/yJ9/lBOMTYHjsU2xFiadTOuEs80IwYcfGkAW
	 eMNq3vKDhhhjl0Zu43YDU0Z7awrBifg86xumhabSX0A/AkA+IJq2VHaHslVEO0q2+A
	 ZVYguADxrkiCUCzk1JIGGLLwXnMiZYX4mtL8CHD8SKqm+lf61GlIeq5TEJDuFD71iN
	 vtTdPsq1wb/FQ==
Subject: Re: [PATCH net 1/2] ixgbe: fix NULL pointer dereference on MDD event
 without VFs
From: netdev-bot+sashiko@kernel.org
To: anthony.l.nguyen@intel.com
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, t.lamprecht@proxmox.com, jedrzej.jagielski@intel.com,
 przemyslaw.kitszel@intel.com, horms@kernel.org, s@tyryshkin.me,
 melissa.romanus@proton.me
Date: Mon, 21 Dec 2026 10:26:25 +0000
Message-ID: <179784878554.3147.1011975774213772318@kernel.org>
In-Reply-To: <20261218222525.1015951-2-anthony.l.nguyen@intel.com>
References: <20261218222525.1015951-2-anthony.l.nguyen@intel.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: ixgbe_check_mdd_event() still returns
  true for PF-owned pools, and its second caller still sends PF-ring…

Pre-existing issues:
- [High] ixgbe_handle_mdd_event() and ixgbe_vf_handle_tx_hang() access
  vfinfo without vfs_lock and without a num_vfs bound, so they race with…
- [Medium] ixgbe_set_rx_drop_en() calls enable_mdd() unconditionally
  after rewriting SRRCTL.
- [Low] In ixgbe_check_mdd_event(), the dev_warn still prints "Malicious
  event on VF %d" for every set bit.
- [Low] For PF-owned pools (index >= num_vfs), ixgbe_check_mdd_event()
  only clears the WQBR_TX/WQBR_RX block bits through restore_mdd_vf().

--

ixgbe: fix NULL pointer dereference on MDD event without VFs

ixgbe_check_mdd_event() used to dereference adapter->vfinfo and ping the
mailbox for every flagged pool. With SR-IOV disabled this crashed the host
on a NULL vfinfo, and with SR-IOV enabled a PF pool event wrote past the
end of vfinfo. The patch still releases the queues of every flagged pool,
but only pools below num_vfs (checked under vfs_lock) get the CTS
notification.

Link: https://bugzilla.proxmox.com/show_bug.cgi?id=7874

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c
> index 431d77da15a5f..7edb84986a312 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c

[ ... ]

> @@ -1466,11 +1467,16 @@ bool ixgbe_check_mdd_event(struct ixgbe_adapter *adapter)
>  
>  			hw->mac.ops.restore_mdd_vf(hw, i);

[Severity: Low]
This is a pre-existing issue, but for pools at or above num_vfs, is
clearing the block bits through restore_mdd_vf() enough on its own?

ixgbe_restore_mdd_vf_x550() only does the RW1C writes:

    IXGBE_WRITE_REG(hw, IXGBE_WQBR_TX(idx), val);
    IXGBE_WRITE_REG(hw, IXGBE_WQBR_RX(idx), val);

VF pools also get clear_to_send = 0 and a CTS ping, so the VF rebuilds
its rings. Nothing re-initialises the PF's own ring for a PF pool.

Could the offending descriptor be fetched again and raise repeated MDD
events? Or could the PF ring stall until the generic Tx hang detection in
ixgbe_clean_tx_irq() resets the adapter?

This depends on hardware re-fetch behaviour that has not been verified.
The handling of PF pools here is unchanged by this patch. After the
follow-up commit "ixgbe: do not enable MDD without VFs", MDD is armed only
when VFs exist.

>  
> -			/* get the VF to rebuild its queues */
> -			adapter->vfinfo[i].clear_to_send = 0;
> -			ping = IXGBE_PF_CONTROL_MSG |
> -			       IXGBE_VT_MSGTYPE_CTS;
> -			ixgbe_write_mbx(hw, &ping, 1, i);
> +			/* indexes >= num_vfs are PF queues, no VF to notify */

[Severity: Low]
This isn't a bug introduced by this patch, but this comment gives the pool
index two meanings. The dev_warn() just above still labels every set bit
as a VF:

    dev_warn(&adapter->pdev->dev,
             "Malicious event on VF %d tx:%x rx:%x\n", i,

With SR-IOV disabled, a PF queue event is logged as "Malicious event on
VF 0", as in the splat quoted in the commit message. Should the message
distinguish PF pools from VF pools?

The kernel-doc of ixgbe_handle_mdd_x550() also says "@vf_bitmap: output
vf bitmap of malicious vfs". The code sets a bit for every malicious pool,
PF pools included.

> +			spin_lock_irqsave(&adapter->vfs_lock, flags);
> +			if (i < adapter->num_vfs) {

[Severity: High]
This isn't a bug introduced by this patch, but the locked num_vfs check
is only added here. Does the other MDD caller in ixgbe_main.c still race
with SR-IOV disable?

On E610, ixgbe_clean_tx_irq() calls ixgbe_handle_mdd_event() from NAPI
context. That function tests vfinfo without vfs_lock:

ixgbe_handle_mdd_event() {
    if (adapter->vfinfo && ixgbe_check_mdd_event(adapter)) {
        /* vf mdd info and malicious vf detected */
        if (!ixgbe_get_vf_idx(adapter, tx_ring->queue_index, &vf))
            ixgbe_vf_handle_tx_hang(adapter, vf);
    ...
}

ixgbe_vf_handle_tx_hang() then dereferences adapter->vfinfo[vf] with no
lock and no num_vfs bound.

At the same time, writing 0 to sriov_numvfs runs
ixgbe_pci_sriov_disable()->ixgbe_disable_sriov() while NAPI is still
running:

ixgbe_disable_sriov() {
    spin_lock_irqsave(&adapter->vfs_lock, flags);
    adapter->num_vfs = 0;
    spin_unlock_irqrestore(&adapter->vfs_lock, flags);
    ...
    kfree(adapter->vfinfo);
    adapter->vfinfo = NULL;
    ...
}

CPU0                                CPU1
ixgbe_handle_mdd_event()
  adapter->vfinfo != NULL
  ixgbe_check_mdd_event()
                                    ixgbe_disable_sriov()
                                      num_vfs = 0
                                      kfree(adapter->vfinfo)
                                      adapter->vfinfo = NULL
  ixgbe_vf_handle_tx_hang()
    adapter->vfinfo[vf].vf_mac_addresses

Can CPU0 read freed memory, or NULL, here? Once tx_hang_count[vf] reaches
IXGBE_MAX_TX_VF_HANGS, ixgbe_set_vf_link_state() also writes vfinfo[vf].

The later commit in this series does not touch this path.

> +				/* get the VF to rebuild its queues */
> +				adapter->vfinfo[i].clear_to_send = 0;
> +				ping = IXGBE_PF_CONTROL_MSG |
> +				       IXGBE_VT_MSGTYPE_CTS;
> +				ixgbe_write_mbx(hw, &ping, 1, i);
> +			}
> +			spin_unlock_irqrestore(&adapter->vfs_lock, flags);
>  		}
>  
>  		ret = true;

[Severity: High]
ret is still set to true for every flagged pool, including the PF pools
that the new comment says have no VF. Is that consistent with the
kernel-doc?

 * Return: true if there is a VF on which MDD event occurred, false otherwise.

The other caller, ixgbe_handle_mdd_event() in ixgbe_main.c, treats a true
return as a malicious VF. It derives the VF from the PF Tx ring that hung:

    if (adapter->vfinfo && ixgbe_check_mdd_event(adapter)) {
        /* vf mdd info and malicious vf detected */
        if (!ixgbe_get_vf_idx(adapter, tx_ring->queue_index, &vf))
            ixgbe_vf_handle_tx_hang(adapter, vf);

ixgbe_get_vf_idx() bounds the queue only by num_tx_queues, never by
num_vfs:

    *vf = queue / queue_count;

ixgbe_vf_handle_tx_hang() then uses that index:

ixgbe_vf_handle_tx_hang() {
    ...
           hw->bus.func, vf, adapter->vfinfo[vf].vf_mac_addresses);

    adapter->tx_hang_count[vf]++;
    if (adapter->tx_hang_count[vf] == IXGBE_MAX_TX_VF_HANGS) {
        ixgbe_set_vf_link_state(adapter, vf,
                                IFLA_VF_LINK_STATE_DISABLE);
    ...
}

With macvlan offload or FCoE rings, the PF ring indices go past the VF
pools. Take 1 VF in 32-pool mode (queue_count 4) plus one offloaded
macvlan pool. The macvlan rings have queue_index 4..7, so vf is 1, but
vfinfo has only one entry.

Can this read past the end of vfinfo and then write past it?

Without extra pools the index is always 0. VF 0 would then be blamed for a
PF queue event and eventually have its link forced down.

The else branch has a similar problem when vfinfo is NULL.
ixgbe_fwd_add() sets IXGBE_FLAG_SRIOV_ENABLED for macvlan offload with no
VFs. ixgbe_configure_virtualization() then programs a VT mode in GCR_EXT,
so ixgbe_get_vf_idx() succeeds:

    } else {
        /* malicious vf not detected */
        for (q = 0; q < IXGBE_MAX_TX_QUEUES; q++) {
            if (ixgbe_check_illegal_queue(adapter, q) &&
                !ixgbe_get_vf_idx(adapter, q, &vf))
                /* illegal queue detected */
                ixgbe_vf_handle_tx_hang(adapter, vf);

If ixgbe_check_illegal_queue() flags a queue, wouldn't
ixgbe_vf_handle_tx_hang() dereference vfinfo while it is NULL? That is the
same NULL dereference without VFs that the subject line says is fixed.

Would it make sense to return true only for i < adapter->num_vfs? Another
option is to bound vf against num_vfs under vfs_lock in
ixgbe_handle_mdd_event() or ixgbe_vf_handle_tx_hang().

The later commit "ixgbe: do not enable MDD without VFs" does not touch this
path.

[Severity: Medium]
This isn't a bug introduced by this patch, but the PF-only events handled
here partly come from MDD being armed without VFs. ixgbe_set_rx_drop_en()
in ixgbe_main.c calls enable_mdd() unconditionally after rewriting SRRCTL:

    if (hw->mac.ops.enable_mdd)
        hw->mac.ops.enable_mdd(hw);

ixgbe_watchdog_link_is_up() checks adapter->num_vfs first.

Doesn't this arm MDD on X550/E610 with no VFs? Or re-arm it right after
ixgbe_disable_sriov() has called disable_mdd()? The result is spurious
blocking of PF queues and "Malicious event on VF N" messages on adapters
without VFs.

The later commit in this series, "ixgbe: do not enable MDD without VFs",
adds an adapter->num_vfs check here, which resolves this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218222525.1015951-1-anthony.l.nguyen%40intel.com
