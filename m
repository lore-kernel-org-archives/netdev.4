Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561888;
	b=b5e4YJPPwLE9PIpHsGFq+vfmjJFZc+FqWU6FLU7MNLw2qOyBjRlBID6cbZqa+5TNMlxy
	 sdDj1664WKn+NL6gyqNHuAF3dnnZfF1+lVDFR+ReZDC8X5EraagxDvbyz4U3YWpnMZtPu
	 rJJ3dAeaJbhABZqGvZPfnM6e3qwFdoWW85LWvm7c9QnHfz+N+tx1vP6ZyJ01FEuVGsX46
	 +CGgNPHsCq4I+9OHnhhcy3igVTg9ImwSCx8gK2whQ17dn/5PNMKut5toOL8fqe8VSNVbw
	 XDeihr/IT1ntddImIJw8DKavM3wDkZURlsLm0pMFNjIpL9vU9JuqX7rSefawrUgv0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561888;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=z2qoO7r2J89FigYmf6+9GeDJWNKVfTvL63uU/a96GtU=;
	b=z/Rk1wGSPTqhPVwkVTgCsqTSvBQnwo1wZxQQfiSFhSCNBLc10CDfoHxpJTBGXqhqKaVa
	 EIPfDoyGXEzjDGX3gNc4wxNZi8DolE7X8Egm/PTQwggvZvmZ+hdhyokPRvqS85hxVt7uz
	 pNCdL5DYf1g8yN26jebUWpJJ/nLcd3S9h7S3nRwltBBp/57PEUd977mM05hTCspil49MN
	 mk4I9OOr/ICMf43KvqDnAaqgrkqJweYPKKbWX7ljSy3LDZjDxuxU8VPOAyS+hB00Jgzbp
	 ruGHghLOvRsuhYAKRMdpi91UbAYBB9+CxjnOkvK9HwAmKXAyf7A9OaDlIFv6DGgAp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5YF8fPMM;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F3A606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5YF8fPMM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=z2qoO7r2J89FigYmf6+9GeDJWNKVfTvL63uU/a96GtU=; b=5YF8fPMMEWwiWJqn6N+8AnQBYN
	MeUZR8UVTfKtNMH6QYS0ODypg8lo9wvjx/ATCKjTbwxvJ0IAxThsGKjyyzNU0KvrrPzLKOspqIkLj
	/4qtKk3jaDPbYrhvBKn0e7vaUx7M+BB+lS9CFCoHM46nBjq1OzxvbpvujDKqGNHENeZM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xia5i-007Tzx-Eu; Tue, 29 Dec 2026 17:30:26 +0100
Date: Tue, 29 Dec 2026 17:30:26 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: github@couchlock.de
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>, Jiri Pirko <jiri@resnulli.us>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: keep hw-tc-offload on while a port has
 rules in hardware
Message-ID: <d0912cfc-cbc5-42f4-8ecc-cadda48ba5d4@lunn.ch>
References: <20261228-offload-off-v1-1-034ee45b9919@couchlock.de>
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
In-Reply-To: <20261228-offload-off-v1-1-034ee45b9919@couchlock.de>

On Mon, Dec 28, 2026 at 12:00:05PM +0100, ehb beh via B4 Relay wrote:
> From: ehb beh <github@couchlock.de>

German is my second language. Ehb Beh does not fit the usual patterns
for a German Name, at least to my limited knowledge. Is this your real
name?

There is a section in this document about names:

https://docs.kernel.org/process/submitting-patches.html

> Signed-off-by: ehb beh <github@couchlock.de>

Since Signed-off-by: is a legal statement, you need to use a real identity.

	Andrew
