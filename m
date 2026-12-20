Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727436;
	b=N3LOHwWy7ah9YaTdaN8eoJIecxNYxq//+OLhdRikmxqS+ESssF08k8jgk7pR9AjpMN3y
	 Rvs5CBk9yYcltVjhQ3rtakePaNpX9eVn4kKXHQhdmCfoEtMEsj10q4qtdDEgFsUP+Aarj
	 VlBKQu3lmcDSKM6MpuLJdFJBbH++au+A8h+nGdqDcZsjKHLx75hPZsUx4UGnr7fXq/sjV
	 bTxSYXs4Nj7eGNUOTQWYJzB1C96ty+S33FCGc+vdKaPSdohFZ98roMrKjX/vnD+Ucqq9Q
	 il+X6kcV6CUcuTUqxg+OlnACANRdCcfs2uv3zdUdex4ShkuFJuX/NmHJ7jFZ2E3yHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727436;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PowQAWKrOXIM521v37wolkaHVdLtApqCN61LChLW0m8=;
	b=sLkSH3aaIutKLTXNssI8/qPVPjP92rUXCv+ZClVOrdJRRHFX6lecgGC/B7HxIu/+yThw
	 XBoTHrYWCkbin9Uj4udtt/tyENaIOkLifQkESbfKZmDSM6MYs5mZfudj3ozdqqxPnv1MW
	 OYNSv7MeE8iGCZxJ/YgmlNoQscA1B55Wd3iBxw6wZPGjGdBukzR7tDOKMg7zYRUrT8oDh
	 tDkDMNUbtQtYSDGvSH5jfLC+LzxNxtYCWprHIvPgM1xlqE8C4yAF7gfeaQxe96Nc1SciN
	 bP7FQr3R9Q5Ffef9FGyBborfHKwNSCcIeAfWWbQc5ARgeovwg4TH8GaW/embUclMvBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVgSlkQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7527C606A33C
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVgSlkQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674581F000DC;
	Sun, 20 Dec 2026 00:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727436;
	bh=PowQAWKrOXIM521v37wolkaHVdLtApqCN61LChLW0m8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NVgSlkQL61U9fiqLkvIKhNmaxAIg/ln14QVeCrI/B9fonQAEZjlMGLkBUzBFpld+8
	 I3WA847z/Mw7hncjamVmOreDYDe55/LR6idlI94FjN9zFJ7AAlMl2gfzIRUd5CbJnP
	 6nnI2XsYh/dNHYBSFLZzMDHdwsP6BbIs44H8acTXqmIAIu6PKEDkKrgcuiigEze7O2
	 P5UvO5wBVSYxdu4CoM20+o0bBpFvpjhko8GFkd1645Jp938s6/bPxSiKmCutADvesq
	 OBIrhmO0iiGDC0GFoxv+GIHVwl91lRFn5iVnK4/LfoQHBO/jhzfw223SDv1rhqeahU
	 qd4iZn0DNz7gw==
Subject: Re: [PATCH net-next v12 07/14] net: ethernet: cortina: Preserve
 in-flight free queue pages
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:54 +0000
Message-ID: <179772743492.3147.541448720708789622@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-7-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-7-5734fa072481@kernel.org>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] gmac_drain_rxq() has only one recovery action: refill the
  software free queue with geth_fill_freeq(), then poll GMAC_DMA_RX_BUSY…
