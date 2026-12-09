Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832392;
	b=KjbcOUZFLGqbzlkKJyqBiqRY7RqbCcJ6gmHc08nl6bpdvBldRIZlljhy05rzK8/Ktms5
	 Y0bZfnnbriL+x9clImu4JgRZNVtJG4n382jbpViYuH15/ATrSApOd3Fb8RwrCj0wObheD
	 LXomHBAvYvpLy/W5qAOGXhXH1h46wms3pQqME0VUEJmz0Pk+Q6nsNmZGJHGg4OVyDdDm7
	 PxK7lp5x925QEqxh3sOA9z/NJtsv05B8XRv7cTiXU4CJrZWnOyBBUyUNVs6vO9j+NknML
	 FAns3MRsEPHsY5oARvuiTbr/TB3xy7sjRtbRuNCPswW/w5m42cU+cJJXmuo0+Wb7Gdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832392;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gZXcdAXu3f+5Y48AYT8DOPs3gA0sO5JfNLHJn2dVVbI=;
	b=Qex0lYyBNWri2USAnURzwfGzx3LGcYLv3TzYPj7CE4dDTa6whlC6aSkocH/RDlc5nEcP
	 oonCwO3cVnfOY3Vsac9R8kig8GE6QhB2Oee7Z4ISyK7Zxd1UbsmEmalbfKYIY9LAMcQPB
	 MH3/9jOxr8nL+JoMI4geUpXAues8DFuAd43q/Imb47asRS8fAYXrBZ5RHT4f4ajjL8+Tq
	 lT4w0W9VffduPZw/cQ6tfKifuWZUrk9YB40jhlDtqNnS6uXXTlAB2bSdiCHfOFKqIQD/H
	 9ShmOudF4SugurW9K5jhDy+wdz96cnkQ9R15lqrJzDQd/iQnJg1K8h2UmTAdWh50Udg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="C/BVFNJa";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F194B606A6A0
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F194B606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=C/BVFNJa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=gZXcdAXu3f+5Y48AYT8DOPs3gA0sO5JfNLHJn2dVVbI=; b=C/BVFNJaiBuI/s6TAlviHLJTIE
	/tmRqL+DnKuWcY9BLBGOK4WdO9TmeTRRTSUJn2ZukHg6wHzNL6vkolH5K6bkYIQvDMn0Cw5j5yJjY
	UGU/dBZA8Bh+sXeurjO4aosJFH/VpJgLo1dL1/1rf0PDDPK5BtvTQ4nrU1Q5HGq//DEk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbKBN-004A4y-9i; Wed, 09 Dec 2026 17:06:17 +0100
Date: Wed, 9 Dec 2026 17:06:17 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v2 09/11] net: phy: as21xxx: Restore the LED events
 reset by the firmware
Message-ID: <ee2c72ab-41ca-4213-a37b-5e3c069c32ac@lunn.ch>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-9-a867366a7806@collabora.com>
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
In-Reply-To: <20261209-as21xxx-fixes-v2-9-a867366a7806@collabora.com>

On Wed, Dec 09, 2026 at 05:22:55AM +0200, Cristian Ciocaltea wrote:
> Passing a new top speed to the firmware over IPC may reset the LED
> events of AS21xxx to off.

This firmware is so buggy...

And they should be fixable bugs. So i do wounder if you are putting
lots of efforts to work around these issues, and then soon a new
firmware will come out making the PHY actually work...

> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

We are getting into the territory of net-next. You say this is a
prerequisites for doing autoneg over IPC. So this seems like a new
feature, not a fix.

	Andrew
