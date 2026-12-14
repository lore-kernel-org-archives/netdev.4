Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282675;
	b=piTaxaICoVKtbcmqF/paVeWT7IDdB33VGk4P7dC4oqY81F/6NVh69y7wykW+4R2S4yc3
	 SPcfLbka/nvGFoc1ZK9wNUMHYujeMR4RsP3YARCsoH9WHlPxFf/hoG/M5zPXwRB20JIsQ
	 YvCunEd+s68dc1ovaTuNaYhqSIXH31YAEPH9Zq99TSG4OVojYeUwjEbwXCDJ7WS6z8KAR
	 fKToDunTJHqUufCJWIvUc+ZYaCZFFEooRS4quiE7wzIgbYfPSOeUbGRtXzNEbU/8ueDpl
	 06BlgF0+noqyw8Hl8b/1G+ar1gabZGvB7n0GfKiuHfv7g5DYGeezE/VzT7UIpnwkfhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282675;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IkPr3w8DZHfO65D3ubSvGEU2u0IuxKGfYbqxQ2jcC38=;
	b=kJPpjUm2MklFTL82Edoi7RCzGeV4LX90D6t50fsVZum/5YzJQ0jj3+8siVtTaQlPnXlW
	 S4uzP1kkCs5m+XgUND8S3TTf/9+IUMQ073nEBMdbt84BI++xcmgMhXlXFYeBnowaukNmN
	 8m07khHY3bFi/E3ZlOkuDma3pYvupdDcREySsCijLHfVttTR3pb96dr8TiIAa6yfRWyZh
	 kwc7vEyMbewnZ/95v5RKn1Ze6Y6pzXcszSF4cw04rDSbkkamb2dmdk7RwQglw9TRiPYj0
	 tm/VYpIOSwM/XDCcpBx1b6GjjoRdb5bg6Z6Z2N2jeG7pDKgs6typpVAX9Gsbg7VgtJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JZtZx7gy;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CABC606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CABC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JZtZx7gy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=IkPr3w8DZHfO65D3ubSvGEU2u0IuxKGfYbqxQ2jcC38=; b=JZtZx7gyjgiM6x02iiEMZZSIuV
	YOx/bRavZPHCaCMaQkZAXEuhEFFIM8+9m8IF0vnjYsDzZNTnD2Ubvko0ZyluIH/HzjOb8LtwipMmS
	88OCQrturHSF1I6JdgpwPH/qcOcDuIqgJsOBjJZSHhfnT9hV72t54RFYsnuiHz3M0zSc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdDKA-005A3Y-KI; Mon, 14 Dec 2026 22:11:10 +0100
Date: Mon, 14 Dec 2026 22:11:10 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	Filip Jensen <dev-Felipe.Jensen@duagon.com>
Subject: Re: [RFC net-next v2 1/1] net: ethernet: add MEN Z87 driver
Message-ID: <6b7df4cf-a977-4b8f-9587-300dca68f887@lunn.ch>
References: <20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com>
 <20261210135423.51961-2-dev-josejavier.rodriguez@duagon.com>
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
In-Reply-To: <20261210135423.51961-2-dev-josejavier.rodriguez@duagon.com>

