Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116795;
	b=tjr31rn6KP0xINNi6T+pFMfiNFved9dfgkjU2IdiyE3Nin2zLwb8hwJN5IxjucXqYwVs
	 VmHcCymiOSnmCxyHv5WlmZ5deSc1FPLnBbzyVD6x354+/FnclfFhQ/UTA+mdLd/qCkv0x
	 Spl6izwdCcIazm1g3OkxXNLF8APXQy29cHMS6STQyKb0f+4UgOGHFaX0QZpdz3n2R9djn
	 aar3SSLkYBqvOAZauykpsVxr34+7rBMShI2yyavs+fGpr5ln5ox39NbQDYMyEvqfs+aXf
	 529OnfXYMaC+BNB3FEE7gHiU5+qWbTHpxYgwBzfzKcefGDTrwHykjF7JPSCMQ2mmK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116795;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hupcPy1/FIY3R08t11hi98ApK0tWVcSMCe3bnGEuHsw=;
	b=ri/1q36+k+1N8zW3ghtrpQgvAfWiGfyinWrB/qROT3KZD7ZXU8csw1RvBwHUmHwtIHdF
	 6K20wn/6LzeItm14okewMz9LmDMGFyfXWdVA4SQm2egnuZZjkbzmkzTccDjbEXkrXlOas
	 w0woQ/i0RSAoZSyBwTKRApvJnlQNnEL0lHs4x0FHrUyWynABXIZglSIam8DzyIcU7X1Wo
	 kEfkNcZ4hOoFMA5ICWAL6T3hynNFiQIYutxk4ZTjq/rRsGJGQLVqzIIR4QbrwfALewKBi
	 Z54NGrcvPtrOMJZPxxHQj+QMYLrdsGwlCBtJoVLz6s8oJTTE4dztbSz1zGFFv3fE8Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGJyRJFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0D9606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 23:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGJyRJFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2981F01562;
	Sat, 12 Dec 2026 23:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116795;
	bh=hupcPy1/FIY3R08t11hi98ApK0tWVcSMCe3bnGEuHsw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LGJyRJFV9T90W/afhh0SOw9oVicaAAc5nYj0Z1lB24GFC1xLG5WKQOfKGhMip5iUZ
	 eNxaEyDOvWjFqK5DiRTniLn99LN0naXi7hFDlzuzoeTJO1+4ABWfH6T3QRqP7/dlZ3
	 eWLpwO3RwSDr4AQCEKNPtbobB9JDjD63lvbl9ZIXrFvzPysWl9zGe8uOxeJm71eX3h
	 LDueVSfTEmIKoBEmtWB4h4ZfNgB8Wp5mWSm+o1Gzghfp3n2GewcL3yE5FtDV1B/Jz7
	 cCAK+3cmQ9TGwffgqSKrQIWdX6F2oMwcz4P235J+KoSzI8xk9UK85SQJCJwa95mWS8
	 R5LcQ5kGjUEUw==
Subject: Re: [PATCH net v8] net: bgmac: fix RX frame length check
From: netdev-bot+sashiko@kernel.org
To: rosenp@gmail.com
Cc: rafal@milecki.pl, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, nbd@openwrt.org,
 florian.fainelli@broadcom.com, horms@kernel.org,
 bcm-kernel-feedback-list@broadcom.com, zajec5@gmail.com,
 netdev@vger.kernel.org
Date: Sat, 12 Dec 2026 23:06:33 +0000
Message-ID: <179711679394.3136.2649760394069043582@kernel.org>
In-Reply-To: <20261208225422.120694-1-rosenp@gmail.com>
References: <20261208225422.120694-1-rosenp@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In bgmac_dma_rx_read()
  (drivers/net/ethernet/broadcom/bgmac.c), a completed RX slot whose…
- [Medium] Two paths in bgmac_dma_rx_read() drop a slot on its own
  without setting ring->rx_skip.
- [Low] The subject "net: bgmac: fix RX frame length check" and the three
  Fixes: tags describe a length-check fix.
- [Low] When bgmac_dma_rx_read() gives up on a slot with a poisoned
  header (done > BGMAC_RX_MAX_DESCS, lines 511-515), it hands the same…

--

net: bgmac: fix RX frame length check

