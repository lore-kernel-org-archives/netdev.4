Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728088;
	b=Y8nF3EbRDynZgoH3ZJrE/alGtE27PCv6WqJfcrLEjBKnGN9MLod7C5A9HcqOc0YkTBSs
	 Q7pQwLqTyzFvWIQh6UvZoFDpMh/LnB5Szp1qeXVpUrE6YF5iGBPuLhEkymCUCNAmqS5sI
	 fqRke0RpBEcTLVFhn1fHcSujZRwYqnn9xLtVsFql8e0gf6kXlz61dNP5beTTepI4W9Kat
	 4Q8uNhNRoqudf0vWgNQWPWn15MdKa6PTzG/5nRW3iPZC919bC8LjRa1NaaS3EgQRyJ66Y
	 Zoul6o0Yz5EzdIcKEcyDkRV9Xg3lNNUUxBKVuDJcMQWcKYypyEjmJLsaDdQA9/LZ7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728088;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2+mWW9AyV3HsMWl4nmjjF3fxeQUpGsPkHtRXnU1/OLE=;
	b=xnufTuA5fvJMQjazrX7thGyFDjddKrOrD6QKV3apYDlJtWcyKtfNk/U9w+/i7FkCGdnN
	 94TwaL3cMcWdtgh6I/73FcpWPrxGzR28kMojA/BF6AHKPrrb6h21HimaHN17HRbEtFmMJ
	 pmH7Yv8RBGV28ODNi6jpb+NoqR3h6qOlhezr2Mc3g/eAJvt3Y1D9qtD4Ho0i+N+v6CwkE
	 xTZw/9u/1bj13HXJCUFBYg11DpkTdZ5s3tJ5wgea6nP2qq8oWVUpxeAuBIkT4M0fXBuw2
	 0qLFUD08mmTSNPzNnCGDFUE0vqmIacahVGNXwQypQjiLiLeZpOgs4/5AhtlBhP8D2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ge5UJsNz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC12606A682
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ge5UJsNz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C53B1F00AFA;
	Sun, 20 Dec 2026 00:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728088;
	bh=2+mWW9AyV3HsMWl4nmjjF3fxeQUpGsPkHtRXnU1/OLE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ge5UJsNzEbk4MGpvCZj6seW/jcYnu30Ohm1Gd0nMm0GFU7vnOLq2FA1HvCA6HC+tr
	 6s/WLbYazeN69YQ6q0QvD6FPl345ZZZHoEcEYG79VCKtuW02MVjcRVNegNaonffQ+s
	 CwaqLMnvy3v2FHdbjp213gK/FyEUHv4Fr6McjbmSjA0DLQwmE+VP+U1rtWuBdsLhs5
	 OR5ktGZ9WP5kpKzJ+P9IKCBSwcQnL+pUFSptY2ugSEC+SQoeYmDMyS9I5cS9as8bdk
	 Sez0p0tJSjV2FvZMu5qIs0M6Lpn7lSaWReHzR9XXwHNj7ts/W5aKiGB1iHkttvSj3h
	 yRQ4mNlBhxi1w==
Subject: Re: [PATCH net-next v4 1/3] net: libwx: preserve queue stats across
 reconfiguration
From: netdev-bot+sashiko@kernel.org
To: mengyuanlou@net-swift.com
Cc: netdev@vger.kernel.org, jiawenwu@trustnetic.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, duanqiangwen@net-swift.com, linglingzhang@net-swift.com
Date: Sun, 20 Dec 2026 00:54:47 +0000
Message-ID: <179772808712.3147.1062224198621724391@kernel.org>
In-Reply-To: <20261218064623.7307-2-mengyuanlou@net-swift.com>
References: <20261218064623.7307-2-mengyuanlou@net-swift.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: libwx: per-packet u64_stats_t atomics in
  wx_clean_rx_irq()
- [Low] The patch fixes a real, existing bug, but it is bundled into a
  large feature and refactor commit with no Fixes: tag.

--

net: libwx: preserve queue stats across reconfiguration

This patch makes per-ring packet, byte and error counters survive
ethtool -L, reset and resume. It does this by folding them into new
qstats_base_* accumulators under hw_stats_lock when queue vectors are
freed. It also splits the per-ring seqcount into napi_syncp and
xmit_syncp, converts the counters to u64_stats_t, and initializes the
seqcounts, which were never initialized before.

> Initializing the seqcount alone could be split out as a fix for
> commit 3c47e8ae113a ("net: libwx: Support to receive packets in NAPI"),
> but this patch also renames it, moves the error counters and adds
> per-ring readers, so leave the split to a follow-up.

> diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
> index fa4cd55c5091a..35a862dc8bfb4 100644
> --- a/drivers/net/ethernet/wangxun/libwx/wx_lib.c
> +++ b/drivers/net/ethernet/wangxun/libwx/wx_lib.c

[ ... ]

> @@ -2182,6 +2211,8 @@ static int wx_alloc_q_vector(struct wx *wx,
>  
>  		/* apply Tx specific ring traits */
>  		ring->count = wx->tx_ring_count;
> +		u64_stats_init(&ring->napi_syncp);
> +		u64_stats_init(&ring->xmit_syncp);
>  
>  		ring->queue_index = txr_idx;
>  		ring->reg_idx = wx_get_reg_idx(wx, txr_idx, false);
> @@ -2210,6 +2241,7 @@ static int wx_alloc_q_vector(struct wx *wx,
>  
>  		/* apply Rx specific ring traits */
>  		ring->count = wx->rx_ring_count;
> +		u64_stats_init(&ring->napi_syncp);
>  		ring->queue_index = rxr_idx;
>  		ring->reg_idx = wx_get_reg_idx(wx, rxr_idx, true);

[Severity: Low]

The code here looks correct. Could these u64_stats_init() calls be sent
on their own to net with a Fixes: tag, though?

Before this patch, the per-ring syncp was never initialized. The rings
are embedded in a q_vector allocated with kzalloc_flex(), and nothing
under drivers/net/ethernet/wangxun/ calls u64_stats_init().

On 32-bit kernels with CONFIG_DEBUG_LOCK_ALLOC, the first
u64_stats_update_begin() in wx_clean_rx_irq() or wx_clean_tx_irq() hands
lockdep a seqcount with no key on non-static memory. Lockdep then reports
"trying to register non-static key" and turns itself off. None of LIBWX,
NGBE, TXGBE, NGBEVF or TXGBEVF depend on 64BIT.

The commit message leaves the split to a follow-up, but a merged commit
cannot be split afterwards. The later patches in the series ("net:
wangxun: expose queue stats via netdev-genl" and "net: wangxun: expose VF
stats through ndo_get_stats64") do not add a Fixes: tag or a separate fix
either, so stable trees will not get the init.

Would it work to send a minimal patch first that only adds
u64_stats_init(&ring->syncp) for the TX and RX rings in
wx_alloc_q_vector(), with:

Fixes: 3c47e8ae113a ("net: libwx: Support to receive packets in NAPI")

and then rebase this patch on top of it?

[ ... ]

> @@ -673,6 +680,7 @@ static int wx_clean_rx_irq(struct wx_q_vector *q_vector,
>  {
>  	unsigned int total_rx_bytes = 0, total_rx_packets = 0;
>  	u16 cleaned_count = wx_desc_unused(rx_ring);
> +	struct wx_rx_queue_stats rx_stats = {};
>  
>  	do {
>  		struct wx_rx_buffer *rx_buffer;

[Severity: Medium]
Is u64_stats_t the right type for this per-poll accumulator? rx_stats
lives on the stack of wx_clean_rx_irq() and no other context can see
it. Because its fields are u64_stats_t, every update in the RX hot path
still goes through local64_inc() or local64_add().

On 64-bit kernels that has a real cost. arm64 and riscv have no
asm/local.h of their own, so include/asm-generic/local.h turns
local_inc() and local_add() into atomic_long_inc() and
atomic_long_add(). On x86_64, local_inc() is an incq on a memory
operand, so the compiler cannot keep the counter in a register either.

Before this patch, wx_rx_checksum(), wx_is_non_eop(),
wx_update_rsc_stats() and the alloc_rx_buff_failed path bumped plain
u64 fields. Now wx_rx_checksum() pays for an atomic or memory RMW on
csum_unnecessary_cnt for every checksum-offloaded TCP/UDP/SCTP packet,
against a variable that is private to this function.

The fold at the end of the poll also does eight u64_stats_add() calls
into rx_ring->stats and rx_ring->rx_stats every time. That includes
polls that cleaned nothing, such as a TX-only interrupt on a combined
TxRx vector, and error and RSC deltas that are almost always zero.

Would it work to keep the per-poll counters as plain integers, the
same way total_rx_packets and total_rx_bytes already are? For example,
a small local struct of unsigned ints could be passed to the helpers
instead. The values would only be converted to u64_stats_t when they
are folded into the ring under napi_syncp.

Skipping the error and RSC adds when their delta is zero would also
keep the common case down to the packets and bytes update.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218064623.7307-1-mengyuanlou%40net-swift.com
