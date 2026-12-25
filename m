Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189509;
	b=ndgiHSqsd/twDmkpa8/g/gxDthzN6W9H4Hcj38yMnrXzxpf0iurd/xqLZKVrxRmQoXe/
	 2PiFOn0ITRnd514HMZzdqFTsfsMgAQQ1Dp/nHAe7maMYnr/tQy+wOKpdKGKKDkD+5Hhs6
	 oZTLrE8rmcfflt+rQdU83OUsgaQZcmr6eYHEv/dN4zwJ49O09VKaBLJDPOiv+EwExXAVJ
	 SkyoDBbHG7WCpzB3f6eez2GWjPRE9fu0E+Kfd9DXn8XQPwZZ+gFCcTwQiFVnwcV5iJWRd
	 0nF1n97l/5iRh4+PUIbaSSFgDD2Ol5KziBiWC+sieD/6AJwxyc6fu8iCVFORz4h9/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189509;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=c20ElmMz8DbTQeKiruduGc8ZPr0IqAzY8U/OeSg5fwI=;
	b=sFMjFsPOFYkF3ae1aQY6itRydmjyntv+nCfQ+UrjaBrziAQgkTi+BoO7SUVTtV1jeLM6
	 FIr3P3Ra91UJfNpFNSJcRvV7L6E+aruId5eyTA3Ht6RrZYrnurAOZKKi0Ugekegr4IjEd
	 4Xsa8sQBz48PEvOcyA6Tn1pkSBgizGdj7OgOO/94X2AeIEOlHXU0YQoQbfv17V+O1T4rl
	 8izQETqGDUPK/V/khrlHjQGOeBmhXWRiWGOUNAwQWpkC7sHOZXkcmpETHB8xybSkte8fz
	 i0ZR8CdGdP2QjiCZGNErm1EEhmYgBngIheRoLwbfL8gHOxmjMhqpVULHLeW2IP8UlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cu6Lndyz;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4DB606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cu6Lndyz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=c20ElmMz8DbTQeKiruduGc8ZPr0IqAzY8U/OeSg5fwI=; b=cu6Lndyz7/vRPkWVK0pAYT1Ty1
	G8UM9GKAvod7jBZ84jspFcOebO8y869m6P3WziQRpUWjMdpBBC0wrKMLCv1XJFVZHxTGniMbLMh3O
	n80tBYiUxfKpjvXeYtdyAu7BX2kC4C7XDbqr7Gl4x1u5tkj9tzOW5cUMy1oklHYAsH90=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xh1ES-0071md-Dg; Fri, 25 Dec 2026 10:05:00 +0100
Date: Fri, 25 Dec 2026 10:05:00 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [RFC net-next 2/4] net: phy: let drivers declare Clause 45
 registers
Message-ID: <10a04062-9ca4-4700-8937-915876f61b0e@lunn.ch>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
 <20261225035510.1254120-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261225035510.1254120-3-shengchao.guo@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 11:55:08AM +0800, Shawn Guo wrote:
> A Clause 45 PHY can be found via Clause 22, for instance when it is
> described in DT by its PHY ID without "ethernet-phy-ieee802.3-c45".
> Its driver knows the PHY has Clause 45 registers, but the core doesn't,
> so phy_probe() reads the abilities from BMSR/ESTATUS and the
> autonegotiation helpers use the Clause 22 registers. Drivers work around
> this in get_features(), by calling genphy_c45_pma_read_abilities() and,
> as c45_ids is empty, by filling in mmds_present or calling
> phy_get_c45_ids(), which needs a bus with Clause 45 transactions.
> 
> Add PHY_HAS_C45_REGS for drivers to declare that the PHY has Clause 45
> registers. When the PHY was found via Clause 22, phy_probe() reads the
> devices in package from the PMA/PMD through phy_read_mmd(), which uses
> indirect access over Clause 22, and sets has_c45_regs so that the core
> uses the Clause 45 helpers. If the PMA/PMD isn't reported, the PHY stays
> a Clause 22 PHY.
> 
> The read happens before the driver's probe(), so the driver sees the
> MMDs too. has_c45_regs is reset from is_c45 on each probe, so a
> different driver bound later doesn't inherit it.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  drivers/net/phy/phy_device.c | 47 ++++++++++++++++++++++++++++++++++++
>  include/linux/phy.h          |  1 +
>  2 files changed, 48 insertions(+)
> 
> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index a9f3d2489386..1f26d4058bf4 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c
> @@ -3825,6 +3825,46 @@ struct fwnode_handle *fwnode_get_phy_node(const struct fwnode_handle *fwnode)
>  }
>  EXPORT_SYMBOL_GPL(fwnode_get_phy_node);
>  
> +/**
> + * phy_probe_c45_regs - find the MMDs of a PHY found via Clause 22
> + * @phydev: phy_device structure whose driver sets %PHY_HAS_C45_REGS
> + *
> + * A PHY with Clause 45 registers found via Clause 22 has no devices in
> + * package read at discovery. Read them from the PMA/PMD through the MMD
> + * accessors, which work over Clause 22, and if the PHY reports a PMA/PMD,
> + * set has_c45_regs so that the core uses the Clause 45 helpers.

There should be existing code to do this. Please reuse it, refactoring
it if needed.

	Andrew
