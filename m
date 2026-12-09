Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799007;
	b=G7C18wzOJd/C1yHbQsG/jBVU6iFKaUXeJLc5cezquMOQHmOWNfgTWqUBwtoiYbkfWC0z
	 VYw7uqTk1vA/t7McUrlwC5vySQ+1cigwBtsVcS/7DAiPvbH3Ev+WcV8BEzwAcWb0tEN8F
	 LlsICnfdpTeAm/BZPKW4Jxxo2cp4Ai/K/NnIMLtF19gg35b1TZC4plcc6jT8+sM2vmnVu
	 PzfWIqnXWIrAeBxZ+iHV96Mq1J15DCohLSfz85/midFrb813zG0SoW/S2dzuAE+zla/Ut
	 YXDvLzVQwSK3rhpzm3xobhx+Xo2Xce7MIu3Dkn4ga0Od+FLc2HIMA36LgF3d5mdQ18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799007;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WyHRAejZZ1+XDWv3lr8LZ6XFC/7j1zKEiPUN2uQ9HzU=;
	b=3WysL4HPgNxoFRMEXFxAHl05KzmNmwztm2T6xfKFSEos+85tljXRVH1ME32FY22wUWrg
	 6StVqSYfgZOylAL7r5rm8FjewFJZXUvfYsCNYOsTlJnpIpJBs6Htvl+3b6Kqfqjr9ZEk0
	 YnxtTDW0bnGcChbMEk6fp1dQnY3yth9xrV4XKr72Mrn9TT9KIbxH5cByKj4oyXd+if4CI
	 9esPWHch+PEl4TrNqJs5bx+UGDlMq+aa/MtyUOqePvXr04hCb6Q7SntuXlVJO7N8LETLh
	 wXnmq4eHEs97s4CDhOl4kEp4axYZI+u2f7KUcjGwbtczzUPkCffSdwCFLlft/jdgSJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E69yFdcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC304606A33B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E69yFdcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08D1A1F00936;
	Wed,  9 Dec 2026 06:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799007;
	bh=WyHRAejZZ1+XDWv3lr8LZ6XFC/7j1zKEiPUN2uQ9HzU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E69yFdcgJDUcTn3EHCkL9RuOblScSyB3XwfdrExCpGzCzVleMG7W8PJwFmaDk+w2d
	 QvZ9pZdRHn9eeQG4OH/qGKk0lgaX3kc1YHrTJ5nBFpj8zFq3B2oeZjH7wrLUv6PZmP
	 2qcO+9i6EPdeUvXgBEZ6KCmpRyDFxCNHeXvLEwKbVQDv3YVSfwdYPepRZN0sv30yha
	 vJeaikeJMwVPcHM1yHmwrSISnSzCl2CPiosfxR8euzVD3vwblTBt1hFnya4pfxUb6D
	 ZTmShqNP32oEoKtfGBN/yD7cOEQXqyzW5GpdRwLlUFesz2wg4o2VNWd/Hm4voG28PN
	 Z/WWecyJtpBgA==
Subject: Re: [PATCH net-next v10 05/14] net: ethernet: cortina: Correct free
 queue DMA mappings
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:06 +0000
Message-ID: <179679900652.3148.2051014402949930497@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-5-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-5-9edd2057429c@kernel.org>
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

