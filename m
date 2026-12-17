Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465917;
	b=Uk+DtZ5JrrJ4rfHNvFhanGGHsmpLrbB7IyDbWQI/FXQoRO+kHIa+XYvUWetBa0MJnZzS
	 HF87UUKUvnTECZL4aOKG7KxgDhP5H1xMcsNkHst95wV8g0sHaz0HUFjAdqpuD5CAE3yq+
	 mJJDYJnMJraizxx1q6ZLeSMALl9mT5OuLxZy53C94hE8G8mbFBBgRZmcIeR60yxP7RrGZ
	 rBo0UpyPLfjkuhRMeYznLLhypKJaSyVezQTQyi/s3nrKBZIbprupVI5WsWs2Coc9Do6Os
	 57WP+yQ8iyXAZw0JSbR1z0MwEybGshDukmJMq+5k/hOiHC2E2xclrXHNu9o7QrLgumQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465917;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+k5UG2V/e/UadWVP3EEOY649y/sm/znk3OV0DJsosKY=;
	b=eUTY90lQD7HqhsPU54xhOCb+YleA+qZmeseSW8TwvVzIkljQOWFP+ITA9UIKZCjv/Df4
	 opnjc5BVAvJuQGjdtPMI+NcLf31WsJ1IGVi830IpMgfQbIviahFPAU+qSrt3/ZrYW4wpt
	 ch572fyX/9+FVJUe9CgxJhuilrj9CdTx2ZYWkm+2/M9jW9cjHWxqacGdyYMJKOzjnaXXF
	 CN6gSxr7eTCAf1mZh+4spLy20ymQiuF5Nqm/TbXxwFS/esCbMLks73Eh/MhlAab74xnLU
	 +ODT2y15M7bSBw/vA0T7f4fIZT0SIsmEaCFI1WGPUV7qeP5aXB+6jJZ6Q+QPqaoW72Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxukvk3S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D2D606A327;
	Thu, 17 Dec 2026 00:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxukvk3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A3D1F01564;
	Thu, 17 Dec 2026 00:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465917;
	bh=+k5UG2V/e/UadWVP3EEOY649y/sm/znk3OV0DJsosKY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mxukvk3S8ospDJDkz3cAE+IUkSAjEOp2H1wsbyxr13fM7hYukEZ3ytQqE8+5jpNp0
	 /c4JU8ltPLvSvaKC90bB7J6VKt3BrVW347P1/EFdQWgx1QbJm26Mu5KYHJUePoSsiH
	 mo+zs1H7hTg8vYKGPyIkmekBCWx5+eFVzhxoLb5+gCTLxRMlgFGoKxNUzQ5GHzWPd2
	 MPFgVY5O+5w4v/O/oWsB1OA9XwCs95gwCZ/s6Zeg9ZXtTulEiYluuKT2mIbuqNXCgl
	 /ooatBNjywtT29L6CxRqR6MEktarfSst+n92kX/i5P0B5vIjSFtOZnKdsV/mDhSeb9
	 7p6EaBBpY4EHQ==
Subject: Re: [PATCH net-next v21 04/15] net: homa: create homa_tx_pool.h and
 homa_tx_pool.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:16 +0000
Message-ID: <179746591608.3147.12582094287029789006@kernel.org>
In-Reply-To: <20261215214635.67984-5-ouster@cs.stanford.edu>
References: <20261215214635.67984-5-ouster@cs.stanford.edu>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 5 · Low: 7

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Bulk user-driven TX payload is allocated with GFP_ATOMIC and is
  never charged to a memcg.
- [Medium] homa_tx_pool_gc() never gives any pool page back to the
  kernel, so the per-node TX pools only grow.
- [Medium] Memory reclaim cannot touch the per-node TX page pools.
- [Medium] net: homa: hardcoded HOMA_TX_PAGE_ORDER inflates pool size
  across page sizes
- [Medium] net: homa: racy lockless _zonerefs walk in
  homa_tx_pool_mem_nid()
- [Medium] net: homa: min() signedness build error in fragment copy
  helpers
- [Low] The commit message is one sentence that mentions only "reusable
  pools of pages (one per NUMA node)".
- [Low] Several comments and kernel-doc contracts do not match the code.
- [Low] The new code nests locks in a way the Homa lock hierarchy in
  homa_impl.h does not allow.
- [Low] The homa_copy_iter_to_frags() kernel-doc lists only "0 for
  success; -EINVAL if there isn't enough room", but the function also…
- [Low] Ownership of the frags array is documented inconsistently.
- [Low] homa_tx_pool_alloc_page() reads pool->avail with a plain load
  outside pool->mutex (`if (pool->avail) {`) as a fast-path check.
- [Low] net: homa: frag_page_set() duplicates skb_frag_fill_page_desc()

--

net: homa: create homa_tx_pool.h and homa_tx_pool.c

This commit adds per-NUMA-node pools of order-4 pages that hold the data
of outgoing Homa messages. It also adds a per-CPU cached page for carving
smaller fragments, and a timer-driven gc that returns idle pool pages to
the kernel. Two helpers for copying data into fragment arrays are
included as well.

> diff --git a/net/homa/homa_tx_pool.c b/net/homa/homa_tx_pool.c
> new file mode 100644
> index 0000000000000..763272093fe1d
> --- /dev/null
> +++ b/net/homa/homa_tx_pool.c
> @@ -0,0 +1,583 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file manages a reusable pools of pages (one per NUMA node), that
> + * are used to hold the data of outgoing Homa messages. Homa uses these
> + * custom pools rather than, say, page_pools because Homa can free pages
> + * from its pools more aggressively than in page_pool. And, this module
> + * also implements a one-page cache page per core to use for allocating
> + * smaller chunks of tx memory.
> + */

[Severity: Low]
The commit message only says:

  These files manage reusable pools of pages (one per NUMA node), which
  are used to hold the data of outgoing Homa messages.

