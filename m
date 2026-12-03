Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291154;
	b=cGJdkwXV2nEW81ovyrfOM2DySOQLzaNcpzYVxCtXOw+65wsGdGPtQEQNxJ10kifhNuNF
	 2+XSb8lm6D0UNOTIuWqvh9Bf4YiTAZ685r2nnf+oX8nEktqIGaYRaZa4oprs2lpeqA82t
	 Y/D/bAJEKRd1oUXMTdMGcXNPwItQ8PcJK23o7g/RL1XXYp3OHsw6bI2fNLfcjS/3fkttm
	 ZzKRNUpyYMMo/53Bkd6VSst0OTHBBQVaWif0s7BL7HygwBDL23jB1bNJPS6NXux/EBDfu
	 ALXJd86Whvx/pu7TRguoXJ2C17aa5cabVrqQEyGHi7Wq+NCLpblfT4Muzw2snKucYLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
	b=Uf5N/r93joABf95zkGhKEEUKLN7shjf2BNnlOOglDobMzPEUf7zXsudIfNNhRsdLsQ1r
	 g5VYy/eDzy6sSj0SBy6Hu+nUqV7e0j1JWXipxLLJRL3tyk+QLdEgBXlmeGJI3J4mKVlL1
	 KrWCTdmgAFyFj/bauWSxLPrADHZW11lsoD5ahuxubVS29HIzg2tgiKBb5ti8Enko6Jv0M
	 fm6R1T1cjogMAnVPsHTWumQYHQs6CgG6OjAt07yqw4D7ztSjFVkHvM8EHxiqH5fEdj0HI
	 nf3ZvdUhHGDHdxDgTmnErljACEWtIbR2lAZ9i4sEIfIU2xqVRipXG1Wi1xA1k5V2hkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBBMrGQT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1626606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1626606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBBMrGQT
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c48582654so153605861cf.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 01:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291153; cv=none;
        d=google.com; s=arc-20260327;
        b=fIbfj38v4vY779zLnktBloVLRG/pLfIGumk8P4Qd5K2OCsW0iN5uRG2W+ltsL9PZR+
         HbFqne8cGoWr1IbmixQOYoWvLbyeHOzP4dsEFQzLfchgNk5LcCy0QPIS2/Qx+qMD73ML
         xqmckiz40zQaXRJjk7WHaOwXesRHK6VF8byQmf9FaNBfn/tP50R8Osi9HcHG885itbvv
         g/CIbBITu6b33o10rtDCpUF2rI7Ct9wO+rLeoMVO+jEIaK0z7nqTFFSbUO0xMq3V1B40
         k9ev6UzjspLtRigl6eNu6bZWkVI57fxO3FQu8VHdUbJPFleV+Od8cTIcJIR+l24QwIDn
         uqog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        fh=fsoZTWfYrnLt8zQb7DLLraizEjGtgnwQKLzz85M6SJc=;
        b=c+ZhwYnoj9b831tBW8B2Ec58IkQ5vQhCJemEMt/qOmnW/oF4ogJLjH+VBsog31m680
         CTbKTX5ftjNX8ElEG4SlVNXlYwBclkSDRLpgidTQRYRmPnd2Lh3pbFYsHbD+31B6dtgA
         pXROB+u9J1ZvSmhXfpQBrXNJAct/FPgxeSDZ0Cuwi7jwFo6GLHrLyzyGyUcwmsNZQZEW
         4nuO4lWcBOuIEgHgfyzKI2ELTFcD7AeSfiVk7GmHXIxcHNWq+FnlzPuftEnm+QEBGrwh
         cLnDdyr4n5A/Y1QuoHXIDYm0nss8OIg+Sh1uImkMAHXc4mQQzqt/a5aw2WK7qhXNwEcw
         QUWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291153; x=1796895953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        b=LBBMrGQTlo+H7NO1/tZ7trVIXwax9iVaDoh1dMDZmHV3x5AvVS185o1cXsThndnid0
         e//7qxrN6iL29odbz/U5ypkUuT2Zhm6RtYB0YqNq9Iebgi+R53J/Lh6AQG2rDQL8Ea9u
         hf17HuqToN6/pz0p+fU9Hez9bL3XB/V50wTvZ9t0kXCuSUKRv/6zYYRjxfT5zde0QB8y
         ok5z2APcIkcYj2ztjC0FMLWOSDs2jBrFkh1evrJAgNsqA2/AgLs7DcIBPmuo/qduLpu7
         O/Fz0wieYeTm5Ig9kHwJKCxeuhXUAb935+lmtYSFxwigmmHP3ZXeHjuGgwbb8PjZDmWc
         iCIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291153; x=1796895953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        b=vezOtrc/tqYGB74/vSBcLlyee/o/cc+HrFlg+2ZiO3pVVa4dg0Ua3tcb83BKgF5tBG
         3fLNES8xASR9kzmEjQ99mRCfOX25xuzSA01zssSYFR0YK/i/vlkTvtKR/37g/QsdU6Sf
         SABgi/9u8TvWZ92Db+ENqBdhLs6sfsgnePa/NzwM3OPCe/p7Bbd/mdQpBqQCC8jnB309
         iGn1NvGZFn8c2i8yA+MZa40isWylyyy0mehgz0IOvISeTN2OivAyCsmHrLLFQ214/Nir
         eEK546TjWrhlxrG7dhSO8JBYwHkLCP0F4VzpvuRfY7XVyzUrsCOBhIeUkGv+3p8Bj0/U
         K6mA==
