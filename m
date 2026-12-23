Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034228;
	b=RMA02M8tryDT7i3fcekWzHrFYqVgKHvho9B4XrO4PRhP/bMrmUGnhp2remMqbQ9sDkwV
	 ApESnYHijeoTN3FexEn1xYRtqgdCI93ckpVmAMGYLB48NYoQTa/a9YNuufIxTce10SdaR
	 +8fCD4jLf+/vZZ9h85/zhZ42cWN29TMoedCScSXfFFZZnQFDv7vZTJWKB1VKCu5I1/vV9
	 tHLm+AUcPpebk3t/H9d2b7A6V4Lcs3W94al4W2Nnofikj8ZzW5NBkOYQpZtlAJLcGkxm/
	 0XENgDe4Z8kKQENbUkJ3d2s48WJpLtf6FBd2tuLEcoNqOFL2cqtJvPiihqCyflff+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034228;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=+2ls7gvNKGpZVVKcVqeYzn+dn2Dm+OcUAx+QDHMnUEg=;
	b=ALhc7rowOJz8OAoO8QZBE6jeU8qfmPV1+soBGMAAMFpJc8w4cO2S1QYYqJwWqAlX1Rnv
	 bQJPc7E1CyELOGN870dhrBni/OchTVlApelvV1EWZu/IugH/0qkdBAQ8b7+p9xzmikyA/
	 fSsHmYmIL5mTfaGBsWyceH4Jq/D8biL0nlOE4EPEzjVPmI+1yzP7GbXL/e417QUfWK/Al
	 RZa3D1itYAdVFAv9W2MwCaNiAOB8YriEHl+w/oc9aKt3Y14x9/MfUndKfucTb+9ICdLhx
	 DEsPiNlxsK5s4zEQahOPwEhuNCQLtBwmj3l1++FBqfrnQmWyBsNJTphiFTOjQJE8GRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y6FWdMKC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC65606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y6FWdMKC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7F203C0D608;
	Wed, 23 Dec 2026 13:57:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0F39F6088F;
	Wed, 23 Dec 2026 13:57:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 423F3103C1210;
	Wed, 23 Dec 2026 14:56:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798034223; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=+2ls7gvNKGpZVVKcVqeYzn+dn2Dm+OcUAx+QDHMnUEg=;
	b=y6FWdMKCGU5quKYDUschaYlhYvZ7lxJEJtLcn9OIZpj6mzVzKbBzoS12fSznZ0HS6o5ylr
	qI3gWuhSu88kSwfNN6ziqV531pTiRV7t2NCju2GxMokdV3xanvBY3dYZnWO/iuXhs8rWKT
	YHqEYIa94Bms32+jManl8uWVcopZRfoA7w1Sz2JasnLLd+jNu4DTcTIUP/AQJQFuVcYa0i
	YUWVPFOQFswPundGT2V0/axY9xV9h+73aT0DocXDXWCDt91XYRwemrdBX1Ypr3DqxYqWfg
	R8QXX7iPO+02tKMMjO3nDQiIkKupAU1kFSzV9iKpyWSOQzm3NJZwfzcpHU3Rkg==
Message-ID: <b06dbb2f-d0f1-418b-88a6-4c1554b94c26@bootlin.com>
Date: Wed, 23 Dec 2026 14:56:57 +0100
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
Subject: Re: [PATCH net RESEND] net: stmmac: fix TX ring use-after-free during
 XDP reload
To: wen.yang@linux.dev, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Kurt Kanzenbach <kurt@linutronix.de>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
References: <20261222053801.145181-1-wen.yang@linux.dev>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261222053801.145181-1-wen.yang@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/22/26 06:38, wen.yang@linux.dev wrote:
> From: Wen Yang <wen.yang@linux.dev>
> 
> stmmac_xdp_release() frees the descriptor rings  whiile the netdev is
> still up. It calls netif_tx_disable before stmmac_disable_all_queues,
> hrtimer_cancel, and stmmac_free_irq, so a concurrent stmmac_tx_clean
> or stmmac_tx_err can call netif_tx_wake_queue after the  queue was
> stopped. stmmac_xmit() then writes the freed tx_q->dma_tx in
> dwmac4_setr_addr()/dwxgmac2_set_addr().
> 
> Move netif_tx_disable() after NAPI, tx timers and IRQs are stopped,
> and wait for in-flignt XDP redirects before freeing the rings.
> 
> Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
> Signed-off-by: Wen Yang <wen.yang@linux.dev>
> Cc: Kurt Kanzenbach <kurt@linutronix.de>
> Cc: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>

I was able to reproduce the issue, this works :)

Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 889e3975fe1c..e4d243ada248 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -7354,9 +7354,6 @@ void stmmac_xdp_release(struct net_device *dev)
>  	struct stmmac_priv *priv = netdev_priv(dev);
>  	u8 chan;
>  
> -	/* Ensure tx function is not running */
> -	netif_tx_disable(dev);
> -
>  	/* Disable NAPI process */
>  	stmmac_disable_all_queues(priv);
>  
> @@ -7366,6 +7363,12 @@ void stmmac_xdp_release(struct net_device *dev)
>  	/* Free the IRQ lines */
>  	stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
>  
> +	/* Ensure tx function is not running */
> +	netif_tx_disable(dev);
> +
> +	/* Wait for in-flight XDP redirects */
> +	synchronize_net();
> +
>  	/* Stop TX/RX DMA channels */
>  	stmmac_stop_all_dma(priv);
>  

