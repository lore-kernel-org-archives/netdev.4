Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434220;
	b=oLNN9IwsPziKOwiWUVRiBPrjPgDQVWPcim0kxk6aky+oJUaIq9D0MgPMmAeDv+zlyR/6
	 mgdAn3GAKnAaMBWCdOrjdL2M5NKYBaENtnDzI9uXGlaAsYdGQg6lAKJaRQVU/HRz39qJ7
	 phZUiuwSNuRj6vFnwvpfrBPWrUEyQu3K8RWE09vMpGyS8f+TZToPguKxQNYes1CJ8LdI0
	 0ha3O9/ZftEQCN6h04jDTI38ucaau8EAiA4n5FCiAtYcgIJ2vurTrFxCGtBv6BBKIIzSz
	 3foebsafPCQFgr2xxMHE9soZXwc5T6jh1FK+LI6SE4/jMO63q9mShsgyRWCQmR01Zjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434220;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hi5JWq1rP1hfON1/PkDfy7nomi7LOHcVSp/hmoOht+E=;
	b=IlSviDIDUy5Fc103itbaaWps+/X4S85cILR04H4tOKljbLg1DkF9II46SVvGceo0M9XH
	 qhgUrMzpj3RFekR12c68HOCV99KlZ9Vfs5UCEbBlxk96b8EC0ouvQRgqFrqsKiYaCW+9S
	 Y9t7H9kiz2b8KWENoC5JpCSxmgU4cUKjVOTBCTZl1t22uCAYWBPw3hO+7mmoGnBgyZ0/F
	 nL3exa1ckNniigSxNzsG2JIHsrxvjJ23Wuzn4qjqdHlBLPoiispwMOTRR8NUBIs9aqa26
	 8mS4JIdYh5VX91V3+lf4vWLTYcvDvM5HBu+L85r8KrjudmR/CC8HT+fagvxtW5yiZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ARqg98uj;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECB1606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECB1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ARqg98uj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=hi5JWq1rP1hfON1/PkDfy7nomi7LOHcVSp/hmoOht+E=; b=ARqg98uj1306015AJ2ffrn3jMr
	f2okkGI8YZNSMa7DmlESEIRWAqCJ+QZQbS993kRV/omUu1Y60O6pi08qjpwNOfQzMcvGKV7WP7A7v
	+7U0SIVBCYXUy3u9fTe6Ii7gw2rRcHJqPnoX8jNN42EJfZMbtkloWF71QT5XhyMM4Tfw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdqkJ-005W5Z-Ij; Wed, 16 Dec 2026 16:16:47 +0100
Date: Wed, 16 Dec 2026 16:16:47 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Simon Horman <horms@kernel.org>
Cc: Andy Moreton <andy.moreton@amd.com>, Alex Austin <alex.austin@amd.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-net-drivers@amd.com
Subject: Re: [PATCH net-next 0/2] sfc: drop siena support and remove falcon
 driver
Message-ID: <7fbfe01c-d534-4b95-bd3e-f02b072a6213@lunn.ch>
References: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
 <20261216142404.GF192805@horms.kernel.org>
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
In-Reply-To: <20261216142404.GF192805@horms.kernel.org>

On Wed, Dec 16, 2026 at 02:24:04PM +0000, Simon Horman wrote:
> On Wed, Dec 09, 2026 at 11:05:04AM +0000, Andy Moreton wrote:
> > Vendor support for SFN4000 series adapters ended in 2014, and for
> > SFN5000/SFN6000 series adapters in 2021.
> > 
> > We do not have these boards in our lab, and do not build or test
> > these drivers. Drop support for them.
> > 
> > The second patch removes the sfc/falcon driver. It appears that
> > there are few or no users.
> > 
> > Signed-off-by: Andy Moreton <andy.moreton@amd.com>
> > ---
> > Andy Moreton (2):
> >       MAINTAINERS: drop support for sfc/falcon and sfc/siena
> >       sfc: delete sfc/falcon driver
> 
> Always sad to see old hardware get to this point.
> But time marches on. And the maintenance burden is non-trivial.

These devices do seem to be available on ebay. It is a cheap way to
add a 10G port to a computer, cheaper than a new card. So i would not
be too surprised if they are still used in the secondary market.

Can we just mark the driver as Orphaned?

    Andrew
