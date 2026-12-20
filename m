Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728047;
	b=a7V90bvEbfinbhzrisorL3ncOveiMWJCKObMIz1lUl7l1L9p34Cq3EK5YPgOvhnHq/J3
	 5gxqwC2TDMmNfchkBNG1VxOgQOEhXq+EWEWvXpek93R38oxGvqjSYB3hnfnOqwlqQTRVW
	 9oh5ZCCWsokQ9eY4yGeNKpxECPfICET5gBFA3C9pn6f6p3mQwIq4nZF/oqeiWXVGL2mTH
	 p2bxqzu+b9Xgc6drhUYDQrppEabxqc1qE3RN922hzJ4pU6dnHyVGPz+MIx2uCiKa8rR7q
	 93TE50zKxw/4bBcCoFR7aRXmDFUm3ALdmdQYcKKNj6Mi1LRhkiX10PcOXuOZ9ncGY3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728047;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VZHSfPEK1obZo6R1mDuDAw0No1Hfa15LTLYb2pk8r7Q=;
	b=Zv5Qy1M6SvcvcGF1KLt9TD4t5cJz8m7Mko1/S9keGUHZWD0zFKEPJo7nSiq+Os+eaJxz
	 F4yT/CdEnVMTBro4Yr9uMFl3dKyN5Zon4mnnbyZkXYLkIn2gMyPAzxDdKNnc+IoieiKb8
	 EOQckYEEHcq5whsCalesCzQg/44YCb7pvG06OBj7gwYJJwGVDpXhhW+qG47cWROVZxh4d
	 26XomTuEKM5xA0zEklJr6NiNzZtKAhJ9Qz3seas3MJ9aWYINQpl1/oxshinAADMu5gG1Y
	 hLs2e7ZLN/eNegYeCFNvDs9ciHmzkeXx0A8Tw6Ku/c7bSVrJEjU4GE2ozdY+OeV/inA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tdz7nGuE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53BF606A337
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tdz7nGuE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0A51F000DA;
	Sun, 20 Dec 2026 00:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728047;
	bh=VZHSfPEK1obZo6R1mDuDAw0No1Hfa15LTLYb2pk8r7Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Tdz7nGuEzdtwN+ljzfXyGdV7SUEtUNxWUP20Glcbij5IdCLQJlrjd7oBdO21ikYDI
	 E5fpOmcYUL5UI6te6/tCokJn6LbwMigRINON8uvNMTeU+esaFzuN1ZSPo59Pofe2Hg
	 ql0Zecnc7JBYRTMaKyVzV7md/IEl+JxAZFJE5jKKC3/AXFLLO3k3Y8rHcF6pqRmhb7
	 zE2aWeBRdrybRkw85Xxb7x6/gmZbyYMgL9DiPo7Vvlfaeg2fOzpMcVorvPi4W1fahE
	 zGTLUnhlPGduKfEcRI0ikv4x8ULFyYJXGdSvqU7MnFNxKqiKRkS9WlLkBWx5FFMLoa
	 HgyZS6zHhWXkw==
Subject: Re: [PATCH net-next v8 06/13] bnxt_en: Don't move the ULP MSI-X base
 when irq_re_init is false
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Sun, 20 Dec 2026 00:54:06 +0000
Message-ID: <179772804659.3147.6857241854773418327@kernel.org>
In-Reply-To: <20261218041645.3889945-7-michael.chan@broadcom.com>
References: <20261218041645.3889945-7-michael.chan@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] IRQ/NAPI teardown mismatch after rings shrink while
  irq_re_init is false.

Pre-existing issues:
- [Low] Possible negative ULP MSI-X base in __bnxt_reserve_rings()
  (drivers/net/ethernet/broadcom/bnxt/bnxt.c).

--

bnxt_en: Don't move the ULP MSI-X base when irq_re_init is false

This patch passes irq_re_init down to __bnxt_reserve_rings(). When the ULP
driver is not registered, the ULP MSI-X count is now recomputed and
published only if irq_re_init is set. This keeps the L2 completion ring
base in bp->irq_tbl from moving when the IRQ table is not being rebuilt.

