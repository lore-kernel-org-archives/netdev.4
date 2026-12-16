Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403040;
	b=k1P0r1JYkDrzz+/hr8h2kZtkVFslAactX3luIL8Aw9QW5w4izTlyWyQq1qnho/lA7Y7Y
	 n0n6GXnbpb9UZbfZtECBQXoYNhV7Hrpv06LsdnCVYgF56ctq+tLDkiu3ukSGWLOdg14sq
	 wwPJqWRItl7UUai0qv8XKmxjenPWCd912B6RoP2CJrrxYBDgwkrRbCmTE+4k1ayffFPU3
	 w6/6ooKDshHQ5mvJrsBkfxst8muQX7scWDUjayvmQ5U1IQ9WsrYZUGbJE/TVmtvlbvEfM
	 cTpxkqhb6wNymiXNWMdjesLf5oIstuxuphvDvlcB+DugyCulR9rSH1/tyq5oYLqcshA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403040;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3hnp6HzlkVQTjwedIFST2wodVM/rvSSiGcRjrmhVmVQ=;
	b=t7b36gWw58ymDbe6NSum8i763Zqd5XkPTc3Dt8mSHkBcnT9fL+Q7A8jrTPaYbcy7wQN2
	 /rlwLabSPgFRNlcycw56DhzbVD5VC1i7h5gUiB0dk6MW8OF5Q5i7mKeR1TbtSIyyfdJDD
	 E+dNHXaQgChpBCavK7tmPfMeLpUuaXCVIyKnS93Q3YJbacgLkgqe0AmlcGkzdcF5L4WVu
	 QUkTemWV2hCaGNJsNrIPdR0hSX8t+m3V5dPOc5XELGAfCDpZwCT0hXsf89SxzRtjKVC+6
	 d+XhoyWQ6kCNotoWv7G7Mzx9Dug3M/TuG/lTNmyTiYnv6kkWs2fMsuTnAeX1r81DjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqGDJiEb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F22B606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqGDJiEb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC6A1F00936;
	Wed, 16 Dec 2026 06:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403039;
	bh=3hnp6HzlkVQTjwedIFST2wodVM/rvSSiGcRjrmhVmVQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LqGDJiEb3FoyeaTQhkDDsODNGPyfPXwo1cSM5RX1UkbZ4hWnfBWWV8bLqZby6hM5f
	 NRtuG1LvIrmPQAMN6SNZWQjDLacosYUR3+wI2RYeAVXlEfqaHaVkNxyGzuGNZH1+2J
	 lKLv24gsa1DZrVcuF0q+Qc7kLvgsrROKdLlna6D4885/kpzLT8sG+tAsiXImFPB2vU
	 QOgllGTA9w4MAdWAI7CNg3fEEwP+s4eeyUWGuXplXSiBQQYWAxfbJal3olXLu2PZzA
	 A8zJJd2tbiFG1Y9EFVodAGZkL2AczEh/ybU9EIGo6SqRqa8PDprPwHeTL22y9DbJo0
	 4E0bstEhnSN0A==
Subject: Re: [PATCH net-next v11 01/14] net: ethernet: cortina: Keep shared
 free queue parent-owned
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:18 +0000
Message-ID: <179740303871.3136.15197299726751406222@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-1-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-1-ecc01681f695@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit fixes three crash bugs that already exist in the tree,
  but it has no Fixes: tag.
- [Low] The new clock loop in gemini_ethernet_probe()
  (drivers/net/ethernet/cortina/gemini.c, lines 2658-2680) changes how…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it lies on the
  teardown path this patch reworks.

--

net: ethernet: cortina: Keep shared free queue parent-owned

This patch makes the parent device the only owner of the shared software
free queue. The child port devices are now depopulated before the queue is
cleaned up, and cleanup is skipped when no ring was ever allocated. It also
keeps the port clocks enabled from the parent, prevents the children from
being unbound on their own, and unregisters each netdev before
disconnecting its PHY.

