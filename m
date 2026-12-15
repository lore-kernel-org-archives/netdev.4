Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=171.64.64.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371248;
	b=beRw/czHmIxUQAsIKMQ9AW82gPJP0pKH1xsiIIa8/1VcZXUtLRxArJscnwllcCLyLzr1
	 IwwqI+sg32snOLloZ1CJPLUnmANqaXif6c9PKTBe8TPhBhATGhaAyLj4FZV7b8c/7XTZP
	 ht6iPjOYoZVkzMT3gDk3LdwRS7GFgogk9OkCCnVGBIe9GvtHUbdsp/gM7Axj6z6hJ9ycQ
	 IcRNZVwn/8Vw84++DQlOPOlRAmoBsxFFP18jwF5Jq7/6WfVdWniI4jNU59vhpimyvEJNx
	 abu+jZBXsF6eEtUzaJVD0cfZ7BWQktJRCD7GLVIOPVX5Ivf2gkCYwRlAe8z50tT3GBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371248;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Score:X-Spam-Checker-Version:
	 X-Scan-Signature;
	bh=vY5Sy1MaGTqo31yy8QlmrWdZiCBOBx3JVYgYuU8y+90=;
	b=qCVXXqUgfoEIBpXQoGKbgAH6XlEEcNF6xenGoNd/oDQcQ19GCiggmVfGAqgbY1ogx+bF
	 GAGXasmc5NPkl00tSgtUQtjabpcHZya9NOmh/+icN+hwKWn+b4ON9Qt1n1eDdy9XTGYVx
	 I11TxcGSKuYfBt31AN3R/30Ccq/nV0VYrYeiLwOVb2+0UZG8hPIXKoWXk68DWBHDIMB6Z
	 El5J/LogmSsKYbRjnjvqVsG0M2idWG2vrEEwzca9pWh4L4DE0ZUl7KHJro0xwB6ys2wkj
	 6zCw+8V2RugLppbk8NrGgTEhxtVw9uoS1wRU7j/zQutcaM2R74rT4ZEGzjTQYAfCz5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.stanford.edu;
	spf=pass smtp.mailfrom=cs.stanford.edu;
	dkim=pass header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=HuTcszPZ;
	arc=none smtp.remote-ip=171.64.64.25
