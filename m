Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465924;
	b=eDragCC2NMxa79kQS1ltsDzBOD0IYj2hoKmypleaV4PNI/ik/Q5iyPs2Yg8yndG2rc+o
	 /mxNc9YzDHuQadnnAVNhanyhGqCZpGFXno90U8eeBtBPRBq+4fnJzTrW9mvRzKKxmIwAh
	 jDfwYkldVxV7sf+i+wiVhrFhXrgIoKYQu9/ktZ4dBCbqHSMxh2GqLaYFuN/QpBmNVHbKv
	 UdQhxV/eh/rvqKk83gQlId+xFr3HXG7kVC7PDTAdUd2hXGEkfJ/+KpEoSv/LJ1Jo3uK01
	 QxwdAVQv7mzEQpdSeoxilKh9JCjxCgEvIncwRcy9IkzmscUjGkbnhMAOrWAvnE+fVZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465924;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aS/Dkg4XdqLlmw+4ZFzRbFBagax7Q0cPt1A+c/W0spo=;
	b=KMA0dSxPNOiHuTz8WqE7fGtZEks/v/JI1Z0Qv6PwtcxKK8yVxL756IKojo42fjjmRAKN
	 trS3P+nXarhocaS2cEbrUfOyHK6GWnFA8MiH8ExjdeNFaL9hmvBHTPdYUzVRfbsc1wzmz
	 sjeAj4O58WMQVZrWBC41DG7hZ/fX9+nQFOL/pET8YQqyazqOT0Ul+vPAfTUXEQ1mX2iyp
	 mcG7ZdW9PSFopcH5R/Z5eSKx3nKCUsxqj6aHZS17eVg1es0reoxPauZA/HGEFcTHRdb1k
	 h6WM78nMp76MOjMArfSWLGUk4wwldzSfCXlYkqxKUX8oAyVzo+i8yNpjwQ7EDM7Q52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nJRK+JP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB8A606A333;
	Thu, 17 Dec 2026 00:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJRK+JP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8B8F1F00936;
	Thu, 17 Dec 2026 00:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465924;
	bh=aS/Dkg4XdqLlmw+4ZFzRbFBagax7Q0cPt1A+c/W0spo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nJRK+JP/Uuy/P443F87nz7yT9fel/CC8E2sbdzSdCoH3QuKtPhn69dhUcHhz4JFaB
	 IjvTpxUS21ra/OedmP6aVlZiEf4jmQ0ZZcJTGoA/1jAUdz6TsCwqwCCwAtBzBE3Um2
	 GtNA/nx9980WjWnNeRjcWyMjKmNLyCvFAhm/xi4xIfoO9Rfj1dBHzItkIUI1fyndUT
	 R6LqP+V5fcUb5O0Y7C7aQf3eZ5W4t3lqcV7qod6HKRHHWjeMeQgiA82HOA9WOzwbgB
	 oGDpEG8JQPUVW3M29hha1RCNxXXKBNfzwi3eGbhJ9q/I7xJ2FtcW03uAjZPQGym1Bq
	 ajL+Zoi8hIEHQ==
Subject: Re: [PATCH net-next v21 10/15] net: homa: create homa_outgoing.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:23 +0000
Message-ID: <179746592326.3147.13590036483287963035@kernel.org>
In-Reply-To: <20261215214635.67984-11-ouster@cs.stanford.edu>
References: <20261215214635.67984-11-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 9

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] homa: homa_xmit_unknown() allows remote peertab memory
  exhaustion
- [Medium] Multi-segment Homa DATA packets are always dropped.
- [Medium] net: homa: homa_message_out_init() ignores gso_ipv4_max_size
  and legacy cap
- [Low] The documentation of next_xmit_offset, tx_sent and
  homa_rpc_tx_end() does not match the code.
- [Low] The wire-format documentation for doff does not match what is
  sent.
- [Low] struct homa_message_out documents @cur_frag_offset as the 'Byte
  offset within the message of @frags[@cur_frag]'.
