Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885394;
	b=OehcIQ9WJjWZwAN3PKxhwXRWnQq5T9er9j3a5TnKuPqcZKWs2QebyLo4dtWFFvUrwclc
	 5KNK0uR5p2fCQt+xCLACpBcgS+CKCffqf/w6tts49v/1WEshX/GsLAWuuvf/6pR/+G8iz
	 YucfKa/cv1WXjrzeaAbeR5MTeMFZek2BcYxHeqD77CfgYDy/VBfTtiO6/PQwk3kAntWqd
	 cvA0fHKgsy9jJFEWiThL5BiPZE241CaSCr06InyrC7VaCSh4a2olxjFFfRSKJxp/k3fgL
	 VbShWXfFqC+05c5Av1MDYHassTtXfWBZv7JPTubiStHn32iiAu7nCQ36c27Cc8C+imw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885394;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z67c7Cv4cj8oxXPClWopcl39ZiI7j2YswC/DyNF+OCI=;
	b=wz4jZZeORZjKs+Rb9tt+HuyoYMbG4hrevG5NMmaQvmr8P7pVIDlBiPTL5TLTjGLwma6w
	 GcWIp7uYGeUfekOx/ZvxRbf88+uHk0cuWcV09xRH3yjP3Sr5x7D/prHDdaq04Fp/KhTfv
	 yjnRhj6hkCRb1sIdYuBBmcbVJi+YaqDD24gQkoZGqArfPQiDaLmK8cE4f6FqNfID4Di1x
	 mCom+eZGQArDUQTS13wlHBevRsJtWJrfYrwwNSg8BtEXX5BGwPvh8W8khP9u4+IAmDQsD
	 LRMv6gtTP4YXzIl0vfrWDzFSC8E/1IsxOGwpP1AxvAlWhXY+X5HGJ07ZCnnR4BnLOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmKgepw6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA61606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmKgepw6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0EB1F00936;
	Thu, 10 Dec 2026 06:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885394;
	bh=Z67c7Cv4cj8oxXPClWopcl39ZiI7j2YswC/DyNF+OCI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nmKgepw6ohaeJfT/e/lKHcV0wNcjHLReD0hAAyWDVVRxQZvtbLMtXJEEvAV86HfdL
	 Lt2+0HXCej3D9zx3XTmrWV/5VNqSrLbWxNiKFGaxXLWaosijc6j34cV8zfveCL8T7z
	 ZmleIWWQVdgIfBh1uLlOGkYOHQCKadOCLAzVw4WEc1VHklEqIqy6ZcpKWCpm1KPuYV
	 t/lE/bIOVSLvUu5za2lAbxIsmynVC+jAHEE2dhAPS+iE2xs6AohQqQBj2WJtj9swGa
	 7dPqN4p6rjCm8kjOmGc6YSpk2uQvQK8UINqKR3lEVy6l/S9IH4clBAduw928fHHnUr
	 JQtoGT7x5bDEg==
Subject: Re: [PATCH net v7] net: bgmac: fix RX frame length check
From: netdev-bot+sashiko@kernel.org
To: rosenp@gmail.com
Cc: rafal@milecki.pl, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, nbd@openwrt.org,
 horms@kernel.org, florian.fainelli@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, zajec5@gmail.com,
 netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 06:49:53 +0000
Message-ID: <179688539308.3148.4550214294199140342@kernel.org>
In-Reply-To: <20261207034712.944868-1-rosenp@gmail.com>
References: <20261207034712.944868-1-rosenp@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 5 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: bgmac: unaligned 32-bit RX header access faults on ARM64
- [Medium] New RX stall in bgmac_dma_rx_read()
  (drivers/net/ethernet/broadcom/bgmac.c).
- [Medium] In bgmac_dma_rx_read(), two paths drop a slot on its own and
  leave ring->rx_skip unchanged.
- [Medium] The new header-polling protocol in bgmac_dma_rx_read() breaks
  DMA API buffer ownership.
- [Medium] The patch turns the in-buffer RX header into a completion
  indicator: bgmac_dma_rx_read() polls it until it is no longer…
- [Medium] The 'give the engine a moment' wait in bgmac_dma_rx_read()
  cannot work on non-coherent MIPS, including the BCM47xx 74K parts…
- [Low] The subject 'net: bgmac: fix RX frame length check' describes far
  less than the patch does.
- [Low] bgmac_dma_rx_read() now busy-waits with udelay(1) up to
  BGMAC_RX_HDR_WAIT_US (10) times per slot, inside NAPI softirq context.

