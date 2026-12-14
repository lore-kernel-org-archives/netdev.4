Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241938;
	b=pUOjfxuVkFY5tJNxhWIm93zE8hF/MXriGQhoNpx7y/pgm/ddr+8zqoF4PwR94spV1SFB
	 e+CdzHKuQHlshHHP/TT8NpMSOFmbeFZmswJ8NtTt88acxzLnO5xVb7oYQZLnoMJhoGj4Z
	 3TdHYr/GFAa0mPFF622Y0z9S5gobSeV2NssMuF1FUx/yRz/7HAi5/cG608GFWex0pcTMe
	 Xjd9+yEOpKa8NWYQLeg0oP36xHyFLRmF229vfRjtmpboVV837935agmFJEKuo8phXNLbp
	 PgB4wkZ9wiK0JrQmGTdp88uraYCKKsaJU3wMXpvrx8Gl/szGHLNmWrvo/bGwNYpsJ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241938;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yDWKJjPw+dUbClel3D8N8USO9R+Jt0wdTIKXelXrMcI=;
	b=W+nlz6Cs4sjvHKW1Xj9HjawZLjyEiM1vIIeTPiS7zgH+AkSlLgBbCk50I5snBnuUIzP6
	 /mOR2HCp255eg4Wu44zImyLPTcUQ+nqXz0wngPKa0iT4ZW5ZDEr45mkJx3p0Qw6MFT4Dt
	 XFAYn4RbS0holPR9bETNqMTAIvra/9P/sQHFPBD/FAi4HNMXK+I4o/XaaxBO23z+FV7KO
	 0UnX13YFXmXWcVBD0A2Xef3PpD0NnNfHs7JwBKXnO4JP8Zt8a1FFTkWDGJI+1v5+tmBpR
	 m/Kh8msGcICOsjhICiEbeDdwwZcKkQJ0nOj5PNkpGmm3q/B+aGl6+pocWaDZj7D5BPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U16PaRfm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220EA606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U16PaRfm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409691F01563;
	Mon, 14 Dec 2026 09:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241937;
	bh=yDWKJjPw+dUbClel3D8N8USO9R+Jt0wdTIKXelXrMcI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U16PaRfmNkERMkY+kv6jb/fxfWLEsAOST78vXISo5a2+z6cLQ29JQ8fy4JweGBUiF
	 FzRrbWnBJnTTa2GDkieqJBm4IF++SSEU9r1iJJZsiz6jTOUhERDtF9cPAMHWSwOiV1
	 cQgSQukBSiEO5D6dSZr4kP+h1ZIzROOvLf9zf+tnQZOZiLY9r8kSgbXKj4mM7kUyKO
	 tyX47mba01gi30d3Dfg9a9W/dT3IKybBLvsl2YqPrN+MXRBZ4e0/U/6g8sxQdh/5mu
	 Cew5bnBXTB/Qxxq1GdozsPPmt7qF0K0sGCVbMtgojaAsad7JAULmjRWp5RqYQtxftW
	 Aob6C/xXdFq/w==
Subject: Re: [PATCH net v4] iavf: restore queues after failed VF reset
From: netdev-bot+sashiko@kernel.org
To: cldlss@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, marcin.szycik@linux.intel.com
Date: Mon, 14 Dec 2026 09:52:16 +0000
Message-ID: <179724193681.3136.12221060246406022047@kernel.org>
In-Reply-To: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com>
References: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch restarts queues automatically after
  iavf_disable_vf() and rebuilds the MAC filter list from netdev->uc/mc…
- [Medium] On a local send failure, the new restore loop in
  iavf_add_ether_addrs() sets f->add = true again and re-arms…
- [Medium] iavf_add_ether_addrs() now leaves out filters that have both
  f->add and f->remove set (`if (f->add && !f->remove)`).
- [Medium] The patch makes iavf_request_traffic_irqs() the only owner of
  partial-request unwind ('Leave partial unwind to the request helper')…
