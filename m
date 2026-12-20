Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728050;
	b=tiBats/qkK3ET1FUIHJV8bwPrWwRlVnjQcOnl7oXoBobI19xKwv+xTXi5ZRGWA67WUpa
	 IhMZI55DWx/j2OzTiolXZJuiJdYGMFIN4HpTSEDQGwXqnTMxftTRvduv1u0Y6eocnQCrj
	 kqrFXwzI4pOk5x9LVze4oIwLHWxjf0/xLiwzr4sUu5pweDW5XTW14i/nHwchcprGtwPzR
	 fhRKzKbZ5Rg6lbfWgM++vlbcTIgsi4GRVFByx47DM8TDFVeJPA9lwXPCwjrOXi7942BCl
	 wwDdn3LaJgB6CniX/XdDjKFfRluGvZJUuB6ub8NEL/abNBpJBuJ7yCjcIW057nCbm2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728050;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4psXdTj8L1p6uSJXZykJnVUS4/8rz5UOnOA861dAsIU=;
	b=RGvXAw8FsB8aQ7L/puUH4P5/4NPWUsUBco8c0t6U59b5+0t9W0kYdzdbUPkDNRC0dVeI
	 cd3PqPO+R4/vUHdK8sT3GMydXCAP3orPtM1GyAgZ0rC7Msuqq/JUcOfmzE+5C39Xf2ASg
	 woNLT2iVVXycXkFLG5//FEzoYNfWPc0E6n+kGE+xARassJtyjjZidbX4KWv0DLdhJ90R9
	 vRLC0XN2hFun1ur58YJ0mblwgWzEwS942dpHOpOYH1QBv0+vHxbNPaD7rhZVKmytOKhw+
	 T5fr6wZowGzfqHTdQaKZFUpX6C6T6yiBqEpMuJD1rJzzFxOdofY7bmKq2eZErlLq0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGSomI26;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AF9606A33C
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGSomI26
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4768F1F000DB;
	Sun, 20 Dec 2026 00:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728049;
	bh=4psXdTj8L1p6uSJXZykJnVUS4/8rz5UOnOA861dAsIU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gGSomI26rSQ2o4WwlOuqcdI07Qbes0Zi+Jn679gJKm8nSwYuP+x1Xcl8QENNA5P5P
	 jonVctD8Wb1n7drDj1im+pDJEyN/ZfZoN/MIPq74jstNGc8I4WiPtI15nPTFQoN0Zr
	 p6Ky40TAT2sBXNFXu+JWcIvMYwsGvgO3PMJ4MUr4tD5JLPHIL1wkM73yUH2HnV32md
	 0AjdPcMl0wTdRvrSs0bQ0zNleCkSxKMIwblNEZlH8PqR6N2zLUyuFclL2Gcbj3YaBJ
	 nYXwWIkVXEdPxADpz2wsvvQFPbbCGDagxfdjo8tzHOgS6FMC6U8BSJpotMy7doi9yZ
	 GfkLxYh5hmLVg==
Subject: Re: [PATCH net-next v8 11/13] bnxt_en: Restore the TC configuration
 if the reopen fails
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Sun, 20 Dec 2026 00:54:08 +0000
Message-ID: <179772804882.3147.1141895485644138295@kernel.org>
In-Reply-To: <20261218041645.3889945-12-michael.chan@broadcom.com>
References: <20261218041645.3889945-12-michael.chan@broadcom.com>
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

- [Low] The commit message says the bp->num_tc / dev->num_tc mismatch is
  latent today and only "becomes visible" once a later patch in the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the DCB path
  runs bnxt_setup_mq_tc() without the netdev instance lock, and the new…
- [Medium] This problem wasn't introduced by this patch, but the new
  resync in bnxt_setup_tc() misses part of the case it targets.

--

bnxt_en: Restore the TC configuration if the reopen fails