Closes: https://lore.kernel.org/netdev/20260917192835.58126-1-mhun512@gmail.com/

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 29d94be687012..8f65097e284c5 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -2387,11 +2390,9 @@ static irqreturn_t gemini_port_irq(int irq, void *data)
>  static void gemini_port_remove(struct gemini_ethernet_port *port)
>  {
>  	if (port->netdev) {
> -		phy_disconnect(port->netdev->phydev);
>  		unregister_netdev(port->netdev);
> +		phy_disconnect(port->netdev->phydev);

[Severity: High]

This isn't a bug introduced by this patch, but there is a race with the RX
coalesce hrtimer. Remove now runs unregister_netdev() first and gets all the
way through gmac_stop(), so this path can now reach it.

gmac_stop() cancels the timer before it masks the interrupt that re-arms it:

gmac_stop() {
	hrtimer_cancel(&port->rx_coalesce_timer);
	...
	napi_disable(&port->napi);
	...
	gmac_enable_irq(netdev, 0);
	...
	free_irq(netdev->irq, netdev);
}

When the interface is idle, the DEFAULT_Q0 RX interrupt is enabled.
gmac_napi_poll() turns it back on after napi_complete_done().

Suppose rx_coalesce_nsecs is nonzero (set with ethtool -C rx-usecs N). If a
packet arrives, or a latched status is serviced, between hrtimer_cancel() and
gmac_enable_irq(netdev, 0), gmac_irq() re-arms the timer:

gmac_irq() {
	...
		} else {
			ktime_t ktime;

			ktime = ktime_set(0, port->rx_coalesce_nsecs);
			hrtimer_start(&port->rx_coalesce_timer, ktime,
				      HRTIMER_MODE_REL);
		}
	...
}

Nothing cancels the timer again after that. On remove, devres then frees the
netdev, and the still-queued hrtimer is embedded in its private data. Can
this cause a use-after-free when the timer fires or when the hrtimer core
walks its timerqueue?

On a plain ifdown/ifup, gmac_open() calls hrtimer_setup() on a timer that
may still be queued. That would also corrupt hrtimer state.

Before this patch, this remove path oopsed earlier in phy_stop(NULL), so the
window was never reached. The same ordering is still there at the end of the
series.

Would moving hrtimer_cancel() to after the interrupt is masked and freed
close this window?

>  	}
> -
> -	geth_cleanup_freeq(port->geth);
>  }

[Severity: Low]

This fixes crashes that are already in the tree, but there is no Fixes: tag.
Should there be one, or more than one?

Two of the problems fixed here look like they come from:

4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

These are the duplicate geth_cleanup_freeq() calls from
gemini_ethernet_remove() and from each gemini_port_remove(), and the missing
freeq_ring NULL check when removing before the first open.

The phy_disconnect() before unregister_netdev() ordering, which leads to
gmac_stop()->phy_stop(NULL), looks like it comes from:

3e813d61401a ("net: gemini: Clean up phy registration")

Since these fixes come from different commits, would it make sense to split
them into separate patches, each with its own Fixes: tag? No patch in the
series has a Fixes: tag, so stable cannot pick these up automatically.

[ ... ]

> @@ -2646,6 +2655,30 @@ static int gemini_ethernet_probe(struct platform_device *pdev)
>  		return PTR_ERR(geth->base);
>  	geth->dev = dev;
>  
> +	/* Keep both port clocks enabled until the shared queue is torn down. */
> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
> +		struct clk *clk;
> +
> +		if (!of_device_is_compatible(child, "cortina,gemini-ethernet-port"))
> +			continue;
> +
> +		clk = devm_get_clk_from_child(dev, child, "PCLK");
> +		if (IS_ERR(clk))
> +			return dev_err_probe(dev, PTR_ERR(clk),
> +					     "failed to get port clock\n");
> +
> +		ret = clk_prepare_enable(clk);
> +		if (ret)
> +			return ret;
> +		ret = devm_add_action_or_reset(dev, gemini_ethernet_disable_clk,
> +					       clk);
> +		if (ret)
> +			return ret;
> +		clocks++;
> +	}
> +	if (!clocks)
> +		return -ENODEV;

[Severity: Low]

This loop changes how the parent probes, and the commit message doesn't
mention it. The message only says the clock enables are held "across child
removal, IRQ draining and shared queue cleanup".

The parent now fails with -ENODEV when there is no available
"cortina,gemini-ethernet-port" child. Before, it probed and populated
nothing.

If devm_get_clk_from_child() fails for any one port, including with
-EPROBE_DEFER, the whole parent fails or defers, and the other port is lost
as well. Before, only that child failed.

The port PCLKs are also now enabled before the "Wait for ports to
stabilize" polling of GLOBAL_TOE_VERSION_REG. Before, that loop ran without
them.

The comment also says "Keep both port clocks enabled", but the loop accepts
a single available port.

Are these changes intended? If so, could the commit message describe them?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
