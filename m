Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589164;
	b=Eo7hOG3Kwso2EuEPPlxQSIYu0cbAmrGrJZfqDqo8o8EN0jnvwR4MQSDciIlaFq1ZWvq9
	 NlpAsbJXTRXer1NKA4F0io2B39OfvutrACiVQQ3/gRqablT3J4/hir/K83aiQdYLQe55U
	 9OEtoBseOUN3BdsooCjPNEkpbBjbbRDPNlV1yhPvCnKgxM/GZW5GCDTbEtamargd+m6E6
	 oTOqgfJrhxsQ4wYOXFxnJqHYSg3n4XlOWVB7pt/vCmgTSJqHQwgUWOqYYGtpH5OUzKnhu
	 EzlPiFLfUr7G95lpiknkTLyMRJ2f8VX1iov+cNie/YLG8gTjfVe5cG2BT4p2j/XovBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589164;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+ARJtC7a80I70flZPmfiNgx4yHAQew4HgDW590UHLQc=;
	b=xEExDlzuDe3MifDrbWnwQzPs/V/d5m2if3O+QCHS3+fzcOuF4Yw9lkTRNBumiC6rgd1j
	 cxpwU/7BsekFIX64oLaccQjxLp+ZBCT6HXaV9EKvyuB9qP4/zfJJXOkfWHUjVQ1pDPIDb
	 aTS9sEIiM2XzK8ukVaTRyoV0Szrgfv13rzkZFroVnRzwI6095/TeWUqp2tyXmdTrGwssD
	 Akd1lvgS3nRFnFAnmupLSzyX0Je8ZxZjbTXUpTehnAgydTV5f8vuod3Ir/EAXH149LpGy
	 JS0cYDmFxO9sSbSBYzAd78C5P6LUMbxstd8FwmkFNxV01l+LHNr63e5PAfGyGNI67ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbatmI1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7564C606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbatmI1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5FA31F000D9;
	Wed, 30 Dec 2026 00:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589164;
	bh=+ARJtC7a80I70flZPmfiNgx4yHAQew4HgDW590UHLQc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HbatmI1i2g1zmyZoHrQIPTW7gCdPp1o5USwOUEvX58upkWbZ2HP60ltnZTbg4iiA+
	 VkPUWN3zmU4NjYL6Dw9iif0pGr8uyVa5YFAUjtChShu/oeqPgii5zW5VcRCwUM9W5b
	 7QLmbaPGctqlJNx+bFvIdzLsoVjzUZ+LUvkGndDeVUmzMzjuo6GtMqMU229Qc0ofR7
	 QA+RQwOGYyXocin6vV7U35VEi29ID/nkxsmoqV7EsntWjj2YQ4Cya043q4aGf+sK9v
	 l18tzzkv4t5EupSW8z3lMA8RgcfoB3qmjFr/j+O72bjJtuaEAGIEX9lukdHK4KqI73
	 7q40FJDQaRm8g==
Subject: Re: [PATCH net 1/2] tcp: condense reassembled skbs
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, hkchu@google.com
Date: Wed, 30 Dec 2026 00:06:03 +0000
Message-ID: <179858916324.2435140.10494409362314130020@kernel.org>
In-Reply-To: <20261227210458.69889-2-juanagusnicco@gmail.com>
References: <20261227210458.69889-2-juanagusnicco@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (2) · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In this patch taken alone, tcp_fastopen_add_skb()
  (net/ipv4/tcp_fastopen.c) still clones a SYN or SYN-ACK skb together…
- [Medium] tcp: tcp_condense_frag_list() drops large GRO skbs on high-
  order alloc failure
- [Low] The subject ("condense reassembled skbs") and the changelog's
  rationale describe only IP fragment reassembly.
- [Low] The size check in tcp_data_queue() underestimates the truesize of
  the replacement skb.
- [Low] The changelog describes condensing, and dropping on allocation
  failure, only for skbs accepted above tcp_mem[2].
- [Low] tcp_condense_frag_list() flattens the frag_list and then calls
  skb_copy_header(), which copies gso_type unchanged.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the empty-
  queue exception in tcp_data_queue() can be used repeatedly on one…
- [Medium] This problem wasn't introduced by this patch, but the TCP
  receive path reports skb_hwtstamps(skb)->hwtstamp to userspace without…

--

tcp: condense reassembled skbs

When TCP memory scheduling fails and the receive queue is empty,
tcp_data_queue() still accepts one skb, whatever its truesize. This patch
copies the data of skbs that have a frag_list to newly allocated pages before
that forced accept, if the copy is estimated to use less memory. If the
allocation fails, the skb is dropped.

> tcp: condense reassembled skbs
>
> tcp_mem[2] sets the memory limit that all TCP connections on the machine
> are not supposed to exceed. Once above it, tcp_data_queue() still
> accepts an skb if the receive queue is empty, no matter how much memory
> the skb holds.

[ ... ]

> Fix this by copying the data of skbs that have a frag_list to new pages
> before they are accepted above the limit, if that uses less memory. If
> the allocation fails, drop the skb.

[Severity: Low]
This isn't a bug, but could the changelog also mention GRO skbs?

