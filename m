Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831802;
	b=KeeNvQePbp/SHgnsHAil94ca0Bl1TUL0rFHOP3fKqFS/XTxBgmkPKh9UnEen2fk5GEbH
	 85m4U3dxFsVc22AUlLJVU2WPslWl97zjov/LJTh8Q1GgHn+iIucXM84LxCpLVTWfzCGlR
	 SMFToxcWU8zbaFeSRlF+m4V6mwAKYXYYVYnDq4I8X3ZxcUFfpDTs1wAcnUVmPOK4P74/d
	 QfGhzE6Iea2cXrfMlzZA+PI/sYRllFA5glD3fkcxcQbiUfMxfNPwhMv/3rpRqZrZigs+w
	 9LsfM0MZ0IsyaKcJh8lvCXNJ98N3GWgoigyF5pr/wWP2EaNRIXXMJc3FN7zz7SAkM2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831802;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pFbqAbXduAyryLzk0d7UbFw5/j2wu14U7oBa/XManvs=;
	b=YdRWIeSx9PoU3ygANPHBhk840anhch5rP7mWSU+euSypzPQpfabO+aDX+0iThJ2jTXGC
	 zVl68hodBcQGt3BLbgpw/EkUw1Xu+FdwAu8WlOsbemCPFT2lR5xrEFLELQQ6gXJfh+BH5
	 +17TqPZw6XL/fWKDgTzdzNQMUIuxLiSRhQhmZFnSr7XMtMkGyM4zgZBTNi9CcwZ2NIEMZ
	 BjX6XEor1jXXH069sDhHuzwksxxhaxF9GsLiyerKiOnGKsQ10INW+8CtOO+UpqZF+2B1n
	 avKi7wh+RqwAGOF02fJCNB0mRDKHCzm6Q/JERCl2tv64QWPBA1grvQDnZB3+GuaM3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CNRcGs3s;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F08606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CNRcGs3s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=pFbqAbXduAyryLzk0d7UbFw5/j2wu14U7oBa/XManvs=; b=CNRcGs3sRIv8ez03kD424pbYJy
	9n/VIpT2ZISBOJyIKNItsr2ekVG8Z7FyqTAFdcR+i4ePCz48hOZS36ztY6g44zoNW36m48VGyW3/Y
	nkme/pI5O9zQA3vbUk6YLMlxdy/+yUqL71XsoU1SFLa/QiZJjdE5vu9K6fJyqabOlZH8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbK1z-0049zP-3E; Wed, 09 Dec 2026 16:56:35 +0100
Date: Wed, 9 Dec 2026 16:56:35 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v2 06/11] net: phy: as21xxx: Report the twisted-pair
 port
Message-ID: <12d97a45-9d76-4506-857e-108786fff804@lunn.ch>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-6-a867366a7806@collabora.com>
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
In-Reply-To: <20261209-as21xxx-fixes-v2-6-a867366a7806@collabora.com>

On Wed, Dec 09, 2026 at 05:22:52AM +0200, Cristian Ciocaltea wrote:
> The supported link modes are read by genphy_c45_pma_read_abilities(),
> which doesn't set any port type, so ethtool shows an empty list of
> supported ports.
> 
> Add a .get_features callback that sets the TP port before reading the
> abilities from the Clause 45 registers.
> 
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
