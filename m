Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519543;
	b=w2teYAhUyW5WGRF/i6OCLrcRj5nhroYIxXD14yM6euDZOf5IjAsMYGc9h1EKw1sJHitK
	 mFQAyD1C1MU5UeTj7LEaW0l0/L3aCVxHe9Sag/nmhqhBYkex0ENSeCYMqBPeVSh7RNWLa
	 B3k6TBc5EBAlBPlfERfoa4cE4zlqVnJ+xKRcESOcg/r5S77z/gHh4Ga2oyV+QY8NP1geY
	 yphHegbV+8w7J5Eqh1sQp5AOvgJls5X531Fk3AUPpcDAWzBL/w6OWZI9WMzzRi1qSAodb
	 GSb66ypHdWZARDVDj6f7MRsmanrFg+Vgom8OztTbZqdGrMSMFsB+LyZhg+n9tgIAWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519543;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cpEzxFsBkxuThwMw4lhr9cz/Wt+u+bJEfQdRYRja3nM=;
	b=X51RZ453RKglbHgUEZLuXwR0mq+1TfUYHV0LuLE+uX2QbUcrNZoSoM8jvB4cB2Fr05FP
	 weLFWzxyVP7io/QVy+/k28X2COYQwiwCZRJC4lTvK54Ei/Z0rXUifGl2co5XRhCY5nqkQ
	 QcwMFpmEStuzHQZjf6nL4HCMqjFpnRp8fd+Ia7iwTmOX8XSSHrok1Js50SRsmeuNrtoIP
	 5rB3/4kiPryeX3qYG/HtYPFyqwG5kYoymEHFfLW/+CNxWePpn04IDKIl/mgsi72VhHS/O
	 jXJ+YFr8I4D8tufAnteEZkpsh02alTJWFLoWNK58meTiuGNQIqUZ23o9m/PASMyOfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoeDJcXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B685606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoeDJcXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42411F00936;
	Thu, 17 Dec 2026 14:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519543;
	bh=cpEzxFsBkxuThwMw4lhr9cz/Wt+u+bJEfQdRYRja3nM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FoeDJcXrPHnj1pQLNx1kgCg97uDewfNVac0uu80ThMnK0GE+6gaz22uI5PHol6w+2
	 QFoMGlgtwtYwj076e/s0KpjBt5nHzhj7e8qAPaHvB7hZG9iRqT+x7ABsvpuajtlLy3
	 CSQVWoXwAihQDEocWrCse6EWNaE32JA/Z4kM8JQEJpdkvmRcu3SrLX6MKNtmCYKpko
	 UKdJvhYJ6SurpCGUtn8LGQnyaASa1VPE7+kwNNhSB1asQIQyjnQhcdBnREMaV+MmHh
	 E1cPe4nr9dbED22KhvwdYpRB8ci4T+qXHUbaxbPh/R9ObiMsRHkDgz8Cd6hxIBTKvN
	 w4c0SXqDNX29w==
Subject:
 Re: [PATCH net v2] net: ns83820: drain RX tasklet and refill work on stop
From: netdev-bot+sashiko@kernel.org
To: chenglingfei@foxmail.com
Cc: andrew+netdev@lunn.ch, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 yuanfuxie@stu.pku.edu.cn, netdev-bot+sashiko@kernel.org
Date: Thu, 17 Dec 2026 14:59:02 +0000
Message-ID: <179751954245.3147.11873168415120358262@kernel.org>
In-Reply-To: <tencent_FF1AD88B8EA2A839361ACF43DCF40F23A406@qq.com>
References: <tencent_FF1AD88B8EA2A839361ACF43DCF40F23A406@qq.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds tasklet_kill(&dev->rx_tasklet) after free_irq()
  in ns83820_remove_one() because the shared IRQ can schedule the…
- [Medium] net: ns83820: tasklet_kill() before reset in ns83820_stop()
  allows reschedule
- [Low] The trailer block has 'Reported-by: Yuanfu Xie' followed directly
  by 'Link:…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it affects the
  RX path that the drained tasklet runs.

--

net: ns83820: drain RX tasklet and refill work on stop

This commit adds tasklet_kill() and cancel_work_sync() to ns83820_stop().
They drain rx_tasklet and tq_refill before the RX ring is cleaned up. It
also adds tasklet_kill() after free_irq() in ns83820_remove_one(), because
the shared IRQ can still schedule the tasklet while the interface is down.

Link: https://lore.kernel.org/r/tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com

> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Link: https://lore.kernel.org/r/tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com

[Severity: Low]
Is this the right target for the Link: tag after Reported-by?

The notes below the cut give this same message-id as the "Previous
version" of this patch. So the link points at v1 of the fix, not at what
Yuanfu Xie reported.

Could it point to the original report instead, or be dropped if the
report isn't public?

> diff --git a/drivers/net/ethernet/natsemi/ns83820.c b/drivers/net/ethernet/natsemi/ns83820.c
> index cdbf82affa7be..bb80ece8ff82b 100644
> --- a/drivers/net/ethernet/natsemi/ns83820.c
> +++ b/drivers/net/ethernet/natsemi/ns83820.c
> @@ -1533,6 +1533,9 @@ static int ns83820_stop(struct net_device *ndev)
>  	dev->rx_info.up = 0;
>  	synchronize_irq(dev->pci_dev->irq);
>  
> +	tasklet_kill(&dev->rx_tasklet);
> +	cancel_work_sync(&dev->tq_refill);
> +

[Severity: Medium]
Can rx_tasklet be scheduled again after this tasklet_kill()?

