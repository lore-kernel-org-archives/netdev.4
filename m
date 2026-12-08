Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748572;
	b=kFZiQ2PX0Sfi50pcYu6iEGKwhDhou2DsFImvn+7KtNKAWNFXPMjk0QfAIO/qEGRB5W0N
	 11wv41i0H5IzOwRKRMPeXN7EHYmXzRmJFWN4haQ3Va9X08tytkE2zIwOVLxM3jemINj3x
	 JfoPy95BzEXmp5LGzn7/yxza00jkA6KFFXTEeF9EF08aCKI/MqqTkyhET+fHeUYngkacV
	 hRRen6tWi+CvyIbwXNSZ5j8oXM2QV0ONg9A0Sw1I/CqeNSKkOR4+MuRft/8tlfuXYEFZh
	 JXf8VvZTnMXQeETejqZuxvJcL8m6E1bQ9YpCNZr3bcYmU3ygJc4sYEbMuQWvapZRuMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748572;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Ak5mCasr8BftEyRAiSYMP3tHKvCNYPTkAW/XP8kaFRI=;
	b=LDWkhcWJSjao502hj5NC/Rv3EmknJxURsapMcz0cn2xwAzajAXO5bw4r9Um8UQu3/efg
	 oBnmHtKigxsjGwJ+eLxZ0lE6B40HVq+92PnI8wHJtqCRWqSFKWxKS5Vzy3RIrZyZsiMRQ
	 ZCQl196odsC8Tud/QbOYzlt9XLjisXB/qI5dbj3yxbSrNmCdQa2LI40MR5Z2mGl3vLPvP
	 yIyWuLCWX8ljUWdMDYbrorjlbx8Q1rR5LVXUYqWocqZFpxNgSqkTmzcqICaZ0/jWCo2YG
	 CDUbL6EPYTH7tfg0vMCzVpka3zi43vIz0j/B/UaHelB9TaseeI0StYRi4aBiMm59wGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H1Ebp2dI;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED15A606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED15A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H1Ebp2dI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9AC28C08C98;
	Tue,  8 Dec 2026 16:49:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E415560259;
	Tue,  8 Dec 2026 16:49:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8B55211ED0025;
	Tue, 08 Dec 2026 17:49:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796748564; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Ak5mCasr8BftEyRAiSYMP3tHKvCNYPTkAW/XP8kaFRI=;
	b=H1Ebp2dIfUpne8U294TawficiJiS1Hk12P4yZ12oOjw0CZNYV+IX+9y4kuUEo9JnQAFuOC
	0IonEP/lnlSFJ9AncQsu83bKhEw9zyjiBtQKnayA3zegTE8P8R7ipNfhcDW+yyCDk6xEiT
	PrPqxRHe9bQaRNt5VTpJtpRIMO6zxS1noN5329E3JntUoije5575NT5xBSSJalmXhaSSt3
	wEqCTJ9xHIe4vOIfPCa0t+F5pUkZtLUJM973gyKiR7ngvWeVqi4qWaBm4efVjqrl6E0KWF
	KcqWcMMECv0Lujk7/NwGP7Ppe2GDXWD0+zJWoj/qedPwmmrjBxwlUkzVV/A1cw==
Message-ID: <fbb9ec39-7365-4ca4-bbb4-02d936f654e7@bootlin.com>
Date: Tue, 8 Dec 2026 17:49:18 +0100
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
Subject: Re: [PATCH net] net: stmmac: update dev->mtu before reopening
 interface on MTU change
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Christian Marangi <ansuelsmth@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
References: <20261208145747.2358314-1-wens@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261208145747.2358314-1-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Chen-Yu,

On 12/8/26 15:57, Chen-Yu Tsai wrote:
> When changing the MTU on a running interface, stmmac_change_mtu() tears
> down and reopens the device via __stmmac_open() before updating dev->mtu.
> __stmmac_open() calls stmmac_core_init() (e.g. dwmac1000_core_init()),
> which inspects dev->mtu to program MAC jumbo frame control bits such as
> GMAC_CONTROL_2K and GMAC_CONTROL_JE. Because dev->mtu still holds the old
> value at that point, jumbo frame bits are not updated until the interface
> is bounced down and up again.
> 
> Update dev->mtu before calling __stmmac_open() and restore the previous
> MTU if reopening fails.
> 
> This patch and commit message were drafted with Antigravity (AI coding
> assistant) under the author's direction and review, compile-tested with
> W=1 C=1 on arm and arm64, and hardware-tested on Rockchip RK3328
> (ROC-RK3328-CC, DWMAC1000) and Allwinner H616 (Orange Pi Zero 2,
> dwmac-sun8i) by raising MTU on a running interface.
> 
> Fixes: 347007968744 ("net: ethernet: stmicro: stmmac: permit MTU change with interface up")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Thanks,

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index b3524d46863d..f1000259475c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -6386,6 +6386,8 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
>  	 */
>  	if (netif_running(dev) &&
>  	    (dev->mtu > ETH_DATA_LEN || mtu > ETH_DATA_LEN)) {
> +		unsigned int old_mtu = dev->mtu;
> +
>  		netdev_dbg(priv->dev, "restarting interface to change its MTU\n");
>  		/* Try to allocate the new DMA conf with the new mtu */
>  		dma_conf = stmmac_setup_dma_desc(priv, mtu);
> @@ -6397,8 +6399,14 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
>  
>  		__stmmac_release(dev);
>  
> +		/* Update dev->mtu before reopening so core_init() sees the
> +		 * new MTU when programming MAC jumbo frame limits.
> +		 */
> +		WRITE_ONCE(dev->mtu, mtu);
> +
>  		ret = __stmmac_open(dev, dma_conf);
>  		if (ret) {
> +			WRITE_ONCE(dev->mtu, old_mtu);
>  			free_dma_desc_resources(priv, dma_conf);
>  			kfree(dma_conf);
>  			netdev_err(priv->dev, "failed reopening the interface after MTU change\n");
> @@ -6408,9 +6416,10 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
>  		kfree(dma_conf);
>  
>  		stmmac_set_rx_mode(dev);
> +	} else {
> +		WRITE_ONCE(dev->mtu, mtu);
>  	}
>  
> -	WRITE_ONCE(dev->mtu, mtu);
>  	netdev_update_features(dev);
>  
>  	return 0;

