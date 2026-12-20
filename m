Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728052;
	b=hurbFcxBXc97ttxUJ/ssMRQszYFKYUlDyskjvr9UoMz2woqWYa5bc6dIb1mHmZm3/xOx
	 VMCIvosQRyvJm4FoVEf7yrTjoawy1f80vBozYvR5iDw09Yh7Hazci9cNWiZrKt/bHkaCH
	 GdhlaMKJUsc6aSCnSC67/hPFJOjQW2z2fa9ZYouj2p6rUGL2GkNfF/qR73DpI97tT6NWI
	 ELwqIA1pv3GPE4g8DQR8PB+qbIPm2cKPNal6LEcTUKfLjuGjDAlK23J95gRm6qV4/ljcO
	 3bKctB6L8xktbAH3aPUuzStkw0uFf3rXkBdYOS0nO3M1SYdDdLM7tEySrIQ7k/G9N8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728052;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/9Z93weO0oMxKEKowXvBOyXb8/rmsJz+bPoHuBxHtJw=;
	b=J5m6SNsth+SB/QIqrsKPa050ad5tCgjIo4RgMZEMPUvWmdMXCbDUbBHFq5ef1eGcS4QY
	 jEs9xk4Lht41BdnIi6DTUWJODBtqKJQrGc6u2XLSzj559soibwfkfDMejQE+SHHfCdOIk
	 B0E1piqDHQV7uiw0h93ZhT0toEw1W7VWTGoW0cNwY08+bKRvQRpv/smvTP74zvy8xf1KU
	 tmyndKmAj3y8tx1OLW9cPqJEkEJX/6v9GlsOCMMOugbeEeXBfiG5HR6iQcUstOM2ezc0b
	 kegO3Ko13Ggi1iZVFELRKvBzTGzWQRfOYoa/b/BvI7VemMqxaNBeRtKp1zfmFBDmqbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S2c/XgwO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254CE606A680
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2c/XgwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0861F000DB;
	Sun, 20 Dec 2026 00:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728052;
	bh=/9Z93weO0oMxKEKowXvBOyXb8/rmsJz+bPoHuBxHtJw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S2c/XgwOdwCuylr0cleWNl+7poAVPrgg9734kwdYIJC05dvFS0MT+FzW8+O4j0hNV
	 nAVLFGJFqI0TtiKSBWdwBeR8PV3NGxNiQ1PdGRPzSZxiOl0EZeSueMafBEo4zX876b
	 XuvsirQbt8Uee+jcUu0dutZEYfom/M6773o6NP/kee3YLSIvFoIyImNJoFpGgLNCCL
	 GU0kQQtZV7AM/vMPpYeCafU/38N0vQVGLKWkZCc0CK118SfuLN6DTmNcV3SJXjvdJ0
	 exYg2aHayv3h/zC0wSTpbM19tq+VcZLMBeOcXdu340DMDaVdYcd5L0LZK0yP57xPv8
	 bKhudkkHzgClA==
Subject: Re: [PATCH net-next v8 13/13] bnxt_en: Fix ring accounting/validation
 when IRQs are constrained
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Sun, 20 Dec 2026 00:54:11 +0000
Message-ID: <179772805113.3147.14311441783348414099@kernel.org>
In-Reply-To: <20261218041645.3889945-14-michael.chan@broadcom.com>
References: <20261218041645.3889945-14-michael.chan@broadcom.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] With static MSI-X, the patch only fits rings to the allocated
  vectors while the IRQ table is being built: in bnxt_init_int_mode(),…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is still
  reachable on the ring-shrink path this patch takes.

--

bnxt_en: Fix ring accounting/validation when IRQs are constrained

