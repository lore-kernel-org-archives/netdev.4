Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647978;
	b=eFhuKP1Oyg5Km1lFmhMzsVtnvfVxKtvp4FdusWQ9Pb3bkZufirkQSWnEANBdYvh4lNEK
	 QACfJyVUxeKoGWJeiTlHiUZgI22BurXYRNnv/MuyN+8WsaV33r2rGb2t3uT3rhRaoN6GC
	 vaedg5jAZI+JwjOdrxg8OWykjyBwsxN6MXm1X5O01wJ7wOQ//VWd0427EKHBmzF6rasfj
	 HgvVl+vVx7VIZVXTo3ZZGf8/dpoNDSzO+lXFW5/o+C488e5DKaY8r1VJPjhhUDGfMkKkb
	 EGrHWr6d8mfGaCN5qTG04xvAFecfW8re580b9+V8x4kuQDPMBB/5siPaK2fvx2BWDrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647978;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=wrGn/em4pIDJLPWBi2qUmTAf2mCMhxT+Ie2g6mwEXxc=;
	b=xUgjnW5mLIVC0dAH2FDZrVDT2JmdLliMB4H1UP/gdzOQcyl+VKP/vI8y27zdOMeET1rD
	 kzLAODLh7Sg+Fq6Uxdy4+HC9WpYKD86rpn6lYHZbYstxngUi1S6g3KRcYeFQooqOwRdDF
	 iACxxtzXpxQVzkZZjJaO0uVw6E07ZEcPmwZQBKVgcd5NnaBrXw6TO469TaswY3KQdcFEz
	 Q3+kedJ3T4ErzqDuSoxMeaTzTyw9ElUedGQNFxYjNXbR+L8R3b+n6jr8futUEryVuSuiq
	 FxiEBSv6isLrX+RKGWMzewh4PY+D7kUZxwR/8Vp6ynSSdRiAKgQdeA+7Kk9gEdd5Usw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=gpB5OhU3;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85583606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85583606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=gpB5OhU3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=wrGn/em4pIDJLPWBi2qUmTAf2mCMhxT+Ie2g6mwEXxc=; b=gp
	B5OhU3hp0y00ibddAybTUGL8xwb7niO2b7COZsAPcqs0UU+p0xukltp+GpQJsRCeQEOPrG9cWBYOO
	MZ0gZj9gjMLx9pBLw8PsdVNXhpGMcyK+gYpXyMkTolB/ldErSqprsmnFb5sZ09J/aGfci98IP9nVD
	TDdo9cwnjZriCcc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiwVA-007cyc-Vl; Wed, 30 Dec 2026 17:26:12 +0100
Date: Wed, 30 Dec 2026 17:26:12 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Willem de Bruijn <willemb@google.com>, Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
	horms@kernel.org
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
Message-ID: <9d2e819d-f03a-4b2c-ab40-de2128b92aee@lunn.ch>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261216113212.GA1917794@shredder>
 <willemb.332bb7b19078e@google.com>
 <20261219063938.29ef2848@kernel.org>
 <20261230124838.GA1367402@shredder>
 <willemb.28a05f9a61505@google.com>
 <fc212188-2b06-455f-96ec-60cae6992cbe@suse.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fc212188-2b06-455f-96ec-60cae6992cbe@suse.de>

> > If code is not moved into separate _ipv4.c files, but only guarded by
> > ifdefs (say), that reduce that concern.
> > 
> > According to my LLM that is plausible and would reduce the patch from
> > "~13,200 changed lines to ~800–1,000 lines".
> 
> It is plausible and actually it was my first try. I confirm that it can be
> done. Maybe I misunderstood it, but I thought we should avoid using ifdefs
> as it makes the code uglier and harder to understand.

It also reduces the usefulness of build testing. What you actually
want to use is:

	if (IS_ENABLED(CONFIG_IPV4)) {
	   ....
	}

which reduces down to if (0), so the code gets compiled, and then the
optimizer throws it away.

	Andrew
