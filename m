Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113462;
	b=ltRjIKnTzLJdhgGuiBz73OmpbZveLcqxcoiCyzi28lLrC+Y3IE8r0/Jt0deTKxKoeylX
	 C5B1P6BChp8RmWFXZ273pYZSi6ueJS0LPhM1VmiMQEoaVZToTq8VGbjz4PPzdHw9kd5JT
	 LHm4thw+QwmbZWEfR4uFxIfcqV8YT3o24wvlbXl9hMQqTBY4aPBBUOkhNxSvHhSmWwqEa
	 aMqlFfwRhmxNC38HBZuO32f9JETolrjo9NMg5YlqowOlW+KFsfd0WS6ez+OLXueJ8sH9+
	 N9LL3DgtZ4y3D3wJ5AGeJPjM1KEhIaZfLeLWNg+tSBuTk5Ps0V2T0CuYlO4ZLG932Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113462;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=yTk4KOMuumKUZCifuj2EEgMyq2skBi3kcYT855l5HQ0=;
	b=grtpAeIT68mPlHtb1MARWLi4YuD4QCFDGWv17VY6DyRkNT0QHwcyDyF67hT0UitVvqaa
	 5BlBItLaWnv4OnsWpqA/2jb7ZVccVTcz6KOvOADGr8MnIpFxmoM5/9IW9N0C3IZf46Gp7
	 z+Xu14pKA+wq07Wn5Fa+99FJY/CVjisUSWncS5bHDoUe9FI9x8IWe+tRZ2GlX04XUB6Tx
	 6NixpfVIqzdZMcCr+B0hwzA2Lrcyk+vZ7JFUg/gJa4OJC6HqqGtUGRwfc+hBjETpfBkxr
	 p15XQ8KlTSwtZU3s8L5IbMOSKg6JjC7i7/oYPxD4YOnDUG4lKgB/9YUKGe6BXrue03A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xNahRigG;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA292606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA292606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xNahRigG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 35AE74E41750;
	Tue,  1 Dec 2026 08:24:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 097F2603CB;
	Tue,  1 Dec 2026 08:24:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B4D6511EA03C3;
	Tue, 01 Dec 2026 09:24:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796113459; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=yTk4KOMuumKUZCifuj2EEgMyq2skBi3kcYT855l5HQ0=;
	b=xNahRigG8I3rRBg9o/16vW0vOdE+eFSzC7XmmodRWcHRERp13KVxSxfelMpdG8vHR2iWR1
	wWL4VpCiSWPt0MyBoMf49Gd/OQYPfE1IqcxRI3OD0Feic5KaSUwSdbC1dlF4r7KM+EOBMe
	8uvXH1sw2Y2Jqo/qWpnZaMlg+O6icWRvSke+zA2pLElNKI21a2btiBuSJ7/Sjv8FOfkYNW
	LQOlk9r0vD6z6sk0DiMKHI9ei/EAldZbhTyiqVZMCz8rr7VPDy4i0biq8OyFF1a7ejMGfS
	se7Q3bflAmAEamQ288pBl9Qb2ZH6dsYD13lWfq0DilQidqU923hSU6eVtgykWQ==
Message-ID: <96d79cf6-6451-4c36-942b-f1c424724fa2@bootlin.com>
Date: Tue, 1 Dec 2026 09:24:12 +0100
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
Subject: Re: [PATCH net-next] net: phy: dp83822: add EDPD support for DP83826
To: Jie Gu <jie.gu@leica-geosystems.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Jie Gu <jie.gu@leica-geosystems.com.cn>
References: <20261201064909.2698827-1-jie.gu@leica-geosystems.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261201064909.2698827-1-jie.gu@leica-geosystems.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/1/26 07:49, Jie Gu wrote:
> From: Jie Gu <jie.gu@leica-geosystems.com.cn>
> 

I have a few questions about the technology itself, to see if this is
the right API for that.

> The DP83826 supports Active Sleep, a link-down power-saving mode that
> periodically transmits normal link pulses to detect a link partner.
> Expose this mode through the ethtool energy-detect power-down tunable.

Is this something standard that other PHYs could potentially implement
too ? What does this do exactly and what's the use-case for that ?

What happens if this is enabled and the link-partner doesn't support it ?

Maxime