- [Low] Moving netif_napi_set_irq_locked() from iavf_alloc_q_vectors()
  into iavf_request_traffic_irqs() fixes a separate bug from…
- [Low] Besides the IFF_UP/DOWN queue-restart recovery, the patch changes
  several ordinary paths that would normally each be a separate fix: (a)…

--

iavf: restore queues after failed VF reset

After a failed VF reset leaves the adapter in __IAVF_DOWN while the netdev
keeps IFF_UP, this patch restarts the data queues from the finish-config
worker. The queue-start sequence moves out of iavf_open() into
iavf_start_queues(). MAC filters are reconciled before the restart, and
the watchdog retries with a two-second back-off. The patch also moves
NAPI IRQ binding into iavf_request_traffic_irqs() and changes how
ADD_ETH_ADDR failures are handled.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..260569ac7809b 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -551,6 +553,7 @@ iavf_request_traffic_irqs(struct iavf_adapter *adapter, char *basename)
>  				 "Request_irq failed, error: %d\n", err);
>  			goto free_queue_irqs;
>  		}
> +		netif_napi_set_irq_locked(&q_vector->napi, irq_num);
>  	}
>  
>  	return 0;

[Severity: Low]
This isn't a bug, but moving the bind from iavf_alloc_q_vectors() to here
also seems to fix a separate problem from b0ca7dc0e70e ("iavf: convert to
NAPI IRQ affinity API"). That problem has nothing to do with reset
recovery.

Before this patch, iavf_alloc_q_vectors() bound each NAPI to its IRQ only
once. iavf_free_traffic_irqs() unbinds it on every iavf_close():

    netif_napi_set_irq_locked(&q_vector->napi, -1);

iavf_open()->iavf_request_traffic_irqs() never bound it again. After a
plain ifdown/ifup, napi->irq stayed -1 and the core affinity notifier
stayed removed.

The commit message only says "so retries restore the notifier". The
close/open impact appears only in the notes below the --- line, which
git am drops.

Would it make sense to move this into its own patch with a Fixes: tag for
b0ca7dc0e70e?

[ ... ]

> @@ -2027,33 +2114,56 @@ static void iavf_finish_config(struct work_struct *work)

[ ... ]

> +		} else if ((netdev->flags & IFF_UP) &&
> +			   netif_device_present(netdev) &&
> +			   iavf_queue_recovery_ready(adapter) &&

[ ... ]

> +			/* The netdev kept IFF_UP while the VF was down. */
> +			adapter->flags |= IAVF_FLAG_QUEUES_DISABLED;
> +			err = iavf_start_queues(adapter, true);

[Severity: Medium]
Does this recovery path ever restore the VLAN and cloud filters that
iavf_disable_vf() removed? iavf_disable_vf() frees the VLAN list:

	list_for_each_entry_safe(fv, fvtmp, &adapter->vlan_filter_list, list) {
		list_del(&fv->list);
		kfree(fv);
	}
	adapter->num_vlan_filters = 0;

It also frees every cloud filter.

iavf_start_queues(adapter, true)->iavf_reinit_mac_filters() rebuilds the
MAC state from netdev->uc and netdev->mc, but nothing does the same for
VLANs.

In a normal reset, the GET_VF_RESOURCES and GET_OFFLOAD_VLAN_V2_CAPS
completion handlers re-add VLANs from vlan_filter_list by setting
vlf->state = IAVF_VLAN_ADD. Here that list is empty. The 8021q layer does
not call ndo_vlan_rx_add_vid() again for VIDs it already holds.

After this automatic restart, could VLANs from 8021q subinterfaces or
bridge VLAN filtering, and ADQ cloud filters, still be missing on the VF
even though the queues are reported as restarted? Depending on the PF
(ice, or i40e once VLAN pruning applies), tagged traffic for those VIDs
could stay blocked.

> +			adapter->queue_recovery_failed = !!err;

[ ... ]

> @@ -2993,6 +3117,9 @@ static int iavf_watchdog_step(struct iavf_adapter *adapter)
>  			if (ret && ret != -EOPNOTSUPP &&
>  			    adapter->state == __IAVF_RUNNING)
>  				iavf_request_stats(adapter);
> +			retry_add = !ret && !adapter->current_op &&
> +				    (adapter->aq_required &
> +				     IAVF_FLAG_AQ_ADD_MAC_FILTER);
>  		}
>  		if (adapter->state == __IAVF_RUNNING)
>  			iavf_detect_recover_hung(&adapter->vsi);
> @@ -3011,7 +3138,7 @@ static int iavf_watchdog_step(struct iavf_adapter *adapter)
>  		iavf_schedule_reset(adapter, IAVF_FLAG_RESET_PENDING);
>  	}
>  
> -	return adapter->aq_required ? 20 : 2000;
> +	return adapter->aq_required && !retry_add ? 20 : 2000;
>  }

