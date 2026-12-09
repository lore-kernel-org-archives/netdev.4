Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832602;
	b=YpJk/DjQ3tAB81z6QFy+EIq1vgQ+JGtX86TZsOg3qH/gvC+IqqYEyV5QrtorcqRs/7ym
	 KxUNhs3+uK3XQqEg+brAigt8SqGKEJWc+P1gPtbXMxum+XQna1Q0sBxR56twLPiUsftNw
	 9F6NbMVgWh5/5oQXkdDSejNcAdLukvuX46yNRvUOP1omOb3229lz8gWqzmd9X5ocx4wvj
	 1Oy9E3G2FuBH1EAJ5rLJ1QQ4OQ7sctT/9WDkeMT1gJWopbjxM85q3f22MidBj62ofJq1Z
	 UpUaegZabC514WzwDZu1ZnxxS7/qlg9/LZfsjUmlaLYyA0/a7hjdcLyJRIpzdKgY1Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832602;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=WVOFhAsROpqHigKpzzRhREpnm4gkLxCOjCctFpM7Yr8=;
	b=as6HeA1Cmng5ybQUmsj6rJPPemA3OtquH7zx0dAAaTuLSpD7ks84whuz6mKZtmoMLubC
	 cH2BDaFFGMWJiVt+Tx74GxUp/XO7SkFt8BxcBHinMJvrynuEZRSqe3IuMB+PO2A3mFzk9
	 6fvzAszCfsGH6/6wQ998ENz3GRIfRiizxasM+vFNk9Onu4xcPf2UEvf0hZVlAU266R7XM
	 BRRZD4nv9Gi+3bO2N0uUz5lXWa1IfzQA4xsKC63Sd5AiS5nhyvtWkJPzt7PpWO+7SV3eS
	 eJs703bz+n4FlumLFKGiCZoIrM2a/P1zK4PXNDyqud0bj71SYd6qlF0F1wDkQh3rf2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=j+R28cMH;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C422F606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C422F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=j+R28cMH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=WVOFhAsROpqHigKpzzRhREpnm4gkLxCOjCctFpM7Yr8=; b=j+R28cMHTfyeYHO5zgE3EgqS63
	WqpOJBQjd9e4C4cykF+Qo8/+Bfg7wRPGMJ6n+OM/CkhAp9FIGclJfixPtnVgikSJ6yFPpFm5zduxz
	zN8K2vV0xxmKeuPkAxqTyXju/nSL2hffXZluy0nDBqn66tdtoOAjPa59PGJJ+MlG0lp4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbKEs-004A91-Ti; Wed, 09 Dec 2026 17:09:54 +0100
Date: Wed, 9 Dec 2026 17:09:54 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v2 10/11] net: phy: as21xxx: Configure autoneg
 advertisement via IPC
Message-ID: <b94c8379-9b98-42b4-be69-17a127892d0d@lunn.ch>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-10-a867366a7806@collabora.com>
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
In-Reply-To: <20261209-as21xxx-fixes-v2-10-a867366a7806@collabora.com>

On Wed, Dec 09, 2026 at 05:22:56AM +0200, Cristian Ciocaltea wrote:
> The PHY does not properly support the Clause 45 auto-negotiation
> registers, hence restricting the advertisement from userspace does not
> have the expected outcome on the wire.  For example, setting it to
> 2500baseT/Full will confuse the peer, as 5000baseT/Full still shows up
> in the link partner advertised link modes.  Even worse, setting it to
> 100baseT/Full + 1000baseT/Full will end up with a broken link, because
> the peer would only see the unrelated 2500baseT/Full + 5000baseT/Full
> modes.
> 
> Implement the .config_aneg() callback, passing the highest advertised
> speed to the firmware.  The related IPC command only takes a top speed,
> and every slower speed the PHY supports is advertised along with it.
> Advertisements that cannot be described this way, i.e. lacking some of
> the slower speeds, are extended to all speeds up to the highest
> advertised one.
> 
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

I would say this is net-next material. The PHY never worked correctly,
so this is not a regression. I see this as just ongoing development to
make the PHY less broken. 

     Andrew
