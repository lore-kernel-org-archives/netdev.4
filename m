Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518041;
	b=D7lkNJbXLtOaWjKSEc+6Qd7QizIKeph3ruMJm5bhNBCcwzId/Az5kyUEP0u431HvJbxr
	 h2wnmEu9RzWcVeC1/s3e51fOYUq+Vurs91Dy2SYJCGOvdpjkJhw2pQ+wzB03kX9z7YpE3
	 eYyx7RtgI4lMzehffHu0jBchX6vTloyRkoE/++NeT3T4lWMtA7RmppVJJD/wSUMW4bq24
	 LvV2sQfCPuEF5AxbsDF4jKVV37Hvxau7sEdkOk6u63/IjEegRSDhnJ7HKALTRwWxRR8R6
	 8RPpns4/PY8fzGFqZyxOKAaTT5DXwUA0JE0k1pHK7W0sUR+3kVgPJSdKcWmt+8XA8cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518041;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HPNwIE0LuNmlqVOIFMeNuWmtsOgw043tmcqpUTPlxmk=;
	b=olxXgiDHuollw+DEWlU8skicEmug8x5YrUudYMDsc+quc7I1gDn6X3brquEwmUWJ4ChQ
	 rt8bGHIwfq0MggiWsuPUYQ23TSPiTHu8vhdHSxyOp4orgW8PuLQwG/J/NcfkAX0VQI1il
	 /ETo0fRfBXZ6NrMJzAPYpNcTBxM/19WGdWW0bwQYOQFKAhFUNL4CLyQ/4cwKr79Is3Y3V
	 qTnQt2thkhGvv2oWk4IP7exwtaLHeqdMIoL7LK/Y0z9LHD7C7epKAMEHtU+N6vj15qEEA
	 mgcVSjchXJkPJ2g6e5WmNTRvS96lhyu96E0yiOAjvlOML8t4Rfp3euJF9w7Nu+CW75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrG37Tni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB4D606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrG37Tni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E4B1F01564;
	Thu, 17 Dec 2026 14:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518041;
	bh=HPNwIE0LuNmlqVOIFMeNuWmtsOgw043tmcqpUTPlxmk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZrG37Tni+K5T/0PQ/emPF++77Ufm81KMjB6JYMYUZP4/lZoEs6rhhs4s7K+ByjbBC
	 uSzBfam+WANSFejalfJ6wGcUtAh2NB+KkFA/bweKq9BqMObROyKvJ7xy87sb3WU85W
	 89xy/TPMBwrdwtsaxioSwAXlgb9Obx9N9aJccCjI7AefiFVzfNI3fmgGecXEAw1Leg
	 7wQRG0vPxJvbqom+HKUIJOZaOI7XOTa60RevgRSa2lwqRuAU/coB8sQ0rJwkI2LjzD
	 laDZlIWhc3CeqLGKjhNheaYGPdIuvJsL1E38H7unGrsKSGQnZZoaw6HsJaYxonGQ+C
	 tjewrlBGvXNRA==
Subject: Re: [PATCH net-next v7 02/13] bnxt_en: Clear bp->total_irqs when
 disabling IRQs
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Thu, 17 Dec 2026 14:33:59 +0000
Message-ID: <179751803984.3147.2287249687915201322@kernel.org>
In-Reply-To: <20261214113203.3711275-3-michael.chan@broadcom.com>
References: <20261214113203.3711275-3-michael.chan@broadcom.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch adds bp->irq_tbl_size so that bp->irq_tbl[] is not
  read out of bounds when MSI-X resources change during re-init.

--

bnxt_en: Clear bp->total_irqs when disabling IRQs

This commit clears bp->total_irqs whenever bp->irq_tbl is freed. Callers
of bnxt_change_msix() now skip the call if the table is NULL. It also adds
bp->irq_tbl_size to bound bnxt_change_msix(), and sizes the dynamic MSI-X
table to bp->max_irqs. In bnxt_io_resume(), the second
bnxt_init_int_mode() call is skipped when the table already exists.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 5da8e2e2af148..5d44b955f3628 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -11704,6 +11704,9 @@ static int bnxt_change_msix(struct bnxt *bp, int total)
>  
>  	mutex_lock(&bp->irq_tbl_lock);
>  
> +	if (!bp->irq_tbl || total > bp->irq_tbl_size)
> +		goto msix_done;
> +

