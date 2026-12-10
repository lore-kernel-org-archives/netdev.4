Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866208;
	b=Inj6ryeheejINv90UE5CidfhGDP/J4oVgzGflE1l6jbiU2UpyiiNf8xU7Y2KjaW1ogw5
	 e/D/VSlJgqKjBZOr0PxciYfLQkLlNzVoRoPp0cPYIiI+8kSTIYccjbx7ClyA49iODuuQC
	 5LAFYzdZD+YWXJtfjswLKpcE/2Yn1mlobn//eFd8C33ER3TAUSf8/wovQjrKtwi96qYcK
	 9eT7SQe2GEB+cNSDIe1Wawmy5xHCAj5ojndMv1G7KKhbNnNEB/2YsK0mSg+o8XjC2FbW9
	 9fFP85RzzLLhUX3Ksfred+xGOa7XBsMPlV9ghy2k4nJH7jp+PJLfMbRt2o1SqrSuyWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Xmo3O2r1QgaPvUXwWXcC0xscbXciNAOQys48nCxpQAw=;
	b=qYKpUIbY2GPV222WMObf3qyfmyqOkdjRMM8cEiu2Wl8NKaobCMmKgCgPUIvuxGdHB0sf
	 mvjyup5U6qpTlia2OdhhB80cMHaXIo+RInuyQzhPkEHKhCii1e8952wYB8n4Q4apLGzEu
	 FNriSzSJ6/A+1UJWPQ3OvA7YDpa5vEd+SHp363er7eQ5Ts5/KpL8kj5b8XSBouYeeVEEr
	 DUmH986sr9dP65fzwVTVmToj3euMmeTwS2vV7qfpPOsgBbOUME+vgMVY2uOPXeERCMArK
	 R5Ij5Cf0PA7FMGC1FcZqhKPLj/ApUySnRRP8cjEdzcI0Ue6NCQKF71fgEOs3o0bJZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M+CuHWLz;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4C7606A687
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4C7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M+CuHWLz
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3e7ba879so33931591cf.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796866207; x=1797471007; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xmo3O2r1QgaPvUXwWXcC0xscbXciNAOQys48nCxpQAw=;
        b=M+CuHWLz3OrtHjsxmFPDeN5h+96V3A9Dgss38w+QB95A836+NcXQgqiiJUn708A7W7
         Db/LhqM+rn7jxhS5SstZnWBD7GXouKRWXGJam9lrD8Q5aEHfv0j2NWbkJhm+LWR2tLgP
         Kelwby/Z15Zm4543kPdVQNt7tk4XfA92nZkd7bSpc/4ETXBrlA5fj3TQoJzojXvSotSc
         uivlPvW13ie5LC6/vee/AEWIzC5Nm4fzyXJJvJFlP5yeynlEzkITDnfbqT5qadyQFHBQ
         VYOtN3v9plMpqci6E/Oeguo+vY/d7X5kqg92t3MvhZcmf3NmYS4OIcQ/MQOMIIuZNWbL
         h7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866207; x=1797471007;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xmo3O2r1QgaPvUXwWXcC0xscbXciNAOQys48nCxpQAw=;
        b=VAhEnANmNl2lVtBUx2+2Yn6CYJkaLjJoD5qKRgDjhstxtUmPknp4aFfFRgzR4Y2EXi
         i5ic/Z2fNZlx2uuH1hPJpD6NrxEUwO/mZnOU9wGwguT5DKMreOrjtuXSETdDOGk35fot
         +Ry3KnQ1SWY7Nrorm4nG3bWXjqBJ/g8b3P8DRKM0MP+ChIY1FPFvL98SP5GpMTy76/KH
         7uVPXyxG+d4J/OiJnoukCnyg8zq4+484j7WUQ1wr2l4PSWEpWKIGiiZbRkZtbNcyWPIr
         Uk5j2JlFHjbmvEJEJnsmMnR1s1XBtWIXrdOXNN841QaxO6NMCc6/+ATuMJ0RRD6Zu32R
         UyUg==
