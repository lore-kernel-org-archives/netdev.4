Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506571;
	b=U24yb+g6Cgld9WnCezQieAyiLNbkaU6pid2zXPTSpARPUGqktFPi9DHPHzrEjyGlPnol
	 mKh6QiQDkC/DUCepOGXHDJyic4qv+xwDjwyMVpye7itUqOasygMQe/AmgFbrSaYTs590G
	 FWTHaft2CvSclRwlMSjT8iHRY9AsbUCpc7u9ZqzlKQoXwgHxmGzmyljelRdPyIC+WVEj0
	 lJ3na0U5JwuWaF9a7Tvl6sD/ZLc450qHvHrXTrRnnbA3aEfWqGRxV1oHROPKNBFi2yQkk
	 mlx+WvaLZRzs3P1hChPSSlUH79vBVN1bzqVfT8OOfbX1JlGXSkYRXIsdR+pF9VfMcDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506571;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Y8aqDpFGlGTe73KQ1TxbpMGRn1aHxpiBb21Bxbp0w0M=;
	b=M2wirIcq2NWEPI2D9yblOHnkd6UWjn46g5wYcmpZ2yalNyhvVf1e3IJv8idr+vlMOLyE
	 PEiKsHmPIFDgdtD66QKDD3K55ZO8zr9sINM5tE9kntEZ9xFzrYuvVckizFn9eVubgV0bd
	 ZhT2GfeDybVfZjwT+3SP7yxFxkAXexfHsp663hOE78gw/9fhduZWjREvX+DQy0iG73ecH
	 vG7d9Sprdhz8l8BnuVvDlq2jtaE+Jg/QpmNQexoLNna4M5DFd4ANKK6/1Dxa8GNj+q+Xe
	 E0zFdGadWZK1q83fopU9G4ihFd4jBYEnPm0cCXG/otxr9br9M7icPK9xGl3VLxqiu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4y0f+n9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678FE606A339
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4y0f+n9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6712C1F00936;
	Thu, 17 Dec 2026 11:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506571;
	bh=Y8aqDpFGlGTe73KQ1TxbpMGRn1aHxpiBb21Bxbp0w0M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e4y0f+n9eCv3y6KJEzMg5ebGK+a/Ia9pIC7TRO1ZnAXKHuUi8SBR/X8/9J9fF6JTC
	 5ng3jtNbPxIyhbXjkimxDy/u/I0j1FTrrWELLcALMGnI2FVz+9dykuUy5Qu0lSQl6a
	 ki+upckKb9t3/ZVk9XW460muZdZB+R9t0B9AQyB20PWZctwzMyrTTMmRmhtokX/rFP
	 8qNVx8tG8SRtOYBIRzLPOLNqeHbeIknzJh45P61Q9xtq8P/FidRR3v4/gmjc9r+LDC
	 ThoCYgM6j58/J6DTUHIObvLb4gXm6lPJY7XCZ10VrKrJmX2mmBhz9B8MWf8TEY36kH
	 67NfCjVkaebog==
Subject: Re: [PATCH net 3/5] dpaa2-switch: Free the IRQ before releasing the
 MC IRQ resources
From: netdev-bot+sashiko@kernel.org
To: josua@solid-run.com
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, ruxandra.radulescu@nxp.com, netdev@vger.kernel.org,
 andrew@lunn.ch
Date: Thu, 17 Dec 2026 11:22:49 +0000
Message-ID: <179750656996.3147.170882132932276188@kernel.org>
In-Reply-To: <20261214-dpaa2-crashes-v1-3-6e48e8b23bb4@solid-run.com>
References: <20261214-dpaa2-crashes-v1-3-6e48e8b23bb4@solid-run.com>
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

- [Low] dpaa2-switch: Fixes trailer cites staging move instead of
  introducing commit

Pre-existing issues:
- [High] This bug was not introduced by this patch.

--

dpaa2-switch: Free the IRQ before releasing the MC IRQ resources

