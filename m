Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=171.64.64.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371233;
	b=pLcCtnmy/ROgkTrs72TEtniI3FGr57OqFdvIB7i9iNYMXg7qelpgri+sROp6c1vMrIL5
	 2vq+01Gbka4a3hWrU+cOuPWAv31juZQh/wS21za+xweHtUCmz7MoFyII0HjjslsQXwAg6
	 WIbz+gv+1VCKhQQSM5dM2uhae4i36W82fNgdw3hK8ewmYlFNJo7V5YGDGohfrbJJD8St+
	 8ozLduItNE8x6xDRe2bESqE7aSYgNS6cENO2TROFk89KLIxEHyv+6Xzh1UlfEf1QZirFD
	 kXmlLf/utQoWnC/1MODmKJVizICN0LCj9HyW72tyhhJwngxaUeVOGvwZuQMChnkn6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371233;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Score:X-Spam-Checker-Version:
	 X-Scan-Signature;
	bh=DT0Q3bZgykRmdUb8nNCHFt4kIGRAA7JySmVV6RFRSnc=;
	b=mjPTe4+7lDB7i+5SgPAwg58PPByDLlIXTiJ0Dg092LYjFgzxIh4SzztTjAMfeFZAEeKt
	 IaH1SIICAulxHvKWPIxVocmW5u0wU2qYbC2CNqDEclvHQVNICfJYL3mT3taMNrF61divz
	 OiegAS5lk+gUhM3SYj4/e1EK3mRnPsU1vpoEORt7/pJNq4N0cRvSJq6VSgPbmrzRaLXZn
	 kWwcCOzlUkdfRfeQCTrYTtWokQisT6E4ZxwzdMcmciK7sAqQx44Ag+Mne6dCPiJ7tWp1k
	 UOt5C99wHJZ/A3T50+LosDEJ3SwUEzlyggrKp0Mes365D/CIye0ghfu6RxSmMtlRQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.stanford.edu;
	spf=pass smtp.mailfrom=cs.stanford.edu;
	dkim=pass header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=IHHdTv8a;
	arc=none smtp.remote-ip=171.64.64.25
