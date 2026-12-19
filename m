Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666957;
	b=fhncKiw14RMP38EeiO2oti53aFRM3D8YHC/Zh6orlwVQfyfvbV5yWDPVkaXMQR9qdR2z
	 oCD2tqqre7Sovsi6NHg10ZOkED3VymaCe6F8uYJgAezsoCw8TqK2Avx+fF7Dphu86k7wP
	 grH0k+dVN9d095eBbTXcK6IMqZ8TmCL97hTfDSvQgOlZRLOSeHVO70t9n/cGVpWW3YdTB
	 XeefFFtK2UjWdawS8vrXnzTWz4auKHtJof45STic2DI8XHxopkVorUoqXcL5iUJvI9QEz
	 R3PZAZOQteDDwYHcqanRwxV//vONxEEuiOYby/Di+yrZYNrPLDU08bH1OQVGnMcfP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666957;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=U+232B3m0sHgajPtLnwZckN2CMU6rg7uRffN0WPq+L4=;
	b=fCHJhKyj90KLSKgciQB9qCXnqY6SO/iIEMkVZTqLXXOJPMMQUUOLws8maJ2qSuro5eye
	 c+h/SI+PHlGUOpnkMklDtmO3Sm8ize6zWR2WmVjUtzPyGMZpHbMZqxkB9xnSbYq/S8Kh8
	 NmgKPs2Flo8zaq7iR1mO0q9TMDH2pUYpwaKj/fljwhQp8nE0r8wfOCsSWGrp8HeYCXju9
	 Yv0Uo2nJKJCI7OonEDxd9jGKnM61GQZfMlPPtcJBg2rKTRBldTtYQL6Ig8ks12RvWSZ2b
	 GQoIwlUwHcgpOPHv42MmUNqkgktN1KMYvghFvblPAylFBjbEq31n95sbSFcK73qCiMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UF3TwAJh;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C2E606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C2E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UF3TwAJh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E4D8C4E41A3F;
	Sat, 19 Dec 2026 07:55:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B8C906088C;
	Sat, 19 Dec 2026 07:55:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1EBFD103C1006;
	Sat, 19 Dec 2026 08:55:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797666953; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=U+232B3m0sHgajPtLnwZckN2CMU6rg7uRffN0WPq+L4=;
	b=UF3TwAJhKKYPaNwZKWIPygw1/XpwWEiu+dBUlxWddj+4WMZI9GgLbDHH3bCgdgRGXAbzMO
	yCT0HaTKXjsnZRNTZl1g7KmAB0zi+4r1LLA+NadFN0Z06EB0kPwWnX+zCDH1YWY8tICCt8
	0hQILLaGPmK4RuwHDTjZPy3e0D+RmOHtjf7GO51G2c8z+SUE3UoGJKP0b8TJ//A1ywKiax
	RvziAOyVURnyNlfq40PR5gNOhUaUwtJtRgLHQq+YXh2990r2L1NuGMzlkc1luRWNTLVwad
	uO0I9+MnscfiuMVKPZGpyIBmt5ZiNmdZO6TFjgQvkIzmgvf5fFP3VzASDuAWNQ==