The patch adds more than that:

  - a per-CPU page fragment cache with refcount-based reuse in
    __homa_tx_pool_alloc_frag()
  - a timer-driven gc tuned by tx_page_frees_per_sec and
    tx_page_pool_min_kb
  - a copy of the MM zonelist walk in homa_tx_pool_mem_nid(), whose own
    comment says it duplicates __next_zones_zonelist
  - two frag copy helpers

The comment above compares against page_pool, which is an RX/DMA facility.
Could the commit message explain why the existing TX-side page_frag_cache
and sk_page_frag() infrastructure is not enough here? Could it also give
the memory ceiling of these pools and say how they interact with reclaim?

Also, the v21 changelog entry "Fix arithmetic and pointer-related bugs"
does not say what was changed.

[ ... ]

> +/**
> + * __homa_tx_pool_alloc_frag() - Allocate space for a single fragment.
> + * Caller must have disabled interrupts.

[Severity: Low]
This isn't a bug, but is this precondition accurate? The only caller,
homa_tx_pool_alloc(), disables BH and holds preempt_lock, but leaves
interrupts enabled:

	local_bh_disable();
	local_lock_nested_bh(&homa_tx_pool_core.preempt_lock);

The callee path also does spin_lock_bh()/spin_unlock_bh() on pool->mutex
in homa_tx_pool_alloc_page(). That is not allowed with interrupts
disabled.

A few other comments also don't match the code.

The homa_tx_pool_alloc_page() kernel-doc says "Any existing page is
released", but nothing in that function releases tx_core->page. The
caller, __homa_tx_pool_alloc_frag(), does that, and only conditionally.

In homa_impl.h, max_numa is documented as "Highest NUMA node id in use by
any core". homa_tx_pool_init() sets it from for_each_node(), which also
includes nodes without CPUs.

In homa_tx_pool.h, the HOMA_TX_PAGE_SIZE and HOMA_TX_PAGE_SHIFT comments
refer to HOMA_PAGE_ORDER and HOMA_PAGE_SIZE, which don't exist.

[ ... ]

> +struct page *homa_tx_pool_alloc_page(struct homa_tx_pool_core *tx_core,
> +				     struct homa_tx_pool *pool, int *length)
> +{
> +	struct page *page;

[ ... ]

> +	/* Step 2: can we retrieve a page from the pool for this NUMA node? */
> +	if (pool->avail) {

[Severity: Low]
This reads pool->avail without holding pool->mutex. Other CPUs update it
under the lock in homa_tx_pool_alloc_page(), homa_tx_pool_free() and
homa_tx_pool_gc().

The value is rechecked under the lock, so the result is still correct.
Should this lockless read use READ_ONCE() or data_race() so that KCSAN
does not report it?

> +		spin_lock_bh(&pool->mutex);

[Severity: Low]
This lock is taken while homa_tx_pool_alloc() holds
homa_tx_pool_core.preempt_lock through local_lock_nested_bh(). The error
path in homa_tx_pool_alloc() does the same nesting through
homa_tx_pool_free().

The locking strategy comment in homa_impl.h says:

 * 1. Except for RPC locks, socket locks, and the grant lock, all locks
 *    should be considered "leaf" locks: don't acquire other locks while
 *    holding them.

preempt_lock is tracked by lockdep, and on PREEMPT_RT it is a real
per-CPU lock. I don't see the reverse nesting anywhere in the series.

Should the preempt_lock -> pool->mutex order be added to the documented
hierarchy?

> +
> +		/* Must recheck: could have changed before locked. */
> +		if (pool->avail) {

[ ... ]

> +	/* Step 3: can we allocate a big page? */
> +	page = alloc_pages(GFP_ATOMIC | __GFP_COMP | __GFP_NOWARN |
> +			   __GFP_NORETRY, HOMA_TX_PAGE_ORDER);
> +	if (likely(page)) {
> +		*length = HOMA_TX_PAGE_SIZE;
> +		return page;
> +	}
> +
> +	/* Step 4: can we allocate a normal page? */
> +	page = alloc_page(GFP_ATOMIC);

[Severity: Medium]
net: homa: hardcoded HOMA_TX_PAGE_ORDER inflates pool size across page sizes

Consequence and blast radius: Hardcoding HOMA_TX_PAGE_ORDER to 4 in net/homa/homa_tx_pool.h scales HOMA_TX_PAGE_SIZE and per-NUMA pool capacity proportionally to PAGE_SIZE, causing excessive memory retention (up to 1 GB per NUMA node plus 1 MB per CPU on 64KB-page kernels) and defeating NUMA page pooling under fragmentation on non-4KB-page architectures, without causing crashes or memory corruption. Actor, privilege, and threat-model boundary: Triggered by normal Homa traffic from any sender on 16KB- or 64KB-page kernels; this is a regular portability and memory-footprint defect rather than a security vulnerability because pool retention remains bounded by HOMA_TX_POOL_LIMIT and is drained by homa_tx_pool_gc(). Likelihood and preconditions: Directly affects all 16KB- and 64KB-page architectures (such as arm64 and powerpc64) running Homa under normal traffic, as HOMA in net/homa/Kconfig is architecture-independent.

1. net/homa/homa_tx_pool.h defines HOMA_TX_PAGE_ORDER as 4 (line 15), HOMA_TX_PAGE_SIZE as (PAGE_SIZE << HOMA_TX_PAGE_ORDER) (line 20), and HOMA_TX_POOL_LIMIT as 1000 (line 45).
2. On 4KB-page kernels (such as x86_64), each pooled page is 64 KB (order 4, exceeding PAGE_ALLOC_COSTLY_ORDER of 3) and each per-NUMA pool caches up to 64 MB. On 16KB-page kernels, each pooled page grows to 256 KB (256 MB per NUMA node). On 64KB-page kernels (such as arm64 or powerpc64 with 64K pages), each pooled page balloons 16x to 1 MB, causing homa_tx_pool_alloc_page() (net/homa/homa_tx_pool.c:333) to request 1 MB physically contiguous GFP_ATOMIC buddy allocations and allowing up to 1 GB to be cached per NUMA node plus 1 MB per CPU in homa_tx_pool_core.page.
3. When 1 MB order-4 GFP_ATOMIC allocations fail under memory fragmentation on 64KB-page systems, Step 4 falls back to order-0 alloc_page(GFP_ATOMIC) (64 KB, line 341), which homa_tx_pool_free() (line 381) refuses to cache because compound_order(page) == HOMA_TX_PAGE_ORDER is false, bypassing the NUMA TX pool even though 64 KB matches the intended pool page size.
4. By contrast, receive buffers in include/uapi/linux/homa.h (HOMA_BPAGE_SIZE = 1 << 16) and core kernel fragment caches in include/linux/mm_types_task.h (PAGE_FRAG_CACHE_MAX_SIZE and PAGE_FRAG_CACHE_MAX_ORDER via get_order()) derive page order from a fixed byte target so allocation order and pool memory stay bounded across page sizes. Verified unchanged through series end commit 30d783bb3058.

[Severity: High]
These allocations hold user payload from sendmsg(). Is GFP_ATOMIC the
right choice for them?

The whole loop in homa_tx_pool_alloc() runs under local_bh_disable() and
local_lock_nested_bh(). The caller, homa_tx_copy_from_user(), also holds
rpc->bucket->lock. So every allocation on this path has to be atomic,
including the kvmalloc_array() for the frag array. Userspace decides the
amount:

sendmsg()
  homa_tx_copy_from_user()
    homa_tx_pool_alloc()
      homa_tx_pool_alloc_page()
        alloc_pages(GFP_ATOMIC | ...)

GFP_ATOMIC includes __GFP_HIGH. Can an unprivileged user use this path to
drain the reserves below the min watermark? Real atomic users, such as RX
refill, depend on those reserves.

None of these allocations use __GFP_ACCOUNT, and there is no socket memory
charging, so the pages are never charged to the sender's memcg. The only
bound is sk_wmem_alloc against sk_sndbuf, per socket. sk_sndbuf comes
from wmem_max, which defaults to 100000000. With no protocol-wide limit,
N sockets can pin about N x 100 MB.

Other Homa allocations are accounted. For example, homa_sock_kzalloc()
uses set_active_memcg() with GFP_ATOMIC | __GFP_ACCOUNT, and homa_pool
uses __GFP_ACCOUNT.

Also, the order-0 fallback has no __GFP_NOWARN. Under ordinary memory
pressure, could these failures flood the log with allocation warnings?

> +	if (likely(page)) {
> +		*length = PAGE_SIZE;
> +		return page;
> +	}
> +	return NULL;
> +}
> +
> +/**
> + * homa_tx_pool_free() - Release one or more fragments previously allocated
> + * by homa_tx_pool_alloc.

[ ... ]

> + * @frags:       Pointer to array of fragments to free; must not be used
> + *               after this function returns.
> + */

[Severity: Low]
This isn't a bug, but the comment suggests that homa_tx_pool_free() takes
ownership of the frags array. It never kvfree()s it, and both callers
keep using the pointer and free it themselves.

Here is the error path in homa_tx_pool_alloc():

	homa_tx_pool_free(homa, nid, frags_allocated, cur_frags);
	if (cur_frags != *frags)
		kvfree(cur_frags);

homa_rpc_reap() also calls kvfree(rpc->msgout.frags) right after
homa_tx_pool_free().

Could the comment say that the caller still owns the array and must free
it? The homa_tx_pool_alloc() kernel-doc says *frags may be replaced with a
kvmalloc'd block, but it also doesn't say who frees that block.

> +void homa_tx_pool_free(struct homa *homa, int nid, int num_frags,
> +		       skb_frag_t *frags)
> +{

[ ... ]

> +		if (compound_order(page) == HOMA_TX_PAGE_ORDER &&
> +		    page_to_nid(page) == nid &&
> +		    page_ref_count(page) == 1 &&
> +		    pool->avail < HOMA_TX_POOL_LIMIT) {
> +			pool->pages[pool->avail] = page;
> +			pool->avail++;

[Severity: Medium]
Can memory reclaim get any of these pages back?

Each possible NUMA node's pool can hold up to HOMA_TX_POOL_LIMIT (1000)
idle order-4 pages. That is about 64 MB per node with 4K pages, or about
1 GB per node with 64K pages.

There is no shrinker or other memory pressure hook. The only release path
is homa_tx_pool_gc(), which:

  - runs from the Homa timer
  - is rate-limited by tx_page_frees_per_sec
  - ignores memory pressure
  - drains only one pool every 0.5 seconds, the one with the highest
    low_mark

Normal TX traffic from any user who can send Homa messages fills these
pools. Can the system then hit OOM while kswapd and direct reclaim cannot
touch this idle cache?

> +		} else {
> +			put_page(page);
> +		}
> +	}
> +	spin_unlock_bh(&pool->mutex);
> +}

