Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465925;
	b=OSwBs9ser0oyIimrcZggoQkxoVawSxqoATGE/zaLKeG39vItC+MQQEYTqO8tvGmvJNbg
	 5yed9mRC6062J7ShGKYb9NyRFqjiRQAsBsvMEtI5XzSEImASPK0JVuCb+VzcBbaI38D7d
	 G1ebRVNFdqiRIgJbKQBg2KxXkKt/UHHWb+DA0RQ/5LYYs0xfjMxFUmMGQ5K037RIXJY2D
	 ihWaiAjwp/KfOHeVQOU4aJbEvJQiM3xb138KvWBgVGXGT6/I8qOgDMxyQN62s4/BW6Ns8
	 KWHOoWuhRawVcgeepV7kV92ahuANplKCzHKLO5IgExt+bdGeOOl2mySGjoDCVo9zrjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465925;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c519+i/C8o8iocFzO8rDikPQM+35MBqF6/81eRXdofA=;
	b=EQv5+K5KNi+1kyOCvFIueW1PCu1rHr+4R/5CIwml76u7KhA2nA3vix3WblMwo/x59fXT
	 ecDuRk1L38dvdPyGn1vTAzw3OeTYXbEncDbuFolkQmNslsl3XA10X4teAAEOSe41r16HU
	 FzUr2doJz6+aQzq6w6KjA4z6EOtoQQT+R+xY9B7MIX1kIjEnvYZIU8g8WPxTNKb9UdtE0
	 Y0quCIrI4DKsWWhUew2P2r/CpJcAe1jIT7wUglBY8vVFewp26GidGGXSmStu0bT2CfsdJ
	 IhT5Q7FfJSKvvvRjzbaEhCPwM0HBT6hEPr52pYIQ5DYSTxA+yGPvkSCpqUm8s8CdBCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifJMe744;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC3C606A334;
	Thu, 17 Dec 2026 00:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifJMe744
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCAE21F00936;
	Thu, 17 Dec 2026 00:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465925;
	bh=c519+i/C8o8iocFzO8rDikPQM+35MBqF6/81eRXdofA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ifJMe744Tauhi6+9O5RgaTLuj1FfZ4GPxD0CR3eJt92tjzrfWVNv/G/UkMhz+AYC6
	 BS0hQl80WEqKm9XDcDvgWZ1BJh/XygASGwo4OODIem1cQ+qzN5VrME/291RneP1c+w
	 EOAwBQR15jBrfpRCX1ThqugeKvJN8P84RQ5ZSwdSuBn6peMcyZ07oxlYbQuYBAWlPd
	 aim4DC6E8UVsQYJciSsHz7mGFFRhIzf98rcBzOzDINHY29m70I/iNsJm86XMV6RuBl
	 P+QZmF9/S19fVykwu9zxXa1Vu1xe93uP9ZMif3PVjvQFUoQEDTzgzE+nYGEojMB54X
	 UoBh92KRN4jDA==
Subject: Re: [PATCH net-next v21 11/15] net: homa: create homa_utils.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:24 +0000
Message-ID: <179746592439.3147.18431825904373425833@kernel.org>
In-Reply-To: <20261215214635.67984-12-ouster@cs.stanford.edu>
References: <20261215214635.67984-12-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: homa: hnet UAF between homa_net_destroy() and
  homa_route_remove()
- [High] net: homa: excessive 100 MB wmem_max enables unprivileged OOM
  DoS
- [Medium] homa_init() (net/homa/homa_utils.c) fills in a block of
  default tunables but never sets homa->tx_page_frees_per_sec, so the…
- [Medium] net: homa: unconditional global scans and rcu_barrier() in
  homa_net_destroy()
- [Low] homa_init() sets homa->max_gso_size = 1000.
- [Low] The v21 changelog for commit "net: homa: create homa_utils.c"
  says 'Clamp sysctl values to prevent invalid configurations', but…
- [Low] next_int_from_string() is exported through homa_impl.h as a non-
  static global symbol without a homa_ prefix, yet nothing in the series…
- [Low] The struct homa kernel-doc says '@destroyed: True means that this
  structure is being destroyed so everyone should clean up'.