X-Forwarded-Encrypted: i=1; AL+hErEd4qqqKWuQ5l1P4JkldQPwERfR93kRT/Qtltyv5JoGZmQ4gqvSMFFdDAOUmZqheOtdwZvkB4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z807/kzdax/o4ON/5ytZCJqGEe734KNTdaU9fdfRZQO44K5WypD
	0ms/oGOtTxIonp3gkSsBBg1G5Hkn1LO3v6LncDUtksWTfKdRxAqcEB5Il6eQteJKVybRyYyoMbz
	NWZ8ad0j3lQ==
X-Received: from qtf17-n1.prod.google.com ([2002:a05:622a:6811:10b0:538:3ddf:cf7f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:5e10:b0:536:7bde:d29e
 with SMTP id d75a77b69052e-55e7da5f562mr64624221cf.35.1796866206468; Wed, 09
 Dec 2026 17:30:06 -0800 (PST)
Date: Wed,  9 Dec 2026 20:30:01 -0500
In-Reply-To: <20261201221556.251018-5-bharat@chelsio.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201221556.251018-5-bharat@chelsio.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210013002.2813905-1-willemb@google.com>
Subject: Re: [PATCH net-next v6 04/12] cxgb4: move PCI device management into
 cxgb4_pci.c and rework driver helpers
From: Willem de Bruijn <willemb@google.com>
To: bharat@chelsio.com
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, davem@davemloft.net, 
	kuba@kernel.org, edumazet@google.com, pabeni@redhat.com, 
	andrew+netdev@lunn.ch, harshitha.vr@chelsio.com
Content-Type: text/plain; charset="UTF-8"

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
--- Patch [4]: [PATCH net-next v6 04/12] cxgb4: move PCI device management into cxgb4_pci.c and rework driver helpers ---
commit 978f6e45f5678597dd0044580f82c773a499d253
Author: Potnuri Bharat Teja <bharat@chelsio.com>

cxgb4: move PCI device management into cxgb4_pci.c and rework driver helpers

This patch moves the PCI bus glue (ID table, probe/remove/shutdown and
the EEH handlers) from cxgb4_main.c into a new cxgb4_pci.c. It splits
init_one() into cxgb4_pci_init_one() and cxgb4_adap_probe(). It also
reworks several helpers (workqueue wrappers, MSI/MSI-X helpers,
channel-to-netdev lookup, HMA page size, SGE doorbell addresses) and
lists two fixes.

> Fixed while moving the code:
>
>   - CXGB4_DEV_ENABLED is now set in cxgb4_pci_resource_init()
>     immediately after pci_enable_device() and cleared where the VF
>     management PF disables the device again.  Previously the flag was
>     set late in probe, so an early probe failure left the device
>     enabled.
>   - free_some_resources() passed adapter->pf to t4_fw_bye() where the
>     mailbox number is wanted.

[Severity: Medium]
[Finding: main-1-2]
[Sources: opus-5-5]
Did the old code actually have these two bugs?

In the old init_one(), every failure after pci_enable_device() fell
through to:

 out_disable_device:
	pci_disable_device(pdev);

That path never checked CXGB4_DEV_ENABLED. The flag was only checked in
remove_one(), which runs after a successful probe.

For the second item, both the old init_one() and the new
cxgb4_pci_chip_init() set:

	adap->mbox = func;
	adap->pf = func;

So t4_fw_bye(adapter, adapter->pf) and t4_fw_bye(adapter, adapter->mbox)
are the same call.

Could these be dropped from the "Fixed" list or reworded, so nobody
goes looking for Fixes: targets that don't exist?

> No functional change is intended for T4/T5/T6 beyond the fixes listed
> above.

[Severity: Medium]
[Finding: main-1-5]
[Sources: opus-5-5]
The commit message doesn't list several other behaviour changes in the
diff:

  - t4_sge_alloc_rxq(): the free list minimum changes from
    fl_starve_thres - 1 + 2 * 8 to fl_starve_thres + 2 * 8.
  - cxgb4_ring_tx_db(): the leading wmb() is removed from the T4 /
    no-BAR2 doorbell path.
  - A new EXPORT_SYMBOL(cxgb_encap_offload_supported) is added, but
    nothing outside the module uses it.
  - New guards in detach_ulds() (list_empty()/list_del_init()), in
    bar2_address() (NULL bar2) and in free_msix_info() (NULLing the
    pointers).
  - pci_is_bridge() early returns in probe, remove, shutdown and
    sriov_configure.
  - print_adapter_info() switches from is_offload() to is_uld().
  - The DCB paths change from adap->port[adap->chan_map[port]] to
    cxgb4_port_chan_to_netdev(). chan_map[] is memset to 0xff, so the
    old code could index adap->port[0xff] for an unregistered port.
    This looks like a real out-of-bounds fix.
  - The "Device %d is not supported" probe message is dropped.

Could the real fixes (the DCB lookup, and possibly the free list
sizing) be split out with Fixes: tags? The rest could then be listed in
the message or moved to separate patches.

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> index cc03973fe9884..2d26050d39837 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c

[ ... ]

> @@ -333,6 +311,39 @@ void t4_os_portmod_changed(struct adapter *adap, int port_id)
>  	pi->link_cfg.redo_l1cfg = netif_running(dev);
>  }
>  
> +void cxgb4_work_queue(struct workqueue_struct *workq, struct work_struct *work)
> +{
> +	if (!workq)
> +		return;
> +
> +	queue_work(workq, work);
> +}
> +
> +void cxgb4_work_cancel(struct workqueue_struct *workq, struct work_struct *work)
> +{
> +	cancel_work_sync(work);
> +}
> +
> +static void cxgb4_workqueues_destroy(struct adapter *adap)
> +{
> +	struct workqueue_struct *workq = adap->workq;
> +
> +	if (workq) {
> +		WRITE_ONCE(adap->workq, NULL);
> +		flush_workqueue(workq);
> +		destroy_workqueue(workq);
> +	}
> +}

[Severity: High]
[Finding: main-5-17]
[Sources: opus-5-5]
The commit message says "adap->workq is cleared before the workqueue
is destroyed, and work is no longer queued once it is gone". What
stops a producer that has already loaded the old pointer with
READ_ONCE() from calling queue_work() after destroy_workqueue() has
started?

cxgb4_adap_remove() calls cxgb4_workqueues_destroy() before
detach_ulds() and before interrupts are disabled. So t4_db_full(),
t4_db_dropped(), t4_fatal_err() and ULD-driven
cxgb4_queue_tid_release() can still run:

CPU1 (interrupt)                    CPU2 (cxgb4_adap_remove)
t4_db_full()
  workq = READ_ONCE(adap->workq)
                                    WRITE_ONCE(adap->workq, NULL)
                                    flush_workqueue(workq)
                                    destroy_workqueue(workq)
  cxgb4_work_queue(workq, ...)
    queue_work(workq, ...)

If queue_work() lands while the workqueue is draining or being
destroyed, __queue_work() warns and returns. By then the work's PENDING
bit is already set.

Can the later cxgb_down()->cxgb4_work_cancel()->cancel_work_sync() on
that work then spin indefinitely? And if destroy_workqueue() has
already finished, is this a use-after-free of the workqueue?

Producers that see NULL drop their work silently. In
cxgb4_queue_tid_release(), tid_release_task_busy has already been set
to true, so are later TID releases chained and never processed?

[ ... ]

> @@ -2779,10 +2805,13 @@ static int cxgb_up(struct adapter *adap)
>  		if (err)
>  			goto irq_err_free_nd_msix;
>  	} else {
> +		unsigned long flags = 0;
> +
> +		if (!cxgb4_pci_msix_enabled(adap) && !cxgb4_pci_msi_enabled(adap))
> +			flags = IRQF_SHARED;
> +
>  		err = request_irq(adap->pdev->irq, t4_intr_handler(adap),
> -				  (adap->flags & CXGB4_USING_MSI) ? 0
> -								  : IRQF_SHARED,
> -				  adap->port[0]->name, adap);
> +				  flags, adap->port[0]->name, adap);