[Severity: Low]
This back-off also applies in __IAVF_RUNNING, __IAVF_DOWN_PENDING and
__IAVF_TESTING, not only during recovery.

iavf_process_aq_command() handles IAVF_FLAG_AQ_ADD_MAC_FILTER before
DEL_MAC, ADD/DEL_VLAN, CONFIGURE_QUEUES, ENABLE_QUEUES and others. While
an ADD send keeps failing locally, is every later pending aq_required
command starved, with the watchdog polling only every 2 seconds?

Beyond the IFF_UP recovery, the patch also changes several ordinary paths:

  - the ndo_open IRQ error path (err_req_irq removed)
  - skipping unused vectors in the request helper's unwind
  - ADD selection and failed-batch requeue in iavf_add_ether_addrs() in
    every state
  - this watchdog back-off
  - iavf_resume() taking the netdev lock and pre-setting
    IAVF_FLAG_RESET_PENDING

The commit message does not mention the RUNNING-state back-off. The single
Fixes: tag for d916d273041b does not cover these changes.

Would splitting them into separate patches make review and backporting
easier?

[ ... ]

> @@ -4518,7 +4625,7 @@ static int iavf_open(struct net_device *netdev)
>  	/* clear any pending interrupts, may auto mask */
>  	err = iavf_request_traffic_irqs(adapter, netdev->name);
>  	if (err)
> -		goto err_req_irq;
> +		goto err_setup_rx;
>  
>  	spin_lock_bh(&adapter->mac_vlan_list_lock);
>  	iavf_add_filter(adapter, adapter->hw.mac.addr);
> @@ -4532,11 +4639,9 @@ static int iavf_open(struct net_device *netdev)
>  
>  	iavf_irq_enable(adapter, true);
>  
> +	adapter->queue_recovery_failed = false;
>  	return 0;
>  
> -err_req_irq:
> -	iavf_down(adapter);
> -	iavf_free_traffic_irqs(adapter);
>  err_setup_rx:
>  	iavf_free_all_rx_resources(adapter);
>  err_setup_tx:

[Severity: Medium]
Partial unwind now belongs to iavf_request_traffic_irqs(). Does
iavf_reset_step() still free the traffic IRQs twice? It is unchanged and
still does:

reset_err:
	if (running) {
		set_bit(__IAVF_VSI_DOWN, adapter->vsi.state);
		iavf_free_traffic_irqs(adapter);
	}
	iavf_disable_vf(adapter);

Suppose iavf_request_traffic_irqs() fails inside iavf_reset_step() with
running set. Its free_queue_irqs loop has already released the IRQs it
requested, and then reset_err calls free_irq() on every traffic vector a
second time.

The same thing happens if iavf_setup_all_tx_resources() or
iavf_setup_all_rx_resources() fails after
iavf_reinit_interrupt_scheme(adapter, true) has already called
iavf_free_traffic_irqs(). It also happens if iavf_request_misc_irq() fails
inside that reinit.

Each case would trigger the "Trying to free already-free IRQ" warning for
every vector. This path goes straight into iavf_disable_vf(), which is the
scenario this patch targets.