> +static int z87_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
> +{
> +	switch (cmd) {
> +	case SIOCGMIIPHY:
> +	case SIOCGMIIREG:
> +	case SIOCSMIIREG:
> +		return z87_phy_ioctl(dev, ifr, cmd);
> +	default:
> +		break;
> +	}

phylink_mii_ioctl()

> +static int z87_mdio_write(struct mii_bus *bus, int addr, int regnum, u16 val)
> +{
> +	struct net_device *dev = bus->priv;
> +	int res;
> +
> +	/* wait until a previous BUSY disappears */
> +	res = z87_wait_status_busy_change(dev);
> +	if (res < 0)
> +		goto mdio_write_out;
> +
> +	z87_write32(dev, Z087_REG_MIIADR, (regnum & 0xff) << 8 | addr);
> +	z87_write32(dev, Z087_REG_MIITX_DATA, val);
> +	z87_write32(dev, Z087_REG_MIICMD, OETH_MIICMD_WCTRLDATA);
> +
> +	/* wait until a previous BUSY disappears */
> +	res = z87_wait_status_busy_change(dev);
> +
> +mdio_write_out:
> +	return res;
> +}
> +
> +static struct z87_private *z87_config_to_priv(struct phylink_config *config)
> +{
> +	return container_of(config, struct z87_private, phy.phylink_config);
> +}
> +
> +static void z87_mac_config(struct phylink_config *config, unsigned int mode,
> +			   const struct phylink_link_state *state)
> +{
> +}

That arrangement for functions is a bit odd here. Why not have the
rest of the MDIO bus driver here, after the read and write functions?

> +static void z87_mac_link_up(struct phylink_config *config,
> +			    struct phy_device *phy, unsigned int mode,
> +			    phy_interface_t interface, int speed, int duplex,
> +			    bool tx_pause, bool rx_pause)
> +{
> +	struct z87_private *np = z87_config_to_priv(config);
> +	struct net_device *dev = np->dev;
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +	if (duplex == DUPLEX_FULL)
> +		z87_set_mode_flags(dev, OETH_MODER_FULLD);
> +	else
> +		z87_clear_mode_flags(dev, OETH_MODER_FULLD);
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	spin_lock_bh(&np->tx_lock);
> +	if (!test_bit(__Z87_DOWN, &np->state))
> +		netif_wake_queue(dev);
> +	spin_unlock_bh(&np->tx_lock);
> +}
> +
> +static void z87_mac_link_down(struct phylink_config *config, unsigned int mode,
> +			      phy_interface_t interface)
> +{
> +	struct z87_private *np = z87_config_to_priv(config);
> +
> +	netif_stop_queue(np->dev);
> +}
> +
> +static const struct phylink_mac_ops z87_phylink_mac_ops = {
> +	.mac_config	= z87_mac_config,
> +	.mac_link_up	= z87_mac_link_up,
> +	.mac_link_down	= z87_mac_link_down,
> +};

These i would of put in main.

> +int z87_phy_register_mdio(struct net_device *dev)
> +{

I would drop the _phy_. An MDIO bus is just an MDIO bus. It might have
a PHY on it, it might have lots of PHYs on it, or it might have an
Ethernet switch. So it is best to just consider it an MDIO bus.

> +int z87_phy_register(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	struct phylink_config *config;
> +	struct phylink *phylink;
> +	struct phy_device *phydev;
> +
> +	phydev = phy_find_first(np->phy.mdiobus);

phy_find_first() is not great. If you can avoid it, it is better to.
Embedded systems use DT, and the MAC points to the PHY using phandle.

> +	/*
> +	 * Address 0 may be a broadcast alias of the PHY, which its driver can
> +	 * disable at attach time. Prefer the PHY's own address when present.
> +	 */
> +	if (phydev->mdio.addr == 0) {

It is annoying when vendor break the 802.3 standard and have a
broadcast address. Ideally you design the board without the strapping
to enable it. Does this board actually strap the PHY to use the
broadcast address?

> +		struct phy_device *next = phy_find_next(np->phy.mdiobus, phydev);
> +
> +		if (next)
> +			phydev = next;
> +	}
> +
> +	config = &np->phy.phylink_config;
> +	config->dev = &dev->dev;
> +	config->type = PHYLINK_NETDEV;
> +	config->mac_capabilities = MAC_10FD | MAC_100FD;
> +	if (np->phy.hf_supported)
> +		config->mac_capabilities |= MAC_10HD | MAC_100HD;
> +	__set_bit(PHY_INTERFACE_MODE_MII, config->supported_interfaces);
> +
> +	phylink = phylink_create(config, NULL, PHY_INTERFACE_MODE_MII,
> +				 &z87_phylink_mac_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);
> +
> +	np->phy.phydev = phydev;

You should not need to know the phydev in the MAC driver. Only phylink
does. Although it is not relevant for this hardware, there are boards
which have two PHYs, and only phylink knows which is which and which
should be accessed when.

	Andrew