[Severity: Low]
[Finding: main-1-4]
[Sources: opus-5-5]
This doesn't change behaviour today, but the conversion looks
incomplete. The commit message says the helpers "replace direct tests
of CXGB4_USING_MSI/CXGB4_USING_MSIX".

cxgb_up() still branches on adap->flags & CXGB4_USING_MSIX just above,
then uses the pdev-state helpers here. Roughly 31 flag tests remain
across cxgb4_main.c, cxgb4_uld.c, cxgb4_tc_mqprio.c, sge.c and cxgb4.h.

Remove and shutdown were converted to cxgb4_is_primary_pf(), but
cxgb4_pci_eeh_reset_prepare() and cxgb4_pci_eeh_reset_done() still do:

	if (adapter->pf != 4)
		return;

Should those use cxgb4_is_primary_pf() as well, so there is only one
source of truth for the primary PF?

[ ... ]

> @@ -4097,16 +4103,38 @@ static int adap_config_hma(struct adapter *adapter)
>  	}
>  	adapter->hma.flags |= HMA_DMA_MAPPED_FLAG;
>  
> -	adapter->hma.phy_addr = kzalloc_objs(dma_addr_t, sgt->nents);
> -	if (unlikely(!adapter->hma.phy_addr))
> +	best_page_size = HMA_MAX_PAGE_SIZE;
> +	for_each_sg(sgl, iter, sgt->nents, i) {
> +		if (!is_power_of_2(sg_dma_len(iter))) {
> +			best_page_size = min_t(size_t, page_size << page_order,
> +					       HMA_MAX_PAGE_SIZE);
> +			break;
> +		}
> +
> +		if (sg_dma_len(iter) < best_page_size)
> +			best_page_size = sg_dma_len(iter);
> +	}