--

net: bgmac: fix RX frame length check

This patch puts lower and upper bounds on the RX length check in
bgmac_dma_rx_read(). It also checks the RX header error flags, skips
continuation buffers of multi-descriptor frames, and polls the RX header
for a short time when it is still poisoned. It also maps RX buffers
DMA_BIDIRECTIONAL, programs UMAC_MAX_FRAME_LEN to the RX buffer size,
lowers max_mtu to 1514 and removes bgmac_change_mtu().

> net: bgmac: fix RX frame length check

[Severity: Low]
This isn't a bug, but the subject covers much less than the patch does.
Besides the length check, the patch also:

  - maps every RX buffer DMA_BIDIRECTIONAL on every platform
  - reprograms UMAC_MAX_FRAME_LEN in bgmac_chip_init() for all variants
  - lowers max_mtu in bgmac_enet_probe() from 1532 to 1514, so an MTU of
    1520 that used to be accepted is now rejected
  - removes bgmac_change_mtu(), so MTU changes now reach dev->mtu
  - adds a busy-wait of up to 10 us per slot in NAPI
  - changes how ring slots are held and consumed

The three Fixes: tags send this to stable. At about 150 added and 36
removed lines it is over the 100 line limit in
Documentation/process/stable-kernel-rules.rst. The commit message also
says BCM5301x/NSP and multi-descriptor frames were not tested.

Could this be split into the length bounds check, the DMA direction
change, the MAC limit and MTU change, and the multi-descriptor handling?
Then the panic fix could be backported on its own.

> diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethernet/broadcom/bgmac.c
> index 9ef7307edd41e..b85c605c91af6 100644
> --- a/drivers/net/ethernet/broadcom/bgmac.c
> +++ b/drivers/net/ethernet/broadcom/bgmac.c

[ ... ]