The subject and the rationale describe only IP fragment reassembly. The new
branch in tcp_data_queue() (net/ipv4/tcp_input.c) tests skb_has_frag_list(),
which is also true for regular TCP GRO skbs once frags[] is full:

net/core/gro.c:skb_gro_receive() {
    ...
		skb_shinfo(p)->frag_list = skb;
    ...
}

When tcp_try_rmem_schedule() fails with an empty receive queue, those skbs
are now copied if their truesize exceeds the estimate, and dropped if the
GFP_ATOMIC | __GFP_NOMEMALLOC allocation fails. Before the patch they were
always accepted.

The note about GRO is below the --- line, so it is lost when the patch is
applied. Can that paragraph move into the changelog?

[Severity: Low]
This isn't a bug either, but is "above the limit" the only case where the new
code runs?

The branch in tcp_data_queue() (net/ipv4/tcp_input.c) is entered for any
non-zero reason from tcp_try_rmem_schedule(). That includes
SKB_DROP_REASON_MEMCG, which __sk_mem_raise_allocated_reason() in
net/core/sock.c sets when mem_cgroup_sk_charge() fails, before it compares
against the global protocol limits.

With no receive memory in use, tcp_prune_queue() returns -1 and that reason
is passed back:

net/ipv4/tcp_input.c:tcp_try_rmem_schedule() {
    ...
		if (tcp_prune_queue(sk, skb) < 0)
			return reason;
    ...
}

A socket in a memory-limited cgroup can therefore get the new copy, and the
new drop on allocation failure, while global TCP memory is well below
tcp_mem[2]. Could the changelog mention the memcg case?

> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index ac236ec958a8a..4cd4f46f0f27b 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -5707,6 +5707,44 @@ void tcp_data_ready(struct sock *sk)

[ ... ]

> +static noinline struct sk_buff *tcp_condense_frag_list(struct sk_buff *skb)
> +{

[ ... ]

> +	skb_copy_header(nskb, skb);

[Severity: Low]
Should tcp_condense_frag_list() (net/ipv4/tcp_input.c) clear SKB_GSO_FRAGLIST
from gso_type here?

skb_copy_header() copies gso_type unchanged. If the original is a
fraglist-GRO skb, marked in tcp4_gro_complete(), nskb keeps SKB_GSO_FRAGLIST
although it no longer has a frag_list. The generic copy helper refuses such
skbs:

net/core/skbuff.c:skb_copy() {
    ...
	if (WARN_ON_ONCE(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST))
    ...
}

No code was found that acts on the stale flag for skbs on the TCP receive
queue, and ovpn_netdev_write() calls skb_gso_reset() before reinjecting data
received over TCP. This looks like stale metadata only, with no failure seen
today.

> +	*skb_hwtstamps(nskb) = *skb_hwtstamps(skb);

[Severity: Medium]
This is a pre-existing issue, but can the TCP receive path report a kernel
address to userspace as a hardware timestamp?

skb_hwtstamps() holds a union, and some drivers (igc, tsnep) store a pointer
in it and set SKBTX_HW_TSTAMP_NETDEV to say so:

drivers/net/ethernet/intel/igc/igc_main.c:igc_construct_skb() {
    ...
		skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
    ...
}

TCP reads the union as a timestamp without checking that flag:

include/net/tcp.h:tcp_update_recv_tstamps() {
    ...
		tss->ts[2] = skb_hwtstamps(skb)->hwtstamp;
    ...
}

tcp_recv_timestamp() in net/ipv4/tcp.c then emits the value when the socket
requested SOF_TIMESTAMPING_RAW_HARDWARE. This needs one of those NICs with RX
hardware timestamping enabled. In contrast, __sock_recv_timestamp() checks
the flag and calls get_timestamp().

The assignment in tcp_condense_frag_list() (net/ipv4/tcp_input.c) copies the
union without the flag. That changes nothing today, because the TCP path
never reads the flag, but a later fix there would also need to cover this
copy.

> +	__kfree_skb(skb);
> +	return nskb;
> +}
> +
>  static void tcp_data_queue(struct sock *sk, struct sk_buff *skb)
>  {
>  	struct tcp_sock *tp = tcp_sk(sk);
> @@ -5767,6 +5805,20 @@ static void tcp_data_queue(struct sock *sk, struct sk_buff *skb)
>  				NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPRCVQDROP);
>  				goto drop;
>  			}

[Severity: Medium]
This is a pre-existing issue, but can the empty-queue exception just above in
tcp_data_queue() (net/ipv4/tcp_input.c) be used repeatedly on one MPTCP
connection?