[ ... ]

> +	k = 0;
>  	for_each_sg(sgl, iter, sgt->nents, i) {
> -		newpage = sg_page(iter);
> -		adapter->hma.phy_addr[i] = sg_dma_address(iter);
> +		u32 npages = sg_dma_len(iter) / best_page_size;
> +
> +		for (j = 0; j < npages; j++)
> +			adapter->hma.phy_addr[k++] =
> +				sg_dma_address(iter) + (j * best_page_size);
>  	}

[Severity: Medium]
[Finding: main-1-6]
[Sources: opus-5-5]
best_page_size comes only from segment lengths. Is sg_dma_address(iter)
guaranteed to be aligned to best_page_size?

Some dma_map_sg() implementations place each chunk separately and then
merge IOVA-contiguous neighbours. powerpc's TCE iommu_map_sg() is one.
They can return a segment with a power-of-two length whose start is
only aligned to the original chunk size.

Firmware would then get FW_HMA_CMD_ADDR_SIZE_V(best_page_size >> 12)
for addresses that are not aligned to that size. If the adapter uses
the low address bits as the in-page offset, could it DMA outside the
HMA buffers?

Would an IS_ALIGNED(sg_dma_address(iter), best_page_size) check in the
first loop be needed?

[ ... ]

> @@ -5401,6 +5425,14 @@ static int adap_init0(struct adapter *adap, int vpd_skip)
>  	t4_init_sge_params(adap);
>  	adap->flags |= CXGB4_FW_OK;
>  	t4_init_tp_params(adap, true);
> +
> +	/* Configure SGE_STAT_CFG_A to read WC stats.  This must be done
> +	 * after any FW-initiated chip reset above, which clears it.
> +	 */
> +	if (!is_t4(adap->params.chip))
> +		t4_write_reg(adap, SGE_STAT_CFG_A, STATSOURCE_T5_V(7) |
> +			     (is_t5(adap->params.chip) ? STATMODE_V(0) :
> +			      T6_STATMODE_V(0)));
>  	return 0;

[Severity: Low]
[Finding: main-1-3]
[Sources: opus-5-5]
The commit message says "SGE_STAT_CFG is programmed at the end of
adap_init0(), after any firmware initiated chip reset, which clears
it."