Link: https://lore.kernel.org/netdev/179695143005.3148.13505034322095718619@kernel.org/

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index aa754bb7b9f03..538a2bb5c0469 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -8375,7 +8375,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
>  	if (!bnxt_need_reserve_rings(bp))
>  		return 0;
>  
> -	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev)) {
> +	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev) && irq_re_init) {

[Severity: Medium]

When irq_re_init is false this skips the ULP recompute. The rest of
__bnxt_reserve_rings() still trims and commits the L2 ring counts, though:

    bp->tx_nr_rings = hwr.tx;
    ...
    bp->rx_nr_rings = rx_rings;
    bp->cp_nr_rings = hwr.cp;

Can bp->cp_nr_rings still drop below the number of IRQs and NAPIs that
are already set up?

At this commit, bnxt_set_features() only sets re_init on a TPA change:

    if (changes & BNXT_FLAG_TPA) {
        update_tpa = true;
        if ((bp->flags & BNXT_FLAG_TPA) == 0 ||
            (flags & BNXT_FLAG_TPA) == 0 ||
            (bp->flags & BNXT_FLAG_CHIP_P5_PLUS))
            re_init = true;
    }

So enabling GRO/LRO goes through:

    bnxt_reinit_features(bp, false, ...)
      bnxt_open_nic(bp, false)
        bnxt_reserve_rings(bp, false)
          __bnxt_reserve_rings(bp, false)

If firmware grants fewer aggregation rings, bp->cp_nr_rings goes down.
The IRQs and NAPIs for the old, larger count stay requested and
registered.

On the next full close, bnxt_free_irq() and bnxt_del_napi() loop only up
to the new bp->cp_nr_rings. Then bnxt_free_mem(bp, true) does:

    kfree(bp->bnapi);
    bp->bnapi = NULL;

Would that leave IRQ handlers whose dev_id points into the freed bnapi
memory, and NAPIs on dev->napi_list in freed memory?

This matches the "enable GRO/LRO/HDS first and encounter ring shortage"
precondition in the commit message. This patch alone does not seem to
close that path.

Later commits in the series address it. The next commit, "bnxt_en: Reinit
IRQ when configuring LRO/GRO/HDS", sets irq_re_init when aggregation rings
are being enabled. Then "bnxt_en: Fix ring accounting/validation when
rings are constrained by FW" adds a shrink guard that returns -ENOSPC:

    if (bp->bnapi && (rx_rings < req_rx_rings ||
                      hwr.tx < req_tx_rings)) {
        ...
        rc = -ENOSPC;
        goto reserve_rings_exit;
    }

So by the end of the series this looks fixed.

>  		ulp_msix = bnxt_get_avail_msix(bp, bp->ulp_num_msix_want);
>  		if (!ulp_msix)
>  			bnxt_set_ulp_stat_ctxs(bp, 0);
> @@ -8471,9 +8471,11 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
>  		struct bnxt_hw_resc *hw_resc;
>  
>  		hw_resc = &bp->hw_resc;
> -		resv_msix = hw_resc->resv_irqs - bp->cp_nr_rings;
> -		ulp_msix = min_t(int, resv_msix, ulp_msix);
> -		bnxt_set_ulp_msix_num(bp, ulp_msix);
> +		if (irq_re_init) {
> +			resv_msix = hw_resc->resv_irqs - bp->cp_nr_rings;
> +			ulp_msix = min_t(int, resv_msix, ulp_msix);
> +			bnxt_set_ulp_msix_num(bp, ulp_msix);
> +		}

[Severity: Low]

This is a pre-existing issue and was not introduced by this patch, but
resv_msix here has no lower bound of zero.

If hw_resc->resv_irqs were smaller than bp->cp_nr_rings, could a negative
count be published through bnxt_set_ulp_msix_num()? bnxt_alloc_cp_rings()
uses that count as the base index:

    ring->map_idx = ulp_msix + i;

Could that index bp->irq_tbl[] out of bounds?

At this commit the block only seems to be reached after bnxt_rings_ok()
succeeds. Every earlier error path returns directly, so bp->cp_nr_rings
has already been recomputed from the granted rings.

The later commit "bnxt_en: Fix ring accounting/validation when rings are
constrained by FW" adds goto exits to a common reserve_rings_exit label.
The same change clamps the value:

    resv_msix = max_t(int, hw_resc->resv_irqs -
                      bp->cp_nr_rings, 0);

So this looks resolved by the end of the series. The unclamped
subtraction goes back to d630624ebd70.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218041645.3889945-1-michael.chan%40broadcom.com