> @@ -407,11 +407,41 @@ static void bgmac_dma_rx_poison_buf(struct device *dma_dev,

[ ... ]

> +/* Read the length (low half) and flags (high half) of the RX header at
> + * once, the engine may be writing the header while it is read.
> + */
> +static u32 bgmac_dma_rx_read_header(struct device *dma_dev,
> +				    struct bgmac_slot_info *slot)
> +{
> +	__le32 *hdr = slot->buf + BGMAC_RX_BUF_OFFSET;
> +
> +	dma_sync_single_for_cpu(dma_dev, slot->dma_addr,
> +				sizeof(struct bgmac_rx_header),
> +				BGMAC_RX_DMA_DIR);
> +	return le32_to_cpu(READ_ONCE(*hdr));
> +}

[Severity: High]
Is the RX header always 4-byte aligned here?

On arm64 NET_IP_ALIGN is 0 and NET_SKB_PAD is 64, so
BGMAC_RX_BUF_OFFSET works out to 64 + 0 - 30 = 34. netdev_alloc_frag()
hands out SKB_DATA_ALIGN()ed fragments, so slot->buf +
BGMAC_RX_BUF_OFFSET is always 2 mod 4 there.

The old __le16 accesses to rx->len and rx->flags were naturally
aligned. The new __le32 accesses are not: the cast in
bgmac_dma_rx_read_header() and the WRITE_ONCE() poison stores in
bgmac_dma_rx_skb_for_slot() and bgmac_dma_rx_poison_buf().

bgmac-platform covers NS2, and CONFIG_BGMAC_PLATFORM is enabled in the
arm64 defconfig. On BCM47xx MIPS and the 32 bit ARM parts NET_IP_ALIGN
is 2, so the offset comes out 4-byte aligned there. That may be why
this did not show up in testing.

With CONFIG_LTO=y, arm64 turns a 4 byte READ_ONCE() into a
load-acquire:

arch/arm64/include/asm/rwonce.h:__READ_ONCE() {
	case 4:
		asm volatile(__LOAD_RCPC(, %w0, %1) ...
}

ldar/ldapr on a misaligned address takes an alignment fault. Wouldn't
the first received packet then crash the kernel from bgmac_poll()?

Without LTO this is a plain ldr, which works. CONFIG_UBSAN_ALIGNMENT
would still warn on every buffer refill and every received packet.

The plain unaligned load is also not single-copy atomic on ARMv8.0
cores such as the Cortex-A57 in NS2. That defeats the reason given for
reading len and flags as one word. Two examples of a torn read:

  - A new len with the stale 0xbeef flags gives a BGMAC_RXF_DC_MASK
    count of 14. The slot is dropped as errored, and rx_skip recycles
    the next 14 slots, which may hold good frames.
  - The stale 0xdead len with real flags that have BGMAC_RXF_OVERSIZE
    set makes bgmac_rx_cont_descs() return 36.

How do you want to read the header on arm64 so that the access is
aligned and len and flags still come from the same write by the
engine?

[Severity: Medium]
Can the retry loop in bgmac_dma_rx_read() see a late header write on
non-coherent MIPS, such as the BCM47xx 74K parts this was tested on?

This helper only calls dma_sync_single_for_cpu() before each read. On
MIPS that does nothing unless cpu_needs_post_dma_flush() is true:

arch/mips/mm/dma-noncoherent.c:arch_sync_dma_for_cpu() {
	if (cpu_needs_post_dma_flush())
		dma_sync_phys(paddr, size, dir, false);
}

cpu_needs_post_dma_flush() is false for 74K. The first READ_ONCE() loads
the line into the D-cache. Every later read then hits the clean cached
poison, because the device's write to memory is not snooped.

If so, the wait loop always spins the full 10 us, still sees
BGMAC_RX_POISON, and takes the done <= BGMAC_RX_MAX_DESCS break.
bgmac_poll() has already acked the interrupt, so the frame and everything
behind it wait for an unrelated RX or TX interrupt.

Does each re-read need a dma_sync_single_for_device() and
dma_sync_single_for_cpu() pair? Calling sync_for_cpu over and over
without giving the buffer back to the device doesn't look like a valid
way to poll under the DMA API.

[ ... ]

> @@ -429,11 +459,71 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
>  	while (ring->start != end_slot) {

[ ... ]

> +		/* Get info from the header. Some chips complete a slot
> +		 * before its header is written, give the engine a moment.
> +		 */
> +		hdr = bgmac_dma_rx_read_header(dma_dev, slot);
> +		while (hdr == BGMAC_RX_POISON && i++ < BGMAC_RX_HDR_WAIT_US) {
> +			udelay(1);
> +			hdr = bgmac_dma_rx_read_header(dma_dev, slot);
> +		}
> +
> +		if (hdr == BGMAC_RX_POISON) {
> +			u32 done = (end_slot + BGMAC_RX_RING_SLOTS - ring->start) %
> +				   BGMAC_RX_RING_SLOTS;
> +
> +			dma_sync_single_for_device(dma_dev, dma_addr,
> +						   sizeof(struct bgmac_rx_header),
> +						   BGMAC_RX_DMA_DIR);

[Severity: Medium]
Does this sync hand the buffer back while the device may still be writing
the header into it?

The comment below says "the header may still be written". Up to this
point, bgmac_dma_rx_read_header() has called dma_sync_single_for_cpu() in
a loop while the device was expected to write the buffer.

With swiotlb bounce buffering (for example swiotlb=force, or NS2 with
buffers outside the DMA mask), a DMA_BIDIRECTIONAL sync for device copies
the CPU's copy back over the bounce buffer:

kernel/dma/swiotlb.c:__swiotlb_sync_single_for_device() {
	if (dir == DMA_TO_DEVICE || dir == DMA_BIDIRECTIONAL)
		swiotlb_bounce(dev, tlb_addr, size, DMA_TO_DEVICE, pool);
	...
}

Suppose the device writes the real len and flags between the last
sync_for_cpu and this sync_for_device. Wouldn't the header then be
overwritten with the poison? The old DMA_FROM_DEVICE mapping copied
nothing here.

The slot would then read as poisoned on every later poll. RX would stall
until more than BGMAC_RX_MAX_DESCS slots complete, and then the slot
would be force-dropped without setting rx_skip.

Under swiotlb the CPU also reads a memcpy'd copy, so the single 32 bit
read does not prevent seeing a half-written header there.

> +
> +			/* The header is written when the frame ends, after
> +			 * the slot of a frame spanning several descriptors is
> +			 * completed, and the end of the frame raises another
> +			 * RX interrupt. Wait for it, unless more slots have
> +			 * been completed than one frame can use. Keep the
> +			 * buffer mapped either way, the header may still be
> +			 * written.
> +			 */
> +			if (done <= BGMAC_RX_MAX_DESCS)
> +				break;

[Severity: Medium]
Can this break leave RX stalled?

bgmac_poll() acks every interrupt before it reads the ring:

bgmac_poll() {
	/* Ack */
	bgmac_write(bgmac, BGMAC_INT_STATUS, ~0);
	...
	handled += bgmac_dma_rx_read(bgmac, &bgmac->rx_ring[0], weight);
	...
	if (handled < weight) {
		napi_complete_done(napi, handled);
		bgmac_chip_intrs_on(bgmac);
	}
}

A header that reaches host memory later does not raise an interrupt.
After the break, NAPI completes and nothing polls again until a new
interrupt arrives.

Take a single-descriptor frame whose header lands after the 10 us wait
(the "Some chips complete a slot before its header is written" case).
The argument that the end of the frame raises another RX interrupt does
not apply to it. That frame and every completed frame behind it wait for
some unrelated RX or TX interrupt, which may never come on a quiet link.

Now take a header that is never written. Each later poll re-reads the
same slot, spins another 10 us and breaks again, until more than
BGMAC_RX_MAX_DESCS slots are outstanding. That macro is
1 + DIV_ROUND_UP(65535 - 1536, 1566) = 42, so up to 41 valid frames can
be held back. The old code dropped the slot and moved on.

The commit message says:

  If the header of a slot is never written, the frames behind it wait for
  the next RX interrupt, where the driver used to drop the slot and parse
  the next one.

Is that accurate, given that the slot is only dropped once more than 42
slots have completed?

> +
> +			if (net_ratelimit())
> +				netdev_err(bgmac->net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
> +					   ring->start);
> +			bgmac->net_dev->stats.rx_errors++;
> +			goto next;
> +		}

[Severity: Low]
Does the NAPI weight limit the time spent in this loop?

Each slot whose header stays poisoned costs up to BGMAC_RX_HDR_WAIT_US
iterations of udelay(1) in softirq context. When done is greater than
BGMAC_RX_MAX_DESCS, the slot is dropped through goto next and handled is
not incremented. The handled >= weight exit therefore never fires for
these slots.

A run of such slots could spin for about (511 - 42) * 10 us, roughly
4.7 ms, with BH disabled in a single poll. On non-coherent BCM47xx every
one of them takes the full 10 us.

> +
> +		len = lower_16_bits(hdr);
> +		flags = upper_16_bits(hdr);

[Severity: Medium]
Is a dma_rmb() needed between seeing a non-poisoned header and reading
the frame data?

The header now acts as the completion indicator, because the status
pointer can run ahead of it.

On DMA-coherent platforms such as NSP and NS2, dma_sync_single_for_cpu()
and dma_unmap_single() do no cache maintenance and issue no barrier. The
only ordering between this header load and the later loads in
build_skb(), eth_type_trans() and GRO is the control dependency on
hdr == BGMAC_RX_POISON. On ARM that does not order one load against
another.

Documentation/memory-barriers.txt uses dma_rmb() after checking a
device-written ownership word and before reading the data it guards.
Without it, could the CPU read stale frame data here?

> +
> +		/* After the RX ring has run full, the engine completes a slot
> +		 * with a length of 0 and leaves the flags unwritten. Drop that
> +		 * slot alone.
> +		 */
> +		if (!len) {
> +			bgmac_dma_rx_poison_buf(dma_dev, slot);
> +			bgmac->net_dev->stats.rx_over_errors++;
> +			bgmac->net_dev->stats.rx_errors++;
> +			goto next;
> +		}
> +
> +		/* Do not parse the rest of the frame as frames */
> +		ring->rx_skip = bgmac_rx_cont_descs(len, flags);

[Severity: Medium]
What happens to continuation buffers when a slot is dropped through the
!len path, or through the forced poisoned drop above?

Both paths goto next without setting ring->rx_skip. It is only set here,
from a decoded header with a non-zero length.

bgmac_dma_rx_enable() sets BGMAC_DMA_RX_OVERFLOW_CONT and
CMD_RX_ERR_DISC is cleared, so a remote sender can still make a frame
continue into a second descriptor. If either dropped slot was the head of
such a frame, the next slot is a continuation buffer. Its first 4 bytes
come from the sender's frame and are parsed as len and flags.

A value like len = 1536 and flags = 0 passes the length bounds, sets no
BGMAC_RXF_ERR bits and gives a descriptor count of zero. About 1532
bytes of the continuation buffer are then delivered. Only the first 4
bytes are re-poisoned, so most of that data is stale netdev_alloc_frag()
memory or part of an earlier frame.

The commit message says this is what the patch closes ("the stale memory
in the rest of that buffer is passed up the stack"). It also reports
hundreds of len 0 slots per second under a flood.

Can the engine report len 0, or leave the header unwritten, on the first
descriptor of a frame that continued? The commit message says no
multi-descriptor frame was sent during testing.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207034712.944868-1-rosenp%40gmail.com
