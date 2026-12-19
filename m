Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667175;
	b=AjdTyS/tW8qOKekrMJ5lElg1F2uJEl1O3rTOJSj/a40mQFUgWQjj0wUAMYyRhEHOC8JY
	 v+6LyCRoXcDpGbXK1fzDg9C6zCMsuqLzMV6uuzN/WBthqfu/onWBr2CYvsrDPM6uOkple
	 yZeNGUq9vp8lNjym94NfHb8CqYxDQQl6ZKRQe/xbN0p7dDSWmrito4HtiARTj/weD4ngi
	 cHMvIz/hcwCoLu6DkkcwV14rI0wt2AJ1DPTm1uHmWne91w0SiIjAYRAaE5Gopwuq7Pbar
	 P9Kd9Eot1fUmCIii0TDM8X5Agx5EXfZ3cyMbKETGdyB2MAMZV1QDEXiK7hb0BGfFmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667175;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=zEbLnWtHMA2t6w2TJNGiL2TupNnumo31iM0MiuH4GnA=;
	b=jn/VxIXJkcraY3Bn79FZuMIZdY7tSVcCzcAamKAgN5S7F4S1I17CcMjlea8pXbdomc2f
	 AxmigaPGB2++gFL+TrDXhBVv82JFTUk8tOBmSkriqBm9tPJvsav8a2VW6yJJHAqwlX5DG
	 PPc/xZLyeQKhQZxXV4O4P3WAJTSf6YNgVrp2pJjdeEQ/Izlxx+8iHpfqnLOuII1Ng6TLn
	 AuAowZ6V4823CI8q98X61fEIngNqOhtHdhdlhfXUVxMDlHB/RQd/iEHa3v7qgqlMLLF51
	 S/oOKFyMIvBCKOi8jHCleZ5bSU2mebqiV35AqBfvN2ZkgKHljN4aC960vyztPWCp/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M59zeV0e;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD98606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M59zeV0e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8C3E4C10B46;
	Sat, 19 Dec 2026 07:59:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C4816088C;
	Sat, 19 Dec 2026 07:59:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07DE3103C1006;
	Sat, 19 Dec 2026 08:59:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797667171; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=zEbLnWtHMA2t6w2TJNGiL2TupNnumo31iM0MiuH4GnA=;
	b=M59zeV0eKLEHT9uinwdGWeK9uM8lxEWF/HRTD24SUkbLlIGQ1KuxWG3E3W2SH5ZI/2RsJY
	B8znzDnw7e/HiUnnP/WO2lr99PsxpRP+Dh9xRQ5ljzA0vlnxQzx1Vi+flTXLUjJrPrREgR
	W36kUeCVP67XPuqKLICmaliayaXDo65YTzrtNm3F1M1cy5uaaik9JZh7nU7KAVb66+ztv+
	YKex7+NuULXbpDlJ7UbVTLGJG12VnebJEh5kJUgsNloH1yrTWMCTg65+idpA4X5Arqeit0
	5sCzL+Zf5+kqTBB+8sKL7PMt3R2fshkrI8F2c+w60VkG+J0oR+q5TRez1ix6YA==
Message-ID: <9b70b9ea-b4aa-4a95-9078-f29dce0d93a2@bootlin.com>
Date: Sat, 19 Dec 2026 08:59:27 +0100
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
Subject: Re: [PATCH net 6/6] net: stmmac: dwmac-sun8i: Bump TX threshold on TX
 underflow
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
 <20261214173815.1457826-7-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-7-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/14/26 18:38, Chen-Yu Tsai wrote:
> In sun8i_dwmac_dma_interrupt(), EMAC_TX_UNDERFLOW_INT returned
> tx_hard_error instead of tx_hard_error_bump_tc (unlike dwmac_lib.c).
> When operating in TX threshold mode, a TX FIFO underflow therefore
> caused stmmac to tear down and flush the TX ring via stmmac_tx_err()
> without ever bumping priv->tx_threshold, leaving TX stuck at the initial
> 64-byte threshold and repeatedly underflowing on multi-descriptor
> frames. In addition, EMAC_TX_UNDERFLOW_INT was left masked in
> EMAC_INT_EN, so underflows without a coalesced TX completion interrupt
> were not serviced promptly.
> 
> Enable EMAC_TX_UNDERFLOW_INT in sun8i_dwmac_dma_init() and return
> tx_hard_error_bump_tc on EMAC_TX_UNDERFLOW_INT (without masking a
> concurrent EMAC_TX_TIMEOUT_INT hard error).
> 
> Triggered during jumbo frame TX threshold-mode testing on Allwinner
> H616 and identified by a coding agent audit; drafted with Antigravity
> (AI coding assistant) under the author's direction and review,
> compile-tested with W=1 C=1 on arm and arm64, and hardware-tested on
> Allwinner H616/H618.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Testing details:
> - Allwinner H616 (Orange Pi Zero 2) and H618 (Orange Pi Zero 3) booted
>   with snps,force_thresh_dma_mode: verified EMAC_INT_EN = 0x00000111,
>   hardware TX underflows stepping q0_tx_threshold from 64 -> 128 ->
>   192 -> 256 -> 320 (clamping EMAC_TX_CTL1 = 0x40000300) during 32 MiB
>   SHA-256-verified TCP transfers, and zero stmmac_tx_err() calls or TX
>   stalls.
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 7c9ef7bb759f..a6ef64f0be0a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -324,7 +324,8 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
>  static void sun8i_dwmac_dma_init(void __iomem *ioaddr,
>  				 struct stmmac_dma_cfg *dma_cfg)
>  {
> -	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);
> +	writel(EMAC_RX_INT | EMAC_TX_INT | EMAC_TX_UNDERFLOW_INT,
> +	       ioaddr + EMAC_INT_EN);
>  	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
>  }
>  
> @@ -493,14 +494,16 @@ static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
>  	if (v & EMAC_TX_BUF_UA_INT)
>  		x->tx_process_stopped_irq++;
>  
> -	if (v & EMAC_TX_TIMEOUT_INT)
> -		ret |= tx_hard_error;
> -
>  	if (v & EMAC_TX_UNDERFLOW_INT) {
> -		ret |= tx_hard_error;
> +		ret |= tx_hard_error_bump_tc;
>  		x->tx_undeflow_irq++;
>  	}
>  
> +	if (v & EMAC_TX_TIMEOUT_INT) {
> +		ret &= ~tx_hard_error_bump_tc;
> +		ret |= tx_hard_error;
> +	}
> +
>  	if (v & EMAC_TX_EARLY_INT)
>  		x->tx_early_irq++;
>  

