Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589321;
	b=GQo1zAWZuqF4sz+G0+EBGUlFhRqmT5+UZT8FZxH8E3QvnZI2B3zQo5dxgt/zPRsonSQ8
	 LGQUrwzQvrTNPiNt+DoT4vFnaVrosTMED/P3EsqA7hwYdPxykdgmUkHOFdUkVuGWXUjpW
	 494ckDJ0aPRal4Sk+jfyfC9BL1u0SzsjMFZk4RuZHdn2hdxOto9VsbdxOgFsOKMc5YqqS
	 9vOW8IO1tz/u0IVG+JDLBNzDhSpvkFJqjXQYXhRHKHXPQ0PAq1njvlEYOg4/iKaVMeK7N
	 xUE6PKsYbHi4odWZIupyRj6eDkwvkLXxe0BZSU95ARDDOEqHKE43oiNZwI6k7jK2iCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589321;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lGg/f7TSsdr9AyWhZmomvX880WBQlMT1sWlhYwK7olg=;
	b=YMAFaCJdXcRODJZkY2K57YuWpINczWVifUFOFiFeMmzHM8NNZGrdIxQJPHLN3zzTvFhI
	 ldWkR9lhZtgXUK10yfA43MQYIep8UHH3q88b91z3i0ScHJfw31TIr24GfMRSi44hD9iJL
	 M9r+a4XBmQ2MTKT+vQVpzZS5lF2QcNo9fyhPGIunk1zXUywsz+U/KJTFfkTbpncvdvAwE
	 EfuiEFozFJ7LS8eQyE/TZ0Copkrj88K9uWQoZIv3QHQ9uo9jK9iF1xzltRWMHzILvI4vm
	 hq0YBkojukL3p5vpk+EbBV9BjMi27L+gw88aZ5/B2dtLWtr/CfwqdKZt8mQlZo0vRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TIhd1NLB;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F23606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TIhd1NLB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=lGg/f7TSsdr9AyWhZmomvX880WBQlMT1sWlhYwK7olg=; b=TIhd1NLBKJDqjpl8DrbBsbFACT
	7odkhxw0TA/5Mgm77TR8kC04HY9cEoxLRzWO9Eg2KRdvPaRXRQ05eCzvGsvOPoNzz7f4ezz7LeX4F
	V6kUByghmzNTkxnLcArv/59k11szS89+D2mduiSsfQouovF2Gn5vIYo+16YLIhibxc7w=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xihEv-007WeH-F1; Wed, 30 Dec 2026 01:08:25 +0100
Date: Wed, 30 Dec 2026 01:08:25 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000: fix RTL8201N 100 Mb/s detection on
 CE4100
Message-ID: <c010605d-bf40-4ce0-8413-03577ec8abb8@lunn.ch>
References: <20261229-e1000-rtl8201n-100mbit-v2-1-ede5cd656454@telaak.dev>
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
In-Reply-To: <20261229-e1000-rtl8201n-100mbit-v2-1-ede5cd656454@telaak.dev>

On Tue, Dec 29, 2026 at 06:00:30PM -0500, Joseph Telaak wrote:
> e1000_config_mac_to_phy() reads the RTL8201N's BMCR into a u16 and
> tests it against RTL_PHY_CTRL_SPD_100, which is 0x200000. No bit of a
> 16-bit register matches, so the MAC is always forced to 10 Mb/s. When
> the PHY negotiates 100 Mb/s, the MAC and PHY disagree on the speed and
> no frame gets through, though the link is reported up at 10 Mb/s.
> 
> The RTL8201N updates the speed and duplex bits of BMCR with the
> negotiated result: it reads 0x3101 at 100 Mb/s full duplex, 0x3001 at
> 100 Mb/s half duplex and 0x1101 at 10 Mb/s full duplex. Test them with
> BMCR_SPEED100 and BMCR_FULLDPLX from mii.h, and drop the driver's own
> RTL_PHY_CTRL_* defines.
> 
> Tested on a CE4100 board with an RTL8201N: the link comes up at
> 100 Mb/s full duplex and passes traffic.
> 
> Fixes: 5377a4160bb6 ("e1000: Add support for the CE4100 reference platform")
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
