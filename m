Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518039;
	b=byjDE9NPmeX0C+H2i6y03CGpXyVjFOFl3CtF7e44J7dHqsgyjChFaHfCsAvtk+jJmbX6
	 iS2AzaEglt/JEb6RACNhfaNVjqLl9hK0LfoS3ZMKuF449i1BmAlmy0M21qwmUZBGqSXpZ
	 fsy8dZmxuP3h6DSmdCEiIvJWKhDVNZwNDVvWAXay5rRRKEfp0rISrGH3yYmUx5bnrjPnA
	 Sa4JcwnM+zHnuhzI0//+uK63B7HSJYzW1NY3ZrKAT5w6NXsfdk7S02WkxMHRgyJ8rb1na
	 wrdhp0qryv2ysq92SY3RLZ1Iot+WvuTtcA/UFe6tSmVlOZh4Tlx6VE43AgTzb3z2L+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518039;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X/rt3HabujT7IcZ4ViDszPKd/XoLAQR6fVP/3iqrp58=;
	b=EsgUin8AsAYI5XHRY0mxjypB8sCU2wVMLFh2K6JqIUIjQGraw6fXQNb/SusqzcYLa373
	 7WUL5TwBHR0fX7UFlPpZegs94tSDXNeTF/C2JcoMzHiuc7BfFqQccLhp/rLVYnMZEKeGd
	 Zwi7ta2ZBj1dDOoEoZVLN4wW0Q3HnluPrqHxDsvjHQTLiVwjAWp6m8l3EbUCRMoCIp74O
	 82GCubekc4cOqKRBZ4vpHEJsW3QHarpSx1FWVjIEqSB4EMBDMirc2eICrsQzD6pUb0ahK
	 JHFQdRHu5FfOwl3pVJhWQqmFBfa1H6XncSA5/uadNCSJ8y1OatdPb+UpWB7mp9ljxNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TX8GFt6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AC7606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TX8GFt6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E83D1F01564;
	Thu, 17 Dec 2026 14:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518039;
	bh=X/rt3HabujT7IcZ4ViDszPKd/XoLAQR6fVP/3iqrp58=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TX8GFt6uuockpYms4XIR1QXljlV80kFYzAlKlK+6qMC6PW72ftlJIReyGLaIQh7cG
	 pw9GpEmMO0nv+v+G9zL+QyPCX8/KQt+3dmFLIGy6Igu8WGOgX1vJia8IoNYK374ZTA
	 MN28OresthsAwKsDjh8d4cKp6A9vmOc+P7qqFGU2Ft53SQUy9JhcWZs5Mka6TabzT9
	 Ark1PkUuCBq6D26YBNu7woBbYES4j0T7VjiXY474nVOpxad/RscRn30JXjRnHmy7KR
	 JQdKnoNbdGjnSkVw+GFAW2QU9Ynb4nxO3eEvITLEl1k+Utg2bkAbRXEG1SdC9SETAz
	 nsR/e3vIGcVqw==
Subject: Re: [PATCH net-next v7 01/13] bnxt_en: Fix lockless read of
 bp->irq_tbl in bnxt_ulp_start()
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Thu, 17 Dec 2026 14:33:58 +0000
Message-ID: <179751803871.3147.6506626238408375212@kernel.org>
In-Reply-To: <20261214113203.3711275-2-michael.chan@broadcom.com>
References: <20261214113203.3711275-2-michael.chan@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch adds a long-lived 'stay stopped' state and names 'a
  ULP driver reload' as a way out of it.
- [Medium] irq_tbl_lock in bnxt_fill_msix_vecs() only makes the snapshot
  of the vector numbers in edev->msix_entries consistent.
- [Low] The commit message leaves out two behaviour changes.

--

bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()

