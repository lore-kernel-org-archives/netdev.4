Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951432;
	b=bSOPP+nyw7r/czVuQFwXmsleU9wC+f4dzEcuJNJZB6Vs35J0vQOLHpZFfxY9hgTc5Mb0
	 O9M4sKWmfDXGoVvHL4VdruUCOoqLeD866s14aTDg5gsIpt52zHsapNBYfZI861euyNQcR
	 B+HZocO6cFkwiK0pfe7Cqe2orqAYpTQfJYjREK6BUOGFSWe+mm4kw89XsKdfMcawuozen
	 na/S/wt6KEl3zldXqjcgzYi/XNEh0UTjeXAJJrwE0MuZHAv20NQDaR4CNfAyIIVnXzppx
	 ZIhMkp556bxz4omyf1yqFaZjpUlYZt8RQ93xQoNC6E/8Tu1jcDkXwS795ESMhpDx26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951432;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PPy6l2B/iMTkMYIADOj5R5oFZvk9dxSqNAVkzvK6NHA=;
	b=NBRW42lfQ5p5LQ6JEHW/duqzcmctWpV6clMFJ+XJF1S+Eh5Z8PCzqIjh0YFKDUK74hXf
	 +QmcDvPwTxs6gtttL7Aep1+qfz1Ss2Fy9CZ2QneuyyJnVvTR93aLO+RGuGL25FwZOzq4+
	 OGtPeD8hT/WpFF4gY7TNgsZH4sTDrDzxEY/ibXuyv/khy5RIXMQoSkc9cPChoWWez43Aq
	 X7KSM/MhQcb1VPaiIP9rXXK8jCn2Nx/0HpA4fDWGc1bgN0SldAoFWNwhvS81jHtDzyAP3
	 B+L46t8+zNWM+U/5S/NedgOQSMr+KoU7lhBQENtC5eTLXz4poUmDvY4kVocZrBhJ9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4le7AiT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EF6606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4le7AiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FD51F00A06;
	Fri, 11 Dec 2026 01:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951432;
	bh=PPy6l2B/iMTkMYIADOj5R5oFZvk9dxSqNAVkzvK6NHA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J4le7AiTkBGdSkTTqrb05sr3Wc3ZLRE1rj1Np9Z2BM9mTOE6oI9ZqmEAtcfxbIDnn
	 TUYrC5AoP2m/aBJBweRkbcmhiNG6Qyj6oqNiu0Olw6MJ5ku0Q1YwG1lsOW5KzqvzbO
	 empM+lVKPhrXfFannIgYskyUx1QuuJngQ6wckB+EmLJmBUghZQ+2NxEfpfkix4q2KK
	 jRxo1+jBqTPP0VZeJ77OyTd6rYhKnnzmStOHRwXp3T37fwWNXNIGeicetHRs7wSMKO
	 itg33oHy1Fl6k1wrEsF9Tht2UOaGDfo/vGuljF3MK+UUb5WYeNeBHv44q2ztsG4XrB
	 8AvM7J8dvSojw==
Subject: Re: [PATCH net-next v6 09/10] bnxt_en: Fix ring accounting/validation
 when rings are constrained by FW
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Fri, 11 Dec 2026 01:10:31 +0000
Message-ID: <179695143117.3148.10354525482046178138@kernel.org>
In-Reply-To: <20261210003552.3501459-10-michael.chan@broadcom.com>
References: <20261210003552.3501459-10-michael.chan@broadcom.com>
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

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] bnxt_en: __bnxt_reserve_rings() desynchronizes ULP MSI-X from
  bp->irq_tbl
- [Medium] bnxt_en: stale default RSS table when RX rings grow back to
  reserved rings

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is still
  reachable after it and at the end of the series.

--

bnxt_en: Fix ring accounting/validation when rings are constrained by FW

