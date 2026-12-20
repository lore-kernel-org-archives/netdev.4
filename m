Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727433;
	b=e6f+T3hgzdiKZ1qwGD1qGmELi7E94X1f+5RzK+6un+0U5X70xKtciZ1+WHHOMmKZ43m7
	 ZehWOIWtuCsP3BDA5H/N+YbmVEyRcXT3F53eJtmDvduix0C4Qo2uXQN5C2DVKYPRU4NzX
	 lSX5lNbCiudQjKZE71CMeaL7ouQFzigeAPZJ9Fl8hsDwuDWR3ZFITFvn5xLVqPio9HHxb
	 WRIg+BQ5vh41qcNAZUhqip6JvatO8c7A6rmWkDjD4JAJV++nr7W2y1XiqCW2421dX6xVY
	 ALqNbofs/Ljc+vlArLtM4IPVQCSPxu7zazMrA88OuW8XJNhf+KsFiQEHYmXL3SwO66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727433;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=um/DqLF2qHf1l+s+ekFoaLxc1RdqTO1BzONHUBt2e+8=;
	b=k9LWLmr6LEI9FcYFce78BBHVdBHWLGpcC/c5OmrCUVfo2PBS6v20lFYfYMFdc9Y7/LCO
	 qTlXs0gFG72vkT5BgXxo9P8mXpNyB81uph+GPeJKSRCsGCZ7SpRxxiw5i2bvquLh78q9X
	 TJ9Jw+SSHB+ucqwfW8PrDgyq77cekyXhqC3qg+vivy0uxDPVuRnrLTAeBcy24MWSYJLo4
	 vxF9sDJPwYREPVip48WWb3iGUvIsWun9rLlF5G8ktUiUCHFoseYh7UJkoDEaCGs6O4frn
	 6PojX8GMdwSzl23uysxSvOqr86OwmjolStNJ8XB7uMyZfgjGuDAQPyRRjQHxU5P4yew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJ9NN9T7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9610606A336
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJ9NN9T7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0C81F000DC;
	Sun, 20 Dec 2026 00:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727433;
	bh=um/DqLF2qHf1l+s+ekFoaLxc1RdqTO1BzONHUBt2e+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jJ9NN9T7I5hHw3PsiNksQQh8kR2GwXojgBKRQnJb7HnxzakE7Nf8dvR7H9HU2qoP7
	 nrDMev+CNc+MXgm5iLbIYnqlEG+hbvSi2gfrY8DXz4MFitNP7GUJgSwJtOgcRoUZf8
	 mkgnroQjBtIs/NcKQC4WiZvTSSyRw4LhrahIIdMTAPjJq9aeOba2Gyq0YmkfmhDzE6
	 qnVhKFlm51Veb+gYsRi01YOZvdMbl6N3azca+2SSMnk3L7LtZmvHbMCiI1PM8DWRez
	 77K22L/C41StmydwNV1D+FRKRWkuifpWZykzxeRAWpMaWctsu3mFaw+Ou0JwqmqN7n
	 orvvMKvjfI7zQ==
Subject: Re: [PATCH net-next v12 04/14] net: ethernet: cortina: Normalize free
 queue pointers on rebuild
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:52 +0000
Message-ID: <179772743250.3147.402493702320335354@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-4-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-4-5734fa072481@kernel.org>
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