The check looks at the subflow's receive queue:

	if (skb_queue_len(&sk->sk_receive_queue) && skb->len) {

For MPTCP, that queue can be emptied without the application reading:

tcp_data_queue()
  tcp_data_ready()
    mptcp_data_ready()
      __mptcp_move_skbs_from_subflow()
        mptcp_init_skb()    <- unlinks skb from ssk->sk_receive_queue

The next in-order skb then sees an empty queue and can be force-charged above
tcp_mem[2] again, once the peer sees the window reopen.

The admission checks in mptcp_can_ingest() (net/mptcp/protocol.c) and
mptcp_over_limit() (net/mptcp/options.c) compare against sk_rcvbuf, so the
total per connection is bounded, but they do not consult tcp_mem.

> +			if (skb_has_frag_list(skb) && skb_frags_readable(skb) &&
> +			    skb->truesize > SKB_TRUESIZE(skb_headroom(skb)) +
> +					    PAGE_ALIGN(skb->len)) {

[Severity: Medium]
Can this allocation fail for large GRO skbs just because no high-order
pages are available, and so drop in-sequence data that was accepted
before?

tcp_condense_frag_list() has to fit all of skb->len into the frags[] of
a single skb. With 4K pages and the default MAX_SKB_FRAGS of 17, order-0
pages can hold at most 68 KB. Above that at least one order-1 page is
needed, above 136 KB an order-2 page, and above 272 KB an order-3 page.

alloc_skb_with_frags() only falls back to a smaller order if the rest of
the data still fits in the remaining frags, and GFP_ATOMIC does not
allow the retry with direct reclaim:

net/core/skbuff.c:alloc_skb_with_frags() {
    ...
				if (((data_len - 1) >> shift) + 1 <=
				    MAX_SKB_FRAGS - nr_frags) {
					order--;
					continue;
				}
    ...
				if (!gfpflags_allow_blocking(gfp_mask))
					goto failure;
    ...
}

A reassembled IPv4 or IPv6 packet of up to 64 KB can always fall back to
order-0 pages. A BIG TCP skb can not: when gro_max_size or
gro_ipv4_max_size is raised, skb_gro_receive() can build frag_list skbs
of up to GRO_MAX_SIZE, about 512 KB. The per-segment overhead of these
skbs can be enough to pass the truesize check in tcp_data_queue()
without any attack going on.

If tcp_try_rmem_schedule() then fails on an empty receive queue, because
of tcp_mem[2] or a memcg limit, and memory is fragmented, the skb is
dropped with SKB_DROP_REASON_NOMEM. The sender has to retransmit all of
it, and can run into RTOs if this repeats. Commit 76dfa6082032 ("tcp:
allow one skb to be received per socket under memory pressure") added
the exception for an empty queue so that such a socket still makes
progress, and this takes that away for these flows.

How should skbs with more than MAX_SKB_FRAGS * PAGE_SIZE of data be
handled here? tcp_collapse() uses order-0 pages and spreads the data
over several skbs when needed. Would something like that work, or could
skbs of this size be left uncondensed without reopening the problem this
patch fixes?

[Severity: Low]
Does this check in tcp_data_queue() (net/ipv4/tcp_input.c) underestimate the
truesize of the replacement skb?

SKB_TRUESIZE(skb_headroom(skb)) is the minimum head cost. The head that
alloc_skb_with_frags() gets from alloc_skb() is rounded up to the small-head
cache size or a kmalloc size class, and the rounded size is what is charged
to truesize.

For example, on a typical 64-bit config with 4K pages, 120 bytes of headroom
and a payload that fits in one page:

  estimate:    120 + 256 + 320 + 4096 = 4792
  actual cost: 640 + 256 + 4096       = 4992

A frag_list skb with a truesize from 4793 to 4992 passes the check, and is
then copied with no memory saved, or dropped if the allocation fails. The
changelog says the copy is done "if that uses less memory".

tcp_collapse() in the same file already uses the allocator-aware helper:

	new_truesize = skb_head_truesize(linear, GFP_ATOMIC) +

Could this use skb_head_truesize(skb_headroom(skb), GFP_ATOMIC) as well?

> +				struct sk_buff *nskb;
> +
> +				nskb = tcp_condense_frag_list(skb);

[ ... ]

> +				skb = nskb;
> +			}
>  			sk_forced_mem_schedule(sk, skb->truesize);

[Severity: High]
With this patch alone, can the same accumulation still happen through
tcp_fastopen_add_skb() in net/ipv4/tcp_fastopen.c?

That function clones the SYN or SYN-ACK skb together with its frag_list, and
force-charges the full truesize with no tcp_mem check and no condensing:

net/ipv4/tcp_fastopen.c:tcp_fastopen_add_skb() {
    ...
	skb = skb_clone(skb, GFP_ATOMIC);
	if (!skb)
		return;
    ...
	sk_forced_mem_schedule(sk, skb->truesize);
	skb_set_owner_r(skb, sk);
    ...
}

On the server side it is reached with the peer's SYN:

tcp_conn_request()
  tcp_try_fastopen()
    tcp_fastopen_create_child()
      tcp_fastopen_add_skb()

With server-side Fast Open enabled and a listener that has a non-zero Fast
Open queue, a SYN reassembled from many tiny IP fragments could hold
megabytes per connection above tcp_mem[2].

This appears to be resolved later in the series by "tcp: fastopen: do not
queue SYN data that has a frag_list", which returns early when
skb_has_frag_list(skb) is true, before the clone and the forced charge.

Since this patch is tagged for stable, should the two patches be backported
together?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227210458.69889-1-juanagusnicco%40gmail.com
