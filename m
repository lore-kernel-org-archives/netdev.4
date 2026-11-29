Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970724;
	b=NN7c07baTF9wbN5503Y023b9K/2Jn4qmgIYEgHp6N4nLbZGD1LOpBs0zHy3SatsZ27mv
	 7r2zuEuqH42xEHPpRIhNqj67uOgCQMEO2SqZlMok5ZtQGZ6t+mbi1GdlocbgvgvtVDrm9
	 tk2PrvjgUpNe16ymbjrWWt7AtVLdZFe1qwAi6wgVgr2pwnrSthjVOrI1aufUh4UJyKkqm
	 3CsFbUVVwKJjcSFhQ9wjgaEsQVtkeuTrv+bRaId99ozjxM7yhSmaqdrS7x0LoTr1kdmWn
	 Hk3MG7ecvj/nOpLUbJOEty9F7AWlRh0HEwW0c9rfo0MHJ5JMe6JNO8d05jULi5vdYHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970724;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=P8vOwOYO+zAM2rYrjw0NPuR0V+pTgMeOSexp3p/d8NU=;
	b=ZJAGc446dq+W6cm0dlYB5mwhzOpEQv2c0y+p0J9tYLvVkSkkE7tiherONL8Z/vFmOavt
	 2LiMet6ymn2/3R1FBfqHyeUKdhFtIldnidE+/PXXfQy3+CoXpOhvjqdnoybvw45bbk6Ok
	 pSELCbHNBn4Ij4SgWO01gNFUPY0z8dlEBZyWe08TY4Wg0QqFionM+vABVrEIo5Lx2EFNN
	 es/GprRGr4UY2mrGMRkrUirshvJZ5op10ok6ZlTm7+yv+G2daflpQNf6sHupU8ybAARTR
	 HQSsUXHV/+Xm4BE6XPRfZPpz3lo7XF2SToISA2Onymg6QBhpSTG2OWdQ78iL2VX0CvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=A7xIzAB3;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDB0606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BDB0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=A7xIzAB3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=P8vOwOYO+zAM2rYrjw0NPuR0V+pTgMeOSexp3p/d8NU=; b=A7xIzAB3H9KmyX6+WaL6Ng24WF
	GIduBrC41U5ztkHqfN1J2XbPugpOdb6NVxZUmTXf5VuBRTkibGChQaENzSWIpDerZ4VhpvHaL0zl+
	N1ATenGFwi1HYkQzFC1Y0s1L7eKcpqNc6MY7NVU4ne6x/JyZ9/f8+aW475C3rHnKv9PM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXi1Z-002AkK-P0; Sun, 29 Nov 2026 17:45:13 +0100
Date: Sun, 29 Nov 2026 17:45:13 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Frank.sae" <frank.sae@motor-comm.com>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, davem@davemloft.net,
	netdev@vger.kernel.org, lingyu.zou@motor-comm.com,
	xiaoyong.li@motor-comm.com, jie.han@motor-comm.com
Subject: Re: [PATCH net-next v5 1/1] net: phy: motorcomm: add YT8831 2.5G PHY
 basic support
Message-ID: <7a511164-b5f4-4aa4-83b6-075d83098ac3@lunn.ch>
References: <5781d5a7-68e8-4837-8eb2-c47ec2f75507@lunn.ch>
 <20261126064622.2757584-1-frank.sae@motor-comm.com>
 <20261126064622.2757584-2-frank.sae@motor-comm.com>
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
In-Reply-To: <20261126064622.2757584-2-frank.sae@motor-comm.com>

> +/**
> + * yt8831_config_aneg() - config auto-aneg
> + * @phydev: a pointer to a &struct phy_device
> + *
> + * Returns: 0 or negative errno code
> + */
> +static int yt8831_config_aneg(struct phy_device *phydev)
> +{
> +	int ret;
> +
> +	ret = genphy_config_aneg(phydev);
> +	if (ret < 0)
> +		return ret;
> +
> +	return genphy_c45_config_aneg(phydev);

That looks odd. So you restart the autoneg twice? Are there any other
PHY drivers which do this?

	Andrew
