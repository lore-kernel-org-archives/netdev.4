Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147809;
	b=JcKh/PpjRILOdgBAlXFUmg/UO00MFf6dMptJqHi2VuBnlW4mtUbnBHiHGFnLYc+dRI9Y
	 FbGCzlOBsYna1mgSBA+WNRQG4Kv6gZI4cwpHlTZH12PG9w0JIWIJPtz2oLu/4VYmUUhbr
	 plxYf8JYY4IiieBZGlrii+QUVU8+DrGXjJic5dQz9civ3+FqfwvDyIrpXciHg2B5JXB7A
	 T0l8N1NJyNdxwxnrDZZUr+1PAyjTqbdPxj7OrinWxmNHwqNfrxTFm91MPdgA9ECvT32Ts
	 AVI0ICXIxxktKO1Kq3JrQdnN8z051OpY03adIDCaHRsltjfnbWf/rVvzyo6W9TIQ+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147809;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+G/K1xzRubheNpylOV1FI0ROp/LOciACq+13IqY0R4Y=;
	b=iCJidPvU7gATSb5g8X//GTCripdRQ3YTDO5Qnmeh++K51J+gXhKdxC0LeogTL2Pb+P5C
	 /AmkanlDhQr9TXRldCK+irlfqR7ALhsmZUSg3uIwW1QmEebZIokHGfMsUefDYYxdOa/3a
	 OxVfN7Uz0uEcXqKRMbr3Kor7NXCeigxveQS7bvKzLwFExlI4hncXpnULPKU2SRPrMWyLA
	 lERdfl2Pa4ZusDFOm9N1Nn8U7MYwUyv+0hDvU2+LJ3fF9LvKu83AGBxdDk1pYLaWxrvTh
	 KcaueWz/V9QagC5Sh8FSkPr25MdRAfadlRjKg8p25cM0TXy8BSlYRYJJpiQukbEw9OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ci0B1Alu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74ACB606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ci0B1Alu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16471F00936;
	Sun, 13 Dec 2026 07:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797147809;
	bh=+G/K1xzRubheNpylOV1FI0ROp/LOciACq+13IqY0R4Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ci0B1AluLv+SWs8L677bvodEwoUeJy3/RmzMx+2EcNwLQK78+75dUPYIlHinzdRJ2
	 KuH+5hcM+5lTHTaiqpJsAOAgYE647cB5kHQ/c1mJQamUOHnFUWVUyuOvV6EaBKnur5
	 l8teHdY2jHrErNRJY/RKaKtK6F12il3V4D95Mp7hpCdLM7AOX3wi+wTb/yhgKswy65
	 hJWRD1I/1lorspZuhEbOvz+SDZ73ayfUV1+WDjW/yKaLKIfaQu0gkQxH2LaspJ3iQN
	 CtNc5KxqwhtyKiiHzzzNzOvwqt5ymWNokd3+OesRYlNsdiEEgGGhRGlyrVimmmr1HR
	 N2oHZkg67FLqA==
Subject: Re: [PATCH net] net: atlantic: initialize poll_sync before
 registering PTP clock
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: netdev@vger.kernel.org, sukhdeeps@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com
Date: Sun, 13 Dec 2026 07:43:28 +0000
Message-ID: <179714780820.3136.11845450394663188796@kernel.org>
In-Reply-To: <20261212073457.3132142-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212073457.3132142-1-yuanfuxie@stu.pku.edu.cn>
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

Critical: 0 · High: 2 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes one instance of the race and leaves the bug
  class open.
- [High] The commit message says the new `if (aq_ptp->ptp_clock)` check
  in aq_ptp_check_sync1588() handles the case where the sync1588 work…
- [Medium] net: atlantic: aq_ptp_init() frees aq_ptp without cancelling
  poll_sync

--

net: atlantic: initialize poll_sync before registering PTP clock

This patch moves INIT_DELAYED_WORK() for aq_ptp->poll_sync ahead of
ptp_clock_register() in aq_ptp_init(). An early PTP_EXTTS_REQUEST then no
longer runs on a zeroed delayed_work. It also adds a NULL check on
aq_ptp->ptp_clock before ptp_clock_event() in aq_ptp_check_sync1588().

> diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c b/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c
> index 558ac9237f759..2af26eec4c2d8 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c
> @@ -1468,6 +1468,8 @@ int aq_ptp_init(struct aq_nic_s *aq_nic, unsigned int idx_ptp_vec)
>  	spin_lock_init(&aq_ptp->ptp_ring_lock);
>  	mutex_init(&aq_ptp->ptp_filter_lock);
>  
> +	INIT_DELAYED_WORK(&aq_ptp->poll_sync, &aq_ptp_poll_sync_work_cb);
> +
>  	aq_ptp_offset_init(aq_ptp, &mbox.info.ptp_offset);
>  	aq_ptp->ptp_info = aq_ptp_clock;
>  	aq_ptp_gpio_init(&aq_ptp->ptp_info, &mbox.info);

[Severity: Medium]
With poll_sync now initialized before ptp_clock_register(), can the
ptp_clock_register() failure path free aq_ptp while poll_sync is still
armed?

ptp_clock_register() reaches cdev_device_add() through
posix_clock_register(). cdev_add() makes /dev/ptpN usable before
device_add() runs. device_add_attrs() then creates
/sys/class/ptp/ptpN/extts_enable before dpm_sysfs_add(),
device_create_file(dev, &dev_attr_dev) and
device_create_sys_dev_entry(), and any of those can still fail. The
comment above cdev_device_add() says callers must assume the fops can
run even if it fails.

An EXTTS request in that window, through extts_enable_store() or
ioctl(PTP_EXTTS_REQUEST), gets to aq_ptp_extts_pin_configure(on=1).
That sets extts_pin_enabled and calls
schedule_delayed_work(&aq_ptp->poll_sync, ...) with a 15 ms delay.
Before this patch timer->function was still NULL at that point, so
__mod_timer() dropped the timer. With the work initialized, the timer
now really gets queued.

If device_add() then fails, ptp_clock_register() returns an ERR_PTR
without disabling any events, and aq_ptp_init() goes to err_exit:

    if (aq_ptp)
        kfree(aq_ptp->ptp_info.pin_config);
    kfree(aq_ptp);
    aq_nic->aq_ptp = NULL;

Unlike aq_ptp_free(), nothing here cancels poll_sync. 15 ms later
delayed_work_timer_fn() runs on the freed object. Then
aq_ptp_poll_sync_work_cb() reads and writes the freed aq_ptp and can
re-arm poll_sync on memory that may already be reused. With
CONFIG_DEBUG_OBJECTS_TIMERS=y this shows up as an ODEBUG free-active
warning at kfree(aq_ptp).

This needs root, an A1 adapter that reports CAPS_EX_PHY_CTRL_TS_PIN,
and a device_add() failure at the same moment, so it is unlikely. But
it is this reordering that lets the timer arm successfully in the
window.

Should err_exit call disable_delayed_work_sync(&aq_ptp->poll_sync)
before kfree(aq_ptp)? As far as I can see, every goto err_exit with a
non-NULL aq_ptp now comes after INIT_DELAYED_WORK(), so that should be
safe. The same cancel would also be needed if ptp_clock_register() were
moved to the end of aq_ptp_init(), because the fops can still run when
registration fails.

[Severity: High]

This moves INIT_DELAYED_WORK() ahead of the registration. However,
ptp_clock_register() still runs before several pieces of state that the
clock ops depend on are set up:

  - aq_ptp->ptp_clock
  - aq_nic->aq_ptp
  - ptp_clock_sel
  - AQ_HW_PTP_AVAILABLE
  - the enable_ptp() calls
  - the filter reservation
  - aq_ptp_clock_init(AQ_PTP_FIRST_INIT)

Can a PEROUT or PPS request in the same window still oops?
aq_nic->aq_ptp stays NULL until after the clock is registered:

aq_ptp_init()
    clock = ptp_clock_register(&aq_ptp->ptp_info, &aq_nic->ndev->dev);
    ...
    aq_nic->aq_ptp = aq_ptp;

