Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465919;
	b=pAFQMYU6ydBJTeb5IaJ8/40sJ0WmFFp4enKTCsDepkfVJaexyT27LpLqL2NdUH9BtB6a
	 oB5YMILXC+bG6hJ77OJFtCMpwJ514dFzz0t/wFj8VEv2PXffOQPFJkw3BSgARfmHdrfuw
	 4KxHLV7x0KVcFSAJlrAlot5yCYbUv7yfply6PijOOCkaHA5l1mEmbhtV+Yr/D9uO+3OVR
	 VGYTDGorlrMidnhdnavFE1+v9iAQi8dlFtii2GGy6qcDzTXW7crU0prFNkFM9ISZd6O5T
	 xta3NQshUvOWSVWuUZDb5yBvxbSV1k/W86O3tp5hykZ1ER8HvB3Amt07mbGCKOaAeQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465919;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2UkWnEaw1xPV5p+PGDWXLJMOdyU8zT7ovq8YVtVCJW4=;
	b=fJjC/IQAgOuXyUAWGLTptcV0E60DXYHwoj86a8oFIQwGhwjUxPmO9mFUVk3tSOayL6lG
	 EUVqOGWX2sreoR30rwmY/jCNxdqNXMat4lctFXnXB7PoxmVr+NICLwi2obHenqh21/Hwu
	 ylhH48yPRzDut3633AmuXNTQJseF8XD3WA9Sxzq9MgCEpFpIByaAbCPYtSfnWfaz3bPZF
	 kGvcIOcVcXp/DqWqm0CHd8zKXhNTWMV5rhcax2x5aEBoY/oxVtpZxW7ZIT5B94s1aC2SM
	 qPCFsp0RsFcqkn1Ku5j6bnIIJtqST5at9tce9aUDt7AT3CDyyUf/XpBt+e+LUyFKiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIhPNGHa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEFC606A32D;
	Thu, 17 Dec 2026 00:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIhPNGHa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F199A1F01564;
	Thu, 17 Dec 2026 00:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465919;
	bh=2UkWnEaw1xPV5p+PGDWXLJMOdyU8zT7ovq8YVtVCJW4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FIhPNGHaVPjlpG58ld/mv/TTSjuJRDGxuuEx2i+vV/BAsjUCC8rdqXg4ZK3+mj2vN
	 b2tAcpQNRJh8dugetas+KEdKk8rin+MCWs5ANxt946b05MjRdQHnYVZPHW/P7UawJb
	 V2/RMIkWArTg8oRJn4doVpswo3z5aWXC7cNvPILG5FR2GJBgZpdOQ8rePIoVBRL4ne
	 gmQ++PWfv2OJ0mb16oDxwzHtZ9wX1L4WoRC3HbAPvQbB1wq94racLB5CLKof1iEu0s
	 Sm3rELbUP0D8kcSp310HwWg68T/r4ZP2+y3jrI+OJydE/KwS/rzeWPoc9Zphi63tuE
	 7eTG0tHBXMQpg==
Subject:
 Re: [PATCH net-next v21 06/15] net: homa: create homa_pool.h and homa_pool.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:18 +0000
Message-ID: <179746591857.3147.17270383103589154091@kernel.org>
In-Reply-To: <20261215214635.67984-7-ouster@cs.stanford.edu>
References: <20261215214635.67984-7-ouster@cs.stanford.edu>
X-sashiko-severity: Critical
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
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

Critical: 2 =C2=B7 High: 1 =C2=B7 Medium: 3 =C2=B7 Low: 7

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] An unprivileged user can write past the end of the kernel
  heap array pool->free_stack.
- [Critical] homa_pool_wakeup_worker() can use an RPC after it has been
  freed.
- [High] net: homa: missing local_lock_t for homa_pool_core on PREEMPT_RT
- [Medium] net: homa: NULL region in homa_pool_set_region() leaks pool
  allocations
- [Medium] net: homa: unbounded loop in homa_pool_wakeup_worker() on
  system_bh_wq
- [Medium] net: homa: quadratic list insertion under pool->lock in
  homa_pool_enqueue()
- [Low] homa_pool.h line 128 declares `void homa_pool_lock_slow(struct
  homa_pool *pool);`, but nothing defines it.
- [Low] Several kernel-doc comments in homa_pool.c still describe fields
  and names from before the restructuring: - homa_pool_alloc_msg() says=E2=80=
=A6
- [Low] The struct homa_pool @lock documentation has two inaccuracies: -
  It says the lock is "Always the innermost lock: no other lock may be=E2=80=