This patch saves bp->num_tc and the ring counts in bnxt_setup_mq_tc() and
restores them, together with dev->num_tc, when bnxt_open_nic() fails after
adding or changing TCs. For mqprio, bnxt_setup_tc() also resets the
driver's TCs to 0 if the failed reopen left the device down, to match
mqprio_destroy() zeroing dev->num_tc.

Link: https://lore.kernel.org/netdev/179695143236.3148.5121018045055101245@kernel.org/

> Today a TX ring shortage with
> TCs configured is caught by the TC reset at the end of
> bnxt_reserve_rings(), which leaves bp->num_tc and dev->num_tc both
> at 0.  A later patch in this series rejects the short reservation
> earlier, so that reset is no longer reached and the mismatched state
> becomes visible.

[Severity: Low]
Can this mismatch already happen without the later patch? The TC reset at
the end of bnxt_reserve_rings() only handles the TX shortage case. Other
bnxt_open_nic() failures skip it. One example is the early return in
bnxt_reserve_rings(), taken when __bnxt_reserve_rings(),
bnxt_init_int_mode() or bnxt_change_msix() fails:

	if (rc) {
		netdev_err(bp->dev, "ring reservation/IRQ init failure rc: %d\n", rc);
		return rc;
	}

The checks at the top of bnxt_open_nic() are another:

	rc = bnxt_check_dma_stopped(bp);
	if (!rc && test_bit(BNXT_STATE_ABORT_ERR, &bp->state))
		rc = -EIO;

So are the bnxt_alloc_mem(), IRQ request and HWRM init failures later in
__bnxt_open_nic().

Before this patch, bnxt_setup_mq_tc() returned from those failures with
bp->num_tc == tc. mqprio_enable_offload() sets priv->hw_offload only on
success, so mqprio_destroy() then calls netdev_set_num_tc(dev, 0). That
leaves bp->num_tc == tc and dev->num_tc == 0.

A later request with the same tc then hits "if (bp->num_tc == tc) return
0;" in bnxt_setup_mq_tc() and never calls netdev_set_num_tc().

