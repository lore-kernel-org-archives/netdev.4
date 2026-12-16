Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403041;
	b=l2vLdHoMiu8DobxPeFKsAknrQ5F03Ao4cYoRAk0H2gVkq2duKNmrBMmlr1OaVwtzGLQL
	 VtZ43aOar9iA7DLLuLrN4M/jtbWABJ3Ymh2OIoM3svCMgZNRdIVwzZtaKB36YfwZGZc3h
	 TKhA5Qm/XScNHPdpIIoxsGDzSy2P2R6GgWRiKeH9mlbVrM7VA1VLZb7XwokhXSB3nRA0X
	 YltKL7tcKcSeJjfbeGqZPtBK3puAFp7V5E/rkj4gNfmZEMCyy/fevman2Hz+J7yIoJkSu
	 9yxgvXEQpb9jdaNRrYcraMIyPHK/QSVwLEY0nVIkni3Gu3NzOYX7vPrA02J9CM6h7gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403041;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i68aUGAIXCCJMG6jfTsYnLUIQQ8j3hq/J0v2rEWT+dg=;
	b=zXu5Ha4+S16sderzJVxiEL+6ugca7dqku9fmttRHeuPqgNwWkcttnbunutKSm5/tPlW/
	 cYKixozWwpBsAyfW7CvoOu85HMGwOjmF2RxOPhIRFffhNpoXbneg4LDz/kt6buU8o3OjY
	 VdEF6gExzbqnAEbTg0qypR3ll8S7V/U1QrPVjnQLgTMpP9FDO/EGxyHCkVhEFCRXMVkLG
	 WPG8BFIcNc2o99EJsNoWoxl5s83Nuio10kXCFiJq8UFMzmqjz897OqU6W3KknF9zSNTjN
	 huJCm35JDj7XoGlkVVT3zJOkMv5UlQi7Y34V3kW5PMqVnpNgxOUJ1Fl60/UoeFJKX6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciBQNfCI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B61C606A32C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciBQNfCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838061F00936;
	Wed, 16 Dec 2026 06:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403041;
	bh=i68aUGAIXCCJMG6jfTsYnLUIQQ8j3hq/J0v2rEWT+dg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ciBQNfCIbrBTuRX7Ot2HBdWSSYO4PHIl9YXl+99Fzd+FbwTe6XdRq6mvFiZqmsz+y
	 pU/XpF/QchT5Bmp5NFgGoSkbtmCG51qvcD9Bj/B2fhGPs6RMT1zY7I5tOEh3WauT8j
	 bCoxxoK4hirpt6CDwL55E6z2/sAxFPUVGbF7QVxsUuHV7BWPU1lUJcaAuWiqiYqRz0
	 cAN1YnrQsBr9r9U1LUYM+yZ/S3TY1G/bX6TR0BoVoU9pxz3nL2gNbzThXNVyo0mQ4F
	 /QeyQLtRw+MkMncYy9rMYBH0QolYVU3Xk0OUlYUzJuXK4xGfQvBMsPVHAVuvH3tjHg
	 OdHwl/t13acQA==
Subject: Re: [PATCH net-next v11 02/14] net: ethernet: cortina: Keep ports
 bound for shared IRQ
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:20 +0000
Message-ID: <179740304006.3136.3701456540252247977@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-2-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-2-ecc01681f695@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] gemini_ethernet_remove() now clears geth->initialized under
  RTNL before devm_of_platform_depopulate(), while the child ports are…
- [Low] The commit fixes a real regression but has no Fixes: tag.
- [Low] gemini_port_publish() calls gemini_port_register() only when
  `geth->initialized && geth->port0 && geth->port1`, and…
- [Low] geth_resize_freeq() returns -ENODEV unless geth->port0 and
  geth->port1 are both published, whichever port is calling.

--

net: ethernet: cortina: Keep ports bound for shared IRQ

This patch keeps Gemini port children bound as IRQ-only ports when no PHY
is described or PHY setup fails, so the port 1 threaded handler for the
shared free queue stays alive. Each port is published under RTNL, and
netdev registration waits until both ports are published and shared init
has run. Shared hardware init is now parent-owned across individual child
removal.

> The software free queue interrupt is routed through port 1 even on
> boards which only connect a PHY to port 0. Since PHY setup was moved
> into probe, the PHY-less port fails to bind and releases the threaded
> handler needed by the shared queue.

[Severity: Low]
Should this carry a Fixes: tag? The hard failure on gmac_setup_phy() in
gemini_ethernet_port_probe() appears to come from:

Fixes: 3e813d61401a ("net: gemini: Clean up phy registration")

On nas4220b, nas4210b, dns-313, rut1xx and wbd111, ethernet-port@1 is an
empty "Not used in this platform" node. It keeps its IRQ from gemini.dtsi,
so port 1 never binds on those boards.

The early publication of geth->port0/port1 dates back to 4d5ae32f5e1e. That
publication leaves the dangling pointer which geth_resize_freeq() later
dereferences.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 8f65097e284c5..0dd58e63c1713 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -1051,10 +1086,17 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
>  	u32 en;
>  	int ret;
>  
> +	ASSERT_RTNL();
> +
> +	/* The software free queue interrupt is routed through port 1. */
> +	if (!geth->initialized || !geth->port0 || !geth->port1)
> +		return -ENODEV;
> +
>  	if (netdev->dev_id == 0)
> -		other_netdev = geth->port1->netdev;
> +		other_port = geth->port1;
>  	else
> -		other_netdev = geth->port0->netdev;
> +		other_port = geth->port0;
> +	other_netdev = other_port ? other_port->netdev : NULL;