This patch reworks bnxt_adj_tx_rings() into bnxt_adj_rings(), makes
bnxt_rings_ok() check the minimum ring set needed for the TC and XDP
configuration, and fixes the bnxt_num_tx_to_cp()/bnxt_num_cp_to_tx()
helpers. __bnxt_reserve_rings() now sends all failures through a common
exit label. When RX rings shrink, it resets the default RSS indirection
table.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 423884d7a58e4..41a1ee253b161 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -8184,49 +8211,67 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
>  		hwr.stat -= bnxt_get_ulp_stat_ctxs(bp);
>  	hwr.cp = min_t(int, hwr.cp, hwr.stat);
>  	rc = bnxt_trim_rings(bp, &rx_rings, &hwr.tx, hwr.cp, sh);
> +	if (rc)
> +		goto reserve_rings_exit;
> +
> +	if (bp->bnapi && (rx_rings < req_rx_rings ||
> +			  hwr.tx < req_tx_rings)) {
> +		netdev_err(bp->dev, "Unexpected ring shrinkage %d/%d RX/TX to %d/%d\n",
> +			   req_rx_rings, req_tx_rings, rx_rings, hwr.tx);
> +		rc = -ENOSPC;
> +		goto reserve_rings_exit;
> +	}

[ ... ]

>  	bp->tx_nr_rings = hwr.tx;
> +	bp->rx_nr_rings = rx_rings;
> +	bp->cp_nr_rings = hwr.cp;
>  
> +	if (!bp->bnapi)
> +		bnxt_adj_rings(bp);

[Severity: High]
bnxt_adj_rings() can now shrink bp->cp_nr_rings below the number of
IRQs FW reserved, and the leftover rings intentionally stay in
bp->hw_resc. Can that let the ULP MSI-X count change on a later
reservation that does not rebuild bp->irq_tbl?

Take a RoCE-capable BNXT_NEW_RM device with the RDMA ULP not
registered, num_tc = 2, combined channels, and 4 RX and 8 TX rings
requested. On an irq_re_init open, ulp_msix is computed at the top
of __bnxt_reserve_rings() from the untrimmed bp->cp_nr_rings. If FW
grants only 5 TX rings, bnxt_adj_rings() trims to 2 RX, 4 TX and
bp->cp_nr_rings = 2. reserve_rings_exit then stores a ulp_msix based
on the old cp count (6 with 10 function IRQs). bnxt_reserve_rings()
sizes bp->total_irqs and bp->irq_tbl as 2 + 6, with the NIC IRQs
requested on irq_tbl[6..7].

A later non-irq_re_init reopen, from bnxt_change_mac_addr(),
bnxt_set_rxfh(), bnxt_set_rxnfc(), bnxt_queue_remap() and others,
calls bnxt_reserve_rings(bp, false). Because the leftover rings are
still reserved, bnxt_need_reserve_rings() returns true and we come
back here. This time bnxt_get_avail_msix() runs against the reduced
bp->cp_nr_rings, so ulp_msix becomes 8, and reserve_rings_exit writes
that to edev->ulp_num_msix_vec. bp->irq_tbl is not resized and no
IRQs are re-requested on this path.

bnxt_alloc_mem(bp, false) then calls bnxt_alloc_cp_rings(), which sets
ring->map_idx = ulp_msix + i, so 8 and 9. Without dynamic MSI-X,
bp->irq_tbl only has 8 entries, so bnxt_disable_int_sync(),
bnxt_tph_update() and bnxt_free_irq() access past the end of it.

Even with dynamic MSI-X, a later irq_re_init close has
bnxt_free_irq() check irq_tbl[8..9]. It finds requested == 0 and
never calls free_irq() for the handlers on irq_tbl[6..7]. Those
handlers still use bp->bnapi[i] as dev_id, and bnxt_free_mem(bp,
true) frees bp->bnapi. Wouldn't the next interrupt then touch freed
memory in bnxt_msix()? bnxt_fill_msix_vecs() would also hand vectors
6 and 7, which the NIC still owns, to the RDMA driver.

There is a second case through the new error paths. With
pci_msix_can_alloc_dyn() and irq_re_init, bnxt_hwrm_reserve_rings()
may already have raised hw_resc->resv_irqs when a later check such as
bnxt_rings_ok() fails. reserve_rings_exit then derives ulp_msix from
the new resv_irqs, but bnxt_reserve_rings() skips bnxt_change_msix()
because rc != 0. bnxt_fill_msix_vecs() can then read vectors beyond
bp->total_irqs.

The next patch does not seem to address either case. Should ulp_msix
only be updated here when the IRQ table is actually being rebuilt?
How do you want to keep edev->ulp_num_msix_vec consistent with
bp->irq_tbl and the map_idx values already in use?

[ ... ]

