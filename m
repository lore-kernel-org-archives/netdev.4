Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579389;
	b=ryhgKkPpR1vxtQuYdetIVL9FpBd+idbKWx8BRumH0wm+yfudErn5jSL65gZjM/r1aGLv
	 OAnxSGU8S4a1Z9PLAJzkkdTj/eD53ILGaa8D72cIh8Vz3ILp9nU0X0oKPiTCL85m7V6x0
	 Q5dBrzoafZTvVADrbJVZSTVZ/pZxUJl+Kk8XWRgEKWi8jgCvbpvJRzfkEUHmEt6rga6DA
	 sHw4BY8dh/X/69PnIEmmWFj4ccyXv/qx1XAVTyfR4+wqgqg6h4aD+1FHB7Inbb7GOf8+o
	 EDFl6McQw+6q6BIF7FADvS2IzmSs2nopDhXoTiKRPOMY/dGvGnDbRJPekxRvFY+unXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579389;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Shmm+uiJGTNBmhD7k7IvG9qiAk+Sy/t8D9u3YWzXnTo=;
	b=thdEoCcPT+RnFtEYswwUt6kXA1zl8vxmItJaE/KHRahTXu35dtFgHpN/qtIvgmDFxcEK
	 9CVyIZZgxo7p2vp9WnuBMGLbqznAwQzpQFOxtRoPPMmRMMHAI2Yrpi1n4S4pOtbUgAtbx
	 ta/cptEzaP6PwNiE1uRi/xpC+188KG+FPUPGx6Vp+OY/OJVwsfpTJoIGJvEnZ6g5HhLQb
	 kbBgKV10pPi4x4akcUjYTr3tYElyZqiQZvt24kU/2NMH/mFgS1Mg0K4/CvVjYOJ9jKRvY
	 MFyrs7m6UnWlX/e9hjptCqVqLzQJmJDOoPLFBVCAVyUtoFYSn1YgNagEPYykOHz6KFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZrfesVe2;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88464606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88464606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZrfesVe2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9A0BB1A1958;
	Sun,  6 Dec 2026 17:49:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6A2B9601DE;
	Sun,  6 Dec 2026 17:49:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DE1A711EA16D8;
	Sun, 06 Dec 2026 18:49:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796579384; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Shmm+uiJGTNBmhD7k7IvG9qiAk+Sy/t8D9u3YWzXnTo=;
	b=ZrfesVe2ZTuzBcxoPWbcS4VmtJ1l91WUbUkwIWV6GHyj+JELrYV+7FiL2XTQNo72qw2jEP
	6EZfF6E6pnLK3liXh6bBLqzypZhnw3RoE3etGi5EhxVt0l2NMg0GZZ/nsu8lz5GWNqxwUl
	DiggelSxE9RBEeX5FvE3aDlTRPy8al96Mjxx1d1Ls5KdFMPYAZw88c0oDYdIda7FdGrmMI
	wwQOTPZLBOix8/cMigOUYM4BW4O27fmAUCmQpsiLC51KN2OlaPzVFAUwIn1SHsjukL1NnY
	6Bb73G/lir3Tq8FSE4zeNF58HqzGLE7jSs3glOVfWSmkLGSvC7f58S5tTIyVvw==
Message-ID: <5939a896-5fe7-4de3-97c4-6e1e61cde55f@bootlin.com>
Date: Sun, 6 Dec 2026 18:49:31 +0100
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
Subject: Re: [PATCH iwl-next v2 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
To: Joseph Telaak <joseph@telaak.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
 <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi

On 12/3/26 07:13, Joseph Telaak wrote:
> The MAC has no LPI support. phylink only disables EEE in a PHY when the
> MAC implements the LPI operations, so the PHY keeps its default EEE
> advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
> once a second while the link idles, and a link LED offloaded to the PHY
> no longer shows the link state.
> 
> Implement the LPI operations with no LPI capabilities, so that phylink
> disables EEE in the PHY. With them, phylink also tells the PHY when it
> attaches to keep its receive clock running in LPI, as
> eee_rx_clk_stop_enable stays false.
> 
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
> index 1ac21f2c18b8..a8ca9bb95a8e 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
>  	mutex_unlock(&adapter->phylink_lock);
>  }
>  
> +/* The MAC has no LPI. LPI operations with no LPI capabilities tell
> + * phylink so, and it disables EEE in the PHY.
> + */
> +static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
> +{
> +}
> +
> +static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
> +				   bool tx_clk_stop)
> +{
> +	/* Never called: no LPI capabilities */
> +	return 0;
> +}
> +
>  static const struct phylink_mac_ops e1000_phylink_mac_ops = {
>  	.mac_config = e1000_mac_config,
>  	.mac_link_down = e1000_mac_link_down,
>  	.mac_link_up = e1000_mac_link_up,
> +	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
> +	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
>  };
>  
>  /**
> 