[Severity: Low]
Does this check need to require geth->port0 when port 1 is the caller?

The comment only justifies requiring port 1. A missing other_port is
already handled just below:

	other_netdev = other_port ? other_port->netdev : NULL;

gemini_port_remove()->gemini_port_clear() clears only the removed port's
pointer and leaves geth->initialized set. If port 0 is unbound on its own
while the parent and port 1 stay bound, a closed port 1 then fails to
reopen:

gmac_open()
  geth_resize_freeq()
    return -ENODEV;
  netdev_err(netdev, "could not resize freeq\n");

It stays that way until port 0 probes again, even though port 1 owns the
free queue IRQ.

This may be hard to reach, given suppress_bind_attrs and the syscon/intcon
suppliers both ports share in gemini.dtsi. It probably needs a supplier
that only port 0 uses.

[ ... ]

> @@ -2441,10 +2505,44 @@ static void gemini_ethernet_init(struct gemini_ethernet *geth)
>  	writel(0, geth->base + GLOBAL_HWFQ_RWPTR_REG);
>  
>  	geth->freeq_frag_order = DEFAULT_RX_BUF_ORDER;
> -	/* This makes the queue resize on probe() so that we
> -	 * set up and enable the queue IRQ. FIXME: fragile.
> -	 */
> -	geth->freeq_order = 1;
> +	geth->initialized = true;
> +}

[ ... ]

> +static void gemini_port_publish(struct gemini_ethernet_port *port)
> +{
> +	struct gemini_ethernet *geth = port->geth;
> +
> +	ASSERT_RTNL();
> +
> +	if (!port->id)
> +		geth->port0 = port;
> +	else
> +		geth->port1 = port;
> +	gemini_ethernet_init(geth);
> +	if (geth->initialized && geth->port0 && geth->port1) {
> +		gemini_port_register(geth->port0);
> +		gemini_port_register(geth->port1);
> +	}
>  }

[Severity: Low]
What happens to the healthy port if its sibling never reaches
gemini_port_publish()?

gemini_ethernet_init() only sets initialized once both pointers are set.
In that case the healthy port's probe returns 0, but its netdev stays
NETREG_UNINITIALIZED with the PHY attached until removal. Nothing is logged
to say it is waiting for the sibling.

The sibling can miss publication in several ways:

- Its node is status = "disabled". gemini_ethernet_probe() only returns
  -ENODEV when no port child is available, so a single-port controller is
  accepted.

- Its probe hits a hard error, such as the ioremap,
  platform_get_irq(), devm_clk_get_enabled(), the reset lookup or
  devm_request_threaded_irq() failing.

- It keeps returning -EPROBE_DEFER on a clock, reset or fixed-link GPIO,
  outside the bounded PHY lookup.

The healthy port has already probed successfully, so the driver core will
not retry it.

None of this happens with the in-tree DTs, which all keep ethernet-port@1
enabled. In these same configurations, the old code dereferenced a NULL or
dangling geth->port1 in geth_resize_freeq().

Would a message saying the port is waiting for its sibling help here?

[ ... ]

> @@ -2706,10 +2814,13 @@ static void gemini_ethernet_remove(struct platform_device *pdev)
>  {
>  	struct gemini_ethernet *geth = platform_get_drvdata(pdev);
>  
> +	rtnl_lock();
> +	geth->initialized = false;
> +	rtnl_unlock();
> +
>  	devm_of_platform_depopulate(&pdev->dev);
>  	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
>  	geth_cleanup_freeq(geth);
> -	geth->initialized = false;
>  }

[Severity: Medium]
Can clearing initialized before devm_of_platform_depopulate() let a child
probe re-run the shared init under a live sibling?

At this point the children are still bound and may be running. Platform
child probes do not take the parent's device_lock. A re-created child could
publish in this window while the other port is still published, for
example on a deferred-probe retry:

gemini_ethernet_port_probe()
  gemini_port_publish()
    gemini_ethernet_init()
      gemini_ethernet_disable_irqs()
      ...
      writel(0, geth->base + GLOBAL_SW_FREEQ_BASE_SIZE_REG);
      ...
      writel(0, geth->base + GLOBAL_SWFQ_RWPTR_REG);
      ...
      geth->initialized = true;
    gemini_port_register()
      register_netdevice()

In that path:

- GLOBAL_INTERRUPT_ENABLE_0..4 are written without irq_lock.
- The interrupt select and status registers are rewritten.
- The free queue base and pointers are zeroed while geth->freeq_ring is
  still allocated and the sibling may be doing RX DMA.
- A new user-visible netdev is registered during parent teardown.

Before this patch, initialized was only cleared after depopulate, so this
window did not exist. The ordering also seems to work against the commit
message goal that "recreating one child cannot reset a live sibling".

Reaching this needs a child that was removed on its own and is now
re-probing, which suppress_bind_attrs and the shared suppliers make hard to
hit.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
