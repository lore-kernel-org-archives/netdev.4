Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590028;
	b=PYDP+OQ5z/rW8PL0RZ7jHmiRq2jeGC+g5C0XO2ETXTBIunrhaSR+QvIJ0bg0MS/bM+CB
	 KP9G9ma77o82oSiZQ029bJzZJtU/0mTwYBmtU/7crdAE6N5JoOmgfr4mfmjHoZxOauoaB
	 ENEGquIULAPHa6G9++/jApFx31P8Mk4uFVtvQyMTtIh4aa5+VaIWLR+7dT9j4YZjZ8yvW
	 Lj+HHto2Fm6ntXKvjhdNfvFSmIMEVFdcMELvdSQhXZu6w/ZjhHApcWcaN00W0eaKO6mcK
	 IB5Tyyx9YTa+DW+YL0cG6DP5F/oDFpDcJ4G803qpO1soCaVFmPS7D3/oDTZdROhcGQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590028;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1PnO2vbAZLPvcVGwwKOXd+K+z0tdZ/afnnCTu9iLNm8=;
	b=CafWxhdsIOhklkZN8uqceKmeUS/OPYgW2ZYQH3yaX1sBqDHRViQUNhqt57v3fg5tO8wn
	 AmEMv+1tWbp7DBhlZmGWmBDpH7aVuolq69L/TRthJpnsNs/qOiD6ahf7oLplPcbjGY5hB
	 y9iL4QZ8HZC9pyCswbHJiBiqxdL/PdNXG4Z0wE+CqWY1UzTpifBN8njtHtFYIKXDDXDpG
	 TkzUikszxFxNJDVKds1Y2T7qxV83FNDDupe84yELo+f2nWFUYb4KeN1lNDeCl3W3nXdAj
	 vZjfychrEWWMwhe7V8gZQ025Ez4dfC//9Z+7MPPu0A1BMt+5LQysUq3PVuNRwKYe6/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vz1z8+MG;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE68A606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE68A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vz1z8+MG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=1PnO2vbAZLPvcVGwwKOXd+K+z0tdZ/afnnCTu9iLNm8=; b=vz1z8+MGohFV8VP/mIGBzYUQwX
	9QXVoGmsp5rGyHGWKNITpEqIB+nZoWzA1SgTgWVFlQfb/eOarM/44ObL/ZAOiO+b2Q9D/oAX9uXSQ
	1EbGSv/lfkm4b81URpLfhYlikUc0AyYmUQwtSr0eB3HglXveFVB+HfHE1I9ZRwL0zvzc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeVHO-005sCD-8K; Fri, 18 Dec 2026 11:33:38 +0100
Date: Fri, 18 Dec 2026 11:33:38 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: weidongw@illinois.edu
Cc: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
	Keyur Chudgar <keyur@os.amperecomputing.com>,
	Quan Nguyen <quan@os.amperecomputing.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org
Subject: Re: [PATCH net 3/3] net: mdio: xgene: Return NULL when PHY
 registration fails
Message-ID: <93de0488-0e77-49c6-af97-d5b5daeba4e1@lunn.ch>
References: <20261217-kbug-l2876-v1-0-d94a49a35915@illinois.edu>
 <20261217-kbug-l2876-v1-3-d94a49a35915@illinois.edu>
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
In-Reply-To: <20261217-kbug-l2876-v1-3-d94a49a35915@illinois.edu>

On Thu, Dec 17, 2026 at 03:29:39PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> xgene_enet_phy_register() frees the PHY device when
> phy_device_register() fails but still returns the pointer. The ACPI
> path stores it in adev->driver_data, and xgene_enet_phy_connect()
> later passes the freed phy_device to phy_connect_direct(), a
> use-after-free. xgene_mdiobus_register() takes the non-NULL return as
> success.
> 
> Return NULL after freeing the device. xgene_mdiobus_register() and
> xgene_enet_phy_connect(), which reads the pointer back from
> adev->driver_data, both treat NULL as a failure.
> 
> Found by a static analysis tool.
> 
> Fixes: 43b3cf6634a4 ("drivers: net: phy: xgene: Add MDIO driver")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

This looks correct:

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

But i would also say mdio-xgene.c is doing very odd things here. I
don't know of any other driver doing this.

    Andrew
