Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866746;
	b=oMzCa+QJGeiBGUBiLxajcKbzivPmOHzRyTNlQeCs0FjJdhrYr0FDCLb2TdphmSNLyopL
	 SZQVuf1NDMfbFxkXHdndRGEnf6guRTJXhJIK1oC7eGdDtB/QMB1a5556cBmuGBX+FPd7o
	 sLOflLORyFuYquHZT9AdHUZDVX406TSNfrlFaMevFKnLNX1YViITbFfzHkesJOb1ZTIgc
	 MhYBLtQwhxDvGgVMaex3WTyTFfDHzEuL88lHBeJIT3PMVqp4R5CczlNzeE32KH/J8sSby
	 K8VWDu2cLSmaldOB9WUR2V+ApkXWMmowdJa1QqWP+O0g5ZBV1n+8Qkr74M2WCRHiodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866746;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=21tLdZBIN/YB/GctyHHLcI6618cRkousPH3YLlMjVUI=;
	b=KDZQyebQRuSF1Ymx+nXl44KTQLc01DX8tYdYGSjBgq2PKmlC+XU3ZmF3PYmG2vnGkcBP
	 06a0nCuolFWSCplYVGlVO17FpvDbP9TUrg/uUvdTgqM7M3Xc1Ww11oIqsqLCxO0LJRTdz
	 IwEn0Hh7PMQ4F+Ngg+EAcJ+xSMb9MFQPC1O2SloKgEhtkd5nIEx2d6SGvLiXFZoFyAWl2
	 c+4+QFyumxil75QoTUgsFQIKHneO02IGyRysf1SfDuQwFzUhnzMJSbnRD17tl5+qYaUDo
	 kMXCgwB583SXveO+SmtaPy01EEFBnfu5qSP2GGdSMrZ/6L/Xma0R3OK17X71eWjYxBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=RNc7l2Yk;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5A6606A32E;
	Thu, 10 Dec 2026 01:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5A6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=RNc7l2Yk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=21tLdZBIN/YB/GctyHHLcI6618cRkousPH3YLlMjVUI=; b=RNc7l2YkKwwwV8jdFJCem5WqzJ
	AQEKCbRlit2TaG5Bjzs8KKHhTkQHhEjGzJKuaLaUTo67DEAtu+8mY7w3n1Q1f3Fz+Ri4SID+v6264
	Smi4UnLk+Ajzgtiq6YvSVqDzMcbuy0NCt7FORyrd8aRS34IPiAzhr7o826pjDGTPaOVg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbT7R-004Ff7-JW; Thu, 10 Dec 2026 02:38:49 +0100
Date: Thu, 10 Dec 2026 02:38:49 +0100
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
Message-ID: <e9032af3-b422-4851-acee-2e126fa14193@lunn.ch>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-1-f38c790f65bb@collabora.com>
 <31618470-0721-491a-a407-81678f3935f2@lunn.ch>
 <77673913-cf17-484b-ad36-90538e69725b@collabora.com>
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
In-Reply-To: <77673913-cf17-484b-ad36-90538e69725b@collabora.com>

> > -EOPNOTSUPP. User space is passing a perfectly valid request, so
> > -EINVAL would be wrong. It is that this PHY cannot support it which is
> > the problem.
> 
> Thanks for pointing this out.
> 
> I actually implemented it as you suggested initially:
> 
>     $ ethtool -s eth1 advertise 0x800000000000
>     netlink error: link settings update failed
>     netlink error: Not supported
> 
> Then I wondered whether users might interpret this message as 'advertise' not
> being supported at all, so I switched to:
> 
>     $ ethtool -s eth1 advertise 0x800000000000
>     netlink error: link settings update failed
>     netlink error: Invalid argument
> 
> which seemed to better indicate that only the argument was being rejected.
> 
> Your explanation makes it clear now that -EOPNOTSUPP is the right choice here,
> so I'll fix this in the next revision.

This is where having extack would be useful.

There are however a lot of instances of set_link_ksettings(), so
adding another parameter is going to be quite invasive.

I wounder if it could be added to struct ethtool_link_ksettings. The k
is there to differentiate from ethtool_link_settings, which is passed
over the IOCTL interface. With the k it means it is kernel internal,
so it should be possible to extend it without issue.

   Andrew