ns83820_disable_interrupts() only clears IMR and IER. The receiver
keeps running and ISR keeps latching RX status until
ns83820_do_reset(dev, CR_RST) completes. Since ns83820_irq() is
registered with IRQF_SHARED, another device on the same line can still
invoke it in that window, and ns83820_do_isr() reads ISR without
checking rx_info.up:

ns83820_do_isr()
	if ((ISR_RXDESC | ISR_RXOK) & isr) {
		...
		tasklet_schedule(&dev->rx_tasklet);

The window isn't tiny either. cancel_work_sync() can sleep while
queue_refill() does its GFP_KERNEL allocations, and ns83820_do_reset()
loops on schedule().

tasklet_kill() only waits out a tasklet that is already scheduled or
running, it doesn't prevent a later tasklet_schedule(). The second
synchronize_irq() after the reset only waits for the hardirq handler,
and nothing kills rx_tasklet again before ns83820_cleanup_rx().

A late rx_action() still touches the hardware with rx_info.up == 0:

rx_action()
	writel(ihr, dev->base + IHR);
	...
	dev->IMR_cache |= ISR_RXDESC;
	writel(dev->IMR_cache, dev->base + IMR);
	...
	ns83820_rx_kick(ndev);

That would undo the IMR masking in ns83820_cleanup_rx(). And with
rx_info.up == 0, ns83820_rx_kick() takes the kick_rx() branch, which
writes RXDP and CR_RXE whenever rx_info.idle is set. ns83820_do_isr()
sets it on ISR_RXIDLE, and ns83820_setup_rx() sets it on the next open.
Could this restart RX DMA against a ring that ns83820_cleanup_rx() has
just freed, or against a half initialised ring during ns83820_open()?

Would it work to do the drain after ns83820_do_reset() and the second
synchronize_irq(), or to kill the tasklet a second time there? Or is
there something that keeps ISR from latching RX bits before the reset
that I'm missing?

[Severity: High]
This is a pre-existing issue, not one introduced by this patch, but it
sits in the RX path that rx_tasklet runs. The RX buffers are mapped with
one size and unmapped with another:

ns83820_add_rx_skb()
	buf = dma_map_single(&dev->pci_dev->dev, skb->data, REAL_RX_BUF_SIZE,
			     DMA_FROM_DEVICE);

rx_irq()
	dma_unmap_single(&dev->pci_dev->dev, bufptr, RX_BUF_SIZE,
			 DMA_FROM_DEVICE);

where:

#define REAL_RX_BUF_SIZE (RX_BUF_SIZE + 14)	/* rx/tx mac addr + type */

When the mapping is bounced through swiotlb, __swiotlb_tbl_unmap_single()
copies back only the size passed to the unmap. That leaves the last 14
bytes of a full-size 1514-byte frame uncopied. Does skb_put(skb, len)
then pass those stale heap bytes up the stack?

If the NIC has marked the checksum as verified (CHECKSUM_UNNECESSARY), the
corrupted payload would reach the socket with no error. On non-coherent
platforms the shorter unmap may also skip cache invalidation for the
tail. CONFIG_DMA_API_DEBUG should flag the size mismatch on every
received packet.

Should rx_irq() unmap with REAL_RX_BUF_SIZE so it matches the mapping?

>  	ns83820_do_reset(dev, CR_RST);
>  
>  	synchronize_irq(dev->pci_dev->irq);
> @@ -2209,6 +2212,7 @@ static void ns83820_remove_one(struct pci_dev *pci_dev)
>  
>  	unregister_netdev(ndev);
>  	free_irq(dev->pci_dev->irq, ndev);
> +	tasklet_kill(&dev->rx_tasklet);
>  	iounmap(dev->base);

[Severity: Medium]
Does the probe error path in ns83820_init_one() need the same
tasklet_kill()?

The tasklet is set up and the IRQF_SHARED handler is installed before two
later failure points, dev_alloc_name() and register_netdevice():

ns83820_init_one()
	tasklet_setup(&dev->rx_tasklet, rx_action);
	...
	err = request_irq(pci_dev->irq, ns83820_irq, IRQF_SHARED,
			  DRV_NAME, ndev);
	...
	err = dev_alloc_name(ndev, ndev->name);
	if (err < 0) {
		...
		goto out_free_irq;
	}

Both failures end up in this unwind, which never kills the tasklet:

out_cleanup:
	ns83820_disable_interrupts(dev); /* paranoia */
out_free_irq:
	rtnl_unlock();
	free_irq(pci_dev->irq, ndev);
out_disable:
	if (dev->base)
		iounmap(dev->base);
	...
out_free:
	free_netdev(ndev);

ns83820_do_isr() schedules the tasklet whenever ISR_RXDESC or ISR_RXOK is
set. It does not check whether the device is up or registered:

	if ((ISR_RXDESC | ISR_RXOK) & isr) {
		...
		tasklet_schedule(&dev->rx_tasklet);

The handler can run in this window in two ways: another device on the
shared line fires, or free_irq() calls it under CONFIG_DEBUG_SHIRQ. RX
bits may already be latched in ISR before ns83820_do_reset() runs. One
example is after kexec, since the driver has no .shutdown hook.

If probe then fails, can rx_action() run on the struct ns83820 inside the
freed netdev? It would take rx_info.lock and misc_lock and call writel()
on the unmapped dev->base.

Would adding tasklet_kill() after free_irq() at out_free_irq close this,
as it does here in ns83820_remove_one()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_FF1AD88B8EA2A839361ACF43DCF40F23A406%40qq.com