This patch calls devm_free_irq() in dpaa2_switch_teardown_irqs() before
fsl_mc_free_irqs() gives the IRQ resources back to the MC pool. Without
it, the threaded handler can run against freed port netdevs before devres
releases the IRQ.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
> index fe8ac5e852598..8e76e59a54db7 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c

[ ... ]

> @@ -1837,6 +1838,7 @@ static void dpaa2_switch_teardown_irqs(struct fsl_mc_device *sw_dev)
>  	if (err)
>  		dev_err(dev, "dpsw_set_irq_enable err %d\n", err);
>  
> +	devm_free_irq(dev, irq->virq, dev);
>  	fsl_mc_free_irqs(sw_dev);
>  }

[Severity: Low]
Is the Fixes tag pointing at the right commit? f48298d3fbfa only moved
the driver out of drivers/staging/fsl-dpaa2/ethsw/ and did not change
dpaa2_switch_setup_irqs() or dpaa2_switch_teardown_irqs().

The missing devm_free_irq() looks older than that. The original staging
driver already requested the IRQ with devm_request_threaded_irq() in
ethsw_setup_irqs(), and ethsw_teardown_irqs() called fsl_mc_free_irqs()
without freeing the handler, while ethsw_remove() went on to free the
port netdevs.

So shouldn't this be:

Fixes: 44baaa43d7cc ("staging: fsl-dpaa2/ethsw: Add Freescale DPAA2 Ethernet Switch driver")

Earlier dpaa2-switch fixes for bugs that predate the move out of
staging cite the original staging commit. With the current tag,
stable kernels that still carry the driver under drivers/staging/
would not pick this fix up.

[Severity: High]
This patch doesn't introduce the problem, but the probe error unwind
next to this teardown path has an older bug. It reuses the loop counter
i after other loops have already overwritten it.

In dpaa2_switch_probe(), the err_free_netdev label expects i to still
hold the number of ports that were probed:

err_unregister_ports:
	for (i--; i >= 0; i--)
		unregister_netdev(ethsw->ports[i]->netdev);
	dpaa2_switch_teardown_irqs(sw_dev);
err_stop:
	dpsw_disable(ethsw->mc_io, 0, ethsw->dpsw_handle);
err_free_netdev:
	for (i--; i >= 0; i--)
		dpaa2_switch_remove_port(ethsw, i);

On the err_unregister_ports path (register_netdev() fails), the
unregister loop exits with i == -1. The err_free_netdev loop then runs
zero times, so dpaa2_switch_remove_port() is never called.

Doesn't that leak every port net_device, plus the dpaa2_mac set up by
dpaa2_switch_port_connect_mac(), while ethsw itself is still freed?

On the err_stop path (dpaa2_switch_setup_irqs() fails), i has already
been overwritten by the NAPI loop:

	for (i = 0; i < DPAA2_SWITCH_RX_NUM_FQS; i++)
		netif_napi_add(ethsw->ports[0]->netdev, &ethsw->fq[i].napi,
			       dpaa2_switch_poll);

DPAA2_SWITCH_RX_NUM_FQS is 2, so err_free_netdev removes only ports 1
and 0. Ports 2 and up, and their MACs, leak.

dpaa2_switch_init() rejects only num_ifs == 0, so a 1-port DPSW gets
through probe. In that case, dpaa2_switch_remove_port(ethsw, 1) reads
past the end of the 1-element ethsw->ports array:

	struct ethsw_port_priv *port_priv = ethsw->ports[port_idx];

	dpaa2_switch_port_disconnect_mac(port_priv);
	free_netdev(port_priv->netdev);
	ethsw->ports[port_idx] = NULL;

Can this oops or corrupt slab memory? It dereferences the out-of-bounds
pointer, then writes NULL past the end of the allocation.

No later patch in the series changes dpaa2_switch_probe(). One possible
fix is to use a separate counter for the NAPI loop, and to reset i to
num_ifs before falling into err_free_netdev from err_unregister_ports
and err_stop.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-dpaa2-crashes-v1-0-6e48e8b23bb4%40solid-run.com
