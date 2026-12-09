Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831920;
	b=Z3cNWODhLNMpnxSWWdMzsUiXGY2Xm2MVfDjj6pcbRHW35xu3D4hy++nHoiKh09ggHdeE
	 JzfRpBNB1psXPDY3USbVNzi7ujwjRgNeNHaQkYAp6qYt1thQ3PF8wOK2F+OMZJgQbzEmL
	 N9VVTJ2P3tP4yvF9oPJOcB8+R/yasyXPL8G47D2k0HmDEnnQBZZ8yOUc4O1wpVY6MXm0G
	 qYGqjGYxE98JVX9tihzAPm09y7NwvJWWwqGiMbtp0wwIbcn/lMmThoU3auUVF9eAFz1Fi
	 ejhV9LoGw4/K98FL/kCw8jN9JPAjpRD9Koj+rhsVjR13ryUDs1cFPopTMOV29wH0qPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831920;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mlidWO1f/vBlk1Oe/FSlXV7+S1LeTEotsSfnm7GIuPw=;
	b=JSZc+Qe9cpJnwZ1+arMTwrx7L8bLVzUYPM8059/dfDLN4wG62yJTylFhBMLs5vtE5yHg
	 GAcTSlznmQ/OCBv2k+KEJnxQm37iGa+vXLB4Y5buTItS2jDYbKYGW8eOA1STX0vT9kHXS
	 UJSWgvt8CljsuCoC9fZHzal5neOeDpRMMi28VO5MkvnVI8921yX+25W+qv9ZqMrAzXvxk
	 qVStI2oBdV4yktdoDYpQDpcGHq2S/BnL5fA9oG0BiaWGbQjMEs56IZtFdFMR6o5GIvz0R
	 gWN3FOXmMV/4JYPdDmSfJOkRcHjSEn6he4X40wm8YOq1FXikhFVhklG86A0xMOPQ/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=RNS5tMCO;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FDF606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=RNS5tMCO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=mlidWO1f/vBlk1Oe/FSlXV7+S1LeTEotsSfnm7GIuPw=; b=RNS5tMCOom2laB9IlC5/jH/oqX
	jFOPed/P2TGz0eJWQDXoAbeAe7mH8yiAHGfLnsZ1pvapCeiTzn/mGBkMDHvTH/rHjOzY1OjYJE0SS
	wwRAK7VbzN6KyVTeQ7v/bkkKqqHuq2ojLH50KNPAIk6ofknOaLZTiJz8bMz7hpWRsFKI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbK3t-004A17-CA; Wed, 09 Dec 2026 16:58:33 +0100
Date: Wed, 9 Dec 2026 16:58:33 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v2 08/11] net: phy: as21xxx: Remove unsupported
 10/100 link modes
Message-ID: <f5b2b9f1-0af6-4191-9ef3-8d7cbbd32f9f@lunn.ch>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-8-a867366a7806@collabora.com>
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
In-Reply-To: <20261209-as21xxx-fixes-v2-8-a867366a7806@collabora.com>

On Wed, Dec 09, 2026 at 05:22:54AM +0200, Cristian Ciocaltea wrote:
> The supported link modes are read by genphy_c45_pma_read_abilities(),
> which reports 10baseT/Half, 10baseT/Full and 100baseT/Half, but the
> firmware of the AS21xxx PHYs never advertises them during
> auto-negotiation.  The ability bits of the Clause 22 registers mapped in
> the AN MMD are not updated by the firmware either, so there is no
> reliable way to get this information from the hardware.
> 
> Clear the link modes that are never advertised after reading the
> abilities.
> 
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