Critical: 0 · High: 0 (1) · Medium: 1 (2) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In this patch, the new retained-rptr floor in
  geth_resize_freeq() (`new_order = max_t(unsigned int, new_order,…
- [Low] The commit fixes a real out-of-bounds index but has no `Fixes:`
  tag.

Pre-existing issues:
- [High] geth_cleanup_freeq() runs `while (page_ref_count(gpage->page) >
  0) put_page(gpage->page);`.
- [Medium] At this commit, take an odd retained rptr with fpp_order = 1.
- [Medium] geth_freeq_alloc_map_page() overwrites the ring entries with
  the new page's DMA address and then reads `geth->freeq_ring[pn <<…
- [Low] gemini.h documents the TOE DMA queue size as "2^n, n = 6...12",
  while geth_resize_freeq() can program free-queue orders 13-15 into…

--

net: ethernet: cortina: Normalize free queue pointers on rebuild

This patch masks the software free queue page index in geth_fill_freeq()
to the active queue order. Before filling a rebuilt ring, it sets the
software write pointer from the hardware read pointer, which the hardware
keeps across the rebuild. It also keeps the free queue order in
geth_resize_freeq() large enough to contain that retained read pointer.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 2bd2bf64b0ecd..b09217de30208 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -921,6 +921,7 @@ static unsigned int geth_fill_freeq(struct gemini_ethernet *geth, bool refill)
>  
>  	rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
>  	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;
> +	pn &= m_pn;

[Severity: Low]
Should this patch carry a Fixes: tag?

Before this change, geth_fill_freeq() used the unmasked pn to index
geth->freeq_pages[pn] and then called page_ref_count(gpage->page). After
the queue was rebuilt at a smaller order with rptr retained, pn could
index past the num_freeq_pages entries. The unmasked computation appears
to date back to the original driver.

The commit message says "These are required companions when backporting
this series", but there is no anchor commit for backporters. Would this
tag fit:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

>  	epn = (rw.bits.rptr >> fpp_order) - 1;
>  	epn &= m_pn;

[ ... ]

> @@ -992,6 +994,10 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
>  		if (!geth_freeq_alloc_map_page(geth, pn))
>  			goto err_freeq_alloc;

[Severity: Medium]
This is a pre-existing issue, but does the replacement logic in
geth_freeq_alloc_map_page() unmap the wrong address?

It writes the new page's DMA address into the ring entries first. Only
after that does it read the ring entry back to find the old mapping:

drivers/net/ethernet/cortina/gemini.c:geth_freeq_alloc_map_page() {
    ...
	for (i = (1 << fpp_order); i > 0; i--) {
		freeq_entry->word2.buf_adr = mapping;
		freeq_entry++;
		mapping += frag_len;
	}

	/* If the freeq entry already has a page mapped, then unmap it. */
	gpage = &geth->freeq_pages[pn];
	if (gpage->page) {
		mapping = geth->freeq_ring[pn << fpp_order].word2.buf_adr;
		dma_unmap_single(geth->dev, mapping, frag_len, DMA_FROM_DEVICE);
    ...
	gpage->mapping = mapping;
    ...
}

When geth_fill_freeq() calls this to replace a page with
page_ref_count() > 1, it looks like the new mapping gets unmapped, and
with frag_len instead of PAGE_SIZE. The old page's mapping is leaked, and
gpage->mapping is taken from the reused iterator variable.

This appears to be fixed later in the series by "Correct free queue DMA
mappings". That patch keeps the page DMA base separate from the fragment
iterator and removes the invalid unmap.

>  
> +	/* Match the software pointer to the retained hardware pointer. */
> +	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
> +	SET_WPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG, rptr & (len - 1));
> +
>  	filled = geth_fill_freeq(geth, false);

[Severity: Medium]
This isn't a bug introduced by this patch, and the commit message lists
it as a known intermediate limitation. Still, can an odd retained rptr
leak a page here?

With fpp_order = 1 and an odd rptr, geth_fill_freeq(geth, false) starts
at:

	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;
	pn &= m_pn;

It then does page_ref_add(page, 1 << fpp_order) for the whole page. The
fragment just before rptr is never handed to hardware, so its reference
is never dropped.

Later, geth_freeq_alloc_map_page() replaces the page with only one
put_page(gpage->page). Would that page then never be freed?

This is fixed later in the series by "Preserve in-flight free queue
pages". There, geth_freeq_post_page() writes each fragment at
(wptr + i) & ring_mask, starting from wptr = rptr & (len - 1), and tracks
one reference per posted fragment.

>  	if (!filled)
>  		goto err_freeq_alloc;

[ ... ]

> @@ -1133,6 +1140,13 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
>  	}
>  
>  	new_order = min(15, ilog2(new_size - 1) + 1);
> +	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
> +	if (rptr >= BIT(15)) {
> +		dev_err_ratelimited(geth->dev, "invalid free queue read pointer %#x\n",
> +				    rptr);
> +		return -EIO;
> +	}
> +	new_order = max_t(unsigned int, new_order, fls(rptr));

[Severity: Medium]
Can this floor force a very large burst of GFP_ATOMIC allocations in this
intermediate state?

If the retained rptr is 2^14 or higher, fls(rptr) is 15 whatever
rx_pending was requested. geth_setup_freeq() then sizes everything from
freeq_order:

  - a 512 KiB coherent ring
  - a 16384-entry freeq_pages table
  - 16384 single pages (about 64 MiB), allocated one at a time

geth_resize_freeq()
  geth_setup_freeq()
    for (pn = 0; pn < pages; pn++)
      geth_freeq_alloc_map_page()
        alloc_page(GFP_ATOMIC)

This runs in process context under RTNL. On small-RAM Gemini boards the
GFP_ATOMIC allocations can dig into the atomic reserves. If they fail,
the shared free queue stays disabled.

The commit message documents this as temporary. Later in the series,
"Separate RX buffer capacity from free queue size" sizes page metadata
and posted buffers from freeq_buf_order. "Preserve in-flight free queue
pages" switches the initial fill to geth_fill_freeq(geth, GFP_KERNEL).
That leaves only the 512 KiB descriptor ring.

[Severity: Low]
This isn't a bug introduced by this patch, but the comment in gemini.h
gives the queue size range as:

/* TOE DMA Queue Size should be 2^n, n = 6...12
 * TOE DMA Queues are the following queue types:
 *		SW Free Queue, HW Free Queue,

Meanwhile, geth_resize_freeq() can lead geth_setup_freeq() to program
orders 13 to 15 into GLOBAL_SW_FREEQ_BASE_SIZE_REG.

The existing min(15, ...) clamp and rx_max_pending = 1 << 15 in
gmac_get_ringparam() already allowed this. The new fls(rptr) floor only
goes above 12 when rptr has already moved past 4095 in a ring of order 13
or more.

Is the header comment out of date, or does the hardware not support
orders above 12?

>  	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
>  		new_size, new_order);
>  	if (geth->freeq_ring && geth->freeq_order == new_order)

[Severity: High]
This is a pre-existing issue, but this rebuild path calls
geth_cleanup_freeq() whenever the order changes. Is the teardown loop
there safe for pages that are still held elsewhere?

drivers/net/ethernet/cortina/gemini.c:geth_cleanup_freeq() {
    ...
		mapping = geth->freeq_ring[pn << fpp_order].word2.buf_adr;
		dma_unmap_single(geth->dev, mapping, frag_len, DMA_FROM_DEVICE);

		gpage = &geth->freeq_pages[pn];
		while (page_ref_count(gpage->page) > 0)
			put_page(gpage->page);
    ...
}

This drops references still owned by in-flight skbs or RX queue entries.
It also keeps calling page_ref_count() on a page that the previous
put_page() may already have freed. Could this cause a use-after-free or
double free of those pages?

The unmap also uses frag_len, but the page was mapped with PAGE_SIZE.

This is fixed later in the series by "Preserve in-flight free queue
pages" and "Correct free queue DMA mappings". With those,
geth_freeq_release_pages() drops exactly gpage->fragments references plus
the base reference. It also unmaps PAGE_SIZE with DMA_ATTR_SKIP_CPU_SYNC.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org
