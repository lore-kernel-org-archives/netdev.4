Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952597;
	b=HLGDMuC6pys110TttECxS2n3gA6WpamH5U89HW2xf0bI7+z7u3mK42LpTkkukKhL5zf4
	 LqHPG9RfQLpfZXAHZ2jBQQnoq9WIlBAB5xPff6rksW7DrgS2VxBGdr+Hp6rKXiwJ/ZvUr
	 gzjD28+7huuWYNlafbPySRuW104/iIM2UtVUmh/ZIl/2Ah/SmpOfFXcngEZdOldVex517
	 z5gMLNSysNh84x0HDIK4la+0+AyDeSR96zCOSgW/pw/4GMwRrYzpahOKs6bNwlk4qWspy
	 Q7PrvodbrZvTtwOgXpjHNHsOxHrs5TKnMw2u/q2GK8oeoa7W7s2BHP4q4KHQ8bT9SQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952597;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GJTTTs2cSW7UbMRQ4QAQLEi1ztcHrGKKoweT0JcZpUw=;
	b=iA4xwoizXU8g8nNpqovN7ST3tm+7WyDagpkaV4v+z3pDEL/d2zfuD92RwLDMt03u4iow
	 ABQJI3CYOQd0eeU6MyrxtiznXjBXkdQWDb2OWob2GWYolmxVXsk++IW3q43uKiaGlRsi2
	 yS7X+Wf1VeOL66+7Ew9yDQXI84sA7DbGGV8+4et1pdKAj1vyKwZf4WD5JfPyYPo+sIFB7
	 VdypX8PH6gGHKl66uhmCyCrDqoNqt23bK5RGbRQ/s2TnaTU16v/vgSzcUDTaqy6vo46t8
	 pdTgfGFjlqjpputdGj3tiif/qxON6T9ds6x3T+rUPo1q804ZSOOIgpLK7IQYuPnuztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyu533CP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A2A606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyu533CP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F291F0092B;
	Fri, 11 Dec 2026 01:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952597;
	bh=GJTTTs2cSW7UbMRQ4QAQLEi1ztcHrGKKoweT0JcZpUw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jyu533CPVZ+fdKbfnNS7hFZmIXQ3PL7nfGrF0y9qFlj3lDDxHmn5PczT/swxfKhFM
	 yGbS7GXQcXlsfrJHIBNZTDO9s1eeppaps+8HxUMOdLvhAlqI2hkDPL07Vg+O+lnP9e
	 86rD1sF34uhf0xEukfqToq/ABQzGRjpP1AuyWhYpOqWF+zIz5FmwcSRwxepiEzwRtz
	 qTE0yhkpRvXEcZB1Cf/RpqvqcxCtRgvEK1jWCw6cQQCQtmBz1f3q7t2+wH3ox2ixGa
	 5DmCmKCqOQrGmTisMK9gClPKoAA2W34Yu90Een4k4LjgZnkSXlUg1l1xp5lpaqrMyM
	 QaHcbQt2niQHA==
Subject: Re: [PATCH net 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 lorenzo.bianconi@oss.qualcomm.com
Date: Fri, 11 Dec 2026 01:29:56 +0000
Message-ID: <179695259614.3148.12767890861354021550@kernel.org>
In-Reply-To: <20261208145335.2357050-2-wens@kernel.org>
References: <20261208145335.2357050-2-wens@kernel.org>
X-sashiko-severity: Critical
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

Critical: 1 · High: 2 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] RX regression for normal descriptors in ring mode: the
  hardware is given a 2032-byte buffer 2 with no valid address.
- [High] TX regression for normal descriptors in ring mode.
- [High] The TX fix the commit message claims is in unreachable code, and
  the reachable overflow is left unchanged.
- [Medium] RX regression for normal descriptors in chain mode (for
  example dwmac-sun8i, which forces chain mode): frames of 2033..2044…

--

net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor field

This commit changes BUF_SIZE_2KiB from 2048 to 2032 so it fits in the
11-bit normal descriptor buffer size field and is 16-byte aligned. It
also drops the "- 1" workarounds in ndesc_init_rx_desc(),
ndesc_rx_set_on_ring() and norm_set_tx_desc_len_on_ring().

