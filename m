Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742238;
	b=DliAotTT6RVdbEeuzSJP8Dwk2nAkT065xWu6Vuw2BdXRCiJrsAaI/lG/ycvYkKGge6RR
	 4Zh4NrQBU4gNmyBzdhxc1vNx7aMskiCas+CdbzLucbzfMQ9WrFllLzGnyqGD5F9rAIzZb
	 LD+OV13kAGS7mLm+pMMEAUiu8vJ2YM57GKiFooLPNIak/QkG2ffrdyfeYqqnIZzDbm/EC
	 azdYm6GgPq7yxDOOHIE5tegBT7ZWXMP7pJZzSAC6ZiMg2hhcQgpHJh4Yg0wlfkKqgRA/d
	 +zAko6JsQth+LNidm2tX/gSkuWVmCBIm3inqiUeGJLwMilCDfN/9eOZAoUPLFtEIuvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742238;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4TaF63+hizIj/WYg5BjT2ufOnNS2jqwphWNm5kAPoPg=;
	b=xOkT9b4EPnZRvaBhKubyiKfjtv9LQwMwUF656wPQuV43IfHYzlkEHfi8cmUEWQtDvqKu
	 r2Z5sUx4/s+uVrM+p4OX0/75V+Q+BqVgKTkNUrFGtiWlR3kGM9Cv5fXhxY638gNyUPUvE
	 DOljOc0PgqCpMKqxKxl+UmfW2MtR6UKUEp3qhYQhZlbBZ+gfEsYilBgNs1EZmTyFOc6so
	 mKOFWDZhVqMYZP3GIlO4TGOzkaqJPWWXHxhIl61wca79Dna7r3IJhF4GsnKG60oarDwAj
	 zTMDAPN+8SfaiSeura6rKCQptHFVAT4mNODwl2jgawnpHg/p/bz7MkLep+dVBwKXzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XtCRzqId;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B252D606A336
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B252D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XtCRzqId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=4TaF63+hizIj/WYg5BjT2ufOnNS2jqwphWNm5kAPoPg=; b=XtCRzqIdK6GO9bc0xq62Bj0GIk
	n9Xl3Ksw/Qkuc3gsjucS5+mUM96gfy+lod9JwEdEcjWLKbyT50yVawv9BHKD2D0pjyyVl6yTEvb9j
	Jg0I54O1UbmGGrf2GzfQuE80C+42MkS7S7Tr7aIikvOHKPSkYDTn9NmVCkj/IFqzaqvI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xawjE-003wza-PQ; Tue, 08 Dec 2026 16:03:40 +0100
Date: Tue, 8 Dec 2026 16:03:40 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Zhao Li <enderaoelyther@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <f.fainelli@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net 1/2] net: sfp: disable state-machine work before
 releasing GPIOs
Message-ID: <324704b9-57bc-4166-8e8b-45cd03ac7db2@lunn.ch>
References: <20261208040011.12500-1-enderaoelyther@gmail.com>
 <20261208040011.12500-2-enderaoelyther@gmail.com>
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
In-Reply-To: <20261208040011.12500-2-enderaoelyther@gmail.com>

On Tue, Dec 08, 2026 at 12:00:10PM +0800, Zhao Li wrote:
> On driver unbind, sfp_remove() sends SFP_E_REMOVE, but a socket with
> need_poll set keeps polling. Devres releases the GPIO descriptors before
> it runs sfp_cleanup(). A poll in that interval can read a GPIO the
> driver has already released.
> 
> At shutdown, sfp_shutdown() frees the IRQs and cancels poll before
> timeout. It leaves the module state machine active and does not drain
> hwmon_probe. A running timeout can queue poll again or start hwmon work
> that runs after shutdown.
> 
> If probe fails after module insertion has advanced beyond T_SERIAL, a
> running timeout can also requeue poll or hwmon_probe after sfp_cleanup()
> has cancelled them. Either can then run after sfp_cleanup() frees
> struct sfp.
> 
> Register a devres action after acquiring the GPIOs and before requesting
> the IRQs. This stops work after IRQ teardown while the GPIOs still
> belong to the driver. Disable and drain timeout, then poll, before
> stopping hwmon work. Use the same helper at shutdown.
> 
> Found by AI review. Tested in QEMU with a mock SFP and hooks for delay
> and fault injection. Probe unwind no longer triggered KASAN and polling
> stopped at shutdown. No kselftests were run.
> 
> Fixes: 73970055450e ("sfp: add SFP module support")
> Fixes: 139d3a212a1f ("net: sfp: allow modules with slow diagnostics to probe")
> Fixes: f3c9a666b285 ("net: sfp: soft status and control support")
> Cc: stable@vger.kernel.org

How many times do i have to say this:

How does this bother?

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

Pretty much every issue found by AI does not bother anybody. If it
did, it would of been found or at least, reported by a human.

Please target net-next, no Fixes tags.

       Andrew
