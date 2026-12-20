Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728046;
	b=3WIdHWnoa/IyaJ+1XlZCdA53L85lpxfXHglXUAbxyEu6YAi3tR8wSF8MaVoppcVWmIls
	 oO14r9Ic274sK3bvwVikjoHsTE+UZImsfGfIj1pZ0ZM+VKtPmufdH78AMNy2yyvU2lgPl
	 zlDYp2EZi1Lw7nFdw/v4XvoEFRju2gWtFHkCJX41TtMV00eUojRlRvE4O8QDlBGEaIPjJ
	 Q9QNa8MlmsveuwN8A1FlrjuWcT3OrcbiItXyFYAYB2P/wTq5Dr4Z62110tJXsTWHTjIHN
	 oXzPW6pA/uJbR4Hsmkz7gB8W+q/Z7Fsh9uDlOd6ZHJiBp23o7idBRG7WASlH0QZvBjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728046;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fNpoqHVXY9+vDgc2Ip/PewlOmuWXzh7awEezY6b8YII=;
	b=qLsR2X+5yfjdPSUo6WqfnlO4l6luRo1i7mcM7tP2o67Pot2I5CqZ7eBJmNCfrpe6l6IQ
	 txksym4eL4Go8zO6pPA0ssz0E2MnJaw0bNa1faCEEwilf5Ve7BwWrEEnR22gN+/PjEUnN
	 +Dxe53kz5rKr6dRJN4djt9YcgYdlweX4EdFoS4XqWfJq39qSEzm+vChDFxqXoarHZ9o4X
	 vdkZmHCMfqr7jzS0RBsxJ8qdM+D5y2wKENbMLocziYSvwWXTsq3TtsMQ6N4AbmfxBOVkB
	 gI/GCs51qbQpfojPUT+OJMVLBJuMDWYMuOSjfOURjQ75qQe2cmXE3vAJQPnXqSseurg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icXBONIq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE85606A33D
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icXBONIq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3BCF1F000D9;
	Sun, 20 Dec 2026 00:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728046;
	bh=fNpoqHVXY9+vDgc2Ip/PewlOmuWXzh7awEezY6b8YII=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=icXBONIqGL+zgZarwDQlCQKhMH6apnq/zRWMGVNvDdm87FujT4ljUsGXv4xKzYXrm
	 KmUy1VsMAyJ0oBv+2pxNmx/Qc+5JCvN8m3/s3lXf86Q3Aoq7YXje4Ar+MfIGF8IbFW
	 ZX9aXGtNtMCafPXd3yQlg2asnvnJ3mSkwKJRH3epqxKg2xC2EuOIypYx9QDJNLs7Tj
	 bdX5GWJEO6vlvn3gHGXyzojYJO9jvDZzTgKoXJfDitp3BHxIpSTj+wFQe7wGjvVp7E
	 JIOYnfs2FmpF4a0spHXEpgSRr7QSg+czPtJ5ThAS94z6U6ECZGE+yDVA+FFsCqmES8
	 9vfDmWVmsHYEQ==