Received: from smtp1.cs.Stanford.EDU (smtp1.cs.stanford.edu [171.64.64.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A865D606A33F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A865D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=HuTcszPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=cs.stanford.edu; s=cs2308; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=vY5Sy1MaGTqo31yy8QlmrWdZiCBOBx3JVYgYuU8y+90=; t=1797371238; x=1798235238; 
	b=HuTcszPZJiFPX/M3YcTA5Z7sAfsGRUTcGgoRaAiZAfwnSXk18EpqA3IO/EXyEsnD6PvrW38uz5O
	vhlx+veRmeIMhoEJhtuFqyvLTx0t8HEvXKT0H6Eq4i28SFOc8ovknuXVuicQRGlTKkMqvTNl+1Ouz
	2V1Wrw/QwxsPw5rbhJq7bv/eQdgV/SaSFhVQyaIFQ6a3wZHBTER6K62itVn2HqPqPVxSBORZEe49f
	Qtq5TrIVEq6JcMSv9PjMJMnjIwUrWOPUJzwu0LZvNyDZBACeFeCZq9p2/R2/B+3j38qtWNK4fWR8w
	ZirDYZB+m2WCprtCC2hYxe+3se8n1ZSf8MRg==;
Received: from gnat-2.stanford.edu ([171.64.77.62]:60462 helo=cs.stanford.edu)
	by smtp1.cs.Stanford.EDU with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <ouster@cs.stanford.edu>)
	id 1xdaMd-0001NT-Pj; Tue, 15 Dec 2026 13:47:18 -0800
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
Subject: [PATCH net-next v21 06/15] net: homa: create homa_pool.h and homa_pool.c
Date: Tue, 15 Dec 2026 13:46:26 -0800
Message-ID: <20261215214635.67984-7-ouster@cs.stanford.edu>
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
X-Spam-Score: -96.8
X-Scan-Signature: 884a6fa3e641a1b3a054ddc1577659fd

These files implement Homa's mechanism for managing application-level
buffer space for incoming messages. This mechanism is needed to allow
Homa to copy data out to user space in parallel with receiving packets;
it was discussed in a talk at NetDev 0x17.

Signed-off-by: John Ousterhout <ouster@cs.stanford.edu>

---
Changes for v21:
* Restructure data, use new lock in homa_pool instead of the socket lock.
* Fix race during wakeups.
* Delay freeing of pools to sk_destruct (previously done at socket close, which
  had a use-after-free race).
* Fix bug in check for nonexistent buffer region.

Changes for v20:
* Add cgroup memory accounting (__GFP_ACCOUNT).
* Separate routing information (flows and dst_entry's) from the homa_peer
  struct: there can be multiple routes to a single peer.
* Don't hold locks while transmitting packets.
* Use more conservative synchronization for homa_pool ref counts
  (previous approach had races).
* Tighten limits on the sizes of buffer pools.
* Fix synchronization issues, add missing memory barriers.

Changes for v19:
* Add homa_pool_unlink and homa_pool_release functions to encapsulate
  cleanup.
* Made accounting in homa_pool_avail_bytes more precise.

Changes for v18:
* Rename homa_pool_release_buffers to homa_pool_free_bufs

Changes for v16:
* Add homa_pool_avail_bytes() for new HOMAIOCINFO ioctl

Changes for v11:
* Rework the mechanism for waking up RPCs that stalled waiting for
  buffer pool space

Changes for v10:
* Fix minor syntactic issues such as reverse xmas tree

Changes for v9:
* Eliminate use of _Static_assert
* Use new homa_clock abstraction layer.
* Allow memory to be allocated without GFP_ATOMIC
* Various name improvements (e.g. use "alloc" instead of "new" for functions
  that allocate memory)
* Remove sync.txt, move its contents into comments (mostly in homa_impl.h)

Changes for v8:
* Refactor homa_pool APIs (move allocation/deallocation into homa_pool.c,
  move locking responsibility out)

Changes for v7:
* Use u64 and __u64 properly
* Eliminate extraneous use of RCU
* Refactor pool->cores to use percpu variable
* Use smp_processor_id instead of raw_smp_processor_id
---
 net/homa/homa_pool.c | 523 +++++++++++++++++++++++++++++++++++++++++++
 net/homa/homa_pool.h | 245 ++++++++++++++++++++
 2 files changed, 768 insertions(+)
 create mode 100644 net/homa/homa_pool.c
 create mode 100644 net/homa/homa_pool.h

diff --git a/net/homa/homa_pool.c b/net/homa/homa_pool.c
new file mode 100644
index 00000000000..b1bad3dca53
--- /dev/null
+++ b/net/homa/homa_pool.c
@@ -0,0 +1,523 @@
+// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
+
+#include "homa_impl.h"
+#include "homa_pool.h"
+
+/* This file contains functions that manage user-space buffer pools for
+ * incoming messages.
+ */
+
+/**
+ * homa_pool_alloc() - Allocate and initialize a new homa_pool (it will have
+ * no region associated with it until homa_pool_set_region is invoked).
+ * @hsk:          Socket the pool will be associated with.
+ * Return: A pointer to the new pool or a negative errno.
+ */
+struct homa_pool *homa_pool_alloc(struct homa_sock *hsk)
+{
+	struct homa_pool *pool;
+
+	pool = kzalloc_obj(*pool, GFP_KERNEL_ACCOUNT);
+	if (!pool)
+		return ERR_PTR(-ENOMEM);
+	spin_lock_init(&pool->lock);
+	INIT_LIST_HEAD(&pool->waiting_for_bufs);
+	pool->hsk = hsk;
+	INIT_WORK(&pool->wakeup_work, homa_pool_wakeup_worker);
+	return pool;
+}
+
+/**
+ * homa_pool_set_region() - Associate a region of memory with a pool.
+ * @pool:         Buffer pool the region will be associated with. Must not
+ *                currently have a region associated with it.
+ * @region:       First byte of the memory region for the pool, allocated
+ *                by the application; must be page-aligned.
+ * @region_size:  Total number of bytes available at @buf_region.
+ * Return: Either zero (for success) or a negative errno for failure.
+ */
+int homa_pool_set_region(struct homa_pool *pool, void __user *region,
+			 u64 region_size)
+{
+	struct homa_pool_core __percpu *cores = NULL;
+	int i, result, num_bpages, cpu;
+	u32 *free_stack;
+	atomic_t *refs;
+	u64 min_size;
+
+	if (((uintptr_t)region) & ~PAGE_MASK) {
+		homa_sock_set_msg(pool->hsk, "buffer pool is not page aligned");
+		return -EINVAL;
+	}
+
+	/* The region must be large enough to hold a private bpage for
+	 * each core, plus enough additional space for a couple of
+	 * full-size messages.
+	 */
+	min_size = nr_cpu_ids;
+	min_size = min_size * HOMA_BPAGE_SIZE + 2 * HOMA_MAX_MESSAGE_LENGTH;
+	if (region_size < min_size) {
+		homa_sock_set_msg(pool->hsk, "buffer pool is not large enough");
+		return -EINVAL;
+	}
+
+	/* The region must not be so large that offsets into the region
+	 * overflow the 32-bit values used in bpage_offsets in
+	 * homa_recvmsg_args.
+	 */
+	if (region_size > 0x100000000ULL) {
+		homa_sock_set_msg(pool->hsk, "buffer pool cannot be larger than 4 GB");
+		return -EINVAL;
+	}
+
+	/* Allocate memory before locking the pool, so we can allocate
+	 * without GFP_ATOMIC.
+	 */
+	num_bpages = region_size >> HOMA_BPAGE_SHIFT;
+	refs = kvmalloc_array(num_bpages, sizeof(atomic_t),
+			      GFP_KERNEL | __GFP_ZERO | __GFP_ACCOUNT |
+			      __GFP_NOWARN);
+	if (!refs)
+		return -ENOMEM;
+	free_stack = kvmalloc_array(num_bpages, sizeof(*free_stack),
+				    GFP_KERNEL | __GFP_ACCOUNT | __GFP_NOWARN);
+	if (!free_stack) {
+		result = -ENOMEM;
+		goto error;
+	}
+	cores = alloc_percpu_gfp(struct homa_pool_core,
+				 GFP_KERNEL_ACCOUNT | __GFP_ZERO);
+	if (!cores) {
+		result = -ENOMEM;
+		goto error;
+	}
+
+	/* Stack the pages so that low-numbered pages are allocated first. */
+	for (i = 0; i < num_bpages; i++)
+		free_stack[i] = num_bpages - 1 - i;
+	for_each_possible_cpu(cpu)
+		per_cpu_ptr(cores, cpu)->page = -1;
+
+	homa_pool_lock(pool);
+	if (pool->region) {
+		result = -EINVAL;
+		homa_pool_unlock(pool);
+		goto error;
+	}
+
+	pool->free_bpages = num_bpages;
+	pool->free_stack = free_stack;
+	pool->num_bpages = num_bpages;
+	pool->refs = refs;
+	pool->cores = cores;
+
+	/* Barrier ensures that concurrent cores trying to access
+	 * newly-created region will see all the region's data.
+	 */
+	smp_store_release(&pool->region, (char __user *)region);
+	homa_pool_unlock(pool);
+	return 0;
+
+error:
+	kvfree(refs);
+	kvfree(free_stack);
+	free_percpu(cores);
+	return result;
+}
+
+/**
+ * homa_pool_shutdown() - Ensures that @pool's wakeup work is not running
+ * and will not be queued again. Must be called in a context that can sleep.
+ * @pool: Pool to shut down.
+ */
+void homa_pool_shutdown(struct homa_pool *pool)
+{
+	homa_pool_lock(pool);
+	pool->shutdown = true;
+	homa_pool_unlock(pool);
+	cancel_work_sync(&pool->wakeup_work);
+}
+
+/**
+ * homa_pool_free() - Destructor for homa_pool. After this method
+ * returns, the object should not be used (it will be freed here).
+ * @pool: Pool to destroy. The caller must ensure that the pool is not in
+ *        use by any other thread.
+ */
+void homa_pool_free(struct homa_pool *pool)
+{
+	if (homa_pool_exists(pool)) {
+		kvfree(pool->free_stack);
+		kvfree(pool->refs);
+		free_percpu(pool->cores);
+		pool->region = NULL;
+	}
+	kfree(pool);
+}
+
+/**
+ * homa_pool_get_rcvbuf() - Return information needed to handle getsockopt
+ * for HOMA_SO_RCVBUF.
+ * @pool:         Pool for which information is needed.
+ * @args:         Store info here.
+ */
+void homa_pool_get_rcvbuf(struct homa_pool *pool,
+			  struct homa_rcvbuf_args *args)
+{
+	args->start = (uintptr_t)pool->region;
+	args->length = (u64)pool->num_bpages << HOMA_BPAGE_SHIFT;
+}
+
+/**
+ * homa_pool_get_pages() - Allocate one or more full pages from a pool.
+ * If there isn't enough free space, @rpc is queued on @pool->waiting_for_bufs
+ * instead (unless it is dead).
+ * @rpc:          RPC on whose behalf the pages are being allocated. Must
+ *                be locked by caller.
+ * @num_pages:    Number of pages needed.
+ * @pages:        The indices of the allocated pages are stored here; caller
+ *                must ensure this array is large enough. The reference count
+ *                of each allocated page is set to 1.
+ * Return: 0 for success, -1 if there wasn't enough free space in the pool
+ * (in which case @rpc has been queued).
+ */
+int homa_pool_get_pages(struct homa_rpc *rpc, int num_pages, u32 *pages)
+	__must_hold(rpc->bucket->lock)
+{
+	struct homa_pool *pool = rpc->hsk->buffer_pool;
+	int i, num_free;
+
+	homa_pool_lock(pool);
+	num_free = pool->free_bpages;
+	if (num_free < num_pages) {
+		homa_pool_enqueue(pool, rpc);
+		homa_pool_unlock(pool);
+		return -1;
+	}
+	for (i = 0; i < num_pages; i++) {
+		pool->free_bpages--;
+		pages[i] = pool->free_stack[pool->free_bpages];
+		atomic_set(&pool->refs[pages[i]], 1);
+	}
+	homa_pool_unlock(pool);
+	return 0;
+}
+
+/**
+ * homa_pool_enqueue() - Add an RPC to the list of those waiting for
+ * buffer space, keeping the list sorted by message length (SRPT).
+ * @pool:   Pool of interest. Must be locked by caller.
+ * @rpc:    RPC that couldn't get buffer space. Must be locked by caller.
+ */
+void homa_pool_enqueue(struct homa_pool *pool, struct homa_rpc *rpc)
+	__must_hold(pool->lock)
+	__must_hold(rpc->bucket->lock)
+{
+	struct homa_rpc *other;
+
+	if (rpc->state == RPC_DEAD || WARN_ON_ONCE(!list_empty(&rpc->buf_links)))
+		return;
+
+	/* Find the first queued RPC that is longer than @rpc. If there is
+	 * none, &other->buf_links ends up pointing to the list head, so
+	 * @rpc is added at the tail.
+	 */
+	list_for_each_entry(other, &pool->waiting_for_bufs, buf_links) {
+		if (other->msgin.length > rpc->msgin.length)
+			break;
+	}
+	list_add_tail(&rpc->buf_links, &other->buf_links);
+}
+
+/**
+ * homa_pool_alloc_msg() - Allocate buffer space for an incoming message.
+ * @rpc:  RPC that needs space allocated for its incoming message (space must
+ *        not already have been allocated). The fields @msgin->num_buffers
+ *        and @msgin->buffers are filled in. Must be locked by caller.
+ * Return: The return value is normally 0, which means either buffer space
+ * was allocated or the @rpc was queued on @hsk->waiting. If a fatal error
+ * occurred, such as no buffer pool present, then a negative errno is
+ * returned.
+ */
+int homa_pool_alloc_msg(struct homa_rpc *rpc)
+	__must_hold(rpc->bucket->lock)
+{
+	struct homa_pool *pool = rpc->hsk->buffer_pool;
+	int full_pages, partial, pages_needed, i;
+	struct homa_pool_core *core = NULL;
+	u32 pages[HOMA_MAX_BPAGES];
+
+	if (!homa_pool_exists(pool))
+		return -ENOMEM;
+
+	full_pages = rpc->msgin.length >> HOMA_BPAGE_SHIFT;
+	partial = rpc->msgin.length & (HOMA_BPAGE_SIZE - 1);
+	pages_needed = full_pages;
+
+	/* If there is a partial page at the end of the message, try to
+	 * allocate it in this core's private page. If that isn't possible,
+	 * we'll get a new private page along with any full pages, so that
+	 * all of the full pages come from a single call to
+	 * homa_pool_get_pages: then a failure never leaves anything to
+	 * give back.
+	 */
+	if (partial != 0) {
+		/* Note: we can't migrate to a different core because of the
+		 * lock on @rpc.
+		 */
+		core = this_cpu_ptr(pool->cores);
+		if (core->page >= 0 &&
+		    core->allocated + partial > HOMA_BPAGE_SIZE) {
+			/* A reference count of 1 means there are no messages
+			 * using this page, so we can reuse it from the
+			 * beginning.
+			 */
+			if (atomic_read(&pool->refs[core->page])
+			    == 1) {
+				WRITE_ONCE(core->allocated, 0);
+			} else {
+				int index = core->page;
+
+				/* Must check for a race where the other refs
+				 * got dropped just after we checked.
+				 */
+				if (atomic_dec_if_positive(&pool->refs[index]) == 0) {
+					homa_pool_lock(pool);
+					homa_pool_push_free(pool, index);
+					homa_pool_check_waiting(pool);
+					homa_pool_unlock(pool);
+				}
+				WRITE_ONCE(core->page, -1);
+			}
+		}
+		if (core->page < 0)
+			pages_needed++;
+	}
+
+	if (pages_needed > 0 &&
+	    homa_pool_get_pages(rpc, pages_needed, pages) != 0)
+		return 0;
+
+	/* Fill in the full bpages. */
+	for (i = 0; i < full_pages; i++)
+		rpc->msgin.bpage_offsets[i] = pages[i] << HOMA_BPAGE_SHIFT;
+	rpc->msgin.num_bpages = full_pages;
+
+	/* Fill in a partial final page, if needed. */
+	if (partial != 0) {
+		if (pages_needed > full_pages) {
+			/* Must update the core for the new private page. */
+			WRITE_ONCE(core->page, pages[full_pages]);
+			WRITE_ONCE(core->allocated, 0);
+		}
+		atomic_inc(&pool->refs[core->page]);
+		rpc->msgin.bpage_offsets[rpc->msgin.num_bpages] =
+				((u32)core->page << HOMA_BPAGE_SHIFT) +
+				core->allocated;
+		rpc->msgin.num_bpages++;
+		WRITE_ONCE(core->allocated, core->allocated + partial);
+	}
+
+	return 0;
+}
+
+/**
+ * homa_pool_get_buffer() - Given an RPC, figure out where to store incoming
+ * message data.
+ * @rpc:        RPC for which incoming message data is being processed; its
+ *              msgin must be properly initialized and buffer space must have
+ *              been allocated for the message.
+ * @offset:     Offset within @rpc's incoming message.
+ * @available:  Will be filled in with the number of bytes of space available
+ *              at the returned address (could be zero if offset is
+ *              (erroneously) past the end of the message).
+ * Return:      The application's virtual address for buffer space corresponding
+ *              to @offset in the incoming message for @rpc.
+ */
+void __user *homa_pool_get_buffer(struct homa_rpc *rpc, int offset,
+				  int *available)
+{
+	int bpage_index, bpage_offset;
+
+	bpage_index = offset >> HOMA_BPAGE_SHIFT;
+	if (offset >= rpc->msgin.length) {
+		WARN_ONCE(true, "%s got offset %d >= message length %d\n",
+			  __func__, offset, rpc->msgin.length);
+		*available = 0;
+		return NULL;
+	}
+	bpage_offset = offset & (HOMA_BPAGE_SIZE - 1);
+	*available = (bpage_index < (rpc->msgin.num_bpages - 1))
+			? HOMA_BPAGE_SIZE - bpage_offset
+			: rpc->msgin.length - offset;
+	return rpc->hsk->buffer_pool->region +
+			rpc->msgin.bpage_offsets[bpage_index] + bpage_offset;
+}
+
+/**
+ * homa_pool_free_bufs() - Release buffer space so that it can be reused.
+ * @pool:         Pool that the buffer space belongs to. Doesn't need to
+ *                be locked.
+ * @num_buffers:  How many buffers to release.
+ * @buffers:      Points to @num_buffers values, each of which is an offset
+ *                from the start of the pool to the buffer to be released.
+ * Return:        0 for success, otherwise a negative errno.
+ */
+int homa_pool_free_bufs(struct homa_pool *pool, int num_buffers, u32 *buffers)
+{
+	bool locked = false;
+	int i, result = 0;
+
+	/* Note: a misbehaving application could free the same offset
+	 * multiple times, which could cause buffer space to be shared
+	 * across RPCs. The refs check below catches the most obvious
+	 * cases, but not all of them. Fortunately, the resulting
+	 * corruption affects only the misbehaving application (buffer
+	 * pools are not shared across applications).
+	 */
+
+	if (!homa_pool_exists(pool))
+		return -EINVAL;
+	for (i = 0; i < num_buffers; i++) {
+		u32 bpage_index = buffers[i] >> HOMA_BPAGE_SHIFT;
+		int refs;
+
+		if (bpage_index >= pool->num_bpages) {
+			result = -EINVAL;
+			break;
+		}
+		refs = atomic_dec_if_positive(&pool->refs[bpage_index]);
+		if (refs < 0) {
+			/* Page was already free. */
+			result = -EINVAL;
+			continue;
+		}
+		if (refs == 0) {
+			/* Take the pool lock once, for all freed pages. */
+			if (!locked) {
+				homa_pool_lock(pool);
+				locked = true;
+			}
+			homa_pool_push_free(pool, bpage_index);
+		}
+	}
+	if (locked) {
+		homa_pool_check_waiting(pool);
+		homa_pool_unlock(pool);
+	}
+	return result;
+}
+
+/**
+ * homa_pool_check_waiting() - This function is typically invoked after
+ * bpages have been freed. If the pool now contains enough free pages for
+ * waiting RPC(s) to restart, arrange for that to happen (asynchronously).
+ * @pool:      Pool to check.
+ */
+void homa_pool_check_waiting(struct homa_pool *pool)
+	__must_hold(pool->lock)
+{
+	if (pool->shutdown || !homa_pool_head_fits(pool))
+		return;
+	queue_work(system_bh_wq, &pool->wakeup_work);
+}
+
+/**
+ * homa_pool_wakeup_worker() - This function is invoked through the worker
+ * mechanism to check for RPCs waiting on a buffer pool and wakeup those
+ * whose memory needs can now be met.
+ * @work:   The wakeup_work field of a homa_pool.
+ */
+void homa_pool_wakeup_worker(struct work_struct *work)
+{
+	struct homa_pool *pool = container_of(work, struct homa_pool,
+					      wakeup_work);
+	struct homa_rpc *rpc;
+
+	if (!homa_pool_exists(pool))
+		return;
+
+	while (1) {
+		homa_pool_lock(pool);
+		if (pool->shutdown || !homa_pool_head_fits(pool)) {
+			homa_pool_unlock(pool);
+			break;
+		}
+		rpc = list_first_entry(&pool->waiting_for_bufs,
+				       struct homa_rpc, buf_links);
+		list_del_init(&rpc->buf_links);
+
+		/* Take a reference to keep the RPC alive after we release
+		 * the pool lock (the RPCs presence on the waiting list has
+		 * been keeping it alive, but once we release the pool lock
+		 * homa_pool_unlink can complete and the RPC can be freed).
+		 */
+		homa_rpc_hold(rpc);
+		homa_pool_unlock(pool);
+
+		homa_rpc_lock(rpc);
+		if (rpc->state != RPC_DEAD) {
+			homa_pool_alloc_msg(rpc);
+			if (rpc->msgin.num_bpages > 0)
+				homa_pool_wakeup_rpc(rpc);
+		}
+		homa_rpc_unlock(rpc);
+		homa_rpc_put(rpc);
+	}
+}
+
+/**
+ * homa_pool_wakeup_rpc() - This function is invoked when an RPC that had
+ * blocked waiting for buffer space finally gets the space it needs. It
+ * arranges for transmission of the RPC's data to resume.
+ * @rpc:    RPC to wake up
+ */
+void homa_pool_wakeup_rpc(struct homa_rpc *rpc)
+	__must_hold(rpc->bucket->lock)
+{
+	struct homa_resend_hdr resend;
+
+	/* Any packets that arrived while the RPC was waiting for buffers
+	 * were dropped, so request retransmission of everything the sender
+	 * has transmitted so far (length -1). Don't request the entire
+	 * message: the sender would treat that as an implicit grant for
+	 * the whole message.
+	 */
+	resend.offset = htonl(0);
+	resend.length = htonl(-1);
+
+	homa_xmit_control(RESEND, &resend, sizeof(resend), rpc);
+}
+
+/**
+ * homa_pool_avail_bytes() - Return a count of the number of bytes currently
+ * unused and available for allocation in a pool.
+ * @pool:    Pool of interest.
+ * Return:    See above.
+ */
+u64 homa_pool_avail_bytes(struct homa_pool *pool)
+{
+	u64 avail;
+	int cpu;
+
+	if (!homa_pool_exists(pool))
+		return 0;
+	avail = (u64)READ_ONCE(pool->free_bpages) << HOMA_BPAGE_SHIFT;
+	for_each_possible_cpu(cpu) {
+		struct homa_pool_core *core = per_cpu_ptr(pool->cores, cpu);
+		int page;
+
+		/* The code below is unsynchronized, which means it could
+		 * produce inaccurate results (but it won't crash).
+		 */
+		page = READ_ONCE(core->page);
+		if (page >= 0) {
+			if (atomic_read(&pool->refs[page]) > 1)
+				avail += HOMA_BPAGE_SIZE -
+					 READ_ONCE(core->allocated);
+			else
+				avail += HOMA_BPAGE_SIZE;
+		}
+	}
+	return avail;
+}
diff --git a/net/homa/homa_pool.h b/net/homa/homa_pool.h
new file mode 100644
index 00000000000..20c7deff960
--- /dev/null
+++ b/net/homa/homa_pool.h
@@ -0,0 +1,245 @@
+/* SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+ */
+
+/* This file contains definitions used to manage user-space buffer pools.
+ */
+
+#ifndef _HOMA_POOL_H
+#define _HOMA_POOL_H
+
+#include <linux/percpu.h>
+
+#include "homa_rpc.h"
+
+/**
+ * struct homa_pool_core - Holds core-specific data for a homa_pool: a
+ * private bpage out of which that core allocates space for the partial
+ * (final) bpages of messages. Note: we get exclusive access to the struct
+ * for the current core by disabling BH (e.g., by acquiring a lock), which
+ * prevents the thread from migrating to a different core. Other cores
+ * may read the fields without synchronization so the owning core must use
+ * WRITE_ONCE to modify them.
+ */
+struct homa_pool_core {
+	/**
+	 * @page: Index of this core's private bpage, or -1 if the core
+	 * doesn't currently own a bpage. While this is >= 0 the core
+	 * holds one reference on the bpage.
+	 */
+	int page;
+
+	/**
+	 * @allocated: Number of (initial) bytes of @page that have already
+	 * been allocated.
+	 */
+	int allocated;
+};
+
+/**
+ * struct homa_pool - Describes a pool of buffer space for incoming
+ * messages for a particular socket; managed by homa_pool.c. The pool is
+ * divided up into "bpages", which are a multiple of the hardware page size.
+ * A bpage may be owned by a particular core so that it can more efficiently
+ * allocate space for small messages.
+ */
+struct homa_pool {
+	/**
+	 * @lock: Protects @free_bpages, @free_stack, @waiting_for_bufs, and
+	 * @shutdown. Always the innermost lock: no other lock may be
+	 * acquired while holding it.
+	 */
+	spinlock_t lock;
+
+	/** @free_bpages: Number of valid entries in @free_stack. */
+	int free_bpages;
+
+	/**
+	 * @free_stack: Indices of bpages whose reference counts are zero;
+	 * the first @free_bpages entries are valid. Used as a stack so
+	 * that recently freed (and hence cache-warm) pages are reused first.
+	 * Dynamically allocated.
+	 */
+	u32 *free_stack;
+
+	/**
+	 * @waiting_for_bufs: RPCs that are blocked waiting for bpages for
+	 * their incoming message (linked via rpc->buf_links). Sorted in
+	 * increasing order of message length. Must hold the RPC lock and
+	 * @lock to add to the list; must hold @lock to remove.
+	 */
+	struct list_head waiting_for_bufs;
+
+	/**
+	 * @shutdown: Set by homa_pool_shutdown; once set, @wakeup_work will
+	 * not be scheduled again.
+	 */
+	bool shutdown;
+
+	/**
+	 * @hsk: the socket that this pool belongs to.
+	 */
+	struct homa_sock *hsk;
+
+	/**
+	 * @wakeup_work: used to execute homa_pool_wakeup_worker, which
+	 * retries allocation for waiting RPCs in a context where no locks
+	 * are held. (at the time when bpages are freed, locks may be held
+	 * that conflict with the needs of homa_pool_wakeup_worker).
+	 */
+	struct work_struct wakeup_work;
+
+	/**
+	 * @region: beginning of the pool's region (in the app's virtual
+	 * memory). Divided into bpages. 0 means the pool hasn't yet been
+	 * initialized. This pointer is used for lock-free synchronization
+	 * between a core creating the region and other cores attempting
+	 * to use it.
+	 */
+	char __user *region;
+
+	/** @num_bpages: total number of bpages in the pool. */
+	int num_bpages;
+
+	/**
+	 * @refs: array of reference counts, one for each bpage. The reference
+	 * count for a page includes 1 for each message that is using the page,
+	 * plus 1 if the page is currently a core's private page. The page is
+	 * on @free_stack if and only if its reference count is zero.
+	 * Dynamically allocated.
+	 */
+	atomic_t *refs;
+
+	/** @cores: core-specific info; dynamically allocated. */
+	struct homa_pool_core __percpu *cores;
+};
+
+struct   homa_pool *homa_pool_alloc(struct homa_sock *hsk);
+int      homa_pool_alloc_msg(struct homa_rpc *rpc);
+u64      homa_pool_avail_bytes(struct homa_pool *pool);
+void     homa_pool_check_waiting(struct homa_pool *pool);
+void     homa_pool_enqueue(struct homa_pool *pool, struct homa_rpc *rpc);
+void     homa_pool_free(struct homa_pool *pool);
+void __user *homa_pool_get_buffer(struct homa_rpc *rpc, int offset,
+				  int *available);
+int      homa_pool_get_pages(struct homa_rpc *rpc, int num_pages, u32 *pages);
+void     homa_pool_get_rcvbuf(struct homa_pool *pool,
+			      struct homa_rcvbuf_args *args);
+int      homa_pool_free_bufs(struct homa_pool *pool, int num_buffers,
+			     u32 *buffers);
+void     homa_pool_lock_slow(struct homa_pool *pool);
+int      homa_pool_set_region(struct homa_pool *pool, void __user *region,
+			      u64 region_size);
+void     homa_pool_shutdown(struct homa_pool *pool);
+void     homa_pool_wakeup_rpc(struct homa_rpc *rpc);
+void     homa_pool_wakeup_worker(struct work_struct *work);
+
+/**
+ * homa_pool_lock() - Acquire the lock for a buffer pool.
+ * @pool:     Buffer pool to lock.
+ */
+static inline void homa_pool_lock(struct homa_pool *pool)
+	__acquires(pool->lock)
+{
+	spin_lock_bh(&pool->lock);
+}
+
+/**
+ * homa_pool_unlock() - Release the lock for a buffer pool.
+ * @pool:   Buffer pool to unlock.
+ */
+static inline void homa_pool_unlock(struct homa_pool *pool)
+	__releases(pool->lock)
+{
+	spin_unlock_bh(&pool->lock);
+}
+
+/**
+ * homa_pool_unlink() - Remove an RPC from any lists related to buffer
+ * pool memory, so the RPC will not be accessed by this module again.
+ * @rpc:     RPC to unlink. Must be locked.
+ */
+static inline void homa_pool_unlink(struct homa_rpc *rpc)
+	__must_hold(rpc->bucket->lock)
+{
+	struct homa_pool *pool;
+
+	/* An RPC is added to waiting_for_bufs only by code that holds the
+	 * RPC's lock, so this check needs no pool lock; most RPCs don't wait
+	 * for buffers, so we avoid having to lock the pool.
+	 */
+	if (list_empty(&rpc->buf_links))
+		return;
+	pool = rpc->hsk->buffer_pool;
+	homa_pool_lock(pool);
+	list_del_init(&rpc->buf_links);
+	homa_pool_unlock(pool);
+}
+
+/**
+ * homa_pool_release() - Invoked when RPCs are being reaped: releases
+ * pool space owned by the RPC.
+ * @rpc:        RPC to clean up. Caller must ensure that no-one else can
+ *              access the RPC concurrently (e.g., it is being reaped).
+ */
+static inline void homa_pool_release(struct homa_rpc *rpc)
+{
+	if (rpc->msgin.num_bpages > 0) {
+		homa_pool_free_bufs(rpc->hsk->buffer_pool,
+				    rpc->msgin.num_bpages,
+				    rpc->msgin.bpage_offsets);
+		rpc->msgin.num_bpages = 0;
+	}
+}
+
+/**
+ * homa_pool_exists() - Determine whether a pool has been fully initialized
+ * with a memory region.
+ * @pool:     Pool to check.
+ * Return:    True if there is a memory region associated with the pool,
+ *            false if SO_HOMA_RCVBUF hasn't been invoked for the socket.
+ */
+static inline bool homa_pool_exists(struct homa_pool *pool)
+{
+	/* This barrier allows lockless concurrent allocation of the pool:
+	 * it ensures that if the pool exists we'll see all of the initialized
+	 * values related to the pool.
+	 */
+	return smp_load_acquire(&pool->region);
+}
+
+/**
+ * homa_pool_push_free() - Return a bpage whose reference count has just
+ * reached zero to the free stack.
+ * @pool:   Pool containing the bpage. Must be locked by caller.
+ * @index:  Index of the bpage.
+ */
+static inline void homa_pool_push_free(struct homa_pool *pool, u32 index)
+	__must_hold(pool->lock)
+{
+	WARN_ON_ONCE(pool->free_bpages >= pool->num_bpages);
+	pool->free_stack[pool->free_bpages] = index;
+	pool->free_bpages++;
+}
+
+/**
+ * homa_pool_head_fits() - Determine whether there is now enough free
+ * space for the first RPC waiting for buffers.
+ * @pool:   Pool of interest. Must be locked by caller.
+ * Return:  True if there is a waiting RPC and its message would fit in
+ *          the bpages that are currently free; false otherwise.
+ */
+static inline bool homa_pool_head_fits(struct homa_pool *pool)
+	__must_hold(pool->lock)
+{
+	struct homa_rpc *rpc;
+	int pages_needed;
+
+	if (list_empty(&pool->waiting_for_bufs))
+		return false;
+	rpc = list_first_entry(&pool->waiting_for_bufs, struct homa_rpc,
+			       buf_links);
+	pages_needed = (rpc->msgin.length + HOMA_BPAGE_SIZE - 1) >>
+		       HOMA_BPAGE_SHIFT;
+	return pool->free_bpages >= pages_needed;
+}
+
+#endif /* _HOMA_POOL_H */
-- 
2.53.0