- [Low] net: homa: homa_spin() duplicates ndelay() with ktime_get_ns()
  polling

--

net: homa: create homa_utils.c

This patch adds net/homa/homa_utils.c. It holds homa_init(),
homa_destroy(), homa_net_init() and homa_net_destroy(), which build and
tear down struct homa and struct homa_net. It also adds two helpers,
homa_spin() and next_int_from_string(), and declares all of them in
homa_impl.h.

> This file contains functions for constructing and destructing
> "struct homa" and "struct homa_net" objects.

[ ... ]

> Changes for v21:
> * Clamp sysctl values to prevent invalid configurations.

[Severity: Low]
This isn't a bug, but does the v21 changelog entry belong to this patch?

homa_utils.c has no clamping or sysctl handling, and the series does not
register a sysctl table anywhere. The only clamp() seems to be in
homa_peer_update_sysctl_deps() in homa_peer.c, which another patch adds.

The commit message says the file only holds constructors and destructors.
It also adds two global helpers that the message does not mention:

  homa_spin(), first used later in the series in homa_incoming.c
  next_int_from_string(), which has no caller anywhere in the series

> diff --git a/net/homa/homa_utils.c b/net/homa/homa_utils.c
> new file mode 100644
> index 0000000000000..e648a4b0590b7
> --- /dev/null
> +++ b/net/homa/homa_utils.c
> @@ -0,0 +1,147 @@

[ ... ]