> - chain_mode.c and ring_mode.c set bmax = BUF_SIZE_2KiB (2048) for
>   normal descriptors, which overflows the 11-bit TDES1_BUFFER1_SIZE_MASK
>   to 0 in norm_set_tx_desc_len_on_chain().

[Severity: High]
Can normal descriptors actually reach the bmax = BUF_SIZE_2KiB code in
jumbo_frm() in chain_mode.c and ring_mode.c?

stmmac_xmit() is the only caller of stmmac_jumbo_frm(), and it only
computes is_jumbo when enh_desc is set:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_xmit() {
    ...
	if (enh_desc)
		is_jumbo = stmmac_is_jumbo_frm(priv, skb->len, enh_desc);
    ...
}

With enh_desc == 0, the !enh_desc branches of is_jumbo_frm() and the
bmax = BUF_SIZE_2KiB paths look like dead code.

In chain mode, normal descriptors take this path instead:

stmmac_xmit() non-jumbo branch
  stmmac_prepare_tx_desc(priv, first_desc, 1, nopaged_len, ...)
    ndesc_prepare_tx_desc()
      norm_set_tx_desc_len_on_chain()

That function still masks the full linear length and never splits it:

static inline void norm_set_tx_desc_len_on_chain(struct dma_desc *p, int len)
{
	p->des1 |= cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);
}

max_mtu is SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), about 3.7K. Take
dwmac-sun8i, which forces chain mode. Wouldn't a 2048-byte linear head
still get a length of 0 there, and a 3000-byte head get 952?

The truncation predates this patch. Still, the commit message says this
patch fixes the overflow. Could the fix cap or split the head in the
non-jumbo path, or enable the jumbo path for !enh_desc? The other option
is to drop that claim from the commit message.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504b..aa0f6c1f4bfb8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -523,7 +523,7 @@ struct dma_features {
>  #define BUF_SIZE_16KiB 16368
>  #define BUF_SIZE_8KiB 8188
>  #define BUF_SIZE_4KiB 4096
> -#define BUF_SIZE_2KiB 2048
> +#define BUF_SIZE_2KiB 2032

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> index 9d1a94a4fa49c..2aca5d6af1092 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> @@ -57,10 +57,10 @@ static inline void enh_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
>  /* Normal descriptors */
>  static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, int bfsize)
>  {
> -	if (bfsize >= BUF_SIZE_2KiB) {
> +	if (bfsize > BUF_SIZE_2KiB) {
>  		int bfsize2;
>
> -		bfsize2 = min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
> +		bfsize2 = min(bfsize - BUF_SIZE_2KiB, BUF_SIZE_2KiB);
>  		p->des1 |= cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
>  						  bfsize2));
>  	}

[Severity: Critical]
With normal descriptors in ring mode, does this give the MAC a 2032-byte
buffer 2 with no valid buffer 2 address?

stmmac_set_bfsize() also uses BUF_SIZE_2KiB as a threshold:

	else if (len > BUF_SIZE_2KiB)
		ret = BUF_SIZE_4KiB;

With the new value, len in 2033..2048 (MTU 2007..2022) now selects
dma_buf_sz = BUF_SIZE_4KiB instead of 2048. For bfsize == 4096,
ndesc_init_rx_desc() programs RBS1 = 2032. This function then programs
RBS2 = min(4096 - 2032, 2032) = 2032.

In that case RDES3 is never set to a buffer address:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_init_rx_buffers() {
    ...
	if (dma_conf->dma_buf_sz == BUF_SIZE_16KiB)
		stmmac_init_desc3(priv, p);
    ...
}

refill_desc3() in ring_mode.c only handles BUF_SIZE_16KiB as well.
ndesc_ops has no set_sec_addr, so stmmac_rx_check_buf2_cap() returns
false.

So RDES3 stays 0 from the coherent ring allocation, or holds a timestamp
the hardware wrote there. dwmac1000_core_init() sets GMAC_CONTROL_JE for
mtu > 2000, so a remote host can send a frame of 2033 bytes or more.
Would the MAC then DMA the tail of that frame to bus address 0, or fault
under an IOMMU?

The frame still completes in one last descriptor, so stmmac_rx_buf1_len()
returns plen:

	return min_t(unsigned int, priv->dma_conf.dma_buf_sz, plen - len);