[ ... ]

> +void homa_tx_pool_gc(struct homa *homa)
> +{

[ ... ]

> +	/* Make sure we have space in which to collect pages to free. */
> +	release_max = homa->tx_page_frees_per_sec / 2;

[Severity: Medium]
Is tx_page_frees_per_sec ever set to a nonzero value?

homa_init() memsets struct homa to zero. homa_tx_pool_init() sets
tx_page_pool_min_kb but not tx_page_frees_per_sec, and neither does the
defaults block in homa_init(). No sysctl table in net/homa references the
field, even though homa_impl.h says "Set externally via sysctl".

If it stays 0, then release_max is 0, release is capped at 0 further
down, and this loop never runs:

	for (i = 0; i < release; i++) {
		max_pool->avail--;
		homa->tx_pages_to_free[i] = max_pool->pages[max_pool->avail];
	}

Doesn't that mean homa_tx_pool_gc() never returns pool pages to the
kernel? Each node's pool would then stay filled up to HOMA_TX_POOL_LIMIT
until the module is unloaded.

[ ... ]

> +/**
> + * homa_copy_iter_to_frags() - Copy data from an iterator (presumably
> + * referring to user-space data) into an array of fragments.

[ ... ]

> + * Return:     0 for success; -EINVAL if there isn't enough room in the
> + *             fragments for the new bytes.
> + */

[ ... ]

> +			result = copy_from_iter(vaddr + p_off, p_len, iter);
> +			kunmap_local(vaddr);
> +			if (result != p_len)
> +				return -EFAULT;

[Severity: Low]
This isn't a bug, but the kernel-doc above lists only 0 and -EINVAL.
Could it also list this -EFAULT return? It could also note that after this
failure the iterator has advanced but filler->offset has not.

[ ... ]

> @@ -0,0 +1,583 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file manages a reusable pools of pages (one per NUMA node), that
> + * are used to hold the data of outgoing Homa messages. Homa uses these
> + * custom pools rather than, say, page_pools because Homa can free pages
> + * from its pools more aggressively than in page_pool. And, this module
> + * also implements a one-page cache page per core to use for allocating
> + * smaller chunks of tx memory.
> + */
> +
> +#include "homa_impl.h"
> +#include "homa_tx_pool.h"
> +
> +DEFINE_PER_CPU(struct homa_tx_pool_core, homa_tx_pool_core);
> +
> +static void frag_page_set(skb_frag_t *frag, struct page *page)
> +{
> +	frag->netmem = page_to_netmem(page);
> +}
> +
> +/**
> + * homa_tx_pool_init() - Invoked when a struct homa is created; initializes
> + * information related to this module.
> + * @homa:        Shared information about the Homa transport; pool-related
> + *               fields are assumed to have been initialized to zero.
> + * Return:       0 for success, negative errno on error
> + */
> +int homa_tx_pool_init(struct homa *homa)
> +{
> +	u64 min_kb;
> +	int i, nid;
> +
> +	min_kb = 3 * HOMA_MAX_MESSAGE_LENGTH;
> +	do_div(min_kb, 1000);
> +	homa->tx_page_pool_min_kb = min_kb;
> +
> +	/* Create a page pool for each NUMA node. */
> +	homa->max_numa = -1;
> +	for_each_node(nid) {
> +		struct homa_tx_pool *pool;
> +
> +		pool = kzalloc_obj(*pool, GFP_KERNEL);
> +		if (!pool)
> +			goto error;
> +		spin_lock_init(&pool->mutex);
> +		homa->tx_pools[nid] = pool;
> +		homa->max_numa = nid;
> +	}
> +
> +	/* Associate each core with the appropriate NUMA node. */
> +	for_each_possible_cpu(i) {
> +		struct homa_tx_pool_core *tx_core;
> +		int nid;
> +
> +		nid = homa_tx_pool_mem_nid(i);
> +		tx_core = &per_cpu(homa_tx_pool_core, i);
> +		local_lock_init(&tx_core->preempt_lock);
> +		tx_core->nid = nid;
> +	}
> +	pr_notice("%s found max NUMA node %d\n", __func__, homa->max_numa);
> +	return 0;
> +
> +error:
> +	homa_tx_pool_cleanup(homa);
> +	return -ENOMEM;
> +}
> +
> +/**
> + * homa_tx_pool_mem_nid() - Given a core number, return the NUMA node id
> + * that will be used by default for allocating memory on that core. This may
> + * be different from core's NUMA node if core's NUMA node is memoryless.
> + * @core:   Core whose memory NUMA node is needed.
> + * Return:  See above.
> + */
> +int homa_tx_pool_mem_nid(int core)

[Severity: Medium]
net: homa: racy lockless _zonerefs walk in homa_tx_pool_mem_nid()

Consequence and blast radius: Reaching directly into MM-private zonelist internals without zonelist_update_seq synchronization or READ_ONCE() can cause a kernel NULL pointer dereference in zone_to_nid() under CONFIG_NUMA (crash), torn (zone, zone_idx) reads, or walking past an overwritten NULL terminator during concurrent memory hotplug, while also violating kernel subsystem layering by duplicating unexported MM internals. Actor, privilege, and threat-model boundary: Memory hotplug is a privileged administrative or hypervisor/hardware operation (outside the unprivileged user security boundary under Documentation/process/threat-model.rst), while homa_tx_pool_gc() runs every 0.5 seconds in the homa_timer kthread. Likelihood and preconditions: Requires CONFIG_NUMA and CONFIG_MEMORY_HOTPLUG with an active memory hotplug zonelist rebuild racing against the narrow window in homa_tx_pool_mem_nid(), making Medium the calibrated severity.

1. homa_tx_pool_mem_nid() at net/homa/homa_tx_pool.c:75-90 explicitly comments that it duplicates unexported __next_zones_zonelist() and walks node_zonelist(nid, GFP_ATOMIC)->_zonerefs directly. Across the entire kernel tree, net/homa/homa_tx_pool.c is the sole caller outside mm/ and include/linux/mmzone.h accessing struct zonelist._zonerefs directly.
2. homa_tx_pool_gc() at net/homa/homa_tx_pool.c:483-491 invokes homa_tx_pool_mem_nid(i) periodically at runtime for all possible CPUs specifically to react to hotplug updates.
3. During memory hotplug, __build_all_zonelists() (mm/page_alloc.c:6055-6112) acquires write_seqlock_irqsave(&zonelist_update_seq, flags) (without stop_machine()) and rewrites _zonerefs in place via build_zonelists() -> build_node_zonelist(), updating zoneref->zone and zoneref->zone_idx separately and writing zonerefs->zone = NULL (mm/page_alloc.c:5985). Because hotplug modifies zonelists in place, include/linux/mmzone.h:1855-1859 defines zonelist_zone() with READ_ONCE(zoneref->zone), and core MM readers retry under zonelist_update_seq.
4. homa_tx_pool_mem_nid() holds neither zonelist_update_seq nor reads z->zone once via zonelist_zone()/READ_ONCE(): it reads z->zone in the loop condition (line 86) and reads z->zone a second time in zone_to_nid(z->zone) (line 88), which dereferences zone->node under CONFIG_NUMA (include/linux/mmzone.h:1756-1759). If concurrent hotplug shortens the zonelist and writes z->zone = NULL between the two loads, zone_to_nid(NULL) dereferences NULL and crashes the kernel; even with a single load, concurrent in-place rewrites without zonelist_update_seq can yield torn (zone, zone_idx) pairs or walk past a temporarily overwritten terminator.
5. Instead of duplicating private MM internals without synchronization, Homa should use existing topology/MM APIs (such as cpu_to_mem(), which __build_all_zonelists() updates safely via set_cpu_numa_mem() under zonelist_update_seq) or work with MM to export a synchronized helper.

> +{
> +	/* This function regrettably duplicates code from __next_zones_zonelist,
> +	 * which isn't exported for modules.
> +	 */
> +	enum zone_type highest = gfp_zone(GFP_ATOMIC);
> +	int nid = cpu_to_node(core);
> +	struct zoneref *z;
> +
> +	if (nid >= 0 && nid < MAX_NUMNODES) {
> +		for (z = node_zonelist(nid, GFP_ATOMIC)->_zonerefs;
> +		z->zone; z++) {
> +			if (zonelist_zone_idx(z) <= highest)
> +				return zone_to_nid(z->zone);
> +		}
> +	}
> +
> +	/* Shouldn't ever get here; fall back to some node with memory
> +	 * (only impact will be poor caching of pages).
> +	 */
> +	return first_node(node_states[N_MEMORY]);
> +}
> +
> +/**
> + * homa_tx_pool_cleanup() - Invoked when a struct homa is deleted; cleans
> + * up information related to this module.
> + * @homa:  Overall information about the Homa transport. Once this module
> + *         returns, the APIs in this file must not be used with @homa.
> + */
> +void homa_tx_pool_cleanup(struct homa *homa)
> +{
> +	int i, j;
> +
> +	for_each_possible_cpu(i) {
> +		struct homa_tx_pool_core *tx_core;
> +
> +		tx_core = &per_cpu(homa_tx_pool_core, i);
> +		if (tx_core->page) {
> +			put_page(tx_core->page);
> +			tx_core->page = NULL;
> +			tx_core->page_size = 0;
> +			tx_core->allocated = 0;
> +		}
> +	}
> +
> +	for_each_node(i) {
> +		struct homa_tx_pool *pool = homa->tx_pools[i];
> +
> +		if (!pool)
> +			continue;
> +		for (j = pool->avail - 1; j >= 0; j--)
> +			put_page(pool->pages[j]);
> +		pool->avail = 0;
> +		kfree(pool);
> +		homa->tx_pools[i] = NULL;
> +	}
> +
> +	kfree(homa->tx_pages_to_free);
> +	homa->tx_pages_to_free = NULL;
> +	homa->tx_pages_to_free_slots = 0;
> +}
> +
> +/**
> + * homa_tx_pool_alloc() - Allocate a block of memory in one or more
> + * fragments.
> + * @homa:        Shared information about the Homa transport.
> + * @length:      Total number of bytes to allocate.
> + * @num_frags:   Number of fragments of storage initially available at **frags;
> + *               modified to hold the total number of fragments
> + *               allocated.
> + * @frags:       Pointer to pointer to space in which to store fragments;
> + *               if this initial space is insufficient to hold all of the
> + *               fragments needed, will be overwritten with a block
> + *               dynamically allocated with kvmalloc.
> + * Return:       On success, returns the NUMA node id on whose behalf the
> + *               memory was allocated; this should be passed into
> + *               homa_tx_pool_free when freeing the frags. On error, returns
> + *               a negative errno.
> + */
> +int homa_tx_pool_alloc(struct homa *homa, int length, int *num_frags,
> +		       skb_frag_t **frags)
> +{
> +	struct homa_tx_pool_core *tx_core;
> +	struct homa_tx_pool *tx_pool;
> +	skb_frag_t *cur_frags = *frags;
> +	int max_frags = *num_frags;
> +	int bytes_left = length;
> +	int frags_allocated = 0;
> +	skb_frag_t *frag;
> +	int nid;
> +	int err;
> +
> +	/* Asssure atomicity with respect to SoftIRQ invocations or
> +	 * task preemption (so we can access per-core info without races).
> +	 */
> +	local_bh_disable();
> +	local_lock_nested_bh(&homa_tx_pool_core.preempt_lock);
> +	tx_core = &per_cpu(homa_tx_pool_core, smp_processor_id());
> +	nid = READ_ONCE(tx_core->nid);
> +	tx_pool = homa->tx_pools[nid];
> +
> +	while (bytes_left  > 0) {
> +		/* Expand the frag array if needed. */
> +		if (frags_allocated == max_frags) {
> +			skb_frag_t *new_frags;
> +			int num_new, order;
> +
> +			/* If this is the first time we've expanded the array,
> +			 * get enough space to meet all our needs with
> +			 * high-order pages. If it's the second time, we must
> +			 * not have been able to allocate high-order pages, so
> +			 * assume fragments will only hold a single page.
> +			 */
> +			if (cur_frags == *frags)
> +				order = HOMA_TX_PAGE_ORDER;
> +			else
> +				order = 0;
> +			num_new = ((bytes_left + (PAGE_SIZE << order) - 1) >>
> +				   (PAGE_SHIFT + order)) + frags_allocated;
> +			new_frags = kvmalloc_array(num_new, sizeof(*new_frags),
> +						   GFP_ATOMIC);
> +			if (!new_frags) {
> +				err = -ENOMEM;
> +				goto error;
> +			}
> +			memcpy(new_frags, cur_frags,
> +			       frags_allocated * sizeof(*new_frags));
> +			if (cur_frags != *frags)
> +				kvfree(cur_frags);
> +			cur_frags = new_frags;
> +			max_frags = num_new;
> +		}
> +
> +		frag = &cur_frags[frags_allocated];
> +		err = __homa_tx_pool_alloc_frag(tx_core, tx_pool, bytes_left,
> +						frag);
> +		if (err != 0)
> +			goto error;
> +		frags_allocated++;
> +		bytes_left -= skb_frag_size(frag);
> +	}
> +	local_unlock_nested_bh(&homa_tx_pool_core.preempt_lock);
> +	local_bh_enable();
> +	*frags  = cur_frags;
> +	*num_frags = frags_allocated;
> +	return nid;
> +
> +error:
> +	homa_tx_pool_free(homa, nid, frags_allocated, cur_frags);
> +	if (cur_frags != *frags)
> +		kvfree(cur_frags);
> +	*num_frags = 0;
> +	local_unlock_nested_bh(&homa_tx_pool_core.preempt_lock);
> +	local_bh_enable();
> +	return err;
> +}
> +
> +/**
> + * __homa_tx_pool_alloc_frag() - Allocate space for a single fragment.
> + * Caller must have disabled interrupts.
> + * @tx_core:   Core-specific information to use for the allocation.
> + * @pool:     NUMA-specific page pool to use for allocation, if needed.
> + * @length:    Desired length: actual length of fragment may be less
> + *             than this.
> + * @frag:      Store information about the allocated fragment here. Its
> + *             length may be less than @length. A reference will be taken
> + *             on its page.
> + * Return:     0 for success, otherwise a negative errno.
> + */
> +int __homa_tx_pool_alloc_frag(struct homa_tx_pool_core *tx_core,
> +			      struct homa_tx_pool *pool, int length,
> +			      skb_frag_t *frag)
> +{
> +	struct page *page;
> +	int page_size;
> +
> +	/* See if the allocation can be handled with the core's cached page. */
> +	if (tx_core->page_size - tx_core->allocated >= length) {
> +		get_page(tx_core->page);
> +		frag_page_set(frag, tx_core->page);
> +		frag->offset = tx_core->allocated;
> +		skb_frag_size_set(frag, length);
> +		tx_core->allocated += length;
> +		if (tx_core->allocated == tx_core->page_size) {
> +			put_page(tx_core->page);
> +			tx_core->page = NULL;
> +			tx_core->page_size = 0;
> +			tx_core->allocated = 0;
> +		}
> +		return 0;
> +	}
> +
> +	/* Must allocate a new page. */
> +	page = homa_tx_pool_alloc_page(tx_core, pool, &page_size);
> +	if (!page)
> +		return -ENOMEM;
> +	frag_page_set(frag, page);
> +	frag->offset = 0;
> +	skb_frag_size_set(frag, min(page_size, length));
> +
> +	/* Retain the leftover part of the page as the core's cached page,
> +	 * if it has more space available than the current cached page.
> +	 */
> +	if (tx_core->page_size - tx_core->allocated <
> +	    page_size - skb_frag_size(frag)) {
> +		if (tx_core->page)
> +			put_page(tx_core->page);
> +		get_page(page);
> +		tx_core->page = page;
> +		tx_core->page_size = page_size;
> +		tx_core->allocated = skb_frag_size(frag);
> +	}
> +	return 0;
> +}
> +
> +/**
> + * homa_tx_pool_alloc_page() - Allocate a new page for skb allocation for a
> + * given core. Any existing page is released.
> + * @tx_core:    Core-specific info; the page will be allocated using the pool
> + *              for this core.
> + * @pool:      NUMA-specific page pool to use for allocation, if needed.
> + * @length:     The length of the allocated page (if any) will be stored here.
> + * Return:      The allocated page (with reference count 1) or NULL if
> + *              no page could be allocated.
> + */
> +struct page *homa_tx_pool_alloc_page(struct homa_tx_pool_core *tx_core,
> +				     struct homa_tx_pool *pool, int *length)
> +{
> +	struct page *page;
> +
> +	/* Step 1: can we reuse the core's cached page? */
> +	page = tx_core->page;
> +	if (page && page_ref_count(page) == 1) {
> +		*length = tx_core->page_size;
> +		tx_core->page = NULL;
> +		tx_core->page_size = 0;
> +		tx_core->allocated = 0;
> +		return page;
> +	}
> +
> +	/* Step 2: can we retrieve a page from the pool for this NUMA node? */
> +	if (pool->avail) {
> +		spin_lock_bh(&pool->mutex);
> +
> +		/* Must recheck: could have changed before locked. */
> +		if (pool->avail) {
> +			pool->avail--;
> +			if (pool->avail < pool->low_mark)
> +				pool->low_mark = pool->avail;
> +			page = pool->pages[pool->avail];
> +			spin_unlock_bh(&pool->mutex);
> +			*length = HOMA_TX_PAGE_SIZE;
> +			return page;
> +		}
> +		spin_unlock_bh(&pool->mutex);
> +	}
> +
> +	/* Step 3: can we allocate a big page? */
> +	page = alloc_pages(GFP_ATOMIC | __GFP_COMP | __GFP_NOWARN |
> +			   __GFP_NORETRY, HOMA_TX_PAGE_ORDER);
> +	if (likely(page)) {
> +		*length = HOMA_TX_PAGE_SIZE;
> +		return page;
> +	}
> +
> +	/* Step 4: can we allocate a normal page? */
> +	page = alloc_page(GFP_ATOMIC);
> +	if (likely(page)) {
> +		*length = PAGE_SIZE;
> +		return page;
> +	}
> +	return NULL;
> +}
> +
> +/**
> + * homa_tx_pool_free() - Release one or more fragments previously allocated
> + * by homa_tx_pool_alloc.
> + * @homa:        Shared information about the Homa transport.
> + * @nid:         NUMA node used to allocate the fragments (returned by
> + *               homa_tx_pool_alloc); used to cache fragments with that
> + *               node instead of freeing.
> + * @num_frags:   Number of fragments at *frags.
> + * @frags:       Pointer to array of fragments to free; must not be used
> + *               after this function returns.
> + */
> +void homa_tx_pool_free(struct homa *homa, int nid, int num_frags,
> +		       skb_frag_t *frags)
> +{
> +	struct homa_tx_pool *pool;
> +	int i;
> +
> +	if (num_frags <= 0)
> +		return;
> +
> +	pool = homa->tx_pools[nid];
> +	spin_lock_bh(&pool->mutex);
> +	for (i = 0; i < num_frags; i++) {
> +		struct page *page = skb_frag_page(&frags[i]);
> +
> +		/* Don't save this page for future use unless it is "full
> +		 * size". Also, if the page doesn't actually live on the
> +		 * given NUMA node (perhaps that node ran out of space so the
> +		 * page was allocated on another node) then don't cache it;
> +		 * hopefully there will be space on the NUMA node available
> +		 * in the future.
> +		 */
> +		if (compound_order(page) == HOMA_TX_PAGE_ORDER &&
> +		    page_to_nid(page) == nid &&
> +		    page_ref_count(page) == 1 &&
> +		    pool->avail < HOMA_TX_POOL_LIMIT) {
> +			pool->pages[pool->avail] = page;
> +			pool->avail++;
> +		} else {
> +			put_page(page);
> +		}
> +	}
> +	spin_unlock_bh(&pool->mutex);
> +}
> +
> +/**
> + * homa_tx_pool_gc() - This function is invoked occasionally; its
> + * job is to gradually release pages from the page pools back to
> + * Linux, based on sysctl parameters such as tx_page_frees_per_sec.
> + * It also updates NUMA hints for cores.
> + * @homa:  Overall information about the Homa transport.
> + */
> +void homa_tx_pool_gc(struct homa *homa)
> +{
> +	int i, max_low_mark, min_pages, release, release_max;
> +	struct homa_tx_pool *max_pool;
> +	u64 now = homa_clock();
> +
> +	if (now < homa->tx_page_free_time)
> +		return;
> +
> +	/* Free pages every 0.5 second. */
> +	homa->tx_page_free_time = now + (500 * homa_clock_khz());
> +
> +	/* Make sure we have space in which to collect pages to free. */
> +	release_max = homa->tx_page_frees_per_sec / 2;
> +	if (homa->tx_pages_to_free_slots < release_max) {
> +		struct page **old = homa->tx_pages_to_free;
> +
> +		homa->tx_pages_to_free = kmalloc_array(release_max,
> +						       sizeof(struct page *),
> +						       GFP_ATOMIC);
> +		if (homa->tx_pages_to_free) {
> +			kfree(old);
> +			homa->tx_pages_to_free_slots = release_max;
> +		} else {
> +			/* Couldn't allocate space; reuse existing space
> +			 * and reduce how many pages we'll free.
> +			 */
> +			homa->tx_pages_to_free = old;
> +			release_max = homa->tx_pages_to_free_slots;
> +		}
> +	}
> +
> +	/* Find the pool with the largest number of pages that haven't
> +	 * been used recently.
> +	 */
> +	max_low_mark = -1;
> +	for (i = 0; i <= homa->max_numa; i++) {
> +		struct homa_tx_pool *pool = homa->tx_pools[i];
> +
> +		if (!pool)
> +			continue;
> +		spin_lock_bh(&pool->mutex);
> +		if (pool->low_mark > max_low_mark) {
> +			max_low_mark = pool->low_mark;
> +			max_pool = pool;
> +		}
> +		pool->low_mark = pool->avail;
> +		spin_unlock_bh(&pool->mutex);
> +	}
> +
> +	/* Collect pages to free (but don't free them until after
> +	 * releasing the lock, since freeing is expensive).
> +	 */
> +	spin_lock_bh(&max_pool->mutex);
> +	min_pages = (int)((((u64)homa->tx_page_pool_min_kb * 1000) +
> +			   (HOMA_TX_PAGE_SIZE - 1)) >> HOMA_TX_PAGE_SHIFT);
> +
> +	/* Note: may need to adjust max_low_mark to reflect changes made
> +	 * while lock wasn't held.
> +	 */
> +	if (max_low_mark > max_pool->low_mark)
> +		max_low_mark = max_pool->low_mark;
> +	release = max_low_mark - min_pages;
> +	if (release > release_max)
> +		release = release_max;
> +	for (i = 0; i < release; i++) {
> +		max_pool->avail--;
> +		homa->tx_pages_to_free[i] = max_pool->pages[max_pool->avail];
> +	}
> +	max_pool->low_mark = max_pool->avail;
> +	spin_unlock_bh(&max_pool->mutex);
> +
> +	/* Free the pages that were collected. */
> +	for (i = 0; i < release; i++) {
> +		struct page *page = homa->tx_pages_to_free[i];
> +
> +		put_page(page);
> +	}
> +
> +	/* Check each core to make sure its NUMA node is still correct
> +	 * (the value will only change in the face of hotplug updates).
> +	 */
> +	for_each_possible_cpu(i) {
> +		struct homa_tx_pool_core *tx_core;
> +		int nid;
> +
> +		nid = homa_tx_pool_mem_nid(i);
> +		tx_core = &per_cpu(homa_tx_pool_core, i);
> +		if (READ_ONCE(tx_core->nid) != nid)
> +			WRITE_ONCE(tx_core->nid, nid);
> +	}
> +}
> +
> +/**
> + * homa_copy_to_frags() - Copy a block of data into an array of fragments.
> + * @filler:    Describes the current position in the array of fragments;
> + *             will be updated to reflect the copied data.
> + * @src:       Copy bytes from here into the fragments.
> + * @num_bytes: Number of bytes to copy.
> + * Return:     0 for success; -EINVAL if there isn't enough room in the
> + *             fragments for the new bytes.
> + */
> +int homa_copy_to_frags(struct homa_frag_filler *filler, void *src,
> +		       int num_bytes)
> +{
> +	int p_off, copied, p_len;
> +	int bytes_this_frag;
> +	struct page *p;
> +	u8 *src_cur;
> +
> +	src_cur = src;
> +	while (num_bytes > 0) {
> +		if (filler->offset >= skb_frag_size(filler->frag)) {
> +			filler->frag++;
> +			filler->num_frags--;
> +			if (filler->num_frags <= 0)
> +				return -EINVAL;
> +			filler->offset = 0;
> +		}
> +		bytes_this_frag = min(num_bytes,

[Severity: Medium]
net: homa: min() signedness build error in fragment copy helpers

Consequence and blast radius: Compile-time BUILD_BUG_ON_MSG failure breaks building net/homa/homa_tx_pool.c under compilers/configurations where __builtin_constant_p() does not fold range analysis from while (num_bytes > 0), notably Clang (a standard supported Linux kernel compiler). Actor, privilege, and threat-model boundary: Build-time defect only (no security boundary crossed). Likelihood and preconditions: Deterministically fails standard Clang and non-VRP kernel builds, warranting Medium severity as a concrete compile-time breakage on supported toolchains.

1. Both homa_copy_to_frags() (net/homa/homa_tx_pool.c:520-522) and homa_copy_iter_to_frags() (net/homa/homa_tx_pool.c:564-566) call min(num_bytes, skb_frag_size(filler->frag) - filler->offset).
2. num_bytes is a non-constant runtime parameter of signed type int, whereas skb_frag_size() returns unsigned int (include/linux/skbuff.h:380), making skb_frag_size(filler->frag) - filler->offset an unsigned int expression.
3. In include/linux/minmax.h:49-95, min() expands to __careful_cmp_once(), which checks BUILD_BUG_ON_MSG(!__types_ok(ux, uy), ...). For signed int ux, __sign_use(ux) evaluates to 2 + statically_true((long long)(ux) >= 0); for 32-bit unsigned int uy, __sign_use(uy) evaluates to 1. Thus __types_ok(ux, uy) requires __builtin_constant_p((long long)(ux) >= 0) to be true.
4. Because ux is a runtime loop variable, Clang and non-VRP builds evaluate statically_true((long long)(ux) >= 0) to 0, causing __types_ok(ux, uy) == 0 and triggering the compile-time min(...) signedness error. Using umin(), min_t(int, ...), or matching unsigned int types fixes the build.

> +				      skb_frag_size(filler->frag) -
> +				      filler->offset);
> +		skb_frag_foreach_page(filler->frag,
> +				      skb_frag_off(filler->frag) +
> +				      filler->offset, bytes_this_frag, p,
> +				      p_off, p_len, copied) {
> +			u8 *vaddr = kmap_local_page(p);
> +
> +			memcpy(vaddr + p_off, src_cur, p_len);
> +			kunmap_local(vaddr);
> +			src_cur += p_len;
> +		}
> +		filler->offset += bytes_this_frag;
> +		num_bytes -= bytes_this_frag;
> +	}
> +	return 0;
> +}
> +
> +/**
> + * homa_copy_iter_to_frags() - Copy data from an iterator (presumably
> + * referring to user-space data) into an array of fragments.
> + * @filler:    Describes the current position in the array of fragments;
> + *             will be updated to reflect the copied data.
> + * @iter:      Copy bytes from here into the fragments.
> + * @num_bytes: Number of bytesto copy.
> + * Return:     0 for success; -EINVAL if there isn't enough room in the
> + *             fragments for the new bytes.
> + */
> +int homa_copy_iter_to_frags(struct homa_frag_filler *filler,
> +			    struct iov_iter *iter, int num_bytes)
> +{
> +	int p_off, copied, p_len;
> +	int bytes_this_frag;
> +	struct page *p;
> +
> +	while (num_bytes > 0) {
> +		if (filler->offset >= skb_frag_size(filler->frag)) {
> +			filler->frag++;
> +			filler->num_frags--;
> +			if (filler->num_frags <= 0)
> +				return -EINVAL;
> +			filler->offset = 0;
> +		}
> +		bytes_this_frag = min(num_bytes,
> +				      skb_frag_size(filler->frag) -
> +				      filler->offset);
> +		skb_frag_foreach_page(filler->frag,
> +				      skb_frag_off(filler->frag) +
> +				      filler->offset, bytes_this_frag, p,
> +				      p_off, p_len, copied) {
> +			int result;
> +			u8 *vaddr = kmap_local_page(p);
> +
> +			result = copy_from_iter(vaddr + p_off, p_len, iter);
> +			kunmap_local(vaddr);
> +			if (result != p_len)
> +				return -EFAULT;
> +		}
> +		filler->offset += bytes_this_frag;
> +		num_bytes -= bytes_this_frag;
> +	}
> +	return 0;
> +}

[Severity: Low]
net: homa: frag_page_set() duplicates skb_frag_fill_page_desc()

Consequence and blast radius: Maintainability and API layering defect with no immediate runtime failure; open-coding direct writes to frag->netmem and frag->offset risks breakage as netmem/skb_frag_t internals evolve. Actor, privilege, and threat-model boundary: None (code maintainability / API contract issue). Likelihood and preconditions: Always present in the patch, matching Low severity for concrete minor technical/maintainability defects violating general maintainer guidance against duplicating existing helpers and reaching into internal struct fields.

1. net/homa/homa_tx_pool.c:16-19 defines a local helper frag_page_set() that assigns frag->netmem = page_to_netmem(page) directly, and __homa_tx_pool_alloc_frag() follows it at lines 254-256 and 271-273 with direct writes to frag->offset and skb_frag_size_set().
2. include/linux/skbuff.h:2562-2567 already provides skb_frag_fill_page_desc(skb_frag_t *frag, struct page *page, int off, int size), which performs the exact same initialization through skb_frag_fill_netmem_desc().
3. Reusing skb_frag_fill_page_desc() removes the redundant local helper and avoids reaching directly into internal skb_frag_t fields.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
