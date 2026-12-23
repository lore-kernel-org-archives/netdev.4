Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023215;
	b=CY6VZZEwq8GLupaU/5oO+C3yEi5bMyJRoHaMxMrCeKFoNIWMB6HbFENqsJvlwaY1BDKU
	 k2XnHj0pb4wNT30yw2kDchWk66K4pGBxHSjK3GgtMpSztrBfArj4802rydD6ubAAKavpc
	 afJtccMg6cnHL/49G13IzzxVgsm2q9R7eM4nTQipQWLWs30HYhj04MR4cCStj2sfm2LZC
	 2AWHH0R1OTR/fVLbCBeDN2Ed4nxu18BjuPJ5cnwNk1dbjR5p0Hqqkx/q9ED+KJHPEg/hk
	 uhwoJoB0nrpB38JnhbuVDuy07ekqPi6P4ngTDdEW4DrlIBVr2y5YcNXHFG0URJnUNhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023215;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=384pkbUqKbBGjEGDKTBbW2xWswS+/HZRUd6BaPoS/eU=;
	b=QRuruQdsFkY0Cg28YrRveGPJ1Erifwak4T6yOUttuTcF+eNL/TrCZ2gnaCIg443wRI2o
	 gZUs8Y+02LuHk+6eD6SNni8kayfJ7W8oJaqqLe8w4UE5YXSRV1Y/4xZXtbdMe6+2o1fIC
	 owZqI1TIzgc3iFlvnP2Jn3oDL8jaAH3WfXPI+gOEpPy6WZ5TZ/DdBeMTr0t1sUZghwWb8
	 ch9jg+6oSgdXi0XECwh+v9zXP6uClobhVZybJXCJGAzZ5FSNFlxVD6mCqaXM70hoEoCLi
	 QzYPtWPibR90RhpTOHJMIyOLJ5DMowsrvZdYqMLRF5E2Utd5cs9/K2tW2jA+NKc8xww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="PaWgKxJ/";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E26F606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 10:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E26F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PaWgKxJ/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 68C3E1A1BBE;
	Wed, 23 Dec 2026 10:53:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2B9C46088F;
	Wed, 23 Dec 2026 10:53:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 66DB7103C100A;
	Wed, 23 Dec 2026 11:53:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798023210; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=384pkbUqKbBGjEGDKTBbW2xWswS+/HZRUd6BaPoS/eU=;
	b=PaWgKxJ/Ihx6amMHWZoFkd6FpcKgmckxGuoAlv6BP4pVnMyXram5iIDZwUTpHgb+LG4sYo
	jAT0d+OQC7bLj53eq4iX2GRJNkBUX2n8L+ryq6P2BUopMMT+SQveQ57vcTpve332S8fj6A
	kPlkg/IyzuLqc6YObmGaCaWsNo/EnBEWMvpX5dqKUFpmKfhhceP8y4n4fc59Hl5RS5zAWQ
	yo7SRA4HPk3HDLWBk4QxGhS//I1BOi+jMnn7O5FChLopa3v4Mmz/Cs6WNy3cIozwWWQzJJ
	X+1QFfmaO+rZygC2A5Ro8IjnaghZ65u9QjdXRurMMAnDKVww1iBf1qjSBcYuVA==
Message-ID: <4667e6e5-410f-42d3-bd69-99060647f0ee@bootlin.com>
Date: Wed, 23 Dec 2026 11:53:20 +0100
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
Subject: Re: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer
 is pending
To: charjenkins@tesla.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sasha Levin <sashal@kernel.org>, Johan Alvarado <contact@c127.dev>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Christian Marangi <ansuelsmth@gmail.com>,
 "Nazle Asmade, Muhammad Nazim Amirul"
 <muhammad.nazim.amirul.nazle.asmade@altera.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Charlie,