- [Low] This commit fixes long-standing RX free queue bookkeeping bugs,
  all of which date from the original driver commit 4d5ae32f5e1e ("net:…
- [Low] geth_freeq_lookup() now runs a linear scan over all
  geth->num_freeq_pages entries while holding geth->freeq_lock with…

Pre-existing issues:
- [High] geth_cleanup_freeq() does `while (page_ref_count(gpage->page) >
  0) put_page(gpage->page);` for every slot.
- [Medium] geth_fill_freeq() replaces a slot when page_ref_count(page) >
  1, which can mean fragments of the old page are still in flight in a…
- [Medium] geth_freeq_lookup() validates only the fragment start: inside
  a current freeq page and frag_len-aligned.
- [Medium] At this commit, freeq pages stay DMA_FROM_DEVICE-mapped for
  their whole life.
- [Low] geth_freeq_lookup() was rewritten by this patch but keeps the
  comment "Look up a ring buffer page from virtual mapping" (line 780).

--

net: ethernet: cortina: Correct free queue DMA mappings

This commit keeps the free queue page DMA base separate from the fragment
iterator and drops the invalid replacement unmap. It also replaces the
"mapping + PAGE_SIZE" lookup with a locked geth_freeq_lookup() that
derives fragment offsets from the saved DMA base, and rejects mappings
that do not fit in the 32-bit hardware descriptors.

> The locked linear scan is temporary: the following "Index free queue
> fragments with XArray" patch removes it. Backport this change together
> with that patch, "Preserve in-flight free queue pages" and "Recycle
> claimed free queue pages", which complete the mapping lifetime and DMA
> synchronization fixes.

[Severity: Low]
This asks for a backport together with three other patches, but there is
no Fixes: tag or Cc: stable. All of the bookkeeping being corrected here
appears to come from the original driver commit:

- the advanced iterator saved as gpage->mapping
- the re-read of buf_adr followed by dma_unmap_single(..., frag_len, ...)
- the mapping + PAGE_SIZE lookup in gmac_rx() and gmac_cleanup_rxq()

Should this patch, and the follow-up fixes it depends on, carry:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

so the stable tooling can identify the group?

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index bd3afb1082a00..d7a2a3766a9dc 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -759,32 +759,43 @@ static int gmac_setup_rxq(struct net_device *netdev)
>  	return 0;
>  }
>  
> -static struct gmac_queue_page *
> -gmac_get_queue_page(struct gemini_ethernet *geth,
> -		    struct gemini_ethernet_port *port,
> -		    dma_addr_t addr)
> +static struct page *geth_freeq_lookup(struct gemini_ethernet *geth,
> +				      dma_addr_t mapping,
> +				      unsigned int *page_offs)
>  {

[ ... ]

> -	/* Only look for even pages */
> -	mapping = addr & PAGE_MASK;
> -
> +	spin_lock_irqsave(&geth->freeq_lock, flags);
>  	if (!geth->freeq_pages) {
>  		dev_err_ratelimited(geth->dev,
>  				    "try to get page with no page list\n");
> -		return NULL;
> +		goto unlock;
>  	}
>  
>  	/* Look up a ring buffer page from virtual mapping */

[Severity: Low]
This is a pre-existing issue, but since geth_freeq_lookup() is being
rewritten, should this comment still say "virtual mapping"?

The loop compares the DMA address the hardware returned in
rx->word2.buf_adr against gpage->mapping. The struct gmac_queue_page
kernel-doc calls that field "the dma address handle", and the comment in
geth_freeq_alloc_map_page() calls the same value a "physical address".

The comment goes away later in the series, when geth_freeq_claim()
replaces this lookup.

>  	for (i = 0; i < geth->num_freeq_pages; i++) {
>  		gpage = &geth->freeq_pages[i];
> -		if (gpage->mapping == mapping)
> -			return gpage;
> +		if (!gpage->page || mapping < gpage->mapping)
> +			continue;
> +
> +		page_mapping = gpage->mapping;
> +		if (mapping - page_mapping > PAGE_SIZE - frag_len ||
> +		    ((mapping - page_mapping) & (frag_len - 1)))
> +			continue;
> +
> +		page = gpage->page;
> +		*page_offs = mapping - page_mapping;
> +		break;
>  	}

[Severity: Low]
This loop now runs with freeq_lock held and local interrupts disabled.
gmac_rx() calls it once per RX descriptor in NAPI, and gmac_cleanup_rxq()
calls it in a loop.

With freeq_order up to 15 and two fragments per page, can a single lookup
walk up to 16384 freeq_pages entries with hardirqs off? Meanwhile the
other port's NAPI and geth_fill_freeq() would spin on the same lock.

The commit message says the scan is temporary. The following "Index free
queue fragments with XArray" patch replaces it with a single xa_load() in
geth_freeq_claim(), so this only affects the intermediate state.

[ ... ]

> @@ -868,31 +888,25 @@ static struct page *geth_freeq_alloc_map_page(struct gemini_ethernet *geth,
>  	 */
>  	frag_len = 1 << geth->freeq_frag_order; /* Usually 2048 */
>  	fpp_order = PAGE_SHIFT - geth->freeq_frag_order;
> +	gpage = &geth->freeq_pages[pn];
> +	if (gpage->page)
> +		put_page(gpage->page);
> +
> +	/* Then put our new mapping into the page table */
> +	gpage->mapping = page_mapping;
> +	gpage->page = page;

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to fragments
of the old page that are still in flight at this point?

geth_fill_freeq() only calls geth_freeq_alloc_map_page() when
page_ref_count(page) > 1. That can mean a port RX queue still holds
descriptors that point into the old page.

Here the old page's base reference is dropped and gpage->mapping and
gpage->page are overwritten. The old PAGE_SIZE DMA_FROM_DEVICE mapping is
not unmapped, and its address is not kept anywhere.

geth_freeq_lookup() only matches each slot's current gpage->mapping, so
for those descriptors:

gmac_rx()
  geth_freeq_lookup() returns NULL
  goto err_drop    /* page == NULL, so no put_page() */

The frame is dropped, and the per-fragment reference added by
page_ref_add() in geth_fill_freeq() is never released.
gmac_cleanup_rxq() skips the put the same way. geth_cleanup_freeq() only
unmaps the current slot mappings, so the old streaming mapping leaks too.

The commit message defers this: "The replaced mapping cannot be released
until its in-flight fragments have been claimed, which is handled with
their lifetime later in the series". "Preserve in-flight free queue
pages" and "Recycle claimed free queue pages" address it.

At this commit, though, are the "could not find mapping" drops described
above fixed only for the new page, and not for the replaced page's
in-flight fragments?

> +
>  	freeq_entry = geth->freeq_ring + (pn << fpp_order);

[ ... ]

> -
> -	/* If the freeq entry already has a page mapped, then unmap it. */
> -	gpage = &geth->freeq_pages[pn];
> -	if (gpage->page) {
> -		mapping = geth->freeq_ring[pn << fpp_order].word2.buf_adr;
> -		dma_unmap_single(geth->dev, mapping, frag_len, DMA_FROM_DEVICE);

[Severity: Medium]
This is a pre-existing issue, but with this unmap gone, is any cache
maintenance left on the refill path?

At this commit, freeq pages stay DMA_FROM_DEVICE mapped for their whole
life:

- geth_fill_freeq() reposts a page with page_ref_add() whenever
  page_ref_count() is 1, with no dma_sync_single_for_device().
- gmac_rx() passes fragments to skb_fill_page_desc() with no
  dma_sync_single_range_for_cpu().
- gemini.c has no dma_sync_* calls at all at this point.

On non-coherent configurations, could the CPU read stale cache lines from
the stack's handling of an earlier packet in a recycled page, instead of
what the GMAC wrote? With swiotlb bouncing, the data would never be
copied back from the bounce buffer.

A later commit in the series says CPU sync is a no-op on the FA526, so
the practical impact on Gemini may be limited. Later in the series,
geth_freeq_claim() adds dma_sync_single_range_for_cpu() for each claimed
fragment, and geth_freeq_post_page() adds dma_sync_single_for_device()
when recycling.

[ ... ]

> @@ -1056,12 +1067,10 @@ static void geth_cleanup_freeq(struct gemini_ethernet *geth)
>  
>  	for (pn = 0; pn < pages; pn++) {
>  		struct gmac_queue_page *gpage;
> -		dma_addr_t mapping;
> -
> -		mapping = geth->freeq_ring[pn << fpp_order].word2.buf_adr;
> -		dma_unmap_single(geth->dev, mapping, frag_len, DMA_FROM_DEVICE);
>  
>  		gpage = &geth->freeq_pages[pn];
> +		dma_unmap_single(geth->dev, gpage->mapping, PAGE_SIZE,
> +				 DMA_FROM_DEVICE);
>  		while (page_ref_count(gpage->page) > 0)
>  			put_page(gpage->page);

[Severity: High]
This isn't a bug introduced by this patch, but can this loop drop page
references that the driver does not own?

skbs still queued in sockets can hold references to pages whose earlier
fragments were delivered to the stack. Looping until page_ref_count()
reaches zero puts those references too.

Once the page is freed, the loop condition reads page_ref_count() on a
freed struct page. If the allocator has already given the page to someone
else with refcount 1, the next iteration would call put_page() on an
unrelated page.

This can happen at runtime through geth_resize_freeq(), from ndo_open or
ethtool set_ringparam with both ports down, while previously received
skbs are still alive.

"Preserve in-flight free queue pages" later replaces this loop with
geth_freeq_release_pages(). That function puts exactly gpage->fragments
references plus the base reference.

[ ... ]

> @@ -1576,14 +1582,12 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
>  			goto err_drop;
>  		}
>  
> -		/* Freeq pointers are one page off */
> -		gpage = gmac_get_queue_page(geth, port, mapping + PAGE_SIZE);
> -		if (!gpage) {
> +		page = geth_freeq_lookup(geth, mapping, &page_offs);
> +		if (!page) {
>  			dev_err_ratelimited(geth->dev,
>  					    "could not find mapping\n");
>  			goto err_drop;
>  		}
> -		page = gpage->page;

[Severity: Medium]
This is a pre-existing issue, but geth_freeq_lookup() only validates where
the fragment starts. Is frag_len ever checked against the space left in
the page before the fragment is attached?

Further down in gmac_rx():

		frag_len = word0.bits.buffer_size;
		...
			page_offs += NET_IP_ALIGN;
			frag_len -= NET_IP_ALIGN;
		...
		if (word3.bits32 & EOF_BIT)
			frag_len = frame_len - skb->len;
		...
		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);

The subtraction of NET_IP_ALIGN wraps if buffer_size is below 2. The
frame_len - skb->len calculation wraps if earlier fragments already
exceed byte_count.

Could a malformed descriptor then make an skb frag run past the posted
2 KiB fragment into a sibling fragment the device may still own, or past
the page into adjacent memory?

"Validate RX fragment lengths" later in the series adds these checks
before skb_fill_page_desc().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org
