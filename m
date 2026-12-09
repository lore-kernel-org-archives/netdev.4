Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831451;
	b=gNDuQtUjc/HBgcJwXvk7Oq6zyLnkuyivsZZbM0394yIk89LBz3t0EZaD9yrZf0OUQyQv
	 OUmpdpPIyYbOCIyXB1I5o0OQSF7cEKR8Iy+P8XwtYiJDIYv2syZ3Zp86BOTlcn+1kGu+C
	 Wc6JOCJWmdrglEI0rtMJUri96itcMrCaVxx1gkF87N3AXq+otK6cFa7hjyQ6hBP+6xu3W
	 CXfJKSprMFa3p1BxHoqJ0TDv0XbixogYOtIrPp+opReqAVzod9KTnpgPyBYeB2OU5ztuB
	 x7DOTg2NDQZkH/b4Y7QdR5anQzfwnYHVJtmd/IPR1U/Y4AyGcC8IkPIYx88XooHywCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831451;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2q6+/UtVzpcEla8bFuC7e1sS41s2USP1WdIWy3t3J+A=;
	b=bQxTxbvpKSIn3gg0R1gZ6ksVIFh/VjZtaeyZ6/mE6JMUJCYTjWYf1583kPsR9YdfpZ9J
	 ts7yJKjPQi0OWyqLRVvwFLTlYO7zTe/r85MwN8LbPF/YDh9r5qlRFavKgrkarubQLfcnf
	 ZB75m1GXpSByd0tBzNm4EKmreHNzSlse4wi/bldmikCergbt7FQhVkNlQyGElotB7E4Gm
	 w+N1XcpejFpvNG9mQkZaiSgPUck7Zq0jrQG0n0Oi3hRncB3XD6pnK1eCsDQ6F+ARcdkaQ
	 1Hnbe3ZoWqE3Be/SQI68ipHMuZS2y91Wm7sPJ6oWU4fj0yu3kKHURxcj7NHxtMJmQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="5u9/4vap";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435F7606A33C;
	Wed,  9 Dec 2026 15:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435F7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5u9/4vap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=2q6+/UtVzpcEla8bFuC7e1sS41s2USP1WdIWy3t3J+A=; b=5u9/4vapqgCVvJsp3yYnX3KVlL
	YVQx2a6Wa2bv2VOJjWk5wYHLBT8PzToDKoK7ICTDUP+vJ6+ydYPPho2Hdzpy+LCn4+KGXjOVypnoM
	bN8xoBUB7LEg376iN3yXI5SlwU/Ga1Ux4jbHT7mDnDQiINllkYVCC9pcEWoDPYp5/4JE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbJw1-0049nu-95; Wed, 09 Dec 2026 16:50:25 +0100
Date: Wed, 9 Dec 2026 16:50:25 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, kernel@collabora.com,
	netdev@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next 01/23] net: phy: Add .validate_aneg driver
 callback
Message-ID: <cf741509-a741-4edb-b630-4c8f6d1cf3db@lunn.ch>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-1-f38c790f65bb@collabora.com>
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
In-Reply-To: <20261209-as21xxx-gen2-v1-1-f38c790f65bb@collabora.com>

On Wed, Dec 09, 2026 at 06:09:02AM +0200, Cristian Ciocaltea wrote:
> Some PHYs cannot advertise an arbitrary combination of their supported
> link modes.  For example, the firmware of the Aeonsemi AS21xxx PHYs can
> only be told the highest speed to advertise, while every slower speed
> the PHY supports is implicitly advertised along with it.

https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html

No more than 15 patches in a series.

We also tend to interpret that as also no more than 15 patches in
total active at once. So you probably should wait for the net series
to be merged before posting this series again.

   Andrew