Since the patch fixes a mismatch that can already be reached, should the
commit message say so and carry a Fixes: tag so stable picks it up?

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index a339e1e7f51d8..508245eb1cfbc 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -16004,10 +16012,23 @@ int bnxt_setup_mq_tc(struct net_device *dev, u8 tc)
>  	bp->tx_nr_rings += bp->tx_nr_rings_xdp;
>  	bnxt_set_cp_rings(bp, sh);
>  
> -	if (netif_running(bp->dev))
> -		return bnxt_open_nic(bp, true, false);
> -
> -	return 0;
> +	if (netif_running(bp->dev)) {
> +		rc = bnxt_open_nic(bp, true, false);
> +		/* a TC delete cannot be undone, only an add or a change */
> +		if (rc && tc) {
> +			bp->num_tc = old_tc;
> +			bp->tx_nr_rings = old_tx;
> +			bp->tx_nr_rings_per_tc = old_tx_per_tc;
> +			bp->tx_nr_rings_xdp = old_tx_xdp;
> +			bp->rx_nr_rings = old_rx;
> +			bnxt_set_cp_rings(bp, sh);
> +			if (old_tc)
> +				netdev_set_num_tc(dev, old_tc);
> +			else
> +				netdev_reset_tc(dev);

[Severity: High]
This isn't a bug introduced by this patch, but the DCB caller reaches this
code without the netdev instance lock. dcb_doit() is a plain RTNL doit
handler. It calls fn->cb() without netdev_lock_ops(), and
bnxt_dcbnl_ieee_setets() calls bnxt_setup_mq_tc(dev, max_tc) without
taking netdev_lock().

bnxt sets dev->queue_mgmt_ops, so netdev_need_ops_lock() is true for this
device. The DCB path looks like this:

  dcb_doit()                        [RTNL only]
    dcbnl_ieee_set()
      bnxt_dcbnl_ieee_setets()
        bnxt_setup_mq_tc()
          bnxt_close_nic()
            ...
              bnxt_disable_napi()
                napi_disable_locked()   -> netdev_assert_locked()

When the reopen fails, bnxt_open_nic() calls netif_close(), and that
asserts dev->lock in netif_close_many()/__dev_close_many().

The new restore block above then writes bp->num_tc and the ring counts,
and calls netdev_set_num_tc()/netdev_reset_tc(), on the same unlocked
path.

bnxt_fw_reset_task() holds only netdev_lock(), without RTNL, around
bnxt_fw_reset_close():

	netdev_lock(bp->dev);
	if (test_bit(BNXT_STATE_ABORT_ERR, &bp->state)) {
		netdev_unlock(bp->dev);
		goto fw_reset_abort;
	}
	bnxt_fw_reset_close(bp);

bnxt_close_nic() also says the close is safe during a FW reset "because
we are holding netdev instance lock".

The DCB path holds only RTNL and the FW reset path holds only dev->lock.
Can the two paths tear down the same rings, NAPI instances and IRQs at
the same time?

The commit message says bnxt_dcbnl_ieee_setets() "goes through the same
path and is fixed the same way". The mqprio ndo_setup_tc path holds the
instance lock, but the DCB path does not. Should bnxt_dcbnl_ieee_setets()
take netdev_lock() around the bnxt_setup_mq_tc() call?

> +		}
> +	}
> +	return rc;
>  }
>  
>  static int bnxt_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
> @@ -16042,10 +16063,24 @@ static int bnxt_setup_tc(struct net_device *dev, enum tc_setup_type type,
>  						  bp, bp, true);
>  	case TC_SETUP_QDISC_MQPRIO: {
>  		struct tc_mqprio_qopt *mqprio = type_data;
> +		int rc;
>  
>  		mqprio->hw = TC_MQPRIO_HW_OFFLOAD_TCS;
>  
> -		return bnxt_setup_mq_tc(dev, mqprio->num_tc);
> +		rc = bnxt_setup_mq_tc(dev, mqprio->num_tc);
> +		/* mqprio_destroy() resets dev->num_tc to 0 after a failed
> +		 * offload.  If the failed reopen left the device down, reset
> +		 * the driver's TCs to match.
> +		 */
> +		if (rc && mqprio->num_tc && bp->num_tc && !netif_running(dev)) {

[Severity: Medium]
This isn't a bug introduced by this patch, but the !netif_running(dev)
check means the resync is skipped for the bnxt_setup_mq_tc() error
returns that leave the device running:

	if (tc > bp->max_tc) {
		...
		return -EINVAL;
	}
	...
	rc = bnxt_check_rings(bp, bp->tx_nr_rings_per_tc, bp->rx_nr_rings,
			      sh, tc, bp->tx_nr_rings_xdp);
	if (rc)
		return rc;

Both return before bnxt_close_nic() and leave bp->num_tc unchanged.
bp->num_tc is non-zero here if TCs were already set through
bnxt_dcbnl_ieee_setets(), or if an existing offloaded mqprio is being
replaced.

hw_offload is set only on success, so mqprio_destroy() still resets the
core state:

	if (priv->hw_offload && dev->netdev_ops->ndo_setup_tc)
		mqprio_disable_offload(sch);
	else
		netdev_set_num_tc(dev, 0);

That leaves dev->num_tc == 0 while bp->num_tc == N. The TX rings stay
bound to per-TC firmware CoS queues in bnxt_alloc_tx_rings():

	qidx = bp->tc_to_qidx[j];
	ring->queue_id = bp->q_info[qidx].queue_id;

The stack then spreads flows across all TX queues without regard to the
TC mapping. A later request with the same tc returns early on "if
(bp->num_tc == tc) return 0;" and never calls netdev_set_num_tc() again.

Should the resync also cover the case where bnxt_setup_mq_tc() failed
before closing the device?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218041645.3889945-1-michael.chan%40broadcom.com
