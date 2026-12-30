Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673191;
	b=uF7e6njQ6GOEtim/VzQKpknBswzHtUFYD8dQJ3EqUSB4DdquA+g0Y1QmH95xF5dgU1xE
	 FDGM0cT2Os18uCcQNWrIsOf2ZFrW2yaeM5wDBV35r1tuTDwCsLIxo25pYlHJk229/ztnS
	 aMxhtTCem4rCruafzqe9+yeklTeix5pfSIaiTu+CanXuJVJCxyjoI93r1fnNHmOn6K3Eb
	 Y6+uHXicmleeVRp0xXoRp8oFQmJtd+MXmXFFHc4v16hrxCf7n2hUFGsHU5YePH+XDllg0
	 6cvL1jW9w4YXWsafV7hq05whRlB5Vi9pBNOLPLekWAy4Nb0NSjKypmvJ7i5GPKDjccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673191;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=FdzC21dzNA651GNHV1K7Ad5cMFRXN+sx1QMfODi4pMw=;
	b=xz+Lrc9+zHzdcRxIx+/Lusb3EghyPNAvuoTjvStzQHNX/Ums3qGuQ0oMs+Lur2lQz+Sm
	 EAARTVwQYJbdCJa0euDNmUh8TV4fQ+/m5snGbjhJYKwzHV/vJrKqmxUppihQtMu2AHfvH
	 W9utDam6INsVvu/trOau55q1JQ4GbuKhJb1+3qn51mxxfDHGufKzooP8g9fHzJhV0FoFt
	 WCCkE5blnzD5ctlq0ZRVQC/KlXexXygPEeEEfTiQ6PkBww1Ihc7sckML5SwgmOeXaWtqP
	 h0QBCAEq1q63x5e+PsYAC0WMVlbNlKkt9jbqkRDgmiHg95tsYdFViDGELSRNR3qq+rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wm8SeOsF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C922606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wm8SeOsF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14A5F1F000DA;
	Wed, 30 Dec 2026 23:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673190;
	bh=FdzC21dzNA651GNHV1K7Ad5cMFRXN+sx1QMfODi4pMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Wm8SeOsFfYvm5mO09jAh4K4JUDgAQj8d2MA77z2lvQQw1RVAn+Q7lQbmUEhSGY0u1
	 PSmpkSLjc0t3REe94uwNvoDpnY/tRll727a8zwMMC6K+9lQmIRMnlxeRzXxJ0811ru
	 lVxvuCSzYyKWDjEV0cnpi6sUPa0+raRZcWx0IPVm1j1qofppK5QkQd05IP8U0MuWbS
	 x4p+IJK8IGIdHRslgPJMTr3SaeLmXE/94N69Eg9QBZsyHxLnWD+Yfpidc/MpXFMGxv
	 QBQmYZsnPR9fgpvQAa0GJzh+yBgUBJ6jIgTXpuYNSoTx6he/j6Vci2GrtwFY6Rd9Lv
	 Ww4QMV/caUB1A==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:26:10 +0100
Subject: [PATCH net-next v13 07/14] net: ethernet: cortina: Preserve
 in-flight free queue pages
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-gemini-ethernet-fixes-3-v13-7-b94cbc2739db@kernel.org>
References: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
In-Reply-To: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
To: Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

The software free queue and the two per-port RX queues have independent
lifetimes. A free queue ring position becomes reusable once hardware has
taken its buffer address, but the resulting RX descriptor can remain
unprocessed for longer.

With the default 2K fragments, the sequence is:

1. Free queue entries 2n and 2n + 1 contain the first and second halves
   of page A.
2. Hardware consumes those entries and copies their DMA addresses into RX
   descriptors, potentially in the RX queues of different ports.
3. The free queue read pointer advances, making entries 2n and 2n + 1
   available for refill.
4. NAPI may not yet have processed the RX descriptors referring to page A,
   so their DMA-to-page association must remain valid.
5. Refilling the same free queue positions with page B must therefore not
   replace the metadata describing page A.

The driver currently indexes page metadata by free queue position. Step 5
therefore overwrites page A's association with page B. When NAPI later
processes an old descriptor containing page A's DMA address, the driver can
no longer find the mapping. This may explain long-standing reports of the
driver failing to find RX mappings.

This is not just caused by splitting a 4K page into two 2K
fragments: the metadata would also have to outlive its free queue
position with one full-page buffer per entry, but the 2K split makes
the lifetime more involved because the two halves of one page are
independently consumed and may be waiting in different port RX queues.
The page cannot be unmapped until both fragment references have been
claimed.

Keep free queue positions in descriptor units when posting pages. The
retained hardware pointer need not be aligned to the number of fragments
per page; rounding it down would place one fragment behind the hardware
read pointer and retain its mapping and reference until teardown. Wrap
individual descriptor entries instead.