> 
> Program PHYSCR bits [14:12] to select Active Sleep while preserving
> unrelated register fields. The transmit interval is fixed at 1400 ms,
> so accept either that value or the default interval when enabling
> EDPD. Reject other intervals and requests to disable pulse transmission.
> 
> Read the configured mode from hardware when querying the tunable.
> Cache successful setting changes and restore them during PHY
> initialization so they survive PHY resets and interface down/up cycles.
> 
> Leave EDPD disabled by default and register the tunable callbacks only
> for DP83826 variants, leaving DP83822 and DP83825 unchanged.
> 
> Signed-off-by: Jie Gu <jie.gu@leica-geosystems.com.cn>
> ---
> Tested with a TI DP83826 PHY on a downstream Linux 6.16-based kernel.
> 
> With the cable disconnected, measured board input power decreased by
> approximately 0.11 W. With Active Sleep enabled on both endpoints,
> link establishment and ping succeeded after cable insertion. The
> observed link-up time was approximately 0.8 s.
> 
> Link recovery was also verified with a router with EEE enabled and
> a switch with Green Ethernet or EEE enabled.
> 
>  drivers/net/phy/dp83822.c | 71 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 71 insertions(+)
> 
> diff --git a/drivers/net/phy/dp83822.c b/drivers/net/phy/dp83822.c
> index d67ca7e4a7e7..d01221e74b0b 100644
> --- a/drivers/net/phy/dp83822.c
> +++ b/drivers/net/phy/dp83822.c
> @@ -62,6 +62,9 @@
>  /* PHYSCR Register Fields */
>  #define DP83822_PHYSCR_INT_OE		BIT(0) /* Interrupt Output Enable */
>  #define DP83822_PHYSCR_INTEN		BIT(1) /* Interrupt Enable */
> +#define DP83826_PHYSCR_POWER_SAVE_MASK	GENMASK(14, 12)
> +#define DP83826_PHYSCR_ACTIVE_SLEEP	(BIT(14) | BIT(13))
> +#define DP83826_EDPD_TX_MSECS		1400
>  
>  /* MISR1 bits */
>  #define DP83822_RX_ERR_HF_INT_EN	BIT(0)
> @@ -203,6 +206,7 @@ struct dp83822_private {
>  	u16 fx_sd_enable;
>  	u8 cfg_dac_minus;
>  	u8 cfg_dac_plus;
> +	bool edpd_enabled;
>  	struct ethtool_wolinfo wol;
>  	bool set_gpio2_clk_out;
>  	u32 gpio2_clk_out;
> @@ -664,6 +668,67 @@ static int dp8382x_config_rmii_mode(struct phy_device *phydev)
>  	return 0;
>  }
>  
> +static int dp83826_config_edpd(struct phy_device *phydev, bool enable)
> +{
> +	return phy_modify(phydev, MII_DP83822_PHYSCR,
> +			  DP83826_PHYSCR_POWER_SAVE_MASK,
> +			  enable ? DP83826_PHYSCR_ACTIVE_SLEEP : 0);
> +}
> +
> +static int dp83826_get_tunable(struct phy_device *phydev,
> +			       struct ethtool_tunable *tuna, void *data)
> +{
> +	int val;
> +
> +	switch (tuna->id) {
> +	case ETHTOOL_PHY_EDPD:
> +		val = phy_read(phydev, MII_DP83822_PHYSCR);
> +		if (val < 0)
> +			return val;
> +
> +		if ((val & DP83826_PHYSCR_POWER_SAVE_MASK) ==
> +		    DP83826_PHYSCR_ACTIVE_SLEEP)
> +			*(u16 *)data = DP83826_EDPD_TX_MSECS;
> +		else
> +			*(u16 *)data = ETHTOOL_PHY_EDPD_DISABLE;
> +		return 0;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +}
> +
> +static int dp83826_set_tunable(struct phy_device *phydev,
> +			       struct ethtool_tunable *tuna, const void *data)
> +{
> +	struct dp83822_private *dp83822 = phydev->priv;
> +	bool enable;
> +	int ret;
> +
> +	switch (tuna->id) {
> +	case ETHTOOL_PHY_EDPD:
> +		switch (*(const u16 *)data) {
> +		case ETHTOOL_PHY_EDPD_DISABLE:
> +			enable = false;
> +			break;
> +		case ETHTOOL_PHY_EDPD_DFLT_TX_MSECS:
> +		case DP83826_EDPD_TX_MSECS:
> +			enable = true;
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> +
> +		ret = dp83826_config_edpd(phydev, enable);
> +		if (ret)
> +			return ret;
> +
> +		dp83822->edpd_enabled = enable;
> +		return 0;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +}
> +
>  static int dp83826_config_init(struct phy_device *phydev)
>  {
>  	struct dp83822_private *dp83822 = phydev->priv;
> @@ -714,6 +779,10 @@ static int dp83826_config_init(struct phy_device *phydev)
>  			return ret;
>  	}
>  
> +	ret = dp83826_config_edpd(phydev, dp83822->edpd_enabled);
> +	if (ret)
> +		return ret;
> +
>  	return dp83822_config_wol(phydev, &dp83822->wol);
>  }
>  
> @@ -1225,6 +1294,8 @@ static int dp83822_led_hw_control_get(struct phy_device *phydev, u8 index,
>  		.probe          = dp83826_probe,		\
>  		.soft_reset	= dp83822_phy_reset,		\
>  		.config_init	= dp83826_config_init,		\
> +		.get_tunable = dp83826_get_tunable,		\
> +		.set_tunable = dp83826_set_tunable,		\
>  		.get_wol = dp83822_get_wol,			\
>  		.set_wol = dp83822_set_wol,			\
>  		.config_intr = dp83822_config_intr,		\