- [Medium] geth_resize_freeq() keeps an existing free queue larger than
  the newly computed order only when the peer port is running (`if…
- [Low] This commit fixes a long-standing RX bug and the message asks for
  a backport ("Backport both changes together with their prerequisites,…

--

net: ethernet: cortina: Preserve in-flight free queue pages

This patch stops tying free queue page metadata to free queue ring
positions. Metadata slots now come from a pool tracked by a bitmap, so a
page referenced by an unprocessed RX descriptor keeps its DMA-to-page
association. It also gives each posted fragment its own page reference
and adds an RX DMA drain step on stop, open and resize. The drain refills
the free queue and waits for rdBusy to clear.

> The following "Recycle claimed free queue pages" patch restores recycling
> independently of queue position. Backport both changes together with
> their prerequisites, including "Index free queue fragments with XArray".

[Severity: Low]
Should this patch have a Fixes: tag and a Cc: stable line? The message
asks for a backport, but no patch in the series has either.

The position-indexed refill replaced here appears to come from the
original driver. In it, geth_fill_freeq() calls
geth_freeq_alloc_map_page(geth, pn) on a page with
page_ref_count(page) > 1. That drops the old page's XArray entries while
RX descriptors may still reference it. git blame on the baseline
geth_fill_freeq() points to:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

Without the tag, stable tooling can't tell which branches need this fix
and its companion patches.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index fe19b3464fff2..b97e915666630 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -1177,9 +1267,7 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
>  	else
>  		other_port = geth->port0;
>  	other_netdev = other_port ? other_port->netdev : NULL;
> -
> -	if (other_netdev && netif_running(other_netdev))
> -		return -EBUSY;
> +	other_running = other_netdev && netif_running(other_netdev);

[ ... ]

> @@ -1204,8 +1292,21 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
>  	new_order = max_t(unsigned int, new_order, fls(rptr));
>  	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
>  		new_size, new_order);
> -	if (geth->freeq_ring && geth->freeq_order == new_order)
> -		return 0;
> +	if (new_order <= PAGE_SHIFT - geth->freeq_frag_order)
> +		return -EINVAL;
> +
> +	if (geth->freeq_ring) {
> +		page_slots = geth_freeq_page_slots(geth, geth->freeq_order);
> +		if (geth->freeq_order == new_order &&
> +		    geth->num_freeq_pages >= page_slots)
> +			return 0;
> +		if (other_running && geth->freeq_order >= new_order &&
> +		    geth->num_freeq_pages >= page_slots)
> +			return 0;
> +	}
> +
> +	if (other_running || geth->rx_pending)
> +		return -EBUSY;

[Severity: Medium]
Should the reuse check for a larger queue depend on whether teardown is
possible, rather than only on other_running?

If the peer is down but its drain timed out, rx_pending is set and the
check below refuses teardown. Even so, an existing queue with a larger
freeq_order is not reused. A queue with an equal order is reused in that
state.

gmac_open() no longer tolerates -EBUSY:

	err = geth_resize_freeq(port);
	if (err) {
		netdev_err(netdev, "could not resize freeq\n");
		goto err_stop_phy;
	}

So this sequence seems to leave the port unable to open:

1. Port A is down and port B is running. ethtool -G shrinks A's RX
   ring. gmac_set_ringparam()->geth_resize_freeq() takes the
   other_running branch and keeps the larger freeq_order.
2. B is stopped and its gmac_drain_rxq() times out, which leaves B's
   bit set in rx_pending.
3. A is opened. new_order < freeq_order and other_running is false, so
   neither reuse branch matches. rx_pending then returns -EBUSY and the
   open fails.

The same can happen when an earlier setup picked a larger order because
fls(rptr) was large, and the hardware rptr has since wrapped low.

Would testing (other_running || geth->rx_pending) in the larger-queue
reuse branch avoid this? The final state of the series has the same
condition, with freeq_buf_order added.

[ ... ]

> @@ -1968,11 +2069,44 @@ static void gmac_stop_dma(struct gemini_ethernet_port *port)
>  	writel(dma_ctrl.bits32, dma_ctrl_reg);
>  }
>  
> +/* Clearing rd_enable does not abort a frame waiting for SWFQ buffers. */
> +static int gmac_drain_rxq(struct gemini_ethernet_port *port)
> +{
> +	struct gemini_ethernet *geth = port->geth;
> +	void __iomem *reg = port->dma_base + GMAC_DMA_RX_FIRST_DESC_REG;
> +	u32 val;
> +	int ret;
> +
> +	ASSERT_RTNL();
> +
> +	if (!(geth->rx_pending & BIT(port->id)))
> +		return 0;
> +
> +	if (readl(reg) & GMAC_DMA_RX_BUSY) {
> +		geth_fill_freeq(geth, GFP_KERNEL);
> +		ret = readl_poll_timeout(reg, val, !(val & GMAC_DMA_RX_BUSY),
> +					 100, 20000);
> +		if (ret) {
> +			netdev_err(port->netdev, "RX DMA still busy, retaining RX queues\n");
> +			return ret;
> +		}
> +	}
> +
> +	/* Only now is the final RX producer pointer available. */
> +	gmac_cleanup_rxq(port->netdev);
> +	geth->rx_pending &= ~BIT(port->id);
> +	return 0;
> +}

[Severity: Medium]
Can this drain succeed if RX DMA is stalled on a full default RX queue
rather than on an empty free queue?

The only recovery action here is geth_fill_freeq(). Nothing claims
descriptors or advances the read pointer of the port's RX queue before
the poll. gmac_cleanup_rxq() only runs after rdBusy has cleared.

gmac_stop() disables NAPI before the drain and ignores its return value:

	napi_disable(&port->napi);
	...
	port->geth->rx_pending |= BIT(port->id);
	gmac_drain_rxq(port);

Descriptors posted after the last NAPI poll therefore stay in the ring.
The free queue budget is twice the combined RX ring size, so a single
port can fill its ring.

If the engine holds rdBusy while waiting for RX queue space, the poll
times out and rx_pending stays set. Every later gmac_open() or
gmac_set_ringparam() then repeats the drain against the same full ring:

	err = gmac_drain_rxq(port);
	if (err)
		return err;

Would that leave the interface failing to open with -ETIMEDOUT until
gemini_port_remove()? That is the only path that tries a port reset.

The tests in the commit message use forced free queue starvation. I
couldn't confirm from the code or headers how rdBusy behaves when the RX
queue itself is full. The final state of the series leaves
gmac_drain_rxq() unchanged.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org
