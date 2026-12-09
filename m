Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799009;
	b=FYNe9hx1OCucYIhvt6zcfG/ozCtbuOMWospnBPKVE5orJ9x9KFqurYovyaPgbfQtWSba
	 PaJ8z2myJGQmebf9fbF+Dn29Re/ek1+I+fN4M8mUlnL2EqoS00Qup9kP6kkBujqjO6pLD
	 tFt+wzvitWu3Jd0IhAt8hD04lK+uOabvRUC2z8HNtUh1pA4/TsJJ66h5yn8nrvKLERz0D
	 FBW7Z/nN512RPFhRZisTVlKSOX9VyDyGp/T/LHWZWXxKXK4ErDcT0GWUPKMGkUhILajoH
	 0Y39hap1ZeJiwYqdFJ3q5lftM7f8qpNGggPbGmhnQ9NVL4Sy4JZbu0gKcqx3MXG08nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799009;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qA2N2qaqVzp5dvq4FgRZw1Ng+JgDfeMwOHUVlCv9S0Q=;
	b=a6UbEJh6NkB1k5uc8Gmgc4uqOyu+wOZUL+Bn3L2Oixv4U6+qiAHnyj3xVaNAXKTCb7Vm
	 6Di4UtV6ieMhjHvirozis+yGbk3LsYSFofIgHqSK28JAKxlTVbvQhUx7jYJYIRWjjeJfZ
	 EDBcRzi/OmB4PzbpKbi495eNR/3GsTVMfVW/httjvopMFO66RoGMdxJe1V/rxOZo8LpHh
	 wQxjOy6BjZy4CKaEoirWjtAI3OKx7TdwSYBnclwHEx20elLlUHwnHd3dAgn4HFIMI8Rrb
	 ODF0JHnDQoTmRXxmAfONUbserO2FuyZcFYQ0NgPAjMqs+oFUse8vYGYxh52e8hbKnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZeAj7ff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CB6606A339
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZeAj7ff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2BD1F00A10;
	Wed,  9 Dec 2026 06:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799008;
	bh=qA2N2qaqVzp5dvq4FgRZw1Ng+JgDfeMwOHUVlCv9S0Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TZeAj7ffablJ92RKYNHK2UR/fELkAWy/EULdovPp0pfwkvsPHVQgjaes35er0FXcI
	 FfY3Pz4lp/Dcu+UU4sj2OilWxrDu3BoeBeYEJ3I+XA2ZWLcM+dvmPmm1AKEcLEw9SA
	 62NlqeAgqizzxQnjf4MeeQl2H2KzVjVudpO3WH7X4jM6dcUoMk3HpHfZeWb1QNApy7
	 NZBRtVGzztmcwxmx1SBOs/NpI+W4zmMls07JbTUBw3182fnfI3kBFFkb7YBDUkqAN6
	 ix0jjLBs7rnF/hTTm5bWV55hnk2LtdEwARy3cDM0mosvXUOrUB9a9CwDsAAtjuQy13
	 bRxPc0yWfuZ6g==
Subject: Re: [PATCH net-next v10 07/14] net: ethernet: cortina: Preserve
 in-flight free queue pages
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:07 +0000
Message-ID: <179679900785.3148.17603681748506276586@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-7-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-7-9edd2057429c@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Leaked page slots add up with nothing to reclaim them while a
  port is up, so they can eventually stop free-queue refill for good and…
- [Medium] geth_resize_freeq() now tears down and rebuilds the shared
  SWFQ on every open while the peer port is down, even when the geometry…
- [Medium] net: cortina: geth_setup_freeq() rebuilds freeq with
  GFP_ATOMIC on open
- [Medium] net: cortina: high-order kzalloc_objs() for freeq_pages in
  geth_setup_freeq()
- [Low] Missing Fixes: tag.

--

net: ethernet: cortina: Preserve in-flight free queue pages

This commit stops tying the Gemini free queue page metadata to free queue
ring positions. Metadata slots now come from a pool tracked by a bitmap,
and each posted fragment holds its own page reference. Each fragment is
claimed and DMA synced on its own, the page is unmapped once all of them
are claimed, and geth_resize_freeq() now rebuilds the queue whenever the
peer port is down.

> The following "Recycle claimed free queue pages" patch restores recycling
> independently of queue position. Backport both changes together with
> their prerequisites, including "Index free queue fragments with XArray".

[Severity: Low]
This isn't a bug, but since this asks for a backport, should the commit
carry a Fixes: tag and Cc: stable?

