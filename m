Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465918;
	b=0yX7pvcH1/qL6M+u3kVtLcELhHxqHInL3z5bA1LT7ZL4KJNwxG6+M7MQBt/lMwgD0Czg
	 DinUvInJUnawtcBfWFl6PNdaGxr6F9h/Yf41lFre847iMd2VbV0vT6sZebBFhLeg+NWyz
	 6m8rjR6r5dCvN5n3sIil5OHdjyWWT2qacviu+kZB+9bhDPr6VTMFSHi6tEalg1fkdlKuc
	 ATQUQs3OfWQpPaQSkPKHV5ussW4E0JIrEn+P+fT2yFnGanApr97uVk+h7W9/u2bFJprE4
	 TxanZeJmnMOerVxA1VZC1Iob6tXD++4SFVY85Imo3nwCXhDEZwAvkHG2useMWPtoOMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465918;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XEeXbyimM3jaSNtqHY7J5eU541t6tdbHXGYl4rakoJ0=;
	b=q1UbXZ7LWAAMY0cm+caddgkGnTFAZZFx0Ei1E3wkksyOx+RA9rw4l8RxXkzgefw8dFlH
	 EBezZ5c6Lqb7+ihn6xL7/iOuNDF8JnK7T8/DiXwKkwUmt1Qv9sDLuBKxNxQhj0k6xUWWR
	 5HScR84f8DJlQ38ngSNvBK30benzA8b/CX40ak3ROvzYDC2bQPxMvZUpYYFT6MUtBDbAt
	 fK5p4NGlRtxZE5iOwpgPApzzb/BuqpK2eZfbN5vte0mTZNXT++NScGWI/sz/2jlcsKuxM
	 SWFCWnaKTIO/GuBWGrFtQoZJlCJMqu8598t3yHzaxRFYlOXoEniw/JM2uU1X3pGSTQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFBI4b3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83F4606A31D;
	Thu, 17 Dec 2026 00:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFBI4b3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8741F01565;
	Thu, 17 Dec 2026 00:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465918;
	bh=XEeXbyimM3jaSNtqHY7J5eU541t6tdbHXGYl4rakoJ0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IFBI4b3j+ke5zK0IOKZCtdh7SK4Q84QC9SFT/phLvr+7sOdi467t9K8X9XXXi7fA7
	 3qmowtPLMENTxiFMyIUNwNmra0Sb6hFosPPWnjN/DjxBlflXM2WvFYfcOY/oRpv/1w
	 rfFjn3ysYGIRNzTW4JLqJTaIUUZXMwA3IEAV54VnMYmHA+epiVkelFBqoj6QL52G95
	 B7Trfe2GQlmWqdfCP5aCCwzNrHrMslgxkFEPrAc5Nl2jOOCb2sZuMsfZ2dlqUXAWlD
	 QhZ9j3M58rwiLFz0vxT7cCtd4Ne9aBmia7MhN7d0xQ6Ti84lygTK6Wrcr4++lZmr7R
	 /X3yiXTWqQ3OQ==
Subject:
 Re: [PATCH net-next v21 05/15] net: homa: create homa_peer.h and homa_peer.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:17 +0000
Message-ID: <179746591732.3147.2903803235750835893@kernel.org>
In-Reply-To: <20261215214635.67984-6-ouster@cs.stanford.edu>
References: <20261215214635.67984-6-ouster@cs.stanford.edu>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 3 =C2=B7 Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Nothing hard-limits the number of homa_route/homa_peer objects,
  and remote, unauthenticated packets can create them at line rate.
- [High] net: homa: use-after-free of homa_net in homa_peer_free_net() vs
  GC
- [Medium] homa_route_key_init() chooses the source address from the
  socket family: for AF_INET it uses the v4-mapped inet_saddr, which=E2=80=A6
- [Medium] homa_route_xmit() gives IPv4 and IPv6 packets different
  skb->mark and skb->priority.
- [Medium] net: homa: unconditional route_ht walk and rcu_barrier() on
  netns exit
- [Low] homa_peer.h and homa_peer.c still carry declarations and kernel-
  doc from earlier versions of the series that the code no longer=E2=80=A6
- [Low] The permanent commit message describes only 'a small amount of
  information for each peer ... plus routing information'.
- [Low] homa_route_xmit()'s kernel-doc says 'Return: 0 for success,
  otherwise a negative errno.' It actually returns the raw result of=E2=80=A6
- [Low] net: homa: homa_route_pick_victims() can insert duplicate victims
- [Low] net: homa: unmarked num_routes updates race with lockless GC
  readers
- [Low] net: homa: homa_route_free() locks peertab even when route->peer
  is NULL

--

net: homa: create homa_peer.h and homa_peer.c

This commit adds homa_peer.c and homa_peer.h. They keep per-peer state
(struct homa_peer) and per-route state (struct homa_route, which holds a
dst_entry, a flowi and pending acks) in rhashtables shared across network
namespaces. A timer-driven garbage collector evicts idle routes once the
route count passes a threshold.

> Homa needs to keep a small amount of information for each peer that
> it has communicated with, including information about the peer itself
> plus routing information to communicate with that peer. These files define
> the peer-specific state and provide functions for storing and accessing it.

[Severity: Low]
This isn't a bug, but should the commit message describe the route cache
design?

The patch adds a route cache (struct homa_route) that is shared across
namespaces. It is keyed on saddr, daddr, hnet, the XFRM policy pointer,
uid, mark, secid and bound_dev_if. A peer can have several routes, each
route holds its own pending acks, and the GC policy (gc_threshold,
net_max, idle_secs_min/max) lets one namespace's route count affect
eviction of other namespaces' routes.

That rationale only appears in the v20/v21 notes below the "---" line,
and those notes are dropped when the patch is applied.

> diff --git a/net/homa/homa_peer.c b/net/homa/homa_peer.c
> new file mode 100644
> index 0000000000000..3cab50e0a4020
> --- /dev/null
> +++ b/net/homa/homa_peer.c
> @@ -0,0 +1,699 @@

[ ... ]

