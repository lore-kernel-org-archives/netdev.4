Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951429;
	b=r5rTnXfhYAYCFRm2O3ylYdwvkujiXg0eY6cf0exoYXz8Dr8Il09ib0OvQwjZ/bIAo19s
	 WrDVG/jSdLUZD9GcnhGd/idBRavj0oO4QgEt9v8iD50ADlI00JijBSaPOEM1ckYadyfFN
	 l4xx7zrE1/UryX7Hq+WFqNNZKijSexxYFI9OR2voL7+nSGxj2u0PMwpP+RDN0Zv1v/pep
	 nXrASHSs6k3dRKLxnITbKtU3G1pQ1gIeUw9q8VwW8+nSXQ+tMPX6BO7GcxEY8GbLcqKho
	 ECu2cbHtojlV6KEyOsiX+pkYblS2sgq1ocWAkeLtcOe89GuN7XjW4wMBjrWsrWuw8tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951429;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kP6wXmT0XPh5QODU2LG0fCS8Apn1tnOVnWBrH0MzesA=;
	b=uKPT0T5BFxdiQ5WnScHWb+Vlm0ZhZOZQfEkLtQpRiyhhq2FKjIpOQud4g0MNoG2xq5K2
	 S3uvp+jj2hPQmWRCGkH05kcvnlW4CsFEDk207h4i7eBwitQiBxOqyVd4wPBtILMuvqeud
	 FWQd8N1sOQosnPYZYXghLv06aH37kkXsp/Gqnb6QlRAqP9sr/hjfWgtvOICxVdp6ZBLuT
	 G+a1OVyeCdjYq3vhK0Yy+tF4hgw26Cqf+zfiHECL3X2y1lCR8vfRiuQTIy8qjgJbu93eE
	 SV1AN5iT9AMIQUjdW/T42CG05x1XDHvr3aZKpZTo73z7xbVsIEnIeZbIjkqB083HRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6I1QCPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFB5606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6I1QCPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CABA1F0092B;
	Fri, 11 Dec 2026 01:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951428;
	bh=kP6wXmT0XPh5QODU2LG0fCS8Apn1tnOVnWBrH0MzesA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b6I1QCPfRnTLYApW2F8MKG+GBlNVWoEO6FhuKMd0jlv8mj5a0UrkybZ6zTWmpzwW2
	 Abgjk98gc04jy+9WYxrX/PgWM4z5bCXYBwY6W+QdYB8dE17bgZnj+cm9cqORjX3Ds/
	 hPP5rxHRp7cZ+qJhv//kQfdUdmlms7V5wUwKlzib+OOYsMLNvlcCRPNrUg/29UC/5/
	 rs66mg+m2jPv0QrhIo3w4BvowpUFNUTfmr+hYx3zaAFbF4XUxXucy4bVH3fN4eKe2y
	 u1UdulhjRJZwO1wx9VbcOMc4BUxfPz2NyvX45hx0lwFe/V/TOuC6PJUR/M3yh9991M
	 mYXSiPXfrsm0g==
Subject: Re: [PATCH net-next v6 01/10] bnxt_en: Fix lockless read of
 bp->irq_tbl in bnxt_ulp_start()
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Fri, 11 Dec 2026 01:10:27 +0000
Message-ID: <179695142770.3148.2756545584266814429@kernel.org>
In-Reply-To: <20261210003552.3501459-2-michael.chan@broadcom.com>
References: <20261210003552.3501459-2-michael.chan@broadcom.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Reloading bnxt_re does not recover the new 'stay stopped' state,
  despite what the commit message says.
- [Medium] bnxt_fill_msix_vecs()
  (drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c) holds bp->irq_tbl_lock…

--

bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()

This commit adds a new bp->irq_tbl_lock mutex. It protects bp->irq_tbl and
its vector entries, and bnxt_fill_msix_vecs() takes it on the lockless
bnxt_ulp_start() path. If bp->irq_tbl is NULL, the ULP now stays stopped,
and bnxt_unregister_dev() clears BNXT_EN_FLAG_ULP_STOPPED so that a ULP
reload can recover.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> index a515c368bac01..0bdce65128897 100644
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
irq_tbl_lock is dropped as soon as the copy into edev->msix_entries is
done. bnxt_ulp_start() uses that snapshot later, in adrv->resume(), while
holding only auxdev_lock and en_dev_lock. None of the runtime irq_tbl
writers take either of those locks.

Can the vectors change between the copy and their use?

bnxt_ulp_start() runs without rtnl or netdev_lock from fw_reset_task,
io_resume, bnxt_resume and devlink reload. On a device without dynamic
MSI-X, a concurrent ethtool -L could do this:

bnxt_set_channels()
  bnxt_open_nic(bp, true, false)
    bnxt_reserve_rings(bp, true)
      bnxt_ulp_irq_stop()     /* bnxt_re_stop_irq() returns, rdev NULL */
      bnxt_clear_int_mode()   /* pci_free_irq_vectors() */
      bnxt_init_int_mode()    /* new vectors, or irq_tbl left NULL */
      bnxt_ulp_irq_restart()  /* bnxt_re_start_irq() returns, rdev NULL */

