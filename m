Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966656;
	b=Wwjnke4bnTz+sFriekekTOiIW55XiUI3YOgDAM6ZKXWKgfzv2kmYMixxZNXr70zzxWL0
	 daqvdhkbHOamFLjp0oA99wa/KH11BEfc/IZ1IgZVp60ZAe39PQvnLVKzSXeQsXNKxTZYG
	 7BTq1kZm2idNCRfS+b9Yp1nvlXO9Eal2PEh7IbEMZW/eCoUSxIrysFgp+lCe71NsB43Tk
	 ND0liOaxsSwyo+U0az/tYFSuAB+v+BdoMHFL0mJzEEXkfTjXfWc3h8ynyrhlI1INHGNhl
	 tzg8VPDyToHaP2l5A/ROIfgFMf4AL1B64PL9wdP5eWyxu0dM7qOdTf9uOu2je5CJBkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966656;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TiVe6ftZ3Yks+AZm9uamW3L380WTD2OccsySGCziRyE=;
	b=cSpO+Qq2zRttOYQbokL6Rgz9vgfA8zoOAJWOU0AtfmKr5m4WKpZwlhjaKm01rzPN90YS
	 hA2IH1gKR3S0BePsVVC28AsSPIfWo0Th5EuSCFMuet+/bAGn431wR6fFZ4G9BBLpDkX68
	 Q/PkEYnHYL470Bu3PenKdZNp6gpGwF6but5amBoKaX1YOkymyBTt4d9vwl/xVLJuEOTRd
	 zYvVYN/BNJavTtOGwJbp0omHh/mQl82ojPFR3CuDRY8x+NqErfaYBBozlITJ7rJ9Tdr/m
	 RotEMI0JeAA+9iktv09CJCoUdLC9/pzG8FJodKO4v65HL1rTtgYSa7VzUbsu6jRBQDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFmYc0lm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A772606A680
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFmYc0lm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1CF1F0093B;
	Fri, 11 Dec 2026 05:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796966655;
	bh=TiVe6ftZ3Yks+AZm9uamW3L380WTD2OccsySGCziRyE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VFmYc0lmZrKlhhtgsosnne5LbNNgdLKnd6lLXDttnKr8rfnVGqOfbTOuxOOQaqaXr
	 CCxXlaTesz0ORWOg6Oih5Br2/kvWupPysfRWtbBDoiejhDTVoKhPqFgqHCGMGQ+TlB
	 wiZQpVIcKLzluGacx3UA/7Gb6ZMrol4tY4GLLFERUsVcCAOCye+EXOHAXHgrC+yrsd
	 mjZYVlOElHp0NQIkW7UD9m6GNrnlZQH+rl1wBzlTptgIp0pCgoU5hidtlLMubKSEVE
	 zZ5zc5xbsIPELaDwLvQs63YROkjJQdToqMvC7HUbH0R34ccY9wm9weJAPiPnkN15hT
	 ctFbHy+JVi+aQ==
Subject: Re: [PATCH net v3] iavf: restore queues after failed VF reset
From: netdev-bot+sashiko@kernel.org
To: cldlss@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, marcin.szycik@linux.intel.com,
 mateusz.palczewski@intel.com
Date: Fri, 11 Dec 2026 05:24:14 +0000
Message-ID: <179696665454.3148.7507484044997613001@kernel.org>
In-Reply-To: <179673965847.30703.2970703696432316538.iavf-v3@gmail.com>
References: <179673965847.30703.2970703696432316538.iavf-v3@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit says the IRQ request helper now owns partial-
  request unwind, and it removes the second free from the…
- [Medium] When a non-split ADD batch fails to send,
  iavf_add_ether_addrs() sets f->add = true again on the filters…
- [Medium] iavf_add_ether_addrs() now treats any non-zero result from
  iavf_send_pf_msg() as "unsent".

--

iavf: restore queues after failed VF reset

This patch moves the queue-start sequence out of iavf_open() into
iavf_start_queues(). It runs that sequence from iavf_finish_config() when
a registered VF with IFF_UP is left in __IAVF_DOWN after a failed reset.
It also reconciles MAC filters before the restart, re-marks unsent ADD
batches in iavf_add_ether_addrs(), and makes iavf_request_traffic_irqs()
own the unwind of a partial IRQ request.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..7ecb1c6d0ba9d 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -558,6 +560,10 @@ iavf_request_traffic_irqs(struct iavf_adapter *adapter, char *basename)
>  free_queue_irqs:
>  	while (vector) {
>  		vector--;
> +		if (!adapter->q_vectors[vector].tx.ring &&
> +		    !adapter->q_vectors[vector].rx.ring)
> +			continue;
> +		netif_napi_set_irq_locked(&adapter->q_vectors[vector].napi, -1);
>  		irq_num = adapter->msix_entries[vector + NONQ_VECS].vector;
>  		free_irq(irq_num, &adapter->q_vectors[vector]);
>  	}

[Severity: Medium]
The commit message says "Let the IRQ request helper own partial-request
unwind ... avoid freeing the same IRQs again in the shared queue-start
caller". iavf_start_queues() was updated for this. Does the other caller
of this helper, iavf_reset_step(), still free the same IRQs a second time?

Here is the path when IAVF_FLAG_REINIT_MSIX_NEEDED or
IAVF_FLAG_REINIT_ITR_NEEDED is set and running is true:

iavf_reset_step()
    iavf_reinit_interrupt_scheme(adapter, running)
        if (running)
            iavf_free_traffic_irqs(adapter);
    ...
    err = iavf_request_traffic_irqs(adapter, netdev->name);
    if (err)
        goto reset_err;
    ...
reset_err:
    if (running) {
        set_bit(__IAVF_VSI_DOWN, adapter->vsi.state);
        iavf_free_traffic_irqs(adapter);
    }

Suppose request_irq() fails at vector k. The unwind loop above frees
vectors 0..k-1. reset_err then calls free_irq() on every queue vector
again, including vector k and the vectors after it that were never
requested.

The same second free can happen in two other cases:

- iavf_setup_all_tx_resources() or iavf_setup_all_rx_resources() fails
  after iavf_reinit_interrupt_scheme() has already freed the IRQs.
- iavf_reinit_interrupt_scheme() itself fails in iavf_request_misc_irq().
  msix_entries is still non-NULL at that point.

Would each of these free_irq() calls hit the "Trying to free already-free
IRQ" warning in __free_irq()?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> index e6b7e8f82c7c1..d55c00b38fe9d 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c

[ ... ]

> @@ -621,12 +621,28 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapter)
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
>  
>  	ret = iavf_send_pf_msg(adapter, VIRTCHNL_OP_ADD_ETH_ADDR, (u8 *)veal, len);
> -	kfree(veal);
>  	if (ret) {
> -		dev_err(&adapter->pdev->dev,
> -			"Unable to send ADD_ETH_ADDR message to PF, error %d\n", ret);
> +		/* Preserve the unsent batch for recovery retries. */

[Severity: Medium]
Does this treat a write-back timeout as "unsent"? Any non-zero return from
iavf_send_pf_msg() re-marks the whole batch, and that includes
IAVF_ERR_ADMIN_QUEUE_TIMEOUT.

iavf_asq_send_command() hands the descriptor to firmware before it waits
for completion:

	if (!details->postpone)
		wr32(hw, IAVF_VF_ATQT1, hw->aq.asq.next_to_use);
	...
		iavf_debug(hw, IAVF_DEBUG_AQ_MESSAGE,
			   "AQTX: Writeback timeout.\n");
		status = IAVF_ERR_ADMIN_QUEUE_TIMEOUT;

So the PF may already have received and applied the ADD. If its success
reply arrives later, iavf_mac_add_ok() skips the entries that were
re-marked:

	f->is_new_mac = false;
	if (!f->add && !f->add_handled)
		f->add_handled = true;

Those entries stay pending, so the next ADD batch sends them again. For
split batches that is after the 2000 ms retry_add delay. Otherwise it is
on the next address change.

The commit message says this "avoids resending acknowledged filters
against the ICE PF's pre-deduplication quota check". Could this duplicate
push take an untrusted VF over its MAC quota? The PF would then reject the
whole message, and iavf_mac_add_reject() would delete every is_new_mac
filter.

Before this patch, a send failure never caused a resend.

> +		spin_lock_bh(&adapter->mac_vlan_list_lock);
> +		list_for_each_entry(f, &adapter->mac_filter_list, list) {
> +			/* Failed primary changes are rolled back by ndo_set_mac. */
> +			if (f->is_primary &&
> +			    !ether_addr_equal(f->macaddr, adapter->netdev->dev_addr))
> +				continue;
> +			for (i = 0; i < count; i++) {
> +				if (ether_addr_equal(f->macaddr, veal->list[i].addr)) {
> +					f->add = true;
> +					break;
> +				}
> +			}
> +		}
> +		spin_unlock_bh(&adapter->mac_vlan_list_lock);

[Severity: Medium]
When a non-split batch fails to send, the filters get f->add = true again.
Is IAVF_FLAG_AQ_ADD_MAC_FILTER ever set again? iavf_add_ether_addrs()
clears it before the send:

	if (!more)
		adapter->aq_required &= ~IAVF_FLAG_AQ_ADD_MAC_FILTER;

iavf_process_aq_command() and the new retry_add check in
iavf_watchdog_step() both depend on that flag. In __IAVF_RUNNING, nothing
appears to send the re-marked filters again.

The new recovery path seems to run into this directly:

iavf_finish_config()
  iavf_start_queues(adapter, true)
    iavf_reinit_mac_filters()   <- sets IAVF_FLAG_AQ_ADD_MAC_FILTER
    ...
    iavf_up_complete()          <- state becomes __IAVF_RUNNING

So the watchdog sends the replayed ADD for the first time in RUNNING. If
that send fails, for example with IAVF_ERR_ADMIN_QUEUE_FULL or
IAVF_ERR_ADMIN_QUEUE_ERROR, the DOWN-state retry added to
iavf_watchdog_step() no longer applies.

A manual down/up does not help either. iavf_add_filter() on an existing
filter only clears f->remove and does not set the flag.

Could the VF then stay RUNNING with carrier while its UC/MC or primary
filters are not programmed on the PF? Split batches keep the flag set and
are retried. Should this path also set IAVF_FLAG_AQ_ADD_MAC_FILTER again?

> +		dev_err_ratelimited(&adapter->pdev->dev,
> +				    "Unable to send ADD_ETH_ADDR message to PF, error %d\n",
> +				    ret);
>  		adapter->current_op = VIRTCHNL_OP_UNKNOWN;
>  	}
> +	kfree(veal);
>  
>  	return ret;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179673965847.30703.2970703696432316538.iavf-v3%40gmail.com