> +struct homa_route *homa_route_get(struct homa_sock *hsk,
> +				  const struct in6_addr *addr)
> +{

[ ... ]

> +	/* No existing entry, so we have to create a new one. Switch from
> +	 * RCU to real locking for this.
> +	 */
> +	rcu_read_unlock();
> +	route =3D homa_route_alloc(hsk, &route_key);
> +	if (IS_ERR(route))
> +		return route;

[Severity: High]
Is there anything that limits how many routes this can create? Each miss
here allocates a homa_route with GFP_ATOMIC, takes a dst reference, may
allocate a homa_peer, and inserts into route_ht. None of these steps
compares peertab->num_routes against a limit.

Later in the series, homa_need_ack_pkt() and homa_xmit_unknown() call
homa_route_get(hsk, &saddr) with the source address of NEED_ACK and
RESEND packets that match no RPC. If the sender_id is client-side, the
socket only needs a bound or default port. Each spoofed source address
then leaves a route in route_ht.

The only reclaim is homa_route_gc(), which runs once per homa_timer tick:

	if (READ_ONCE(peertab->num_routes) < peertab->gc_threshold)
		return;
	...
	num_victims =3D homa_route_pick_victims(peertab, victims,
					      EVICT_BATCH_SIZE);

Each call scans 10 entries and removes at most 5 (roughly 5000 per
second). homa_route_pick_victims() also never evicts a route accessed
within idle_jiffies_min, which is 10 seconds by default.

Could a remote sender using spoofed source addresses at more than a few
thousand packets per second grow route_ht and slab memory without bound
(roughly 0.5-1 KB per route)? The peertab is shared by all namespaces, so
a flood in one namespace would also push other namespaces' routes toward
eviction.

The v9 notes say this implements "limits on the number of active
homa_peer objects", but there doesn't appear to be a hard cap. Should
homa_route_get() refuse to create new routes above some limit?

[ ... ]

> diff --git a/net/homa/homa_peer.h b/net/homa/homa_peer.h
> new file mode 100644
> index 0000000000000..cf3b20f54e5b6
> --- /dev/null
> +++ b/net/homa/homa_peer.h
> @@ -0,0 +1,465 @@

[ ... ]

> +struct homa_peer
> +	*homa_peer_alloc(struct homa_sock *hsk, const struct in6_addr *addr);
> +struct homa_peertab
> +	*homa_peer_alloc_peertab(void);
> +int      homa_peer_dointvec(const struct ctl_table *table, int write,
> +			    void *buffer, size_t *lenp, loff_t *ppos);
> +void     homa_peer_free(struct homa_peer *peer);
> +void     homa_peer_free_net(struct homa_net *hnet);
> +void     homa_peer_free_peertab(struct homa_peertab *peertab);
> +struct homa_peer
> +	*homa_peer_get(struct homa_sock *hsk, const struct in6_addr *addr);
> +void     homa_peer_update_sysctl_deps(struct homa_peertab *peertab);
> +void     homa_peer_set_cutoffs(struct homa_peer *peer, int c0, int c1,
> +			       int c2, int c3, int c4, int c5, int c6, int c7);

[ ... ]

> +void     homa_route_lock_slow(struct homa_route *route);

[Severity: Low]
These prototypes don't appear to have definitions anywhere in the series:

    homa_peer_dointvec()
    homa_peer_set_cutoffs()
    homa_route_lock_slow()

homa_peer_set_cutoffs() takes 8 cutoff values, but struct homa_peer has
no cutoff fields. The v7 notes also say the lock_slow functions were
removed. Can these prototypes be dropped?

Some related comments also look out of date.

struct homa_peertab documents gc_threshold, net_max, idle_secs_min and
idle_secs_max as "Set externally via sysctl". The kernel-doc for
homa_peer_update_sysctl_deps() says it is "invoked anytime a peer sysctl
value is updated". There is no ctl_table in net/homa, though, and the
values are hard-coded in homa_peer_alloc_peertab().

The homa_peer_get() kernel-doc tells callers to "eventually call
homa_peer_release", but that function doesn't exist. The only release
path seems to be homa_peer_unlink(), which takes a route and requires
peertab->lock.

The homa_peer_free() kernel-doc refers to peer->grantable_rpcs, which
isn't a field of struct homa_peer.

[ ... ]

> +/**
> + * homa_route_xmit() - Transmit a packet according to a given route.
> + * @skb:      Packet to transmit.
> + * @hsk:      Socket on which to transmit packet.
> + * @route:    Route to use to transmit packet.
> + * @priority: Priority for packet.
> + * Return:    0 for success, otherwise a negative errno.
> + */

[Severity: Low]
Does the return value match this kernel-doc? __ip_queue_xmit() and
ip6_xmit() pass back the result of ip_local_out() or
NF_HOOK(... dst_output). That result can be a positive NET_XMIT_DROP or
NET_XMIT_CN from the qdisc enqueue.

__homa_xmit_control() and homa_xmit_control() pass this value up and
document the same zero-or-negative-errno contract. All current callers
ignore the return value. Would net_xmit_eval() or a doc update make
sense here?

> +static inline int homa_route_xmit(struct sk_buff *skb, struct homa_sock *h=
sk,
> +				  struct homa_route *route, int priority)
> +{
> +	rcu_read_lock();
> +	dst_hold(rcu_dereference(route->dst));
> +	skb_dst_set(skb, rcu_dereference(route->dst));
> +	rcu_read_unlock();
> +	if (ipv6_addr_v4mapped(&route->peer->addr))
> +		return __ip_queue_xmit(&hsk->inet.sk, skb, &route->flow,
> +				       priority << 5);
> +	return ip6_xmit(&hsk->inet.sk, skb, &route->flow.u.ip6, 0,
> +			NULL, priority << 5, 0);

[Severity: Medium]
Should the IPv6 branch pass the socket's mark and priority? The IPv4
branch ends up in __ip_queue_xmit(), which does:

	skb->priority =3D READ_ONCE(sk->sk_priority);
	skb->mark =3D READ_ONCE(sk->sk_mark);

ip6_xmit() sets skb->priority and skb->mark from its arguments, so both
become 0 here.

The route was looked up with flowi6_mark =3D key->mark (sk_mark). After
LOCAL_OUT, netfilter, tc and ip6_route_me_harder() would therefore see a
different mark than the one used for routing. SO_PRIORITY is also ignored
for IPv6 Homa traffic.

For comparison, inet6_csk_xmit() passes sk->sk_mark and sk->sk_priority
to ip6_xmit().

[ ... ]

> +static inline void homa_route_key_init(struct homa_route_key *key,
> +				       const struct homa_sock *hsk,
> +				       const struct in6_addr *daddr)
> +{
> +	struct flowi_common flowic;
> +
> +	memset(key, 0, sizeof(*key));
> +	if (hsk->sock.sk_family =3D=3D AF_INET)
> +		ipv6_addr_set_v4mapped(hsk->inet.inet_saddr, &key->saddr);
> +	else
> +		key->saddr =3D hsk->inet.pinet6->saddr;
> +	key->daddr =3D *daddr;

[Severity: Medium]
Is saddr chosen consistently with the protocol that ends up being used?
Here saddr comes from the socket family. homa_route_alloc() and
homa_route_xmit() choose IPv4 or IPv6 based on daddr instead:

homa_route_alloc() {
    ...
	if (ipv6_addr_v4mapped(&route->key.daddr)) {
    ...
	} else {
		...
		route->flow.u.ip6.saddr =3D route->key.saddr;
    ...
}

homa_sock_find() matches sockets by port without checking the family, so
an AF_INET Homa socket can receive packets from an IPv6 host.

Suppose a DATA, NEED_ACK or RESEND packet arrives with a native IPv6
source address. homa_route_get() builds a key with saddr ::ffff:0.0.0.0,
because inet_saddr is never set, and homa_route_alloc() takes the IPv6
branch. ip6_dst_lookup_tail() then rejects the flow:

	if (ipv6_addr_v4mapped(&fl6->saddr) &&
	    !(ipv6_addr_v4mapped(&fl6->daddr) || ipv6_addr_any(&fl6->daddr))) {
		err =3D -EAFNOSUPPORT;

Wouldn't each such packet cost a kzalloc and a route lookup and then be
dropped silently? That would mean server RPCs from IPv6 clients to
AF_INET sockets can never complete.

The opposite case, an AF_INET6 socket with a v4-mapped peer, happens to
work. pinet6->saddr is always ::, so ipv6_to_ipv4() returns INADDR_ANY,
even though :: isn't the mapped address ipv6_to_ipv4() expects.

The v20 notes say address info should be preferred over socket info.
Should saddr also follow the family of daddr?

[ ... ]

> @@ -0,0 +1,699 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file provides functions related to homa_peer, homa_route, and
> + * homa_peertab objects.
> + */
> +
> +#include "homa_impl.h"
> +#include "homa_peer.h"
> +#include "homa_rpc.h"
> +
> +#include <linux/xxhash.h>
> +
> +/* Wrapper to allow xxhash to be used as rhashtable hash function. */
> +static u32 xxh32_hash(const void *data, u32 len, u32 seed)
> +{
> +	return xxh32(data, len, seed);
> +}
> +
> +const struct rhashtable_params peer_ht_params =3D {
> +	.key_len     =3D sizeof(struct homa_peer_key),
> +	.key_offset  =3D offsetof(struct homa_peer, ht_key),
> +	.head_offset =3D offsetof(struct homa_peer, ht_linkage),
> +	.nelem_hint =3D 10000,
> +	.hashfn =3D xxh32_hash,
> +	.obj_cmpfn =3D homa_peer_compare
> +};
> +
> +const struct rhashtable_params route_ht_params =3D {
> +	.key_len     =3D sizeof(struct homa_route_key),
> +	.key_offset  =3D offsetof(struct homa_route, key),
> +	.head_offset =3D offsetof(struct homa_route, ht_linkage),
> +	.nelem_hint =3D 10000,
> +	.hashfn =3D xxh32_hash
> +};
> +
> +/**
> + * homa_peer_alloc_peertab() - Allocate and initialize a homa_peertab.
> + *
> + * Return:    A pointer to the new homa_peertab, or ERR_PTR(-errno) if the=
re
> + *            was a problem.
> + */
> +struct homa_peertab *homa_peer_alloc_peertab(void)
> +{
> +	struct homa_peertab *peertab;
> +	int err;
> +
> +	peertab =3D kzalloc_obj(*peertab, GFP_KERNEL);
> +	if (!peertab)
> +		return ERR_PTR(-ENOMEM);
> +
> +	spin_lock_init(&peertab->lock);
> +	err =3D rhashtable_init(&peertab->peer_ht, &peer_ht_params);
> +	if (err)
> +		goto error;
> +	err =3D rhashtable_init(&peertab->route_ht, &route_ht_params);
> +	if (err) {
> +		rhashtable_destroy(&peertab->peer_ht);
> +		goto error;
> +	}
> +	peertab->route_ht_valid =3D true;
> +	rhashtable_walk_enter(&peertab->route_ht, &peertab->route_ht_iter);
> +	peertab->gc_threshold =3D 5000;
> +	peertab->net_max =3D 10000;
> +	peertab->idle_secs_min =3D 10;
> +	peertab->idle_secs_max =3D 120;
> +
> +	homa_peer_update_sysctl_deps(peertab);
> +	return peertab;
> +
> +error:
> +	homa_peer_free_peertab(peertab);
> +	return ERR_PTR(err);
> +}
> +
> +/**
> + * homa_peer_free_net() - Free all of the routes (and hence peers)
> + * associated with a particular network namespace.
> + * @hnet:    Network namespace whose routes should be freed. There must not
> + *           be any active sockets or RPCs for this namespace.
> + */
> +void homa_peer_free_net(struct homa_net *hnet)
> +{
> +	struct homa_peertab *peertab =3D hnet->homa->peertab;
> +	struct rhashtable_iter iter;
> +	struct homa_route *route;
> +
> +	rhashtable_walk_enter(&peertab->route_ht, &iter);
> +	rhashtable_walk_start(&iter);
> +	while (1) {
> +		route =3D rhashtable_walk_next(&iter);
> +		if (!route)
> +			break;
> +		if (IS_ERR(route))
> +			continue;
> +		if (route->key.hnet !=3D hnet)
> +			continue;
> +		homa_route_remove(route, peertab);
> +	}
> +	rhashtable_walk_stop(&iter);
> +	rhashtable_walk_exit(&iter);
> +	WARN(hnet->num_routes !=3D 0, "%s ended up with hnet->num_routes %d",

[Severity: Medium]
net: homa: unconditional route_ht walk and rcu_barrier() on netns exit

Consequence and blast radius: Contained multi-instance teardown performance a=
nd latency degradation on every network namespace exit, turning teardown of N=
 namespaces (for example during container churn) into N serialized full-table=
 linear bucket walks plus N global all-CPU rcu_barrier() stalls (typically te=
ns of milliseconds each), even for namespaces that never opened a Homa socket=
. Actor, privilege, and kernel threat-model boundary: Normal container or net=
work namespace lifecycle operations on any host where Homa is loaded or built=
 in (regular performance/scalability bug, not a security vulnerability). Like=
lihood and preconditions: Deterministically hit on every single netns exit be=
cause homa_net_ops (net/homa/homa_plumbing.c:17-22 in the complete series) re=
gisters a per-namespace .exit =3D homa_net_exit callback (rather than .exit_b=
atch) which calls homa_net_destroy() -> homa_peer_free_net(). Code proof: (1)=
 homa_peer_free_net() (net/homa/homa_peer.c:87-100) unconditionally walks the=
 entire global peertab->route_ht without checking hnet->num_routes =3D=3D 0. =
Because route_ht_params sets nelem_hint =3D 10000 without automatic_shrinking=
, tbl->size is at least roundup_pow_of_two(10000 * 4 / 3) =3D 16384 buckets (=
and permanently larger after any spike), and __rhashtable_walk_find_next() li=
nearly scans every empty bucket and every route belonging to other namespaces=
. (2) Line 107 unconditionally executes rcu_barrier() for every exiting netns=
 solely because homa_route_free() (line 325) and homa_peer_unlink() (net/homa=
/homa_peer.h:423) dereference route->key.hnet->homa->peertab to reach the sin=
gle global peertab. Storing peertab directly in struct homa_route eliminates =
the hnet UAF dependency in homa_route_free() (removing the per-netns rcu_barr=
ier()), and skipping the walk when hnet->num_routes =3D=3D 0 (or batching via=
 .exit_batch) avoids scanning all global buckets for unused namespaces.

[Severity: High]
net: homa: use-after-free of homa_net in homa_peer_free_net() vs GC

Consequence and blast radius: kernel heap write use-after-free (route->key.hn=
et->num_routes-- in homa_route_remove()), kernel heap read/spinlock use-after=
-free (spin_lock_bh(&route->key.hnet->homa->peertab->lock) in homa_route_free=
()), and a spurious WARN(hnet->num_routes !=3D 0), leading to kernel oops/pan=
ic or heap corruption. Actor and threat model: reachable during routine conta=
iner/network-namespace teardown and by unprivileged local users on CONFIG_USE=
R_NS kernels via unshare(CLONE_NEWUSER | CLONE_NEWNET) while creating Homa so=
ckets that push global peertab->num_routes above peertab->gc_threshold (defau=
lt 5000). Likelihood and preconditions: requires racing cleanup_net() against=
 the 1 ms homa_timer thread inside the window between rhashtable_remove_fast(=
) and homa_route_release()/hnet->num_routes-- under spin_lock_bh(&peertab->lo=
ck) (preemptible on PREEMPT_RT or via IRQ/vCPU preemption on virtualized host=
s).

1. struct homa_peertab is shared globally across all network namespaces, so h=
oma_timer_main() -> homa_timer() -> homa_route_gc(homa->peertab) runs concurr=
ently with individual network namespace teardown in cleanup_net() -> homa_net=
_exit() -> homa_net_destroy() -> homa_peer_free_net(hnet).
2. Suppose hnet owns a cached route R with refs =3D=3D 1 and hnet->num_routes=
 =3D=3D 1. On CPU 1, homa_route_gc() selects R and calls homa_route_remove(R,=
 peertab), which takes spin_lock_bh(&peertab->lock) and calls rhashtable_remo=
ve_fast(&peertab->route_ht, &R->ht_linkage, route_ht_params), unlinking R fro=
m route_ht and returning 0.
3. Before CPU 1 executes homa_route_release(R) (line 446, which calls call_rc=
u(&R->rcu_head, homa_route_free)) and R->key.hnet->num_routes-- (line 448), C=
PU 2 enters homa_peer_free_net(hnet). Because R is already unlinked from rout=
e_ht, CPU 2's rhashtable walk skips R and never acquires peertab->lock.
4. CPU 2 hits WARN(hnet->num_routes !=3D 0, ...) at line 101 and calls rcu_ba=
rrier() at line 107. Because rcu_barrier() only waits for already-queued call=
_rcu() callbacks and CPU 1 has not queued R's callback yet, rcu_barrier() can=
 return immediately.
5. homa_peer_free_net(hnet) returns to cleanup_net(), where ops_free_list() (=
net/core/net_namespace.c:216) calls kfree(net_generic(net, *ops->id)), immedi=
ately freeing hnet.
6. CPU 1 then executes homa_route_release(R) (queuing homa_route_free) and R-=
>key.hnet->num_routes-- (write UAF on freed hnet), and later homa_route_free(=
) dereferences R->key.hnet->homa->peertab->lock (read UAF / crash).
7. budget: acquires=3D[route_ht table ref in homa_route_get; rcu_read_lock in=
 homa_route_gc], releases=3D[rhashtable_remove_fast unlinks R in homa_route_r=
emove before call_rcu; homa_peer_free_net calls rcu_barrier without acquiring=
 peertab->lock; ops_free_list calls kfree(hnet)], refs_live_at_free=3D0 on hn=
et, free_reachable_without_pin=3Dyes (homa_route_remove writes hnet->num_rout=
es-- and homa_route_free reads hnet->homa->peertab->lock after kfree(hnet)); =
logical_free=3Dstorage-free, use=3Dwrite.
8. Acquiring and releasing peertab->lock in homa_peer_free_net() after the rh=
ashtable walk (before checking hnet->num_routes and calling rcu_barrier()) se=
rializes with any in-flight homa_route_remove() so hnet->num_routes-- and cal=
l_rcu() complete before rcu_barrier() runs; updating route->key.hnet->num_rou=
tes before homa_route_release(route) also avoids accessing route after droppi=
ng its table reference.

> +	     __func__, hnet->num_routes);
> +
> +	/* homa_route_free uses hnet, which will be freed as soon as we
> +	 * return, so wait for the callbacks queued above.
> +	 */
> +	rcu_barrier();
> +}
> +
> +/**
> + * homa_route_delete_fn() - This function is invoked for each entry in
> + * the route_ht hash table by the rhashtable code when the table is being
> + * deleted. It frees its argument.
> + * @object:     homa_route to free.
> + * @arg:        The homa_peertab containing the route.
> + */
> +void homa_route_delete_fn(void *object, void *arg)
> +{
> +	struct homa_peertab *peertab =3D arg;
> +	struct homa_route *route =3D object;
> +
> +	/* Must unlink from the peer here (peertab is going away so
> +	 * it won't be safe to do it later, if the reference count doesn't
> +	 * drop to zero here).
> +	 */
> +	spin_lock_bh(&peertab->lock);
> +	homa_peer_unlink(route);
> +	spin_unlock_bh(&peertab->lock);
> +	homa_route_release(route);
> +}
> +
> +/**
> + * homa_peer_free_peertab() - Destructor for homa_peertabs.
> + * @peertab:  The table to destroy. Caller must ensure that it will never
> + *            be accessed again.
> + */
> +void homa_peer_free_peertab(struct homa_peertab *peertab)
> +{
> +	if (peertab->route_ht_valid) {
> +		rhashtable_walk_exit(&peertab->route_ht_iter);
> +		rhashtable_free_and_destroy(&peertab->route_ht,
> +					    homa_route_delete_fn,
> +					    peertab);
> +		rcu_barrier();
> +		rhashtable_destroy(&peertab->peer_ht);
> +		peertab->route_ht_valid =3D false;
> +	}
> +	kfree(peertab);
> +}
> +
> +/**
> + * homa_peer_alloc() - Allocate and initialize a new homa_peer object.
> + * @hsk:        Socket for which the peer will be used.
> + * @addr:       Address of the desired host: IPv4 addresses are represented
> + *              as IPv4-mapped IPv6 addresses.
> + * Return:      The peer associated with @addr, or a negative errno if an
> + *              error occurred. On a successful return the reference count
> + *              will be incremented for the returned peer. Sets hsk->error=
_msg
> + *              on errors.
> + */
> +struct homa_peer *homa_peer_alloc(struct homa_sock *hsk,
> +				  const struct in6_addr *addr)
> +{
> +	struct homa_peer *peer;
> +
> +	peer =3D homa_sock_kzalloc(hsk, sizeof(*peer));
> +	if (!peer) {
> +		homa_sock_set_msg(hsk, "couldn't allocate memory for homa_peer");
> +		return (struct homa_peer *)ERR_PTR(-ENOMEM);
> +	}
> +	peer->ht_key.addr =3D *addr;
> +	peer->ht_key.hnet =3D hsk->hnet;
> +	refcount_set(&peer->refs, 1);
> +
> +	return peer;
> +}
> +
> +/**
> + * homa_peer_free() - Release any resources in a peer and free the homa_pe=
er
> + * struct.
> + * @peer:   Peer to free. The @refs field must be zero (this also implies
> + *          for example, that the peer is not on any lists and
> + *          peer->grantable_rpcs is empty).
> + */
> +void homa_peer_free(struct homa_peer *peer)
> +{
> +	kfree(peer);
> +}
> +
> +/**
> + * homa_peer_get() - Returns the peer associated with a given host; creates
> + * a new homa_peer if one doesn't already exist.
> + * @hsk:        Socket where the peer will be used.
> + * @addr:       Address of the desired host: IPv4 addresses are represented
> + *              as IPv4-mapped IPv6 addresses.
> + *
> + * Return:      The peer associated with @addr, or a negative errno if an
> + *              error occurred. On a successful return the reference count
> + *              will be incremented for the returned peer. The caller must
> + *              eventually call homa_peer_release to release the reference.
> + */
> +struct homa_peer *homa_peer_get(struct homa_sock *hsk,
> +				const struct in6_addr *addr)
> +	__must_hold(hsk->homa->peertab->lock)
> +{
> +	struct homa_peertab *peertab =3D hsk->homa->peertab;
> +	struct homa_peer_key key;
> +	struct homa_peer *peer;
> +	int status;
> +
> +	key.addr =3D *addr;
> +	key.hnet =3D hsk->hnet;
> +
> +	/* Fast path: use existing entry if it exists. */
> +	peer =3D rhashtable_lookup_fast(&peertab->peer_ht, &key, peer_ht_params);
> +	if (peer) {
> +		refcount_inc(&peer->refs);
> +		return peer;
> +	}
> +
> +	/* No existing entry, so we have to create a new one. */
> +	peer =3D homa_peer_alloc(hsk, addr);
> +	if (IS_ERR(peer))
> +		return peer;
> +	status =3D rhashtable_lookup_insert_fast(&peertab->peer_ht,
> +					       &peer->ht_linkage,
> +					       peer_ht_params);
> +	if (status !=3D 0) {
> +		homa_sock_set_msg(hsk, "unexpected error return from rhashtable_lookup_i=
nsert_fast");
> +		homa_peer_free(peer);
> +		return ERR_PTR(status);
> +	}
> +	return peer;
> +}
> +
> +/**
> + * homa_route_alloc() - Allocate and initialize a new homa_route.
> + * @hsk:       Socket for which the homa_route will be used.
> + * @key:       Key that will be used for this entry in peertab->route_ht.
> + *             Contains the destination address and other information need=
ed
> + *             to create a flowi and a dst_entry.
> + * Return:     A new homa_route corresponding to @hsk and @key, or a
> + *             negative errno if an error occurred. Sets hsk->error_msg on
> + *             errors. On success, all fields have been initialized except
> + *             @peer; the route has not been inserted in route_ht and its
> + *             reference count will be one.
> + */
> +struct homa_route *homa_route_alloc(struct homa_sock *hsk,
> +				    const struct homa_route_key *key)
> +{
> +	struct homa_route *route;
> +	struct dst_entry *dst;
> +	int err;
> +
> +	route =3D homa_sock_kzalloc(hsk, sizeof(*route));
> +	if (!route) {
> +		homa_sock_set_msg(hsk, "couldn't allocate memory for homa_route");
> +		return ERR_PTR(-ENOMEM);
> +	}
> +	spin_lock_init(&route->lock);
> +	refcount_set(&route->refs, 1);
> +	route->access_jiffies =3D jiffies;
> +	route->key =3D *key;
> +
> +	/* Find a dst_entry to use for this route. */
> +	if (ipv6_addr_v4mapped(&route->key.daddr)) {
> +		struct rtable *rt;
> +
> +		flowi4_init_output(&route->flow.u.ip4, key->bound_dev_if,
> +				   key->mark, 0, RT_SCOPE_UNIVERSE,
> +				   IPPROTO_HOMA, 0,
> +				   ipv6_to_ipv4(route->key.daddr),
> +				   ipv6_to_ipv4(route->key.saddr), 0, 0,
> +				   key->uid);
> +		route->flow.u.ip4.flowi4_secid =3D key->secid;
> +		rt =3D ip_route_output_flow(sock_net(&hsk->sock),
> +					  &route->flow.u.ip4, &hsk->sock);
> +		if (IS_ERR(rt)) {
> +			err =3D PTR_ERR(rt);
> +			goto error;
> +		}
> +		rcu_assign_pointer(route->dst, &rt->dst);
> +	} else {
> +		/* This code is derived from code in tcp_v6_connect. */
> +		route->flow.u.ip6.flowi6_proto =3D IPPROTO_HOMA;
> +		route->flow.u.ip6.daddr =3D route->key.daddr;
> +		route->flow.u.ip6.saddr =3D route->key.saddr;
> +		route->flow.u.ip6.flowlabel =3D ip6_make_flowinfo(0, 0);
> +		route->flow.u.ip6.flowi6_oif =3D key->bound_dev_if;
> +		route->flow.u.ip6.flowi6_mark =3D key->mark;
> +		route->flow.u.ip6.fl6_dport =3D 0;
> +		route->flow.u.ip6.fl6_sport =3D 0;
> +		route->flow.u.ip6.flowi6_uid =3D key->uid;
> +		route->flow.u.ip6.flowi6_secid =3D key->secid;
> +		dst =3D ip6_dst_lookup_flow(sock_net(&hsk->sock), &hsk->sock,
> +					  &route->flow.u.ip6, NULL);
> +		if (IS_ERR(dst)) {
> +			err =3D PTR_ERR(dst);
> +			goto error;
> +		}
> +		rcu_assign_pointer(route->dst, dst);
> +		route->dst_cookie =3D rt6_get_cookie(dst_rt6_info(dst));
> +	}
> +	return route;
> +error:
> +	homa_sock_set_msg(hsk, "couldn't find route for peer");
> +	kfree(route);
> +	return ERR_PTR(err);
> +}
> +
> +/**
> + * homa_route_free() - Release any resources in a homa_route and
> + * free the object's memory. May be invoked either as an RCU callback
> + * or directly (if invoked directly, caller must ensure exclusive
> + * access to the object, e.g. it was never actually published in
> + * route_ht).
> + * @head:     @rcu_head field  in the route to free.
> + */
> +void homa_route_free(struct rcu_head *head)
> +{
> +	struct homa_route *route;
> +
> +	route =3D container_of(head, struct homa_route, rcu_head);
> +	dst_release(rcu_dereference_protected(route->dst, 1));
> +	spin_lock_bh(&route->key.hnet->homa->peertab->lock);

[Severity: Low]
net: homa: homa_route_free() locks peertab even when route->peer is NULL

Consequence and blast radius: breaks homa_route_delete_fn()'s explicit teardo=
wn handling for routes whose reference count does not reach zero during homa_=
peer_free_peertab(), causing a use-after-free on freed peertab/hnet (or NULL =
pointer dereference on homa->peertab after homa_destroy()) when homa_route_fr=
ee() eventually runs, and exposing any surviving route holder that calls homa=
_route_xmit() or homa_route_validate() to a NULL pointer dereference on route=
->peer->addr; also causes an unnecessary peertab->lock acquire/release on the=
 homa_peer_get() error path in homa_route_get(). Actor and threat model: modu=
le unload / unit-test teardown path only (privileged unload; no security boun=
dary crossed). Likelihood and preconditions: in normal module unload (homa_un=
load()), sockets, protocol handlers, timer_kthread, and pernet namespaces are=
 quiesced before homa_destroy() -> homa_peer_free_peertab(), so this crash pa=
th is only reachable if a route reference outlives homa_peer_free_peertab() (=
the exact edge case homa_route_delete_fn() explicitly tries to handle).

1. In homa_route_delete_fn() (net/homa/homa_peer.c:122-129), the code explici=
tly unlinks route->peer (setting route->peer =3D NULL under peertab->lock) be=
fore calling homa_route_release(route), specifically noting that peertab is g=
oing away so unlinking later would not be safe if the route's reference count=
 does not drop to zero here.
2. However, when that remaining reference is later dropped after homa_peer_fr=
ee_peertab() has freed peertab (and homa_destroy() has set homa->peertab =3D =
NULL), homa_route_release() queues homa_route_free().
3. homa_route_free() (net/homa/homa_peer.c:325-327) unconditionally executes =
spin_lock_bh(&route->key.hnet->homa->peertab->lock) before calling homa_peer_=
unlink(route), where the if (!route->peer) return guard resides. Dereferencin=
g route->key.hnet->homa->peertab->lock after peertab (and potentially hnet) h=
as been freed causes a UAF or NULL dereference.
4. In addition, clearing route->peer =3D NULL while refs > 0 means any remain=
ing holder calling homa_route_xmit() (net/homa/homa_peer.h:398) or homa_route=
_validate() (net/homa/homa_peer.c:478) would dereference route->peer->addr an=
d crash even though the destination address is stored directly in route->key.=
daddr.
5. Guarding the peertab->lock acquisition in homa_route_free() with if (route=
->peer) avoids touching peertab when route->peer is already NULL (both after =
homa_route_delete_fn() and on the homa_peer_get() error path in homa_route_ge=
t()).

> +	homa_peer_unlink(route);
> +	spin_unlock_bh(&route->key.hnet->homa->peertab->lock);
> +	kfree(route);
> +}
> +
> +/**
> + * homa_route_get() - Returns a homa_route object that can be
> + * used to communicate with a given host over a given socket. Indirectly
> + * provides access to a homa_peer object for @addr.
> + * @hsk:        Socket where the peer will be used.
> + * @addr:       Address of the desired host: IPv4 addresses are represented
> + *              as IPv4-mapped IPv6 addresses.
> + *
> + * Return:      The homa_route associated with @addr, or a negative
> + *              errno if an error occurred. On a successful return the
> + *              reference count will be incremented for the returned objec=
t.
> + *              The caller must eventually call homa_route_release to
> + *              release the reference.
> + */
> +struct homa_route *homa_route_get(struct homa_sock *hsk,
> +				  const struct in6_addr *addr)
> +{
> +	struct homa_peertab *peertab =3D hsk->homa->peertab;
> +	struct homa_route *route, *other;
> +	struct homa_route_key route_key;
> +	struct homa_peer *peer;
> +
> +	/* See if we already have a suitable route cached. */
> +	rcu_read_lock();
> +	homa_route_key_init(&route_key, hsk, addr);
> +	route =3D rhashtable_lookup(&peertab->route_ht, &route_key,
> +				  route_ht_params);
> +
> +	/* Note: if the refcount is zero below we don't have to remove
> +	 * the entry from the table: the fact that the reference count
> +	 * is zero means the entry has already been removed from the
> +	 * table.
> +	 */
> +	if (route && refcount_inc_not_zero(&route->refs)) {
> +		/* Make sure the route is still valid. */
> +		if (dst_check(rcu_dereference_protected(route->dst, 1),
> +			      route->dst_cookie)) {
> +			/* jiffies advances every few ms; an unconditional
> +			 * store here dirties the line ~1M times/s under load
> +			 * for no extra freshness.
> +			 */
> +			if (READ_ONCE(route->access_jiffies) !=3D jiffies)
> +				WRITE_ONCE(route->access_jiffies, jiffies);
> +			rcu_read_unlock();
> +			return route;
> +		}
> +
> +		/* Drop the reference we just acquired above, then remove
> +		 * the entry from the table.
> +		 */
> +		homa_route_release(route);
> +		homa_route_remove(route, peertab);
> +	}
> +
> +	/* No existing entry, so we have to create a new one. Switch from
> +	 * RCU to real locking for this.
> +	 */
> +	rcu_read_unlock();
> +	route =3D homa_route_alloc(hsk, &route_key);
> +	if (IS_ERR(route))
> +		return route;
> +
> +	spin_lock_bh(&peertab->lock);
> +	peer =3D homa_peer_get(hsk, addr);
> +	if (IS_ERR(peer)) {
> +		spin_unlock_bh(&peertab->lock);
> +		homa_route_free(&route->rcu_head);
> +		route =3D ERR_PTR(PTR_ERR(peer));
> +		return route;
> +	}
> +	route->peer =3D peer;
> +
> +	/* Insert the new entry in the flow table. It's possible that
> +	 * someone else already created the entry concurrently.
> +	 */
> +	other =3D rhashtable_lookup_get_insert_fast(&peertab->route_ht,
> +						  &route->ht_linkage,
> +						  route_ht_params);
> +	if (IS_ERR(other)) {
> +		/* Couldn't insert; return the error info. */
> +		homa_sock_set_msg(hsk, "rhashtable_lookup_get_insert_key failed in homa_=
route_get");
> +		spin_unlock_bh(&peertab->lock);
> +		homa_route_free(&route->rcu_head);
> +		route =3D other;
> +	} else if (other) {
> +		/* Someone else already created the desired object; use that
> +		 * one instead of ours.
> +		 */
> +		refcount_inc(&other->refs);
> +		spin_unlock_bh(&peertab->lock);
> +		homa_route_free(&route->rcu_head);
> +		route =3D other;
> +		WRITE_ONCE(route->access_jiffies, jiffies);
> +	} else {
> +		/* The new object was inserted in the hash table. */
> +		refcount_inc(&route->refs);
> +		peertab->num_routes++;

[Severity: Low]
net: homa: unmarked num_routes updates race with lockless GC readers

Consequence and blast radius: KCSAN data races and potential compiler load/st=
ore tearing on peertab->num_routes and hnet->num_routes, with negligible func=
tional impact on standard builds (only heuristic GC threshold checks and a te=
ardown WARN). Actor and threat model: internal counter synchronization / debu=
g Kconfig (KCSAN) issue, no security boundary crossed. Likelihood and precond=
itions: occurs during normal operation whenever homa_route_get() or homa_rout=
e_remove() updates num_routes concurrently with the 1 ms homa_timer -> homa_r=
oute_gc() thread.

1. Both net/homa/homa_peer.h:48 and net/homa/homa_impl.h:238 document that pe=
ertab->num_routes and hnet->num_routes are modified only under peertab->lock =
and may be read locklessly via READ_ONCE().
2. However, homa_route_get() (lines 427-428) and homa_route_remove() (lines 4=
47-448) perform plain peertab->num_routes++/-- and hnet->num_routes++/-- with=
out WRITE_ONCE(), racing with lockless READ_ONCE() reads in homa_route_gc() (=
line 501), homa_route_pick_victims() (line 569), and homa_route_prefer_evict(=
) (lines 610, 611, 617) =E2=80=94 unlike route->num_acks in the same file, wh=
ich properly uses WRITE_ONCE(). In addition, homa_peer_free_net() (lines 101-=
102) performs an unmarked unlocked read of hnet->num_routes.
3. Note on sysctl fields: in the current 15-patch series (verified at series =
end commit 30d783bb3058), no sysctl table is registered yet and homa_peer_upd=
ate_sysctl_deps() is only called during homa_peer_alloc_peertab() before publ=
ication, so the sysctl fields (gc_threshold, net_max, idle_jiffies_min, idle_=
jiffies_max) do not currently race at runtime. However, once sysctl handlers =
call homa_peer_update_sysctl_deps() at runtime, in-place clamping and plain s=
tores there (lines 692-698) plus repeated plain loads of peertab->net_max in =
homa_route_prefer_evict() (lines 610, 611, 617) will also need WRITE_ONCE()/R=
EAD_ONCE() and single-snapshot reads to avoid KCSAN races, transient negative=
 values, and inconsistent comparator results.

> +		route_key.hnet->num_routes++;
> +		spin_unlock_bh(&peertab->lock);
> +	}
> +	return route;
> +}
> +
> +/**
> + * homa_route_remove() - Remove a route entry from its hash table.
> + * @route:     Route to remove (if for some reason this route is no longer
> + *             in @peertab than this function does nothing).
> + * @peertab:   Contains the table from which to remove route. Must not
> + *             be locked by caller.
> + */
> +void homa_route_remove(struct homa_route *route, struct homa_peertab *peer=
tab)
> +{
> +	spin_lock_bh(&peertab->lock);
> +	if (rhashtable_remove_fast(&peertab->route_ht, &route->ht_linkage,
> +				   route_ht_params) =3D=3D 0) {
> +		homa_route_release(route);
> +		peertab->num_routes--;
> +		route->key.hnet->num_routes--;
> +	}
> +	spin_unlock_bh(&peertab->lock);
> +}
> +
> +/**
> + * homa_route_validate() - Check to be sure that the information in the
> + * route for an RPC is still valid; if not, try to allocate a new route
> + * for the RPC.
> + * @rpc:    RPC whose routing information should be checked.
> + * Return:  Zero for success, or a negative errno if the route was invalid
> + *          and no new route could be created.
> + */
> +int homa_route_validate(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_route *route, *old;
> +	struct dst_entry *dst;
> +
> +	old =3D rpc->route;
> +	rcu_read_lock();
> +	dst =3D rcu_dereference_protected(old->dst, 1);
> +	rcu_read_unlock();
> +	if (!dst_check(dst, rpc->route->dst_cookie)) {
> +		struct homa_peertab *peertab =3D rpc->hsk->homa->peertab;
> +
> +		/* Existing route is no longer valid; remove it from
> +		 * the hash table and try to create a new one.
> +		 */
> +		homa_route_remove(old, peertab);
> +		route =3D homa_route_get(rpc->hsk, &rpc->route->peer->addr);
> +		if (IS_ERR(route))
> +			return PTR_ERR(route);
> +		old =3D xchg(&rpc->route, route);
> +		homa_route_release(old);
> +	}
> +	return 0;
> +}
> +
> +/**
> + * homa_route_gc() - This function is invoked by Homa at regular intervals;
> + * its job is to ensure that the number of routes stays within limits. If
> + * the number grows too large, it selectively deletes routes (and peers)
> + * to get back under the limit.
> + * @peertab:   Structure to garbage-collect.
> + */
> +void homa_route_gc(struct homa_peertab *peertab)
> +{
> +#define EVICT_BATCH_SIZE 5
> +	struct homa_route *victims[EVICT_BATCH_SIZE];
> +	int num_victims;
> +	int i;
> +
> +	if (READ_ONCE(peertab->num_routes) < peertab->gc_threshold)
> +		return;
> +
> +	/* Keeps victims from being freed before they are removed (the
> +	 * walk's RCU read lock ends in homa_route_pick_victims).
> +	 */
> +	rcu_read_lock();
> +	num_victims =3D homa_route_pick_victims(peertab, victims,
> +					      EVICT_BATCH_SIZE);
> +	for (i =3D 0; i < num_victims; i++)
> +		homa_route_remove(victims[i], peertab);
> +	rcu_read_unlock();
> +}
> +
> +/**
> + * homa_route_pick_victims() - Select a few routes that can be freed.
> + * @peertab:      Choose routes that are stored here.
> + * @victims:      Return addresses of victims here.
> + * @max_victims:  Limit on how many victims to choose (and size of @victims
> + *                array).
> + * Return:        The number of routes stored in @victims; may be zero.
> + */
> +int homa_route_pick_victims(struct homa_peertab *peertab,
> +			    struct homa_route *victims[], int max_victims)
> +{
> +	unsigned long access_jiffies;
> +	struct homa_route *route;
> +	int num_victims =3D 0;
> +	int to_scan;
> +	int i;
> +
> +	/* Scan 2 routes for every potential victim and keep the "best"
> +	 * routes for removal.
> +	 */
> +	rhashtable_walk_start(&peertab->route_ht_iter);
> +	for (to_scan =3D 2 * max_victims; to_scan > 0; to_scan--) {
> +		route =3D rhashtable_walk_next(&peertab->route_ht_iter);
> +		if (!route) {
> +			/* Reached the end of the table; restart at
> +			 * the beginning.
> +			 */
> +			rhashtable_walk_stop(&peertab->route_ht_iter);
> +			rhashtable_walk_exit(&peertab->route_ht_iter);
> +			rhashtable_walk_enter(&peertab->route_ht,
> +					      &peertab->route_ht_iter);
> +			rhashtable_walk_start(&peertab->route_ht_iter);
> +			route =3D rhashtable_walk_next(&peertab->route_ht_iter);
> +			if (!route)
> +				break;
> +		}
> +		if (IS_ERR(route)) {
> +			/* rhashtable decided to restart the search at the
> +			 * beginning.
> +			 */
> +			route =3D rhashtable_walk_next(&peertab->route_ht_iter);
> +			if (!route || IS_ERR(route))
> +				break;
> +		}
> +
> +		/* Has this route been idle long enough to be candidate for
> +		 * eviction?
> +		 */
> +		access_jiffies =3D READ_ONCE(route->access_jiffies);
> +		if (time_before(jiffies, access_jiffies +
> +				peertab->idle_jiffies_min))
> +			continue;
> +		if (time_before(jiffies, access_jiffies +
> +				peertab->idle_jiffies_max) &&
> +		    READ_ONCE(route->key.hnet->num_routes) <=3D peertab->net_max)
> +			continue;
> +
> +		/* Sort the candidate into the existing list of victims. */
> +		for (i =3D 0; i < num_victims; i++) {
> +			if (route =3D=3D victims[i]) {
> +				/* This can happen if there aren't very many
> +				 * routes and we wrapped around in the hash
> +				 * table.
> +				 */
> +				route =3D NULL;
> +				break;
> +			}
> +			if (homa_route_prefer_evict(peertab, route, victims[i]))
> +				swap(route, victims[i]);
> +		}
> +
> +		if (num_victims < max_victims && route) {
> +			victims[num_victims] =3D route;
> +			num_victims++;
> +		}
> +	}
> +	rhashtable_walk_stop(&peertab->route_ht_iter);
> +	return num_victims;
> +}
> +
> +/**
> + * homa_route_prefer_evict() - Given two routes, determine which one is
> + * a better candidate for eviction.
> + * @peertab:    Overall information used to manage routes.
> + * @route1:     First route.
> + * @route2:     Second route.
> + * Return:      True if @route1 is a better candidate for eviction than @r=
oute2.
> + */
> +int homa_route_prefer_evict(struct homa_peertab *peertab,
> +			    struct homa_route *route1,
> +			    struct homa_route *route2)
> +{
> +	/* Prefer a route whose homa_net is over its limit; if both are either
> +	 * over or under, then prefer the route with the longest idle time.
> +	 */
> +	if (READ_ONCE(route1->key.hnet->num_routes) > peertab->net_max) {
> +		if (READ_ONCE(route2->key.hnet->num_routes) <=3D peertab->net_max)
> +			return true;
> +		else
> +			return time_before(READ_ONCE(route1->access_jiffies),
> +					   READ_ONCE(route2->access_jiffies));
> +	}
> +	if (READ_ONCE(route2->key.hnet->num_routes) > peertab->net_max)
> +		return false;
> +	else
> +		return time_before(READ_ONCE(route1->access_jiffies),
> +				   READ_ONCE(route2->access_jiffies));
> +}
> +
> +/**
> + * homa_route_add_ack() - Add a given RPC to the list of unacked
> + * RPCs for its route. Once this method has been invoked, it's safe
> + * to delete the RPC, since it will eventually be acked to the server.
> + * @rpc:    Client RPC that has now completed. Must be locked by caller.
> + */
> +void homa_route_add_ack(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_route *route =3D rpc->route;
> +	struct homa_ack_hdr ack;
> +
> +	homa_route_lock(route);
> +	if (route->num_acks < HOMA_MAX_ACKS_PER_PKT) {
> +		route->acks[route->num_acks].client_id =3D cpu_to_be64(rpc->id);
> +		route->acks[route->num_acks].server_port =3D htons(rpc->dport);
> +		WRITE_ONCE(route->num_acks, route->num_acks + 1);
> +		homa_route_unlock(route);
> +		return;
> +	}
> +
> +	/* The route has filled up; send an ACK message to empty it. The
> +	 * RPC in the message header will also be considered ACKed.
> +	 */
> +	memcpy(ack.acks, route->acks, sizeof(route->acks));
> +	ack.num_acks =3D htons(route->num_acks);
> +	WRITE_ONCE(route->num_acks, 0);
> +	homa_route_unlock(route);
> +	homa_xmit_control(ACK, &ack, sizeof(ack), rpc);
> +}
> +
> +/**
> + * homa_route_get_acks() - Copy acks out of a route, and remove them from =
the
> + * route.
> + * @route:   Route to check for possible unacked RPCs.
> + * @count:   Maximum number of acks to return.
> + * @dst:     The acks are copied to this location.
> + *
> + * Return:   The number of acks extracted from the route (<=3D count).
> + */
> +int homa_route_get_acks(struct homa_route *route, int count,
> +			struct homa_ack *dst)
> +{
> +	/* Don't waste time acquiring the lock if there are no ids available. */
> +	if (READ_ONCE(route->num_acks) =3D=3D 0)
> +		return 0;
> +
> +	homa_route_lock(route);
> +
> +	if (count > route->num_acks)
> +		count =3D route->num_acks;
> +	memcpy(dst, &route->acks[route->num_acks - count],
> +	       count * sizeof(route->acks[0]));
> +	WRITE_ONCE(route->num_acks, route->num_acks - count);
> +
> +	homa_route_unlock(route);
> +	return count;
> +}
> +
> +/**
> + * homa_peer_update_sysctl_deps() - Update any peertab fields that depend
> + * on values set by sysctl. This function is invoked anytime a peer sysctl
> + * value is updated.
> + * @peertab:   Struct to update.
> + */
> +void homa_peer_update_sysctl_deps(struct homa_peertab *peertab)
> +{
> +	/* Clamp values to appropriate ranges to avoid errors. */
> +	peertab->gc_threshold =3D max(peertab->gc_threshold, 0);
> +	peertab->net_max =3D max(peertab->net_max, 0);
> +	peertab->idle_secs_min =3D clamp(peertab->idle_secs_min, 0, INT_MAX / HZ);
> +	peertab->idle_secs_max =3D clamp(peertab->idle_secs_max, 0, INT_MAX / HZ);
> +
> +	peertab->idle_jiffies_min =3D peertab->idle_secs_min * HZ;
> +	peertab->idle_jiffies_max =3D peertab->idle_secs_max * HZ;
> +}

[Severity: Low]
net: homa: homa_route_pick_victims() can insert duplicate victims

Consequence and blast radius: minor algorithmic logic defect in GC victim sel=
ection that can place duplicate homa_route pointers in victims[], wasting a v=
ictim slot / displacing a distinct candidate for one GC batch and invoking a =
redundant no-op homa_route_remove() call (no crash, UAF, or misaccounting bec=
ause homa_route_gc() holds rcu_read_lock() across all removals and rhashtable=
_remove_fast() returns -ENOENT on the second removal). Actor and threat model=
: internal GC timer path only, no security boundary crossed. Likelihood and p=
reconditions: occurs when the rhashtable walk wraps around or restarts after =
a resize and a concurrent lookup or removal changes homa_route_prefer_evict()=
 ordering between two already-selected victims.

1. In homa_route_pick_victims() (net/homa/homa_peer.c:573-589), the duplicate=
 check (if (route =3D=3D victims[i])) is interleaved inside the same loop tha=
t performs insertion-sort swaps via homa_route_prefer_evict().
2. homa_route_prefer_evict() reads route->access_jiffies and route->key.hnet-=
>num_routes locklessly with READ_ONCE(), and both fields are concurrently upd=
ated on other CPUs by homa_route_get() and homa_route_remove().
3. Suppose victims[] holds [A, B] (num_victims =3D=3D 2), where A was initial=
ly preferred over B, and another CPU updates A->access_jiffies =3D jiffies (o=
r changes hnet->num_routes across peertab->net_max) so B is now preferred ove=
r A.
4. If the rhashtable walk wraps around (lines 538-550) or restarts after a re=
size (lines 551-558) and yields route =3D B again: at i =3D 0, route (B) !=3D=
 victims[0] (A), homa_route_prefer_evict(peertab, B, A) returns true, and swa=
p(route, victims[0]) sets victims[0] =3D B and route =3D A. At i =3D 1, route=
 (A) !=3D victims[1] (B), so the duplicate check misses B completely and homa=
_route_prefer_evict(peertab, A, B) returns false.
5. After the loop, route is still non-NULL (A), so lines 586-589 append A to =
victims[2], producing victims[] =3D [B, B, A] (or displacing a distinct tail =
victim if num_victims =3D=3D max_victims).
6. Checking whether route already exists in victims[0..num_victims-1] in a se=
parate pass before the swap loop prevents duplicates unconditionally.

--=20
Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset/=
20261215214635.67984-1-ouster%40cs.stanford.edu
