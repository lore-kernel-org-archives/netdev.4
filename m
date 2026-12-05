Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475356;
	b=y9spUjldAY0hD4xp1HFsFkC32KUyRNZS4fxcaWxEwAKj5JhrhmVWCyjo/cU19JIJYRVf
	 IMUJgfWi3+eEV6ek+zc4vpmipKnu5sA6Q2M3mQFhkGIEV2mV6LTWYj0gekRyl+WEpZgQc
	 9HpK+KsXTpR/DdSkNg02PDDCvjQpJ0ksofoRZTijQe1erJRnF7h26Wl8bgH027Oz7rufW
	 uohrTRfhzCAmWhQCdjolkeBaEoUTDSdjqD88miNNMA7jRaJmc7u7WBESI9nh4lyF5L3+H
	 EEOaOmxPk6x+QmuIEx6qyqQlWu0lCEQpsGgFdHIcOVQ3R+LW78AIpoDsF1IoVBgx2NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475356;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Z7PiPQkUFlUXYjdHX7GP6wsZdGcHbDNOgfkejLt48rg=;
	b=KYt1yNAhdUKvOYdqIh9L8Bkyq2eOC4IiMkxHY5M/QKqT8F9LwBescHtWZ9dNB144/6iX
	 95R8oO9rdiJmf05X12aWPO95oP+x1aFK2DfpuGutJG2R/14JSswFB9SGf/sIEqa4Q/A03
	 wpa00CD3aJWey8WTpzT9nlleSwbffMDCYkBDByqvqOonl2O2+RFmSZsAisSqxSn4nE804
	 3FBNe/9h1VbL/7GwSjqGm8xGB6hI8D8gE5F56Hyt4DfstDh3zu8QNNcj4dFj1k6Gv2zUu
	 NvQd1hu+HMtKmgUS4lOqhSKecOL6NRW8l9+9UR6khMaW+H900craRkFkUzp2WZ7kiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GO8NsO7C;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7017B606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 12:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7017B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GO8NsO7C
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3067A4E41874;
	Sat,  5 Dec 2026 12:55:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DB40760766;
	Sat,  5 Dec 2026 12:55:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9839411EA03DE;
	Sat, 05 Dec 2026 13:55:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796475350; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Z7PiPQkUFlUXYjdHX7GP6wsZdGcHbDNOgfkejLt48rg=;
	b=GO8NsO7CIA9ZFrBlbe8myRPpOHq53GiQEs8ac/h9INZdbeg7mCA8vL2iHlhStoOm4qvgIf
	ZyxlSBwiFCbO/FYzdFGPTD5Yd6jNyOk9KUhBmIFJL1KwAEJjjamxBroiAoNU1MQR6Dem2k
	/GeStX0INZrUGeMjZJZ6M0fE6YOG+aFQ1P0hD9S/8MrpQOoqAw5tQ/VX40JUfV2lh+kbSe
	0KeqjTH1BMVsZl4rgbSKhpRMA1QkNQZDm7FmyNW3/KCf8wS+Wf3y62CJT/8Wdai7Dumhz9
	ElJKabC76kznWfWEiRElDOPnnzzldFfpqJZCbt6Q1hpvMKTVervX2hJHLEdqbA==
Message-ID: <8527aaa2-bf9b-48bc-89a8-771f03cc18c7@bootlin.com>
Date: Sat, 5 Dec 2026 13:55:42 +0100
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
Subject: Re: [PATCH net] net: stmmac: xgmac: fix disabling flexible PPS output
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Jose Abreu <Jose.Abreu@synopsys.com>, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261205092716.17734-1-jjc@jclark.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261205092716.17734-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi

On 12/5/26 10:27, James Clark wrote:
> On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), disabling PPS
> output 0 with PTP_PEROUT_REQUEST leaves about 15 pulses a second on the
> pin instead of stopping it.
> 
> In the XGMAC register MAC_PPS_CONTROL, bit PPSEN0 selects what bits 3:0
> mean. When PPSEN0 is set, they are PPSCMD0, a command to the flexible
> PPS logic. When it is clear, they are PPSCTRL0, the frequency of output
> 0 in fixed PPS mode. The disable path in dwxgmac2_flex_pps_config()
> clears PPSEN0 and then writes the stop command (0x5). The MAC reads
> this as PPSCTRL0 = 5, so output 0 switches to fixed mode at that
> frequency setting.
> 
> Set PPSENx when disabling, as the enable path does. Commit 520cf6002147
> ("net: stmmac: fix disabling flexible PPS output") made the same fix
> for dwmac5 after the XGMAC code was copied from it.
> 
> Fix tested on the DE25-Nano.
> 
> Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> I used an LLM coding assistant to help prepare this patch.
> 
> This can be tested on the DE25-Nano using the FPGA design at
> https://github.com/jclark/de25-nano-debian, which connects periodic
> output channel 0 to pin 6 of JP1.
> 
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 6b2bfc241109..c43e8c597a09 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1171,6 +1171,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  
>  	if (!enable) {
>  		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> +		val |= XGMAC_PPSENx(index);
>  		writel(val, ioaddr + XGMAC_PPS_CONTROL);
>  		return 0;
>  	}

