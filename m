Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798923021;
	b=eTi+pgCSfvRillI2/49wncdcPGXcwx8YhoILvG5eF8JZbToOPGcZ/RW3yl9C5dj84JSt
	 A/GW6RdbsNb6iVg3hFegB3THuh4clsxWWPQf0VBmCyU1bbb2JOF/SrvT0QUIfZFPqpBpC
	 4j93tltKbUn/kW1QaP6PoM7WWoaKsuXwdKuwfanB6eGKXCIsHvAQhhcliD0zhCFyjIHoq
	 tdHaMuE0T7rwO6R7qPcjVXnVFp44EFC7XVRgcn+5PM/+xCt/gJhvHBHNY8kIKHUXy2mNr
	 3sHrOEtpJhaXkiJlIUYDARPaG8DcXVXPdCF2Rr6HOEOvcwLL+4MtQZ34t6gp0UEUJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798923021;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LTpQCUBJlCzjWRadenLXRR2oyTShpfEA0xcmgNTpS9I=;
	b=2H0+hCWCRRHVMjbO3WqSbVoHXNRKbYDDmjXeX5NbwcyBzFj+cyiD0fTfMo1yV38A3/Mv
	 EDNvKMsfZO1HYJNTF7GTy5WlLETzt9AvltUFEdEJhZn4OPTR6ZHxITTPXmJwus4XWTHWm
	 4DTgTo7uGNdu1claZq0zltRP3hFd6p7Ta6/34vBSCUal473YnhjNu7z58VvsRMTMPujc6
	 xfNmqX1IiwuCTgZuP+Q/FPTQyh45MMYjP9PFHdEXoFxCeUvzWQ9G/PE3eItyt4+N39Gzo
	 bXB6bNdcOJEnt6KXAk7PYfAeuhVxJpoqnMRrQX5QRtnCwPbbsPXKKRgVug9yoonAa/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZceeAPyl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFA4606A31F;
	Sat,  2 Jan 2027 20:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZceeAPyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D12D1F000C4;
	Sat,  2 Jan 2027 20:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798923021;
	bh=LTpQCUBJlCzjWRadenLXRR2oyTShpfEA0xcmgNTpS9I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZceeAPylGkdU3vfHtwqm5Qd9i1bMfD6+UVpQGaJ3pN7+KcLxB3WlMU+1H1YuvNqqc
	 1bo15f6VWvaNgfzeQ5oI1mDwcrjru/KcGu1+ghsHj9ckAQW5w5Mv8zD6Ov7hXgqOIh
	 C668padUA2n6VqeooGJrEXteV5rw8Vn1FyAiB+fwy94EEv+s5WUp7p1rkKIpTP92o6
	 6kBuUpLWfKux4SmkpW4QJbPRRV3I1r84Uhv9pTNEMyAe3UhkSfrf50Ce0cpsVyOG8v
	 ntTQ2/FI43050hiR/W3DBleFeLnDcgLxo8hfxxcRsGyfPLP6MBRXLn3oynn5y4oR5/
	 CJ1cDutd9mFCQ==
Subject: Re: [PATCH net] bnxt_en: avoid en_dev_lock and bnxt_re_mutex deadlock
 in ULP stop/start
From: netdev-bot+sashiko@kernel.org
To: wang-p23@mails.tsinghua.edu.cn
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kalesh-anakkur.purayil@broadcom.com,
 selvin.xavier@broadcom.com, vikas.gupta@broadcom.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 20:50:20 +0000
Message-ID: <179892302018.2435140.7601719531528083658@kernel.org>
In-Reply-To: <20261229203229.96133-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261229203229.96133-1-wang-p23@mails.tsinghua.edu.cn>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 1 · High: 1 (5) · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] bnxt_ulp_start() now drops edev->en_dev_lock before calling
  adrv->resume(), so the bnxt_re_resume() failure path runs to…
- [High] bnxt_ulp_stop() and bnxt_ulp_start() now take
  device_lock(&adev->dev) before checking whether the ULP is registered.
- [Low] The commit message describes only an AB-BA deadlock that needs a
  race with bnxt_re probe or removal.
- [Low] The comment on en_dev_lock in struct bnxt_en_dev
  (include/linux/bnxt/ulp.h) still says "serialize ulp operations".

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a failed RoCE
  resume is recorded as a running ULP, and the next stop can oops.
- [High] This problem wasn't introduced by this patch, but if bnxt_re is
  unbound or unloaded between bnxt_ulp_stop() and bnxt_ulp_start(), its…
- [High] This problem wasn't introduced by this patch, but
  bnxt_re_suspend() tears down and frees rdev with…
