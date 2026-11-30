Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010829;
	b=mn+eqOmBKR6JOXpKAtpvM50MPOtWUq8ucPsAMCNj8SWGkD03dyjDOf2opr/PQnsKV/ho
	 NqqI8qEGZ3O9A8/nNLyUmKwTDiheM5nJA47xG0YsiZqMEp30QYtAOStukB6tWMZa0b4mn
	 v7ZIaEQPyj9+67UMfmHcuU4Gfe31Gdb2eiQzA6aCoL8FDIL0G0A7qI/raSm5lr/U6pbGM
	 EQBQXMTgdebLd1gmKi7ggUEe6BbAEty+AeVCNtGYSYOiy5NjoVIoucKzQD8xcAKgYZXDX
	 4C5gCG+x1zDekz6IauDIWp5zt1lXUFkJ4BsiX64H2fLSpnUMcRgG+J0HPuMW0JSazqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010829;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=rxzSK3tiNlolxzhu4ehFBPLdb4GSn3m9sfivfUGOoq8=;
	b=f0DRlfyRub2RoYjpRyL7clpa80kQbBG/RBNKqtea7N348giUdLKhW5ncZT4/Sz9EuHB6
	 K53c6szTSxNn+NG3E7Nkox39s4KSLgzsja7TYFYdGI2vTm0lj7JUP1PWCGdD6yBnLYyq+
	 4vC8xRbJ5yflJZVPIFabIJxY0QIKxcmq+2ozrL5KDMFmh0VOiBuEiZZgFof/Vebw8WbH1
	 E+un1mS47BJ4xQG4jhCot/tQFstGa6Wq4Ry0PqWGklC3vZV1wAxFK5xKZy8R7TOXW8nAG
	 zFYhuS33q9x4fX+OeOjqjt95puX9TbGS3dzzszNDCxSkiN00AkzOtLFdgLSxTxKMw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="S/VKjTru";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2194606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2194606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=S/VKjTru
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=rxzSK3tiNlolxzhu4ehFBPLdb4GSn3m9sfivfUGOoq8=; b=S/VKjTru8oNgPlOnAkcOxfnl+K
	09R1UwPpAwAEcMZPv7U+Q3xAHHVE5TJ/MpjbGw0wgqi9UmzW2S4qdaVUc0eQwj+xyPbfVOCJXDHxz
	Qd6tJloocMJnCXLHTdIAddLDuh6GCxBL8s6ES7zB6ewzZYl/jpwc6U0uKfIv6M/lacn4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXsSU-002HVf-2I; Mon, 30 Nov 2026 04:53:42 +0100
Date: Mon, 30 Nov 2026 04:53:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 14/14] net: phy: as21xxx: Release reset before
 reading ID in match
Message-ID: <544910f4-6f2c-4677-b9a9-045859ec1049@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-14-1bd2eae6ccbc@collabora.com>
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
In-Reply-To: <20261130-as21xxx-fixes-v1-14-1bd2eae6ccbc@collabora.com>

On Mon, Nov 30, 2026 at 02:55:21AM +0200, Cristian Ciocaltea wrote:
> The Aeonsemi PHYs report a generic PHY ID until their firmware is
> loaded, so the driver reads the ID from the hardware while matching
> instead of relying on the ID cached at bus scan time.
> 
> The PHY only reports a valid ID while out of reset, which is not
> guaranteed.  phy_remove() asserts the reset and phy_probe() deasserts
> it, but probing only happens once a driver has matched.  Rebinding the
> driver, for instance by reloading the module, therefore reads the ID of
> a PHY held in reset.  This fails to match, leaving the PHY in reset with
> no driver bound, which cannot be recovered without a power cycle.

We don't do fun and games like this. We just require the compatible in
DT contains the ID, if the ID cannot be reliably read from the device.

   Andrew
