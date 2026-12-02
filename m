Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237798;
	b=3/6kRoREMPTLtESjrkHY9gOXKN8VChqIa7gdlwtojZniWT0RRaRpY8K9FQHMw9NiPvBd
	 u/lJ6p5Pzbu/p1ydYByk4iS6v7/un8BW3GwvkXJziOvXYy1CiPFenH40LbDA41bmvsbEw
	 dZqDupdB7Yo2asz+dlqWYuWkAksfE6El2Gc8m4tppdgnAKeZfWU9QjwWwZN8Af+rXpC71
	 rU0iMzAB4ML5fmJO1bMLQA/0/E8omGahhh5Be+Ru7LNmFuW+/Qxrrpo3vXlYZvsghl9Jy
	 ldc1uFTP+RjtrHxJ+Xc/7Aih/GDE1Aaxfv0Xx672Am0kbG4qj/1DNTk5BfzisM4/Faw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237798;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=7nFi4UpQARg7EDR+zoF8ssuBn4GgQXDmhLMOjfwazBI=;
	b=fT3AvG5xarstqtkcp1sZ9yvxSvEf7x3aWmgU04UOD4/WEZkczB8mF3KUaLfExT+KWNbI
	 ho+8FHtMaECVT6z3rhM6j/FnshUx303XwGGrQtWE4JeiWPoNM/CGu/NQtp2ulGjIir1L7
	 suXgo1bw4sVyZpoUEeICPi6cx98mX1rwy+d2gwf3QbmeQujcbXEJgLNRGNjbj4kxHSscO
	 ctJNc2Uk2TCP1NDudS0LEz5pvV1dVUKm2533nWbZcvvPac07TUH+yu2zYzPGQazKyHzOK
	 XS7nz0ZgjR15RxDVfgg/zgH8SZyM5Xvk3nhCmALlNIawHPlLv/Gi1iBX98e1qV0nRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=O0JN+IIW;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BB2606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6BB2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=O0JN+IIW
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9ADA5C01338;
	Wed,  2 Dec 2026 18:56:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 848B86075F;
	Wed,  2 Dec 2026 18:56:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E0FBC11EA1D65;
	Wed, 02 Dec 2026 19:56:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796237790; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=7nFi4UpQARg7EDR+zoF8ssuBn4GgQXDmhLMOjfwazBI=;
	b=O0JN+IIW/YaomHn8cn3lut74WILm95hSOGrj4CijMNKKndV4qUcBD+rMIPB4ljqXKApPdK
	IDplleWg+06C31fXHR+6oUbmlRS8CrXkdtwGcYcEwZYJNK9SzHUmBV9oP6oeRkBN6Z52M+
	UAsB0J80KPpT6QpIDQluXtcRp5HYUHOFYwl1Kjp7FSJPEsEFJDSEInUMOsokWZm40LB79T
	DSvuTqm7uh994HWGkxzNDn6kiee4H3JQiXzLU1CZ2+LZmli+LqsOvbh+1cEzSADbRAcJmf
	4/1MuCYj3R6YDT5i/3MSgrctjziAZENN8utO/jr+PHU8upJKfB3DyQsm8Sxf8A==
Message-ID: <51b51d0f-ecc2-4364-b071-99d61f4ece97@bootlin.com>
Date: Wed, 2 Dec 2026 19:56:22 +0100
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
Subject: Re: [PATCH net] net: stmmac: rk: Fix clock reference leak on probe
 failure
To: Wanhui Fu <fuwh1120@163.com>, heiko@sntech.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 david.wu@rock-chips.com
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261201082932.3199297-1-fuwh1120@163.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261201082932.3199297-1-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/1/26 09:29, Wanhui Fu wrote:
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

This should go to net-next, it's not a regression and only happens in
the failure path, likely not easy to hit in real life.

Please repost,

Maxime

pw-bot: cr

> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> index a37df5767d84..82aed5df1eb5 100644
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