Allocate page metadata slots independently of free queue positions and
track occupied slots with a bitmap. Keep each exact fragment DMA address in
the XArray until software claims its descriptor.

The pages use streaming DMA_FROM_DEVICE mappings. Synchronize each
fragment when claimed and unmap the page with DMA_ATTR_SKIP_CPU_SYNC after
both are claimed. This has no known visible effect on Gemini's FA526,
where CPU sync is currently a no-op, but follows the DMA API and avoids
resynchronizing a sibling on other implementations. During teardown,
synchronize only fragments still owned by hardware.

Give each posted fragment its own page reference. Queue and error cleanup
can then release precisely the outstanding hardware references without
dropping references held by delivered skbs.

Allocate and DMA-map each candidate page before taking the free queue
lock, then re-read the hardware pointers and publish one complete page at
a time. The old refill path reused pages by queue position and only
allocated replacements once the queued fill fell to 64 descriptors or
fewer. This change allocates replacements to fill the ring, but limits
each call to one usable ring's worth of fragments and a finite number of
iterations.
The iteration allowance covers the metadata slots and one ring of pages,
so later recycling retries remain bounded too, independently of hardware
progress.

The following "Recycle claimed free queue pages" patch restores recycling
independently of queue position. Backport both changes together with
their prerequisites, including "Index free queue fragments with XArray".

Size the metadata pool for the shared free queue and both registered RX
rings. Include that capacity in resize decisions and roll back rejected
RX ring changes. Use kvzalloc_objs() for CPU-only metadata so large rings
do not require high-order physically contiguous allocations.

Pass GFP_KERNEL for initial page allocation outside the free queue lock;
NAPI and IRQ-thread refills retain GFP_ATOMIC. XArray insertion under the
lock remains GFP_ATOMIC in either case.

Reuse queues with matching geometry and sufficient metadata capacity.
Retain a sufficiently large queue while the peer is running or an RX
drain is pending, since neither permits rebuilding the shared queue.

Disabling RX DMA does not abort a frame stalled on an empty free queue.
Refill the queue and wait for rdBusy to clear before collecting the
last RX descriptors. On timeout, keep both rings mapped and retry on
open or resize. On removal, try a port reset before the final drain.

On a D-Link DIR-685 (SL3516c3), forced starvation with 512-byte and
1 KiB buffers left DMA busy at four stops. Cleanup claimed all 11 late
descriptors after DMA went idle. Both resize and reopen recovered
after forced timeouts.

With NAPI disabled, filling the default RX queue to 63 of 64 entries
with 512-byte and 2 KiB buffers did not leave DMA busy at shutdown.

If hardware consumes fragments without returning usable DMA addresses,
their slots remain occupied. Repeated losses can eventually exhaust
the metadata pool and prevent further refill on both ports. Diagnose
exhaustion rather than reclaiming buffers whose ownership is unknown.