- [High] This problem wasn't introduced by this patch, but for a
  registered ULP bnxt_sp_task() calls adrv->suspend() and adrv->resume()…
- [High] This problem wasn't introduced by this patch, but RDMA resume is
  not serialized against the L2 IRQ callbacks.

--

bnxt_en: avoid en_dev_lock and bnxt_re_mutex deadlock in ULP stop/start

This commit changes bnxt_ulp_stop() and bnxt_ulp_start() to release
edev->en_dev_lock before calling the auxiliary driver's suspend and resume
callbacks. It takes device_lock(&adev->dev) under bp->auxdev_lock instead, to
avoid a lock order inversion against bnxt_re_mutex and to keep
adev->dev.driver stable.

> Holding edev->en_dev_lock while calling adrv->suspend() or
> adrv->resume() inverts edev->en_dev_lock against bnxt_re_mutex (and
> rtnl_lock / netdev_lock), causing an AB-BA deadlock when firmware reset,
> PM suspend/resume, or devlink reload races with bnxt_re probe or
> removal.

[Severity: Low]
This isn't a runtime problem, but could the commit message also describe the
single-threaded self-deadlock that this patch removes?

The old bnxt_ulp_start() held en_dev_lock across adrv->resume(). If
bnxt_re_dev_init() in drivers/infiniband/hw/bnxt_re/main.c failed for
BNXT_RE_POST_RECOVERY_INIT, the same task took the mutex again:

bnxt_ulp_start()
  mutex_lock(&edev->en_dev_lock)
  bnxt_re_resume()
    bnxt_re_add_device()
      bnxt_re_dev_init()                  <- fails
        bnxt_unregister_dev()
          mutex_lock(&edev->en_dev_lock)  <- same mutex

No race with probe or removal is needed for that. The patch also changes what
happens after a failed resume, because that path now runs to completion.

The message says bnxt_ulp_start() was exercised "with a mock auxiliary resume
callback". Was the real bnxt_re_resume() failure path tested?

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> index 735dafbd4a0c5..cefbca06264c1 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> @@ -294,30 +294,35 @@ void bnxt_ulp_stop(struct bnxt *bp)

[ ... ]