X-Forwarded-Encrypted: i=1; AL+hErHNkbBynpVmhE6Q0Xpc9R0He+0QChtsK9sjb3OckMwK10ndVr7Kw9LAp2Tach1s6klooCVQqjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y4B8xqmgfKYubJFV2VFaYK5CLUkAf++5eBP+SwPOmi3/Kx4jC
	CNU1JuKOIKAxPO1mZmZnfGmECDXvaVvc6JMbiMXpTPB2kiQWsHhHtxJkLgRa9vJQBYzvGtyN6t4
	nxCuKeW8zdLLmGXvwUSc/Gxjx2ZZJJWM=
X-Gm-Gg: AZFdTZc9/W8Wc/vN6aau+XzOJ/SJR8NI4uYq3kvADCS/yQFBNIzLQP9hctefKGDihgV
	dmJMI0ODycxI+tRy0i8vW7MjKDENe2VKWThzqnRGCar7z/E5CoyUligsvB1OfGLhtMzOn+z7tGX
	pxbWRN2OM5gt6IR6nrO+KCAOnXyOaTLVvPvJf14p/+aMNbtnMnBhLVbnX0JSBiI7s9IygMKrntX
	OJKbcWRk0uvaL0wnSXHDbeQZb5QYuLhQYwN+Y2ot81Z7lEilHQKQ83hG8DzwJnRN5yR54/UtWhz
	vdSYgtvAGD0rDOnCejuMxKSOYbwWvT3DDLbMMCyGWPtl+kVP9SdNT+JOQy9+Jc8Mi9topsxLG6n
	wLT/mLXdiDxQcybadk5LooSKbkocep/qB/4qyjzsFhriXUNcKtFldtDZtAg==
X-Received: by 2002:a05:622a:410b:b0:535:157b:ea22 with SMTP id
 d75a77b69052e-55d76ac5e33mr745111681cf.40.1796291152805; Thu, 03 Dec 2026
 01:45:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201091256.3000677-1-zxyan0222@gmail.com> <179628935561.3146.10251855086500360375@kernel.org>