This patch adds a new bp->irq_tbl_lock mutex. It protects the bp->irq_tbl
pointer and its vector values against the lockless read in
bnxt_ulp_start() -> bnxt_fill_msix_vecs(). If the table is NULL, the ULP
stays stopped, and BNXT_EN_FLAG_ULP_STOPPED is now cleared on ULP
register and unregister.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index d61f1663a163d..5da8e2e2af148 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -11823,6 +11827,17 @@ static int bnxt_get_num_msix(struct bnxt *bp)
>  static int bnxt_init_int_mode(struct bnxt *bp)
>  {
>  	int i, total_vecs, max, rc, min = 1, ulp_msix, tx_cp, tbl_size;
> +	struct bnxt_irq *irq_tbl = NULL;
> +
> +	if (bp->irq_tbl) {
> +		netdev_err(bp->dev, "%s: IRQ table already valid\n", __func__);
> +		mutex_lock(&bp->irq_tbl_lock);
> +		kfree(bp->irq_tbl);
> +		bp->irq_tbl = NULL;
> +		mutex_unlock(&bp->irq_tbl_lock);
> +		rc = -EINVAL;
> +		goto msix_setup_exit;
> +	}

[Severity: Low]
This isn't a bug, but the commit message doesn't describe this new guard.

If bp->irq_tbl is already set, bnxt_init_int_mode() now logs "IRQ table
already valid", frees the table, frees the MSI-X vectors through
msix_setup_exit and returns -EINVAL. Before this patch, the same case hit
the WARN_ON_ONCE(dev->msix_enabled) in pci_alloc_irq_vectors() and
returned -ENODEV.

The second unmentioned change is in bnxt_ulp_irq_restart(). It now calls
ops->ulp_irq_restart() with a NULL entry list when bnxt_fill_msix_vecs()
fails, even when err == 0:

    if (bnxt_fill_msix_vecs(bp, ent)) {
        kfree(ent);
        ent = NULL;
    }

Before, a NULL entry list only meant err != 0. bnxt_re_start_irq() already
handles ent == NULL, so nothing breaks at runtime.

The patch has a Fixes: tag, so would it be worth describing both changes
in the commit message?

[ ... ]

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> index a515c368bac01..735dafbd4a0c5 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> @@ -54,16 +54,21 @@ static struct bnxt_aux_device bnxt_aux_devices[__BNXT_AUXDEV_MAX] = {{
>  	.name		= "fwctl",
>  }};
>  
> -static void bnxt_fill_msix_vecs(struct bnxt *bp, struct bnxt_msix_entry *ent)
> +static int bnxt_fill_msix_vecs(struct bnxt *bp, struct bnxt_msix_entry *ent)
>  {
>  	struct bnxt_en_dev *edev = bp->edev[BNXT_AUXDEV_RDMA];
>  	int num_msix, i;
>  
>  	if (!edev->ulp_tbl->msix_requested) {
>  		netdev_warn(bp->dev, "Requested MSI-X vectors insufficient\n");
> -		return;
> +		return 0;
>  	}
>  	num_msix = edev->ulp_tbl->msix_requested;
> +	mutex_lock(&bp->irq_tbl_lock);
> +	if (!bp->irq_tbl) {
> +		mutex_unlock(&bp->irq_tbl_lock);
> +		return -ENODEV;
> +	}
>  	for (i = 0; i < num_msix; i++) {
>  		ent[i].vector = bp->irq_tbl[i].vector;
>  		ent[i].ring_idx = i;
> @@ -72,6 +77,8 @@ static void bnxt_fill_msix_vecs(struct bnxt *bp, struct bnxt_msix_entry *ent)
>  		else
>  			ent[i].db_offset = i * 0x80;
>  	}
> +	mutex_unlock(&bp->irq_tbl_lock);
> +	return 0;
>  }

[Severity: Medium]
Does irq_tbl_lock here fully close the race between bnxt_ulp_start() and
the irq_tbl writers?

The lock keeps the copy into edev->msix_entries consistent, but it is
dropped right after the copy. bnxt_ulp_start() then calls adrv->resume()
holding only auxdev_lock and en_dev_lock.

bnxt_ulp_start() can run without netdev_lock, for example from
bnxt_fw_reset_task():

    netdev_unlock(bp->dev);
    rtnl_unlock();
    bnxt_ulp_start(bp);

At that point BNXT_STATE_IN_FW_RESET is already cleared, so a concurrent
ethtool -L can run in parallel. It goes through bnxt_set_channels() ->
bnxt_close_nic() / bnxt_open_nic() -> bnxt_reserve_rings(irq_re_init=true).
On a device without dynamic MSI-X, with irqs_required != total_irqs, that
path does:

    bnxt_ulp_irq_stop()
    bnxt_clear_int_mode()    <- pci_free_irq_vectors() frees the copied virqs
    bnxt_init_int_mode()
    bnxt_ulp_irq_restart()

bnxt_ulp_irq_stop() and bnxt_ulp_irq_restart() take neither en_dev_lock
nor auxdev_lock. bnxt_re_stop_irq() and bnxt_re_start_irq() return early
while en_info->rdev is NULL. The new vectors are only passed in a temporary
buffer and are never written back to edev->msix_entries.

Could bnxt_re_resume() -> bnxt_re_add_device() -> bnxt_re_dev_init() then
copy the stale entries and request the CREQ/NQ IRQs on freed or reassigned
virqs?

    memcpy(rdev->nqr->msix_entries, rdev->en_dev->msix_entries,
           sizeof(struct bnxt_msix_entry) * rdev->nqr->num_msix);

If so, request_irq() would fail. If a virq number had been reused for a
different vector index, RDMA interrupts would be bound to the wrong MSI-X
vector instead.

The race existed before this patch. However, the commit message says the
new lock protects "the bp->irq_tbl pointer and the vector values in the
table" against bnxt_ulp_start().

[ ... ]

> @@ -334,9 +343,15 @@ void bnxt_ulp_start(struct bnxt *bp)
>  			goto clear_flag_continue;
>  		}
>  
> -		if (edev->ulp_tbl->msix_requested)
> -			bnxt_fill_msix_vecs(bp, edev->msix_entries);
> -
> +		if (edev->ulp_tbl->msix_requested &&
> +		    bnxt_fill_msix_vecs(bp, edev->msix_entries)) {
> +			/* Stay stopped if there are no vectors */
> +			mutex_unlock(&edev->en_dev_lock);
> +			netdev_warn(bp->dev,
> +				    "No IRQ vectors available for auxiliary device type %d during ULP start.\n",
> +				    i);
> +			continue;
> +		}

