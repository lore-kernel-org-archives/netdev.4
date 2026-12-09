Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855496;
	b=qfNt30RKWeJ27I8B9TsSg967Cx47ypE/CgKokDw08n1z99Gql+hCchYXhBuwpaEfvYiN
	 UzXpLsIMIuiPpTE5GXT6CD4zjHl4TZ+EPQYaaEAa962+xu42lFpAs4vVM4cDtqkLF51EM
	 RxllJ3vkbVdpH0w/1qwmdgk1aTfegOJcVA1Uc52iIRMy+Y3TX4ZgAMYxYtuU8LtxMnvfH
	 MroErcW/CQ5D+V7TGht0HJ+ScFgO93K1P3ZKZrmM8DVQ6vuIXmosOPMioMbRHY5z47rC3
	 BkOFZiJ5HKIQLH3R0UkXoJFtnriceCqvsPNQCYBSoZC7RyhKI7sm0XEeHMpiIw6VYIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855496;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8/77V0ipeb9W4I+jzIp3Hxk+30sp/MqnexyDvTGBPqI=;
	b=nIDxpBLyaLMCZc8/a9miKp7cUGoZcv+NFlgl+LoH1qwhB5FSj/O9NMDIbvOeOn9WnRJx
	 KlmVBtgoHjJm3qMxbgIfOQVpHFd4KDfL1QR7Ueb5eqjoYau6Bn0+XwZ1g9zZpAJjwQOqn
	 9CoQzxYH4e9eaqcj+Elxp01fMZjElcplc0ajVRbh8c5seA5plfZ3ObWc6n1OYDvm3XfQM
	 DkKbrZBXWk1Xlun8OL671WHF7srw6tf0zjoGI7sWDgJDOKAviGEAX/ez7kWysy7QNEfHd
	 GL7VaPyKC0K538OgVSE3NQCTuYsov5aX81BqSyEr649P1f8SAYomXnoIk3G0RxIOqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B+f6cZTV;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C433606A31A;
	Wed,  9 Dec 2026 22:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C433606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B+f6cZTV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=8/77V0ipeb9W4I+jzIp3Hxk+30sp/MqnexyDvTGBPqI=; b=B+f6cZTVAGbuaj0K+QenrrXLsd
	hpxQG99QjfFE3AU3svGB99UpuPLVEwMFFOQciVxQyFBpHAkoYmlIHPz7UZwF2nUayPiP0A+1adW8y
	okcpK8DSe2fza0EjqUujMBXSpUwjkPheMfzveMhZxU5e473Jn27OJmNwfuSV9SZFspB4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbQBz-004E6a-By; Wed, 09 Dec 2026 23:31:19 +0100
Date: Wed, 9 Dec 2026 23:31:19 +0100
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
Message-ID: <31618470-0721-491a-a407-81678f3935f2@lunn.ch>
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
> 
> phy_ethtool_ksettings_set() accepts any non-empty subset of the
> supported link modes, so a driver has no way to report such a limitation
> to userspace.  .config_aneg() only runs afterwards, and failing there
> may put the PHY into the PHY_ERROR state.
> 
> Add a .validate_aneg() callback, which phy_ethtool_ksettings_set() calls
> when autoneg is enabled

Does this PHY correctly support all forced link modes? There is only
one mode active, so a lot less to get wrong, but given how bad this
firmware is...

I'm just thinking it might not be so simple to later make this method
callable in the forced case, if that is ever needed. So we might want
to think about that now.

> +	 * Return: 0 if the advertisement can be honoured, or a negative
> +	 * errno (e.g. -EINVAL) otherwise.

-EOPNOTSUPP. User space is passing a perfectly valid request, so
-EINVAL would be wrong. It is that this PHY cannot support it which is
the problem.

    Andrew