Received: from smtp1.cs.Stanford.EDU (smtp1.cs.stanford.edu [171.64.64.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6FC606A327
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6FC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=IHHdTv8a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=cs.stanford.edu; s=cs2308; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=DT0Q3bZgykRmdUb8nNCHFt4kIGRAA7JySmVV6RFRSnc=; t=1797371232; x=1798235232; 
	b=IHHdTv8asQHwNWZH8qPxMcX6DWZKJ0FCHUAOtZDyG/j8VPSqW/iHu0b6XXNHJnQsn0Z1L8vTaFa
	6GzlScBB/LAD2ameSSK0HINRjz+Ny1G+EjReQAsd5mpep51mad+AdeMfFVz1ibMIzeFEzPkCJaDn2
	JsjChrepseyhHL64Ls+kkaSD2DXM2A1AM4FGoPPs5b3jta1M2MKXuZ/IXB01fzaMBj3rAXAzUV2cE
	fNgZhXcNwndGeDuWpuUhhJxVNZE4u3wmPrJX3qxUwCHLVLDcxQE+BcAecQe2OWMM00telxWPXeg93
	hSN3qYUcfqfgzeZoj1zLo1itDnnMQG9L6clg==;
Received: from gnat-2.stanford.edu ([171.64.77.62]:60462 helo=cs.stanford.edu)
	by smtp1.cs.Stanford.EDU with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <ouster@cs.stanford.edu>)
	id 1xdaMY-0001NT-6o; Tue, 15 Dec 2026 13:47:12 -0800
From: John Ousterhout <ouster@cs.stanford.edu>
To: netdev@vger.kernel.org
Cc: pabeni@redhat.com,
	edumazet@google.com,
	horms@kernel.org,
	kuba@kernel.org,
	skhan@linuxfoundation.org,
	bagasdotme@gmail.com,
	linux-doc@vger.kernel.org,
	corbet@lwn.net,
	John Ousterhout <ouster@cs.stanford.edu>
Subject: [PATCH net-next v21 04/15] net: homa: create homa_tx_pool.h and homa_tx_pool.c
Date: Tue, 15 Dec 2026 13:46:24 -0800
Message-ID: <20261215214635.67984-5-ouster@cs.stanford.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215214635.67984-1-ouster@cs.stanford.edu>
References: <20261215214635.67984-1-ouster@cs.stanford.edu>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -101.0
X-Scan-Signature: 933f0e569ec7d209f86871474e527b56

These files manage reusable pools of pages (one per NUMA node), which
are used to hold the data of outgoing Homa messages.

Signed-off-by: John Ousterhout <ouster@cs.stanford.edu>

---
Changes for v21:
* Fix arithmetic and pointer-related bugs.
* Create tx_page_pools for every NUMA node, not just those with
  associated cores.
* Add support for memoryless nodes.
* Improve support for hotplugging.
* Use kvfree instead of kfree where appropriate.
* Add support for PREEMPT_RT (use local locks for core-specific data).
---
 net/homa/homa_tx_pool.c | 583 ++++++++++++++++++++++++++++++++++++++++
 net/homa/homa_tx_pool.h | 149 ++++++++++
 2 files changed, 732 insertions(+)
 create mode 100644 net/homa/homa_tx_pool.c
 create mode 100644 net/homa/homa_tx_pool.h

diff --git a/net/homa/homa_tx_pool.c b/net/homa/homa_tx_pool.c
new file mode 100644
index 00000000000..763272093fe
--- /dev/null
+++ b/net/homa/homa_tx_pool.c
@@ -0,0 +1,583 @@
+// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
+
+/* This file manages a reusable pools of pages (one per NUMA node), that
+ * are used to hold the data of outgoing Homa messages. Homa uses these
+ * custom pools rather than, say, page_pools because Homa can free pages
+ * from its pools more aggressively than in page_pool. And, this module
+ * also implements a one-page cache page per core to use for allocating
+ * smaller chunks of tx memory.
+ */
+
+#include "homa_impl.h"
+#include "homa_tx_pool.h"
+
+DEFINE_PER_CPU(struct homa_tx_pool_core, homa_tx_pool_core);
+
+static void frag_page_set(skb_frag_t *frag, struct page *page)
+{
+	frag->netmem = page_to_netmem(page);
+}
+
+/**
+ * homa_tx_pool_init() - Invoked when a struct homa is created; initializes
+ * information related to this module.
+ * @homa:        Shared information about the Homa transport; pool-related
+ *               fields are assumed to have been initialized to zero.
+ * Return:       0 for success, negative errno on error
+ */
+int homa_tx_pool_init(struct homa *homa)
+{
+	u64 min_kb;
+	int i, nid;
+
+	min_kb = 3 * HOMA_MAX_MESSAGE_LENGTH;
+	do_div(min_kb, 1000);
+	homa->tx_page_pool_min_kb = min_kb;
+
+	/* Create a page pool for each NUMA node. */
+	homa->max_numa = -1;
+	for_each_node(nid) {
+		struct homa_tx_pool *pool;
+
+		pool = kzalloc_obj(*pool, GFP_KERNEL);
+		if (!pool)
+			goto error;
+		spin_lock_init(&pool->mutex);
+		homa->tx_pools[nid] = pool;
+		homa->max_numa = nid;
+	}
+
+	/* Associate each core with the appropriate NUMA node. */
+	for_each_possible_cpu(i) {
+		struct homa_tx_pool_core *tx_core;
+		int nid;
+
+		nid = homa_tx_pool_mem_nid(i);
+		tx_core = &per_cpu(homa_tx_pool_core, i);
+		local_lock_init(&tx_core->preempt_lock);
+		tx_core->nid = nid;
+	}
+	pr_notice("%s found max NUMA node %d\n", __func__, homa->max_numa);
+	return 0;
+
+error:
+	homa_tx_pool_cleanup(homa);
+	return -ENOMEM;
+}
+
+/**
+ * homa_tx_pool_mem_nid() - Given a core number, return the NUMA node id
+ * that will be used by default for allocating memory on that core. This may
+ * be different from core's NUMA node if core's NUMA node is memoryless.
+ * @core:   Core whose memory NUMA node is needed.
+ * Return:  See above.
+ */
+int homa_tx_pool_mem_nid(int core)
+{
+	/* This function regrettably duplicates code from __next_zones_zonelist,
+	 * which isn't exported for modules.
+	 */
+	enum zone_type highest = gfp_zone(GFP_ATOMIC);
+	int nid = cpu_to_node(core);
+	struct zoneref *z;
+
+	if (nid >= 0 && nid < MAX_NUMNODES) {
+		for (z = node_zonelist(nid, GFP_ATOMIC)->_zonerefs;
+		z->zone; z++) {
+			if (zonelist_zone_idx(z) <= highest)
+				return zone_to_nid(z->zone);
+		}
+	}
+
+	/* Shouldn't ever get here; fall back to some node with memory
+	 * (only impact will be poor caching of pages).
+	 */
+	return first_node(node_states[N_MEMORY]);
+}
+
+/**
+ * homa_tx_pool_cleanup() - Invoked when a struct homa is deleted; cleans
+ * up information related to this module.
+ * @homa:  Overall information about the Homa transport. Once this module
+ *         returns, the APIs in this file must not be used with @homa.
+ */
+void homa_tx_pool_cleanup(struct homa *homa)
+{
+	int i, j;
+
+	for_each_possible_cpu(i) {
+		struct homa_tx_pool_core *tx_core;
+
+		tx_core = &per_cpu(homa_tx_pool_core, i);
+		if (tx_core->page) {
+			put_page(tx_core->page);
+			tx_core->page = NULL;
+			tx_core->page_size = 0;
+			tx_core->allocated = 0;
+		}
+	}
+
+	for_each_node(i) {
+		struct homa_tx_pool *pool = homa->tx_pools[i];
+
+		if (!pool)
+			continue;
+		for (j = pool->avail - 1; j >= 0; j--)
+			put_page(pool->pages[j]);
+		pool->avail = 0;
+		kfree(pool);
+		homa->tx_pools[i] = NULL;
+	}
+
+	kfree(homa->tx_pages_to_free);
+	homa->tx_pages_to_free = NULL;
+	homa->tx_pages_to_free_slots = 0;
+}
+
+/**
+ * homa_tx_pool_alloc() - Allocate a block of memory in one or more
+ * fragments.
+ * @homa:        Shared information about the Homa transport.
+ * @length:      Total number of bytes to allocate.
+ * @num_frags:   Number of fragments of storage initially available at **frags;
+ *               modified to hold the total number of fragments
+ *               allocated.
+ * @frags:       Pointer to pointer to space in which to store fragments;
+ *               if this initial space is insufficient to hold all of the
+ *               fragments needed, will be overwritten with a block
+ *               dynamically allocated with kvmalloc.
+ * Return:       On success, returns the NUMA node id on whose behalf the
+ *               memory was allocated; this should be passed into
+ *               homa_tx_pool_free when freeing the frags. On error, returns
+ *               a negative errno.
+ */
+int homa_tx_pool_alloc(struct homa *homa, int length, int *num_frags,
+		       skb_frag_t **frags)
+{
+	struct homa_tx_pool_core *tx_core;
+	struct homa_tx_pool *tx_pool;
+	skb_frag_t *cur_frags = *frags;
+	int max_frags = *num_frags;
+	int bytes_left = length;
+	int frags_allocated = 0;
+	skb_frag_t *frag;
+	int nid;
+	int err;
+
+	/* Asssure atomicity with respect to SoftIRQ invocations or
+	 * task preemption (so we can access per-core info without races).
+	 */
+	local_bh_disable();
+	local_lock_nested_bh(&homa_tx_pool_core.preempt_lock);
+	tx_core = &per_cpu(homa_tx_pool_core, smp_processor_id());
+	nid = READ_ONCE(tx_core->nid);
+	tx_pool = homa->tx_pools[nid];
+
+	while (bytes_left  > 0) {
+		/* Expand the frag array if needed. */
+		if (frags_allocated == max_frags) {
+			skb_frag_t *new_frags;
+			int num_new, order;
+
+			/* If this is the first time we've expanded the array,
+			 * get enough space to meet all our needs with
+			 * high-order pages. If it's the second time, we must
+			 * not have been able to allocate high-order pages, so
+			 * assume fragments will only hold a single page.
+			 */
+			if (cur_frags == *frags)
+				order = HOMA_TX_PAGE_ORDER;
+			else
+				order = 0;
+			num_new = ((bytes_left + (PAGE_SIZE << order) - 1) >>
+				   (PAGE_SHIFT + order)) + frags_allocated;
+			new_frags = kvmalloc_array(num_new, sizeof(*new_frags),
+						   GFP_ATOMIC);
+			if (!new_frags) {
+				err = -ENOMEM;
+				goto error;
+			}
+			memcpy(new_frags, cur_frags,
+			       frags_allocated * sizeof(*new_frags));
+			if (cur_frags != *frags)
+				kvfree(cur_frags);
+			cur_frags = new_frags;
+			max_frags = num_new;
+		}
+
+		frag = &cur_frags[frags_allocated];
+		err = __homa_tx_pool_alloc_frag(tx_core, tx_pool, bytes_left,
+						frag);
+		if (err != 0)
+			goto error;
+		frags_allocated++;
+		bytes_left -= skb_frag_size(frag);
+	}
+	local_unlock_nested_bh(&homa_tx_pool_core.preempt_lock);
+	local_bh_enable();
+	*frags  = cur_frags;
+	*num_frags = frags_allocated;
+	return nid;
+
+error:
+	homa_tx_pool_free(homa, nid, frags_allocated, cur_frags);
+	if (cur_frags != *frags)
+		kvfree(cur_frags);
+	*num_frags = 0;
+	local_unlock_nested_bh(&homa_tx_pool_core.preempt_lock);
+	local_bh_enable();
+	return err;
+}
+
+/**
+ * __homa_tx_pool_alloc_frag() - Allocate space for a single fragment.
+ * Caller must have disabled interrupts.
+ * @tx_core:   Core-specific information to use for the allocation.
+ * @pool:     NUMA-specific page pool to use for allocation, if needed.
+ * @length:    Desired length: actual length of fragment may be less
+ *             than this.
+ * @frag:      Store information about the allocated fragment here. Its
+ *             length may be less than @length. A reference will be taken
+ *             on its page.
+ * Return:     0 for success, otherwise a negative errno.
+ */
+int __homa_tx_pool_alloc_frag(struct homa_tx_pool_core *tx_core,
+			      struct homa_tx_pool *pool, int length,
+			      skb_frag_t *frag)
+{
+	struct page *page;
+	int page_size;
+
+	/* See if the allocation can be handled with the core's cached page. */
+	if (tx_core->page_size - tx_core->allocated >= length) {
+		get_page(tx_core->page);
+		frag_page_set(frag, tx_core->page);
+		frag->offset = tx_core->allocated;
+		skb_frag_size_set(frag, length);
+		tx_core->allocated += length;
+		if (tx_core->allocated == tx_core->page_size) {
+			put_page(tx_core->page);
+			tx_core->page = NULL;
+			tx_core->page_size = 0;
+			tx_core->allocated = 0;
+		}
+		return 0;
+	}
+
+	/* Must allocate a new page. */
+	page = homa_tx_pool_alloc_page(tx_core, pool, &page_size);
+	if (!page)
+		return -ENOMEM;
+	frag_page_set(frag, page);
+	frag->offset = 0;
+	skb_frag_size_set(frag, min(page_size, length));
+
+	/* Retain the leftover part of the page as the core's cached page,
+	 * if it has more space available than the current cached page.
+	 */
+	if (tx_core->page_size - tx_core->allocated <
+	    page_size - skb_frag_size(frag)) {
+		if (tx_core->page)
+			put_page(tx_core->page);
+		get_page(page);
+		tx_core->page = page;
+		tx_core->page_size = page_size;
+		tx_core->allocated = skb_frag_size(frag);
+	}
+	return 0;
+}
+
+/**
+ * homa_tx_pool_alloc_page() - Allocate a new page for skb allocation for a
+ * given core. Any existing page is released.
+ * @tx_core:    Core-specific info; the page will be allocated using the pool
+ *              for this core.
+ * @pool:      NUMA-specific page pool to use for allocation, if needed.
+ * @length:     The length of the allocated page (if any) will be stored here.
+ * Return:      The allocated page (with reference count 1) or NULL if
+ *              no page could be allocated.
+ */
+struct page *homa_tx_pool_alloc_page(struct homa_tx_pool_core *tx_core,
+				     struct homa_tx_pool *pool, int *length)
+{
+	struct page *page;
+
+	/* Step 1: can we reuse the core's cached page? */
+	page = tx_core->page;
+	if (page && page_ref_count(page) == 1) {
+		*length = tx_core->page_size;
+		tx_core->page = NULL;
+		tx_core->page_size = 0;
+		tx_core->allocated = 0;
+		return page;
+	}
+
+	/* Step 2: can we retrieve a page from the pool for this NUMA node? */
+	if (pool->avail) {
+		spin_lock_bh(&pool->mutex);
+
+		/* Must recheck: could have changed before locked. */
+		if (pool->avail) {
+			pool->avail--;
+			if (pool->avail < pool->low_mark)
+				pool->low_mark = pool->avail;
+			page = pool->pages[pool->avail];
+			spin_unlock_bh(&pool->mutex);
+			*length = HOMA_TX_PAGE_SIZE;
+			return page;
+		}
+		spin_unlock_bh(&pool->mutex);
+	}
+
+	/* Step 3: can we allocate a big page? */
+	page = alloc_pages(GFP_ATOMIC | __GFP_COMP | __GFP_NOWARN |
+			   __GFP_NORETRY, HOMA_TX_PAGE_ORDER);
+	if (likely(page)) {
+		*length = HOMA_TX_PAGE_SIZE;
+		return page;
+	}
+
+	/* Step 4: can we allocate a normal page? */
+	page = alloc_page(GFP_ATOMIC);
+	if (likely(page)) {
+		*length = PAGE_SIZE;
+		return page;
+	}
+	return NULL;
+}
+
+/**
+ * homa_tx_pool_free() - Release one or more fragments previously allocated
+ * by homa_tx_pool_alloc.
+ * @homa:        Shared information about the Homa transport.
+ * @nid:         NUMA node used to allocate the fragments (returned by
+ *               homa_tx_pool_alloc); used to cache fragments with that
+ *               node instead of freeing.
+ * @num_frags:   Number of fragments at *frags.
+ * @frags:       Pointer to array of fragments to free; must not be used
+ *               after this function returns.
+ */
+void homa_tx_pool_free(struct homa *homa, int nid, int num_frags,
+		       skb_frag_t *frags)
+{
+	struct homa_tx_pool *pool;
+	int i;
+
+	if (num_frags <= 0)
+		return;
+
+	pool = homa->tx_pools[nid];
+	spin_lock_bh(&pool->mutex);
+	for (i = 0; i < num_frags; i++) {
+		struct page *page = skb_frag_page(&frags[i]);
+
+		/* Don't save this page for future use unless it is "full
+		 * size". Also, if the page doesn't actually live on the
+		 * given NUMA node (perhaps that node ran out of space so the
+		 * page was allocated on another node) then don't cache it;
+		 * hopefully there will be space on the NUMA node available
+		 * in the future.
+		 */
+		if (compound_order(page) == HOMA_TX_PAGE_ORDER &&
+		    page_to_nid(page) == nid &&
+		    page_ref_count(page) == 1 &&
+		    pool->avail < HOMA_TX_POOL_LIMIT) {
+			pool->pages[pool->avail] = page;
+			pool->avail++;
+		} else {
+			put_page(page);
+		}
+	}
+	spin_unlock_bh(&pool->mutex);
+}
+
+/**
+ * homa_tx_pool_gc() - This function is invoked occasionally; its
+ * job is to gradually release pages from the page pools back to
+ * Linux, based on sysctl parameters such as tx_page_frees_per_sec.
+ * It also updates NUMA hints for cores.
+ * @homa:  Overall information about the Homa transport.
+ */
+void homa_tx_pool_gc(struct homa *homa)
+{
+	int i, max_low_mark, min_pages, release, release_max;
+	struct homa_tx_pool *max_pool;
+	u64 now = homa_clock();
+
+	if (now < homa->tx_page_free_time)
+		return;
+
+	/* Free pages every 0.5 second. */
+	homa->tx_page_free_time = now + (500 * homa_clock_khz());
+
+	/* Make sure we have space in which to collect pages to free. */
+	release_max = homa->tx_page_frees_per_sec / 2;
+	if (homa->tx_pages_to_free_slots < release_max) {
+		struct page **old = homa->tx_pages_to_free;
+
+		homa->tx_pages_to_free = kmalloc_array(release_max,
+						       sizeof(struct page *),
+						       GFP_ATOMIC);
+		if (homa->tx_pages_to_free) {
+			kfree(old);
+			homa->tx_pages_to_free_slots = release_max;
+		} else {
+			/* Couldn't allocate space; reuse existing space
+			 * and reduce how many pages we'll free.
+			 */
+			homa->tx_pages_to_free = old;
+			release_max = homa->tx_pages_to_free_slots;
+		}
+	}
+
+	/* Find the pool with the largest number of pages that haven't
+	 * been used recently.
+	 */
+	max_low_mark = -1;
+	for (i = 0; i <= homa->max_numa; i++) {
+		struct homa_tx_pool *pool = homa->tx_pools[i];
+
+		if (!pool)
+			continue;
+		spin_lock_bh(&pool->mutex);
+		if (pool->low_mark > max_low_mark) {
+			max_low_mark = pool->low_mark;
+			max_pool = pool;
+		}
+		pool->low_mark = pool->avail;
+		spin_unlock_bh(&pool->mutex);
+	}
+
+	/* Collect pages to free (but don't free them until after
+	 * releasing the lock, since freeing is expensive).
+	 */
+	spin_lock_bh(&max_pool->mutex);
+	min_pages = (int)((((u64)homa->tx_page_pool_min_kb * 1000) +
+			   (HOMA_TX_PAGE_SIZE - 1)) >> HOMA_TX_PAGE_SHIFT);
+
+	/* Note: may need to adjust max_low_mark to reflect changes made
+	 * while lock wasn't held.
+	 */
+	if (max_low_mark > max_pool->low_mark)
+		max_low_mark = max_pool->low_mark;
+	release = max_low_mark - min_pages;
+	if (release > release_max)
+		release = release_max;
+	for (i = 0; i < release; i++) {
+		max_pool->avail--;
+		homa->tx_pages_to_free[i] = max_pool->pages[max_pool->avail];
+	}
+	max_pool->low_mark = max_pool->avail;
+	spin_unlock_bh(&max_pool->mutex);
+
+	/* Free the pages that were collected. */
+	for (i = 0; i < release; i++) {
+		struct page *page = homa->tx_pages_to_free[i];
+
+		put_page(page);
+	}
+
+	/* Check each core to make sure its NUMA node is still correct
+	 * (the value will only change in the face of hotplug updates).
+	 */
+	for_each_possible_cpu(i) {
+		struct homa_tx_pool_core *tx_core;
+		int nid;
+
+		nid = homa_tx_pool_mem_nid(i);
+		tx_core = &per_cpu(homa_tx_pool_core, i);
+		if (READ_ONCE(tx_core->nid) != nid)
+			WRITE_ONCE(tx_core->nid, nid);
+	}
+}
+
+/**
+ * homa_copy_to_frags() - Copy a block of data into an array of fragments.
+ * @filler:    Describes the current position in the array of fragments;
+ *             will be updated to reflect the copied data.
+ * @src:       Copy bytes from here into the fragments.
+ * @num_bytes: Number of bytes to copy.
+ * Return:     0 for success; -EINVAL if there isn't enough room in the
+ *             fragments for the new bytes.
+ */
+int homa_copy_to_frags(struct homa_frag_filler *filler, void *src,
+		       int num_bytes)
+{
+	int p_off, copied, p_len;
+	int bytes_this_frag;
+	struct page *p;
+	u8 *src_cur;
+
+	src_cur = src;
+	while (num_bytes > 0) {
+		if (filler->offset >= skb_frag_size(filler->frag)) {
+			filler->frag++;
+			filler->num_frags--;
+			if (filler->num_frags <= 0)
+				return -EINVAL;
+			filler->offset = 0;
+		}
+		bytes_this_frag = min(num_bytes,
+				      skb_frag_size(filler->frag) -
+				      filler->offset);
+		skb_frag_foreach_page(filler->frag,
+				      skb_frag_off(filler->frag) +
+				      filler->offset, bytes_this_frag, p,
+				      p_off, p_len, copied) {
+			u8 *vaddr = kmap_local_page(p);
+
+			memcpy(vaddr + p_off, src_cur, p_len);
+			kunmap_local(vaddr);
+			src_cur += p_len;
+		}
+		filler->offset += bytes_this_frag;
+		num_bytes -= bytes_this_frag;
+	}
+	return 0;
+}
+
+/**
+ * homa_copy_iter_to_frags() - Copy data from an iterator (presumably
+ * referring to user-space data) into an array of fragments.
+ * @filler:    Describes the current position in the array of fragments;
+ *             will be updated to reflect the copied data.
+ * @iter:      Copy bytes from here into the fragments.
+ * @num_bytes: Number of bytesto copy.
+ * Return:     0 for success; -EINVAL if there isn't enough room in the
+ *             fragments for the new bytes.
+ */
+int homa_copy_iter_to_frags(struct homa_frag_filler *filler,
+			    struct iov_iter *iter, int num_bytes)
+{
+	int p_off, copied, p_len;
+	int bytes_this_frag;
+	struct page *p;
+
+	while (num_bytes > 0) {
+		if (filler->offset >= skb_frag_size(filler->frag)) {
+			filler->frag++;
+			filler->num_frags--;
+			if (filler->num_frags <= 0)
+				return -EINVAL;
+			filler->offset = 0;
+		}
+		bytes_this_frag = min(num_bytes,
+				      skb_frag_size(filler->frag) -
+				      filler->offset);
+		skb_frag_foreach_page(filler->frag,
+				      skb_frag_off(filler->frag) +
+				      filler->offset, bytes_this_frag, p,
+				      p_off, p_len, copied) {
+			int result;
+			u8 *vaddr = kmap_local_page(p);
+
+			result = copy_from_iter(vaddr + p_off, p_len, iter);
+			kunmap_local(vaddr);
+			if (result != p_len)
+				return -EFAULT;
+		}
+		filler->offset += bytes_this_frag;
+		num_bytes -= bytes_this_frag;
+	}
+	return 0;
+}
diff --git a/net/homa/homa_tx_pool.h b/net/homa/homa_tx_pool.h
new file mode 100644
index 00000000000..93f170dc604
--- /dev/null
+++ b/net/homa/homa_tx_pool.h
@@ -0,0 +1,149 @@
+/* SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+ */
+
+/* This module manages a pool of memory pages used for outgoing sk_buffs. */
+
+#ifndef _HOMA_TX_POOL_H
+#define _HOMA_TX_POOL_H
+
+#include <linux/percpu-defs.h>
+
+/**
+ * define HOMA_TX_PAGE_ORDER - exponent (power of two) determining how
+ * many pages to allocate in a high-order page for skb pages (e.g.,
+ * 2 means allocate in units of 4 pages).
+ */
+#define HOMA_TX_PAGE_ORDER 4
+
+/**
+ * define HOMA_TX_PAGE_SIZE - number of bytes corresponding to HOMA_PAGE_ORDER.
+ */
+#define HOMA_TX_PAGE_SIZE (PAGE_SIZE << HOMA_TX_PAGE_ORDER)
+
+/**
+ * define HOMA_TX_PAGE_SHIFT: HOMA_PAGE_SIZE == 1 << HOMA_TX_PAGE_SHIFT
+ */
+#define HOMA_TX_PAGE_SHIFT (PAGE_SHIFT + HOMA_TX_PAGE_ORDER)
+
+/**
+ * struct homa_tx_pool - A cache of free pages available for use.
+ * Each page is of size HOMA_TX_PAGE_SIZE, and a given pool is dedicated for
+ * use by a single NUMA node.
+ */
+struct homa_tx_pool {
+	/** @mutex: Used to synchronize access to the fields in this struct. */
+	spinlock_t mutex;
+
+	/** @avail: Number of free pages currently in the pool. */
+	int avail;
+
+	/**
+	 * @low_mark: Low water mark: smallest value of avail since the
+	 * last time homa_tx_pool_gc reset it.
+	 */
+	int low_mark;
+
+#define HOMA_TX_POOL_LIMIT 1000
+
+	/**
+	 * @pages: Pointers to pages that are currently free; the ref count
+	 * is 1 in each of these pages.
+	 */
+	struct page *pages[HOMA_TX_POOL_LIMIT];
+};
+
+/**
+ * struct homa_tx_pool_core - Stores core-specific information related to
+ * tx memory allocation. All values are assumed to be zero initially.
+ */
+struct homa_tx_pool_core {
+	/**
+	 * @preempt_lock: used to prevent preemption while accessing the
+	 * fields of this struct. Needed on PREEMPT_RT in addition to disabling
+	 * BHs, since with PREEMPT_RT another task can run on a core while BHs
+	 * are disabled.
+	 */
+	local_lock_t preempt_lock;
+
+	/**
+	 * @page: a page of data that is "owned" by this core and used for
+	 * allocation on this core (or NULL). This pointer is included in
+	 * the page's reference count.
+	 */
+	struct page *page;
+
+	/**
+	 * @page_size: total number of bytes in @page (including any
+	 * already allocated).
+	 */
+	int page_size;
+
+	/**
+	 * @allocated: number of (initial) bytes in @page that have already
+	 * been allocated for use.
+	 */
+	int allocated;
+
+	/**
+	 * @nid: The identifier for the preferred NUMA node that will be
+	 * used to allocate memory for this core (index of pool within
+	 * homa->tx_pools). This value only affects performance: if it is
+	 * incorrect then pages may not be cached for the core.
+	 */
+	int nid;
+};
+DECLARE_PER_CPU(struct homa_tx_pool_core, homa_tx_pool_core);
+
+/**
+ * struct homa_frag_filler - Used to iterate over an array of skb_frag_t's
+ * to copy data into them.
+ */
+struct homa_frag_filler {
+	/** @frag: Fragment currently being filled (in an array of frags). */
+	skb_frag_t *frag;
+
+	/**
+	 * @offset: Offset within @frag where the next byte of data should be
+	 * stored.
+	 */
+	int offset;
+
+	/**
+	 * @num_frags: Number of fragments in the array including @frag:
+	 * if this reaches zero then we have run out of space.
+	 */
+	int num_frags;
+};
+
+/**
+ * homa_frag_filler_init() - Initialize a frag filler.
+ * @filler:     Struct to initialize.
+ * @num_frags:  Number of fragments available to fill.
+ * @frags:      First in array of @num_frags fragments.
+ */
+static inline void homa_frag_filler_init(struct homa_frag_filler *filler,
+					 int num_frags, skb_frag_t *frags)
+{
+	filler->frag = frags;
+	filler->offset = 0;
+	filler->num_frags = num_frags;
+}
+
+int          homa_copy_iter_to_frags(struct homa_frag_filler *filler,
+				     struct iov_iter *iter, int num_bytes);
+int          homa_copy_to_frags(struct homa_frag_filler *filler, void *src,
+				int num_bytes);
+int          homa_tx_pool_alloc(struct homa *homa, int length, int *num_frags,
+				skb_frag_t **frags);
+int          __homa_tx_pool_alloc_frag(struct homa_tx_pool_core *tx_core,
+				       struct homa_tx_pool *pool, int length,
+				       skb_frag_t *frag);
+struct page *homa_tx_pool_alloc_page(struct homa_tx_pool_core *tx_core,
+				     struct homa_tx_pool *pool, int *length);
+void         homa_tx_pool_cleanup(struct homa *homa);
+void         homa_tx_pool_free(struct homa *homa, int nid, int num_frags,
+			       skb_frag_t *frags);
+void         homa_tx_pool_gc(struct homa *homa);
+int          homa_tx_pool_init(struct homa *homa);
+int          homa_tx_pool_mem_nid(int core);
+
+#endif /* _HOMA_TX_POOL_H */
-- 
2.53.0