[Severity: High]
Can the "ULP driver reload" recovery named in the commit message leave a
stale ULP registration in bnxt_en?

When bnxt_fill_msix_vecs() fails here, BNXT_EN_FLAG_ULP_STOPPED stays set
and adrv->resume() is skipped. bnxt_re stays as bnxt_re_suspend() left it:
bnxt_re_remove_device(PRE_RECOVERY_REMOVE) has run and en_info->rdev is
NULL.

If bnxt_re is then unbound or unloaded, bnxt_re_remove() skips the complete
removal because rdev is NULL:

drivers/infiniband/hw/bnxt_re/main.c:bnxt_re_remove() {
    ...
	rdev = en_info->rdev;

	if (rdev)
		bnxt_re_remove_device(rdev, BNXT_RE_COMPLETE_REMOVE, adev);
	kfree(en_info);
    ...
}

bnxt_unregister_dev() is only reached through bnxt_re_dev_uninit(), and
only for BNXT_RE_COMPLETE_REMOVE:

	if (op_type == BNXT_RE_COMPLETE_REMOVE) {
		if (test_and_clear_bit(BNXT_RE_FLAG_NETDEV_REGISTERED, &rdev->flags))
			bnxt_unregister_dev(rdev->en_dev);
	}

So the new flag clearing in bnxt_unregister_dev() never runs on this path.
ulp->ulp_ops, ulp->handle, msix_requested and async_events_bmap keep their
old values, and async_events_bmap points into the freed
rdev->event_bitmap.

bnxt_ulp_registered() would still return true after that. Could a later FW
async event, such as a link change, reach bnxt_ulp_async_events() and read
freed module memory if bnxt_re was unloaded?

	ops = rcu_dereference(ulp->ulp_ops);
	if (!ops || !ops->ulp_async_notifier)

If bnxt_re was only unbound, bnxt_ulp_irq_stop() ->
ops->ulp_irq_stop(ulp->handle, reset) would reach bnxt_re_stop_irq() with a
NULL en_info from auxiliary_get_drvdata().

The remove-while-suspended window in bnxt_re existed before, but only for
the length of a FW reset. With this patch the suspended state has no time
limit, and a ULP reload is the suggested way out of it.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214113203.3711275-1-michael.chan%40broadcom.com