This patch adds bnxt_adj_rings_to_irqs() to trim rings to the available
MSI-X vectors. It calls bnxt_init_int_mode() from __bnxt_open_nic() before
bnxt_alloc_mem() when the IRQ table has not been set up yet. It also
removes the scattered bnxt_adj_rings() calls and the TC reset error path
in bnxt_reserve_rings().

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 5e5c1cad64e72..eea7a0f892b1a 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -11760,9 +11760,76 @@ static int bnxt_get_num_msix(struct bnxt *bp)
>  	return bnxt_nq_rings_in_use(bp);
>  }
>  
> +/* Adjust rings to fit bp->total_irqs */
> +static int bnxt_adj_rings_to_irqs(struct bnxt *bp)
> +{

[ ... ]

> +	if (req_tx_rings != bp->tx_nr_rings)
> +		netdev_warn(bp->dev, "TX rings reduced from %d to %d\n",
> +			    req_tx_rings, bp->tx_nr_rings);
> +	if (req_rx_rings != bp->rx_nr_rings) {
> +		netdev_warn(bp->dev, "RX rings reduced from %d to %d\n",
> +			    req_rx_rings, bp->rx_nr_rings);
> +		bnxt_check_rss_tbl_lost(bp, req_rx_rings, bp->rx_nr_rings);
> +		/* In case we just lost the user configured table */
> +		bnxt_reset_dflt_rss_tbl(bp);
> +	}

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
commit message says the fix is deferred to a separate patchset. The new
shrink path still reaches it, though.

When bnxt_adj_rings_to_irqs() shrinks bp->rx_nr_rings here, only the
default RSS table gets repaired. Non-default ethtool RSS contexts and user
n-tuple filters can still point at queues at or above the new
rx_nr_rings.

One way to get here: an admin creates an extra RSS context or an n-tuple
filter that targets a high queue. The device is later reopened with fewer
MSI-X vectors, for example after a FW reset clears the int mode.
bnxt_alloc_mem() then sizes bp->rx_ring to the smaller count. At the end
of __bnxt_open_nic():

__bnxt_open_nic()
  bnxt_hwrm_realloc_rss_ctx_vnic()
    __bnxt_setup_vnic_p5()
      bnxt_fill_hw_rss_tbl_p5()

bnxt_fill_hw_rss_tbl_p5() {
    ...
		else if (vnic->flags & BNXT_VNIC_RSSCTX_FLAG)
			j = ethtool_rxfh_context_indir(vnic->rss_ctx)[i];
    ...
		rxr = &bp->rx_ring[j];
    ...
		ring_id = bnxt_cp_ring_for_rx(bp, rxr);
    ...
}

Can j index past the end of bp->rx_ring[] here? On P5+ chips,
bnxt_cp_ring_for_rx() would then dereference rxr->rx_cpr, which was
loaded from that out-of-bounds entry.

There is a similar problem with filters. bnxt_cfg_usr_fltrs() replays the
user n-tuple filters. On FW without RFS ring table index support,
bnxt_hwrm_cfa_ntuple_filter_alloc() uses a stale rxq:

	vnic = &bp->vnic_info[fltr->base.rxq + 1];

Could this also index vnic_info[] out of bounds? As far as I can tell,
nothing drops or rewrites RSS contexts on this kind of internal shrink.
ethtool_rxfh_context_lost() is only called when a FW command fails.

[ ... ]

> @@ -13472,8 +13519,12 @@ static int __bnxt_open_nic(struct bnxt *bp, bool irq_re_init, bool link_re_init)
>  	if (rc)
>  		return rc;
>  
> -	if (irq_re_init)
> -		bnxt_adj_rings(bp);
> +	if (!bp->irq_tbl) {
> +		rc = bnxt_init_int_mode(bp);
> +		if (rc)
> +			return rc;
> +	}
> +

[Severity: High]
This only fits the rings to the vectors when bp->irq_tbl is NULL. With
static MSI-X, what happens if the rings were trimmed earlier and the
table already exists? In that case bnxt_init_int_mode() sized it to the
granted vectors only:

	tbl_size = total_vecs;
	if (pci_msix_can_alloc_dyn(bp->pdev))
		tbl_size = bp->max_irqs;

If an admin then raises the channel count with ethtool -L, nothing seems
to compare the new ring count with bp->total_irqs:

  - bnxt_check_rings() only checks total_irqs when
    pci_msix_can_alloc_dyn() is true.

  - On NEW_RM FW, the FW reservation still matches the original
    untrimmed request. So bnxt_need_reserve_rings() returns false, and
    the early branch of bnxt_reserve_rings() rechecks IRQs only for
    dynamic MSI-X.

  - On FW without BNXT_NEW_RM, irq_change is never set, and
    bnxt_check_rings() and _bnxt_get_max_rings() limit rings only by
    max_func_irqs.

In both cases __bnxt_open_nic() skips this block and bnxt_alloc_mem()
allocates the larger cp_nr_rings. bnxt_alloc_cp_rings() sets
ring->map_idx = ulp_msix + i, and bnxt_setup_msix() then does:

	for (i = 0; i < bp->cp_nr_rings; i++) {
		int map_idx = bnxt_cp_num_to_irq_num(bp, i);
		...
		snprintf(bp->irq_tbl[map_idx].name, len, "%s-%s-%d", dev->name,
			 attr, i);
		bp->irq_tbl[map_idx].handler = bnxt_msix;
	}

Can this write past the end of bp->irq_tbl[]? After that,
bnxt_request_irq() would pass irq->vector, read from that memory, to
request_irq(). When ulp_msix is non-zero and the index stays in bounds,
the L2 rings could instead take vectors that belong to the RoCE driver.

The same flow existed before this patch. However, the commit message says
the patch handles the case where "there are not enough MSI-X vectors to
satisfy the current ring configuration", and that ring adjustments for
static MSI-X are now centralized.

Should the open path, or bnxt_check_rings(), also check ulp_msix plus
cp_nr_rings against bp->total_irqs when bp->irq_tbl is already set up
with static MSI-X?

>  	rc = bnxt_alloc_mem(bp, irq_re_init);
>  	if (rc) {
>  		netdev_err(bp->dev, "bnxt_alloc_mem err: %x\n", rc);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218041645.3889945-1-michael.chan%40broadcom.com