- [Low] In homa_tx_copy_from_user(), err is declared without an
  initializer and is only assigned inside the `while (offset <…
- [Low] Data skbs built by homa_tx_skb_alloc() hold get_page() references
  on the message's frag pages, but they are never charged to the socket.
- [Low] homa_tx_skb_alloc() removes a pending ack from rpc->route with
  homa_route_get_acks(rpc->route, 1, &h->ack) before it is known whether…
- [Low] homa_message_out_init() reads dst->dev three times with plain
  loads (dst->dev->gso_max_size, then dst->dev->gso_max_segs twice)…
- [Low] homa: data race on hsk->port in TX paths vs homa_sock_bind()
- [Low] homa: homa_xmit_control() returns raw positive NET_XMIT_* codes

--

net: homa: create homa_outgoing.c

This commit adds homa_outgoing.c, which transmits outgoing Homa messages.
Message data is copied from user space into tx pool pages. Data skbs that
reference those pages are built just in time for transmission. The file also
adds helpers for sending control and RPC_UNKNOWN packets.

> diff --git a/net/homa/homa_outgoing.c b/net/homa/homa_outgoing.c
> new file mode 100644
> index 0000000000000..b7abed2621795
> --- /dev/null
> +++ b/net/homa/homa_outgoing.c
> @@ -0,0 +1,562 @@

[ ... ]

> +int homa_message_out_init(struct homa_rpc *rpc, int length)
> +	__must_hold(rpc->bucket->lock)
> +{

[ ... ]

> +	/* Compute the geometry of packets. */
> +	rcu_read_lock();
> +	dst = rcu_dereference(rpc->route->dst);
> +	mtu = dst_mtu(dst);

[ ... ]

> +	gso_bytes = min_t(int, rpc->hsk->homa->max_gso_size,
> +			  dst->dev->gso_max_size) -
> +		    (int)(sizeof(struct homa_data_hdr) + HOMA_SKB_EXTRA);
> +	max_segs = gso_bytes / (rpc->msgout.max_seg_data +
> +				(int)sizeof(struct homa_seg_hdr));
> +	if (max_segs > dst->dev->gso_max_segs)
> +		max_segs = dst->dev->gso_max_segs;

[Severity: Medium]
Should the device GSO limit here depend on the address family, the
way the core stack picks it?

dst->dev->gso_max_size is the IPv6 limit. For IPv4 packets the stack
enforces dev->gso_ipv4_max_size instead; see netif_get_gso_max_size()
and sk_dst_gso_max_size().

The two limits can differ. IFLA_GSO_IPV4_MAX_SIZE can be set as low
as MAX_TCP_HEADER + 1. Enabling IPv6 BIG TCP raises gso_max_size above
64KB while gso_ipv4_max_size stays at 64KB.

When the IPv4 limit is the smaller one, max_gso_segs is computed
against the wrong value. On transmit, gso_within_dev_limits() rejects
the skb and gso_features_check() clears NETIF_F_GSO_MASK. The packet
then falls back to software segmentation.

sk_dst_gso_max_size() also caps non-TCP sockets at
GSO_LEGACY_MAX_SIZE, and nothing does that here. If
homa->max_gso_size is ever raised above 64KB on a BIG TCP device, Homa
can build IPv6 GSO skbs larger than 64KB. ip6_xmit() writes
payload_len = 0 for those, and the legacy cap exists to keep non-TCP
protocols out of that case.

With max_gso_size hard-coded to 1000 today, the first case needs an
IPv4 GSO limit configured below 1000. The second case can't happen
yet.

Could homa_message_out_init() use gso_ipv4_max_size when
ipv6_addr_v4mapped(&rpc->route->peer->addr) is true, and clamp the
device limit to GSO_LEGACY_MAX_SIZE? The READ_ONCE() reads of these
fields could go in the same change.

[Severity: Low]
Should this use a single dev = dst_dev_rcu(dst) and READ_ONCE() for the
GSO limits?

dst->dev is loaded three times here with plain loads. At the same time,
dst_dev_put() can do rcu_assign_pointer(dst->dev_rcu, blackhole_netdev).
The netdev gso_max_size and gso_max_segs fields are written with
WRITE_ONCE() because sk_setup_caps() reads them locklessly.

So the compare and the clamp of gso_max_segs can see different values,
possibly from different devices. RCU keeps both devices alive and max_segs
is forced to at least 1, so this is a KCSAN-visible data race rather than a
crash.

> +int homa_tx_copy_from_user(struct homa_rpc *rpc, struct iov_iter *iter,
> +			   bool xmit)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_frag_filler filler;
> +	int err, hdr_space;

[ ... ]

> +	offset = 0;
> +	while (offset < rpc->msgout.length) {

[ ... ]

> +done:
> +	homa_rpc_lock(rpc);
> +	if (xmit && err == 0)
> +		homa_xmit_data(rpc);
> +	return err;

[Severity: Low]
Is err initialized on every path here?

err is only assigned inside the while loop. If msgout.length is 0, the loop
body never runs, and both the err == 0 test and the return read an
uninitialized variable.

homa_sendmsg() already rejects zero-length messages before this point, so
this can't happen at runtime today. Clang's -Wsometimes-uninitialized does
flag this pattern, though, and that breaks the build with CONFIG_WERROR.
Initializing err to 0 would fix it.

[ ... ]

> +struct sk_buff *homa_tx_skb_alloc(struct homa_rpc *rpc, u32 offset, u32 *end)
> +	__must_hold(rpc->bucket->lock)
> +{

[ ... ]

> +	/* Find the location within rpc->msgin.frags of the data for the
> +	 * first segment to output (skipping its homa_seg_hdr, since that
> +	 * will be in the linear part of the skb). Also, round offset down
> +	 * to the start of its segment.
> +	 */
> +	seg_index = offset;
> +	rem = do_div(seg_index, rpc->msgout.max_seg_data);
> +	offset -= rem;
> +	bytes_to_skip = seg_index * (rpc->msgout.max_seg_data +
> +				     sizeof(struct homa_seg_hdr)) +
> +			sizeof(struct homa_seg_hdr);
> +
> +	/* Try to continue scanning where we left off the last time (saves
> +	 * repeatedly rescanning fragments from the beginning)
> +	 */
> +	if (bytes_to_skip >= rpc->msgout.cur_frag_offset) {
> +		bytes_to_skip -= rpc->msgout.cur_frag_offset;

[Severity: Low]
This isn't a bug, but struct homa_message_out documents cur_frag_offset as
"Byte offset within the message of @frags[@cur_frag]".

Here it is compared against bytes_to_skip and advanced by skb_frag_size().
That makes it an offset into the frag byte stream, which has a
homa_seg_hdr in front of every segment. The two coordinates differ by
seg_index * sizeof(struct homa_seg_hdr).

Could the field documentation be updated, so that later users don't compute
wrong positions from it?

Also, the comment above refers to rpc->msgin.frags, but the code walks
rpc->msgout.frags.

[ ... ]

> +	h = (struct homa_data_hdr *)skb_put(skb, sizeof(struct homa_data_hdr));
> +	memset(h, 0, sizeof(*h));
> +	h->common.sport = htons(hsk->port);
> +	h->common.dport = htons(rpc->dport);
> +	h->common.type = DATA;
> +	homa_set_doff(skb, sizeof(struct homa_data_hdr) -
> +			   sizeof(struct homa_seg_hdr));

[Severity: Low]
Can hsk->port change underneath these reads?

homa_sock_bind() allows a socket to be rebound while it still has
active RPCs. homa_sock_link() stores the new port with a plain write,
under hsk->main_lock and the socktab write_lock.

homa_tx_skb_alloc() here and homa_xmit_control() below both read
hsk->port for the sport field. They hold only rpc->bucket->lock while
doing so.

The two sides share no lock. A bind() racing with sendmsg(), or with a
SoftIRQ-driven retransmit, is therefore a plain concurrent read and
write of a u16. KCSAN will report it, and the compiler is in principle
free to tear the accesses.

Only the socket owner can trigger this, and nothing crashes. At worst
a packet goes out with a stale or mixed port.

Would it make sense to refuse rebinding once a socket has RPCs? If
rebinding a live socket is intended, WRITE_ONCE() in homa_sock_link()
and READ_ONCE() at these readers would at least document the race.

[Severity: Low]
This isn't a bug, but the @doff documentation in struct homa_common_hdr in
net/homa/homa_wire.h says that in DATA packets doff holds "the number of
4-byte chunks in a homa_data_hdr". The value sent here leaves out the
homa_seg_hdr, so it is one chunk smaller than documented.

homa_set_doff()'s kernel-doc and the BUILD_BUG_ON in homa_plumbing.c both
match the code, so homa_wire.h looks like the part that needs updating.

No in-tree receiver reads doff. An implementation that follows homa_wire.h
could still reject or misparse these packets.

> +	h->common.sender_id = cpu_to_be64(rpc->id);
> +	h->msg_length = htonl(rpc->msgout.length);
> +	homa_route_get_acks(rpc->route, 1, &h->ack);

[Severity: Low]
Can this lose an ack, or send it from the wrong route?

The ack is removed from rpc->route before it is known whether the packet
will be sent. If homa_tx_skb_alloc() later takes the num_segs == 0 goto
error path, the skb is freed with the ack inside it.

homa_tx_skb_send() only runs homa_route_validate() after this:

	err = homa_route_validate(rpc);
	if (err != 0) {
		kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
		return;
	}

If validation fails, the skb and its ack are freed, but route->num_acks
has already been decremented.

If validation succeeds by replacing rpc->route with xchg(), the ack taken
from the old route goes out on the new route. The new dst may pick a
different source address. That seems to contradict the struct homa_route
comment that "an ack must leave from the address its RPC used".

The server recovers through NEED_ACK after request_ack_ticks, so the
effect is delayed cleanup on the server.

[ ... ]

> +		frag_avail = (int)skb_frag_size(msg_frag) - bytes_to_skip;
> +		frag_bytes = min(frag_avail, bytes_left);
> +		page = skb_frag_page(msg_frag);
> +		get_page(page);
> +		skb_frag->netmem = page_to_netmem(page);

[Severity: Low]
Are these page references charged to the socket anywhere?

The data skbs are never charged to the socket. Nothing in net/homa calls
skb_set_owner_w(), sets a destructor, or assigns skb->sk. The only charge
is the one taken in homa_tx_copy_from_user():

	refcount_add(rpc->msgout.frag_bytes, &rpc->hsk->sock.sk_wmem_alloc);

homa_rpc_reap() subtracts this charge even if skbs that reference the pages
are still in qdisc or driver queues. homa_tx_pool_free() then sees
page_ref_count > 1 and calls put_page() instead of recycling the page.

After the reap, those pages, the skb heads and any retransmit skbs stay
pinned with no socket-level accounting. So sk_sndbuf doesn't limit the
memory held by in-flight Homa packets. The memory is released when the skbs
are freed, so this is an accounting gap rather than a leak.

[ ... ]

> +	/* Fill in fields in shinfo. */
> +	if (num_segs > 1) {
> +		shinfo->gso_segs = num_segs;
> +		shinfo->gso_size = rpc->msgout.max_seg_data +
> +				   sizeof(struct homa_seg_hdr);
> +		shinfo->gso_type =
> +			ipv6_addr_v4mapped(&rpc->route->peer->addr) ?
> +			SKB_GSO_TCPV4 : SKB_GSO_TCPV6;
> +	}

[Severity: Medium]
Can a multi-segment Homa DATA packet ever be transmitted?

The skb is marked as TCP GSO, but skb->ip_summed, csum_start and
csum_offset are never set, so it stays CHECKSUM_NONE from alloc_skb().
netif_needs_gso() returns true for any GSO skb that isn't
CHECKSUM_PARTIAL or CHECKSUM_UNNECESSARY, which forces software
segmentation:

homa_tx_skb_send()
  homa_route_xmit()
    __ip_queue_xmit() / ip6_xmit()
      validate_xmit_skb()
        netif_needs_gso()
        skb_gso_segment()
          inet_gso_segment()
            inet_offloads[IPPROTO_HOMA] is NULL
            -> -EPROTONOSUPPORT, skb is dropped

Nothing in the series registers a GSO offload for IPPROTO_HOMA (there is no
inet_add_offload() and no gso_segment callback), so the skb is freed. IPv6
behaves the same way.

homa_tx_skb_send() ignores the return value of homa_route_xmit() and has
already advanced next_xmit_offset, so the drop is silent. A retransmission
that covers more than one segment builds the same kind of skb and is
dropped again, so the RPC eventually times out.

In practice, homa->max_gso_size is hard-coded to 1000 in homa_utils.c.
With HOMA_SKB_EXTRA = MAX_TCP_HEADER, gso_bytes is roughly 624-688.
max_gso_segs is therefore only above 1 for IPv4 routes with an MTU of about
384-416 bytes or less, and an administrator has to configure that.

A remote PMTU update can't reach that range, because ip_rt_min_pmtu
clamps at 552. Loopback, standard Ethernet and IPv6 MTUs always get
max_segs = 1. Where this path is reached, though, it doesn't seem to work.

The comments in homa_wire.h also still describe TSO replication,
homa_gro_receive and "TCP hijacking", none of which exist in the series.

[ ... ]

> +void homa_tx_skb_send(struct homa_rpc *rpc, u32 offset, u32 *end)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_route *route;
> +	struct sk_buff *skb;
> +	int err;
> +
> +	skb = homa_tx_skb_alloc(rpc, offset, end);
> +	if (IS_ERR(skb)) {
> +		if (*end > rpc->msgout.next_xmit_offset)
> +			rpc->msgout.next_xmit_offset = *end;
> +		return;
> +	}

[Severity: Low]
This isn't a bug, but the documentation for next_xmit_offset doesn't match
what happens here.

next_xmit_offset is advanced on this error path and before
homa_route_validate(). When validation then fails, the skb is freed. In
both cases the bytes never reach ip*xmit.

struct homa_message_out says next_xmit_offset covers bytes "passed to
ip_queue_xmit or ip6_xmit at least once". The uAPI tx_sent field in
include/uapi/linux/homa.h is filled from next_xmit_offset by
homa_rpc_get_info(), and it is documented as bytes "transmitted at least
once". HOMAIOCINFO can therefore report bytes as sent that never reached
ip*xmit.

The kernel-doc for homa_rpc_tx_end() also mentions bytes "deferred in
homa_qdisc", but homa_qdisc doesn't exist in this series.

Separately, the kernel-doc for homa_message_out_init() says "Fields in
rpc->msgout should have been zeroed by the caller", but the function
memsets rpc->msgout itself.

[ ... ]

> @@ -0,0 +1,562 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file contains functions related to the sender side of message
> + * transmission. It also contains utility functions for sending packets.
> + */
> +
> +#include "homa_impl.h"
> +#include "homa_peer.h"
> +#include "homa_rpc.h"
> +#include "homa_tx_pool.h"
> +#include "homa_wire.h"
> +
> +/**
> + * homa_message_out_init() - Initialize rpc->msgout. This function doesn't
> + * read data from user space or create sk_buffs, but it sets up information
> + * such as the message geometry.
> + * @rpc:       RPC whose output message should be initialized. Must be
> + *             locked by caller. Fields in rpc->msgout should have been
> + *             zeroed by the caller.
> + * @length:    Number of bytes that will eventually be in rpc->msgout.
> + * Return:     0 on success, negative errno on failure.
> + */
> +int homa_message_out_init(struct homa_rpc *rpc, int length)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	int gso_bytes, max_segs;
> +	struct dst_entry *dst;
> +	int err = 0;
> +	int mtu;
> +
> +	memset(&rpc->msgout, 0, sizeof(rpc->msgout));
> +	rpc->msgout.length = length;
> +	rpc->msgout.init_time = homa_clock();
> +
> +	/* Compute the geometry of packets. */
> +	rcu_read_lock();
> +	dst = rcu_dereference(rpc->route->dst);
> +	mtu = dst_mtu(dst);
> +	rpc->msgout.max_seg_data = mtu - rpc->hsk->ip_header_length -
> +				   sizeof(struct homa_data_hdr);
> +	if (rpc->msgout.max_seg_data < HOMA_MIN_SEG_DATA) {
> +		err = -EHOSTUNREACH;
> +		homa_sock_set_msg(rpc->hsk, "route has MTU too small for Homa");
> +		goto done;
> +	}
> +	/* gso_bytes is signed: it can be negative if GSO sizes are tiny.
> +	 * If that happens, max_segs will be 0 or negative.
> +	 */
> +	gso_bytes = min_t(int, rpc->hsk->homa->max_gso_size,
> +			  dst->dev->gso_max_size) -
> +		    (int)(sizeof(struct homa_data_hdr) + HOMA_SKB_EXTRA);
> +	max_segs = gso_bytes / (rpc->msgout.max_seg_data +
> +				(int)sizeof(struct homa_seg_hdr));
> +	if (max_segs > dst->dev->gso_max_segs)
> +		max_segs = dst->dev->gso_max_segs;
> +	if (max_segs < 1)
> +		max_segs = 1;
> +	rpc->msgout.max_gso_segs = max_segs;
> +	rpc->msgout.max_gso_data = max_segs * rpc->msgout.max_seg_data;
> +
> +done:
> +	rcu_read_unlock();
> +	return err;
> +}
> +
> +/**
> + * homa_tx_copy_from_user() - Copy outbound message data for an RPC from
> + * user space into kernel memory and (possibly) start transmitting packets.
> + * @rpc:      RPC whose tx message is to be copied. homa_message_out_init
> + *            must have been invoked.
> + * @iter:     Describes the location in user space of the message
> + *            data.
> + * @xmit:     True means this function should also start transmitting packets.
> + *            False means only copy data; don't transmit packets.
> + * Return:    Zero for success, otherwise a negative errno.
> + */
> +int homa_tx_copy_from_user(struct homa_rpc *rpc, struct iov_iter *iter,
> +			   bool xmit)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_frag_filler filler;
> +	int err, hdr_space;
> +	u64 num_segs;
> +	int offset;
> +	int nid;
> +
> +	/* Allocate kernel memory to hold the message data (note that we
> +	 * need to allocate extra space for homa_seg_hdrs).
> +	 */
> +	num_segs = rpc->msgout.length + rpc->msgout.max_seg_data - 1;
> +	do_div(num_segs, rpc->msgout.max_seg_data);
> +	hdr_space = num_segs * sizeof(struct homa_seg_hdr);
> +	rpc->msgout.frags = &rpc->msgout.frag;
> +	rpc->msgout.num_frags = 1;
> +	nid = homa_tx_pool_alloc(rpc->hsk->homa, rpc->msgout.length + hdr_space,
> +				 &rpc->msgout.num_frags, &rpc->msgout.frags);
> +	if (nid < 0)
> +		return nid;
> +	rpc->msgout.frag_bytes = rpc->msgout.length + hdr_space;
> +	rpc->msgout.frag_nid = nid;
> +	refcount_add(rpc->msgout.frag_bytes, &rpc->hsk->sock.sk_wmem_alloc);
> +
> +	/* Copy the data in from user space, preceding each segment of data
> +	 * with its homa_seg_hdr.
> +	 */
> +	homa_rpc_unlock(rpc);
> +	homa_frag_filler_init(&filler, rpc->msgout.num_frags,
> +			      rpc->msgout.frags);
> +	offset = 0;
> +	while (offset < rpc->msgout.length) {
> +		int seg_size = min(rpc->msgout.length - offset,
> +				   rpc->msgout.max_seg_data);
> +		struct homa_seg_hdr seg_hdr;
> +
> +		seg_hdr.offset = htonl(offset);
> +		err = homa_copy_to_frags(&filler, &seg_hdr, sizeof(seg_hdr));
> +		if (unlikely(err != 0))
> +			goto done;
> +		err = homa_copy_iter_to_frags(&filler, iter, seg_size);
> +		if (unlikely(err != 0))
> +			goto done;
> +		offset += seg_size;
> +
> +		/* Make sure that anyone seeing a change in copied_from_user
> +		 * also sees related changes to rpc->msgout.
> +		 */
> +		smp_store_release(&rpc->msgout.copied_from_user, offset);
> +	}
> +
> +done:
> +	homa_rpc_lock(rpc);
> +	if (xmit && err == 0)
> +		homa_xmit_data(rpc);
> +	return err;
> +}
> +
> +/**
> + * __homa_skb_alloc() - Allocate a new (empty) sk_buff for use in transmitting
> + * data or control info.
> + * @length:       Number of bytes of data that the caller would like to
> + *                have available in the linear part of the sk_buff for
> + *                the Homa header and additional data beyond that. This
> + *                function will allocate additional space for IP and
> + *                Ethernet headers.
> + * Return:        New sk_buff, or NULL if there was insufficient memory.
> + *                The sk_buff will be configured so that the next
> + *                skb_put will be for the transport (Homa) header.
> + */
> +struct sk_buff *__homa_skb_alloc(int length)
> +{
> +	struct sk_buff *skb;
> +
> +	skb = alloc_skb(HOMA_SKB_EXTRA + length, GFP_ATOMIC);
> +	if (likely(skb)) {
> +		skb_reserve(skb, HOMA_SKB_EXTRA);
> +		skb_reset_transport_header(skb);
> +	}
> +	return skb;
> +}
> +
> +/**
> + * homa_tx_skb_alloc() - Create an outgoing data packet for a Homa message.
> + * @rpc:      RPC for the message. Its @msgout must have been initialized
> + *            (e.g. the packet geometry will be determined by information
> + *            in @rpc->msgout).
> + * @offset:   Offset within the message of the first byte of data for
> + *            this packet.
> + * @end:      Offset within the message of the byte just after the last
> + *            one to include in this packet. The skb may actually end either
> + *            before this offset (if a single packet can't include enough
> + *            data to reach this offset) or after (to round up to a segment
> + *            boundary); the value is modified to hold the actual end. It is
> + *            set even if an error is returned (to the end the packet would
> + *            have had).
> + * Return:    A pointer to the sk_buff, or a negative errno for error.
> + */
> +struct sk_buff *homa_tx_skb_alloc(struct homa_rpc *rpc, u32 offset, u32 *end)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	int msg_frags_left, bytes_left, bytes_to_skip, rem;
> +	struct homa_sock *hsk = rpc->hsk;
> +	skb_frag_t *msg_frag, *skb_frag;
> +	struct skb_shared_info *shinfo;
> +	u64 seg_index, num_segs;
> +	struct homa_data_hdr *h;
> +	struct sk_buff *skb;
> +	int err;
> +
> +	if (*end > rpc->msgout.length)
> +		*end = rpc->msgout.length;
> +	if (offset >= rpc->msgout.length)
> +		return ERR_PTR(-EINVAL);
> +
> +	/* Find the location within rpc->msgin.frags of the data for the
> +	 * first segment to output (skipping its homa_seg_hdr, since that
> +	 * will be in the linear part of the skb). Also, round offset down
> +	 * to the start of its segment.
> +	 */
> +	seg_index = offset;
> +	rem = do_div(seg_index, rpc->msgout.max_seg_data);
> +	offset -= rem;
> +	bytes_to_skip = seg_index * (rpc->msgout.max_seg_data +
> +				     sizeof(struct homa_seg_hdr)) +
> +			sizeof(struct homa_seg_hdr);
> +
> +	/* Try to continue scanning where we left off the last time (saves
> +	 * repeatedly rescanning fragments from the beginning)
> +	 */
> +	if (bytes_to_skip >= rpc->msgout.cur_frag_offset) {
> +		bytes_to_skip -= rpc->msgout.cur_frag_offset;
> +	} else {
> +		rpc->msgout.cur_frag = 0;
> +		rpc->msgout.cur_frag_offset = 0;
> +	}
> +	while (rpc->msgout.cur_frag < rpc->msgout.num_frags) {
> +		msg_frag = &rpc->msgout.frags[rpc->msgout.cur_frag];
> +		if (bytes_to_skip < skb_frag_size(msg_frag))
> +			break;
> +		bytes_to_skip -= skb_frag_size(msg_frag);
> +		rpc->msgout.cur_frag++;
> +		rpc->msgout.cur_frag_offset += skb_frag_size(msg_frag);
> +	}
> +	msg_frags_left = rpc->msgout.num_frags - rpc->msgout.cur_frag;
> +
> +	/* Compute how much data from rpc->msgout.frags to include in the
> +	 * packet.
> +	 */
> +	num_segs = *end - offset + rpc->msgout.max_seg_data - 1;
> +	do_div(num_segs, rpc->msgout.max_seg_data);
> +	if (num_segs > rpc->msgout.max_gso_segs)
> +		num_segs = rpc->msgout.max_gso_segs;
> +	bytes_left = num_segs * (rpc->msgout.max_seg_data +
> +				 sizeof(struct homa_seg_hdr)) -
> +		     sizeof(struct homa_seg_hdr);
> +	*end = min_t(u32, offset + num_segs * rpc->msgout.max_seg_data,
> +		     rpc->msgout.length);
> +
> +	skb = __homa_skb_alloc(sizeof(struct homa_data_hdr));
> +	if (unlikely(!skb))
> +		return ERR_PTR(-ENOMEM);
> +	skb->ooo_okay = 1;
> +	shinfo = skb_shinfo(skb);
> +
> +	/* Fill in the Homa header (which will be replicated in every
> +	 * segment by GSO). The header in the linear portion contains the
> +	 * homa_seg_hdr for the first fragment.
> +	 */
> +	h = (struct homa_data_hdr *)skb_put(skb, sizeof(struct homa_data_hdr));
> +	memset(h, 0, sizeof(*h));
> +	h->common.sport = htons(hsk->port);
> +	h->common.dport = htons(rpc->dport);
> +	h->common.type = DATA;
> +	homa_set_doff(skb, sizeof(struct homa_data_hdr) -
> +			   sizeof(struct homa_seg_hdr));
> +	h->common.sender_id = cpu_to_be64(rpc->id);
> +	h->msg_length = htonl(rpc->msgout.length);
> +	homa_route_get_acks(rpc->route, 1, &h->ack);
> +	if (offset < rpc->msgout.next_xmit_offset)
> +		h->retransmit = 1;
> +	h->seg.offset = htonl(offset);
> +
> +	/* Virtually copy data from rpc->msgout.frags to the skb; each
> +	 * iteration of the following loop copies one frag.
> +	 */
> +	while (bytes_left > 0 && shinfo->nr_frags < MAX_SKB_FRAGS &&
> +	       msg_frags_left > 0) {
> +		skb_frag_t *skb_frag = &shinfo->frags[shinfo->nr_frags];
> +		struct page *page;
> +		int frag_avail, frag_bytes;
> +
> +		/* skb_frag_size() is unsigned; keep the min() operands signed
> +		 * (matching bytes_left and frag_bytes) so a mixed-sign compare
> +		 * can't turn an underflow into a huge positive length.
> +		 */
> +		frag_avail = (int)skb_frag_size(msg_frag) - bytes_to_skip;
> +		frag_bytes = min(frag_avail, bytes_left);
> +		page = skb_frag_page(msg_frag);
> +		get_page(page);
> +		skb_frag->netmem = page_to_netmem(page);
> +		skb_frag->offset = msg_frag->offset + bytes_to_skip;
> +		skb_frag_size_set(skb_frag, frag_bytes);
> +		skb_len_add(skb, frag_bytes);
> +
> +		bytes_left -= frag_bytes;
> +		bytes_to_skip = 0;
> +		msg_frag++;
> +		msg_frags_left--;
> +		shinfo->nr_frags++;
> +	}
> +
> +	if (bytes_left > 0 && msg_frags_left > 0 &&
> +	    shinfo->nr_frags >= MAX_SKB_FRAGS) {
> +		/* There wasn't enough fragment space in skb to store all the
> +		 * desired segments. Round the skb back to the nearest segment
> +		 * boundary.
> +		 */
> +		while (bytes_left > 0) {
> +			bytes_left -= rpc->msgout.max_seg_data +
> +				      sizeof(struct homa_seg_hdr);
> +			num_segs--;
> +		}
> +		if (num_segs == 0) {
> +			err = -EINVAL;
> +			goto error;
> +		}
> +		*end = min_t(u32,
> +			     offset + num_segs * rpc->msgout.max_seg_data,
> +			     rpc->msgout.length);
> +		while (bytes_left < 0) {
> +			skb_frag = &shinfo->frags[shinfo->nr_frags - 1];
> +			if (-bytes_left < skb_frag_size(skb_frag)) {
> +				skb_frag_size_sub(skb_frag, -bytes_left);
> +				skb_len_add(skb, bytes_left);
> +				break;
> +			}
> +			bytes_left += skb_frag_size(skb_frag);
> +			skb_len_add(skb, -skb_frag_size(skb_frag));
> +			put_page(skb_frag_page(skb_frag));
> +			shinfo->nr_frags--;
> +		}
> +	}
> +
> +	/* Fill in fields in shinfo. */
> +	if (num_segs > 1) {
> +		shinfo->gso_segs = num_segs;
> +		shinfo->gso_size = rpc->msgout.max_seg_data +
> +				   sizeof(struct homa_seg_hdr);
> +		shinfo->gso_type =
> +			ipv6_addr_v4mapped(&rpc->route->peer->addr) ?
> +			SKB_GSO_TCPV4 : SKB_GSO_TCPV6;
> +	}
> +	return skb;
> +
> +error:
> +	kfree_skb_reason(skb, SKB_DROP_REASON_NOT_SPECIFIED);
> +	return ERR_PTR(err);
> +}
> +
> +/**
> + * homa_tx_skb_send() - Create and send one (GSO) data packet for an RPC. The
> + * dimensions of the packet transmitted may change from those specified
> + * in the arguments depending on factors such as availability of GSO,
> + * MTU, etc. If an error occurs, the packet is treated as lost (the RPC's
> + * state is updated as if it had been transmitted).
> + * @rpc:         RPC for which to send the packet. This function releases
> + *               and then re-requires rpc's lock, so the RPC could be
> + *               dead when this function returns.
> + * @offset:      The packet must contain this offset.
> + * @end:         Offset of the message byte just after the last one
> + *               the caller would like included in the packet. Modified
> + *               to hold the offset just after the last byte actually
> + *               included in the packet.
> + */
> +void homa_tx_skb_send(struct homa_rpc *rpc, u32 offset, u32 *end)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_route *route;
> +	struct sk_buff *skb;
> +	int err;
> +
> +	skb = homa_tx_skb_alloc(rpc, offset, end);
> +	if (IS_ERR(skb)) {
> +		if (*end > rpc->msgout.next_xmit_offset)
> +			rpc->msgout.next_xmit_offset = *end;
> +		return;
> +	}
> +
> +	/* Note: must update next_xmit_offset here, before releasing the
> +	 * RPC lock below; otherwise some other thread might decide to
> +	 * transmit the same bytes.
> +	 */
> +	if (*end > rpc->msgout.next_xmit_offset)
> +		rpc->msgout.next_xmit_offset = *end;
> +
> +	err = homa_route_validate(rpc);
> +	if (err != 0) {
> +		kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
> +		return;
> +	}
> +	route = rpc->route;
> +
> +	/* Take a reference on the route so we can safely use it even after
> +	 * the RPC lock has been released (rpc->route may change, but not
> +	 * route).
> +	 */
> +	homa_route_hold(route);
> +	homa_rpc_unlock(rpc);
> +	homa_route_xmit(skb, rpc->hsk, route, 0);
> +	homa_route_release(route);
> +	homa_rpc_lock(rpc);
> +}
> +
> +/**
> + * homa_xmit_control() - Send a control packet to the other end of an RPC.
> + * @type:      Packet type, such as DATA.
> + * @contents:  Address of buffer containing the contents of the packet.
> + *             Only information after the common header must be valid;
> + *             the common header will be filled in by this function.
> + * @length:    Length of @contents (including the common header).
> + * @rpc:       The packet will go to the socket that handles the other end
> + *             of this RPC. Addressing info for the packet, including all of
> + *             the fields of homa_common_hdr except type, will be set from this.
> + *
> + * Return:     Either zero (for success), or a negative errno value if there
> + *             was a problem.
> + */
> +int homa_xmit_control(enum homa_packet_type type, void *contents,
> +		      size_t length, struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_common_hdr *h = contents;
> +	struct homa_route *route;
> +	int err;
> +
> +	memset(h, 0, sizeof(*h));
> +	h->type = type;
> +	h->sport = htons(rpc->hsk->port);
> +	h->dport = htons(rpc->dport);
> +	h->sender_id = cpu_to_be64(rpc->id);
> +	err = homa_route_validate(rpc);
> +	if (err != 0)
> +		return err;
> +	route = rpc->route;
> +
> +	/* Must take a reference on route to ensure it persists through
> +	 * packet transmission (rpc->route could get replaced once we
> +	 * release the RPC lock).
> +	 */
> +	homa_route_hold(route);
> +	homa_rpc_unlock(rpc);
> +	err = __homa_xmit_control(contents, length, route, rpc->hsk);
> +	homa_route_release(route);
> +	homa_rpc_lock(rpc);
> +	return err;
> +}
> +
> +/**
> + * __homa_xmit_control() - Lower-level version of homa_xmit_control: sends
> + * a control packet.
> + * @contents:  Address of buffer containing the contents of the packet.
> + *             The caller must have filled in all of the information,
> + *             including the common header.
> + * @length:    Length of @contents.
> + * @route:     Route via which to send packet (includes destination).
> + * @hsk:       Socket via which the packet will be sent.
> + *
> + * Return:     Either zero (for success), or a negative errno value if there
> + *             was a problem.
> + */
> +int __homa_xmit_control(void *contents, size_t length, struct homa_route *route,
> +			struct homa_sock *hsk)
> +{
> +	struct homa_common_hdr *h;
> +	struct sk_buff *skb;
> +	int extra_bytes;
> +	int err;
> +
> +	skb = __homa_skb_alloc(HOMA_MAX_HEADER);
> +	if (unlikely(!skb))
> +		return -ENOBUFS;
> +
> +	h = skb_put(skb, length);
> +	memcpy(h, contents, length);
> +	extra_bytes = HOMA_MIN_PKT_LENGTH - length;
> +	if (extra_bytes > 0)
> +		memset(skb_put(skb, extra_bytes), 0, extra_bytes);
> +	skb->ooo_okay = 1;
> +	homa_set_doff(skb, 20);
> +	err = homa_route_xmit(skb, hsk, route, 0);

[Severity: Low]
Is a positive return from homa_route_xmit() meant to reach callers?

Both homa_xmit_control() and __homa_xmit_control() are documented to
return zero or a negative errno. Their other failure paths follow
that: -ENOBUFS here, and errors from homa_route_validate().

homa_route_xmit() returns whatever __ip_queue_xmit() or ip6_xmit()
return, though. Those can be the positive qdisc codes NET_XMIT_DROP or
NET_XMIT_CN. __homa_xmit_control() passes that straight through, and
homa_xmit_control() propagates it unchanged.

No caller in the series checks the result today, so nothing breaks
yet. A later caller that tests err < 0 would miss NET_XMIT_DROP, and
one that passes err upward as an errno would return 1 or 2.

ip_send_skb() handles this by running positive values through
net_xmit_errno(). That maps NET_XMIT_CN to 0 and NET_XMIT_DROP to
-ENOBUFS. Could __homa_xmit_control() do the same?

> +	return err;
> +}
> +
> +/**
> + * homa_xmit_unknown() - Send an RPC_UNKNOWN packet to a peer.
> + * @skb:         Buffer containing an incoming packet; identifies the peer to
> + *               which the RPC_UNKNOWN packet should be sent.
> + * @hsk:         Socket that should be used to send the RPC_UNKNOWN packet.
> + */
> +void homa_xmit_unknown(struct sk_buff *skb, struct homa_sock *hsk)
> +{
> +	struct homa_common_hdr *h = (struct homa_common_hdr *)skb->data;
> +	struct in6_addr saddr = skb_canonical_ipv6_saddr(skb);
> +	struct homa_rpc_unknown_hdr unknown;
> +	struct homa_route *route;
> +
> +	memset(&unknown, 0, sizeof(unknown));
> +	unknown.common.sport = h->dport;
> +	unknown.common.dport = h->sport;
> +	unknown.common.type = RPC_UNKNOWN;
> +	unknown.common.sender_id = cpu_to_be64(homa_local_id(h->sender_id));
> +	route = homa_route_get(hsk, &saddr);
> +	if (!IS_ERR(route)) {
> +		__homa_xmit_control(&unknown, sizeof(unknown), route, hsk);
> +		homa_route_release(route);
> +	}
> +}
> +
> +/**
> + * homa_xmit_data() - If an RPC has outbound data packets that are permitted
> + * to be transmitted according to the scheduling mechanism, arrange for
> + * them to be sent.
> + * @rpc:       RPC to check for transmittable packets. Must be locked by
> + *             caller.
> + */
> +void homa_xmit_data(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	u32 xmit_offset, end;
> +	int copied;
> +
> +	while (rpc->state != RPC_DEAD) {
> +		xmit_offset = rpc->msgout.next_xmit_offset;
> +
> +		/* Pairs with smp_store_release in homa_tx_copy_from_user. */
> +		copied = smp_load_acquire(&rpc->msgout.copied_from_user);
> +
> +		if (xmit_offset >= rpc->msgout.length)
> +			break;
> +		end = rpc->msgout.length;
> +
> +		if (xmit_offset + rpc->msgout.max_gso_data > copied &&
> +		    copied < rpc->msgout.length)
> +			break;
> +		homa_tx_skb_send(rpc, xmit_offset, &end);
> +	}
> +}
> +
> +/**
> + * homa_resend_data() - This function is invoked as part of handling RESEND
> + * requests. It retransmits the packet(s) containing a given range of bytes
> + * from a message.
> + * @rpc:      RPC for which data should be resent. Must be locked by caller.
> + * @start:    Offset within @rpc->msgout of the first byte to retransmit.
> + * @end:      Offset within @rpc->msgout of the byte just after the last one
> + *            to retransmit.
> + */
> +void homa_resend_data(struct homa_rpc *rpc, int start, int end)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	u32 offset, pkt_end;
> +
> +	for (offset = start; offset < end; offset = pkt_end) {
> +		pkt_end = end;
> +		homa_tx_skb_send(rpc, offset, &pkt_end);
> +		if (rpc->state == RPC_DEAD)
> +			break;
> +	}
> +}
> +
> +/**
> + * homa_rpc_tx_end() - Return the offset of the first byte in an
> + * RPC's outgoing message that has not (with high probability) been
> + * passed to the NIC (i.e. offsets beyond this point have not been
> + * passed to ip*xmit or are deferred in homa_qdisc).
> + * @rpc:    RPC to check
> + * Return:  See above. If the message has been fully transmitted then
> + *          rpc->msgout.length is returned.
> + */
> +int homa_rpc_tx_end(struct homa_rpc *rpc)
> +{
> +	return rpc->msgout.next_xmit_offset;
> +}

[Severity: High]
Can a remote sender use this to fill up the peer table?

homa_dispatch_pkts() hands RESEND packets for an unknown RPC to
homa_resend_pkt() with rpc == NULL, and that calls this function. The
destination comes only from the packet's source address, which is
unauthenticated and can be spoofed.

On a miss, homa_route_get() does more than a lookup:

- It allocates a homa_route through homa_sock_kzalloc(), so the memory
  is charged to this socket's memcg.
- It takes a dst reference from the route lookup.
- It creates a homa_peer with homa_peer_get().
- It inserts both into the global peertab hash tables.

There is no cap on peertab->num_routes or hnet->num_routes. The
homa_route_release() below drops only the caller's reference, and the
hash table keeps its own.

Reclaim is deliberately slow. homa_route_gc() evicts at most
EVICT_BATCH_SIZE routes per homa_timer() tick.
homa_route_pick_victims() skips any route used within the last
idle_secs_min (10) seconds.

A sender cycling through spoofed source addresses can grow these
tables much faster than GC shrinks them. This continues until the
memcg or the host runs out of memory. Any open Homa socket is exposed,
including client-only ones, since the sender picks the sender_id.

Each of these packets also triggers an RPC_UNKNOWN reply to the
spoofed address. There is no rate limit, so the same path can be used
for reflection.

Does the RPC_UNKNOWN reply need a cached route at all? TCP sends
resets for unknown connections without creating per-peer state. Would
either of these work here?

- A one-off route lookup that is not inserted into peertab.
- Replying only when a route is already cached.

Some rate limiting, in the spirit of icmp_global_allow(), would also
help.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
