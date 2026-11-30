Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010656;
	b=uV7/bnf3l0rMlN0H0YiFL/eeBW6+9fW5cT7vQbE/oizB4z8jNfx+hPFtJgcUmDT8q6z1
	 NFnXLV8PizFSNRMV/a/tF/8DCuMKYYP13+nCEiuhLD1apZpwQ8zvmh0L5Y/XjGvbrApTu
	 THOFdvaj7dGUmr1CX2J7MN+PcqWJymRk3AUnC5Tpc8r/KVckZV1CnrZqYwi0S1auPhpMM
	 i7/F0G1QZWpsDCE2SbVTHjZC01fExBKi+x4nGwJi4f398meCYbhg1Uf5um5r1zGZgkxEO
	 XPPVShZoxkwFHf7JLWAZ5LLKNZ/Nr4sdwFSP3aMx6aq7lqVzbJiP1KHvAc+442w80fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010656;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=S6ZLF+9Ol9FcrZmuMH3V0ZhB3OadixAkxeZICCgycJU=;
	b=KvRqbRbmV3M5kco80aCW1PgerZjRTs5207FoBLC7YBjQRaYVuyv2sKCzSnakE5zFBDdy
	 gNj2nd92WmCSM/acSaMruPpLiMhlF0wGxJdP7/fuTme456xpQkmsEWmIZbv7woL8yc4x4
	 QcMtrR/Zc7z+3GvTaI+GC0ulVHcx0GyjXVt3H2Of5vPYuC7l4sBjP69+CfSyyyMm4GBiz
	 kiKJYDYWqZW165jp4/Db3sSv1TaMF4CY1U9FayT4j49EV3bcNnYM1Z7mYbDoX0c11rg/T
	 07QiNCwXI3MUSbrqo053gYhT8qJaF2mza3tFFC3tVgxnkCerl9M5rqzA/TMZC+L8PZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="cgw/Pdzd";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A3C606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A3C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cgw/Pdzd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=S6ZLF+9Ol9FcrZmuMH3V0ZhB3OadixAkxeZICCgycJU=; b=cgw/Pdzd2N0PoGqttwaHFsXqXD
	4/BsqJq0DVOvmWvJ0EKbi9cPshzeOTsi30ljMPaxOHHn2MyYxBxBgv1QusraKwrv8+BvOAAth0o8Y
	EbF9t8hfHG10IyM7HYVNmxKjuEuHqvilF9bRfskkA+DJuUTApP9/TAEzjp/tiw2VQSd4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXsPc-002HSN-Sc; Mon, 30 Nov 2026 04:50:44 +0100
Date: Mon, 30 Nov 2026 04:50:44 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 13/14] net: phy: as21xxx: Fix speed and duplex
 reporting
Message-ID: <285d83ae-7c91-44c4-a37c-7c4201c11211@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-13-1bd2eae6ccbc@collabora.com>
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
In-Reply-To: <20261130-as21xxx-fixes-v1-13-1bd2eae6ccbc@collabora.com>

On Mon, Nov 30, 2026 at 02:55:20AM +0200, Cristian Ciocaltea wrote:
> With autoneg enabled, as21xxx_read_status() derives the result purely in
> software via phy_resolve_aneg_linkmode().  That does not work reliably
> here: the advertisement is driven by the firmware over IPC, which
> ignores the Clause 45 AN registers phylib writes except for the maximum
> speed, and arbitrary subsets of speeds are not supported.

So the firmware is totally FUBAR?

So autoneg does not work, other than for a single link mode? This
suggests you are setting phydev->supported wrongly. It should have a
single link mode in it, the top speed the PHY supports.

phylib should then do the correct thing, it will only let the user
select that one link mode for advertisement.

	Andrew
