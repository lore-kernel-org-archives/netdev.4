Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437783;
	b=bOgRuiSocGNnGCHLoB+FP1qAF07BX5A/R3Rm5P4Gzp6tnSoE33qM3iVJj2/4xAlnQ8qV
	 kYhZIfhvt0lFsRJMWmbCzmZnCq7H+ThXs8Y20wSGzSUPHWtxQ+9mOpPv6+rZyq+JqSwWu
	 L9X23l089kocbEWEdTDUzm6NHozjja/AM0MoVjJhdjURM7wR6pihQt3Om6GOpzTMFiE4e
	 Bu+J2JTMto/vHj1XPpjysdfq3xvBGfUfN4429jA9DzT6mLtqZ7jHyTxR+q3t0Hfw9I7hJ
	 2H+DANf3Pt9JAZ5vVTRJ6IlQNe21F6vARefMOVvN7DZVrykb6tGGInSH4Jzg8Z9rh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437783;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Ru7LEgeNVPOCyDRORTz7cmsVxIVEfVXGXa+eOS1P7fM=;
	b=ssxlyAyXIoSN2kBsURaBAZSj6CwyYK1HtEf2oa60LtlmXrs4+pIFWZISQTYNSLOtjzQL
	 c9WLGvtaL3MLsDUoK8A+fvWiKcjk/aZoaMFLnyI+4TvHSt9bnO8V0Y79D3sJ+1UWA91PT
	 r6F6C/0Mv9XqIZgGX/eP1HcLT2e/4oaW6oIUQzDHh0Bjt3CTWTcA5IzHCzjUmx591lOzJ
	 4OnIVxBtkWbbfol7OfpINMATkvtQX61iOieQMTMmYQNOo0WKpLilK34HuaN3ZabEGUMpu
	 k3Lsc5INd90zUh9c1hJtvIIOtQQ7GB7Q+8nxxPGV6aFb+r4F9FbngX6pQjMkWgAOz7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hbyXI8ku;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB4C606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hbyXI8ku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Ru7LEgeNVPOCyDRORTz7cmsVxIVEfVXGXa+eOS1P7fM=; b=hbyXI8kuDsaebNRM7L4ZDoEeGf
	UPFqdoJjvuuSb4wDbe5jSfHIkaoSADBdrfZZlGpSK276dlYMH354Q1I5bMbqDm1x6UDAyQ8h0hJAC
	89FdxQSElaadj6V/i853kG6aywDotmxXgGvB3Nu1kD0XTvpI2EPdW7ovdIgcgwuvejDQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdrfs-005WnH-QK; Wed, 16 Dec 2026 17:16:16 +0100
Date: Wed, 16 Dec 2026 17:16:16 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Andy Moreton <andy.moreton@amd.com>
Cc: Simon Horman <horms@kernel.org>, Alex Austin <alex.austin@amd.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-net-drivers@amd.com
Subject: Re: [PATCH net-next 0/2] sfc: drop siena support and remove falcon
 driver
Message-ID: <f1845bc9-3a0a-49cf-a3ed-601e4bbd2a28@lunn.ch>
References: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
 <20261216142404.GF192805@horms.kernel.org>
 <7fbfe01c-d534-4b95-bd3e-f02b072a6213@lunn.ch>
 <065594ac-8c0d-4c6b-8922-fe1bd7b694a5@amd.com>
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
In-Reply-To: <065594ac-8c0d-4c6b-8922-fe1bd7b694a5@amd.com>

On Wed, Dec 16, 2026 at 03:56:12PM +0000, Andy Moreton wrote:
> On 12/16/26 15:16, Andrew Lunn wrote:
> > On Wed, Dec 16, 2026 at 02:24:04PM +0000, Simon Horman wrote:
> >> On Wed, Dec 09, 2026 at 11:05:04AM +0000, Andy Moreton wrote:
> >>> Vendor support for SFN4000 series adapters ended in 2014, and for
> >>> SFN5000/SFN6000 series adapters in 2021.
> >>>
> >>> We do not have these boards in our lab, and do not build or test
> >>> these drivers. Drop support for them.
> >>>
> >>> The second patch removes the sfc/falcon driver. It appears that
> >>> there are few or no users.
> >>>
> >>> Signed-off-by: Andy Moreton <andy.moreton@amd.com>
> >>> ---
> >>> Andy Moreton (2):
> >>>       MAINTAINERS: drop support for sfc/falcon and sfc/siena
> >>>       sfc: delete sfc/falcon driver
> >>
> >> Always sad to see old hardware get to this point.
> >> But time marches on. And the maintenance burden is non-trivial.
> > 
> > These devices do seem to be available on ebay. It is a cheap way to
> > add a 10G port to a computer, cheaper than a new card. So i would not
> > be too surprised if they are still used in the secondary market.
> 
> 5000 series (sfc/siena) boards, yes, but have you found 4000 series
> (sfc/falcon) cards anywhere ? We only have them as museum pieces.

I don't know these cards. Is this one:

https://www.ebay.com/itm/153031137550

SFN4112F SinglePort 10GB PCIe Server Adapter SF329-4000-R02

US $29.99 is not bad for a 10G port.

   Andrew
