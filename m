Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799006;
	b=5LgXSXNvadlSgZrMyDPRaHo94NiaAfdHAR4yMAWZIxf7+JTqma7RuciDD7g9YOGICQSC
	 0MKD8kGz04c3NE7xoUcl4TG3HOxdqI1TFqGLfM3rtDmbOTPoZCfkq/sem3gd9ZAp41ScU
	 CX4OU09HMocoru509t2NpUAemX/3RcwaGAISq1oFVdgv5WyLVy+OivzLMbsepQwDYH4iL
	 GJPQU2hcLzRGIA2AMHfYCfUyKNO0c9JS8+f6uTImnGF+rQI4iSEZVKGduWYbaJOriX6h4
	 GYru30YQVJxSWcQ1J4QT1otCug7TayWab9ia9LNoY3hWVEtZZiZXQIqmV46KIw3+Zug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799006;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5Bv8rd8AfdEZtDOW5klBzqryAn/ce/lhYW3eiqi6gRs=;
	b=AHgGridRlY73lK7nTWDvLEwYAG2mbhrkL/OJNdhN+51H7hm636S1j/mef2pDX5fKqmih
	 dmocuRaoRypAZazm1zw+VT3aTZ8OoUjUrBpS03uG596VKkpi9JwnCG7WrIjIijVtvBW7I
	 76Emi1OYAaYIy64C4NncfwML7c07it4CkyBm0VuIiaPh28wubIe0YhYtSeye3aBRauL4h
	 AXD+bT6dxRbmVDGrDyFfZg+mRWmGIaXwA55ehZGgU5FWcvrN6qReYfBoVxIkC8o+c2Mdr
	 YQ/O9u+SaxGSTUNXl8Lv1kNlJPcmtudhBalYBF+ld7gFxjOvRT7ZOscTC7SV+ioVmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZ8bnV8L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F90606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZ8bnV8L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC2E1F00936;
	Wed,  9 Dec 2026 06:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799006;
	bh=5Bv8rd8AfdEZtDOW5klBzqryAn/ce/lhYW3eiqi6gRs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dZ8bnV8L/5Da8oTbgyShuzitI1A3yPz1qq3kj6g6ILNvUDtW19fr+uu7BrGbDWInw
	 9k+Q+6bWPViJkypqweWqcy5G7RYZzOEN+w79dcCocRBo7xiQ2lpTGiFrVsjTdIe+DW
	 9u1BqEBQ5iYIvuL1c8UUTcSfZ8Xx9MOT1ZjqqaOzXK+1IZMSowFkWTBsDpcq9Ks2Hf
	 jJ6lu50cUU1Pscq4mMCk/8W44qWPEALsQRrJt8mQrMtXfGCzrRYwM+RaNnym8s3hC2
	 59gaAFM/Fl7jXFf4WVISFqBfTeC0MCsdjCJnWjOHqa/8HvWGP/QtN3yYbK2V/yF8mT
	 OJFxGMdOuCoiQ==
Subject: Re: [PATCH net-next v10 04/14] net: ethernet: cortina: Normalize free
 queue pointers on rebuild
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:05 +0000
Message-ID: <179679900518.3148.6577043370276737063@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-4-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-4-9edd2057429c@kernel.org>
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

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new floor `new_order = max_t(unsigned int, new_order,
  fls(rptr))` in geth_resize_freeq() pins the descriptor order to the…
- [Low] The commit fixes a user-reachable out-of-bounds access but has no
  Fixes: tag and no stable Cc.

Pre-existing issues:
- [High] This problem was not introduced by this patch, and the patch
  does not claim to fix it.
- [Medium] In this commit, geth_fill_freeq(geth, false) works in whole
  pages (pn = (rptr >> fpp_order) & m_pn) and calls page_ref_add(page, 1…

--

net: ethernet: cortina: Normalize free queue pointers on rebuild

This patch masks the software free queue page index to the active queue
order. Before filling a rebuilt free queue, it sets the software write
pointer from the retained hardware read pointer. It also floors the free
queue order in geth_resize_freeq(), so the replacement ring can hold the
retained hardware read pointer.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 6b9496fc3acd6..bd3afb1082a00 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -920,6 +920,7 @@ static unsigned int geth_fill_freeq(struct gemini_ethernet *geth, bool refill)
>  
>  	rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
>  	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;
> +	pn &= m_pn;

[Severity: Low]
Should this patch carry a Fixes: tag and a stable Cc?

Before this change, geth_fill_freeq() used the unmasked pn directly:

	gpage = &geth->freeq_pages[pn];
	page = gpage->page;

Say the free queue was larger before (for example rx_pending 4096 gives
order 14) and the retained rptr is past the new page count. Then an
ethtool -G followed by ifup reads freeq_pages[] out of bounds. It then
calls page_ref_count() and page_ref_add() on a garbage struct page
pointer:

gmac_set_ringparam()/gmac_open()
  geth_resize_freeq()
    geth_setup_freeq()
      geth_fill_freeq()

The unmasked index looks like it dates back to the original driver:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

No patch in the series has a Fixes: tag, so stable tooling won't pick
this up. Could the commit message also tell backporters that the later
"Separate RX buffer capacity from free queue size" patch is needed to
make the new order floor practical?

>  	epn = (rw.bits.rptr >> fpp_order) - 1;
>  	epn &= m_pn;
>  

[ ... ]

> @@ -991,6 +993,10 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
>  		if (!geth_freeq_alloc_map_page(geth, pn))
>  			goto err_freeq_alloc;
>  
> +	/* Match the software pointer to the retained hardware pointer. */
> +	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
> +	SET_WPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG, rptr & (len - 1));

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but
do the per-port TX and RX queues have the same retained-pointer problem
this patch fixes for the shared free queue?

