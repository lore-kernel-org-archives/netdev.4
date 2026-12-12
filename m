Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034685;
	b=fk2sXpx5ygG8VHYxs/QrGfOlBnrhZ2lvZf1DwFBTBro7nLkDVyPBYrNAKmPXbr7nKEZp
	 rFQSXu7O492nF3rdsOOuP10l8SWLnEe/AQiO/Nefk9tGm0/Xb798e789WRMjH5EzIgDaB
	 7KLxjRDmq7LWUJNYntBir4g1boWCnj7IeFK0iZm604FsgQdzP68C/hUOKhO08liiY33Ks
	 ESSPPp8eWmdwLPtJI55TsL97AYclfXb5QJ8NCLuvvt1VZ2Nap23HRuQyjz78x+v9lZJ8c
	 ARsAPFkDLeAbdKdilDgTmxCEpyDnJL7xnmqtlt2LCCZ3nGo6m0y3SvpkdOKhxflZmmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034685;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8+NibVqtwBnYoNGgk2Q7nb6X4jdKvKkn3b2MKYWHbF8=;
	b=Cqt/XDP9ktLjsJvk2w4wOfLWTvInuzAKTxGX/lU/a0FvJtqcNqTuZL9wpE9iV+sQg5HO
	 v0O5dG8V1VWtKRfXL9ku34kEvuhqIOedby3rCqnDv/drTWMNUsxaJuh/z1Co26sheJ0LJ
	 J/n4OKk4o/mcjVhHz0n+YQ2ypnb2rA5fYciaqWrn3EKXTXlbdEXFqR7KZf/hO4SvBnH/A
	 imFDXLjvag+wRdl6eIJqmm5P5qCaDA5y903XJmwJ2YKcR55HbSVdd8+E+jfiWnnlIj+Re
	 e2+7bkbOShDOJHyZfwCQ5Z+d4RBWamsIpYTNw42gF3XoJt7FvzIdTZZrdC/55ykn/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Oa4lm7u6;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA4B606A33E
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA4B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Oa4lm7u6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=8+NibVqtwBnYoNGgk2Q7nb6X4jdKvKkn3b2MKYWHbF8=; b=Oa4lm7u6cRH4Kn4ik375rAb+3O
	bzIHJDWtNtL8+r9YDS6/dbvFLnJuPa6ggL9toraohIrL0YvAWobpCvjQLVx09Op0AJ7k3h3BxRovW
	hCBNHneS+YkKlD/bfEUHZsesjg74z4XKFO3PwbSuYaPuRru6sJGcZ4PIagXBKz997tUg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xcAoJ-004hWf-4p; Sat, 12 Dec 2026 01:17:59 +0100
Date: Sat, 12 Dec 2026 01:17:59 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>,
	netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	Filip Jensen <dev-Felipe.Jensen@duagon.com>
Subject: Re: [RFC net-next v2 1/1] net: ethernet: add MEN Z87 driver
Message-ID: <3d8ea784-c362-4f32-9b2d-1299b673bf80@lunn.ch>
References: <20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com>
 <20261210135423.51961-2-dev-josejavier.rodriguez@duagon.com>
 <b278120b-98b0-49dc-8a50-c2f2e0f13621@gmail.com>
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
In-Reply-To: <b278120b-98b0-49dc-8a50-c2f2e0f13621@gmail.com>

On Thu, Dec 10, 2026 at 06:04:43PM -0800, Mohsin Bashir wrote:
> 
> 
> On 12/10/26 5:54 AM, Jose Javier Rodriguez Barbarin wrote:
> > Add support for 16Z087 Ethernet core on MCB devices.
> > 
> > The MAC is based on the OpenCores design and connects to the PHY
> > over MII. It supports 10/100 Mbps operation and half/full duplex
> > with link management handled by phylink.
> > 
> > Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
> > Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
> > ---
> >   MAINTAINERS                                   |    9 +
> >   drivers/net/ethernet/Kconfig                  |    1 +
> >   drivers/net/ethernet/Makefile                 |    1 +
> >   drivers/net/ethernet/men/Kconfig              |   34 +
> >   drivers/net/ethernet/men/Makefile             |    6 +
> >   drivers/net/ethernet/men/z87/Makefile         |    8 +
> >   .../net/ethernet/men/z87/men_z87_ethtool.c    |   63 +
> >   drivers/net/ethernet/men/z87/men_z87_hw.h     |  217 +++
> >   drivers/net/ethernet/men/z87/men_z87_i2c.c    |  233 ++++
> >   drivers/net/ethernet/men/z87/men_z87_i2c.h    |   17 +
> >   drivers/net/ethernet/men/z87/men_z87_main.c   | 1229 +++++++++++++++++
> >   drivers/net/ethernet/men/z87/men_z87_main.h   |  118 ++
> >   drivers/net/ethernet/men/z87/men_z87_phy.c    |  229 +++
> >   drivers/net/ethernet/men/z87/men_z87_phy.h    |   17 +
> >   drivers/net/ethernet/men/z87/men_z87_regs.h   |   94 ++

> Can we please split it up in multiple patches? It is hard to review as a
> single file and keep track of what is going on.

Hi Mohsin

Please always trim the quoted text to just the needed context.

I pages down maybe ten times and found no comments. Is this the only
comment or where there others?

   Andrew
