Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007699;
	b=fxgU/bEK6TiXyLkJMB5D6CPfYQI4Sklq6NpIhRPak6eVmpAqzpU0TErJkoEcNbAMsgNP
	 u6Ljo3yipsbeCsM8Jz58SCoubDrS/69kMRxyq0biuj9B1o226dWa+w/yJDfK1w/Z89zhd
	 +D7u2LSsUGx/TTmlX73I6CbIhumqzoG3sHVZ6CHO4DrXnXq9ObsgTAfOHAToQxRTg+X4y
	 lgokQ20uWhgwOmio5f9BGIDmTlGyeK46tilMsmhkS5jI3cdQNvugXnZUaU/SfovAsZ5y+
	 g6JqO5m9HKlzWwSsbko2DgMA+5a/TnNl+shP9OtXYJuEBdA5ZW/a2ao/YPh9BDefj3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007699;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=XpsgZk9UQ/nSFeNgwCzTcSDGzHiGBdndHBbPgWtwgFY=;
	b=Cl6d46rrmr0OAxSc5KeeMj/gyJF6PeQegBdMNNhVkd7Nhxyj6EWTxRqFV04D+enbmdZw
	 zrPbyJzITppAczTG900ty7qBu0R3TG53HGKQ9Nycjc/XgP/ZFEAy0hDOjjWe8X+pxnHDG
	 GRpB2JMufn8HvF5qX5w1yFRo296k1JSpGQCcwnZoJUrkxGdJdLTBVO0SNOC0Q2heUE16z
	 IwqBGt7Ajura9rkSJ7GKReSH2kKLJ7qLQbjlW2a0NGZ+8X0k0n8OmimTI91IVZchGhDdc
	 0Is+0mlpcqEHRqT/I5IrP2YsP5Hj6k1smfnA5zXc9OJnT16KjGdnQK7kMSkiffHkNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Zy2a70ew;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAFD606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAFD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Zy2a70ew
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=XpsgZk9UQ/nSFeNgwCzTcSDGzHiGBdndHBbPgWtwgFY=; b=Zy2a70ewMYnnEE4eqLBG5LvmkY
	YUA/Ch4iIKGvoAqZzy60HjPiaEkq7vrLaF3NZ+hbLgK2Im1GogJGw3ZNTUnz3r3KkaZHeHYbqhOoG
	Pieb9VgGeEXZeQurcwRrC2mAFv44B9TCqpeBrA5GD/sE/f0H/JZ6T89md3ncN+M24ljM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXrdw-002GdA-CK; Mon, 30 Nov 2026 04:01:28 +0100
Date: Mon, 30 Nov 2026 04:01:28 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 10/14] net: phy: as21xxx: Fix LED hw control set for
 unsupported rules
Message-ID: <400a6e13-31fc-47ec-af3e-afccdf64655a@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-10-1bd2eae6ccbc@collabora.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-as21xxx-fixes-v1-10-1bd2eae6ccbc@collabora.com>

> +	if (i == ARRAY_SIZE(as21xxx_led_supported_pattern))
> +		return -EOPNOTSUPP;
> +
>  	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
>  			      VEND1_LED_REG(index),
>  			      VEND1_LED_REG_A_EVENT,

This works, but maybe:

	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
		if (rules == as21xxx_led_supported_pattern[i].pattern) {
			val = as21xxx_led_supported_pattern[i].val;
			return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
			       		      VEND1_LED_REG(index),
					      VEND1_LED_REG_A_EVENT,
					      FIELD_PREP(VEND1_LED_REG_A_EVENT,
					                 val));

		}

	return -EOPNOTSUPP
}

	Andrew
