Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968123;
	b=aWNYp64elePdhjz/gBQVKpJh5IIKawzPihK7x/v/keBk5U1NfiWWm74OkQF9atFEN8uY
	 0TRDrAIJc9FD2oNTQqExhP58KDB01fu6EJgC0eEnbXsNVxhZHhbFQ0jv5x1S3HJEn/onn
	 2KBuzXrDU5f8vkMbBrEybcMC7+RduUQ82bU1P7WjbEqeU4WUj/QVnHqEQEURC1DH/stB0
	 cxaaGBxlZmRqKDz4PTE4Q5kbbALMHCi+ReX7Mn1dRy6KfuMo9RbwLKEOX68E0/ju9X4F/
	 tzdXJf9Zl5UHR6fzHM4OAM30WaVUJcH3PfojvCmVunun6Pmv/eOfUhVy/e8+yN76T1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968123;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=nxQOPs0mrD5tz3HY4UHxpWVIbZo2K9lFDyOoQ3W9oiM=;
	b=iEUw2GAyQzbDEqwAgp75QAmKmMBTTwPuRPUulWvVIULB9tL2WU+Dr55Rbp/wcN+oU9sZ
	 TkCdLWfxf9HRRUGNtShc/N2ZkUccSVmqWkOukrqfDcCIbXgfgTeqtdQXXSOVD8v1Mq/8I
	 zTLF2BVeYoAbB2cPtm0w5wHhTUoM8kibEIpzk5WyS/xDCORclF9TgYaJibxz7in9+wPbb
	 /ZEuUaBS7Bwxm0qzdrtDQJXEwIkr/gjxEHg4sxxvOcxeoI8t693DubiXgyaRjJl34B+Q7
	 e4JUVktU1lTuNpRvE91WvSEa/tPQFdT79SHoXZ7ayDerBjOLN7ty5MSm9+q2oc44AOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=OMGRcWKh;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18D3606A31C;
	Sun, 29 Nov 2026 16:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18D3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=OMGRcWKh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=nxQOPs0mrD5tz3HY4UHxpWVIbZo2K9lFDyOoQ3W9oiM=; b=OMGRcWKhjXwrPqUnwbyfuAMyfp
	igHVaD4EKRMv59+YQcoLvs+SrKw7nyM5vX4JTtHdh0di1vDXelQSwuF03h83khlPuY4z7oTwOWe6S
	TaFu9JTb1bEigjfC19TBoMZOBwBD4AL+/K8FJrV7AHE/U/62BYSqArvSPd2f8NwKO+6M=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXhLM-002AMp-Rx; Sun, 29 Nov 2026 17:01:36 +0100
Date: Sun, 29 Nov 2026 17:01:36 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next v4 5/5] net: hix5hd2_gmac: Support fixed-link
Message-ID: <ace68f64-afa3-4708-923e-5a64562e3359@lunn.ch>
References: <20261126005524.4156940-1-mmyangfl@gmail.com>
 <20261126005524.4156940-6-mmyangfl@gmail.com>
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
In-Reply-To: <20261126005524.4156940-6-mmyangfl@gmail.com>

> @@ -1176,37 +1176,55 @@ static int hix5hd2_dev_probe(struct platform_device *pdev)
>  		hix5hd2_phy_reset(priv);
>  	}
>  
> -	bus = devm_mdiobus_alloc(dev);
> -	if (bus == NULL) {
> -		ret = -ENOMEM;
> +	priv->phy_node = of_parse_phandle(node, "phy-handle", 0);
> +
> +	/* In the case of a fixed PHY, the DT node associated
> +	 * to the PHY is the Ethernet MAC DT node.
> +	 */
> +	if (!priv->phy_node && of_phy_is_fixed_link(node)) {
> +		ret = of_phy_register_fixed_link(node);
> +		if (ret < 0)
> +			goto out_disable_clk;
> +		priv->phy_node = of_node_get(node);
> +	} else if (!priv->phy_node) {
> +		netdev_err(ndev, "not find phy-handle\n");
> +		ret = -EINVAL;
>  		goto out_disable_clk;
>  	}
>  
> -	bus->priv = priv;
> -	bus->name = "hix5hd2_mii_bus";
> -	bus->read = hix5hd2_mdio_read;
> -	bus->write = hix5hd2_mdio_write;
> -	bus->parent = &pdev->dev;
> -	snprintf(bus->id, MII_BUS_ID_SIZE, "%s-mii", dev_name(&pdev->dev));
> -	priv->bus = bus;
> -
> +	bus = NULL;
>  	mdio_np = of_get_available_child_by_name(node, "mdio");
> -	ret = of_mdiobus_register(bus, mdio_np ?: node);
> +	if (mdio_np || (priv->phy_node != node &&
> +			!of_phy_is_fixed_link(node))) {
> +		bus = devm_mdiobus_alloc(dev);

Fixed link and mdio are not mutually exclusive.

If there is a fixed link, and no mdio node, you should bail out early
and return EINVAL. The DT blob is invalid. But i would always expect
to register the MDIO bus for all valid configurations.

   Andrew