The temporary ent array in bnxt_ulp_irq_restart() never updates
edev->msix_entries. Meanwhile the resume side does this:

adrv->resume()
  bnxt_re_resume()
    bnxt_re_add_device(BNXT_RE_POST_RECOVERY_INIT)
      bnxt_re_update_en_info_rdev()   /* waits on rtnl_lock */
      bnxt_re_dev_init()
        memcpy(rdev->nqr->msix_entries, rdev->en_dev->msix_entries,
               sizeof(struct bnxt_msix_entry) * rdev->nqr->num_msix);

bnxt_re would then request IRQs on vector numbers that may already have
been freed or reallocated. And if irq_tbl is non-NULL during the copy but
cleared right after it, the ULP resumes with freed vectors. That is the
case the new stay-stopped logic is meant to prevent.

Does the protection need to extend past the copy until the ULP has
consumed the vectors? Alternatively, should the writers exclude a ULP
resume that is in progress?

>  
>  int bnxt_get_ulp_msix_num(struct bnxt *bp)

[ ... ]

> @@ -204,6 +211,7 @@ void bnxt_unregister_dev(struct bnxt_en_dev *edev)
>  	netdev_lock(dev);
>  	mutex_lock(&edev->en_dev_lock);
>  	edev->ulp_tbl->msix_requested = 0;
> +	edev->flags &= ~BNXT_EN_FLAG_ULP_STOPPED;
>  
>  	if (ulp->max_async_event_id)
>  		bnxt_hwrm_func_drv_rgtr(bp, NULL, 0, true);
> @@ -334,9 +342,12 @@ void bnxt_ulp_start(struct bnxt *bp)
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
> +			continue;
> +		}

[Severity: High]
The commit message says:

    For now, this condition can only be recovered by reloading the ULP
    driver once vectors become available again.  Clear
    BNXT_EN_FLAG_ULP_STOPPED in bnxt_unregister_dev() to allow ULP to
    recover during reload.

Does a bnxt_re reload actually reach bnxt_unregister_dev() from this
state?

By the time bnxt_ulp_start() runs, bnxt_ulp_stop() has already called
bnxt_re_suspend(). That tears down with PRE_RECOVERY_REMOVE and clears
en_info->rdev:

drivers/infiniband/hw/bnxt_re/main.c:bnxt_re_suspend() {
    ...
	bnxt_re_remove_device(rdev, BNXT_RE_PRE_RECOVERY_REMOVE, adev);
	bnxt_re_update_en_info_rdev(NULL, en_info, adev);
    ...
}

bnxt_unregister_dev() is only called on the complete remove path:

drivers/infiniband/hw/bnxt_re/main.c:bnxt_re_dev_uninit() {
    ...
	if (op_type == BNXT_RE_COMPLETE_REMOVE) {
		if (test_and_clear_bit(BNXT_RE_FLAG_NETDEV_REGISTERED, &rdev->flags))
			bnxt_unregister_dev(rdev->en_dev);
	}
}

On rmmod or unbind, bnxt_re_remove() skips that path because rdev is
NULL:

drivers/infiniband/hw/bnxt_re/main.c:bnxt_re_remove() {
    ...
	rdev = en_info->rdev;

	if (rdev)
		bnxt_re_remove_device(rdev, BNXT_RE_COMPLETE_REMOVE, adev);
	kfree(en_info);
    ...
}

So the new flag clear in bnxt_unregister_dev() does not seem to run in
the state it is meant to fix.

After rmmod, ulp->ulp_ops still points at bnxt_re_ulp_ops inside the
unloaded module, and bnxt_ulp_registered() still returns true. Could the
next firmware async event then fault here?

drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c:bnxt_ulp_async_events() {
    ...
	ops = rcu_dereference(ulp->ulp_ops);
	if (!ops || !ops->ulp_async_notifier)
		goto exit_unlock_rcu;
    ...
}

bnxt_ulp_irq_stop() and bnxt_ulp_irq_restart(), called from
bnxt_reserve_rings(), would also call through the stale ops.

If bnxt_re is loaded again instead, bnxt_register_dev() installs new ops
but BNXT_EN_FLAG_ULP_STOPPED is still set. The next bnxt_ulp_stop()
would skip suspend. The next bnxt_ulp_start() would then call
bnxt_re_resume()->bnxt_re_add_device(BNXT_RE_POST_RECOVERY_INIT) on an
RDMA device that is already fully initialized. Is that intended?

Nothing is logged on this new early-continue path either, so the RDMA
device stays suspended without any message.

>  
>  		adev = &aux_priv->aux_dev;
>  		if (adev->dev.driver) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210003552.3501459-1-michael.chan%40broadcom.com