The commit reworks the bgmac RX path. It now rejects RX lengths outside
ETH_HLEN + ETH_FCS_LEN .. BGMAC_RX_MAX_FRAME_SIZE, parses the error and
descriptor count flags in the RX header, and skips the continuation buffers
of multi-descriptor frames. It also waits, with a NAPI repoll window, for RX
headers that still hold the poison, maps RX buffers DMA_BIDIRECTIONAL,
programs UMAC_MAX_FRAME_LEN to 1536, lowers max_mtu to 1514 and removes
bgmac_change_mtu().

> diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethernet/broadcom/bgmac.c
> index 9ef7307edd41e..840e15c361156 100644
> --- a/drivers/net/ethernet/broadcom/bgmac.c
> +++ b/drivers/net/ethernet/broadcom/bgmac.c

[ ... ]

> @@ -427,78 +458,154 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,

[ ... ]

> +		hdr = bgmac_dma_rx_read_header(dma_dev, slot);
> +		if (hdr == BGMAC_RX_POISON) {
> +			u32 done = (end_slot + BGMAC_RX_RING_SLOTS - ring->start) %
> +				   BGMAC_RX_RING_SLOTS;
> +

[ ... ]

> +			/* The header is written when the frame ends, after
> +			 * the slot of a frame spanning several descriptors is
> +			 * completed, and the end of the frame raises another
> +			 * RX interrupt. Some chips also complete a slot before
> +			 * its header is written, bgmac_poll() keeps polling
> +			 * for a while for those. Wait, unless more slots have
> +			 * been completed than one frame can use. Keep the
> +			 * buffer mapped either way, the header may still be
> +			 * written.
> +			 */
> +			if (done <= BGMAC_RX_MAX_DESCS) {
> +				if (!ring->rx_hdr_wait) {
> +					ring->rx_hdr_wait = true;
> +					ring->rx_hdr_wait_end =
> +						ktime_add_us(ktime_get(),
> +							     BGMAC_RX_HDR_WAIT_US);
> +				}
>  				break;
>  			}

[Severity: Medium]
If the engine completes a slot and never writes its header, how long do the
frames behind it stay in the ring?

This break leaves ring->start on the poisoned slot. The slot is only given up
once done exceeds BGMAC_RX_MAX_DESCS, which works out to
1 + DIV_ROUND_UP(U16_MAX - 1536, 1566) = 42.

The repoll window in bgmac_poll() is armed only once per stuck slot, because
rx_hdr_wait is cleared only at the next: label:

	if (bgmac->rx_ring[0].rx_hdr_wait &&
	    ktime_before(ktime_get(), bgmac->rx_ring[0].rx_hdr_wait_end))
		return weight;

After those 100 us, later polls on the same slot fall through to
napi_complete_done() and wait for the next RX interrupt. Each such interrupt
only raises done by one.

That means frames already completed behind the slot are held until more than
42 slots have completed. On a quiet link (ARP, a TCP handshake and its
retransmits, keepalives), could that take a very long time, or never happen?
The old code dropped such a slot and parsed the next one straight away.

The commit message says:

    If the header of a slot is never written, the frames behind it wait for
    the next RX interrupt, where the driver used to drop the slot and parse
    the next one.

Is that accurate? The frames actually wait for about 42 slot completions.

The threshold is also sized for a 16 bit (64 KiB) length, while
UMAC_MAX_FRAME_LEN is now programmed to 1536.

[ ... ]

> +			if (net_ratelimit())
> +				netdev_err(net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
> +					   ring->start);
> +			net_dev->stats.rx_errors++;
> +			goto next;
> +		}

[Severity: Low]
On this give-up path, the same buffer goes back to the engine through
bgmac_dma_rx_setup_desc() at the next: label. The comment above says the
header may still be written.

The late header write for the old frame could land after the descriptor has
been re-posted. The poison in the buffer would then be replaced by a stale
len/flags word that looks valid.

When the slot is used again, the engine may complete it before writing the
new header. That is the late-header case the 100 us repoll is meant for.
Could bgmac_dma_rx_read() then take the stale length and flags as those of
the new frame, and pass up truncated data or stale trailing bytes?

On BCM47xx, cpu_needs_post_dma_flush() is false, so
dma_sync_single_for_cpu() in bgmac_dma_rx_read_header() does nothing here and
nothing else would catch this. Re-poisoning at give-up time would not help
either, since the late write comes afterwards.

