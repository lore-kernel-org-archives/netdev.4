Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831875;
	b=OcrbSyXrV74te5K8EIfHqrAnwDtpR03HRwRnMu6VPLtF40YguYKgv0qmK3UgtdJ9b2RT
	 SqhTmvT7g6hJHIkqNvPYakj+0xQiGbJVNar7DpGE6OfKdzqAHaN9m63AhfY8KcKSn7FTF
	 hJDOvc8lWH2y00xt5E+G2vKXPvrY2BLSUFjDw0Emo/hYBgM4mmHPmd5L4yg2OjIfw7P7h
	 gXjQdoflI1RETMijrBVH0Stdj8xNOxEB5IUR5fHDeauXtcijd5yHL0NDGyrqtV8E+QAMT
	 lC52PIkDDg4drVSiCGz/43dfdQAtFMOgmWc44djEh41oNg5sg7TtS0jvc6oysOI7Q2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831875;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Of5dokoQ1erOhpjBo6cfAoQ2bFcdoYwD3ENM4ztEzh4=;
	b=K+HvV8WyiuJcL4XoDdcbiDxY7pREtIFk08pWeysU2dA4pjZIoOnE3GYx2tQ2Dxc4IUbl
	 C5J1aAY8mV/Ve1y+b1jLL9v7wASHVzWXFz3fOR+CeOAd5qqTCN5E/o0xl7JFBxJAPf5ga
	 zziN1neb1wGgx3IPMGV19Jl4T9T7/TNOTzO/XPyuigri8hiVI6+7NTFYK34mL7ARaiGQI
	 ui56cuqcex0rs083N48LatjUHTJgkW/ygs0bS/4un3nmckh6GY1cGVusnxI8Vw7aKS74V
	 jseC8sFOPlOKpiKE9MNrnFazIfDmspqV8R4hPOjm2nLztmr7eEW+HDsXR7f23OFUgDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aVHUO7gh;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10595606A339
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10595606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aVHUO7gh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Of5dokoQ1erOhpjBo6cfAoQ2bFcdoYwD3ENM4ztEzh4=; b=aVHUO7ghjCpa3su2HGmYXnVJtc
	xeZncMQhGDiM3o7P3Vr/GhQCdf8kuwyuCkh0fV1PaXmAvGPtMUrayRqDiPvMmyVMhd2wwyuhsI/5F
	QXCfTmooUSYwrap4RVJ+e+vkmgCGVfjWAO6JvsQwPp5OcQlPt5STGIuEtTPK5e9izx4w=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbK3A-004A0T-5K; Wed, 09 Dec 2026 16:57:48 +0100
Date: Wed, 9 Dec 2026 16:57:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v2 07/11] net: phy: as21xxx: Add LED patterns not
 relying on 10M link
Message-ID: <50e8fdff-d972-4487-a747-0b8fffce8dcb@lunn.ch>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-7-a867366a7806@collabora.com>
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
In-Reply-To: <20261209-as21xxx-fixes-v2-7-a867366a7806@collabora.com>

On Wed, Dec 09, 2026 at 05:22:53AM +0200, Cristian Ciocaltea wrote:
> The LED patterns for being on with a link of any speed while blinking on
> activity, or on reception only, list every link speed rule from 10M to
> 10G, while those for being on with a 10M, 100M or 1G link, optionally
> blinking on activity, list the 10M, 100M and 1G rules.  The netdev
> trigger only exposes the rules of the speeds the device supports,
> though, so once 10M is dropped from the supported link modes, those
> patterns can never be selected from userspace, and the trigger falls
> back to blinking the LED in software instead.
> 
> Add the equivalent patterns based on the link rule for the former, and
> without the 10M rule for the latter.  Place them before their
> counterparts, so that they get reported when reading the hardware
> control state back.
> 
> This is a prerequisite for removing the 10baseT link modes, which are
> never advertised by the firmware.
> 
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
