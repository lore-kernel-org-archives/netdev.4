Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496971;
	b=vWxl50ZbAACZUh9G0HdcCAOOC5dPF3sbkxZPzloxFP5mq0b7yUmPMNeQOOpx6aNMc+Lj
	 pu1b+ay879uXulzp3EnsJ0C3p/aF9bzKAyT01ElMHNbYPIZIEI7crtYKfGybaBIS8NOsM
	 Vysdt8pToPhUp5a7LtHrI1e9Fu0N5TsVZUaJA9/1SCmI7qoTtoT7g8rPvG5DUT42E2p3S
	 mfod9Qeij/6lfRvYQiJU8xENRzmxYiKd0kD9cbp1XWCTj6AA2LSDkpbx4PCucsMCDd6mm
	 C8toE7FF6dsHaGrMrtwPqNUHPkd3rZ0SwJGEfyKug68z4/FCTCXFeBfU60SWq3sT5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496971;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oNrfzPC0jtvaGBmxm2a0wz9uNaJIkZFWGCokly2SY8I=;
	b=n5ednx26jUhUrOQSZeOWxwfqnE5ms199MtHB0Ly4yJLdUR4rdKueV+XlANC8PK+W3dk3
	 qLzIIMJ59VOeHawPthiciBe3wpF3PRSmWf8EkXs6iLHPT+4n1Yr2/8ZGfZwcZUSoAj0IL
	 W43XTWMlF71bnfZ6A9+ujt8nToiG+sdaiecBUgQfY42S4JYkmgLYbwyKCTBAcL1cEDn6O
	 NhEHkc7BnnERaPjMZZG6okwr2IDphVnUwQMSajDZ2hwsNd5i9L71rfgdZr+iRBFhXfRfB
	 JTTERysMzYSoSQnma0TVEcKFrpdnG0oqD/Xk9rlLaqwK3z9QrP/XiYJWGUKcaHgIGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6T1tZA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971B0606A690
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6T1tZA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855931F00936;
	Thu, 17 Dec 2026 08:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496971;
	bh=oNrfzPC0jtvaGBmxm2a0wz9uNaJIkZFWGCokly2SY8I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M6T1tZA6XeFrdaTvrwX3Rr1JGKDUT0qL7dcJloEGAm+C8Dr5ZYG0KcqFaT7ytz7L3
	 IsWouImhPpOtfnCVcpu6p1qjqgHuNQKhOaDxs8IYmPybMhZ1Pxn9kzcHS2btRJsvlO
	 VGOuyn+bNK4aen9WsVmt8/aYKEdWUiNsQdK5ih3LFHN5cJLbHWxPp8UA1wm21xe7oy
	 SpMkB7mw4mGHoTkdhFhSPtV3VQw1lqXurE5q6EoR8JBr3oUaO4btf0LY479ornFymU
	 n+dwuLQhqKXCDv6hukqL6Dvsh38Za/hhxaIVvpqmpYU1/uNH1KrgcaGixFficYJHZf
	 AWN+bSuv7iRgg==
Subject:
 Re: [PATCH net v2] r8169: order TX completion reads after observing cur_tx
From: netdev-bot+sashiko@kernel.org
To: swing.chen@ugreen.com
Cc: netdev@vger.kernel.org, richard.defrese@proton.me, hanson.wang@ugreen.com,
 hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 montrealtango@gmail.com
Date: Thu, 17 Dec 2026 08:42:50 +0000
Message-ID: <179749697004.3147.7533372420061426373@kernel.org>
In-Reply-To: <20261215054141.1102872-1-swing.chen@ugreen.com>
References: <20261215054141.1102872-1-swing.chen@ugreen.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes only one direction of the lockless TX ring
  handoff.
- [Low] The commit message understates the impact of the race it fixes.
- [Low] The permanent commit log has 'Reported-by: Hanson Wang' plus a
  Link: to his report, but the body never says what he reported.

--

r8169: order TX completion reads after observing cur_tx

This patch changes the cur_tx read in rtl_tx() from READ_ONCE() to
smp_load_acquire(), which pairs it with the smp_wmb() in
rtl8169_start_xmit(). It aims to stop rtl_tx() on arm64 from seeing the
new cur_tx while reading a stale opts1, and then reclaiming a descriptor
the device has not processed yet.

Link: https://lore.kernel.org/netdev/20261118141130.2694997-1-hanson.wang@ugreen.com/
Closes: https://lore.kernel.org/netdev/20261213020948.1098190-1-richard.defrese@proton.me/

> rtl8169_start_xmit() uses smp_wmb() to order descriptor stores before
> publishing cur_tx. In rtl_tx(), the control dependency on the value
> read by READ_ONCE(tp->cur_tx) does not order the subsequent load of
> opts1. On arm64, rtl_tx() can see the new cur_tx but read opts1 from
> before the driver set DescOwn. It can then reclaim and clear a
> descriptor the device has not yet processed, stalling TX until the
> watchdog fires.

[Severity: Low]
Is a stall the only impact of this race? Before this patch, several loads
were unordered relative to the cur_tx load: opts1, tp->tx_skb[entry].skb,
and desc->addr and tx_skb->len inside rtl8169_unmap_tx_skb().

So rtl_tx() could see a stale opts1 with DescOwn clear, together with the
new skb pointer and the new addr/len that rtl8169_start_xmit() had just
written. It would then do this on a buffer that had just been handed to
the device:

rtl_tx()
  rtl8169_unmap_tx_skb()
    dma_unmap_single(tp_to_dev(tp), le64_to_cpu(desc->addr), tx_skb->len, ...)
  napi_consume_skb(skb, budget)

It could also unmap a stale or mixed addr/len pair, for example addr 0
and len 0 left from the previous cycle. That would leak the real mapping.

Once the producer's DescOwn | FirstFrag store is visible, a device still
working through the ring can fetch that descriptor before rtl_tx() clears
it. It would then DMA from an unmapped or freed buffer. That means an
IOMMU fault, or freed memory sent on the wire if there is no IOMMU.

The code change itself looks correct for this. Since the patch is tagged
for stable, could the changelog mention that DMA from a freed or unmapped
buffer was possible?

> Use smp_load_acquire() to read cur_tx in rtl_tx(). This pairs with
> the existing smp_wmb() in rtl8169_start_xmit() and also orders the
> subsequent reads of the skb and BQL state.

[ ... ]

> Reported-by: Hanson Wang <hanson.wang@ugreen.com>
> Link: https://lore.kernel.org/netdev/20261118141130.2694997-1-hanson.wang@ugreen.com/

[Severity: Low]
What did Hanson Wang report? The changelog body doesn't say. The only
hint is the mention of BQL state ordering above.

The notes below the --- line, which will not be in the merged commit,
say:

  Whether the acquire load alone fixes the DQL panic on our RK3588C
  platform remains unverified.

The BQL ordering claim itself looks accurate, because
__netdev_sent_queue() runs before the smp_wmb() in rtl8169_start_xmit().
The concern is the permanent log. Someone who hits a dql_completed() BUG
on r8169 and finds this commit through the Reported-by and Link tags
could conclude that the panic is fixed.

Could the body describe the DQL panic and say this patch is not yet
confirmed to fix it? Alternatively, could the Reported-by and Link for
that report be dropped until the fix is verified?

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 1da64c6e39e26..c7a37e99ff5a2 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c
> @@ -5232,7 +5232,8 @@ static void rtl_tx(struct net_device *dev, struct rtl8169_private *tp,
>  
>  	dirty_tx = tp->dirty_tx;
>  
> -	while (READ_ONCE(tp->cur_tx) != dirty_tx) {
> +	/* Pairs with smp_wmb() in rtl8169_start_xmit(). */
> +	while (smp_load_acquire(&tp->cur_tx) != dirty_tx) {
>  		unsigned int entry = dirty_tx % NUM_TX_DESC;
>  		u32 status;
>  

[Severity: High]
This orders the reads in rtl_tx() after it observes cur_tx. Is the
reverse handoff, from rtl_tx() back to rtl8169_start_xmit() through
dirty_tx, still unordered?

For each reclaimed entry, rtl_tx() clears the slot with plain stores:

rtl8169_unmap_tx_skb() {
    ...
	memset(desc, 0, sizeof(*desc));
	memset(tx_skb, 0, sizeof(*tx_skb));
}

After the loop, it publishes the new position:

rtl_tx() {
    ...
	if (tp->dirty_tx != dirty_tx) {
		dev_sw_netstats_tx_add(dev, pkts_compl, bytes_compl);
		WRITE_ONCE(tp->dirty_tx, dirty_tx);

		netif_subqueue_completed_wake(dev, 0, pkts_compl, bytes_compl,
    ...
}

The acquire is a one-way barrier, so earlier stores can still move past
it. The smp_mb() inside netif_subqueue_completed_wake() only comes after
the dirty_tx store.

When the last reclaimed entry is a frag with tx_skb.skb == NULL, nothing
sits between the last memset and the WRITE_ONCE().

On another CPU, rtl8169_start_xmit() reads dirty_tx without a lock. It
does this at entry, in netif_subqueue_maybe_stop(), and in the try_stop
recheck:

rtl_tx_slots_avail() {
	return READ_ONCE(tp->dirty_tx) + NUM_TX_DESC - READ_ONCE(tp->cur_tx);
}

It then writes the freed slot in this order:

- addr, opts2 and opts1 in rtl8169_tx_map(), with DescOwn already set on
  frag descriptors
- tx_skb[entry]
- finally the first descriptor:

	txd_first->opts1 |= cpu_to_le32(DescOwn | FirstFrag);

With the ring near full, can the memset stores in rtl_tx() become visible
on arm64 after the producer's stores to the same slot? If so:

- The device finds an armed descriptor with DescOwn cleared, or a frame
  broken at a frag. It stops while cur_tx still counts that descriptor.
  That is the same stall this patch is fixing.

- A later rtl_tx() treats the zeroed slot as complete. It calls
  dma_unmap_single() with addr 0 and len 0, which leaks the real mapping.

- If tx_skb was zeroed too, the skb leaks and its BQL credit is never
  completed. rtl8169_tx_clear_range() skips entries with len == 0, so
  the leak also survives the reset.

Richard's 0 out of 200 result suggests this direction is rarer than the
cur_tx one.

Would a matching smp_store_release(&tp->dirty_tx, dirty_tx), or an
smp_wmb() before the WRITE_ONCE(), be needed to close this direction as
well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215054141.1102872-1-swing.chen%40ugreen.com
