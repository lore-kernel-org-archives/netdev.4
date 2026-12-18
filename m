Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589671;
	b=j8/1U17ouQBmBfdUBnS2Sc8CKUNbI+hl5BVE7sK1QH/bus1C3lWMOncF6PO9kE2QFSqS
	 Y1AsvvYQjTfpOSgyNpNLjRyGghJ3gY0e++Ql7pto12DhuSA/oWVNbS4gEq4Zt/OJpGIZT
	 JS9pxJQaLx/pCkAresy7W/zf8RHfXugBr5M66pIxQG+dZZZAaX0iOPMxWwLw0BUVRT4Ea
	 suniFVKMszqJA2nfh0xy+zwGO2+3YM9Df4zANVg0XcjcUYZDyqAjH2ZorwsfspJqE06Gq
	 xNMsbb4ARzcCwk4YvYquHGxUlMdacvunTFwEvjRI3yvrU9dQQ+J8TFRZ1J1TQTyUHNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589671;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=7febPwOv/mLoWBfqYkAI4BMuScdpKHZJ/sEPKXwBefs=;
	b=kG6AfCgk478SvOlqBNcWV5PHWcCcdhX5HsCiyprJ5KIp9GtH8yf/+FLJqDA/D383NKll
	 b0EjeMjO8PAOZrNEpz/+wL80Ms0vFLAFozlaZQtwwSnoblbmRbOWdyp842QpDWt0E+cOf
	 Tby5SczvKWwFw8f///a+cGW8PGq2LhE+IaXpnftLGUteB+FlibdcMJ4RwTwMbfvw50sIs
	 z6S2UfzeivRgkdjCP78jDteZ5LUut4iFCFVNqefkdiQ2zl4RI1K+IEBKH7odQHj82Xacu
	 jJVGNu/Y3/5puqvCE6ghcnlwKsn5ZgqfOcENe1cN34ZhwvuAu253WH1jtQYpEJLALWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TehxkwDW;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336AA606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TehxkwDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=7febPwOv/mLoWBfqYkAI4BMuScdpKHZJ/sEPKXwBefs=; b=TehxkwDWJLWxhv/t1fItcBusQT
	+LHvyEJAyR8hvJTarCCAN86sg/gA4gsGVIkk110FrkT0rIqmTiohqOlx1ALXOcRC/1YH2eoVkGsxo
	75eev2npDRwfzeggs7ACuSuHDM9WjFfpt8St1T8qUbh1R9HHKn+ywLO+dxBzJj7VkeXU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeVBc-005s9b-59; Fri, 18 Dec 2026 11:27:40 +0100
Date: Fri, 18 Dec 2026 11:27:40 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: weidongw@illinois.edu
Cc: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
	Keyur Chudgar <keyur@os.amperecomputing.com>,
	Quan Nguyen <quan@os.amperecomputing.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org
Subject: Re: [PATCH net 2/3] net: xgene: Unregister the MDIO bus on
 xgene_mdiobus_register() errors
Message-ID: <0085e09f-07c3-41e5-b3fa-8abb1f07b08e@lunn.ch>
References: <20261217-kbug-l2876-v1-0-d94a49a35915@illinois.edu>
 <20261217-kbug-l2876-v1-2-d94a49a35915@illinois.edu>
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
In-Reply-To: <20261217-kbug-l2876-v1-2-d94a49a35915@illinois.edu>

On Thu, Dec 17, 2026 at 03:29:38PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> On the non-DT path, xgene_mdiobus_register() returns -EINVAL or -EIO
> after mdiobus_register() has succeeded and leaves the bus registered.
> xgene_enet_mdio_config() then calls mdiobus_free(), which triggers the
> "not in UNREGISTERED state" WARN and leaks the registered bus device.
> 
> Unregister the bus before these two returns.

A better fix would be to move the two device_property_read_u32()
earlier, before the bus is registered.

> Found by a static analysis tool.

You should always take such a tool as the starting place. It indicates
_something_ is wrong _somewhere_. Don't take its output as literal,
look at the code and understand it, and you often get a better fix.

    Andrew

---
pw-bot: cr