[ ... ]

> +		/* After the RX ring has run full, the engine completes a slot
> +		 * with only the length written, 0 or a bogus value, and the
> +		 * flags left unwritten. Drop that slot alone.
> +		 */
> +		if (!len || flags == upper_16_bits(BGMAC_RX_POISON)) {
> +			net_dev->stats.rx_over_errors++;
> +			goto drop;
> +		}
> +
> +		/* Do not parse the rest of the frame as frames */
> +		ring->rx_skip = bgmac_rx_cont_descs(len, flags);

[Severity: Medium]
What happens if this slot is the first descriptor of a frame longer than 1536
bytes?

The goto drop comes before ring->rx_skip is computed, so rx_skip stays 0. The
next continuation buffer would then be parsed as a new frame, with its RX
header taken from bytes the sender controls.

The commit message says the BCM4716 engine can write only the length half of
the header. If so, the single 32 bit READ_ONCE() in
bgmac_dma_rx_read_header() does not guarantee an untorn header. A
multi-descriptor frame whose header is read after len is written, but while
flags still hold 0xbeef, would take this path.

The give-up path for a poisoned header above (done > BGMAC_RX_MAX_DESCS) also
goes to next: without setting rx_skip. That path assumes no frame uses more
than 42 descriptors, a limit based only on the 16 bit length. CMD_RX_ERR_DISC
is cleared, so oversized frames do reach the host.

In both cases, a forged continuation header with flags of 0 and a length
between 18 and 1536 passes all of the new checks. The frame is then synced
with:

		dma_sync_single_for_cpu(dma_dev, dma_addr,
					BGMAC_RX_FRAME_OFFSET + len,
					BGMAC_RX_DMA_DIR);

The part of the buffer the engine never wrote is then passed up through
napi_gro_receive(). For a buffer recycled in place that is an earlier frame,
for a fresh buffer it is unzeroed netdev_alloc_frag() memory.

Could this leak stale memory to the network, for example when a router
forwards the frame?

[ ... ]

> @@ -1263,14 +1381,6 @@ static int bgmac_set_mac_address(struct net_device *net_dev, void *addr)
>  	return 0;
>  }
>  
> -static int bgmac_change_mtu(struct net_device *net_dev, int mtu)
> -{
> -	struct bgmac *bgmac = netdev_priv(net_dev);
> -
> -	bgmac_umac_write(bgmac, UMAC_MAX_FRAME_LEN, 32 + mtu);
> -	return 0;
> -}
> -

[ ... ]

> @@ -1559,8 +1668,7 @@ int bgmac_enet_probe(struct bgmac *bgmac)
>  	net_dev->hw_features = net_dev->features;
>  	net_dev->vlan_features = net_dev->features;
>  
> -	/* Omit FCS from max MTU size */
> -	net_dev->max_mtu = BGMAC_RX_MAX_FRAME_SIZE - ETH_FCS_LEN;
> +	net_dev->max_mtu = BGMAC_RX_MAX_MTU;

[Severity: Low]
This isn't a bug, but the subject "net: bgmac: fix RX frame length check" and
the three Fixes: tags describe a length check fix. Through those tags, the
patch also brings several independent changes into stable trees:

  - RX buffers are mapped DMA_BIDIRECTIONAL on all platforms
  - BGMAC_RX_BUF_OFFSET is rounded up to 4 bytes
  - the RX header is read first, with NAPI repolling for up to 100 us
  - RX flag parsing drops CRC, oversize and FIFO overflow frames
  - UMAC_MAX_FRAME_LEN goes from 1550 to 1536
  - max_mtu goes from 1532 to 1514, and ndo_change_mtu is removed

The MTU change is visible to users. __netif_set_mtu() returns the result of
ndo_change_mtu() without writing dev->mtu. So "ip link set mtu" with a value
from 1515 to 1532 used to succeed as a no-op, and now fails with -EINVAL.
Values up to 1514 now really change dev->mtu.

The commit message also says "no frame spanning several descriptors was
sent", yet the remote crash fix depends on the new rx_skip logic. BCM5301x,
NSP and Northstar 2 were not tested.

Could a minimal length check and rx_skip fix be split out for stable, with
the DMA direction, NAPI polling and MTU changes sent separately?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208225422.120694-1-rosenp%40gmail.com
