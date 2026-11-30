Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006361;
	b=i1MVw+wBeKLbe07uueaZwJtvluppN768uEf9pAU3ffQOnmCll/IeWEzJXBGI4j4ZC+pQ
	 OZ1Owo21QwPMfvd15VgCkFHoNep9KTc3Zmwj2gAhN4yw1U5HlW+0wxZ/bANN7+K0cFdWq
	 iQNByRiM7PAqLOQhRxf/SziOFwJylAVlk0v7PdiauqAI0fI2wcmPiFdg/+Z7BiR8dZFpK
	 +uRxvIx9O6yiAHpSnBF8wWjZokrbwP6jN1Enl+INzOhJ6ErQijONqVtY752bqOd38GXQG
	 ArKvbTMhuU0LeosyPzHVfZ77U1KDfUB5FYWNVJYl6Fua/8MbPZXrVZtVxqEf1fxRyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006361;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dJSgsxjgkeULV4ngCHKq5uEuShqtbVPD/zXyTIDckH0=;
	b=nBzg5EsXpXOiHYXJgD/0A40L6/pkXZv+gjTtk2JbwY8W20KKLFWHURbGdwf62aI5YDV6
	 aheJb8Ja32JlPhani04FBt+lAab435O8hRYnfBToRlzT9RbEBy2e1bRGqLDiMLgHW1hmQ
	 0URBfewxAV97b496rmieIADEH/t7d5jzvwBxHspNrK8mhdmpXCwr5T/inA9PZS3EzyHfE
	 I6PXDvepBmFasE3mCFrSH3FxZ/JTejO755SCUa5CDl4DUB9NC0ko5uuzkJYLI2QN3tYya
	 HBIXz4/lctTzVfFHImaBAfX2s3fGxxwaqRVLS7BxxpWX55j+UNZKUD8eX3lqz5XWJAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=p1vTysFr;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BEE606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BEE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=p1vTysFr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=dJSgsxjgkeULV4ngCHKq5uEuShqtbVPD/zXyTIDckH0=; b=p1vTysFr4sJ188GElf6GQSaXWM
	EoTXZYsHhO5Oes47nHBD4rZ2cTB76vsVPjrBVvj0jnmjoZUjhMzLJHfParSN14dTn0jBqMh2DzLoR
	EzPys2AxU6cpyLKotJPiSEum1K/GNYpAJtUaNRiHGtxp3lVEOTrZfw0blX7ge3aXXM9g=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXrIP-002GB4-Rl; Mon, 30 Nov 2026 03:39:13 +0100
Date: Mon, 30 Nov 2026 03:39:13 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 04/14] net: phy: as21xxx: Use the correct mask for
 the speed status
Message-ID: <ee676bb1-35e3-4951-89f0-fcc71fb77646@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-4-1bd2eae6ccbc@collabora.com>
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
In-Reply-To: <20261130-as21xxx-fixes-v1-4-1bd2eae6ccbc@collabora.com>

On Mon, Nov 30, 2026 at 02:55:11AM +0200, Cristian Ciocaltea wrote:
> as21xxx_read_status() masks the speed status with VEND1_SPEED_STATUS,
> the address of the register it just read, instead of VEND1_SPEED_MASK,
> which is the field mask the speed values are built with.
> 
> This affects the path taken when auto-negotiation is disabled.  For
> example, after setting "speed 100 duplex full autoneg off", ethtool
> would incorrectly report "Speed: 10Mb/s" instead of "Speed: 100Mb/s".
> 
> Switch to the correct field mask so the speed is decoded properly.
> 
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