The code being replaced indexes page metadata by queue position. That
covers geth_freeq_alloc_map_page(geth, pn) and the refill path in
geth_fill_freeq() that replaces pages when the refcount is above one. Both
date back to the original driver, so the tag would be:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index f0feb82503aaa..a9f4f2951e58d 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -768,15 +773,32 @@ geth_freeq_mapping_index(const struct gemini_ethernet *geth,
>  	return (unsigned long)(mapping >> geth->freeq_frag_order);
>  }
>  
> -static struct page *geth_freeq_lookup(struct gemini_ethernet *geth,
> -				      dma_addr_t mapping,
> -				      unsigned int *page_offs)
> +static int geth_freeq_alloc_slot(struct gemini_ethernet *geth)
> +{
> +	unsigned int slot;
> +
> +	lockdep_assert_held(&geth->freeq_lock);
> +
> +	slot = find_first_zero_bit(geth->freeq_page_bitmap,
> +				   geth->num_freeq_pages);
> +	if (slot == geth->num_freeq_pages)
> +		return -ENOSPC;

[Severity: Medium]
Can leaked slots in this fixed pool eventually stop free queue refill on
both ports?

A slot is released only when geth_freeq_claim() drops gpage->fragments to
zero, or when geth_freeq_release_pages() runs at teardown. Some paths
never claim a fragment the hardware took from the SWFQ. For example,
gmac_rx() drops a zero DMA descriptor before any claim:

drivers/net/ethernet/cortina/gemini.c:gmac_rx() {
    ...
		if (!mapping) {
			if (net_ratelimit())
				netdev_err(netdev,
					   "rxq[%u]: HW BUG: zero DMA desc\n",
					   r);
			goto err_drop;
		}

		page = geth_freeq_claim(geth, mapping, &page_offs);
    ...
}

A "could not find mapping" miss on a corrupted address also leaves the
real fragment unclaimed. The commit message also mentions fragments that
"never returned a usable RX address".

Each such page keeps its slot, a page reference and its DMA mapping. While
the peer port is running, geth_resize_freeq() returns 0 or -EBUSY without
rebuilding. Leaked slots are therefore never returned while either port
stays up.

The pool from geth_freeq_page_slots() has a full ring plus both RX rings,
so unused RX ring capacity is the only headroom. Once leaks fill the whole
pool, geth_freeq_alloc_slot() returns -ENOSPC on every call. Each time,
geth_fill_freeq() maps a page, then unmaps and frees it, and stops without
logging:

		if (ret) {
			dma_unmap_single(geth->dev, page_mapping, PAGE_SIZE,
					 DMA_FROM_DEVICE);
			put_page(page);
			break;
		}

gmac_napi_poll() and gemini_port_irq_thread() ignore the return value. The
SWFQ would then drain and RX would stall on both ports until both
interfaces are taken down. Before this patch, a lost fragment only leaked
a page reference and never blocked refill.

The later "Recycle claimed free queue pages" and "Separate RX buffer
capacity from free queue size" patches don't seem to change this. A slot
whose fragments never reach zero is never added to freeq_recycle_bitmap.
At the end of the series, gmac_rx() still jumps to err_drop for zero
mappings without claiming.

[ ... ]

> @@ -1200,8 +1282,19 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
>  	new_order = max_t(unsigned int, new_order, fls(rptr));
>  	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
>  		new_size, new_order);
> -	if (geth->freeq_ring && geth->freeq_order == new_order)
> -		return 0;
> +	if (new_order <= PAGE_SHIFT - geth->freeq_frag_order)
> +		return -EINVAL;
> +
> +	/* Rebuild an idle queue to reclaim fragments which were never claimed. */
> +	if (geth->freeq_ring && other_running) {
> +		page_slots = geth_freeq_page_slots(geth, geth->freeq_order);
> +		if (geth->freeq_order >= new_order &&
> +		    geth->num_freeq_pages >= page_slots)
> +			return 0;
> +	}
> +
> +	if (other_running)
> +		return -EBUSY;

[Severity: Medium]
geth_setup_freeq() now runs on every gmac_open() and every RX
gmac_set_ringparam() while the peer port is down. On single-port boards
that is every time. Before this patch, the same-order check in
geth_resize_freeq() returned early and the existing pages were reused.

Every rebuild has to fill a full ring through geth_fill_freeq(). Any
shortfall against expected fails setup, and gmac_open() then returns an
error. All of those pages still come from geth_freeq_map_page(), which
calls alloc_page(GFP_ATOMIC). That allocation can't enter direct reclaim
and dips into the atomic reserves.

Under memory pressure, a routine ifdown/ifup can therefore fail where it
used to succeed. Even when it succeeds, it can take a ring's worth of
pages from the reserves, which is several hundred pages with the
default ring sizes.

The old setup path also used GFP_ATOMIC, but it had no choice because it
allocated under freeq_lock. geth_setup_freeq() runs in process context
under RTNL and already uses GFP_KERNEL for the ring, the metadata array
and the bitmap.

With this patch geth_freeq_map_page() is called outside freeq_lock. Could
geth_fill_freeq() and geth_freeq_map_page() take a gfp_t, so that
geth_setup_freeq() passes GFP_KERNEL while gmac_napi_poll() and
gemini_port_irq_thread() keep GFP_ATOMIC?