Message-ID: <7b036d6e-d4ac-4ab8-a110-d5a6ad10e5f9@bootlin.com>
Date: Sat, 19 Dec 2026 08:55:49 +0100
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
Subject: Re: [PATCH net 4/6] net: stmmac: Resume TX DMA after underflow in
 stmmac_bump_dma_threshold()
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 LABBE Corentin <clabbe.montjoie@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-5-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-5-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/14/26 18:38, Chen-Yu Tsai wrote:
> Per the Synopsys DWMAC manuals (STM32F4 RM0090, Arria 10 TRM) and the
> Allwinner H616 User Manual (v1.0, EMAC_TX_DMA_STA bits 2:0), a TX FIFO
> underflow transitions the TX DMA engine into the SUSPEND state. After
> clearing the underflow status bit, DMA remains suspended until software
> issues a transmit poll demand (DMA_XMT_POLL_DEMAND / EMAC_TX_DMA_START).
> 
> When a DMA interrupt handler reports tx_hard_error_bump_tc,
> stmmac_dma_interrupt() (and stmmac_msi_intr_tx()) only calls
> stmmac_bump_dma_threshold(), which updates the TX threshold register
> without issuing a poll demand (and returns early without touching
> hardware once priv->tx_threshold exceeds 256). Already-queued TX
> descriptors can therefore stay stalled until a new packet is
> transmitted or the TX watchdog fires.
> 
> Call stmmac_enable_dma_transmission() at the end of
> stmmac_bump_dma_threshold() (including when the threshold is already at
> its maximum) so TX DMA exits SUSPEND.
> 
> Discovered by an AI code review agent inspecting the hardware manuals
> and driver code, and reproduced at runtime on Rockchip RK3328 with
> snps,force_thresh_dma_mode (where a TX underflow during a finite 32 KiB
> TCP burst stalled TX DMA in SUSPEND for 208.5 ms until a TCP RTO fired;
> with this fix, TX underflows resumed immediately with zero RTO stalls);
> drafted with Antigravity (AI coding assistant) under the author's
> direction and review, compile-tested with W=1 C=1 on arm and arm64, and
> hardware-tested on Allwinner H616/H618 and Rockchip RK3328.
> 
> Fixes: a08070acd43a ("stmmac: fix Transmit Underflow error")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Testing details (with snps,force_thresh_dma_mode):
> - Live A/B reproduction on Rockchip RK3328 (ROC-RK3328-CC, DWMAC1000,
>   1 Gbps) sending finite 32 KiB TCP bursts to Orange Pi 5 Plus (non-
>   stmmac peer) with tcp_early_retrans=0 and DRAM contention:
>   - Before this fix (unpatched next-20261211 b9e6e52465c9): 1 hardware
>     TX underflow (mmc_tx_underflow_error 10 -> 11 at q0_tx_threshold =
>     320) froze TX DMA in SUSPEND, causing a 208.5 ms stall on burst 212
>     (total 253.9 ms, TcpExtTCPTimeouts 0 -> 1, TcpRetransSegs 26 -> 33).
>   - With this fix: 3 hardware TX underflows (mmc_tx_underflow_error
>     1 -> 4, q0_tx_threshold 128 -> 320) across 1200 x 32 KiB bursts
>     produced 0 stalls (>50 ms), TcpExtTCPTimeouts = 0, and clean fast
>     retransmits (TcpExtTCPFastRetrans 1 -> 4).
> - Allwinner H616 (Orange Pi Zero 2) and H618 (Orange Pi Zero 3,
>   dwmac-sun8i): 32 MiB SHA-256-verified TCP transfers triggered
>   hardware TX underflows stepping q0_tx_threshold 64 -> 128 -> 192 ->
>   256 -> 320 with zero stmmac_tx_err() calls or TX stalls; ftrace on
>   H618 confirmed sun8i_dwmac_enable_dma_transmission() running from
>   stmmac_bump_dma_threshold() on both the threshold-bump path and the
>   > 256 resume-only path.
> - Rockchip RK3328 (ROCK Pi E, DWMAC1000): 32 MiB SHA-256-verified TCP
>   transfer triggered a hardware TX underflow (mmc_tx_underflow_error =
>   1, q0_tx_threshold 64 -> 128, DMA CSR6 0x00002902 -> 0x00006902) with
>   zero stalls or errors.
> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index c40a4484c6c2..89ea9b443260 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -2830,7 +2830,7 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
>  	u32 thresh = priv->tx_threshold[chan];
>  
>  	if (unlikely(thresh == SF_DMA_MODE) || thresh > 256)
> -		return;
> +		goto resume;
>  
>  	thresh += 64;
>  
> @@ -2840,6 +2840,13 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
>  		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
>  
>  	priv->tx_threshold[chan] = thresh;
> +
> +resume:
> +	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
> +	 * sun8i EMAC until a transmit poll demand is issued after clearing
> +	 * the underflow status bit.
> +	 */
> +	stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);
>  }
>  
>  /**