In-Reply-To: <179628935561.3146.10251855086500360375@kernel.org>
From: zhu xin <zxyan0222@gmail.com>
Date: Thu, 3 Dec 2026 17:45:41 +0800
X-Gm-Features: Aa3M54r8u6G-kQmkJtVfDzoOQpZ9jA1LCTsE387cNtID0tL8LCiHG8UbWAWeN5A
Message-ID: <CAP7veT+axfduatj=4VHHNeeGbB=iJ+CL1i4fnJ0UTpkgWPt4KA@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch, Jose.Abreu@synopsys.com, mcoquelin.stm32@gmail.com, 
	alexandre.torgue@foss.st.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 3, 2026 at 5:15=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] A fatal error raised during the reset window can now be
>   consumed and its reset request silently dropped.

This is a known trade-off of removing STMMAC_DOWN.  For a persistent
fault, the next error re-asserts the status and re-queues the service
task, so the device recovers; only a single fault landing exactly in the
narrow request_irq()..clear_bit(STMMAC_SERVICE_SCHED) window would strand
the request, leaving the device down (not a panic) until a link event or
an down/up.

The alternative fixes make it worse: re-checking STMMAC_RESET_REQUESTED
and re-queuing the work (or clearing STMMAC_SERVICE_SCHED before the
reset) turns a persistent fault into back-to-back dev_close()/dev_open()
cycles that hold rtnl_lock across synchronize_net() almost continuously.
The dropped-request window above is a much smaller cost than that.

>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but it can cause a
>   hang or use-after-free on driver removal.

Since it's orthogonal to the interrupt-storm fix here, I'd rather address
it in a separate patch than fold it into this one.

Thanks,
Zxyan