and aq_ptp_hw_pin_conf() dereferences it:

    struct aq_ptp_s *aq_ptp = aq_nic->aq_ptp;
    ...
    aq_nic->aq_hw_ops->hw_gpio_pulse(aq_nic->aq_hw, pin_index,
                                     aq_ptp->ptp_clock_sel, start,

The path is ptp_ioctl(PTP_PEROUT_REQUEST or PTP_ENABLE_PPS) -> ops->enable()
-> aq_ptp_gpio_feature_enable() -> aq_ptp_perout_pin_configure() or
aq_ptp_pps_pin_configure() -> aq_ptp_hw_pin_conf().

A sysfs pin write also gets there, when it makes ptp_set_pinfunc()
disable a previous PEROUT function. Each of these needs n_per_out >= 1.
That is the case on A1 adapters whose firmware reports PTP GPIO pins.

aq_nic->aq_ptp is zero on first open, and aq_ptp_free() resets it to NULL
on close. aq_ptp_init() runs on every ndo_open and on resume, so this
window opens again each time.

Registering early has other effects too:

  - The new ptp_clock NULL check in aq_ptp_check_sync1588() is only
    needed because poll_sync can now run before aq_ptp->ptp_clock is
    assigned. It is also a plain, unannotated read.

  - aq_ptp_clock_init(AQ_PTP_FIRST_INIT) calls aq_ptp_settime() with the
    current real time. That overwrites any settime or adjtime made in
    the window.

  - An EXTTS request in the window now succeeds. It arms the PHY capture
    and starts polling before the A1 firmware enable_ptp() and before
    the time base is loaded. The commit message doesn't mention this
    change in behaviour.

Would it be cleaner to call ptp_clock_register() last in aq_ptp_init(),
after enable_ptp(), the filter reservation and aq_ptp_clock_init()? That
would replace this approach, and neither the INIT_DELAYED_WORK() move nor
the NULL check before assignment would be needed.

[ ... ]

> @@ -1660,7 +1661,9 @@ static int aq_ptp_check_sync1588(struct aq_ptp_s *aq_ptp)
>  			ptp_event.timestamp = time;
>  
>  			ptp_event.type = PTP_CLOCK_EXTTS;
> -			ptp_clock_event(aq_ptp->ptp_clock, &ptp_event);
> +			if (aq_ptp->ptp_clock)
> +				ptp_clock_event(aq_ptp->ptp_clock,
> +						&ptp_event);

[Severity: High]

The commit message says this check covers the work running "after
aq_ptp_unregister() has cleared it". Does the check actually close that
race?

Teardown in aq_nic_deinit() goes:

    aq_ptp_unregister(self);
    aq_ptp_ring_deinit(self);
    aq_ptp_ring_free(self);
    aq_ptp_free(self);

aq_nic_stop() doesn't touch poll_sync. The only synchronous cancel is
cancel_delayed_work_sync() in aq_ptp_free(), and that runs after the
clock is already gone.

In aq_ptp_unregister(), the clock is freed before the pointer is
cleared:

    if (aq_ptp->ptp_clock) {
        ptp_clock_unregister(aq_ptp->ptp_clock);
        aq_ptp->ptp_clock = NULL;
    }

ptp_clock_unregister() calls ptp_disable_all_events(), which reaches
aq_ptp_extts_pin_configure(on=0). That only sets extts_pin_enabled to
false and does not wait for a poll_sync that is already running.
ptp_clock_unregister() then drops the final reference with put_device().
With no open fd, that calls ptp_clock_release() -> kfree(ptp).

So this interleaving looks possible:

CPU0 (system_wq)
aq_ptp_poll_sync_work_cb()
  aq_ptp_check_sync1588()
    sees extts_pin_enabled == true
    if (aq_ptp->ptp_clock)     <- still non-NULL

                                 CPU1
                                 aq_ptp_unregister()
                                   ptp_clock_unregister()
                                     put_device() -> kfree(ptp)

    ptp_clock_event(aq_ptp->ptp_clock, &ptp_event);
      spin_lock_irqsave(&ptp->tsevqs_lock, flags);   <- freed

Would this be a use-after-free write on the freed struct ptp_clock, through
tsevqs_lock and the tsevqs queues?

If the work is preempted between the check and the call, the window can
get much wider. The check only helps when the work runs after the NULL
store. Both the read and the store are plain accesses, so KCSAN would
also report a data race here.

The use-after-free could already happen before this patch, but the
commit message presents this check as handling it.

Would it work better to stop the work in aq_ptp_unregister() before
calling ptp_clock_unregister()? disable_delayed_work_sync() looks better
than a cancel there. Otherwise a PTP_EXTTS_REQUEST or
aq_ptp_link_change() could re-arm the work before the chardev is gone.
With that ordering, the lockless pointer test would not be needed.

>  		}
>  
>  		aq_ptp->last_sync1588_ts = sync_ts;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212073457.3132142-1-yuanfuxie%40stu.pku.edu.cn
