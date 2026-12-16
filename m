Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455505;
	b=dhI/9flnhPBWqGq6rG6zSMNsZN8FCmT6FqAVqCq/wHZ/3WLApp/rX9/f5f7Au6x/svQV
	 kTtp/HzMIZA0TgJnGBmoo2V9mC891ol6xHAYPX99pytnkxq6efwSzxThyRWMIUWctWClz
	 BhfQmJxGbhTMU0Tltw6YGG7JkkTz+wWPNvz7h1QrfTAsyiRbSxPEEQ8AX2V77p38eqM0v
	 NGkFYERKf+6Th6dehh1ezPXM9jxHOfaowpfsTzPQRENiyrKM9Ks86wkI0BrkNqtdKy+t/
	 HptfgJqUtVlbOunZYlizhGA5UmICO8k9UvJVh4NczmF5zrsqpc0Zs4JJjXoKXDRSPvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455505;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=m2VC+4XV9F/Tpne4Hxf5Q5GFmryJqhaJjpIWNmi7rKs=;
	b=e5g90sn+an+6JQdQ9D6Bv/f7f91Zn6n+iawVJSG9MbFmU187V7G+kZRgdK/htHeKykou
	 oW5aK0ScLx+ZK0ircjOBOIB474A9UZe6AASl0xUzHZPW41NHt8iqwt/pD+ZNey6nR+II/
	 tIRs884Mdzdkw9+l4zHOsnGRmwl8DDXW4Hakf1IJbZfpD5ydvI61OZMRxKh7ga0aXE0cR
	 qGpgC2ntrc419h+0zwXrhKffZ3dEe+ZgIx1aHER9e1SmjAiqVoG7MMHIe7zHhOwXqz4GJ
	 m5b1t3mGyNsLUkw4oMBKmtIXtG/BFx0rJerM47mxKU+49pKtCzNmkph6dDvxwacTFpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=r-sc.ca;
	spf=pass smtp.mailfrom=r-sc.ca;
	dkim=pass header.d=r-sc.ca header.i=@r-sc.ca header.a=rsa-sha256 header.s=spacemail header.b=NqA7TF4u;
	arc=none smtp.remote-ip=198.54.127.64
Received: from out-zbxj-a64.jellyfish.systems (out-zbxj-a64.jellyfish.systems [198.54.127.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9F9606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=r-sc.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=r-sc.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=r-sc.ca header.i=@r-sc.ca header.a=rsa-sha256 header.s=spacemail header.b=NqA7TF4u
Received: from DESKTOP-290OH2S (d207-6-150-133.bchsia.telus.net [207.6.150.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jqRRr3LgXz2x99;
	Wed, 16 Dec 2026 21:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=r-sc.ca;
	s=spacemail; t=1797455497;
	bh=m2VC+4XV9F/Tpne4Hxf5Q5GFmryJqhaJjpIWNmi7rKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NqA7TF4uSGEUSrG0uZBdKWvK5heoIIX3rbYFT5HmBD5VH55UZKP3dlMnPCcbzfEly
	 k+5krNOV135x84MIn3rLYacc2m7M8dE0RtNUN2ro2Nq7AlESqvF90oQwK+iiRDomSN
	 Jhz66gBa2DgL4nn2k/m1fhVMfvC7249cROplDxgOOQNVa37nXL2ACJXe4nDYEBnAWH
	 Kef19s3L8717vWNq7gVtdBZEf/uGcOuhpELkFO9T2pE8hVNih9tCtyr1eX4GgGXR3K
	 Btp/yuTMRyHXBbKqo2vJiBmfFo33I2gW2HXD81+zgd3eIcsoiISSh600EJQ2gUbOIO
	 INJSwgG7s6p0w==
From: Ross Cawston <ross@r-sc.ca>
To: daniel@makrotopia.org
Cc: kory.maincent@bootlin.com,
	github@szelinsky.de,
	o.rempel@pengutronix.de,
	chad@monroe.io,
	john@phrozen.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ross Cawston <ross@r-sc.ca>
Subject: Re: [PATCH] net: pse-pd: do not re-enable the PI being disabled
Date: Wed, 16 Dec 2026 14:11:25 -0700
Message-ID: <20261216211125.2152-1-ross@r-sc.ca>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <ffd0ced13f1d9de3e73d8136ec93f890fac80f79.1797334293.git.daniel@makrotopia.org>
References: <ffd0ced13f1d9de3e73d8136ec93f890fac80f79.1797334293.git.daniel@makrotopia.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: ross@r-sc.ca

On Tue, 15 Dec 2026 11:38:01 +0000, Daniel Golle wrote:
> Under software power control, _pse_pi_disable() retries power delivery
> in the PI's power domain right after the driver has turned the PI off.
> Its callers only clear admin_state_enabled or isr_pd_detected once
> _pse_pi_disable() returns, so the retry still sees the PI as admin
> enabled with a PD detected but powered off, and enables it again.

Hi Daniel,

I hit the same bug in October, and have a fix for it on the list:
https://lore.kernel.org/netdev/20261019220835.613-1-ross@r-sc.ca/

Instead of skipping the PI, v2 moves the retry out of _pse_pi_disable()
into its callers, as Kory asked on v1, so that it runs after they clear
admin_state_enabled or isr_pd_detected. That also covers the nested
retry that Sashiko describes first on your patch.

The other two problems it reports, PIs turned off for a PI of higher
priority being powered again by the retry, and the recursion, are still
there with v2. I have two more patches for those: they select the PIs to
turn off first, turn them off without a retry, and then request the
budget once.

I told Kory I'd send them as v3 after a test on my switch with two
RTL8239s and a tight budget, and haven't got to it since, sorry. I'll
rebase them on net-next, where Carlo's series changed the same code,
test them, and send the three as v3.

Would you be fine with going with that series? A test on your hardware
would be very welcome then. Which PSE controller do you see this on?

Ross