stmmac_rx() would then build the skb with bytes 2032..plen taken from
stale page_pool memory. With RX COE, the skb may also be marked
CHECKSUM_UNNECESSARY.

Before this patch these MTUs used bfsize 2048 (RBS1 2047, RBS2 1).
Oversized frames spilled into the next descriptor and were discarded.
The missing buffer 2 address already existed for MTU > 2022 (RBS2 =
2047). This change extends it to MTU 2007..2022.

Should RBS2 stay 0 here unless a buffer 2 address is programmed?

[ ... ]

> @@ -77,10 +77,12 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma_desc *p, int end)
>  		p->des1 &= cpu_to_le32(~TDES1_END_RING);
>  }
>
> -/* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
> +/* The maximum buffer 1 size is BUF_SIZE_2KiB, limited by the mask and
> + * bus width alignment.
> + */
>  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
>  {
> -	unsigned int buffer1_max_length = BUF_SIZE_2KiB - 1;
> +	unsigned int buffer1_max_length = BUF_SIZE_2KiB;
>
>  	if (unlikely(len > buffer1_max_length)) {
>  		p->des1 |= cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,

[Severity: High]
Can this corrupt 2033..2047 byte TX buffers for normal descriptors in
ring mode?

Before the patch, a linear head or frag of 2033..2047 bytes was sent from
buffer 1 alone. Now it gets TBS1 = 2032 and TBS2 = len - 2032, which is
1..15 bytes.

On TX, nothing sets a buffer 2 address for normal descriptors.
stmmac_xmit() only calls stmmac_is_jumbo_frm() when enh_desc is set, so
the non-jumbo path is used. That path only writes des2:

drivers/net/ethernet/stmicro/stmmac/norm_desc.c:ndesc_set_addr() {
	p->des2 = cpu_to_le32(addr);
}

In ring mode, jumbo_frm() in ring_mode.c is the only TX code that writes
des3, and normal descriptors never reach it. clean_desc3() only clears
des3.

Would the MAC then read the last 1..15 bytes of the frame from the
address in des3 (0 or stale) instead of from the skb data? With TX
checksum insertion, the checksum would also be computed over those wrong
bytes.

This needs MTU >= ~2019, which max_mtu allows. A remote peer could
trigger it, for example with an ICMP echo request whose reply is 2033..2047
bytes. The RK3328 board used for ring mode testing uses enhanced
descriptors, so the tests may not have exercised this path.

The alignment rationale in the commit message only covers RX buffer
sizes (RDES1 RBS1/RBS2). Is there a reason to lower the TX buffer 1 cap
too?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> index d19bf7ca4db38..624290cafa68c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> @@ -115,7 +115,7 @@ static void ndesc_init_rx_desc(struct dma_desc *p, int disable_rx_ic,
>
>  	p->des0 |= cpu_to_le32(RDES0_OWN);
>
> -	bfsize1 = min(bfsize, BUF_SIZE_2KiB - 1);
> +	bfsize1 = min(bfsize, BUF_SIZE_2KiB);
>  	p->des1 |= cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
>
>  	if (descriptor_mode == STMMAC_CHAIN_MODE)

[Severity: Medium]
On chain mode cores with normal descriptors, such as dwmac-sun8i, are
2033..2044 byte frames that used to be received now dropped?

In chain mode RDES3 holds the next-descriptor pointer, so buffer 1 is the
only buffer. The H616 measurement in the commit message shows about 2044
usable bytes with RBS1 = 2047. With RBS1 = 2032, these frames now span
two descriptors.

MTU 2007..2022 now also selects dma_buf_sz = 4096, but only 2032 bytes
are programmed per descriptor.

For a descriptor that is not the last one, ndesc_get_rx_status() does:

	if (unlikely(!(rdes0 & RDES0_LAST_DESCRIPTOR))) {
		x->rx_length++;
		return discard_frame | rx_not_ls;
	}

stmmac_rx() then frees the skb once it reaches the last descriptor, so
the whole frame is lost. At an MTU of about 2011 or higher, full-size
frames are dropped, for example an untagged 2033-byte frame at MTU 2015.
Couldn't that stall TCP connections that send full-size segments?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208145335.2357050-1-wens%40kernel.org