The old init_one() already wrote SGE_STAT_CFG_A after
adap_init0(adapter, 0) returned, so on probe the write already came
after any reset.

The change that matters seems to be that cxgb4_pci_eeh_reset_done(),
which calls adap_init0(adapter, 1), now reprograms the register when it
previously did not. Could the commit message describe that instead?

[ ... ]

> -	/* See what interrupts we'll be using */
> -	if (msi > 1 && enable_msix(adapter) == 0)
> -		adapter->flags |= CXGB4_USING_MSIX;
> -	else if (msi > 0 && pci_enable_msi(pdev) == 0) {
> -		adapter->flags |= CXGB4_USING_MSI;
> -		if (msi > 1)
> -			free_msix_info(adapter);
> -	}
> -
> -	/* check for PCI Express bandwidth capabiltites */
> -	pcie_print_link_status(pdev);
> -
> -	cxgb4_init_mps_ref_entries(adapter);
> -
>  	err = init_rss(adapter);
>  	if (err)
>  		goto out_free_dev;
>  
> +	/* See what interrupts we'll be using */
> +	if (msi < 2 || enable_msix(adapter)) {
> +		if (msi > 0 && !pci_enable_msi(adapter->pdev))
> +			adapter->flags |= CXGB4_USING_MSI;
> +	}
> +
>  	err = setup_non_data_intr(adapter);

[ ... ]

> - out_free_dev:
> +out_free_dev:
> +	free_msix_info(adapter);
>  	t4_free_sge_resources(adapter);
>  	free_some_resources(adapter);
> -	if (adapter->flags & CXGB4_USING_MSIX)
> -		free_msix_info(adapter);

[Severity: High]
[Finding: main-3-11]
[Sources: opus-5-5]
free_msix_info() now frees adap->msix_bmap.msix_bmap and sets it to
NULL before t4_free_sge_resources() runs. t4_free_sge_resources() does:

	if (adap->sge.nd_msix_idx >= 0)
		cxgb4_free_msix_idx_in_bmap(adap, adap->sge.nd_msix_idx);

and cxgb4_free_msix_idx_in_bmap() does
__clear_bit(msix_idx, bmap->msix_bmap). Can this write through a NULL
bitmap?

With MSI-X, setup_non_data_intr() sets nd_msix_idx >= 0. A later
failure in setup_fw_sge_queues() (t4_sge_alloc_rxq() -ENOMEM, a
firmware mailbox error, or no free MSI-X index) that jumps to
out_free_dev would hit this. The old code called free_msix_info()
after t4_free_sge_resources(), so that path was safe.

init_rss() also now runs before enable_msix(). If init_rss() fails, we
reach out_free_dev with no bitmap allocated and nd_msix_idx still 0
from devm_kzalloc(), so the same NULL write happens.

Should free_msix_info() go back after t4_free_sge_resources() in this
unwind path?

[ ... ]

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.c
> new file mode 100644
> index 0000000000000..be33099ced0a4
> --- /dev/null
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.c

[ ... ]