Subject: Re: [PATCH net-next v8 02/13] bnxt_en: Clear bp->total_irqs when
 disabling IRQs
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Sun, 20 Dec 2026 00:54:05 +0000
Message-ID: <179772804547.3147.11437970599290962434@kernel.org>
In-Reply-To: <20261218041645.3889945-3-michael.chan@broadcom.com>
References: <20261218041645.3889945-3-michael.chan@broadcom.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, every bnxt_open() that follows a firmware
  reset or capability change detected in bnxt_hwrm_if_change() (without…

--

bnxt_en: Clear bp->total_irqs when disabling IRQs

This patch clears bp->total_irqs and a new bp->irq_tbl_size whenever
bp->irq_tbl is freed. It also gates the dynamic MSI-X adjustments in
bnxt_change_msix(), bnxt_reserve_rings() and bnxt_check_rings() on a
valid bp->irq_tbl, and it avoids a second bnxt_init_int_mode() call in
bnxt_io_resume().

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index ff608cb3b26bf..268d5ccced1e8 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -11927,6 +11935,8 @@ static void bnxt_clear_int_mode(struct bnxt *bp)
>  
>  	kfree(bp->irq_tbl);
>  	bp->irq_tbl = NULL;
> +	bp->total_irqs = 0;
> +	bp->irq_tbl_size = 0;
>  	mutex_unlock(&bp->irq_tbl_lock);
>  }
>  
> @@ -11969,8 +11979,9 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
>  
>  	if (irq_re_init && BNXT_NEW_RM(bp) && irqs_required != bp->total_irqs) {
>  		irq_change = true;
> -		if (!pci_msix_can_alloc_dyn(bp->pdev)) {
> -			bnxt_ulp_irq_stop(bp);
> +		if (!pci_msix_can_alloc_dyn(bp->pdev) || !bp->irq_tbl) {
> +			if (bp->irq_tbl)
> +				bnxt_ulp_irq_stop(bp);
>  			bnxt_clear_int_mode(bp);
>  			irq_cleared = true;
>  		}

[Severity: Medium]
When bp->irq_tbl is NULL this branch skips bnxt_ulp_irq_stop() but still
sets irq_cleared. Later in bnxt_reserve_rings() the restart runs
unconditionally:

	if (irq_cleared) {
		if (!rc)
			rc = bnxt_init_int_mode(bp);
		bnxt_ulp_irq_restart(bp, rc);
	}

Can this restart the RDMA IRQs on a device that has just been marked
fatally detached after a firmware reset?

On NEW_RM firmware with bnxt_re bound, bnxt_hwrm_if_change(bp, true)
handles fw_reset or caps_change like this:

	set_bit(BNXT_STATE_FW_RESET_DET, &bp->state);
	if (!test_bit(BNXT_STATE_IN_FW_RESET, &bp->state))
		bnxt_ulp_irq_stop(bp);
	...
	bnxt_clear_int_mode(bp);

FW_RESET_DET is set, so bnxt_ulp_irq_stop() passes reset=true.
bnxt_re_stop_irq() then sets ERR_DEVICE_DETACHED, dispatches
IB_EVENT_DEVICE_FATAL and frees the CREQ/NQ IRQs. en_info->rdev stays
non-NULL. With this patch, bnxt_clear_int_mode() also sets total_irqs to
0.

Next, __bnxt_open_nic()->bnxt_reserve_rings(bp, true) sees that the
reservations were cancelled and that irqs_required != 0 == total_irqs.
With bp->irq_tbl NULL, it takes the new branch and later calls
bnxt_ulp_irq_restart(bp, 0). That reaches:

bnxt_ulp_irq_restart()
  bnxt_re_start_irq()
    bnxt_qplib_rcfw_start_irq()
    bnxt_qplib_nq_start_irq()

Both helpers call request_irq() and arm the CREQ/NQ doorbells through
bnxt_qplib_ring_nq_db(), using ring IDs from before the reset. At that
point the L2 rings have not been allocated again either, because
bnxt_init_nic() runs later.

The RDMA device is only rebuilt after __bnxt_open_nic() returns, when
bnxt_open() queues BNXT_RESTART_ULP_SP_EVENT:

	if (test_and_clear_bit(BNXT_STATE_FW_RESET_DET, &bp->state)) {
		if (!test_bit(BNXT_STATE_IN_FW_RESET, &bp->state))
			bnxt_queue_sp_work(bp, BNXT_RESTART_ULP_SP_EVENT);
	}

Before this patch, total_irqs kept its old value on this path, so
irqs_required usually matched it and the irq_cleared path was skipped.
The RDMA IRQs then came back only through the full ULP restart.

Should bnxt_ulp_irq_restart() be called only when bnxt_ulp_irq_stop() was
actually called here, or be skipped while BNXT_STATE_FW_RESET_DET is set?

The AER path does not seem to be affected, because bnxt_ulp_stop()->
bnxt_re_suspend() has already cleared en_info->rdev, so
bnxt_re_start_irq() returns early. The same stop/restart asymmetry is
still present at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218041645.3889945-1-michael.chan%40broadcom.com
