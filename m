Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728045;
	b=YVwlGlS79jWSqttX6E6l5WTLRMDdNInfuTmTxsKlUDsPMtq1ihdicfDvpsPrbl5E2hzz
	 Jgw+bAekpqIYkPxI94NPG6BkP1l7snTsXTUSipq7EX4WRVjnGLmSMhKPYOxJ6PKlIpNSE
	 YUUjP2egzUx40AhYcqCAAD4/uz2C6dOXUebKf0iBHxQMsEz4LsOtB4DZW4vgQjCCJS4l6
	 zetgIsoK38lmnuAaavfqdmTuDvVI/xDuifkJKwEzmlmPQPoF/DyaibSnEkN7FfhIxgO0G
	 gfU+lgfqx2V6MbAhkP/CyNgVlCZZosGSKOdoR510Rqo1dsV222Ue6nfQD3daVAW9Q7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728045;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E1YZQEvOeJdEL/zRNKgmI0a5HjNGzM16Zslg178fxnU=;
	b=rMf+toHGx7mjMNIh/w1I+0zjled42uOG4JRkUh5+YrUFQpUm0GQ+BB9e+UrV6vP+CQk7
	 H3r9NN52pePD3MXby0BPrv0cgwskGTJyGOXFiCNhgtsRnSQE0bEb3C3koM/ms3jzFPZva
	 UsTps0aOo6Y1Dx2EUcvheH4YkVJWjqrr9T/anCfNEp2yNLhOz2eaLoxhjJY9YzF+a4J6R
	 ekkj7duSBDYL+roAopYK8EIOY76X7kdl74wvUtWucqLEMkGH01VLjrbzeeP+JMdDe9+rR
	 H/w9CR65MCbpei2gfYrv56+S7gbH9GCMdKyHW8aMHvxuSQIJaAbW/hoN58eG+c4oyrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOukNA2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC03606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOukNA2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95DF1F000D9;
	Sun, 20 Dec 2026 00:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728045;
	bh=E1YZQEvOeJdEL/zRNKgmI0a5HjNGzM16Zslg178fxnU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EOukNA2Dy4A0ne/aaGb2AIAKigfvPWDvYLQVKRENT1BNEY0palB6W7f4qnGm4aBjQ
	 wc/TweYcbAWRuY11xKBwE1ENUtGMf2QX9ihewvm2RHDdVLFs7NA7DJx+F4Cp000Pk/
	 hBvqCyTXLIToztuDJZMrzPN8HcHjdjl3EkhoE9sQpV8k3I3m267UTuVb4jO+l/Y5M9
	 NbmcPT0RytBTpIGz5VMWwczXJ6zRL41X2gw+YDd6IfYTjm4PeJCd0HQL4YiHOV3v/x
	 ShcVUZnrHOiftI5M5Z5nDK27u1AL9t5UK8h85ZcMlOLrQlH8LKujjfOfupc/TfA+7j
	 /if6DJP1Cd63Q==
Subject: Re: [PATCH net-next v8 01/13] bnxt_en: Fix lockless read of
 bp->irq_tbl in bnxt_ulp_start()
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Sun, 20 Dec 2026 00:54:04 +0000
Message-ID: <179772804436.3147.13236060125174748692@kernel.org>
In-Reply-To: <20261218041645.3889945-2-michael.chan@broadcom.com>
References: <20261218041645.3889945-2-michael.chan@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In bnxt_ulp_start()
  (drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c), the patch adds a…
- [Medium] bnxt_fill_msix_vecs() (bnxt_ulp.c) holds the new
  bp->irq_tbl_lock only while it copies the vector numbers into…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch adds
  a new trigger for it.

--

bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()

This adds a new bp->irq_tbl_lock mutex that protects the bp->irq_tbl
pointer and its vector entries. The run-time writers and
bnxt_fill_msix_vecs() take it. bnxt_fill_msix_vecs() now returns -ENODEV
when bp->irq_tbl is NULL, bnxt_ulp_start() then leaves the ULP stopped,
and BNXT_EN_FLAG_ULP_STOPPED is cleared on register and unregister.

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

[ ... ]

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

irq_tbl_lock is released as soon as the vectors have been copied into
edev->msix_entries. What keeps those vector numbers valid until the ULP
actually uses them?

In bnxt_ulp_start(), the copied entries are used later by:

    adrv->resume(adev);

That call goes through bnxt_re_resume() into
bnxt_re_add_device(BNXT_RE_POST_RECOVERY_INIT), which calls request_irq()
on the copied vectors. At that point bnxt_ulp_start() holds only
auxdev_lock and en_dev_lock.

The writers hold netdev_lock. They take irq_tbl_lock only inside
bnxt_clear_int_mode(), bnxt_init_int_mode() and bnxt_change_msix(), so
the two lock sets never overlap. bnxt_fw_reset_task(), devlink reload,
bnxt_resume() and bnxt_io_resume() all call bnxt_ulp_start() without
netdev_lock. That makes this ordering possible:

CPU1 (bnxt_ulp_start(), no netdev_lock)
  bnxt_fill_msix_vecs()
    copies bp->irq_tbl[i].vector, drops irq_tbl_lock

CPU2 (bnxt_set_channels(), netdev_lock held)
  bnxt_reserve_rings(bp, true)
    bnxt_ulp_irq_stop()
    bnxt_clear_int_mode()
      pci_free_irq_vectors()

CPU1
  adrv->resume(adev)
    bnxt_re_resume()
      bnxt_re_add_device(BNXT_RE_POST_RECOVERY_INIT)
        request_irq() on the copied vectors

On CPU2, bnxt_ulp_irq_stop() may stop nothing. bnxt_re_stop_irq() reads
en_info->rdev without bnxt_re_mutex, so it can see NULL while the resume
is still running.

In this ordering, can bnxt_re request virqs that have already been freed
or reused? Can the device's MSI-X vectors be freed while bnxt_re
handlers are still attached?

The patch seems to close only the NULL pointer form of the race between
bnxt_ulp_start() and the irq_tbl writers. The race on the vector values
themselves looks like it is still there.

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

[Severity: Medium]

The commit message says:

  "If it is NULL, no vectors are available and the ULP will stay stopped
  until a FW reset or a devlink reload makes vectors available again."

Does a NULL bp->irq_tbl here always mean there are no vectors? The race
this patch fixes involves writers that clear the table and then rebuild
it under netdev_lock. One example is bnxt_reserve_rings(bp, true) on a
device without dynamic MSI-X:

    bnxt_ulp_irq_stop(bp);
    bnxt_clear_int_mode(bp);
    irq_cleared = true;
    ...
    rc = __bnxt_reserve_rings(bp, irq_re_init);
    if (irq_cleared) {
        if (!rc)
            rc = bnxt_init_int_mode(bp);
        bnxt_ulp_irq_restart(bp, rc);

bp->irq_tbl stays NULL across the firmware round trips in
__bnxt_reserve_rings(). This path is reachable from ethtool -L on a down
interface through bnxt_set_channels().

bnxt_ulp_start() can run in that window from bnxt_fw_reset_task() (after
netdev_unlock() and rtnl_unlock()), devlink reload, bnxt_resume() or
bnxt_io_resume(). If it does, it takes this continue. That leaves
BNXT_EN_FLAG_ULP_STOPPED set, bnxt_re suspended and en_info->rdev NULL.

The writer then rebuilds the table and calls bnxt_ulp_irq_restart().
That ends in bnxt_re_start_irq(), which returns early:

    rdev = en_info->rdev;
    if (!rdev)
        return;

So the ULP is never resumed. bnxt_ulp_start() only runs again on another
FW reset, PM/AER resume, devlink reload or BNXT_RESTART_ULP_SP_EVENT.

Can this leave RoCE silently down even though the IRQ re-init succeeded?

[Severity: High]

This is a pre-existing issue and was not introduced by this patch, but
the new stay-stopped path adds another way to reach it.

When the RDMA ULP is left suspended, bnxt_re_suspend() has already run
bnxt_re_remove_device(BNXT_RE_PRE_RECOVERY_REMOVE) and set
en_info->rdev to NULL. In that state bnxt_re_remove() does:

drivers/infiniband/hw/bnxt_re/main.c:bnxt_re_remove() {
    ...
	rdev = en_info->rdev;

	if (rdev)
		bnxt_re_remove_device(rdev, BNXT_RE_COMPLETE_REMOVE, adev);
	kfree(en_info);
    ...
}

bnxt_unregister_dev() is only reached from bnxt_re_dev_uninit() for
BNXT_RE_COMPLETE_REMOVE, so it is skipped here.

After rmmod bnxt_re, would edev->ulp_tbl->ulp_ops still point at
bnxt_re_ulp_ops in the unloaded module? Would ulp->handle still point at
an adev whose en_info has been freed?

If so, bnxt_ulp_registered() keeps returning true. Later calls would
then jump into freed module text and dereference the freed en_info. The
calls include bnxt_reserve_rings()->bnxt_ulp_irq_stop()->
ops->ulp_irq_stop(), bnxt_ulp_irq_restart() and bnxt_ulp_async_events().

Separately, bnxt_re_shutdown() has no NULL check:

drivers/infiniband/hw/bnxt_re/main.c:bnxt_re_shutdown() {
    ...
	rdev = en_info->rdev;
	ib_unregister_device(&rdev->ibdev);
	bnxt_re_dev_uninit(rdev, BNXT_RE_COMPLETE_REMOVE);
}

Would a reboot while the ULP is stopped dereference a NULL rdev here?

Before this patch, the same state could already be reached through
failed recovery. Examples are the ulp_start: if (!rc) path in
bnxt_fw_reset_task(), or a failure in bnxt_resume(), bnxt_io_resume() or
devlink reload. The new continue in bnxt_ulp_start() adds a race-driven
way into it.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218041645.3889945-1-michael.chan%40broadcom.com
