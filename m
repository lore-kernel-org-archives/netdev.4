Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010205;
	b=WyTgtW089GjvUjq5z9l51EibOSZUx7U9ikT9UCu6wp3VpTau0KIHJ/oBf6J+xD/T+fxb
	 0ELltPUX+97oAdgwgf80Z27OIhcHCnxtt6X6B1wJr60wsp2AX6Fnpvlafr4dmYod3ZxWE
	 a+feCCqGspMc1x3RNlPWeNqLlPRgV1QO+biLkQqJr4+nJNs0RZoWiin6iK/kSb6kyZiL4
	 QpkLyztjNOX1Y/4hJb9iR4zmmSUd62FSeCYbaI+Zc1SShPb0h6ZirXIU7jsc0bH/6grp8
	 nt/cJQ/AsxL0t+33/wAAL3u2AmnOjNIvvSvUAE8/6VIkGM72u01nnjpIqjyLMcLFg1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010205;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=HJ/tCobuq4XHeNFlGyaJweq3xX+kdYxwtX+vXUUwlfI=;
	b=JNlvFTu7187pAcZPBouSbMQ1ndyygm7h8q8JgiIble6JGQn+i1YvBUteThk6aN5+kpoJ
	 hXcuLBoOXSuvtbtNZ3EXvwL0tp6461HIbf3RszSMFkY3vG5c8se5YIeF+O3J98dtkeTjo
	 OZcZrN7Sh4ioTYM6L7NmI7F0Htw3zuyIKO+BmDKPrak2PFEvbbrvdCXIXZKJtPoAiqOxi
	 c7Uqw7ue79dq/sBAWUCu84x8FGHU9L2Gch8ca8NrGD3RdG19TiNDFRNMSAlvmPDgZUO6b
	 mfaYtDLpHoWmCr/JPkfDfXdf7aMRE8VWlbiRSliqRWnCKtJgUEXaVf0KZWa9EV9CKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=2CNoc8TH;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD15606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD15606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=2CNoc8TH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=HJ/tCobuq4XHeNFlGyaJweq3xX+kdYxwtX+vXUUwlfI=; b=2CNoc8THYh9kPC/40kegN0uD4B
	m81GKBeDiiolqLeTmNqcxs0atwb5kvtdsU9ck2NuEWzJgs2M/RC9L/VGtJJgGCAfdrBwWfgEASAwD
	5esUo/Ld2FcoDhLT+lbdq5WiTUoW3NIVJIphR0hlQSF6bFDDAprCtwLat5XgaY0DbpoE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXsIM-002HHg-Ec; Mon, 30 Nov 2026 04:43:14 +0100
Date: Mon, 30 Nov 2026 04:43:14 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 12/14] net: phy: as21xxx: Configure autoneg
 advertisement via IPC
Message-ID: <aef4a28a-d59d-45f1-8215-77600288a174@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-12-1bd2eae6ccbc@collabora.com>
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
In-Reply-To: <20261130-as21xxx-fixes-v1-12-1bd2eae6ccbc@collabora.com>

On Mon, Nov 30, 2026 at 02:55:19AM +0200, Cristian Ciocaltea wrote:
> The PHY does not properly support the Clause 45 auto-negotiation
> registers that phylib writes from genphy_c45_config_aneg().  As a
> consequence, restricting the advertisement from userspace does not have
> the expected outcome on the wire.  For example, setting it to
> 2500baseT/Full will confuse the peer, as 5000baseT/Full still shows up
> in the link partner advertised link modes.  Even worse, setting it to
> 100baseT/Full + 1000baseT/Full will end up with a broken link, because
> the peer would only see the unrelated 2500baseT/Full + 5000baseT/Full
> modes.
> 
> Since the firmware owns the advertisement and is reachable over IPC,
> implement the .config_aneg callback and pass the highest advertised
> speed.

That is not technically correct.

	Supported link modes:   10baseT/Half 10baseT/Full
	                        100baseT/Half 100baseT/Full
	                        1000baseT/Full

There is free choice of any combination of the supported modes.
It should be possible to ask it to advertise

	Advertised link modes:  10baseT/Half 1000baseT/Full

I find it surprising it is totally broken. 10/100/1G are often in
vendor registers, so you might need to implement those link modes
separately to the standard C45 2500, 5000 and 10G.

	Andrew
