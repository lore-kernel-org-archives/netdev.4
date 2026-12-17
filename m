Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465916;
	b=rkVrtdJ18F3xX9PBm4NyzomBr/Mjhz2jHUphs5CKuxVpJQP8Rk49Ue/RIaEhyf63+ctr
	 XaIvlraURCLXHSgX09xBDBVw+EYXQjtXhK6eXkQpcPozSuy0BdN87y8tEIt1220uET8Jj
	 MbRav85Cw1kt1rqEMAvfW60vkh5F1GcWiWJRApZh5nJQvuAcJuXavLf++5EoSKec4Ummz
	 kNk82hwx6ZSdmvnlkc3uVJp/GSGVqow8MsE1kpQr1EAdGeTkx2KH7CEtEMSO2xGggXHFy
	 9qd1rt26k0rSP9JQRJe6WxVtUy5CBZoRjbnNLUQumeDmpNrBj3Xj/np6H0TF/xKLuog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465916;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kno1e4Fzvv85oM7vO/ZUl9uacN9WJOseN0Pkx2P09xo=;
	b=nhj6RSSJR6SQJ6Gu6YCqKOl6Hp9w4ga7MOblubSsGG/Q0KbahWlqf0WDtdCEG4AwDZxm
	 KmwBSF/Wk5TlspezKt9ub60NB9CXFI/jtdW5aTReVowdcHva8EVcj+W6+qodeqNaj+V11
	 0JsXhcZHSWyU+OIInLnFqqzd6aTwLNhRqW6JJVHFK3hrJI/A3X8Kr/GsS1oWdci4g2AHK
	 bxQ+SMEkTbt0GEIrI5B7cDHrLVN6M9xq6XAiSndKeG9RQoKLew+Ehr6xUao5RBqrQIPIf
	 +R/19XAacqYYU4P9TpTJj5XRXSCdTQtIc2ivUwINW74v+UuF1aBNzhJPIgsyAOLfUlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/kJDEDr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A342606A320;
	Thu, 17 Dec 2026 00:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/kJDEDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE591F01565;
	Thu, 17 Dec 2026 00:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465915;
	bh=kno1e4Fzvv85oM7vO/ZUl9uacN9WJOseN0Pkx2P09xo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h/kJDEDr0IQqJqPJlTi4t1BsZeKj7OPNnqwXQ/pw9v0AHgd6HZaWs9NsrHy6cK30C
	 Qu3SWPc7cAXh5lBpxV3NO9CzJk2vABoZRhY3I8IoHrEcTy2exXfAeeJ1VQQvQ3hsph
	 5Y3HDaPOH3cIdi2e2zZ3cOv9pJyaICDtDFvQFMJr5neTpgOGeZ4bXETBSG7oC9k9V7
	 0EnU14uyFxij/GD844gUHtz0i5VHC3J8UTDKs7TpeMhtpcJapjK0xEIQIEYY6QCh6/
	 96Pgv9HW0nNGaffj2UX5oxKwINz5abrj20FzZzTwqj/VQWPmntuzr59NDu2SOy/90m
	 sIegxrJ58Lgmw==
Subject: Re: [PATCH net-next v21 03/15] net: homa: create homa_impl.h
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:14 +0000
Message-ID: <179746591486.3147.2482984735671254373@kernel.org>
In-Reply-To: <20261215214635.67984-4-ouster@cs.stanford.edu>
References: <20261215214635.67984-4-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 14 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 12

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: homa: IPv4-mapped IPv6 wire saddr aliasing in
  skb_canonical_ipv6_saddr()
- [Medium] net: homa: global sequential next_outgoing_id leaks cross-
  netns RPC activity
