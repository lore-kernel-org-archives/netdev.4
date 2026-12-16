Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429737;
	b=pRpcTIE3VjB/RWWW8fLOa7aCJC/s+d3d6Kayiu2gh8BoRlm60OR/2VVTV2IPpZfeu64A
	 8CyM+A8FzoE2xn24TBFxvcvj8Tu5QFYbyFB+8mAoNj4fNvUNocYxud7hXnYzb6KO+tOzE
	 L2T0a0N2UB9O6xZzxBiJBtgW8cvLiYJoSAa1T070rwdPGPRUMrbZzpDJnM7VeAP0RwQ3q
	 a4pbA1Fe9VH314FYwr7+uaiCG+0VakgFOtxlniWndCPvNljQjzFp0OV+0/p1IPxsQTIyb
	 ufEFrkAhDUlNlIUJdF7GZeOtYVLwSsOXWVLPUyVvM8kJZ55icwLA/6Ph2aVqcwC7KEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429737;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=v1Jzx2iUAjLMkKVHjMin4FIZxvuCVxLsdtn3XPsRLns=;
	b=XsBrcAW1kjRd6cp1g0Vohqn1Gd045WsdALFcBQ3ENHrPTqgmm9wA4jy9h6PovoH2AoVb
	 siTypxu3OYhipz34dDEc2HagoAtsPC+wjuLwl0LEI7hr2hVcFk2iR3iDFzavyogubdYmx
	 CcoBZ3MgPYy4bW/pV5XkLLnX5d8aMyU0D4agc4Vy0XeNBvwiNi476eTIADmIGCm8lFXqi
	 YvsSEnImyk0XnHLhyeRwGS0mn6Z2w2HKDejfOKljeEigzclHMcLdp6EkDxKfroDCO7hnq
	 dJqyiDLz9NFuv/7flkEjMmSOXQDDYbIVHnnH+/fjAui6m2bbpTC4CRMkeZApwyBUrxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TQ7vMHH+;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83008606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83008606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TQ7vMHH+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E4213C0728F;
	Wed, 16 Dec 2026 14:02:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BD7EC60887;
	Wed, 16 Dec 2026 14:02:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9266E103C192F;
	Wed, 16 Dec 2026 15:02:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429733; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=v1Jzx2iUAjLMkKVHjMin4FIZxvuCVxLsdtn3XPsRLns=;
	b=TQ7vMHH+106QZr79O3wyPX18GPawBNRFDODmJOusRQvDNnk+LMlwGaeYtcakGCNU1MXYUV
	QsRWeb9njrfuGWC9DWpLaKR3wPYV38U8MZmcJNvfoW/ry6L1zAZI4cfoe19j88GSNwiwHr
	wA93O1BgVLK7SxA2Uuh+JUopwaCb/uQCPZz5hhAESMCh1qOb1sBPUMoaadyARwA/wsD+6M
	DGQL7lfUJHeTzP6zFipE4A2M8En7HDmJn6khITfk7UTPJvLT4YDruVpGSljxyrhhgsPb/c
	F6qwvcT7Zmr4GPhaAhqdVx/froexf1q754DsD9ieMuodlVuUC+bdJYFnww8Jww==
Message-ID: <057d3c58-1dc1-49fa-923b-765e583b93fc@bootlin.com>
Date: Wed, 16 Dec 2026 15:02:08 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Arun Iyengar <aiyengar1990@gmail.com>,
 David Laight <david.laight.linux@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
References: <20261213112607.477267-1-wens@kernel.org>
 <20261213112607.477267-2-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261213112607.477267-2-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Chen-Yu,