> -	if (old_rx_rings != bp->hw_resc.resv_rx_rings &&
> +	if ((old_rx_rings != bp->hw_resc.resv_rx_rings ||
> +	     req_rx_rings != bp->rx_nr_rings) &&
>  	    !netif_is_rxfh_configured(bp->dev))
>  		bnxt_set_dflt_rss_indir_tbl(bp, NULL);

[Severity: Medium]
In combined mode, bnxt_adj_rings() can now clamp bp->rx_nr_rings
below the number of RX rings FW actually reserved, while the extra
rings stay in bp->hw_resc.resv_rx_rings. This check rebuilds the
default table for the clamped count. What rebuilds it when
bp->rx_nr_rings later grows back to the reserved count?

For example, with 4 combined channels and XDP or 2 TCs, if FW grants
4 RX rings but only 4 or 5 TX rings, bnxt_adj_rings() reduces
bp->rx_nr_rings to 2 and bp->rss_indir_tbl[] is filled for rings 0
and 1 only. hw_resc.resv_rx_rings stays at 4 (8 with agg rings).

Suppose the admin later drops the TCs or XDP program, or changes
channels with ethtool -L so that 4 RX rings fit again.
bnxt_set_channels() sets bp->rx_nr_rings to 4 and relies on
__bnxt_reserve_rings() to refresh the default table. If the leftover
resv_* values already match, bnxt_need_reserve_rings() returns false
and we return 0 before reaching this check. If the reservation does
run, old_rx_rings equals hw_resc.resv_rx_rings and req_rx_rings
equals bp->rx_nr_rings. Either way, bnxt_set_dflt_rss_indir_tbl() is
skipped.

Without BNXT_NEW_RM, bnxt_check_rss_tbl_no_rmgr() records
resv_rx_rings = 4 before bnxt_adj_rings() trims bp->rx_nr_rings, so
growing back to 4 skips the rebuild there as well.

bnxt_fill_hw_rss_tbl() and bnxt_fill_hw_rss_tbl_p5() would then
program the stale 2-ring table while 4 RX rings are active, and the
re-enabled rings would get no RSS traffic. Would it be better to
track the RX ring count the default table was built for, instead of
inferring it from resv_rx_rings?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. It is
still reachable after this patch and at the end of the series.

During an irq_re_init open, bp->bnapi is NULL, so the new -ENOSPC shrink
check does not apply. In that case bp->rx_nr_rings can drop to whatever FW
granted. Only the default context's bp->rss_indir_tbl[] is rebuilt here.
What happens to the indirection tables of user-created RSS contexts, and to
the rxq of user n-tuple filters, which may still point past the new
rx_nr_rings?

bnxt_alloc_mem() then sizes bp->rx_ring[] for the smaller count. Later,
__bnxt_open_nic() reprograms every RSS context:

__bnxt_open_nic()
  bnxt_hwrm_realloc_rss_ctx_vnic()
    __bnxt_setup_vnic_p5()
      bnxt_hwrm_vnic_set_rss_p5()
        bnxt_fill_hw_rss_tbl_p5()

bnxt_fill_hw_rss_tbl_p5() uses the stale table entry with no bounds check:

	else if (vnic->flags & BNXT_VNIC_RSSCTX_FLAG)
		j = ethtool_rxfh_context_indir(vnic->rss_ctx)[i];
	...
	rxr = &bp->rx_ring[j];

	ring_id = rxr->rx_ring_struct.fw_ring_id;
	*ring_tbl++ = cpu_to_le16(ring_id);
	ring_id = bnxt_cp_ring_for_rx(bp, rxr);

Can this read past the end of bp->rx_ring[]? bnxt_cp_ring_for_rx() would
then dereference rxr->rx_cpr loaded from out-of-bounds memory, and the
resulting ring IDs would be sent to FW in HWRM_VNIC_RSS_CFG.

On older chips with RFS, a similar path goes through bnxt_cfg_usr_fltrs()
into bnxt_hwrm_cfa_ntuple_filter_alloc():

	vnic = &bp->vnic_info[fltr->base.rxq + 1];
	req->dst_id = cpu_to_le16(vnic->fw_vnic_id);

vnic_info[] has rx_rings + 1 entries. Could this also index past the end
when a filter's rxq is >= the new rx_nr_rings?

The commit message mentions these issues for non-default RSS contexts and
n-tuple filters and defers them to a separate patchset. The next patch,
"bnxt_en: Fix ring accounting/validation when IRQs are constrained", defers
them as well.

>  
> +reserve_rings_exit:
>  	if (!bnxt_ulp_registered(edev) && BNXT_NEW_RM(bp)) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210003552.3501459-1-michael.chan%40broadcom.com