> +int homa_init(struct homa *homa)
> +{
> +	int err;
> +
> +	memset(homa, 0, sizeof(*homa));

[ ... ]

> +	/* Wild guesses to initialize configuration values... */
> +	homa->resend_ticks = 5;
> +	homa->resend_interval = 5;
> +	homa->timeout_ticks = 100;
> +	homa->request_ack_ticks = 2;
> +	homa->dead_frags_limit = 100;
> +	homa->max_gso_size = 1000;

[Severity: Low]
Is 1000 the intended default for max_gso_size? It is smaller than one
MTU-sized Homa segment.

In homa_message_out_init() in homa_outgoing.c:

	gso_bytes = min_t(int, rpc->hsk->homa->max_gso_size,
			  dst->dev->gso_max_size) -
		    (int)(sizeof(struct homa_data_hdr) + HOMA_SKB_EXTRA);
	max_segs = gso_bytes / (rpc->msgout.max_seg_data +
				(int)sizeof(struct homa_seg_hdr));
	...
	if (max_segs < 1)
		max_segs = 1;

With a 1500 byte MTU, max_seg_data plus the segment header is around 1400
bytes. max_segs therefore comes out as 0 and is clamped to 1.

As a result, max_gso_segs is always 1, and the num_segs > 1 branch in
homa_tx_skb_alloc() can never run.

The kernel-doc for struct homa::max_gso_size says the field "Can be set
externally via sysctl to lower the limit already enforced by Linux". The
series has no sysctl, so this default always applies.

The series also registers no gso_segment handler for IPPROTO_HOMA, so
raising the default may not be safe on software GSO paths. If 1000 is
meant to disable GSO, could the default and the kernel-doc say so
explicitly?

> +	homa->wmem_max = 100000000;
> +	homa->bpage_lease_usecs = 10000;
> +	homa->bpage_lease_cycles = homa_usecs_to_cycles(homa->bpage_lease_usecs);
> +	return 0;

[Severity: High]
Is 100 MB a safe default for every socket's send buffer?

homa_sock_init() copies homa->wmem_max into sk_sndbuf for every new
socket, and nothing in the series lets an admin lower it. The value is
roughly 470 times the usual net.core.wmem_max default of 212992. It is
granted without SO_SNDBUFFORCE or CAP_NET_ADMIN.

The only send-side admission check seems to be homa_sock_wmem_avl(),
which compares sk_wmem_alloc against sk_sndbuf. There is no
protocol-wide limit either:

  homa_prot and homav6_prot set neither memory_allocated nor
  sysctl_mem.
  homa_tx_copy_from_user() doesn't call sk_wmem_schedule().

The pages behind that buffer come from homa_tx_pool_alloc_page(). It
uses GFP_ATOMIC without __GFP_ACCOUNT, so the pages are not charged to
the sender's memcg.

An unprivileged process could open hundreds of Homa sockets within the
default RLIMIT_NOFILE. It could then send HOMA_MAX_MESSAGE_LENGTH
messages to a server it controls that never replies. Each socket could
then pin up to 100 MB of unswappable kernel memory outside its cgroup
limit. Couldn't that push the whole host into OOM?

Should the default follow sysctl_wmem_default and sysctl_wmem_max like
other protocols do? Should Homa also use the proto memory accounting
(memory_allocated, sk_wmem_schedule()), or charge the tx pages to the
socket's memcg? The pages come from a shared per-node pool, so I'm not
sure which approach fits best.

[Severity: Medium]
Should homa->tx_page_frees_per_sec get a default in this block too? It is
not set here, so it stays 0 after the memset().

homa_tx_pool_gc() in homa_tx_pool.c, called from homa_timer(), does:

	release_max = homa->tx_page_frees_per_sec / 2;
	...
	if (release > release_max)
		release = release_max;

With the field at 0, release is always 0, and pool pages are never
returned to the page allocator.

The struct homa kernel-doc says the field is "Set externally via sysctl".
However, nothing in net/homa registers a sysctl table or assigns this
field, including at the end of the series.

homa_tx_pool_free() refills each per-node pool with up to
HOMA_TX_POOL_LIMIT (1000) pages of HOMA_TX_PAGE_ORDER (order 4, so 64 KiB
with 4 KiB pages).

After a burst of outbound traffic, could up to about 64 MiB per NUMA node
stay pinned until homa_tx_pool_cleanup() runs at module unload, instead
of draining down to tx_page_pool_min_kb?

[ ... ]

> +void homa_destroy(struct homa *homa)
> +{
> +	/* The order of the following cleanups matters! */
> +	if (homa->socktab) {
> +		homa_socktab_destroy(homa->socktab, NULL);
> +		kfree(homa->socktab);
> +		homa->socktab = NULL;
> +	}

[Severity: Low]
Should homa_destroy() set homa->destroyed? The struct homa kernel-doc
says:

	 * @destroyed: True means that this structure is being destroyed
	 * so everyone should clean up.

Nothing in net/homa writes or reads this field, either at this commit or
at the end of the series. Is a write missing here, or can the field and
its doc be removed?

[ ... ]

> +/**
> + * next_int_from_string() - Extract the next integer value from a string.
> + * @p:       Pointer to string pointer; on return, advanced to refer to
> + *           the first character after the end of the integer value.
> + *           A final value of NULL means the end of the string was
> + *           reached.
> + * @value:   The integer value is stored here.
> + * Return:   0 on success (or end of string), otherwise a negative errno.
> + *           -ENOMSG means there was nothing in the string besides separators.
> + */
> +int next_int_from_string(char **p, int *value)
> +{
> +	char *token;
> +	int err;
> +
> +	while (1) {
> +		token = strsep(p, " \t\n");
> +		if (!token)
> +			return -ENOMSG;

[Severity: Low]
Does the kernel-doc match the code here? The Return section says "0 on
success (or end of string)". When strsep() returns NULL at the end of the
string, this returns -ENOMSG instead of 0.

next_int_from_string() is also declared non-static in homa_impl.h without
a homa_ prefix, and nothing in the series calls it. With CONFIG_HOMA=y,
that adds a generic name to the global kernel namespace.

Could it be dropped, or renamed with a homa_ prefix, until it has a user?

> +		if (*token == '\0')
> +			continue;
> +		err = kstrtoint(token, 0, value);
> +		if (err != 0)
> +			return err;
> +		return 0;
> +	}
> +}

[ ... ]

> @@ -0,0 +1,147 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file contains miscellaneous utility functions for Homa, such
> + * as initializing and destroying homa structs.
> + */
> +
> +#include "homa_impl.h"
> +#include "homa_peer.h"
> +#include "homa_rpc.h"
> +#include "homa_tx_pool.h"
> +
> +/**
> + * homa_init() - Constructor for homa objects.
> + * @homa:   Object to initialize.
> + *
> + * Return:  0 on success, or a negative errno if there was an error.
> + */
> +int homa_init(struct homa *homa)
> +{
> +	int err;
> +
> +	memset(homa, 0, sizeof(*homa));
> +
> +	atomic64_set(&homa->next_outgoing_id, 2);
> +	homa->link_mbps = 25000;
> +	homa->peertab = homa_peer_alloc_peertab();
> +	if (IS_ERR(homa->peertab)) {
> +		err = PTR_ERR(homa->peertab);
> +		homa->peertab = NULL;
> +		goto error;
> +	}
> +	homa->socktab = kmalloc(sizeof(*homa->socktab), GFP_KERNEL);
> +	if (!homa->socktab) {
> +		err = -ENOMEM;
> +		goto error;
> +	}
> +	homa_socktab_init(homa->socktab);
> +	err = homa_tx_pool_init(homa);
> +	if (err) {
> +		pr_err("Couldn't initialize homa_tx_pool (errno %d)\n",
> +		       -err);
> +		goto error;
> +	}
> +
> +	/* Wild guesses to initialize configuration values... */
> +	homa->resend_ticks = 5;
> +	homa->resend_interval = 5;
> +	homa->timeout_ticks = 100;
> +	homa->request_ack_ticks = 2;
> +	homa->dead_frags_limit = 100;
> +	homa->max_gso_size = 1000;
> +	homa->wmem_max = 100000000;
> +	homa->bpage_lease_usecs = 10000;
> +	homa->bpage_lease_cycles = homa_usecs_to_cycles(homa->bpage_lease_usecs);
> +	return 0;
> +
> +error:
> +	homa_destroy(homa);
> +	return err;
> +}
> +
> +/**
> + * homa_destroy() -  Destructor for homa objects.
> + * @homa:      Object to destroy. It is safe if this object has already
> + *             been previously destroyed.
> + */
> +void homa_destroy(struct homa *homa)
> +{
> +	/* The order of the following cleanups matters! */
> +	if (homa->socktab) {
> +		homa_socktab_destroy(homa->socktab, NULL);
> +		kfree(homa->socktab);
> +		homa->socktab = NULL;
> +	}
> +
> +	if (homa->peertab) {
> +		homa_peer_free_peertab(homa->peertab);
> +		homa->peertab = NULL;
> +	}
> +	homa_tx_pool_cleanup(homa);
> +}
> +
> +/**
> + * homa_net_init() - Initialize a new struct homa_net.
> + * @hnet:    Struct to initialize.
> + * @homa:    The main Homa data structure to use for the net.
> + * Return:  0 on success, otherwise a negative errno.
> + */
> +int homa_net_init(struct homa_net *hnet, struct homa *homa)
> +{
> +	memset(hnet, 0, sizeof(*hnet));
> +	hnet->homa = homa;
> +	hnet->prev_default_port = HOMA_MIN_DEFAULT_PORT - 1;
> +	return 0;
> +}
> +
> +/**
> + * homa_net_destroy() - Release any resources associated with a homa_net.
> + * @hnet:    Object to destroy; must not be used again after this function
> + *           returns.
> + */
> +void homa_net_destroy(struct homa_net *hnet)
> +{
> +	homa_socktab_destroy(hnet->homa->socktab, hnet);
> +	homa_peer_free_net(hnet);

[Severity: Medium]
Does every namespace teardown need to pay for two global scans and an
rcu_barrier()?

homa_net_ops uses a per-net .exit, so cleanup_net() calls
homa_net_destroy() once for each dying namespace while holding
pernet_ops_rwsem. That includes namespaces that never opened a Homa
socket.

homa_socktab_destroy() walks every bucket of the global socktab.
homa_socktab_fill_scan() does refcount_inc_not_zero(), and later
sock_put(), on every live Homa socket in every other namespace, only to
skip them on the hnet check. Its own comment says no sockets for the
namespace should be left at this point.

homa_peer_free_net() then walks the whole global route_ht. It always
calls rcu_barrier(), even when hnet->num_routes is 0 and nothing was
queued.

With container churn, destroying N namespaces costs N serial
rcu_barrier() waits inside cleanup_net(). It also costs N full table
walks that bounce the sk_refcnt cachelines of unrelated sockets.

Could the socktab scan be skipped, or reduced to a WARN? Could the
route walk and rcu_barrier() be skipped when the namespace never had a
route? Alternatively, would an .exit_batch handler let one
rcu_barrier() cover the whole batch?

Any shortcut based on hnet->num_routes would need to read it under
peertab->lock, so that it is ordered against a concurrent
homa_route_remove().

[Severity: High]
Can hnet be freed while homa_route_remove() is still using it?

homa_net_exit() calls homa_net_destroy() from ops_exit_list(). Right
after that returns, ops_free_list() kfree()s the net_generic storage
that holds hnet.

Meanwhile the homa timer thread runs homa_route_gc() on the global
peertab, which is shared by all namespaces. Consider this interleaving:

CPU 0 (homa_timer)                CPU 1 (cleanup_net)
homa_route_gc()
  homa_route_remove(route)
    spin_lock_bh(&peertab->lock)
    rhashtable_remove_fast()
                                  homa_net_destroy(hnet)
                                    homa_peer_free_net(hnet)
                                      walk route_ht, route not found
                                      WARN(hnet->num_routes != 0)
                                      rcu_barrier()
                                  kfree(hnet)
    homa_route_release(route)
    route->key.hnet->num_routes--
    spin_unlock_bh(&peertab->lock)

If the walk finds no routes for hnet, homa_peer_free_net() never takes
peertab->lock. Nothing then orders it against the removal on CPU 0.
rcu_barrier() only waits for callbacks that are already queued. CPU 0
has not called call_rcu() yet, so the barrier can return immediately.

The num_routes-- then writes to freed memory. The homa_route_free()
callback queued afterwards does
spin_lock_bh(&route->key.hnet->homa->peertab->lock) on the freed hnet.

The WARN can also fire spuriously, because it reads hnet->num_routes
without peertab->lock or READ_ONCE().

Would it be enough to take and release peertab->lock after the walk,
before the WARN and the rcu_barrier()? That would flush any in-flight
removal, so its callback is queued before the barrier.

Are there other paths, such as homa_route_pick_victims(), that can
still reach a route whose key.hnet is about to be freed?

> +}
> +
> +/**
> + * homa_spin() - Delay (without sleeping) for a given time interval.
> + * @ns:   How long to delay (in nanoseconds)
> + */
> +void homa_spin(int ns)
> +{
> +	u64 end;
> +
> +	end = homa_clock() + homa_ns_to_cycles(ns);
> +	while (homa_clock() < end)
> +		cpu_relax();
> +}
> +
> +/**
> + * next_int_from_string() - Extract the next integer value from a string.
> + * @p:       Pointer to string pointer; on return, advanced to refer to
> + *           the first character after the end of the integer value.
> + *           A final value of NULL means the end of the string was
> + *           reached.
> + * @value:   The integer value is stored here.
> + * Return:   0 on success (or end of string), otherwise a negative errno.
> + *           -ENOMSG means there was nothing in the string besides separators.
> + */
> +int next_int_from_string(char **p, int *value)
> +{
> +	char *token;
> +	int err;
> +
> +	while (1) {
> +		token = strsep(p, " \t\n");
> +		if (!token)
> +			return -ENOMSG;
> +		if (*token == '\0')
> +			continue;
> +		err = kstrtoint(token, 0, value);
> +		if (err != 0)
> +			return err;
> +		return 0;
> +	}
> +}

[Severity: Low]
Could homa_spin() just be ndelay()?

homa_clock() is ktime_get_ns(), so homa_ns_to_cycles() multiplies ns
by homa_clock_khz() and then divides by 1000000. That gives back the
same ns value, at the cost of a 64-bit multiply and a do_div(). The
loop then reads the timekeeper and the clocksource on every iteration.

The only caller I can find is homa_dispatch_pkts() in homa_incoming.c.
It calls homa_spin(100) from the packet receive softirq while handing
the RPC lock over to the application.

On systems whose clocksource is HPET, acpi_pm or a paravirtualized
timer, a single clocksource read can take longer than the whole 100 ns
requested. The delay then overshoots, and the loop keeps polling the
clocksource from softirq context.

ndelay() in include/linux/delay.h already provides a calibrated busy
wait for this. Is there a reason it doesn't fit here? If not, could
homa_spin() be dropped and the caller use ndelay(100) directly?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