> +
> +		adev = &aux_priv->aux_dev;
> +		device_lock(&adev->dev);
> +		mutex_lock(&edev->en_dev_lock);
>  		if (!bnxt_ulp_registered(edev) ||
>  		    (edev->flags & BNXT_EN_FLAG_ULP_STOPPED)) {

[Severity: High]
Can taking device_lock() here, before the registered check, create a three-way
deadlock with bnxt_re probe and interface close?

bnxt_sp_task() in bnxt.c reaches bnxt_ulp_stop() and bnxt_ulp_start() with
BNXT_STATE_IN_SP_TASK still set, through bnxt_ulp_restart(), bnxt_fw_reset()
and bnxt_fw_exception():

bnxt_re probe
  holds device_lock(adev) and bnxt_re_mutex
  waits for rtnl_lock() in bnxt_re_update_en_info_rdev(),
  or for netdev_lock() in bnxt_register_dev()

ip link set down
  holds rtnl and the netdev instance lock
  __bnxt_close_nic()
    while (bnxt_drv_busy(bp))
            msleep(20);
  waits for BNXT_STATE_IN_SP_TASK to clear

bnxt_sp_task()
  BNXT_STATE_IN_SP_TASK is set
  bnxt_ulp_stop()
    waits for device_lock(adev)

In the old code, bnxt_ulp_stop() took only en_dev_lock, which a probe waiting
at either of those points does not hold yet. It then saw an unregistered ULP
and skipped the device.

A similar cycle exists with bnxt_re_remove() waiting for netdev_lock() in
bnxt_unregister_dev(). That one also hung before this patch, through
bnxt_re_mutex, and still does.

Lockdep would not report either case, since one edge is an msleep() poll on a
state bit.

bnxt_lock_sp() and bnxt_rtnl_lock_sp() clear BNXT_STATE_IN_SP_TASK before
blocking on the netdev locks for this reason. Should the bit also be cleared
around the ULP stop/start calls made from bnxt_sp_task()?

[ ... ]

>  		edev->flags |= BNXT_EN_FLAG_ULP_STOPPED;
> +		edev->en_state = bp->state;
> +		mutex_unlock(&edev->en_dev_lock);

[Severity: Low]
This isn't a bug, but should the comment on en_dev_lock in struct bnxt_en_dev
be updated now that the lock is dropped before the callbacks?

include/linux/bnxt/ulp.h still has:

					/* serialize ulp operations */
	struct mutex			en_dev_lock;

After this patch, suspend and resume are serialized by device_lock(&adev->dev)
under bp->auxdev_lock. en_dev_lock covers only the edev state (flags,
en_state, msix_entries, registration) and the fwctl RPC path.

Could the comment say that, note that the lock must not be held across
auxiliary driver callbacks, and record the lock order from the commit message?

>  
> -		adev = &aux_priv->aux_dev;
>  		if (adev->dev.driver) {
>  			const struct auxiliary_driver *adrv;
>  			pm_message_t pm = {};
>  
>  			adrv = to_auxiliary_drv(adev->dev.driver);
> -			edev->en_state = bp->state;
>  			adrv->suspend(adev, pm);

[Severity: High]
This is a pre-existing issue, but can this callback deadlock with ip link set
down when it is called from bnxt_sp_task()?

For a registered ULP, bnxt_re_suspend() and bnxt_re_resume() both take
rtnl_lock() in bnxt_re_update_en_info_rdev(), and BNXT_STATE_IN_SP_TASK is
still set at that point:

bnxt_sp_task()
  set_bit(BNXT_STATE_IN_SP_TASK, &bp->state)
  bnxt_ulp_restart() or bnxt_fw_reset()
    bnxt_ulp_stop()
      bnxt_re_suspend()
        rtnl_lock()                <- waits for the closing task

ip link set down, holding rtnl
  __bnxt_close_nic()
    while (bnxt_drv_busy(bp))      <- waits for BNXT_STATE_IN_SP_TASK
            msleep(20);

No bnxt_re probe or removal is needed. bnxt_fw_reset() calls bnxt_ulp_stop()
before bnxt_rtnl_lock_sp() or bnxt_lock_sp() clears the bit.

Would clearing BNXT_STATE_IN_SP_TASK around the ULP stop/start calls in
bnxt_sp_task() context fix both this and the device_lock() case above?

[Severity: High]
This is a pre-existing issue, but can L2 IRQ callbacks use a freed rdev while
this suspend callback is running?

bnxt_re_suspend() in drivers/infiniband/hw/bnxt_re/main.c frees rdev before
it clears the published pointer:

	bnxt_re_remove_device(rdev, BNXT_RE_PRE_RECOVERY_REMOVE, adev);
	bnxt_re_update_en_info_rdev(NULL, en_info, adev);

The second call can block in rtnl_lock() behind an L2 task that holds rtnl and
the netdev lock. The ULP is still registered at this point, so that task can
call bnxt_ulp_irq_stop() or bnxt_ulp_irq_restart().

bnxt_re_stop_irq() or bnxt_re_start_irq() then sees a non-NULL en_info->rdev
and reads rdev->nqr->num_msix. rdev->nqr is already NULL by then, and rdev
itself may have been freed.

Could en_info->rdev be cleared before the teardown starts?

Relatedly, ulp->async_events_bmap points at rdev->event_bitmap and is not
reset on suspend. Can bnxt_ulp_async_events() read it after rdev is freed?

>  		}
> -		mutex_unlock(&edev->en_dev_lock);
> +		device_unlock(&adev->dev);
>  	}
>  	mutex_unlock(&bp->auxdev_lock);
>  }
> @@ -337,33 +342,49 @@ void bnxt_ulp_start(struct bnxt *bp)

[ ... ]