- [Low] homa_impl.h adds two private macros that only exist to paper over
  kernel-API differences: `#define __COND_ACQUIRES(lock)…
- [Low] The comments in homa_impl.h justify design rules with components
  that are not part of the submission, even at the end of the series.
- [Low] The commit message and changelog do not match the code.
- [Low] The 'Spinlock Implications' part of the Homa Locking Strategy
  comment says blocking is forbidden because '(spinlocks disable…
- [Low] struct homa::bpage_lease_cycles (homa_impl.h:204) is declared
  `int`, but it holds a homa_clock() value in nanoseconds, and its…
- [Low] Homa's documented rule for walking a socket's RPC list
  contradicts the code.
- [Low] The concern says mutable fields of the global struct homa have no
  synchronization.
- [Low] The concern says canonical_ipv6_addr() (homa_impl.h:284-296)
  trusts sa_family without a length check, which could read past a short…
- [Low] net: homa: malformed kernel-doc comment on skb_is_ipv6()
- [Low] net: homa: per-protocol tunables placed in global struct homa
  instead of netns
- [Low] net: homa: unprefixed skb_/ipv6_ helper names risk core header
  collisions
- [Low] net: homa: multiply-before-divide in homa_ns/usecs_to_cycles()
  prevents folding

--

net: homa: create homa_impl.h

This patch adds net/homa/homa_impl.h. It defines struct homa (global Homa
transport state), struct homa_net (per-namespace state), and helpers for
addresses, clocks and TCP header setup. It also adds the "Homa Locking
Strategy" comment that other Homa files refer to.

> diff --git a/net/homa/homa_impl.h b/net/homa/homa_impl.h
> new file mode 100644
> index 0000000000000..b1895aef2b043
> --- /dev/null
> +++ b/net/homa/homa_impl.h
> @@ -0,0 +1,494 @@

[ ... ]

> +struct sockaddr_unsized;
> +
> +#define __COND_ACQUIRES(lock) __cond_acquires(nonnull, lock)
> +
> +#define SOCKADDR sockaddr_unsized

[Severity: Low]
This isn't a bug, but does the in-tree version need these two aliases?

struct sockaddr_unsized is already defined in include/linux/socket.h. The
two-argument __cond_acquires(ret, x) is in
include/linux/compiler-context-analysis.h.

__COND_ACQUIRES doesn't seem to be used anywhere in net/homa, even at the
end of the series. homa_rpc_alloc_client() in homa_rpc.c uses
__cond_acquires(nonnull, crpc->bucket->lock) directly. The
double-underscore name also looks like one of the core compiler
annotations.

SOCKADDR shows up in prototypes such as:

    homa_bind(struct socket *sk, struct SOCKADDR *addr, int addr_len)

which hides the real type from readers and from grep/cscope.

Could both be dropped in favor of the upstream names? The commit message
doesn't mention either of them.

[ ... ]

> +	/**
> +	 * @tx_pages_to_free: Space in which to collect pages that are
> +	 * about to be released. Dynamically allocated.
> +	 */
> +	struct page **tx_pages_to_free;
> +
> +	/**
> +	 * @tx_pages_to_free_slots: Maximum number of pages that can be
> +	 * stored in tx_pages_to_free;
> +	 */
> +	int tx_pages_to_free_slots;
> +
> +	/**
> +	 * @tx_page_free_time: homa_clock() time when the next tx
> +	 * page should be freed. Could be in the past.
> +	 */
> +	u64 tx_page_free_time;

[Severity: Low]
This isn't a bug, but struct homa doesn't say how its mutable fields are
synchronized.

Later in the series, these are the access patterns:

- tx_pages_to_free, tx_pages_to_free_slots and tx_page_free_time are
  used only by homa_tx_pool_gc() and homa_tx_pool_cleanup().
- homa_tx_pool_gc() is called only from homa_timer(), which runs only in
  the homa_timer_main kthread, so there is one writer.
- timer_ticks is likewise incremented only by the timer kthread.
- max_dead_frags is updated racily on purpose in homa_rpc_end(), and the
  comment there says so.

next_id and destroyed are never used outside their definitions, and the
series registers no sysctl table.

Could the kernel-doc state these ownership rules? And could next_id and
destroyed wait until something uses them?

[ ... ]

> +	/**
> +	 * @bpage_lease_usecs: how long a core can own a bpage (microseconds)
> +	 * before its ownership can be revoked to reclaim the page.
> +	 */
> +	int bpage_lease_usecs;
> +
> +	/**
> +	 * @bpage_lease_cycles: same as bpage_lease_usecs except in
> +	 * homa_clock() units.
> +	 */
> +	int bpage_lease_cycles;

[Severity: Low]
This isn't a bug in the current series, but should bpage_lease_cycles be
a u64?

It holds a homa_clock() value in nanoseconds, and its only producer,
homa_usecs_to_cycles(), returns u64. A bpage_lease_usecs above about
2147483 would be truncated when stored here.

Today homa_init() only sets bpage_lease_usecs to the constant 10000. That
gives 10000000, which fits. Nothing in net/homa reads bpage_lease_cycles
yet, so there is no visible effect.

[ ... ]

> +static inline struct in6_addr canonical_ipv6_addr(const union sockaddr_in_union
> +						  *addr)
> +{
> +	struct in6_addr mapped;
> +
> +	if (addr) {
> +		if (addr->sa.sa_family == AF_INET6)
> +			return addr->in6.sin6_addr;
> +		ipv6_addr_set_v4mapped(addr->in4.sin_addr.s_addr, &mapped);
> +		return mapped;
> +	}
> +	return in6addr_any;
> +}

[Severity: Low]
This isn't a bug, but could the kernel-doc say that callers must already
have validated the family and length of addr?

The helper treats every family other than AF_INET6 as IPv4, and it reads
in6.sin6_addr without checking the length.

The callers later in the series are safe. homa_sendmsg() calls this
helper directly for responses, and through homa_rpc_alloc_client() for
requests. Before either path, homa_sendmsg() rejects a family that
doesn't match sk->sk_family with -EAFNOSUPPORT. It also rejects
msg_namelen values that are too short for sockaddr_in, or for
sockaddr_in6 when the family is AF_INET6, with -EINVAL.

[ ... ]

> +static inline u64 homa_clock(void)
> +{
> +	/* This function exists to make it easy to switch time sources
> +	 * if/when new or better sources become available.
> +	 */
> +	return ktime_get_ns();
> +}

[ ... ]

> +static inline u64 homa_clock_khz(void)
> +{
> +	return 1000000;
> +}

[ ... ]

> +static inline u64 homa_usecs_to_cycles(u64 usecs)
> +{
> +	u64 tmp;
> +
> +	tmp = usecs * homa_clock_khz();
> +	do_div(tmp, 1000);
> +	return tmp;
> +}

[Severity: Low]
The changelog doesn't match this code. The v16 notes say:

    * Remove various fields and functions:
    ...
      * homa_usecs_to_cycles()

However, this patch adds homa_usecs_to_cycles(), and homa_init() in
homa_utils.c uses it later in the series.

The changelog also doesn't mention the clock source change. The v12
notes say "Use tsc_khz instead of cpu_khz" and the v19 notes say "Add
support for ARM64 clock". Now homa_clock() returns ktime_get_ns() and
homa_clock_khz() returns a hard-coded 1000000. As a result,
homa_ns_to_cycles() is an identity function that still calls do_div().

Could the changelog be updated to cover this?

The commit message also has a garbled phrase and a typo:

    "struct homa_net", which defines overall Homa
    that is specific to a particular network namesapce

[ ... ]

> + * Lock Ordering:
> + *
> + * There are several other locks in Homa besides RPC locks, all of which
> + * are spinlocks. When multiple locks are held, they must be acquired in a
> + * consistent order in order to prevent deadlock. Here are the rules for Homa:
> + * 1. Except for RPC locks, socket locks, and the grant lock, all locks
> + *    should be considered "leaf" locks: don't acquire other locks while
> + *    holding them.
> + * 2. The lock order is:
> + *    * Grant lock
> + *    * RPC lock
> + *    * Socket main_lock (hsk->main_lock)
> + *    * Socket recv_lock (hsk->recv_lock)
> + *    * Other lock

[Severity: Low]
Which lock is the grant lock? There is no grant lock anywhere in
net/homa, even at the end of the series. enum homa_packet_type in
homa_wire.h also has no GRANT type.

Two other parts of this header have the same problem:

- The "Locks and Packet Transmission" section justifies not holding
  locks across ip_queue_xmit() and ip6_xmit() only by pointing to
  homa_qdisc. homa_qdisc isn't in the series; it appears only in
  comments here and in homa_outgoing.c.
- The kernel-doc for homa_set_doff() mentions "TCP hijacking", and so
  does homa_wire.h, but no hijacking code is submitted.

Other Homa files point to this block as their reference. Could it be
trimmed to cover only the locks and components in this submission?

[ ... ]

> + * Operations that can block, such as memory allocation and copying data
> + * to/from user space, are not permitted while holding spinlocks (spinlocks
> + * disable interrupts, so the holder must not block. This results in awkward

[Severity: Low]
Is "spinlocks disable interrupts" accurate here? spin_lock() doesn't
disable interrupts. spin_lock_bh(), which Homa uses (this comment itself
names spin_trylock_bh), only disables softirqs. Only the _irq and
_irqsave variants disable hard interrupts. On PREEMPT_RT, spinlock_t is
a sleeping lock.

The actual rule on !PREEMPT_RT is that the holder runs atomically and
must not sleep. Could the wording be corrected? The opening parenthesis
is also never closed.

[ ... ]

> + * There are a few places where Homa needs to process all of the RPCs
> + * associated with a socket, such as the timer. Such code must first lock
> + * the socket (to protect access to the link pointers) then lock
> + * individual RPCs on the list. However, this violates the rules for locking

[Severity: Low]
Does this match how the timer actually walks the list? The kernel-doc for
active_rpcs in struct homa_sock says:

    Manipulate with RCU so timer can access without locking.

Later in the series, homa_timer() calls homa_protect_rpcs(hsk), then
rcu_read_lock(), and then walks the list with:

    list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {

It never takes hsk->main_lock.

Also, the "Locks and Packet Transmission" section describes a qdisc lock
-> RPC lock nesting, but the qdisc lock is missing from the lock order
list above.

Could the two descriptions be reconciled? That way, new list-walking code
would follow the same RCU rules as the writers and the timer.

[ ... ]

> @@ -0,0 +1,494 @@
> +/* SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+ */
> +
> +/* This file contains definitions that are shared across the files
> + * that implement Homa for Linux.
> + */
> +
> +#ifndef _HOMA_IMPL_H
> +#define _HOMA_IMPL_H
> +
> +#include <linux/bug.h>
> +
> +#include <linux/audit.h>
> +#include <linux/icmp.h>
> +#include <linux/init.h>
> +#include <linux/list.h>
> +#include <linux/module.h>
> +#include <linux/kernel.h>
> +#include <linux/kthread.h>
> +#include <linux/completion.h>
> +#include <linux/proc_fs.h>
> +#include <linux/sched/signal.h>
> +#include <linux/skbuff.h>
> +#include <linux/socket.h>
> +#include <linux/vmalloc.h>
> +#include <net/icmp.h>
> +#include <net/ip.h>
> +#include <net/ip6_fib.h>
> +#include <net/netns/generic.h>
> +#include <net/protocol.h>
> +#include <net/inet_common.h>
> +#include <net/gro.h>
> +#include <net/rps.h>
> +
> +#include <linux/homa.h>
> +#include "homa_wire.h"
> +
> +/* Forward declarations. */
> +struct homa;
> +struct homa_peer;
> +struct homa_rpc;
> +struct homa_route;
> +struct homa_sock;
> +struct sockaddr_unsized;
> +
> +#define __COND_ACQUIRES(lock) __cond_acquires(nonnull, lock)
> +
> +#define SOCKADDR sockaddr_unsized
> +
> +/**
> + * union sockaddr_in_union - Holds either an IPv4 or IPv6 address (smaller
> + * and easier to use than sockaddr_storage).
> + */
> +union sockaddr_in_union {
> +	/** @sa: Used to access as a generic sockaddr. */
> +	struct sockaddr sa;
> +
> +	/** @in4: Used to access as IPv4 socket. */
> +	struct sockaddr_in in4;
> +
> +	/** @in6: Used to access as IPv6 socket.  */
> +	struct sockaddr_in6 in6;
> +};
> +
> +/**
> + * struct homa - Stores overall information about the Homa transport, which
> + * is shared across all Homa sockets and all network namespaces.
> + */
> +struct homa {
> +	/**
> +	 * @next_outgoing_id: Id to use for next outgoing RPC request.
> +	 * This is always even: it's used only to generate client-side ids.
> +	 * Accessed without locks. Note: RPC ids are unique within a
> +	 * single client machine.
> +	 */
> +	atomic64_t next_outgoing_id;

[Severity: Medium]
net: homa: global sequential next_outgoing_id leaks cross-netns RPC activity

Consequence and blast radius: Cross-user and cross-network-namespace information disclosure / covert channel, plus trivial predictability of client RPC identifiers transmitted on the wire, enabling off-path spoofing or disruption of active client RPCs (because homa_rpc_find_client() in homa_rpc.c matches incoming packets on destination port and id alone without verifying peer source address). Does not cause kernel memory corruption, privilege escalation, or whole-system panic. Actor and threat-model boundary: Reachable by any unprivileged local user (including inside an unprivileged CONFIG_USER_NS user and network namespace) and exploitable for ID prediction by remote network peers, crossing user-isolation and network-namespace isolation boundaries. Likelihood and preconditions: Deterministically reproducible on every Homa client sendmsg() call without special privileges.

1. net/homa/homa_impl.h line 75 defines atomic64_t next_outgoing_id inside global struct homa, which is instantiated once as static struct homa homa_data in net/homa/homa_plumbing.c and shared across all sockets, users, and network namespaces via homa_net_start().
2. In the full series, homa_init() in net/homa/homa_utils.c initializes next_outgoing_id to 2, homa_rpc_alloc_client() in net/homa/homa_rpc.c allocates client RPC IDs via atomic64_fetch_add(2, &hsk->homa->next_outgoing_id), and homa_sendmsg() in net/homa/homa_plumbing.c copies that ID directly back to unprivileged userspace via args.id_out (include/uapi/linux/homa.h line 70).
3. On the wire, net/homa/homa_wire.h line 144 carries this sequential ID in homa_common_hdr.sender_id, and homa_rpc_find_client() in net/homa/homa_rpc.c looks up client RPCs solely by socket and crpc->id. Sharing a sequential counter globally starting at 2 allows an unprivileged user or container to observe RPC activity across other users and namespaces, communicate across isolated namespaces, and predict other users' active client RPC IDs. Additionally, struct homa.next_id (line 211) is a global signed 32-bit int intended to overwrite this 64-bit even-only counter across all namespaces simultaneously.
4. Outgoing RPC IDs should be isolated per network namespace (or per socket) and randomized rather than generated from a single global sequential counter.

[Severity: Low]
net: homa: per-protocol tunables placed in global struct homa instead of netns

Consequence and blast radius: Architectural network-namespace isolation limitation; per-protocol transport parameters and the max_dead_frags watermark are shared globally across all network namespaces instead of being isolated per namespace. No crash or memory corruption occurs, and sysctl registration itself is not yet wired up in this 15-patch series, though max_dead_frags already aggregates globally across namespaces in homa_rpc.c. Actor and threat-model boundary: Namespace configuration and observability isolation issue; does not cross an unprivileged privilege-escalation boundary by itself. Likelihood and preconditions: Affects any multi-netns or container deployment once Homa tunables are configured or observed.

1. net/homa/homa_impl.h introduces struct homa_net for per-network-namespace state, but only stores homa, prev_default_port, and num_routes there.
2. All per-protocol transport tunables and stats (link_mbps, resend_ticks, resend_interval, timeout_ticks, request_ack_ticks, dead_frags_limit, max_dead_frags, max_gso_size, wmem_max, bpage_lease_usecs, next_id, tx_page_frees_per_sec, tx_page_pool_min_kb) are placed in the single global struct homa instance (homa_data in net/homa/homa_plumbing.c, shared by all namespaces via homa_net_start()).
3. In Linux networking (e.g., IPv4/TCP, SCTP, MPTCP, and SMC), per-protocol transport tunables and statistics live in the per-netns structure so isolated network namespaces and containers can configure buffer limits, GSO limits, and timeouts independently without interfering with other namespaces.

> +
> +	/**
> +	 * @peertab: Info about all the other hosts we have communicated with;
> +	 * includes peers from all network namespaces.
> +	 */
> +	struct homa_peertab *peertab;
> +
> +	/**
> +	 * @socktab: Information about all open sockets. Dynamically
> +	 * allocated; must be kfreed.
> +	 */
> +	struct homa_socktab *socktab;
> +
> +	/**
> +	 * @tx_pools: One tx_page_pool for each NUMA node on the machine.
> +	 */
> +	struct homa_tx_pool *tx_pools[MAX_NUMNODES];
> +
> +	/** @max_numa: Highest NUMA node id in use by any core. */
> +	int max_numa;
> +
> +	/**
> +	 * @tx_page_frees_per_sec: Rate at which to return pages from
> +	 * homa_tx_page_pools back to Linux. This is the total rate across
> +	 * all pools. Set externally via sysctl.
> +	 */
> +	int tx_page_frees_per_sec;
> +
> +	/**
> +	 * @tx_pages_to_free: Space in which to collect pages that are
> +	 * about to be released. Dynamically allocated.
> +	 */
> +	struct page **tx_pages_to_free;
> +
> +	/**
> +	 * @tx_pages_to_free_slots: Maximum number of pages that can be
> +	 * stored in tx_pages_to_free;
> +	 */
> +	int tx_pages_to_free_slots;
> +
> +	/**
> +	 * @tx_page_free_time: homa_clock() time when the next tx
> +	 * page should be freed. Could be in the past.
> +	 */
> +	u64 tx_page_free_time;
> +
> +	/**
> +	 * @tx_page_pool_min_kb: A floor on the amount of space for Homa to
> +	 * retain in a pool, specified in Kbytes. Set externally via
> +	 * sysctl.
> +	 */
> +	int tx_page_pool_min_kb;
> +
> +	/**
> +	 * @link_mbps: The raw bandwidth of the network uplink, in
> +	 * units of 1e06 bits per second.  Set externally via sysctl.
> +	 */
> +	int link_mbps;
> +
> +	/**
> +	 * @resend_ticks: When an RPC's @silent_ticks reaches this value,
> +	 * start sending RESEND requests.
> +	 */
> +	int resend_ticks;
> +
> +	/**
> +	 * @resend_interval: minimum number of homa timer ticks between
> +	 * RESENDs for the same RPC.
> +	 */
> +	int resend_interval;
> +
> +	/**
> +	 * @timeout_ticks: abort an RPC if its silent_ticks reaches this value.
> +	 */
> +	int timeout_ticks;
> +
> +	/**
> +	 * @request_ack_ticks: How many timer ticks we'll wait for the
> +	 * client to ack an RPC before explicitly requesting an ack.
> +	 * Set externally via sysctl.
> +	 */
> +	int request_ack_ticks;
> +
> +	/**
> +	 * @dead_frags_limit: If hsk->dead_frags is less than this number
> +	 * for a socket, then Homa reaps RPCs in a way that minimizes impact
> +	 * on performance but may permit dead RPCs to accumulate. If
> +	 * dead_frags exceeds this value, then Homa switches to a more
> +	 * aggressive approach to reaping RPCs. Set externally via sysctl.
> +	 */
> +	int dead_frags_limit;
> +
> +	/**
> +	 * @max_dead_frags: The largest value of hsk->dead_frags that has
> +	 * existed so far for any socket.  Readable via sysctl, and may be
> +	 * reset via sysctl to begin recalculating.
> +	 */
> +	int max_dead_frags;
> +
> +	/**
> +	 * @max_gso_size: Maximum number of bytes that will be included
> +	 * in a single output packet that Homa passes to Linux. Can be set
> +	 * externally via sysctl to lower the limit already enforced by Linux.
> +	 */
> +	int max_gso_size;
> +
> +	/**
> +	 * @wmem_max: Limit on the value of sk_sndbuf for any socket. Set
> +	 * externally via sysctl.
> +	 */
> +	int wmem_max;
> +
> +	/**
> +	 * @timer_ticks: number of times that homa_timer has been invoked
> +	 * (may wraparound, which is safe).
> +	 */
> +	u32 timer_ticks;
> +
> +	/**
> +	 * @bpage_lease_usecs: how long a core can own a bpage (microseconds)
> +	 * before its ownership can be revoked to reclaim the page.
> +	 */
> +	int bpage_lease_usecs;
> +
> +	/**
> +	 * @bpage_lease_cycles: same as bpage_lease_usecs except in
> +	 * homa_clock() units.
> +	 */
> +	int bpage_lease_cycles;
> +
> +	/**
> +	 * @next_id: Set via sysctl; causes next_outgoing_id to be set to
> +	 * this value; always reads as zero. Typically used while debugging to
> +	 * ensure that different nodes use different ranges of ids.
> +	 */
> +	int next_id;
> +
> +	/**
> +	 * @destroyed: True means that this structure is being destroyed
> +	 * so everyone should clean up.
> +	 */
> +	bool destroyed;
> +
> +};
> +
> +/**
> + * struct homa_net - Contains Homa information that is specific to a
> + * particular network namespace.
> + */
> +struct homa_net {
> +	/** @homa: Global Homa information. */
> +	struct homa *homa;
> +
> +	/**
> +	 * @prev_default_port: The most recent port number assigned from
> +	 * the range of default ports.
> +	 */
> +	u16 prev_default_port;
> +
> +	/**
> +	 * @num_routes: The total number of struct homa_routes that exist
> +	 * for this namespace. Modified only under the peertab lock; may be
> +	 * read without it (use READ_ONCE).
> +	 */
> +	int num_routes;
> +};
> +
> +/**
> + * homa_set_doff() - Fills in the doff TCP header field for a packet.
> + * @skb:   Packet whose doff field is to be set.
> + * @size:  Size of the "header" in bytes (must be a multiple of 4). This is
> + *         needed for two reasons. First, for TSO to work it must indicate
> + *         the number of bytes that should be replicated in each segment.
> + *         The bytes after this will be distributed among segments. Second,
> + *         for TCP hijacking to work it must have a valid value (20 is a
> + *         good choice if the packet isn't a TSO frame).
> + */
> +static inline void homa_set_doff(struct sk_buff *skb, int size)
> +{
> +	tcp_hdr(skb)->doff = size >> 2;
> +}
> +
> +/** skb_is_ipv6() - Return true if the packet is encapsulated with IPv6,
> + *  false otherwise (presumably it's IPv4).
> + */
> +static inline bool skb_is_ipv6(const struct sk_buff *skb)

[Severity: Low]
net: homa: unprefixed skb_/ipv6_ helper names risk core header collisions

Consequence and blast radius: Maintainability and header-namespace pollution hazard; no compile failure exists today (verified via git_grep that none of these four names currently exist in include/ or outside net/homa/ in net/), but future core additions to skbuff.h or ipv6.h will break Homa compilation with redefinition errors. Actor and threat-model boundary: Build/maintainability issue only, no security impact. Likelihood and preconditions: Triggered if core networking adds similarly named helpers.

1. net/homa/homa_impl.h defines static inline helpers skb_is_ipv6() (line 261), ipv6_to_ipv4() (line 272), canonical_ipv6_addr() (line 284), and skb_canonical_ipv6_saddr() (line 306) without a homa_ prefix.
2. In particular, skb_is_ipv6() and ipv6_to_ipv4() use the core networking prefixes skb_ and ipv6_ in a header that directly includes linux/skbuff.h and net/ip.h/net/ip6_fib.h across every translation unit in net/homa/.
3. Prefixing subsystem-private helpers in net/homa/homa_impl.h with homa_ avoids namespace collisions with core networking headers.

> +{
> +	return ipv6_hdr(skb)->version == 6;
> +}
> +
> +/**
> + * ipv6_to_ipv4() - Given an IPv6 address produced by ipv4_to_ipv6, return
> + * the original IPv4 address (in network byte order).
> + * @ip6:  IPv6 address; assumed to be a mapped IPv4 address.
> + * Return: IPv4 address stored in @ip6.
> + */
> +static inline __be32 ipv6_to_ipv4(const struct in6_addr ip6)
> +{
> +	return ip6.in6_u.u6_addr32[3];
> +}
> +
> +/**
> + * canonical_ipv6_addr() - Convert a socket address to the "standard"
> + * form used in Homa, which is always an IPv6 address; if the original address
> + * was IPv4, convert it to an IPv4-mapped IPv6 address.
> + * @addr:   Address to canonicalize (if NULL, "any" is returned).
> + * Return: IPv6 address corresponding to @addr.
> + */
> +static inline struct in6_addr canonical_ipv6_addr(const union sockaddr_in_union
> +						  *addr)
> +{
> +	struct in6_addr mapped;
> +
> +	if (addr) {
> +		if (addr->sa.sa_family == AF_INET6)
> +			return addr->in6.sin6_addr;
> +		ipv6_addr_set_v4mapped(addr->in4.sin_addr.s_addr, &mapped);
> +		return mapped;
> +	}
> +	return in6addr_any;
> +}
> +
> +/**
> + * skb_canonical_ipv6_saddr() - Given a packet buffer, return its source
> + * address in the "standard" form used in Homa, which is always an IPv6
> + * address; if the original address was IPv4, convert it to an IPv4-mapped
> + * IPv6 address.
> + * @skb:   The source address will be extracted from this packet buffer.
> + * Return: IPv6 address for @skb's source machine.
> + */
> +static inline struct in6_addr skb_canonical_ipv6_saddr(struct sk_buff *skb)
> +{
> +	struct in6_addr mapped;
> +
> +	if (skb_is_ipv6(skb))

[Severity: High]
net: homa: IPv4-mapped IPv6 wire saddr aliasing in skb_canonical_ipv6_saddr()

Consequence and blast radius: A remote IPv6 peer can spoof any IPv4 peer address including 127.0.0.1 loopback, colliding directly with IPv4 peer and RPC state to inject DATA packets, terminate active IPv4 server RPCs via ACK, bypass IPv4 loopback/rp_filter/firewall checks, and trigger outbound IPv4 replies via homa_route_get() and homa_route_xmit(). Actor, privilege, and threat-model boundary: An unauthenticated remote network attacker crosses the guaranteed remote network trust boundary with no local privileges or special configuration beyond IPv6 reachability and CONFIG_HOMA. Likelihood and preconditions: Triggerable deterministically on any IPv6-reachable host running Homa because no ingress check drops IPv4-mapped IPv6 wire source addresses.

1. net/homa/homa_plumbing.c registers homav6_protocol with .handler = homa_softirq (lines 141-145, 253).
2. In Linux IPv6 ingress, ip6_rcv_core() in net/ipv6/ip6_input.c (lines 255-259) only rejects ::1 loopback and multicast source addresses, not IPv4-mapped IPv6 source addresses (::ffff:a.b.c.d); transport protocols such as tcp_v6_conn_request() in net/ipv6/tcp_ipv6.c (lines 1332-1335) must explicitly drop ipv6_addr_v4mapped(&ipv6_hdr(skb)->saddr).
3. Neither homa_softirq() nor homa_make_header_avl() in net/homa/homa_plumbing.c (lines 1088-1179, 1353-1374) checks ipv6_addr_v4mapped(&ipv6_hdr(skb)->saddr).
4. skb_canonical_ipv6_saddr() in net/homa/homa_impl.h (lines 306-314) unconditionally returns ipv6_hdr(skb)->saddr for IPv6 packets while mapping IPv4 packets via ipv6_addr_set_v4mapped(ip_hdr(skb)->saddr, &mapped), making a wire IPv6 packet from ::ffff:a.b.c.d indistinguishable from a genuine IPv4 packet from a.b.c.d.
5. homa_dispatch_pkts() (net/homa/homa_incoming.c:339-349) looks up sockets solely by (hnet, dport) and passes the aliased saddr into homa_rpc_alloc_server(), homa_rpc_find_server(), homa_rpc_ack(), homa_need_ack_pkt(), and homa_xmit_unknown(); downstream route creation and transmission in net/homa/homa_peer.c:266 and net/homa/homa_peer.h:398 test ipv6_addr_v4mapped() and route/transmit replies over IPv4 to the spoofed IPv4 address.

> +		return ipv6_hdr(skb)->saddr;
> +	ipv6_addr_set_v4mapped(ip_hdr(skb)->saddr, &mapped);
> +	return mapped;
> +}
> +
> +extern unsigned int homa_net_id;
> +
> +/**
> + * homa_net() - Return the struct homa_net associated with a particular
> + * struct net.
> + * @net:     Get the Homa data for this net namespace.
> + * Return:   see above.
> + */
> +static inline struct homa_net *homa_net(struct net *net)
> +{
> +	return (struct homa_net *)net_generic(net, homa_net_id);
> +}
> +
> +/**
> + * homa_clock() - Return a fine-grain clock value that is monotonic and
> + * consistent across cores.
> + * Return: see above.
> + */
> +static inline u64 homa_clock(void)
> +{
> +	/* This function exists to make it easy to switch time sources
> +	 * if/when new or better sources become available.
> +	 */
> +	return ktime_get_ns();
> +}
> +
> +/**
> + * homa_clock_khz() - Return the frequency of the values returned by
> + * homa_clock, in units of KHz.
> + * Return: see above.
> + */
> +static inline u64 homa_clock_khz(void)
> +{
> +	return 1000000;
> +}
> +
> +/**
> + * homa_ns_to_cycles() - Convert from units of nanoseconds to units of
> + * homa_clock().
> + * @ns:      A time measurement in nanoseconds
> + * Return:   The time in homa_clock() units corresponding to @ns.
> + */
> +static inline u64 homa_ns_to_cycles(u64 ns)

[Severity: Low]
net: homa: multiply-before-divide in homa_ns/usecs_to_cycles() prevents folding

Consequence and blast radius: Emits unnecessary runtime 64-bit multiplication and do_div() division in out-of-line homa_spin() (called during contended softirq packet reception in homa_incoming.c) and introduces premature u64 wraparound if ever passed ns >= ~5.12 hours or usecs >= ~213.5 days. In the current 15-patch series, the only callers are homa_spin(100) in homa_incoming.c (a 100-ns busy-spin loop) and homa_init() in homa_utils.c passing constant 10000 usecs, so neither caller triggers the u64 overflow today and the extra division cost before a 100-ns spin is minor. Actor and threat-model boundary: Minor arithmetic and codegen defect; no security boundary crossed. Likelihood and preconditions: The unnecessary do_div() executes on every homa_spin() call; the overflow is latent for larger durations.

1. homa_clock() returns ktime_get_ns() and homa_clock_khz() returns the constant 1000000 (1 GHz).
2. homa_ns_to_cycles(u64 ns) computes tmp = ns * homa_clock_khz(); do_div(tmp, 1000000); and homa_usecs_to_cycles(u64 usecs) computes tmp = usecs * homa_clock_khz(); do_div(tmp, 1000);.
3. Because u64 multiplication wraps modulo 2^64, any ns > U64_MAX / 1000000 (~1.84e13 ns, ~5.12 hours) or usecs > U64_MAX / 1000000 (~213.5 days) overflows silently even though the mathematical result fits in u64. Because of that modulo-2^64 wraparound semantics, a conforming compiler cannot fold (ns * 1000000ULL) / 1000000ULL back to ns in out-of-line callers such as homa_spin(int ns) in net/homa/homa_utils.c, forcing a runtime 64-bit multiply and do_div() on every call.
4. Either return ns and usecs * NSEC_PER_USEC directly when homa_clock_khz() == 1000000, or use mul_u64_u32_div() from linux/math64.h to avoid 64-bit intermediate overflow.

> +{
> +	u64 tmp;
> +
> +	tmp = ns * homa_clock_khz();
> +	do_div(tmp, 1000000);
> +	return tmp;
> +}
> +
> +/**
> + * homa_usecs_to_cycles() - Convert from units of microseconds to units of
> + * homa_clock().
> + * @usecs:   A time measurement in microseconds
> + * Return:   The time in homa_clock() units corresponding to @usecs.
> + */
> +static inline u64 homa_usecs_to_cycles(u64 usecs)
> +{
> +	u64 tmp;
> +
> +	tmp = usecs * homa_clock_khz();
> +	do_div(tmp, 1000);
> +	return tmp;
> +}
> +
> +/* Homa Locking Strategy:
> + *
> + * (Note: this documentation is referenced in several other places in the
> + * Homa code)
> + *
> + * In the Linux TCP/IP stack the primary locking mechanism is a sleep-lock
> + * per socket. However, per-socket locks aren't adequate for Homa, because
> + * sockets are "larger" in Homa. In TCP, a socket corresponds to a single
> + * connection between two peers; an application can have hundreds or
> + * thousands of sockets open at once, so per-socket locks leave lots of
> + * opportunities for concurrency. With Homa, a single socket can be used for
> + * communicating with any number of peers, so there will typically be just
> + * one socket per thread. As a result, a single Homa socket must support many
> + * concurrent RPCs efficiently, and a per-socket lock would create a bottleneck
> + * (Homa tried this approach initially).
> + *
> + * Thus, the primary locks used in Homa spinlocks at RPC granularity. This
> + * allows operations on different RPCs for the same socket to proceed
> + * concurrently. Homa also has socket locks (which are spinlocks different
> + * from the official socket sleep-locks) but these are used much less
> + * frequently than RPC locks. Each socket has two: hsk->recv_lock protects
> + * the mechanism for handing off incoming messages to waiting threads, and
> + * hsk->main_lock protects everything else.
> + *
> + * Lock Ordering:
> + *
> + * There are several other locks in Homa besides RPC locks, all of which
> + * are spinlocks. When multiple locks are held, they must be acquired in a
> + * consistent order in order to prevent deadlock. Here are the rules for Homa:
> + * 1. Except for RPC locks, socket locks, and the grant lock, all locks
> + *    should be considered "leaf" locks: don't acquire other locks while
> + *    holding them.
> + * 2. The lock order is:
> + *    * Grant lock
> + *    * RPC lock
> + *    * Socket main_lock (hsk->main_lock)
> + *    * Socket recv_lock (hsk->recv_lock)
> + *    * Other lock
> + *
> + * It may seem surprising that RPC locks are acquired *before* socket locks,
> + * but this is essential for high performance. Homa has been designed so that
> + * many common operations (such as processing input packets) can be performed
> + * while holding only an RPC lock; this allows operations on different RPCs
> + * to proceed in parallel. Only a few operations, such as handing off an
> + * incoming message to a waiting thread, require a socket lock. If socket
> + * locks had to be acquired first, any operation that might eventually need
> + * a socket lock would have to acquire it before the RPC lock, which would
> + * severely restrict concurrency.
> + *
> + * Socket Shutdown:
> + *
> + * It is possible for socket shutdown to begin while operations are underway
> + * that hold RPC locks but not a socket lock. For example, a new RPC
> + * creation might be underway when a socket is shut down. The RPC creation
> + * will eventually acquire hsk->main_lock and add the new RPC to those
> + * for the socket; it would be very bad if this were to happen after
> + * homa_sock_shutdown thinks it has deleted all RPCs for the socket.
> + * In general, any operation that acquires a socket lock must check
> + * hsk->shutdown after acquiring the lock and abort if hsk->shutdown is set.
> + *
> + * Spinlock Implications:
> + *
> + * Homa uses spinlocks exclusively; this is needed because locks typically
> + * need to be acquired at atomic level, such as in SoftIRQ code.
> + *
> + * Operations that can block, such as memory allocation and copying data
> + * to/from user space, are not permitted while holding spinlocks (spinlocks
> + * disable interrupts, so the holder must not block. This results in awkward
> + * code in several places to move restricted operations outside locked
> + * regions. Such code typically looks like this:
> + *   - Acquire a reference on an object such as an RPC, in order to prevent
> + *     the object from being deleted.
> + *   - Release the object's lock.
> + *   - Perform the restricted operation.
> + *   - Re-acquire the lock.
> + *   - Release the reference.
> + * It is possible that the object may have been modified by some other party
> + * while it was unlocked, so additional checks may be needed after reacquiring
> + * the lock. As one example, an RPC may have been terminated, in which case
> + * any operation in progress on that RPC should be aborted after reacquiring
> + * the lock.
> + *
> + * Lists of RPCs:
> + *
> + * There are a few places where Homa needs to process all of the RPCs
> + * associated with a socket, such as the timer. Such code must first lock
> + * the socket (to protect access to the link pointers) then lock
> + * individual RPCs on the list. However, this violates the rules for locking
> + * order. It isn't safe to unlock the socket before locking the individual RPCs,
> + * because RPCs could be deleted and their memory recycled between the unlock
> + * of the socket lock and the lock of the RPC; this could result in corruption.
> + * Homa uses two different approaches to handle this situation:
> + * 1. Use ``homa_protect_rpcs`` to prevent RPC reaping for a socket. RPCs can
> + *    still be terminated, but their memory won't go away until
> + *    homa_unprotect_rpcs is invoked. This allows the socket lock to be
> + *    released before acquiring RPC locks; after acquiring each RPC lock,
> + *    the RPC must be checked to see if it has been terminated; if so, skip it.
> + * 2. Use ``spin_trylock_bh`` to acquire the RPC lock while still holding the
> + *    socket lock. If this fails, then release the socket lock and retry
> + *    both the socket lock and the RPC lock. Of course, the state of both
> + *    socket and RPC could change before the locks are finally acquired.
> + *
> + * Locks and Packet Transmission:
> + *
> + * Homa must not hold locks while transmitting packets (e.g. by calling
> + * ip_queue_xmit or ip6_xmit). This is because homa_qdisc could be invoked
> + * during the transmission process, and it may need to acquire locks under
> + * some conditions (such as an RPC lock). Homa_qdisc is invoked with the
> + * qdisc lock held, so invoking ip*xmit with a lock held can result in
> + * AB-BA deadlocks.
> + */
> +
> +#endif /* _HOMA_IMPL_H */

[Severity: Low]
net: homa: malformed kernel-doc comment on skb_is_ipv6()

Consequence and blast radius: Documentation extraction failure for skb_is_ipv6() and kernel-doc missing-parameter warning once the opening delimiter is fixed, with zero runtime impact. Actor, privilege, and threat-model boundary: Build/documentation tooling only (scripts/kernel-doc / W=1); no security boundary involved. Likelihood and preconditions: Always present in net/homa/homa_impl.h and unchanged through the end of the patch series.

1. The comment above skb_is_ipv6() in net/homa/homa_impl.h:258-260 starts with text on the opening /** line instead of placing /** on its own line.
2. tools/lib/python/kdoc/kdoc_parser.py:31 defines doc_start as ^/\*\*\s*$, so scripts/kernel-doc fails to recognize the block as a kernel-doc comment (unlike all other /** comments in net/homa/homa_impl.h).
3. The comment also omits the @skb: parameter description and Return: section, which will emit a missing-parameter kernel-doc warning once the opening /** line is corrected.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
