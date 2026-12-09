Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855923;
	b=ZpYGL4+gGceatHaWk5o7lg8H/9pvESCfgwh8NjshZeQN+3bcTPyLHkisJuoNOLmYsOoR
	 YQ1LwCP/O4GFGqaTJKsQphj+88lw7D8qqb0U7ErFSM/L66UjS1t3Foa9nUwyspK/KB8Do
	 D85/cv6jzAqzWdbVcQw0Top1WDb1UF9dj8/h/JIASE/2qs+siZhPYK3a0lkVLnuavFaHN
	 erm0ryhdyo/SmYXvDEm05OQ1ztSQWiGp/lr2mPOeVfq5O9ePSzrx5XQl02cfQz5S9QzSP
	 iADx7umJ5CseTNbQUCKz/7Qv/WgAJNU0mA7CV/R+hYHBv8VYj5rke9bxlRFXXS68sSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855923;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/qDV3vO7pOhpQIBtT+fliO3s/XwpsjjZPCyS98+QhMg=;
	b=u0Fy1bWkUg+3uZYnvjEIvtFQnPYa/PNofptk0s4G1UDtIGRcat51ZQdul41SyusDw7hx
	 jPPl06tGFWACSm99cA5zeHzgxCtifETzDw2d2cydruuWkdLtpm7cgaXEytxc6Yxwy0llG
	 LPx82Dn42n3iRmbEBmfeRNI72jsMDFB5Xb4qu/+6v36PvGZClW66gRL1He/DTP9tQ/6bO
	 XYWExw9JgLTUarIjJ/+tGpOyVhAJKLv5qc6GcQ0btcs5WGRZR7dx6md6fG+I8GIvcpKS+
	 I+3lcfiehOs57FhWDelL390UTJM6/hFs3e+OVLtXB1Pj31qt3NxJZs69ee8pk0qhgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5IcWNFSK;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9CE606A31A;
	Wed,  9 Dec 2026 22:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5IcWNFSK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/qDV3vO7pOhpQIBtT+fliO3s/XwpsjjZPCyS98+QhMg=; b=5IcWNFSKUYyjt/NJlgiXFlAKxb
	LBRn3SOPEc5+oSVzt1p18IWv9o+KjFofuhN8YyELcYY5NErd/4go4ubVFxnjWTHvFSxSXQAtfhahx
	0JJKTsxZsEXJ5WiBa9hkttsHg1Y7//zhkpXyQUxYKPaAVS4tRhx04FCoDFD7RrwtOCXs=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbQJ0-004EAa-EB; Wed, 09 Dec 2026 23:38:34 +0100
Date: Wed, 9 Dec 2026 23:38:34 +0100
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
Subject: Re: [PATCH net-next 02/23] net: phy: as21xxx: Reject unsupported
 autoneg advertisements
Message-ID: <f7c7ac82-a27e-458b-983f-b0357dd5532e@lunn.ch>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-2-f38c790f65bb@collabora.com>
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
In-Reply-To: <20261209-as21xxx-gen2-v1-2-f38c790f65bb@collabora.com>

> +	/* Slower speeds dropped from phydev->supported by the host, e.g. by
> +	 * phylink due to interface limitations, are still advertised on the
> +	 * wire, which cannot be prevented here.
> +	 */
> +	linkmode_and(required, required, phydev->supported);

Let me check i understand. If the MAC can do 100Mbs and 1G, but not
10Mbps, it does not matter, the PHY is going to advertise 10M, and
potentially the link is going to negotiate 10Mbps.

Maybe we want read_status() to look for this FUBAR state and actually
report the link is down? That is probably better than reporting it up,
but no traffic flowing.

    Andrew