>
> --
>
> net: stmmac: remove STMMAC_DOWN
>
> This patch removes the STMMAC_DOWN state bit. That bit was only ever set
> inside stmmac_reset_subtask(), around dev_close()/dev_open(). The interru=
pt
> handlers no longer return early during the reset window, and
> stmmac_xdp_xmit() and stmmac_xsk_wakeup() test STMMAC_RESETING instead.
>
> Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@un=
isoc.com/
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index a685ce4638f61..7f7be965604e0 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -337,8 +337,7 @@ static void stmmac_enable_all_queues(struct stmmac_=
priv *priv)
> >
> >  static void stmmac_service_event_schedule(struct stmmac_priv *priv)
> >  {
> > -     if (!test_bit(STMMAC_DOWN, &priv->state) &&
> > -         !test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> > +     if (!test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> >               queue_work(priv->wq, &priv->service_task);
> >  }
>
> [Severity: Medium]
> Can a reset request raised during the reset window get lost here?
>
> The commit message says stmmac_service_event_schedule() is "already
> guarded by STMMAC_SERVICE_SCHED". However, that bit stays set for the who=
le
> reset, because stmmac_service_task() clears it only after
> stmmac_reset_subtask() returns:
>
> stmmac_service_task() {
>         stmmac_reset_subtask(priv);
>         clear_bit(STMMAC_SERVICE_SCHED, &priv->state);
> }
>
> With the STMMAC_DOWN early returns gone, stmmac_interrupt(),
> stmmac_safety_interrupt() and (on GMAC4) stmmac_mac_interrupt() ->
> stmmac_dma_err_interrupt() now run normally during that window.
>
> In the dev_open() half, __stmmac_open() re-arms the safety features in
> stmmac_hw_setup(). It then calls phylink_start() and stmmac_request_irq()
> before dev_open() returns.
>
> If an uncorrectable safety error or fatal DMA error fires after the IRQs
> are requested, the handler consumes it. On XGMAC, dwxgmac3_handle_mac_err=
()
> writes the status back to clear it, and then:
>
> stmmac_safety_feat_interrupt()
>   stmmac_global_err()
>     netif_carrier_off(priv->dev);
>     set_bit(STMMAC_RESET_REQUESTED, &priv->state);
>     stmmac_service_event_schedule()
>       test_and_set_bit(STMMAC_SERVICE_SCHED) returns 1, no queue_work()
>
> stmmac_reset_subtask() already consumed STMMAC_RESET_REQUESTED with
> test_and_clear_bit() before dev_close(), and nothing checks it again
> afterwards. The hardware status has been cleared, so the IRQ doesn't fire
> again.
>
> Wouldn't this leave the MAC running after an uncorrectable fault with no
> reset pending? If phylink had already resolved link-up, carrier also stay=
s
> off. dev_watchdog() doesn't call ndo_tx_timeout while carrier is off.
> That means nothing seems to re-queue the service task until a link event
> or an admin down/up.
>
> A narrower form of this race existed before, between
> clear_bit(STMMAC_DOWN) and clear_bit(STMMAC_SERVICE_SCHED). Before this
> patch, though, the handlers did not touch latched errors during the rest
> of the reset window.
>
> Would it help to clear STMMAC_SERVICE_SCHED before calling
> stmmac_reset_subtask()? Alternatively, the service task could check
> STMMAC_RESET_REQUESTED again after clearing STMMAC_SERVICE_SCHED, and
> requeue the work if it is set.
>
> [ ... ]
>
> > @@ -7527,9 +7506,6 @@ static void stmmac_reset_subtask(struct stmmac_pr=
iv *priv)
> >  {
> >       if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
> >               return;
> > -     if (test_bit(STMMAC_DOWN, &priv->state))
> > -             return;
> > -
> >       netdev_err(priv->dev, "Reset adapter.\n");
> >
> >       rtnl_lock();
> > @@ -7537,10 +7513,8 @@ static void stmmac_reset_subtask(struct stmmac_p=
riv *priv)
> >       while (test_and_set_bit(STMMAC_RESETING, &priv->state))
> >               usleep_range(1000, 2000);
> >
> > -     set_bit(STMMAC_DOWN, &priv->state);
> >       dev_close(priv->dev);
> >       dev_open(priv->dev, NULL);
> > -     clear_bit(STMMAC_DOWN, &priv->state);
> >       clear_bit(STMMAC_RESETING, &priv->state);
> >       rtnl_unlock();
> >  }
>
> [Severity: High]
> This isn't a bug introduced by this patch, but can this dev_open() run
> on a netdev that is being unregistered?
>
> stmmac_dvr_remove() doesn't cancel priv->service_task before teardown:
>
> stmmac_dvr_remove() {
>         ...
>         unregister_netdev(ndev);
>         ...
>         phylink_destroy(priv->phylink);
>         ...
>         stmmac_mdio_unregister(ndev);
>
>         destroy_workqueue(priv->wq);
>         ...
> }
>
> stmmac_global_err() can queue the work in two ways:
>
>   - from an IRQ handler, before free_irq() runs in the unregister close
>     path
>   - from ndo_tx_timeout, just before unregister_netdev()
>
> The worker then blocks in rtnl_lock() here.
>
> Once unregister_netdev() drops RTNL in netdev_run_todo(), the worker
> continues. Its dev_close() does nothing because IFF_UP is clear, and
> dev_open() reaches __dev_open().
>
> __dev_open() only checks netif_device_present(), and unregister doesn't
> clear __LINK_STATE_PRESENT. So stmmac_open() runs: it connects the PHY,
> requests IRQs and allocates DMA rings, and dev_activate() attaches qdiscs
> that hold netdev references.
>
> Depending on timing, couldn't this make netdev_wait_allrefs_any() wait
> forever? Or could stmmac_dvr_remove() go on to phylink_destroy() and
> stmmac_mdio_unregister() while the worker is still using priv->phylink?
> destroy_workqueue() only drains the work after those calls.
>
> The STMMAC_DOWN check removed above never covered this, since the bit was
> only set inside this same function. Is a cancel_work_sync() on
> priv->service_task needed before unregister_netdev()? Some other check
> that stops the reset once the device is going away would also work.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201091256.3000677-1-zxyan0222%40gmail.com