Should iavf_reset_step() follow the same unwind ownership rule?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> index e6b7e8f82c7c1..53c73da31aa2b 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> @@ -578,7 +578,7 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapter)
>  	spin_lock_bh(&adapter->mac_vlan_list_lock);
>  
>  	list_for_each_entry(f, &adapter->mac_filter_list, list) {
> -		if (f->add)
> +		if (f->add && !f->remove)
>  			count++;
>  	}
>  	if (!count) {

[Severity: Medium]
Can this make the PF see a DEL for an address it never installed?

Take an address that was queued for ADD but not yet sent, then removed by
iavf_addr_unsync() before the next watchdog run, for example a quick
multicast join/leave. It has both f->add and f->remove set.

Before this patch it reached the PF as ADD then DEL, because
ADD_MAC_FILTER is handled before DEL_MAC_FILTER. Now it is skipped here,
but iavf_del_ether_addrs() still sends every f->remove entry and frees it
locally.

On an i40e PF, i40e_vc_del_mac_addr_msg() stops at the first unknown
address:

		if (i40e_del_mac_filter(vsi, al->list[i].addr)) {
			ret = -EINVAL;
			spin_unlock_bh(&vsi->mac_filter_hash_lock);
			goto error_param;
		}

Every later address in the same DEL batch would then stay installed on
the PF. iavf has already freed those entries and will not retry, and the
leaked filters keep counting against the VF's MAC quota. An ice PF
continues the batch but logs that the MAC does not exist for the VF.

Only iavf_reinit_mac_filters() drops never-submitted stale entries
locally. Should the runtime unsync path also drop them, so they are not
sent as a DEL either?

[ ... ]

> @@ -621,12 +621,34 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapter)
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
>  
>  	ret = iavf_send_pf_msg(adapter, VIRTCHNL_OP_ADD_ETH_ADDR, (u8 *)veal, len);
> -	kfree(veal);
>  	if (ret) {
> -		dev_err(&adapter->pdev->dev,
> -			"Unable to send ADD_ETH_ADDR message to PF, error %d\n", ret);
> +		/* Preserve the unsent batch for recovery retries. */
> +		spin_lock_bh(&adapter->mac_vlan_list_lock);
> +		list_for_each_entry(f, &adapter->mac_filter_list, list) {
> +			if (f->remove)
> +				continue;
> +			/* ndo_set_mac rolls back failed primary changes. */
> +			if (f->is_primary &&
> +			    !ether_addr_equal(f->macaddr,
> +					      adapter->netdev->dev_addr))
> +				continue;
> +			for (i = 0; i < count; i++) {
> +				if (ether_addr_equal(f->macaddr,
> +						     veal->list[i].addr)) {
> +					f->add = true;
> +					adapter->aq_required |=
> +						IAVF_FLAG_AQ_ADD_MAC_FILTER;
> +					break;
> +				}
> +			}
> +		}
> +		spin_unlock_bh(&adapter->mac_vlan_list_lock);

[Severity: Medium]
Does the ndo_set_mac rollback also undo this restore for UC/MC entries,
not just the primary?

On the iavf_set_mac()->iavf_replace_primary_mac()->iavf_set_mac_sync()->
iavf_add_ether_addrs() path, the batch contains every pending f->add
entry. That includes UC/MC filters that iavf_add_filter() created with
is_new_mac set.

A local send failure never returns -EAGAIN, so iavf_set_mac() calls
iavf_mac_add_reject(). That function frees every is_new_mac entry,
whatever its add bit:

		if (f->is_new_mac) {
			list_del(&f->list);
			kfree(f);
		}

So the entries restored here would be freed right afterwards. Their
netdev->uc/mc counterparts keep sync_cnt set, so later
__hw_addr_sync_dev() calls will not sync them again. Those filters (a
multicast group, for example) would stay lost until the address is
removed and re-added.

The commit message says "This keeps single and final batches pending
after a local send failure". Does that hold on the ndo_set_mac path?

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
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179689058943.98344.10263372273141815599.iavf-v4%40gmail.com