The xa_insert() in geth_freeq_add_page() still runs under freeq_lock.
It would need to stay GFP_ATOMIC unless the entries are reserved before
the lock is taken.

This is unchanged at the end of the series.

[Severity: Medium]
The same-order early return is gone. Every open of a port while the peer
is down now runs geth_cleanup_freeq() and geth_freeq_release_pages(). Is
it safe to free pages whose fragments the hardware already took from the
SWFQ but never returned in an RX descriptor?

geth_freeq_release_pages() unmaps and drops all references for every page
still in freeq_mappings:

		dma_unmap_single_attrs(geth->dev, gpage->mapping, PAGE_SIZE,
				       DMA_FROM_DEVICE,
				       DMA_ATTR_SKIP_CPU_SYNC);
		while (gpage->fragments) {
			put_page(page);
			gpage->fragments--;
		}
		put_page(page);

Nothing on the gmac_stop() -> gmac_open() path resets or drains the RX DMA
engine. gmac_stop_dma() only clears the enable bits:

	dma_ctrl.bits.rd_enable = 0;
	dma_ctrl.bits.td_enable = 0;
	writel(dma_ctrl.bits32, dma_ctrl_reg);

gmac_start_dma() only sets them again. The hardware does keep SWFQ state
across teardown: rptr is retained, and fls(rptr) is used to pick the new
order.

The RX DMA engine might also hold a buffer address it already fetched
from the SWFQ. In that case, could the next gmac_start_dma() let the
device write a frame into a page that is already unmapped and freed?

Without an IOMMU, a newly allocated page could even get the same DMA
address and match a new XArray entry.

Before this patch, a rebuild only happened on a real ring order change.
Now it happens on every single port down and up. The final code of the
series keeps this rebuild on every open.

[ ... ]

> @@ -1036,27 +1140,22 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
>  	}
>  
>  	/* Allocate page metadata referenced by the mapping index */
> -	geth->freeq_pages = kzalloc_objs(*geth->freeq_pages, pages);
> +	geth->freeq_pages = kzalloc_objs(*geth->freeq_pages, page_slots);
>  	if (!geth->freeq_pages)
>  		goto err_freeq;
> -	geth->num_freeq_pages = pages;
> -
> -	dev_info(geth->dev, "allocate %d pages for queue\n", pages);
> -	for (pn = 0; pn < pages; pn++) {
> -		spin_lock_irqsave(&geth->freeq_lock, flags);
> -		page = geth_freeq_alloc_map_page(geth, pn);
> -		spin_unlock_irqrestore(&geth->freeq_lock, flags);
> -		if (!page)
> -			goto err_freeq_alloc;
> -	}
> +	geth->freeq_page_bitmap = bitmap_zalloc(page_slots, GFP_KERNEL);
> +	if (!geth->freeq_page_bitmap)
> +		goto err_freeq_pages;
> +	geth->num_freeq_pages = page_slots;
>  
>  	/* Match the software pointer to the retained hardware pointer. */
>  	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
>  	SET_WPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG, rptr & (len - 1));
>  
> -	filled = geth_fill_freeq(geth, false);
> -	if (!filled)
> -		goto err_freeq_alloc;
> +	expected = len - (1 << fpp_order);
> +	filled = geth_fill_freeq(geth);
> +	if (filled != expected)
> +		goto err_freeq_bitmap;
>  
>  	qt.bits32 = readl(geth->base + GLOBAL_QUEUE_THRESHOLD_REG);
>  	qt.bits.swfq_empty = 32;

[Severity: Medium]
The freeq_pages array is only CPU-side metadata, but it is still
allocated physically contiguous with kzalloc_objs(), and this patch
makes it a lot bigger. struct gmac_queue_page grows from 8 to 12 bytes
on 32-bit Gemini. geth_freeq_page_slots() also adds both ports' RX ring
sizes on top of the free queue page count.

With both ports at the default RX ring size, page_slots goes from 1024
to 2048. The array grows from 8 KiB to 24 KiB, which is an order-3
allocation. With the advertised maximum of 32768 RX descriptors per
port, page_slots reaches 81920 and the array is 960 KiB, an order-8
allocation.

This runs from gmac_open() and gmac_set_ringparam() under RTNL, after
geth_resize_freeq() has already dropped the old queue with
geth_cleanup_freeq(). The rebuild now happens on every open while the
peer is down, so this is no longer a rare path.

On a fragmented low-memory Gemini board, the allocation can stall in
reclaim and compaction while holding RTNL. It can also fail with -ENOMEM
even though plenty of order-0 memory is free, and the port then fails to
open.

The array is never handed to the hardware. Could it be allocated with
kvzalloc_objs() instead, and freed with kvfree() in geth_cleanup_freeq()
and in the geth_setup_freeq() error path?

The later patches in the series reduce the slot count on small systems,
but freeq_pages is still allocated with kzalloc_objs() at the end of the
series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org