> +	/*
> +	 * If we're not the MASTER Physical Function, there's not much more
> +	 * we need to do.
> +	 */
> +	if (!cxgb4_is_primary_pf(adap)) {
> +		/* We must be a PCIe SR-IOV Virtual Function.  We won't be
> +		 * doing any DMA, but we will be offering VF Management
> +		 * services ...
> +		 */

[Severity: Low]
[Finding: main-2-10]
[Sources: opus-5-5]
This isn't a bug, but the comment looks inaccurate. The ID table only
matches the PF4 and PF0-3 physical functions; VFs use other IDs and
the cxgb4vf driver. "MASTER" is also a separate concept
(CXGB4_MASTER_PF, set in adap_init0() from the t4_fw_hello() result).

Should this say non-primary PF instead?

The moved comment in cxgb4_adap_shutdown() also still refers to
functions that no longer exist:

	/* As with remove_one() above (see extended comment), we only want do
	 * do cleanup on PCI Devices which went all the way through init_one()

[ ... ]

> +static int cxgb4_pci_init_one(struct pci_dev *pdev,
> +			      const struct pci_device_id *ent)
> +{
> +	struct adapter *adap;
> +	int ret;
> +
> +	if (pci_is_bridge(pdev))
> +		return 0;

[Severity: Medium]
[Finding: main-3-14]
[Sources: opus-5-5]
When this returns 0, the driver stays bound with drvdata set to NULL.
cxgb4_pci_eeh still wires up .reset_prepare and .reset_done, and
cxgb4_pci_eeh_reset_prepare() does:

	struct adapter *adapter = pci_get_drvdata(pdev);
	int i;

	if (adapter->pf != 4)
		return;

cxgb4_pci_eeh_reset_done() does the same, and neither has a NULL check.
Could a function reset on such a device, for example through the sysfs
reset attribute (pci_reset_function()->pci_dev_save_and_disable()->
reset_prepare()), dereference NULL here?

Should probe return -ENODEV for bridges, or should these handlers check
for a NULL adapter?

[ ... ]

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/sge.c b/drivers/net/ethernet/chelsio/cxgb4/sge.c
> index 4fe6c10d50e08..492cd35ce9d2b 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/sge.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/sge.c

[ ... ]

> @@ -734,14 +733,14 @@ static inline int is_eth_imm(const struct sk_buff *skb, unsigned int chip_ver)
>  	if (skb->encapsulation && skb_shinfo(skb)->gso_size &&
>  	    chip_ver > CHELSIO_T5) {
>  		hdrlen = sizeof(struct cpl_tx_tnl_lso);
> -		hdrlen += sizeof(struct cpl_tx_pkt_core);
>  	} else if (skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4) {
>  		return 0;
>  	} else {
>  		hdrlen = skb_shinfo(skb)->gso_size ?
>  			 sizeof(struct cpl_tx_pkt_lso_core) : 0;
> -		hdrlen += sizeof(struct cpl_tx_pkt);
>  	}
> +
> +	hdrlen += sizeof(struct cpl_tx_pkt);
>  	if (skb->len <= MAX_IMM_TX_PKT_LEN - hdrlen)
>  		return hdrlen;
>  	return 0;

[Severity: Medium]
[Finding: main-1-1]
[Sources: opus-5-5]
For T6+ encapsulated GSO, this changes the added size from struct
cpl_tx_pkt_core to struct cpl_tx_pkt, which is 16 bytes larger.

calc_tx_flits() uses the return value directly, as
DIV_ROUND_UP(skb->len + hdrlen, 8). The work request therefore grows by
2 flits and the immediate-data threshold drops by 16 bytes.

If the old value really was short by the WR header, this is a TX work
request sizing fix. Could it be split out with a Fixes: tag, since the
commit message says "No functional change is intended for T4/T5/T6"?

[ ... ]

> +#if defined(ARCH_HAS_IOREMAP_WC)
>  /* This function copies 64 byte coalesced work request to
>   * memory mapped BAR2 space. For coalesced WR SGE fetches
>   * data from the FIFO instead of from Host.

[ ... ]

> +#if !defined(ARCH_HAS_IOREMAP_WC)
> +		writel(val | QID_V(q->bar2_qid), q->bar2_addr + SGE_UDB_KDOORBELL);
> +#else

[Severity: Medium]
[Finding: main-1-0]
[Sources: opus-5-5]
Is ARCH_HAS_IOREMAP_WC defined anywhere? These two guards are its only
uses in the tree.

If it is never defined, cxgb_pio_copy() and the SGE_UDB_WCDOORBELL
path are compiled out on every architecture, x86 included. Every T5/T6
TX doorbell then becomes the plain SGE_UDB_KDOORBELL writel().

The rest of the driver still assumes write combining is in use:

  - cxgb4_pci_chip_init() maps BAR2 with ioremap_wc() and fails probe
    on the write-coalescing qpp check.
  - adap_init0() programs SGE_STAT_CFG to read WC stats.

As a result, the wc_success counter can never increase. Was this
intended, given "No functional change is intended for T4/T5/T6"?