On 12/13/26 12:26, Chen-Yu Tsai wrote:
> Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> 64-, or 128-bit buses); otherwise hardware behavior is undefined.
> 
> Because stmmac_set_bfsize() is shared across all cores (including 64-
> and 128-bit DMA cores), BUF_SIZE_2KiB must be 16-byte aligned just like
> DEFAULT_BUFSIZE (1536), BUF_SIZE_4KiB (4096), and BUF_SIZE_16KiB
> (16368).
> 
> Previously, BUF_SIZE_8KiB was reduced from 8192 to 8188 (13-bit field,
> 4-byte aligned) in commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size
>> 8191") along with dropping the - 1 workarounds for enhanced
> descriptors, and BUF_SIZE_16KiB was reduced from 16384 to 16368 (14-bit
> field, 16-byte aligned) in commit 8605131747e7 ("net: stmmac: 16KB
> buffer must be 16 byte aligned"). However, BUF_SIZE_2KiB is still
> defined as 2048. As a result:
> 
> - ndesc_init_rx_desc() works around the 11-bit overflow with
>   BUF_SIZE_2KiB - 1 (2047), producing an unaligned RX buffer size.
> - ndesc_rx_set_on_ring() programs a non-zero RDES1 buffer 2 size
>   (RBS2 = 1 when bfsize == 2048, or up to 2047 when bfsize > 2048), even
>   though nothing in the driver programs a valid buffer 2 address in
>   RDES3 for normal descriptors (init_desc3() and refill_desc3() only
>   handle BUF_SIZE_16KiB using an enhanced-descriptor BUF_SIZE_8KiB
>   offset, and ndesc_ops has no set_sec_addr()). Ring-mode RX buffer 2
>   for normal descriptors was therefore already broken, leaving RDES3 at
>   0 or a stale timestamp and risking DMA writes to an invalid address
>   when a frame exceeds RBS1.
> - As Arun Iyengar measured on an Allwinner H616 (Orange Pi Zero 2) [2],
>   even with 2047 programmed into a normal RX descriptor, the 32-bit RX
>   DMA only fills 2044 bytes per buffer: a 2044-byte frame (including
>   FCS) is received in a single descriptor, while a 2045-byte frame
>   spills into a second descriptor.
> 
> Change BUF_SIZE_2KiB from 2048 to 2032 (2048 - 16) so it fits in the
> 11-bit normal descriptor size field and satisfies 4-, 8-, and 16-byte
> bus width alignment across all cores, matching BUF_SIZE_16KiB:
> 
> - Drop the now-unnecessary - 1 workaround in ndesc_init_rx_desc().
> - Remove the broken RBS2 programming from ndesc_rx_set_on_ring() and
>   cap dma_buf_sz to BUF_SIZE_2KiB for normal descriptors in
>   stmmac_setup_dma_desc() so normal descriptors never allocate larger
>   RX buffers or program RBS2 without a valid RDES3 address.
> - Switch norm_set_tx_desc_len_on_ring() from BUF_SIZE_2KiB - 1 to
>   FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047), since TX buffer sizes do
>   not have RX's bus-width alignment requirement and lowering the TX
>   split threshold to 2032 would cause 2033..2047 byte ring-mode TX
>   buffers to spill into an uninitialized TDES3.
> 
> Note that until normal descriptors either cap max_mtu to one aligned RX
> buffer or support multi-descriptor RX, reducing RBS1 from 2047 (2044
> effective bytes on 32-bit DMA) to the spec-compliant 2032 means RX
> frames of 2033..2044 bytes span two descriptors and are dropped by
> ndesc_get_rx_status().
> 
> This patch was inspired by Arun Iyengar's recent patches. The author
> found the referenced manuals and reviewed the bus width alignment
> requirement; the patch and commit message were drafted with Antigravity
> (AI coding assistant) under the author's direction and review,
> compile-tested with W=1 C=1 on arm and arm64, and hardware-tested on
> Rockchip RK3328/RK3399, Amlogic S905D3 (ring mode), and Allwinner
> H6/H616/H618 (chain mode).
> 
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
>     https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-processor-system-technical-reference-manual/mac
> [2] Arun Iyengar, "[PATCH net-next v2 2/2] net: stmmac: dwmac-sun8i":
>     https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf17@gmail.com
> 
> Fixes: 286a83721720 ("stmmac: add CHAINED descriptor mode support (V4)")
> Fixes: 583e63614149 ("net: stmmac: use correct DMA buffer size in the RX descriptor")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Awesome,

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Changes since v1:
> - Remove broken RBS2 programming in ndesc_rx_set_on_ring() and cap
>   dma_buf_sz to BUF_SIZE_2KiB for normal descriptors in
>   stmmac_setup_dma_desc() (fixes Sashiko critical finding on ring-mode
>   RX DMA to uninitialized RDES3)
> - Keep norm_set_tx_desc_len_on_ring() at FIELD_MAX(TDES1_BUFFER1_SIZE_MASK)
>   (2047) instead of BUF_SIZE_2KiB (fixes Sashiko finding on ring-mode TX
>   spilling 2033..2047 B buffers into uninitialized TDES3)
> - Drop inaccurate chain_mode.c/ring_mode.c TX overflow claim from commit
>   message and document the 2033..2044 B single-descriptor RX trade-off
> - Dropped Maxime's Reviewed-by due to code changes in v2
> - Additional hardware testing on more SoCs; moved test details to footer
> 
> Note on BUF_SIZE_4KiB: BUF_SIZE_4KiB (4096) does not need to be changed
> as it is already 16-byte aligned and is an intermediate step rather than
> a hardware descriptor bitfield limit.
> 
> Testing details:
> - Ring mode (RDES1 0x800007f0 = 2032 B, RBS2 = 0): Rockchip RK3328
>   (ROC-RK3328-CC, ROCK Pi E), RK3399 (ROC-RK3399-PC), and Amlogic
>   S905D3 (AML-S905D3-CC, dwmac-meson8b / DWMAC 3.70a).
> - Chain mode: Allwinner H6 (PINE H64), H616 (Orange Pi Zero 2), and
>   H618 (Orange Pi Zero 3).
> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h  |  2 +-
>  .../net/ethernet/stmicro/stmmac/descs_com.h   | 12 ++---------
>  .../net/ethernet/stmicro/stmmac/norm_desc.c   |  4 ++--
>  .../net/ethernet/stmicro/stmmac/stmmac_main.c | 21 +++++++++++++------
>  4 files changed, 20 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index 17cc0dc7e79d..947eac0170aa 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -535,7 +535,7 @@ struct dma_features {
>  #define BUF_SIZE_16KiB 16368
>  #define BUF_SIZE_8KiB 8188
>  #define BUF_SIZE_4KiB 4096
> -#define BUF_SIZE_2KiB 2048
> +#define BUF_SIZE_2KiB 2032
>  
>  /* Power Down and WOL */
>  #define PMT_NOT_SUPPORTED 0
> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> index 9d1a94a4fa49..9ac37f53d556 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> @@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
>  }
>  
>  /* Normal descriptors */
> -static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, int bfsize)
> +static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
>  {
> -	if (bfsize >= BUF_SIZE_2KiB) {
> -		int bfsize2;
> -
> -		bfsize2 = min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
> -		p->des1 |= cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
> -						  bfsize2));
> -	}
> -
>  	if (end)
>  		p->des1 |= cpu_to_le32(RDES1_END_RING);
>  }
> @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma_desc *p, int end)
>  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
>  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
>  {
> -	unsigned int buffer1_max_length = BUF_SIZE_2KiB - 1;
> +	unsigned int buffer1_max_length = FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
>  
>  	if (unlikely(len > buffer1_max_length)) {
>  		p->des1 |= cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> index d19bf7ca4db3..7ba26e319e2b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> @@ -115,13 +115,13 @@ static void ndesc_init_rx_desc(struct dma_desc *p, int disable_rx_ic,
>  
>  	p->des0 |= cpu_to_le32(RDES0_OWN);
>  
> -	bfsize1 = min(bfsize, BUF_SIZE_2KiB - 1);
> +	bfsize1 = min(bfsize, BUF_SIZE_2KiB);
>  	p->des1 |= cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
>  
>  	if (descriptor_mode == STMMAC_CHAIN_MODE)
>  		ndesc_rx_set_on_chain(p, end);
>  	else
> -		ndesc_rx_set_on_ring(p, end, bfsize);
> +		ndesc_rx_set_on_ring(p, end);
>  
>  	if (disable_rx_ic)
>  		p->des1 |= cpu_to_le32(RDES1_DISABLE_IC);
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 033e1a1bd3b6..428f8759b048 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -4186,13 +4186,22 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, unsigned int mtu)
>  
>  	len = mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
>  
> -	/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> -	bfsize = stmmac_set_16kib_bfsize(priv, len);
> -	if (bfsize < 0)
> -		bfsize = 0;
> +	if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_desc) {
> +		/* Normal descriptors have an 11-bit buffer size field and RX
> +		 * DMA requires a bus-width multiple. Cap dma_buf_sz to a
> +		 * single aligned buffer1 (BUF_SIZE_2KiB) since normal
> +		 * descriptors do not program a buffer2 address.
> +		 */
> +		bfsize = min(stmmac_set_bfsize(len), BUF_SIZE_2KiB);
> +	} else {
> +		/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> +		bfsize = stmmac_set_16kib_bfsize(priv, len);
> +		if (bfsize < 0)
> +			bfsize = 0;
>  
> -	if (bfsize < BUF_SIZE_16KiB)
> -		bfsize = stmmac_set_bfsize(len);
> +		if (bfsize < BUF_SIZE_16KiB)
> +			bfsize = stmmac_set_bfsize(len);
> +	}
>  
>  	dma_conf->dma_buf_sz = bfsize;
>  	/* Chose the tx/rx size from the already defined one in the