On 12/23/26 05:47, Charlie Jenkins via B4 Relay wrote:
> From: Charlie Jenkins <charjenkins@tesla.com>
> 
> Commit d21a374995df ("net: stmmac: raise TX completion interrupt at the end
> of an xmit burst") sets the IC bit on the last frame of every xmit burst.
> Traffic that is sent one frame per xmit then gets an IC on every frame and
> tx-frames coalescing no longer has any effect. Without coalescing, these
> extra interrupts can start starving other processes.
> 
> If the TX coalescing timer is already pending, a TX clean is guaranteed
> within tx-usecs, so the end-of-burst IC is not needed. Only set it when the
> timer is idle. A frame sent after an idle period will complete immediately.
> 
> Fixes: d21a374995df ("net: stmmac: raise TX completion interrupt at the end of an xmit burst")
> Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
> ---
> On my hardware with a udp/tcp mixed workload:
> 
>                                pkts/irq   pkts/ic
>   Before d21a374995df           24.20      24.41
>   After d21a374995df            2.22       2.11
>   After this series             8.23       6.18
> 
> Before commit d21a374995df ("net: stmmac: skip end-of-burst TX IC while the
> TX timer is pending"), the IC rate was close to the default tx-frames
> setting of 25. After it, every burst raises its own interrupt, one for
> every ~2 packets here, and one per packet for traffic that is never
> batched.
> 
> This series is a middle ground. Packets sent while the TX coalescing timer
> is already pending are coalesced, while a packet sent after an idle period
> still raises an interrupt and completes promptly.

There's still the possibility that this regresses the BBR use-case that
d21a374995df fixed though ?

If we want to even things out even further, I think we could lower the default
value for the tx coalescing to something like 1ms now.

The value of 5ms that was problematic for Johan came from another performance
regression on ipq806x, reported by Christian [1]. However, this problem has
been solved since then by Nazim [2], I tested on ipq806x and indeed the perf
regression is gone on ipq806x even with a 1ms coalescing timer.

I haven't tested BBR with this series though, but it'd make sense to lower
the default timer to 1ms alongside this change.

[1]: https://lore.kernel.org/netdev/20231018123550.27110-1-ansuelsmth@gmail.com/
[2]: https://lore.kernel.org/netdev/20260529064659.32287-1-muhammad.nazim


Side note, you're missing the tree name in the patch, please follow this :

https://docs.kernel.org/process/maintainer-netdev.html

net-next is closed for now, it'll re-open in 2 weeks, please re-send at that moment.

Thanks,

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 20 +++++++++++++++-----
>  1 file changed, 15 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 296ada1990f90..2b6c91dae3b71 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -3372,18 +3372,24 @@ static int stmmac_init_dma_engine(struct stmmac_priv *priv)
>  	return ret;
>  }
>  
> +static struct napi_struct *stmmac_tx_napi(struct stmmac_priv *priv,
> +					  struct stmmac_tx_queue *tx_q)
> +{
> +	struct stmmac_channel *ch = &priv->channel[tx_q->queue_index];
> +
> +	return tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
> +}
> +
>  static void stmmac_tx_timer_arm(struct stmmac_priv *priv, u32 queue)
>  {
>  	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
>  	u32 tx_coal_timer = priv->tx_coal_timer[queue];
> -	struct stmmac_channel *ch;
>  	struct napi_struct *napi;
>  
>  	if (!tx_coal_timer)
>  		return;
>  
> -	ch = &priv->channel[queue];
> -	napi = tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
> +	napi = stmmac_tx_napi(priv, tx_q);
>  
>  	/* Arm timer only if napi is not already scheduled.
>  	 * Try to cancel any timer if napi is scheduled, timer will be armed
> @@ -4707,7 +4713,9 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
>  		set_ic = true;
>  	else if (!tx_coal)
>  		set_ic = false;
> -	else if (!netdev_xmit_more())
> +	else if (!netdev_xmit_more() &&
> +		 (!hrtimer_active(&tx_q->txtimer) ||
> +		  napi_is_scheduled(stmmac_tx_napi(priv, tx_q))))
>  		set_ic = true;
>  	else if (tx_packets > tx_coal)
>  		set_ic = true;
> @@ -5014,7 +5022,9 @@ static netdev_tx_t stmmac_xmit(struct sk_buff *skb, struct net_device *dev)
>  		set_ic = true;
>  	else if (!tx_coal)
>  		set_ic = false;
> -	else if (!netdev_xmit_more())
> +	else if (!netdev_xmit_more() &&
> +		 (!hrtimer_active(&tx_q->txtimer) ||
> +		  napi_is_scheduled(stmmac_tx_napi(priv, tx_q))))
>  		set_ic = true;
>  	else if (tx_packets > tx_coal)
>  		set_ic = true;
> 
> ---
> base-commit: 8092f60a2062c617212ef365fc78259a89286a02
> change-id: 20261221-stmmac_burst-de28b76f9d71
> 
> Best regards,
> --  
> Charlie Jenkins <charjenkins@tesla.com>