[Severity: High]

The commit message says irq_tbl_size is added "to prevent OOB
bp->irq_tbl[] array access in case MSI-X capabilities change during
re-init". The new bound only seems to be enforced here in
bnxt_change_msix().

Can bnxt_fill_msix_vecs() in bnxt_ulp.c still read past the end of
bp->irq_tbl[]?

drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c:bnxt_fill_msix_vecs() {
    ...
	num_msix = edev->ulp_tbl->msix_requested;
	mutex_lock(&bp->irq_tbl_lock);
	if (!bp->irq_tbl) {
		mutex_unlock(&bp->irq_tbl_lock);
		return -ENODEV;
	}
	for (i = 0; i < num_msix; i++) {
		ent[i].vector = bp->irq_tbl[i].vector;
    ...
}

bnxt_register_dev() sets msix_requested once, and only
bnxt_unregister_dev() resets it. bnxt_re does not unregister across
suspend or recovery, so the value can be stale after the table is
resized.

One path that seems to reach this is when FW reports
FUNC_DRV_IF_CHANGE_RESP_FLAGS_RESC_CHANGE without a FW reset. For
example, the PF may have changed this VF's resources:

bnxt_open()
  bnxt_hwrm_if_change(bp, true)
    bnxt_cancel_reservations(bp, false)
      bnxt_clear_reservations()        /* bp->tx_nr_rings = 0 */
  __bnxt_open_nic()
    bnxt_init_dflt_ring_mode()
      bnxt_ulp_irq_stop()
      bnxt_clear_int_mode()
      bnxt_set_dflt_rings()
        bnxt_set_ulp_msix_num(bp, ulp_num_msix)
      bnxt_init_int_mode()
      bnxt_ulp_irq_restart(bp, 0)
        bnxt_fill_msix_vecs()

bnxt_set_dflt_rings() lowers ulp_num_msix_vec even though the RDMA ULP is
still registered. bnxt_init_int_mode() then checks only against that
smaller value:

	ulp_msix = bnxt_get_ulp_msix_num(bp);
	if (total_vecs < 0 || total_vecs < ulp_msix) {

Without dynamic MSI-X, the table is sized as tbl_size = total_vecs. That
can be smaller than the stale msix_requested.

Wouldn't bnxt_fill_msix_vecs() then read irq_tbl[total_vecs] through
irq_tbl[msix_requested - 1] past the end of the kzalloc'ed table? The
same read can happen from bnxt_ulp_start(). bnxt_re would then use those
values as IRQ numbers in bnxt_re_start_irq().

With dynamic MSI-X, tbl_size = bp->max_irqs seems large enough, so this
looks limited to the non-dynamic case.

bnxt_fill_msix_vecs() already holds irq_tbl_lock. Could num_msix be
clamped or rejected against bp->irq_tbl_size (or bp->total_irqs) there?
As far as I can tell, the final patch in the series leaves both
bnxt_fill_msix_vecs() and the bnxt_set_dflt_rings() update unchanged.

>  	/* add MSIX to the end if needed */
>  	for (i = bp->total_irqs; i < total; i++) {
>  		map = pci_msix_alloc_irq_at(bp->pdev, i, NULL);
> @@ -11860,7 +11863,7 @@ static int bnxt_init_int_mode(struct bnxt *bp)
>  
>  	tbl_size = total_vecs;
>  	if (pci_msix_can_alloc_dyn(bp->pdev))
> -		tbl_size = max;
> +		tbl_size = bp->max_irqs;
>  	irq_tbl = kzalloc_objs(*bp->irq_tbl, tbl_size);
>  	if (!irq_tbl) {
>  		rc = -ENOMEM;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214113203.3711275-1-michael.chan%40broadcom.com
