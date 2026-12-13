Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192226;
	b=mTfm7DJEO5lUm/65Uy14QuaASPEGtqKPiE8zpBqlGGVGJanCi1gsP9U111iHgEJfg+3h
	 Yd2Hq6Cq4kRYPw+NI9l/bXpePLO2IolF0ygAOTQstXEUXtaokb9jN3NzslrmpgCEaykDO
	 I8rfxHuu0x/In/2vQJ3WeaqJsYWsNTm5RCOHe1TynLYT8OHSR70RtY5HD94o8X69iDnXc
	 uQOhnGM0cSXUDdz941b3eP3UyOjP/+LFCfYR6h0gJTV2yGkWWwQVQS4iJSmjJ0HPaGg/s
	 ffg0yeuBwgU7CGYPCPsNo72uMzneLLdSP1We82XZGrMzAhzqCrNDZHbnIge8kIIzrkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192226;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cqga4vS7RUjx67DL0t+vSQ6bKiQFRlMAOL1Ht6x91FA=;
	b=iprrPjSbABR94f8NhxUF9PNz4y7COl0ynAioyYhEZyTetu96PQH5OYQEyZy+n4YDNs9X
	 GtY7qfwyG5D9d3bMpo8bS7WD+aEirpGrGDIroG3viZT6b+cillI1ysgmE4iCDmqod5zK1
	 6XLgQifVjGfAlSdXgWdp5laXMkS4kKHHhYSRY9qaia6qcD4g4j/zT1gz1Z/YkimCksm1F
	 VsTfl2nJNZmUFh56QGlBPa5yap6zk557qGsX6LW5Dpq8F6L7AaTLWC7WQ6jBJfee9XhJ3
	 0LVcs+d/NDw3KWN0s7+FPF22MFwIsppEEQ0YopL86QgvHOF8WpdWV9HLihsElbn+3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOQ0SxdH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F3F606A33A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 20:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOQ0SxdH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704E11F01562;
	Sun, 13 Dec 2026 20:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192226;
	bh=cqga4vS7RUjx67DL0t+vSQ6bKiQFRlMAOL1Ht6x91FA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aOQ0SxdH2iQlPAYWR19uDE/Xz1zvQ168804Y6cNoeNheNGIPozCbk0y7/CekptJo/
	 SVe67WyFfVA4pvlWnOGjDU49JHkvZaKWI6Icz0vD98ZyqOy3hryixJDA+gWg8i5yzt
	 WqmTtJtwDHyTeNyAR0owDfbS4ZxBCesPqE7rLbIo5ImAi0iV8qwDr9Nn+BloORcYal
	 g4fjb9uYO+6GxN8ImGiXGxFsjJiDKZJKWVscTus9dyoc3/Urj+CHqajsd62ZccFjiR
	 tfzZM2nSHTsdlV/5GdRqdCH7r9hH/5OKJr00K+dCMz18neeoloTkMa7UEcj9TqIKIF
	 yM6jWUVZLmFIQ==
Subject:
 Re: [PATCH net 4/4] net: xilinx: axienet: Fix teardown after a failed resume
From: netdev-bot+sashiko@kernel.org
To: suraj.gupta2@amd.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 radhey.shyam.pandey@amd.com, michal.simek@amd.com, linux@armlinux.org.uk,
 linux-arm-kernel@lists.infradead.org, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, andybnac@gmail.com, git@amd.com
Date: Sun, 13 Dec 2026 20:03:45 +0000
Message-ID: <179719222501.3136.14428943729825043630@kernel.org>
In-Reply-To: <20261209174554.547951-5-suraj.gupta2@amd.com>
References: <20261209174554.547951-5-suraj.gupta2@amd.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: xilinx: axienet: TX queue stays stopped after failed resume
  recovery

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch now
  relies on it.

--

net: xilinx: axienet: Fix teardown after a failed resume

This commit makes axienet_resume() return the result of axienet_open().
When the reopen fails, it calls dev_close() before reattaching the
device. It also adds a datapath_up flag so that axienet_stop() does
nothing when open did not complete.

> diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> index d3924ff22707a..63bcbbfdec923 100644
> --- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> +++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c

[ ... ]