=A6
- [Low] The SO_HOMA_RCVBUF length does not round-trip.
- [Low] homa_pool_free_bufs() handles its two invalid-input cases
  differently: - An out-of-range bpage index does `result =3D -EINVAL;=E2=80=
=A6
- [Low] homa_pool_get_rcvbuf() reads pool->region and pool->num_bpages
  with plain loads and no acquire.
- [Low] The concern: homa_pool_alloc_msg() trusts the network-derived
  rpc->msgin.length when indexing pages[HOMA_MAX_BPAGES] and=E2=80=A6

--

net: homa: create homa_pool.h and homa_pool.c

This commit adds homa_pool.c and homa_pool.h. Together they manage
user-space buffer regions that applications supply for incoming Homa
messages. Each region is split into bpages, tracked by per-bpage
reference counts, a free stack and per-core private bpages. RPCs that
can't get space wait on a list and are retried from a BH workqueue.

> diff --git a/net/homa/homa_pool.c b/net/homa/homa_pool.c
> new file mode 100644
> index 0000000000000..b1bad3dca53a6
> --- /dev/null
> +++ b/net/homa/homa_pool.c
> @@ -0,0 +1,523 @@

[ ... ]

> +int homa_pool_set_region(struct homa_pool *pool, void __user *region,
> +			 u64 region_size)
> +{

[ ... ]

> +	/* Allocate memory before locking the pool, so we can allocate
> +	 * without GFP_ATOMIC.
> +	 */
> +	num_bpages =3D region_size >> HOMA_BPAGE_SHIFT;

[Severity: Low]
Should a region_size that isn't a multiple of HOMA_BPAGE_SIZE be rejected,
or at least documented? Here it is silently truncated, and
homa_pool_get_rcvbuf() later reports:

    args->length =3D (u64)pool->num_bpages << HOMA_BPAGE_SHIFT;

As a result, getsockopt(SO_HOMA_RCVBUF) can return a smaller length than
setsockopt was given.

The uAPI doc for struct homa_rcvbuf_args.length ("Total number of bytes
available at @start") doesn't mention any alignment requirement.

[ ... ]

> +void homa_pool_get_rcvbuf(struct homa_pool *pool,
> +			  struct homa_rcvbuf_args *args)
> +{
> +	args->start =3D (uintptr_t)pool->region;
> +	args->length =3D (u64)pool->num_bpages << HOMA_BPAGE_SHIFT;
> +}

[Severity: Low]
Can these plain loads race with homa_pool_set_region()?

homa_getsockopt() calls this function under homa_sock_lock(hsk). However,
homa_setsockopt() calls homa_pool_set_region() without the socket lock.
That function publishes region and num_bpages under pool->lock, using
smp_store_release(&pool->region).

The socket lock doesn't serialize with pool->lock. A getsockopt racing
with setsockopt could therefore return a mismatched (start, length) pair,
for example start set with length 0.

The other lockless readers go through homa_pool_exists(), which uses
smp_load_acquire().

[ ... ]

> +/**
> + * homa_pool_alloc_msg() - Allocate buffer space for an incoming message.
> + * @rpc:  RPC that needs space allocated for its incoming message (space m=
ust
> + *        not already have been allocated). The fields @msgin->num_buffers
> + *        and @msgin->buffers are filled in. Must be locked by caller.
> + * Return: The return value is normally 0, which means either buffer space
> + * was allocated or the @rpc was queued on @hsk->waiting. If a fatal error

[Severity: Low]
This isn't a bug, but this kernel-doc seems to predate the restructuring.
The code fills in msgin.num_bpages and msgin.bpage_offsets, not
@msgin->num_buffers and @msgin->buffers. The RPC is queued on
pool->waiting_for_bufs, not @hsk->waiting.

Two other comments in this file have similar problems:

- homa_pool_set_region() describes @region_size as the number of bytes
  "at @buf_region", but the parameter is @region.
- homa_pool_get_rcvbuf() refers to HOMA_SO_RCVBUF, but the uAPI option
  is SO_HOMA_RCVBUF.

[ ... ]

> +int homa_pool_free_bufs(struct homa_pool *pool, int num_buffers, u32 *buff=
ers)
> +{
> +	bool locked =3D false;
> +	int i, result =3D 0;
> +
> +	/* Note: a misbehaving application could free the same offset
> +	 * multiple times, which could cause buffer space to be shared
> +	 * across RPCs. The refs check below catches the most obvious
> +	 * cases, but not all of them. Fortunately, the resulting
> +	 * corruption affects only the misbehaving application (buffer
> +	 * pools are not shared across applications).
> +	 */
> +
> +	if (!homa_pool_exists(pool))
> +		return -EINVAL;
> +	for (i =3D 0; i < num_buffers; i++) {
> +		u32 bpage_index =3D buffers[i] >> HOMA_BPAGE_SHIFT;
> +		int refs;
> +
> +		if (bpage_index >=3D pool->num_bpages) {
> +			result =3D -EINVAL;
> +			break;
> +		}

[Severity: Low]
Should this be continue rather than break? The already-free case below
sets result =3D -EINVAL and continues, but an out-of-range index stops the
loop. With buffers =3D {bad, good1, good2}, good1 and good2 are never
released.

The caller only sees -EINVAL, and homa_recvmsg() then sets
control.num_bpages =3D 0. The application can't tell which entries were
freed, and retrying the whole set would decrement the freed ones a second
time. The skipped bpages stay allocated for the life of the socket.

> +		refs =3D atomic_dec_if_positive(&pool->refs[bpage_index]);
> +		if (refs < 0) {
> +			/* Page was already free. */
> +			result =3D -EINVAL;
> +			continue;
> +		}
> +		if (refs =3D=3D 0) {
> +			/* Take the pool lock once, for all freed pages. */
> +			if (!locked) {
> +				homa_pool_lock(pool);
> +				locked =3D true;
> +			}
> +			homa_pool_push_free(pool, bpage_index);
> +		}

[Severity: Critical]
Can an unprivileged application overflow pool->free_stack by passing
duplicate offsets here?

The offsets come straight from user space through homa_recvmsg() and
homa_ioc_release(). The only check is bpage_index < pool->num_bpages.
Nothing stops the application from also dropping the reference a core
holds on its private bpage.

This sequence seems to get there:

1. A small message arrives on CPU c. homa_pool_get_pages() pops page P
   with refs=3D1. The partial path in homa_pool_alloc_msg() raises refs to 2
   and makes P the core's private page.

2. The application frees P<<16 twice. refs goes 2->1->0 and P is pushed
   back onto free_stack, so free_bpages =3D=3D num_bpages. core->page is
   still P.

3. The next small message on CPU c finds core->page >=3D 0 with room left.
   pages_needed is 0, so nothing is popped, and this line:

       atomic_inc(&pool->refs[core->page]);

   raises refs from 0 to 1 on a page that is already on free_stack.

4. The application frees that offset again. refs goes 1->0, and
   homa_pool_push_free() runs while free_bpages =3D=3D num_bpages:

       WARN_ON_ONCE(pool->free_bpages >=3D pool->num_bpages);
       pool->free_stack[pool->free_bpages] =3D index;
       pool->free_bpages++;

WARN_ON_ONCE() only warns, so the store still writes one u32 past the end
of the kvmalloc'd free_stack. Repeating steps 3 and 4 pushes the write
further past the end.

Once free_bpages > num_bpages, homa_pool_get_pages() also reads past the
end of free_stack:

    pool->free_bpages--;
    pages[i] =3D pool->free_stack[pool->free_bpages];
    atomic_set(&pool->refs[pages[i]], 1);

It then uses whatever value it finds as an unchecked index into refs[].
That bogus page is also handed back to user space as a bpage offset.

Two claims in the code don't hold in this sequence:

- The comment above says the corruption only affects the misbehaving
  application.
- struct homa_pool documents that a page is on free_stack if and only if
  its reference count is zero.

There is no capability check in net/homa, so any local user could trigger
this over loopback using their own server socket.

Should homa_pool_push_free() refuse the push instead of only warning?
Should the free path also avoid dropping a core's private reference, or
avoid the 0->1 atomic_inc() on a page that is already on free_stack?

[ ... ]

> +void homa_pool_wakeup_worker(struct work_struct *work)
> +{

[ ... ]

> +	while (1) {
> +		homa_pool_lock(pool);
> +		if (pool->shutdown || !homa_pool_head_fits(pool)) {
> +			homa_pool_unlock(pool);
> +			break;
> +		}
> +		rpc =3D list_first_entry(&pool->waiting_for_bufs,
> +				       struct homa_rpc, buf_links);
> +		list_del_init(&rpc->buf_links);
> +
> +		/* Take a reference to keep the RPC alive after we release
> +		 * the pool lock (the RPCs presence on the waiting list has
> +		 * been keeping it alive, but once we release the pool lock
> +		 * homa_pool_unlink can complete and the RPC can be freed).
> +		 */
> +		homa_rpc_hold(rpc);
> +		homa_pool_unlock(pool);

[Severity: Medium]
net: homa: unbounded loop in homa_pool_wakeup_worker() on system_bh_wq

Consequence and blast radius: Unbounded CPU monopolization in softirq (BH) co=
ntext executing thousands to tens of thousands of lock acquisitions, skb allo=
cations, and full IP/qdisc/NIC packet transmissions in a single workqueue inv=
ocation without any budget cap or yield point, starving NAPI, timers, RCU gra=
ce periods, and userspace receiver threads and risking softlockup or RCU stal=
l warnings. Actor, privilege, and threat-model boundary: Triggered during buf=
fer-pool recovery under small-RPC incast or by a remote network peer saturati=
ng a listening server socket's buffer pool and queueing many tiny incoming RP=
Cs (homa_message_in_init() accepts 1-byte messages and homa_rpc_alloc_server(=
) imposes no RPC count limit). Likelihood and preconditions: Requires buffer =
pool exhaustion with a large backlog of small waiting RPCs followed by freein=
g at least two bpages.

Proof:
1. homa_pool_check_waiting() schedules pool->wakeup_work on system_bh_wq (net=
/homa/homa_pool.c:422), which executes homa_pool_wakeup_worker() in softirq (=
BH) context where cond_resched() cannot run.
2. homa_pool_wakeup_worker() runs an uncapped while (1) loop as long as !pool=
->shutdown && homa_pool_head_fits(pool) (net/homa/homa_pool.c:440-466).
3. Because pool->waiting_for_bufs is SRPT-sorted by ascending message length,=
 the smallest messages sit at the head. Once the first small RPC allocates a =
64 KiB private bpage into core->page, subsequent small RPCs pack into core->p=
age without decrementing pool->free_bpages; as long as at least one bpage rem=
ains free, homa_pool_head_fits() stays true for every single small RPC fittin=
g in core->page (e.g., 655 100-byte messages or up to 65,536 1-byte messages =
per single 64 KiB bpage).
4. On every iteration, homa_pool_wakeup_rpc() calls homa_xmit_control(RESEND,=
 ...) (net/homa/homa_outgoing.c:407-471), allocating an skb and executing hom=
a_route_xmit(). Freeing even two bpages can trigger tens of thousands of lock=
 cycles, skb allocations, and full packet transmissions in one uninterrupted =
BH execution. Capping iterations per BH invocation and re-queueing wakeup_wor=
k (or using a process-context workqueue with cond_resched()) prevents softirq=
 starvation. Verified still unfixed at series end commit 30d783bb3058.

[Severity: Critical]
Is the RPC guaranteed to still be alive when homa_rpc_hold() runs here?

The comment assumes homa_pool_unlink() can't complete until the pool lock
is released. However, homa_pool_unlink() has a lockless fast path:

    if (list_empty(&rpc->buf_links))
        return;

The reasoning behind that fast path covers additions to the list, which
need the RPC lock. The removal here happens without the RPC lock. Once
list_del_init() runs, a concurrent homa_pool_unlink() can return without
ever touching pool->lock:

CPU A (wakeup worker)               CPU B
homa_pool_lock(pool)
list_del_init(&rpc->buf_links)
  <hardirq, RT preemption, or
   store reordering>
                                    homa_rpc_end()
                                      homa_pool_unlink()
                                        list_empty() -> return
                                    homa_rpc_reap()
                                      homa_rpc_try_lock()
                                      refcount_read() =3D=3D 1
                                      kfree(rpc)
homa_rpc_hold(rpc)   <- freed memory
homa_pool_unlock(pool)
homa_rpc_lock(rpc)
homa_pool_alloc_msg(rpc)
...
homa_rpc_put(rpc)

Would either of these close the window?

- Taking the reference before list_del_init().
- Having homa_pool_unlink() always take pool->lock.

A similar but wider window appears in homa_rpc_alloc_server(), added in
"net: homa: create homa_rpc.h and homa_rpc.c". homa_message_in_init() can
enqueue srpc on waiting_for_bufs. If hsk->shutdown is set, the error path
then does this without checking srpc->refs:

    homa_pool_unlink(srpc);
    homa_pool_release(srpc);
    ...
    kfree(srpc);

The worker may already hold a reference and be spinning in
homa_rpc_lock() on the bucket lock that homa_rpc_alloc_server() holds.
pool->shutdown isn't set until homa_sock_destroy(), which runs after
hsk->shutdown is set, so the worker can still run in that window.

The v21 changelog mentions fixing a race during wakeups. Does that fix
cover these two paths?

[ ... ]

> diff --git a/net/homa/homa_pool.h b/net/homa/homa_pool.h
> new file mode 100644
> index 0000000000000..20c7deff96084
> --- /dev/null
> +++ b/net/homa/homa_pool.h
> @@ -0,0 +1,245 @@

[ ... ]

> +struct homa_pool {
> +	/**
> +	 * @lock: Protects @free_bpages, @free_stack, @waiting_for_bufs, and
> +	 * @shutdown. Always the innermost lock: no other lock may be
> +	 * acquired while holding it.
> +	 */
> +	spinlock_t lock;

[Severity: Low]
Is this description accurate?

homa_pool_check_waiting() is __must_hold(pool->lock).
homa_pool_free_bufs() and homa_pool_alloc_msg() call it with the lock
held, and it calls:

    queue_work(system_bh_wq, &pool->wakeup_work);

queue_work() takes workqueue-internal locks, so pool->lock isn't strictly
the innermost lock.

The comment also says the lock protects free_bpages. However,
homa_pool_avail_bytes() reads free_bpages locklessly with READ_ONCE().
The writers in homa_pool_get_pages() and homa_pool_push_free() use plain
-- and ++ without WRITE_ONCE().

Should the comment and the writers account for that lockless reader?

[ ... ]

> +int      homa_pool_free_bufs(struct homa_pool *pool, int num_buffers,
> +			     u32 *buffers);
> +void     homa_pool_lock_slow(struct homa_pool *pool);

[Severity: Low]
This isn't a bug, but homa_pool_lock_slow() is declared here and never
defined anywhere in net/homa. homa_pool_lock() is just a spin_lock_bh()
wrapper. Is this declaration left over from an earlier revision?

[ ... ]

> @@ -0,0 +1,245 @@
> +/* SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+ */
> +
> +/* This file contains definitions used to manage user-space buffer pools.
> + */
> +
> +#ifndef _HOMA_POOL_H
> +#define _HOMA_POOL_H
> +
> +#include <linux/percpu.h>
> +
> +#include "homa_rpc.h"
> +
> +/**
> + * struct homa_pool_core - Holds core-specific data for a homa_pool: a
> + * private bpage out of which that core allocates space for the partial
> + * (final) bpages of messages. Note: we get exclusive access to the struct
> + * for the current core by disabling BH (e.g., by acquiring a lock), which
> + * prevents the thread from migrating to a different core. Other cores
> + * may read the fields without synchronization so the owning core must use
> + * WRITE_ONCE to modify them.
> + */
> +struct homa_pool_core {
> +	/**
> +	 * @page: Index of this core's private bpage, or -1 if the core
> +	 * doesn't currently own a bpage. While this is >=3D 0 the core
> +	 * holds one reference on the bpage.
> +	 */
> +	int page;
> +
> +	/**
> +	 * @allocated: Number of (initial) bytes of @page that have already
> +	 * been allocated.
> +	 */
> +	int allocated;
> +};
> +
> +/**
> + * struct homa_pool - Describes a pool of buffer space for incoming
> + * messages for a particular socket; managed by homa_pool.c. The pool is
> + * divided up into "bpages", which are a multiple of the hardware page siz=
e.
> + * A bpage may be owned by a particular core so that it can more efficient=
ly
> + * allocate space for small messages.
> + */
> +struct homa_pool {
> +	/**
> +	 * @lock: Protects @free_bpages, @free_stack, @waiting_for_bufs, and
> +	 * @shutdown. Always the innermost lock: no other lock may be
> +	 * acquired while holding it.
> +	 */
> +	spinlock_t lock;
> +
> +	/** @free_bpages: Number of valid entries in @free_stack. */
> +	int free_bpages;
> +
> +	/**
> +	 * @free_stack: Indices of bpages whose reference counts are zero;
> +	 * the first @free_bpages entries are valid. Used as a stack so
> +	 * that recently freed (and hence cache-warm) pages are reused first.
> +	 * Dynamically allocated.
> +	 */
> +	u32 *free_stack;
> +
> +	/**
> +	 * @waiting_for_bufs: RPCs that are blocked waiting for bpages for
> +	 * their incoming message (linked via rpc->buf_links). Sorted in
> +	 * increasing order of message length. Must hold the RPC lock and
> +	 * @lock to add to the list; must hold @lock to remove.
> +	 */
> +	struct list_head waiting_for_bufs;
> +
> +	/**
> +	 * @shutdown: Set by homa_pool_shutdown; once set, @wakeup_work will
> +	 * not be scheduled again.
> +	 */
> +	bool shutdown;
> +
> +	/**
> +	 * @hsk: the socket that this pool belongs to.
> +	 */
> +	struct homa_sock *hsk;
> +
> +	/**
> +	 * @wakeup_work: used to execute homa_pool_wakeup_worker, which
> +	 * retries allocation for waiting RPCs in a context where no locks
> +	 * are held. (at the time when bpages are freed, locks may be held
> +	 * that conflict with the needs of homa_pool_wakeup_worker).
> +	 */
> +	struct work_struct wakeup_work;
> +
> +	/**
> +	 * @region: beginning of the pool's region (in the app's virtual
> +	 * memory). Divided into bpages. 0 means the pool hasn't yet been
> +	 * initialized. This pointer is used for lock-free synchronization
> +	 * between a core creating the region and other cores attempting
> +	 * to use it.
> +	 */
> +	char __user *region;
> +
> +	/** @num_bpages: total number of bpages in the pool. */
> +	int num_bpages;
> +
> +	/**
> +	 * @refs: array of reference counts, one for each bpage. The reference
> +	 * count for a page includes 1 for each message that is using the page,
> +	 * plus 1 if the page is currently a core's private page. The page is
> +	 * on @free_stack if and only if its reference count is zero.
> +	 * Dynamically allocated.
> +	 */
> +	atomic_t *refs;
> +
> +	/** @cores: core-specific info; dynamically allocated. */
> +	struct homa_pool_core __percpu *cores;
> +};
> +
> +struct   homa_pool *homa_pool_alloc(struct homa_sock *hsk);
> +int      homa_pool_alloc_msg(struct homa_rpc *rpc);
> +u64      homa_pool_avail_bytes(struct homa_pool *pool);
> +void     homa_pool_check_waiting(struct homa_pool *pool);
> +void     homa_pool_enqueue(struct homa_pool *pool, struct homa_rpc *rpc);
> +void     homa_pool_free(struct homa_pool *pool);
> +void __user *homa_pool_get_buffer(struct homa_rpc *rpc, int offset,
> +				  int *available);
> +int      homa_pool_get_pages(struct homa_rpc *rpc, int num_pages, u32 *pag=
es);
> +void     homa_pool_get_rcvbuf(struct homa_pool *pool,
> +			      struct homa_rcvbuf_args *args);
> +int      homa_pool_free_bufs(struct homa_pool *pool, int num_buffers,
> +			     u32 *buffers);
> +void     homa_pool_lock_slow(struct homa_pool *pool);
> +int      homa_pool_set_region(struct homa_pool *pool, void __user *region,
> +			      u64 region_size);
> +void     homa_pool_shutdown(struct homa_pool *pool);
> +void     homa_pool_wakeup_rpc(struct homa_rpc *rpc);
> +void     homa_pool_wakeup_worker(struct work_struct *work);
> +
> +/**
> + * homa_pool_lock() - Acquire the lock for a buffer pool.
> + * @pool:     Buffer pool to lock.
> + */
> +static inline void homa_pool_lock(struct homa_pool *pool)
> +	__acquires(pool->lock)
> +{
> +	spin_lock_bh(&pool->lock);
> +}
> +
> +/**
> + * homa_pool_unlock() - Release the lock for a buffer pool.
> + * @pool:   Buffer pool to unlock.
> + */
> +static inline void homa_pool_unlock(struct homa_pool *pool)
> +	__releases(pool->lock)
> +{
> +	spin_unlock_bh(&pool->lock);
> +}
> +
> +/**
> + * homa_pool_unlink() - Remove an RPC from any lists related to buffer
> + * pool memory, so the RPC will not be accessed by this module again.
> + * @rpc:     RPC to unlink. Must be locked.
> + */
> +static inline void homa_pool_unlink(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_pool *pool;
> +
> +	/* An RPC is added to waiting_for_bufs only by code that holds the
> +	 * RPC's lock, so this check needs no pool lock; most RPCs don't wait
> +	 * for buffers, so we avoid having to lock the pool.
> +	 */
> +	if (list_empty(&rpc->buf_links))
> +		return;
> +	pool =3D rpc->hsk->buffer_pool;
> +	homa_pool_lock(pool);
> +	list_del_init(&rpc->buf_links);
> +	homa_pool_unlock(pool);

[Severity: Medium]
net: homa: quadratic list insertion under pool->lock in homa_pool_enqueue()

Consequence and blast radius: O(N) linked-list traversal per waiting RPC whil=
e holding spin_lock_bh(&pool->lock) and rpc->bucket->lock produces O(N^2) spi=
nlock hold time in softirq context, starving homa_pool_free_bufs() from retur=
ning pages, amplifying overload into latency collapse, and risking softirq st=
alls or softlockups under deep backlogs. Actor, privilege, and threat-model b=
oundary: Reachable during normal datacenter incast/overload or remotely by ne=
twork peers sending Homa DATA packets with distinct RPC IDs and equal or non-=
decreasing message lengths to a server socket whose receive buffer pool is ex=
hausted (homa_rpc_alloc_server() enforces no per-socket cap on queued RPCs). =
Likelihood and preconditions: Requires the socket's receive buffer pool to be=
 exhausted with a large backlog of stalled RPCs; contained to overload/exhaus=
tion paths rather than normal unexhausted traffic.

Proof:
1. When homa_pool_get_pages() finds pool->free_bpages < num_pages while holdi=
ng both rpc->bucket->lock and spin_lock_bh(&pool->lock), it calls homa_pool_e=
nqueue(pool, rpc) (net/homa/homa_pool.c:190-196).
2. homa_pool_enqueue() linearly walks pool->waiting_for_bufs from the head un=
til other->msgin.length > rpc->msgin.length (net/homa/homa_pool.c:225-229). B=
ecause the comparison is strictly greater-than, equal-length RPCs (common in =
RPC services and trivial for a remote peer to send) scan every queued RPC on =
every insertion, causing O(N^2) pointer chases across scattered struct homa_r=
pc objects under spin_lock_bh(&pool->lock).
3. In the complete series (net/homa/homa_rpc.c:102-175), homa_rpc_alloc_serve=
r() creates a new RPC and calls homa_message_in_init() -> homa_pool_alloc_msg=
() in softirq RX context for every incoming DATA packet with a new sender_id =
without capping waiting_for_bufs length.
4. Prolonged hold times on pool->lock block homa_pool_free_bufs() (called fro=
m recvmsg() and HOMAIOCRELEASE) from returning freed bpages and relieving exh=
austion. Using an rb_root_cached (O(log N) insert, O(1) shortest lookup/remov=
al) avoids quadratic spinlock hold times. Verified still unfixed at series en=
d commit 30d783bb3058.

[Severity: Medium]
net: homa: NULL region in homa_pool_set_region() leaks pool allocations

Consequence and blast radius: Permanent leak of kernel memory (pool->refs and=
 pool->free_stack, up to 512 KB of kvmalloc_array memory per call, plus an al=
loc_percpu chunk) on socket teardown, and repeatable unbounded memory leakage=
 on repeated setsockopt(SO_HOMA_RCVBUF) calls with start =3D=3D 0. Actor, pri=
vilege, and kernel threat-model boundary: The sole caller homa_setsockopt() (=
net/homa/homa_plumbing.c:633-639) probes args.start with copy_from_user() and=
 copy_to_user() before calling homa_pool_set_region(), so triggering this req=
uires virtual address 0 to be mapped writable in the calling process (which r=
equires CAP_SYS_RAWIO or a system configured with vm.mmap_min_addr =3D=3D 0 /=
 CONFIG_DEFAULT_MMAP_MIN_ADDR=3D0). Under the kernel threat model, this preco=
ndition puts it outside the unprivileged security vulnerability boundary, mak=
ing it a regular Medium-severity resource-leak bug rather than a Critical vul=
nerability. Likelihood and confidence: Confirmed with high confidence; unchan=
ged through the end of the patch series.

Mechanism:
1. struct homa_pool uses pool->region =3D=3D NULL as the uninitialized sentin=
el (homa_pool_exists() at net/homa/homa_pool.h:206, homa_pool_set_region() at=
 net/homa/homa_pool.c:102, and homa_pool_free() at net/homa/homa_pool.c:149).
2. homa_pool_set_region() only validates alignment via (((uintptr_t)region) &=
 ~PAGE_MASK) at line 48, which evaluates to 0 for region =3D=3D NULL, and nev=
er rejects !region.
3. When address 0 is mapped writable and setsockopt(SO_HOMA_RCVBUF) is invoke=
d with start =3D=3D 0 and a valid length, homa_setsockopt()'s probe passes an=
d homa_pool_set_region() allocates refs, free_stack, and per-CPU cores, assig=
ns them into pool, writes NULL to pool->region via smp_store_release() at lin=
e 117, and returns 0.
4. Because pool->region remains NULL, subsequent setsockopt(SO_HOMA_RCVBUF) c=
alls bypass if (pool->region) at line 102 and overwrite pool->free_stack, poo=
l->refs, and pool->cores without freeing the previous allocations, and homa_p=
ool_free() skips kvfree()/free_percpu() because homa_pool_exists(pool) return=
s false at line 149.

> +}
> +
> +/**
> + * homa_pool_release() - Invoked when RPCs are being reaped: releases
> + * pool space owned by the RPC.
> + * @rpc:        RPC to clean up. Caller must ensure that no-one else can
> + *              access the RPC concurrently (e.g., it is being reaped).
> + */
> +static inline void homa_pool_release(struct homa_rpc *rpc)
> +{
> +	if (rpc->msgin.num_bpages > 0) {
> +		homa_pool_free_bufs(rpc->hsk->buffer_pool,
> +				    rpc->msgin.num_bpages,
> +				    rpc->msgin.bpage_offsets);
> +		rpc->msgin.num_bpages =3D 0;
> +	}
> +}
> +
> +/**
> + * homa_pool_exists() - Determine whether a pool has been fully initialized
> + * with a memory region.
> + * @pool:     Pool to check.
> + * Return:    True if there is a memory region associated with the pool,
> + *            false if SO_HOMA_RCVBUF hasn't been invoked for the socket.
> + */
> +static inline bool homa_pool_exists(struct homa_pool *pool)
> +{
> +	/* This barrier allows lockless concurrent allocation of the pool:
> +	 * it ensures that if the pool exists we'll see all of the initialized
> +	 * values related to the pool.
> +	 */
> +	return smp_load_acquire(&pool->region);
> +}
> +
> +/**
> + * homa_pool_push_free() - Return a bpage whose reference count has just
> + * reached zero to the free stack.
> + * @pool:   Pool containing the bpage. Must be locked by caller.
> + * @index:  Index of the bpage.
> + */
> +static inline void homa_pool_push_free(struct homa_pool *pool, u32 index)
> +	__must_hold(pool->lock)
> +{
> +	WARN_ON_ONCE(pool->free_bpages >=3D pool->num_bpages);
> +	pool->free_stack[pool->free_bpages] =3D index;
> +	pool->free_bpages++;
> +}
> +
> +/**
> + * homa_pool_head_fits() - Determine whether there is now enough free
> + * space for the first RPC waiting for buffers.
> + * @pool:   Pool of interest. Must be locked by caller.
> + * Return:  True if there is a waiting RPC and its message would fit in
> + *          the bpages that are currently free; false otherwise.
> + */
> +static inline bool homa_pool_head_fits(struct homa_pool *pool)
> +	__must_hold(pool->lock)
> +{
> +	struct homa_rpc *rpc;
> +	int pages_needed;
> +
> +	if (list_empty(&pool->waiting_for_bufs))
> +		return false;
> +	rpc =3D list_first_entry(&pool->waiting_for_bufs, struct homa_rpc,
> +			       buf_links);
> +	pages_needed =3D (rpc->msgin.length + HOMA_BPAGE_SIZE - 1) >>
> +		       HOMA_BPAGE_SHIFT;
> +	return pool->free_bpages >=3D pages_needed;
> +}
> +
> +#endif /* _HOMA_POOL_H */

[Severity: High]
net: homa: missing local_lock_t for homa_pool_core on PREEMPT_RT

Consequence and blast radius: High-confidence kernel memory corruption (out-o=
f-bounds atomic_inc on pool->refs[-1] and potential pool->free_stack overflow=
 from double bpage release), silent incoming message data corruption from ove=
rlapping buffer offsets, and permanent bpage leaks. Actor, privilege, and thr=
eat-model boundary: Triggered during normal concurrent incoming Homa RPC traf=
fic on a CONFIG_PREEMPT_RT kernel with no special privileges required; CONFIG=
_PREEMPT_RT is a production kernel configuration rather than a debug-only Kco=
nfig. Likelihood and preconditions: Triggered whenever two tasks on the same =
CPU holding different rpc->bucket->lock instances execute homa_pool_alloc_msg=
() concurrently on PREEMPT_RT (for example, when one task is preempted or blo=
cks on homa_pool_lock(pool)).

Proof:
1. struct homa_pool_core (net/homa/homa_pool.h:16-35) and homa_pool_alloc_msg=
() (net/homa/homa_pool.c:265-268) assume holding rpc->bucket->lock (which cal=
ls spin_lock_bh() in homa_bucket_lock() at net/homa/homa_sock.h:496) gives ex=
clusive access to this_cpu_ptr(pool->cores).
2. On CONFIG_PREEMPT_RT with the default CONFIG_PREEMPT_RT_NEEDS_BH_LOCK=3Dn =
(kernel/Kconfig.preempt:109-120), __local_bh_disable_ip() (kernel/softirq.c:1=
91-195) only calls migrate_disable(), and spin_lock_bh() acquires a preemptib=
le rt_spin_lock. Another task on the same CPU holding a different bucket lock=
 can preempt the first task or run while the first task sleeps on homa_pool_l=
ock(pool) at line 285 or inside homa_pool_get_pages() at line 190.
3. Concrete corruptions when Task A and Task B race on the same per-CPU core =
struct: (a) Task A sees core->page >=3D 0 and skips incrementing pages_needed=
, then Task B runs lines 284-290 and sets core->page =3D -1; Task A resumes a=
t line 313 and executes atomic_inc(&pool->refs[-1]), corrupting memory before=
 pool->refs; (b) Task A decrements pool->refs[index] at line 284 and blocks o=
n homa_pool_lock(pool) before clearing core->page at line 290, allowing Task =
B to decrement the same index again, prematurely freeing an active bpage and =
risking a pool->free_stack overflow; (c) Task A and Task B both pass core->al=
located + partial <=3D HOMA_BPAGE_SIZE and assign overlapping offsets or push=
 core->allocated past HOMA_BPAGE_SIZE; (d) Task B overwrites a newly installe=
d core->page, permanently leaking the previous bpage.
4. Homa's own sibling per-CPU allocator struct homa_tx_pool_core (net/homa/ho=
ma_tx_pool.h:58-65) explicitly embeds local_lock_t preempt_lock for this exac=
t PREEMPT_RT reason. Adding a per-CPU local_lock_t to struct homa_pool_core a=
nd holding it with local_lock_nested_bh() across the core critical section in=
 homa_pool_alloc_msg() eliminates these races. Verified still unfixed at seri=
es end commit 30d783bb3058.

--=20
Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset/=
20261215214635.67984-1-ouster%40cs.stanford.edu
