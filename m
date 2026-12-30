Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651105;
	b=YfQd8vXrPCNFZLRAQAoD2Qzl4vEkasbcZMk+5zhF3BdcdcFHopd5iu9wHzRpEEAt6JEi
	 KfxBk70UuFSZXLAHbsQNTe8G87no5ah7NncQkO9MoHtIp358KqKl4sSYO6EJfpoZt7Wgm
	 3lIpnF9wgmafW/9VGUoSdzsnrkswiQk0bMmPt9kU46zmfL9jDM1SgZqfXgPP1IvAwdgUp
	 YM3N8IE63IarEAanYPBAsi24RwCzJdc5ZkP5rqVmveFdKBS4PhkaEe7tqwWuYR+RhBNx5
	 ryk25cSZ7NuekP+QfoAG2xSNpI8Q23i7viljLtnp1RzDs81tz3u9p9s2tcRQRYi+B7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651105;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=33hK67qfUdQn1UOSvCRYDK4f0KQUIRl7bz79e+WjKPg=;
	b=KOKO+nGOn3bcP8lGhxcMeCi5RRlg80JxRnTHRcDJvi5BzxS45B2PwQGAoMjDkGGdQOeg
	 yuhR4Q7WXJYaxZLrbOXxLWEOKFLdyJpzc2lQoXFU4RiPrnPtY/DrOQ9bx6c36plL/A/80
	 96dpS/CNd7JRfc85FqM/gnnm4tGluBO22tadGqQX1xY1ta84oTC8upoY+iAfjZr7EpJLk
	 zAGLuClgu034vj36Lvs2HQA3BeEJrXPs7owh1FDAzWdDKlznkBIMd/AQtC0b0V+uc4qiZ
	 90asXJLtxrdPw/k0pw5QQoQh4ZTDNVDfVMsRMAMzQB1pmPvPxaxhnNeAPSXn3T3PbgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOY2bdQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E78B606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOY2bdQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71FE31F000C2;
	Wed, 30 Dec 2026 17:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651104;
	bh=33hK67qfUdQn1UOSvCRYDK4f0KQUIRl7bz79e+WjKPg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cOY2bdQZ7fepxi5LzUbx3kTS7JMXA57HMm55P7T0iM7LWcAqlHRoFgS2iWMiy1uVa
	 Ku9nrqjpBd91iRehjljqrgHzQC+/uerp/1GA00JeDQIdPYcAaw0/qLqrLYLKYbtG5s
	 cQKYKJ0CmQVpYaGACFHGHdbWC9NctOLO+bGmo9ugwUy+VG4uB4U9zWjI9HF67lvDya
	 Ov3JGFig7IWjZy8e4kh1WzHhIgbdi2cGlQ0kzHp60QBuIgO1EoW6BhK7rU3TbH9qYj
	 QhmC2tf/lHiacgNqOY1TN7vdVm92dBFhe/pT1BMq5X/J2+7Fy/Kta7PxcYuznMO8FG
	 84OStVYrLE8QQ==
Date: Wed, 30 Dec 2026 09:18:23 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Damian Labudek via B4 Relay <devnull+jatosaj.proton.me@kernel.org>
Cc: jatosaj@proton.me, Oleksij Rempel <o.rempel@pengutronix.de>, Kory
 Maincent <kory.maincent@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, Kyle Swenson <kyle.swenson@est.tech>, Ross Cawston
 <ross@r-sc.ca>
Subject: Re: [PATCH net] net: pse-pd: return the error from pse_pi_disable()
Message-ID: <20261230091823.78be5824@kernel.org>
In-Reply-To: <20261222-pse-pi-disable-v1-1-ddf40b32ea9d@proton.me>
References: <20261222-pse-pi-disable-v1-1-ddf40b32ea9d@proton.me>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 08:56:20 +0000 Damian Labudek via B4 Relay wrote:
> pse_pi_disable() is the regulator .disable op of a PSE PI. Since
> commit ffef61d6d273 ("net: pse-pd: Add support for budget evaluation
> strategies") it calls _pse_pi_disable() and only clears
> admin_state_enabled on success, but then returns 0 whatever happened.
> Before that commit it returned the error.

If I'm reading the AI reply right we're exposing another potential WARN
condition further down the failure path. Let's try to squash them both
in the same patch? Unless that blows up the patch to >100 LoC but
doesn't seem like it should.
-- 
pw-bot: cr