> @@ -3285,17 +3298,26 @@ static int axienet_suspend(struct device *dev)
>  static int axienet_resume(struct device *dev)
>  {
>  	struct net_device *ndev = dev_get_drvdata(dev);
> +	int ret;
>  
>  	if (!netif_running(ndev))
>  		return 0;
>  
>  	rtnl_lock();
> -	axienet_open(ndev);
> -	rtnl_unlock();
> -
> +	ret = axienet_open(ndev);

[Severity: High]
This isn't a bug introduced by this patch, but it sits in front of the
failed-open path that axienet_resume() now handles on purpose. On the
legacy DMA path, can the error unwind in axienet_init_legacy_dma()
deadlock against axienet_dma_err_handler() while rtnl_lock is held?

The request_irq() error unwind disables NAPI before it cancels the work.
It also never sets lp->stopping, which was set to false on entry:

xilinx_axienet_main.c:axienet_init_legacy_dma() {
    ...
err_eth_irq:
	free_irq(lp->rx_irq, ndev);
err_rx_irq:
	free_irq(lp->tx_irq, ndev);
err_tx_irq:
	napi_disable(&lp->napi_tx);
	napi_disable(&lp->napi_rx);
	cancel_work_sync(&lp->dma_err_task);
    ...
}

After tx_irq is requested, and possibly rx_irq, a DMA error status makes
axienet_tx_irq() or axienet_rx_irq() call
schedule_work(&lp->dma_err_task). Suppose the next request_irq() fails
and the worker runs after the unwind's napi_disable(&lp->napi_tx). The
worker then sees stopping as false:

xilinx_axienet_main.c:axienet_dma_err_handler() {
    ...
	if (READ_ONCE(lp->stopping))
		return;

	napi_disable(&lp->napi_tx);
	napi_disable(&lp->napi_rx);
    ...
}

napi_disable() takes netdev_lock(), and napi_disable_locked() then loops
on usleep_range() while NAPIF_STATE_SCHED/NPSVC is set. The earlier
disable set those bits, and only napi_enable() clears them. Wouldn't the
worker spin forever while holding the netdev instance lock?

The unwind would then block in one of two places:

  - napi_disable(&lp->napi_rx), waiting for the same netdev_lock()
  - cancel_work_sync(), waiting for the stuck worker

On resume, rtnl_mutex stays held and the resume callback never returns.
The same path can also be reached from ndo_open.

axienet_stop() avoids this by calling WRITE_ONCE(lp->stopping, true) and
flush_work(&lp->dma_err_task) before its napi_disable() calls. Could the
axienet_init_legacy_dma() unwind do the same? It would set lp->stopping
and cancel or flush dma_err_task before disabling NAPI.

[ ... ]

> @@ -3285,17 +3298,26 @@ static int axienet_suspend(struct device *dev)
>  static int axienet_resume(struct device *dev)
>  {
>  	struct net_device *ndev = dev_get_drvdata(dev);
> +	int ret;
>  
>  	if (!netif_running(ndev))
>  		return 0;
>  
>  	rtnl_lock();
> -	axienet_open(ndev);
> -	rtnl_unlock();
> -
> +	ret = axienet_open(ndev);
> +	if (ret) {
> +		netdev_err(ndev, "failed to reopen device on resume: %d\n", ret);
> +		/* Drop IFF_UP before reattaching, so that the interface can be
> +		 * brought up again once whatever made open fail is resolved.
> +		 * Reattaching while still up would also let the stack transmit
> +		 * on the datapath open has already torn down.
> +		 */
> +		dev_close(ndev);
> +	}
>  	netif_device_attach(ndev);
> +	rtnl_unlock();
>  
> -	return 0;
> +	return ret;
>  }
>  
>  static DEFINE_SIMPLE_DEV_PM_OPS(axienet_pm_ops,

[Severity: High]
When axienet_open() fails here, doesn't the TX queue stay stopped for
good, even after the interface is brought back up?

axienet_suspend() calls netif_device_detach(). That clears
__LINK_STATE_PRESENT and runs netif_tx_stop_all_queues(), which sets
__QUEUE_STATE_DRV_XOFF on the TX queue.

On this error path, dev_close(ndev) clears __LINK_STATE_START before
netif_device_attach(ndev) runs. netif_device_attach() only calls
netif_tx_wake_all_queues() when netif_running() is true. With the
device already closed, it just sets the present bit and leaves
DRV_XOFF set.

When the admin later brings the interface up, __dev_open() calls
axienet_open() and dev_activate(). Neither of them clears DRV_XOFF:

  - axienet_open() never calls netif_start_queue()
  - axienet_stop() only calls netdev_reset_queue(), which clears the
    BQL __QUEUE_STATE_STACK_XOFF bit and nothing else

With DRV_XOFF set, sch_direct_xmit() never calls ndo_start_xmit. That
means no TX completions arrive to call netif_wake_queue(). Neither
axienet_netdev_ops nor axienet_netdev_dmaengine_ops has an
ndo_tx_timeout to recover. Further down/up cycles don't clear the bit
either, so TX stays wedged until the device is rebound or the system
reboots.

That defeats the stated goal of letting the interface come up again
once the cause of the failure is resolved.

Would it make sense for axienet_open() to call netif_start_queue() (or
netif_tx_start_all_queues()) once the datapath is up, paired with
netif_stop_queue() in axienet_stop()? Moving netif_device_attach()
ahead of dev_close() would also wake the queue. However, it reopens
the window this comment is trying to close, where the stack can
transmit on a datapath that open has already torn down.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209174554.547951-1-suraj.gupta2%40amd.com
