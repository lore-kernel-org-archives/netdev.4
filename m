Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749935;
	b=bV4dzcS06M5Z86EZz568spKOH9Yzz4ZRJqbiBH3wYaQ2ZHfs2YTAYYCv3nPbSy5CxbI4
	 BpkQahUlFiUMcqf3tZxDRHEkTyhyOCm1+I6MOKxOpgLU8lRMaD5By2zFTcdaeBGZebQji
	 N/fM9UuXJDIhrAJ9+n9EezB9MOSonnUU3iqmjerS20oySa3LIEV22wfcNBQkEtxt0JQhP
	 MammNMQz7UKcH9tSL6vtReOXSSWHc8PENHF0DNH7dzyq52wn9xl6q2mTN/WosQDwpKSA0
	 c1/ZBq1+A4auXUGE4r37073lNLxX8Cqlk0JGzcZn76lC8k/wRAhGzh8+kQkC6yGswLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749935;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=HH425Jpiv/hR4h28Dm2+URKxJCqNNE1z7FPG5w5o2MI=;
	b=LiLlj41z2sALVr4bllT2990s604sSQ4MKaOX+DcyhYw9XqOFFhnAfOdBjl5jN6wNd0Qt
	 TmUH7vowEVJJGWwTbhybfLdIR8/3BeKfPqbU0FPTaDYDT8N0axU3wTe+h4toPz9DCxwMo
	 2oo3sgdOqznSz3RY13UrrPAH/e4q0svqyS4SCYIfEEt3oYcY4XFTDx+7C9pT7GWF3TBob
	 +k6k53yHs4siiCOS5neOozhUu1rYBL3Zhd+Q8+L1O69yXo6YcOic0ncmfDQhOXoyg8inJ
	 /+acVU7c7p0T+F2YpmuJxzfR7pcZ65uEB2xr+YBP6jDnp5Ud3gzpR48zhgvgrSYq8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vYzYIWSC;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831EC606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vYzYIWSC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 948FD1A19D0;
	Tue,  8 Dec 2026 17:12:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 55BC060259;
	Tue,  8 Dec 2026 17:12:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0837E11ED0034;
	Tue, 08 Dec 2026 18:12:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796749931; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=HH425Jpiv/hR4h28Dm2+URKxJCqNNE1z7FPG5w5o2MI=;
	b=vYzYIWSCABc5CyAaPOpfyEugkXOyvj5bIcjzY+1G6+tuwzlWcsgbtetDPgV8A2Xoj3iqLS
	zdusDVFGPn8xQ/1mgRvZSL5ruDbeMxp7ixKDJ0eiiG+7QOQjq73Rpb2sALoP31qBZi4PCz
	AYbQiKIKtzIdxcupPG44TbjkBOta6neoCBNiAy+uGF5Llaq6P/9POPnLpoZ7nXxH5jf924
	yfoMgfbAE1Rv7wksAMai5hJ6Ijk0GFMmNPmGiFvY7IBUUwMvrSD6x/dONAylFn/MG8PVKS
	IGChgMQffBkgUbrLM13iWOldySjpXoDWsiVvxbhEzLe5MNCEYf91BhsPENXlRQ==
Message-ID: <93e351e3-5a91-4725-bfa8-1bd0920964e6@bootlin.com>
Date: Tue, 8 Dec 2026 18:12:01 +0100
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
Subject: Re: [PATCH net-next v2] net: stmmac: rk: Fix clock reference leak on
 probe failure
To: Wanhui Fu <fuwh1120@163.com>, heiko@sntech.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 david.wu@rock-chips.com
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261203024525.586218-1-fuwh1120@163.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261203024525.586218-1-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/3/26 03:45, Wanhui Fu wrote:
> rk_gmac_clk_init() acquires a clock reference using of_clk_get().
> If the subsequent platform init callback fails, stmmac_dvr_probe()
> returns without calling rk_gmac_exit(), leaking the clock reference.
> 
> Fix this by using devm_get_clk_from_child() and removing the
> explicit clk_put() from rk_gmac_exit().
> 
> Found it by self-developed static analysis tool and compile-test
> passed.
> 
> Fixes: fecd4d7eef8b ("net: stmmac: dwmac-rk: Add integrated PHY support")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Sashiko noted there are other leaks like that, let's deal with those separately.

Thanks,

Maxime

> ---
> Changes in v2:
>  - Change to net-next. Thanks, Maxime!
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> index a37df5767d84..67561252224a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> @@ -1168,7 +1168,8 @@ static int rk_gmac_clk_init(struct plat_stmmacenet_data *plat)
>  	}
>  
>  	if (plat->phy_node && bsp_priv->integrated_phy) {
> -		bsp_priv->clk_phy = of_clk_get(plat->phy_node, 0);
> +		bsp_priv->clk_phy = devm_get_clk_from_child(dev,
> +							    plat->phy_node, NULL);
>  		ret = PTR_ERR_OR_ZERO(bsp_priv->clk_phy);
>  		if (ret)
>  			return dev_err_probe(dev, ret, "Cannot get PHY clock\n");
> @@ -1637,14 +1638,10 @@ static int rk_gmac_init(struct device *dev, void *bsp_priv)
>  
>  static void rk_gmac_exit(struct device *dev, void *bsp_priv_)
>  {
> -	struct stmmac_priv *priv = netdev_priv(dev_get_drvdata(dev));
>  	struct rk_priv_data *bsp_priv = bsp_priv_;
>  
>  	rk_gmac_powerdown(bsp_priv);
>  
> -	if (priv->plat->phy_node && bsp_priv->integrated_phy)
> -		clk_put(bsp_priv->clk_phy);
> -
>  	reset_control_put(bsp_priv->phy_reset);
>  }
>  

