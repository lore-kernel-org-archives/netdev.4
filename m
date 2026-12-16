Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432103;
	b=I608v6byOi/Hwgu86dHk5YMqdZIrkf0GkzSRnquB/3nna8ORiPdb1bSYnv3JcvSlBsnN
	 dD1K/DNpAzh29wwfVFeuZSJMnWz1h/AKJgpxbji0hmhY74kBLh7ik3Pgf5GhfN6qltls9
	 UG55MRNnMKkzQ4y6H2ociW6sHaV8wfs5aUNRm88ssvJ3w5hDN8rJysJDjUkWZXW6eOqqD
	 IyFucU34w2cQqLySv3fQvs//rT4hQS3p3l6Ml74Tm4UbEVr3WkgAxgnJnEL15EGF0rGHj
	 P5U5nXJVi+nazYbQRv7FJ/Z3sddX1CyqC84XQ5ElQK9WPf8VYzNp3VKYE7QBi3SkHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432103;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=njTIMqn5+wV4k8+z9IrqmYxfRAZuYHm3v6vQiRdmMAc=;
	b=N8/7nuOAE+p0gHAjBhF2/R5E67cb8VWUy0CD1NtaUhoNf/Wu1m8JEi4lYsYeq3U6WCjG
	 o4T3P2XT90g1Az0baJba9gRLPdmxyCKL9Y4PsFrvTMQIBG80zsZSHx0YMKpphabPaHNlo
	 huq7asPLSF4V9uLr9fpkKuUFkzVPsAAdbchIOZ8L9nZ+TSagbCOiNGPoeio0bWw0+GeQS
	 3qiFlYEzjkj4yt7To7Np2J/gldKKvVwKznpQld9pnHi51QYIcuZL8CtI6yitiiPLdNyjJ
	 9p0uj63TKYFtELSrBFdRbNMazJ4vZTquTK8GA3XpH80dqivcbg5S6W27jVphyDvc/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=efFR0oc2;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E11606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E11606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=efFR0oc2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 626961A1AE1;
	Wed, 16 Dec 2026 14:41:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2BBC260887;
	Wed, 16 Dec 2026 14:41:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 368C4103C1EF7;
	Wed, 16 Dec 2026 15:41:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797432100; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=njTIMqn5+wV4k8+z9IrqmYxfRAZuYHm3v6vQiRdmMAc=;
	b=efFR0oc26Kv4fHDd+ltHVR2ziIWHXW5+snQmVuQG+G/PH1II2TvNACtYz5w42WqJMyGfZj
	8vGvdQ3mxjEV3nCMUYkxW+Wp1Ggd5ADFNc//FWsk87/l0lerLzdM7KWC+P5fAZ/LhsZxsW
	/lQzdXSLuqLcxk8KuSNQVd+CQKlvmJGGN2Qm9z9bKm58OBqhBzY7+eaR06x4nxX5xdZuDJ
	NTA8ec3bx+IyBIcbgJu+LeY2nCb60fEe+AWPJ4DYgYXju71LwjO9z/kVT9K5TfUlK/Mp+0
	i1HIdqjOk1FvQa16TGarDuzeWtFxvGemZjE+8AbduIMDs1bNlQANBGWF7Gu4Vg==
Message-ID: <8e43b00f-9390-4db6-b753-82b9f19c0ef3@bootlin.com>
Date: Wed, 16 Dec 2026 15:41:33 +0100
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
Subject: Re: [PATCH net-next v3 2/3] net: stmmac: selftests: program the RX
 filter synchronously
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
 <20261215-stmmac-rxc-clock-fix-p0-v3-2-1abd8c0394ad@oss.qualcomm.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-2-1abd8c0394ad@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 11:46, Lorenzo Bianconi wrote:
> After the switch to ndo_set_rx_mode_async(), the rx-mode update triggered
> by dev_{uc,mc}_{add,del}() is deferred to the netdev work, which runs
> under RTNL. The selftests run with RTNL held (ethtool -t), so the
> deferred update cannot run before the loopback checks: the MAC filter
> tests (hfilt, pfilt, mcfilt and ucfilt) time out, and an address removed
> in a test cleanup stays in the hardware filter for the following tests.
> The flowctrl test is not affected, since dev_set_promiscuity() already
> programs the filter synchronously.
> 
> Make stmmac_set_rx_mode() non-static and call it after each address list
> change, so the hardware filter is up to date before the loopback checks
> and before the next test runs. RTNL is already held by the ethtool core,
> as stmmac_set_rx_mode() requires. The rx-mode update queued by the core
> still runs once RTNL is released and reprograms the same filter, which
> is harmless.
> 
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

All clear \o/

https://minimaxwell.github.io/stmmac-ci/series.html#s-bfebc659555d-stmmac-selftests

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac.h           | 1 +
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c      | 2 +-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 8 ++++++++
>  3 files changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> index db5d144adbc9..d682c5dc3d83 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -425,6 +425,7 @@ int stmmac_get_phy_intf_sel(phy_interface_t interface);
>  int stmmac_resume(struct device *dev);
>  int stmmac_suspend(struct device *dev);
>  void stmmac_dvr_remove(struct device *dev);
> +void stmmac_set_rx_mode(struct net_device *dev);
>  int stmmac_dvr_probe(struct device *device,
>  		     struct plat_stmmacenet_data *plat_dat,
>  		     struct stmmac_resources *res);
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 10ad63211c1e..38d34d6d47d8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -6341,7 +6341,7 @@ static int stmmac_set_rx_mode_async(struct net_device *dev,
>  	return 0;
>  }
>  
> -static void stmmac_set_rx_mode(struct net_device *dev)
> +void stmmac_set_rx_mode(struct net_device *dev)
>  {
>  	struct stmmac_priv *priv = netdev_priv(dev);
>  
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> index df696e2c1528..4e07752ea9e2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> @@ -621,6 +621,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
>  	if (ret)
>  		return ret;
>  
> +	stmmac_set_rx_mode(priv->dev);
>  	attr.dst = gd_addr;
>  
>  	/* Shall receive packet */
> @@ -636,6 +637,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
>  
>  cleanup:
>  	dev_mc_del(priv->dev, gd_addr);
> +	stmmac_set_rx_mode(priv->dev);
>  	return ret;
>  }
>  
> @@ -665,6 +667,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
>  	if (ret)
>  		return ret;
>  
> +	stmmac_set_rx_mode(priv->dev);
>  	attr.dst = gd_addr;
>  
>  	/* Shall receive packet */
> @@ -680,6 +683,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
>  
>  cleanup:
>  	dev_uc_del(priv->dev, gd_addr);
> +	stmmac_set_rx_mode(priv->dev);
>  	return ret;
>  }
>  
> @@ -711,6 +715,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
>  	if (ret)
>  		return ret;
>  
> +	stmmac_set_rx_mode(priv->dev);
>  	attr.dst = uc_addr;
>  
>  	/* Shall receive packet */
> @@ -726,6 +731,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
>  
>  cleanup:
>  	dev_uc_del(priv->dev, uc_addr);
> +	stmmac_set_rx_mode(priv->dev);
>  	return ret;
>  }
>  
> @@ -757,6 +763,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
>  	if (ret)
>  		return ret;
>  
> +	stmmac_set_rx_mode(priv->dev);
>  	attr.dst = mc_addr;
>  
>  	/* Shall receive packet */
> @@ -772,6 +779,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
>  
>  cleanup:
>  	dev_mc_del(priv->dev, mc_addr);
> +	stmmac_set_rx_mode(priv->dev);
>  	return ret;
>  }
>  
> 