> -		adev = &aux_priv->aux_dev;
> +		edev->en_state = bp->state;
> +		mutex_unlock(&edev->en_dev_lock);
> +
>  		if (adev->dev.driver) {

[Severity: High]
This is a pre-existing issue, but what happens to the ULP registration if
bnxt_re is unbound or unloaded between bnxt_ulp_stop() and bnxt_ulp_start()?

bnxt_re_suspend() leaves ulp_ops registered and sets en_info->rdev to NULL.
bnxt_re_remove() then skips the only route to bnxt_unregister_dev():

	rdev = en_info->rdev;

	if (rdev)
		bnxt_re_remove_device(rdev, BNXT_RE_COMPLETE_REMOVE, adev);
	kfree(en_info);

ulp->ulp_ops and msix_requested stay set, so later calls to
bnxt_ulp_irq_stop() or bnxt_ulp_irq_restart() still call into bnxt_re, for
example from bnxt_io_slot_reset() or bnxt_reserve_rings().

After an unbind, auxiliary_get_drvdata() returns NULL, and bnxt_re_stop_irq()
and bnxt_re_start_irq() dereference it when loading en_info->rdev. After
rmmod, the ops table itself is in unloaded module memory.

bnxt_ulp_start() doesn't repair this. It finds no bound driver here, skips
resume and clears BNXT_EN_FLAG_ULP_STOPPED. The new device_lock() covers each
stop or start call, but not an unbind between them.

Should bnxt_re_remove() unregister from the L2 driver even when rdev is NULL?

>  			const struct auxiliary_driver *adrv;
>  
>  			adrv = to_auxiliary_drv(adev->dev.driver);
> -			edev->en_state = bp->state;
>  			adrv->resume(adev);

[Severity: Critical]
Can a failed resume now leave en_info->rdev pointing at a freed struct
bnxt_re_dev?

Previously, a bnxt_re_dev_init() failure here hung on en_dev_lock inside
bnxt_unregister_dev(). With the lock dropped before adrv->resume(), the
failure path runs to completion in
drivers/infiniband/hw/bnxt_re/main.c:bnxt_re_add_device():

	bnxt_re_update_en_info_rdev(rdev, en_info, adev);

	rc = bnxt_re_dev_init(rdev, op_type);
	if (rc)
		goto re_dev_dealloc;
	...
re_dev_uninit:
	bnxt_re_update_en_info_rdev(NULL, en_info, adev);
	bnxt_re_dev_uninit(rdev, BNXT_RE_COMPLETE_REMOVE);
re_dev_dealloc:
	ib_dealloc_device(&rdev->ibdev);

Only the re_dev_uninit label clears en_info->rdev, so the jump to
re_dev_dealloc frees rdev and leaves the pointer in place. A firmware command
failure, a request_irq failure or fewer than two MSI-X vectors during
recovery would trigger this.

bnxt_re_resume() ignores the error and uses the stale pointer right away:

	bnxt_re_add_device(adev, BNXT_RE_POST_RECOVERY_INIT);
	rdev = en_info->rdev;
	ibdev_info(&rdev->ibdev, "Device resume completed");

The driver stays bound, so a later unbind, rmmod or auxiliary_device_delete()
enters bnxt_re_remove(), sees a non-NULL en_info->rdev and runs
bnxt_re_remove_device() on the freed object. That includes a second
ib_dealloc_device(). bnxt_re_shutdown() has the same exposure.

Should en_info->rdev be cleared when bnxt_re_dev_init() fails, and should
bnxt_re_resume() check the result, either before or together with this patch?

[Severity: High]
This is a pre-existing issue, but can L2 IRQ callbacks run against a partially
initialized rdev during this resume call?

bnxt_re_add_device() publishes rdev under rtnl and drops rtnl before
rdev->nqr is allocated:

	bnxt_re_update_en_info_rdev(rdev, en_info, adev);

	rc = bnxt_re_dev_init(rdev, op_type);
		-> bnxt_re_alloc_nqr_mem(rdev)

The ULP registration survives suspend, so an L2 path such as
bnxt_reserve_rings() can call bnxt_ulp_irq_stop() or bnxt_ulp_irq_restart() in
between. bnxt_re_stop_irq() and bnxt_re_start_irq() accept the non-NULL rdev
and dereference rdev->nqr while it is still NULL.

Neither dispatcher checks BNXT_EN_FLAG_ULP_STOPPED or takes the auxiliary
device lock, so the new device_lock() doesn't close this window.

>  		}
> -clear_flag_continue:
> +
> +		mutex_lock(&edev->en_dev_lock);
>  		edev->flags &= ~BNXT_EN_FLAG_ULP_STOPPED;

[Severity: High]
This isn't a bug introduced by this patch, but should
BNXT_EN_FLAG_ULP_STOPPED be cleared when adrv->resume() has failed?

bnxt_re_resume() discards the bnxt_re_add_device() error and always returns 0,
and bnxt_ulp_start() ignores the return value anyway.

If ib_alloc_device() fails in bnxt_re_dev_add(), bnxt_re_add_device() returns
-ENOMEM with ulp_ops still registered and en_info->rdev still NULL from the
earlier suspend. The ULP is then marked as running.

The next bnxt_ulp_stop() passes both the registered and not-stopped checks and
calls bnxt_re_suspend(), which dereferences the NULL rdev:

	if (test_bit(BNXT_STATE_FW_FATAL_COND, &rdev->en_dev->en_state)) {

That oops happens with bp->auxdev_lock, the auxiliary device lock and
bnxt_re_mutex held. Further bnxt_ulp_start() calls also skip resume, so
recovery is never retried.

Could bnxt_re_resume() propagate the error, bnxt_ulp_start() leave the flag
set on failure, and bnxt_re_suspend() handle a NULL rdev?

>  		mutex_unlock(&edev->en_dev_lock);
> +		device_unlock(&adev->dev);
>  	}
>  	mutex_unlock(&bp->auxdev_lock);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229203229.96133-1-wang-p23%40mails.tsinghua.edu.cn