On the TX side, gmac_cleanup_txqs() only copies rptr into wptr and
clears GMAC_SW_TX_QUEUE_BASE_REG. gmac_set_ringparam() can also shrink
port->txq_order with no floor like the one added to geth_resize_freeq().

On the next open, gmac_setup_txqs() takes over the retained rptr
without masking it:

	writel(port->txq_dma_base | port->txq_order,
	       port->dma_base + GMAC_SW_TX_QUEUE_BASE_REG);
	...
		r = readw(rwptr_reg);
		rwptr_reg += 2;
		writew(r, rwptr_reg);
		rwptr_reg += 2;
		txq->cptr = r;

gmac_start_xmit() then reads w = rw.bits.wptr and passes it to
gmac_map_tx_bufs(). That function uses w before it applies w &= m:

		if (frag == last_frag) {
			word3 |= EOF_BIT;
			txq->skb[w] = skb;
		}
		...
		txd = txq->ring + w;

TX_QUEUE_NUM is 1, so skb_tab has exactly 1 << txq_order entries.

Take the default txq_order of 8, with rptr at 200 after traffic. The
interface is brought down, "ethtool -G ethX tx 64" is run, and the
interface is brought back up. Can this write txq->skb[200] in a 64-entry
array, and write a descriptor past the coherent ring?

gmac_clean_txq() also starts from the unmasked cptr.

By analogy, the RX side looks similar, though this part is less certain.
gmac_setup_rxq() programs a possibly smaller rxq_order and relies on a
32-bit zero write:

	writel(port->rxq_dma_base | port->rxq_order, &qhdr->word0);
	writel(0, port->rxq_rwptr);

The testing in this commit message found that this kind of write clears
only wptr on the free queue.

gmac_rx() then indexes port->rxq_ring + r with the raw r.
gmac_cleanup_rxq() reads rxd[r] before masking and loops while (r != w)
with an unmasked w.

Could a retained hardware wptr outside the new ring make that loop
endless, or let hardware DMA completions land past the ring?

gmac_setup_txqs(), gmac_map_tx_bufs(), gmac_setup_rxq(), gmac_rx() and
gmac_cleanup_rxq() are all unchanged later in the series.

> +
>  	filled = geth_fill_freeq(geth, false);

[Severity: Medium]
This isn't a bug introduced by this patch, but can the first page leak
when the retained rptr is not aligned to a page boundary in fragment
units?

geth_fill_freeq(geth, false) works in whole pages. It starts at
pn = (rptr >> fpp_order) & m_pn and adds a full page of references for
every page it posts:

		/* Add one reference per fragment in the page */
		page_ref_add(page, 1 << fpp_order);

With fpp_order 1 and an odd rptr, the first page gets a reference for
the fragment behind rptr. That fragment is never handed to hardware.

geth_freeq_alloc_map_page() drops only one reference when it replaces
the page. Does that leak the page and its DMA mapping on each such
rebuild?

This looks resolved later in the series by "Preserve in-flight free
queue pages". There, geth_freeq_post_page() wraps each descriptor and
takes one reference per posted fragment.

>  	if (!filled)
>  		goto err_freeq_alloc;

[ ... ]

> @@ -1132,6 +1139,10 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
>  	}
>  
>  	new_order = min(15, ilog2(new_size - 1) + 1);
> +	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
> +	if (rptr >= BIT(15))
> +		return -EIO;
> +	new_order = max_t(unsigned int, new_order, fls(rptr));

[Severity: Medium]
With this floor, geth_setup_freeq() still sizes the page allocation from
the same order:

	unsigned int pages = len >> fpp_order;
	...
	for (pn = 0; pn < pages; pn++)
		if (!geth_freeq_alloc_map_page(geth, pn))
			goto err_freeq_alloc;

At order 15 that is about 64 MiB of GFP_ATOMIC page allocations. These
systems often have 32-128 MiB of RAM.

The free queue is shared, and a failed setup is retried against the same
floor. After a ring change, can this leave both ports unable to open?

Also, the rptr >= BIT(15) path returns -EIO without logging anything.
Would a message there help with debugging, even though the order cap of
15 makes it unlikely to be hit?

The commit message documents this as an intermediate state. The later
"Separate RX buffer capacity from free queue size" patch derives the page
slots and fill budget from freeq_buf_order instead. That leaves only the
descriptor ring at the floored order.

>  	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
>  		new_size, new_order);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org