Reject queue geometries that cannot post one complete page before tearing
down the existing queue. Require the initial fill to populate every usable
queue entry. If mapping or metadata allocation stops the fill early,
rewind the hardware write pointer, release the partial population and fail
setup.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 449 +++++++++++++++++++++++-----------
 drivers/net/ethernet/cortina/gemini.h |   1 +
 2 files changed, 302 insertions(+), 148 deletions(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 97fdd0b854b1..7cc8ab5c4e2c 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -14,6 +14,7 @@
  * Gary Chen & Ch Hsu Storlink Semiconductor
  */
 #include <linux/kernel.h>
+#include <linux/bitmap.h>
 #include <linux/init.h>
 #include <linux/module.h>
 #include <linux/net.h>
@@ -22,8 +23,10 @@
 #include <linux/spinlock.h>
 #include <linux/slab.h>
 #include <linux/dma-mapping.h>
+#include <linux/circ_buf.h>
 #include <linux/cache.h>
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
 #include <linux/reset.h>
 #include <linux/clk.h>
 #include <linux/rtnetlink.h>
@@ -90,11 +93,13 @@ MODULE_PARM_DESC(debug, "Debug level (0=none,...,16=all)");
 /**
  * struct gmac_queue_page - page buffer per-page info
  * @page: the page struct
- * @mapping: the dma address handle
+ * @mapping: DMA address of the first fragment
+ * @fragments: number of fragments not yet claimed from the hardware
  */
 struct gmac_queue_page {
 	struct page *page;
 	dma_addr_t mapping;
+	unsigned int fragments;
 };
 
 struct gmac_txq {
@@ -163,6 +168,7 @@ struct gemini_ethernet {
 	struct gemini_ethernet_port *port1;
 	bool initialized;
 	bool removing;
+	unsigned int rx_pending; /* Ports still draining RX DMA */
 
 	spinlock_t	irq_lock; /* Locks IRQ-related registers */
 	unsigned int	freeq_order;
@@ -172,6 +178,7 @@ struct gemini_ethernet {
 	struct gmac_queue_page	*freeq_pages;
 	struct xarray	freeq_mappings;
 	unsigned int	num_freeq_pages;
+	unsigned long	*freeq_page_bitmap;
 	spinlock_t	freeq_lock; /* Locks queue from reentrance */
 };
 
@@ -774,15 +781,35 @@ geth_freeq_mapping_index(const struct gemini_ethernet *geth,
 	return (unsigned long)(mapping >> geth->freeq_frag_order);
 }
 
-static struct page *geth_freeq_lookup(struct gemini_ethernet *geth,
-				      dma_addr_t mapping,
-				      unsigned int *page_offs)
+static int geth_freeq_alloc_slot(struct gemini_ethernet *geth)
+{
+	unsigned int slot;
+
+	lockdep_assert_held(&geth->freeq_lock);
+
+	slot = find_first_zero_bit(geth->freeq_page_bitmap,
+				   geth->num_freeq_pages);
+	if (slot == geth->num_freeq_pages) {
+		dev_warn_ratelimited(geth->dev,
+				     "RX page metadata slots exhausted\n");
+		return -ENOSPC;
+	}
+
+	__set_bit(slot, geth->freeq_page_bitmap);
+
+	return slot;
+}
+
+static struct page *geth_freeq_claim(struct gemini_ethernet *geth,
+				     dma_addr_t mapping,
+				     unsigned int *page_offs)
 {
 	unsigned int frag_len = 1 << geth->freeq_frag_order;
 	struct gmac_queue_page *gpage;
 	unsigned long index;
 	unsigned long flags;
 	dma_addr_t page_mapping;
+	unsigned int slot;
 	struct page *page;
 	bool valid;
 
@@ -790,7 +817,7 @@ static struct page *geth_freeq_lookup(struct gemini_ethernet *geth,
 
 	spin_lock_irqsave(&geth->freeq_lock, flags);
 	gpage = xa_load(&geth->freeq_mappings, index);
-	if (!gpage || !gpage->page)
+	if (!gpage || !gpage->page || !gpage->fragments)
 		goto err_unlock;
 
 	page = gpage->page;
@@ -801,6 +828,21 @@ static struct page *geth_freeq_lookup(struct gemini_ethernet *geth,
 	if (!valid)
 		goto err_unlock;
 
+	dma_sync_single_range_for_cpu(geth->dev, page_mapping,
+				      mapping - page_mapping, frag_len,
+				      DMA_FROM_DEVICE);
+	xa_erase(&geth->freeq_mappings, index);
+	if (!--gpage->fragments) {
+		slot = gpage - geth->freeq_pages;
+		dma_unmap_single_attrs(geth->dev, page_mapping, PAGE_SIZE,
+				       DMA_FROM_DEVICE,
+				       DMA_ATTR_SKIP_CPU_SYNC);
+		gpage->page = NULL;
+		gpage->mapping = 0;
+		__clear_bit(slot, geth->freeq_page_bitmap);
+		put_page(page);
+	}
+
 	*page_offs = mapping - page_mapping;
 	spin_unlock_irqrestore(&geth->freeq_lock, flags);
 	return page;
@@ -847,7 +889,7 @@ static void gmac_cleanup_rxq(struct net_device *netdev)
 		if (!mapping)
 			continue;
 
-		page = geth_freeq_lookup(geth, mapping, &page_offs);
+		page = geth_freeq_claim(geth, mapping, &page_offs);
 		if (!page) {
 			dev_err(geth->dev, "could not find page\n");
 			continue;
@@ -860,32 +902,22 @@ static void gmac_cleanup_rxq(struct net_device *netdev)
 			  port->rxq_ring, port->rxq_dma_base);
 }
 
-static struct page *geth_freeq_alloc_map_page(struct gemini_ethernet *geth,
-					      int pn)
+static int geth_freeq_map_page(struct gemini_ethernet *geth,
+			       struct page **pagep,
+			       dma_addr_t *page_mappingp, gfp_t gfp)
 {
-	struct gmac_rxdesc *freeq_entry;
-	struct gmac_queue_page *gpage;
-	unsigned int fpp_order;
-	unsigned int fragments;
-	unsigned int frag_len;
 	dma_addr_t page_mapping;
-	dma_addr_t mapping;
 	struct page *page;
-	int ret;
-	int i;
 
-	lockdep_assert_held(&geth->freeq_lock);
-
-	/* First allocate and DMA map a single page */
-	page = alloc_page(GFP_ATOMIC);
+	page = alloc_page(gfp);
 	if (!page)
-		return NULL;
+		return -ENOMEM;
 
 	page_mapping = dma_map_single(geth->dev, page_address(page),
 				      PAGE_SIZE, DMA_FROM_DEVICE);
 	if (dma_mapping_error(geth->dev, page_mapping)) {
 		put_page(page);
-		return NULL;
+		return -ENOMEM;
 	}
 	if (page_mapping > U32_MAX - (PAGE_SIZE - 1)) {
 		dev_err_ratelimited(geth->dev,
@@ -893,9 +925,35 @@ static struct page *geth_freeq_alloc_map_page(struct gemini_ethernet *geth,
 		dma_unmap_single(geth->dev, page_mapping, PAGE_SIZE,
 				 DMA_FROM_DEVICE);
 		put_page(page);
-		return NULL;
+		return -EOVERFLOW;
 	}
 
+	*pagep = page;
+	*page_mappingp = page_mapping;
+
+	return 0;
+}
+
+static int geth_freeq_add_page(struct gemini_ethernet *geth, unsigned int wptr,
+			       struct page *page, dma_addr_t page_mapping)
+{
+	struct gmac_rxdesc *freeq_entry;
+	struct gmac_queue_page *gpage;
+	unsigned int ring_mask;
+	unsigned int fpp_order;
+	unsigned int fragments;
+	unsigned int frag_len;
+	dma_addr_t mapping;
+	int ret;
+	int slot;
+	int i;
+
+	lockdep_assert_held(&geth->freeq_lock);
+
+	slot = geth_freeq_alloc_slot(geth);
+	if (slot < 0)
+		return slot;
+
 	/* The assign the page mapping (physical address) to the buffer address
 	 * in the hardware queue. PAGE_SHIFT on ARM is 12 (1 page is 4096 bytes,
 	 * 4k), and the default RX frag order is 11 (fragments are up 20 2048
@@ -905,8 +963,11 @@ static struct page *geth_freeq_alloc_map_page(struct gemini_ethernet *geth,
 	frag_len = 1 << geth->freeq_frag_order; /* Usually 2048 */
 	fpp_order = PAGE_SHIFT - geth->freeq_frag_order;
 	fragments = 1 << fpp_order;
+	ring_mask = (1 << geth->freeq_order) - 1;
 
-	gpage = &geth->freeq_pages[pn];
+	gpage = &geth->freeq_pages[slot];
+	gpage->page = page;
+	gpage->mapping = page_mapping;
 	for (i = 0; i < fragments; i++) {
 		mapping = page_mapping + i * frag_len;
 		ret = xa_insert(&geth->freeq_mappings,
@@ -915,33 +976,22 @@ static struct page *geth_freeq_alloc_map_page(struct gemini_ethernet *geth,
 		if (ret)
 			goto err_mappings;
 	}
+	gpage->fragments = fragments;
+	page_ref_add(page, fragments);
 
-	if (gpage->page) {
-		for (i = 0; i < fragments; i++) {
-			mapping = gpage->mapping + i * frag_len;
-			xa_erase(&geth->freeq_mappings,
-				 geth_freeq_mapping_index(geth, mapping));
-		}
-		put_page(gpage->page);
-	}
-
-	/* Then put our new mapping into the page table */
-	gpage->mapping = page_mapping;
-	gpage->page = page;
-
-	freeq_entry = geth->freeq_ring + (pn << fpp_order);
-	dev_dbg(geth->dev, "allocate page %d fragment length %d fragments per page %d, freeq entry %p\n",
-		pn, frag_len, (1 << fpp_order), freeq_entry);
+	dev_dbg(geth->dev,
+		"post page at entry %u fragment length %u fragments per page %u\n",
+		wptr, frag_len, fragments);
 	mapping = page_mapping;
-	for (i = (1 << fpp_order); i > 0; i--) {
+	for (i = 0; i < fragments; i++) {
+		freeq_entry = geth->freeq_ring + ((wptr + i) & ring_mask);
 		freeq_entry->word2.buf_adr = mapping;
-		freeq_entry++;
 		mapping += frag_len;
 	}
-	dev_dbg(geth->dev, "page %d, DMA addr: %pad, page %p\n",
-		pn, &page_mapping, page);
+	dev_dbg(geth->dev, "DMA addr: %pad, page %p\n",
+		&page_mapping, page);
 
-	return page;
+	return 0;
 
 err_mappings:
 	while (i--) {
@@ -949,88 +999,148 @@ static struct page *geth_freeq_alloc_map_page(struct gemini_ethernet *geth,
 		xa_erase(&geth->freeq_mappings,
 			 geth_freeq_mapping_index(geth, mapping));
 	}
-	dma_unmap_single(geth->dev, page_mapping, PAGE_SIZE,
-			 DMA_FROM_DEVICE);
-	put_page(page);
-	return NULL;
+	gpage->page = NULL;
+	gpage->mapping = 0;
+	__clear_bit(slot, geth->freeq_page_bitmap);
+	return ret;
 }
 
 /**
  * geth_fill_freeq() - Fill the freeq with empty fragments to use
  * @geth: the ethernet adapter
- * @refill: whether to reset the queue by filling in all freeq entries or
- * just refill it, usually the interrupt to refill the queue happens when
- * the queue is half empty.
+ * @gfp: allocation flags for candidate pages, allocated outside the queue lock
+ *
+ * Usually the interrupt to refill the queue happens when the queue is half
+ * empty.
  */
-static unsigned int geth_fill_freeq(struct gemini_ethernet *geth, bool refill)
+static unsigned int geth_fill_freeq(struct gemini_ethernet *geth, gfp_t gfp)
 {
 	unsigned int fpp_order = PAGE_SHIFT - geth->freeq_frag_order;
+	unsigned int fragments = 1 << fpp_order;
+	unsigned int len = 1 << geth->freeq_order;
+	unsigned int ring_mask = len - 1;
+	unsigned int remaining = geth->num_freeq_pages + (len >> fpp_order);
 	unsigned int count = 0;
-	unsigned int pn, epn;
+	unsigned int rptr, wptr;
 	unsigned long flags;
 	union dma_rwptr rw;
-	unsigned int m_pn;
+	bool space;
 
-	/* Mask for page */
-	m_pn = (1 << (geth->freeq_order - fpp_order)) - 1;
+	/* Bound retries and post at most one ring's worth of fragments. */
+	while (remaining-- && count < len - fragments) {
+		dma_addr_t page_mapping;
+		struct page *page;
+		int ret;
 
-	spin_lock_irqsave(&geth->freeq_lock, flags);
+		spin_lock_irqsave(&geth->freeq_lock, flags);
+		rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
+		rptr = rw.bits.rptr & ring_mask;
+		wptr = rw.bits.wptr & ring_mask;
+		space = CIRC_SPACE(wptr, rptr, len) >= fragments;
+		spin_unlock_irqrestore(&geth->freeq_lock, flags);
+		if (!space)
+			break;
+
+		ret = geth_freeq_map_page(geth, &page, &page_mapping, gfp);
+		if (ret)
+			break;
+
+		spin_lock_irqsave(&geth->freeq_lock, flags);
+
+		rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
+		rptr = rw.bits.rptr & ring_mask;
+		wptr = rw.bits.wptr & ring_mask;
+		if (CIRC_SPACE(wptr, rptr, len) < fragments) {
+			ret = -ENOSPC;
+		} else {
+			ret = geth_freeq_add_page(geth, wptr, page,
+						  page_mapping);
+			if (!ret) {
+				count += fragments;
+				wptr = (wptr + fragments) & ring_mask;
+				SET_WPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG, wptr);
+			}
+		}
+
+		spin_unlock_irqrestore(&geth->freeq_lock, flags);
+
+		if (ret) {
+			dma_unmap_single(geth->dev, page_mapping, PAGE_SIZE,
+					 DMA_FROM_DEVICE);
+			put_page(page);
+			break;
+		}
+	}
 
-	rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
-	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;
-	pn &= m_pn;
-	epn = (rw.bits.rptr >> fpp_order) - 1;
-	epn &= m_pn;
+	return count;
+}
 
-	/* Loop over the freeq ring buffer entries */
-	while (pn != epn) {
+static void geth_freeq_release_pages(struct gemini_ethernet *geth)
+{
+	unsigned int fpp_order = PAGE_SHIFT - geth->freeq_frag_order;
+	unsigned int frag_len = 1 << geth->freeq_frag_order;
+	unsigned int pn;
+
+	for (pn = 0; pn < geth->num_freeq_pages; pn++) {
 		struct gmac_queue_page *gpage;
+		dma_addr_t mapping;
 		struct page *page;
+		unsigned int i;
 
 		gpage = &geth->freeq_pages[pn];
-		page = gpage->page;
-
-		dev_dbg(geth->dev, "fill entry %d page ref count %d add %d refs\n",
-			pn, page_ref_count(page), 1 << fpp_order);
-
-		if (page_ref_count(page) > 1) {
-			unsigned int fl = (pn - epn) & m_pn;
+		if (!gpage->page)
+			continue;
 
-			if (fl > 64 >> fpp_order)
-				break;
+		page = gpage->page;
+		for (i = 0; i < (1 << fpp_order); i++) {
+			mapping = gpage->mapping + i * frag_len;
+			if (xa_load(&geth->freeq_mappings,
+				    geth_freeq_mapping_index(geth, mapping)) != gpage)
+				continue;
 
-			page = geth_freeq_alloc_map_page(geth, pn);
-			if (!page)
-				break;
+			dma_sync_single_range_for_cpu(geth->dev, gpage->mapping,
+						      i * frag_len, frag_len,
+						      DMA_FROM_DEVICE);
 		}
-
-		/* Add one reference per fragment in the page */
-		page_ref_add(page, 1 << fpp_order);
-		count += 1 << fpp_order;
-		pn++;
-		pn &= m_pn;
+		dma_unmap_single_attrs(geth->dev, gpage->mapping, PAGE_SIZE,
+				       DMA_FROM_DEVICE,
+				       DMA_ATTR_SKIP_CPU_SYNC);
+		while (gpage->fragments) {
+			put_page(page);
+			gpage->fragments--;
+		}
+		put_page(page);
 	}
+	xa_destroy(&geth->freeq_mappings);
+}
 
-	writew(pn << fpp_order, geth->base + GLOBAL_SWFQ_RWPTR_REG + 2);
+static unsigned int
+geth_freeq_page_slots(struct gemini_ethernet *geth, unsigned int order)
+{
+	unsigned int fpp_order = PAGE_SHIFT - geth->freeq_frag_order;
+	unsigned int slots = 1 << (order - fpp_order);
 
-	spin_unlock_irqrestore(&geth->freeq_lock, flags);
+	if (geth->port0 && geth->port0->netdev)
+		slots += 1 << geth->port0->rxq_order;
+	if (geth->port1 && geth->port1->netdev)
+		slots += 1 << geth->port1->rxq_order;
 
-	return count;
+	return slots;
 }
 
 static int geth_setup_freeq(struct gemini_ethernet *geth)
 {
 	unsigned int fpp_order = PAGE_SHIFT - geth->freeq_frag_order;
 	unsigned int len = 1 << geth->freeq_order;
-	unsigned int pages = len >> fpp_order;
+	unsigned int page_slots;
+	unsigned int expected;
 	union queue_threshold qt;
 	union dma_skb_size skbsz;
-	unsigned long flags;
-	struct page *page;
 	unsigned int filled;
-	unsigned int pn;
 	u16 rptr;
 
+	page_slots = geth_freeq_page_slots(geth, geth->freeq_order);
+
 	geth->freeq_ring = dma_alloc_coherent(geth->dev,
 		sizeof(*geth->freeq_ring) << geth->freeq_order,
 		&geth->freeq_dma_base, GFP_KERNEL);
@@ -1042,27 +1152,22 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	}
 
 	/* Allocate page metadata referenced by the mapping index */
-	geth->freeq_pages = kzalloc_objs(*geth->freeq_pages, pages);
+	geth->freeq_pages = kvzalloc_objs(*geth->freeq_pages, page_slots);
 	if (!geth->freeq_pages)
 		goto err_freeq;
-	geth->num_freeq_pages = pages;
-
-	dev_info(geth->dev, "allocate %d pages for queue\n", pages);
-	for (pn = 0; pn < pages; pn++) {
-		spin_lock_irqsave(&geth->freeq_lock, flags);
-		page = geth_freeq_alloc_map_page(geth, pn);
-		spin_unlock_irqrestore(&geth->freeq_lock, flags);
-		if (!page)
-			goto err_freeq_alloc;
-	}
+	geth->freeq_page_bitmap = bitmap_zalloc(page_slots, GFP_KERNEL);
+	if (!geth->freeq_page_bitmap)
+		goto err_freeq_pages;
+	geth->num_freeq_pages = page_slots;
 
 	/* Match the software pointer to the retained hardware pointer. */
 	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
 	SET_WPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG, rptr & (len - 1));
 
-	filled = geth_fill_freeq(geth, false);
-	if (!filled)
-		goto err_freeq_alloc;
+	expected = len - (1 << fpp_order);
+	filled = geth_fill_freeq(geth, GFP_KERNEL);
+	if (filled != expected)
+		goto err_freeq_bitmap;
 
 	qt.bits32 = readl(geth->base + GLOBAL_QUEUE_THRESHOLD_REG);
 	qt.bits.swfq_empty = 32;
@@ -1075,19 +1180,14 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 
 	return 0;
 
-err_freeq_alloc:
-	while (pn > 0) {
-		struct gmac_queue_page *gpage;
-
-		--pn;
-		gpage = &geth->freeq_pages[pn];
-		dma_unmap_single(geth->dev, gpage->mapping, PAGE_SIZE,
-				 DMA_FROM_DEVICE);
-		put_page(gpage->page);
-	}
-	xa_destroy(&geth->freeq_mappings);
-
-	kfree(geth->freeq_pages);
+err_freeq_bitmap:
+	writew(readw(geth->base + GLOBAL_SWFQ_RWPTR_REG),
+	       geth->base + GLOBAL_SWFQ_RWPTR_REG + 2);
+	geth_freeq_release_pages(geth);
+	bitmap_free(geth->freeq_page_bitmap);
+	geth->freeq_page_bitmap = NULL;
+err_freeq_pages:
+	kvfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
 err_freeq:
@@ -1104,11 +1204,6 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
  */
 static void geth_cleanup_freeq(struct gemini_ethernet *geth)
 {
-	unsigned int fpp_order = PAGE_SHIFT - geth->freeq_frag_order;
-	unsigned int len = 1 << geth->freeq_order;
-	unsigned int pages = len >> fpp_order;
-	unsigned int pn;
-
 	if (!geth->freeq_ring)
 		return;
 
@@ -1116,18 +1211,11 @@ static void geth_cleanup_freeq(struct gemini_ethernet *geth)
 	       geth->base + GLOBAL_SWFQ_RWPTR_REG + 2);
 	writel(0, geth->base + GLOBAL_SW_FREEQ_BASE_SIZE_REG);
 
-	for (pn = 0; pn < pages; pn++) {
-		struct gmac_queue_page *gpage;
-
-		gpage = &geth->freeq_pages[pn];
-		dma_unmap_single(geth->dev, gpage->mapping, PAGE_SIZE,
-				 DMA_FROM_DEVICE);
-		while (page_ref_count(gpage->page) > 0)
-			put_page(gpage->page);
-	}
-	xa_destroy(&geth->freeq_mappings);
+	geth_freeq_release_pages(geth);
 
-	kfree(geth->freeq_pages);
+	bitmap_free(geth->freeq_page_bitmap);
+	geth->freeq_page_bitmap = NULL;
+	kvfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
 
@@ -1166,7 +1254,9 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	struct net_device *netdev = port->netdev;
 	struct gemini_ethernet_port *other_port;
 	struct net_device *other_netdev;
+	bool freeq_busy;
 	unsigned int new_size = 0;
+	unsigned int page_slots;
 	unsigned int new_order;
 	u16 rptr;
 	int ret;
@@ -1182,9 +1272,8 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	else
 		other_port = geth->port0;
 	other_netdev = other_port ? other_port->netdev : NULL;
-
-	if (other_netdev && netif_running(other_netdev))
-		return -EBUSY;
+	freeq_busy = geth->rx_pending ||
+		     (other_netdev && netif_running(other_netdev));
 
 	new_size = 1 << (port->rxq_order + 1);
 	netdev_dbg(netdev, "port %d size: %d order %d\n",
@@ -1209,8 +1298,21 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	new_order = max_t(unsigned int, new_order, fls(rptr));
 	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
 		new_size, new_order);
-	if (geth->freeq_ring && geth->freeq_order == new_order)
-		return 0;
+	if (new_order <= PAGE_SHIFT - geth->freeq_frag_order)
+		return -EINVAL;
+
+	if (geth->freeq_ring) {
+		page_slots = geth_freeq_page_slots(geth, geth->freeq_order);
+		if (geth->freeq_order == new_order &&
+		    geth->num_freeq_pages >= page_slots)
+			return 0;
+		if (freeq_busy && geth->freeq_order >= new_order &&
+		    geth->num_freeq_pages >= page_slots)
+			return 0;
+	}
+
+	if (freeq_busy)
+		return -EBUSY;
 
 	disable_irq(geth->port1->irq);
 	geth_set_freeq_irq(geth, false);
@@ -1644,7 +1746,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 			goto err_drop;
 		}
 
-		page = geth_freeq_lookup(geth, mapping, &page_offs);
+		page = geth_freeq_claim(geth, mapping, &page_offs);
 		if (!page) {
 			dev_err_ratelimited(geth->dev,
 					    "could not find mapping\n");
@@ -1743,7 +1845,7 @@ static int gmac_napi_poll(struct napi_struct *napi, int budget)
 	port->freeq_refill += freeq_consumed;
 	if (port->freeq_refill > freeq_threshold) {
 		port->freeq_refill -= freeq_threshold;
-		geth_fill_freeq(geth, true);
+		geth_fill_freeq(geth, GFP_ATOMIC);
 	}
 
 	if (!reschedule && received < budget &&
@@ -1982,11 +2084,44 @@ static void gmac_stop_dma(struct gemini_ethernet_port *port)
 	writel(dma_ctrl.bits32, dma_ctrl_reg);
 }
 
+/* Clearing rd_enable does not abort a frame waiting for SWFQ buffers. */
+static int gmac_drain_rxq(struct gemini_ethernet_port *port)
+{
+	struct gemini_ethernet *geth = port->geth;
+	void __iomem *reg = port->dma_base + GMAC_DMA_RX_FIRST_DESC_REG;
+	u32 val;
+	int ret;
+
+	ASSERT_RTNL();
+
+	if (!(geth->rx_pending & BIT(port->id)))
+		return 0;
+
+	if (readl(reg) & GMAC_DMA_RX_BUSY) {
+		geth_fill_freeq(geth, GFP_KERNEL);
+		ret = readl_poll_timeout(reg, val, !(val & GMAC_DMA_RX_BUSY),
+					 100, 20000);
+		if (ret) {
+			netdev_err(port->netdev, "RX DMA still busy, retaining RX queues\n");
+			return ret;
+		}
+	}
+
+	/* Only now is the final RX producer pointer available. */
+	gmac_cleanup_rxq(port->netdev);
+	geth->rx_pending &= ~BIT(port->id);
+	return 0;
+}
+
 static int gmac_open(struct net_device *netdev)
 {
 	struct gemini_ethernet_port *port = netdev_priv(netdev);
 	int err;
 
+	err = gmac_drain_rxq(port);
+	if (err)
+		return err;
+
 	err = request_irq(netdev->irq, gmac_irq,
 			  IRQF_SHARED, netdev->name, netdev);
 	if (err) {
@@ -1998,10 +2133,7 @@ static int gmac_open(struct net_device *netdev)
 	phy_start(netdev->phydev);
 
 	err = geth_resize_freeq(port);
-	/* It's fine if it's just busy, the other port has set up
-	 * the freeq in that case.
-	 */
-	if (err && (err != -EBUSY)) {
+	if (err) {
 		netdev_err(netdev, "could not resize freeq\n");
 		goto err_stop_phy;
 	}
@@ -2053,7 +2185,8 @@ static int gmac_stop(struct net_device *netdev)
 	port->rx_dropping = false;
 
 	gmac_enable_irq(netdev, 0);
-	gmac_cleanup_rxq(netdev);
+	port->geth->rx_pending |= BIT(port->id);
+	gmac_drain_rxq(port);
 	gmac_cleanup_txqs(netdev);
 
 	phy_stop(netdev->phydev);
@@ -2360,14 +2493,24 @@ static int gmac_set_ringparam(struct net_device *netdev,
 			      struct netlink_ext_ack *extack)
 {
 	struct gemini_ethernet_port *port = netdev_priv(netdev);
+	unsigned int old_rxq_order;
 	int err = 0;
 
 	if (netif_running(netdev))
 		return -EBUSY;
 
 	if (rp->rx_pending) {
+		err = gmac_drain_rxq(port);
+		if (err)
+			return err;
+
+		old_rxq_order = port->rxq_order;
 		port->rxq_order = min(15, ilog2(rp->rx_pending - 1) + 1);
 		err = geth_resize_freeq(port);
+		if (err) {
+			port->rxq_order = old_rxq_order;
+			return err;
+		}
 	}
 	if (rp->tx_pending) {
 		port->txq_order = min(15, ilog2(rp->tx_pending - 1) + 1);
@@ -2473,7 +2616,7 @@ static irqreturn_t gemini_port_irq_thread(int irq, void *data)
 
 	geth = port->geth;
 	/* The queue is half empty so refill it */
-	geth_fill_freeq(geth, true);
+	geth_fill_freeq(geth, GFP_ATOMIC);
 
 	spin_lock_irqsave(&geth->irq_lock, flags);
 	/* ACK queue interrupt */
@@ -2547,6 +2690,13 @@ static void gemini_port_remove(struct gemini_ethernet_port *port)
 	gemini_port_clear(port);
 	if (port->netdev && port->netdev->reg_state == NETREG_REGISTERED)
 		unregister_netdevice(port->netdev);
+
+	/* No further open to retry a timed-out drain on this port. */
+	if (port->geth->rx_pending & BIT(port->id)) {
+		if (!reset_control_reset(port->reset))
+			usleep_range(100, 500);
+		gmac_drain_rxq(port);
+	}
 	rtnl_unlock();
 
 	if (port->netdev)
@@ -2623,7 +2773,7 @@ static int gemini_port_publish(struct gemini_ethernet_port *port)
 	struct gemini_ethernet *geth = port->geth;
 
 	rtnl_lock();
-	if (geth->removing) {
+	if (geth->removing || (geth->rx_pending & BIT(port->id))) {
 		rtnl_unlock();
 		if (port->netdev)
 			phy_disconnect(port->netdev->phydev);
@@ -2915,7 +3065,10 @@ static void gemini_ethernet_remove(struct platform_device *pdev)
 
 	devm_of_platform_depopulate(&pdev->dev);
 	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
-	geth_cleanup_freeq(geth);
+	if (geth->rx_pending)
+		dev_err(geth->dev, "RX DMA did not stop, keeping DMA buffers mapped\n");
+	else
+		geth_cleanup_freeq(geth);
 }
 
 static const struct of_device_id gemini_ethernet_of_match[] = {
diff --git a/drivers/net/ethernet/cortina/gemini.h b/drivers/net/ethernet/cortina/gemini.h
index d359c633c5de..76fbccfb82d0 100644
--- a/drivers/net/ethernet/cortina/gemini.h
+++ b/drivers/net/ethernet/cortina/gemini.h
@@ -113,6 +113,7 @@
 #define GMAC_SW_TX_QUEUE_BASE_REG	0x0050
 #define GMAC_HW_TX_QUEUE_BASE_REG	0x0054
 #define GMAC_DMA_RX_FIRST_DESC_REG	0x0058
+#define GMAC_DMA_RX_BUSY		BIT(3)
 #define GMAC_DMA_RX_CURR_DESC_REG	0x005C
 #define GMAC_DMA_RX_DESC_WORD0_REG	0x0060
 #define GMAC_DMA_RX_DESC_WORD1_REG	0x0064

-- 
2.98.0

