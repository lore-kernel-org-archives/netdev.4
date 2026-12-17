Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537582;
	b=WjVWAHIwU7KHj6MopFJUlumsSDv/U2HLEmXOa5O2q0olQ1MBvBNAH4hGv8nsXP9UdI91
	 WUek4qHXiB2rxKgBcGNN0tg+yRycMAdU/tzgv6KN+95J5OvXaEYM44NerU//fhr8Acewz
	 VEhjkJeHOeKKfUTEnmx24KFJGn8m/JfrvXjd+eCi33BFz5AGyZv1OWShnmKEhhwqobxiC
	 pMi02OstsoKLNXOks1fn5CjKbUtfyAfIfjSh/J3hRsx2W0hrHJkfIpMupj+26JaiA30Ub
	 Xm8ZKdHEkJoSzsscb/Z92mYyQFhd3f0oyL7NssR0CG4XT0t+oeQ7jAVw2Od1/DIoNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537582;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7M2iuDFZb+YCYBxgYIQWgorr11yABqCC1xyi8/+k9+s=;
	b=Jc/8x7VvWSi0k+lteJhuq23zl878XEDe9Ejtph4vC/ow1jCHK/qzCzlUnFIoikt0t7/c
	 wsLW/LaK3q8iDxoZDbviQBztD7ZHcAGJcbgI0flucdojLJ4PslKJRI/wwPGsXifSx/Dz/
	 AwO2sLozrbZVj6FCcUSNu/o1PiG+SWetTxHvpVYjxTfxDvXq9RxWdYNGbB+EZ6OAQOxmT
	 CJnHv4QJixRAUcVGEfiCud5fworziyqKgBEcuvC6OhKwI8jOhOkYFW8HgrZwCEB1qkU+7
	 A0spCxmHwV81yi9SD4m58Pz1g9ynl7OYqsE21qDw/r+5UFKQgtdDolageRBQm2WYU0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqRU0fx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D8C606A31D;
	Thu, 17 Dec 2026 19:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqRU0fx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2A51F000DA;
	Thu, 17 Dec 2026 19:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537582;
	bh=7M2iuDFZb+YCYBxgYIQWgorr11yABqCC1xyi8/+k9+s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZqRU0fx+7P248zJQDdezbnoUNdsinV83wY5WjT49RslCXPQBPMZB6rEeoEhSQr1pM
	 ryGLckZLnfswaDX0TJK7KQdTjTLeCrNpGzsgPjWh1WgtBggsvCqEh4dpB6sX8TLVRy
	 uzAqbGnvIh9MFQfjL0Df4zgOgPnKGInhUAoFNkLurCJRQ6QxP1Ku3xKwNWsI9xVp/Y
	 KdYVbU1pekeVlvt429pVpho8CTkXKSyk16eRHv07hBbFF8DPa7Bh8TM1+Doj+FHvpw
	 8neud6fRBDIKG5TIUqAf6C2EZPJCvgnNHQcvRH1oPgLhtBHRBr0D3woG2WE6D7d8EJ
	 98aNbGFOul2hQ==
Date: Thu, 17 Dec 2026 19:59:37 +0000
From: Conor Dooley <conor@kernel.org>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Piotr Kubik <piotr.kubik@adtran.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, Chad Monroe <chad.monroe@adtran.com>,
	John Crispin <john@phrozen.org>
Subject: Re: [PATCH net-next 1/4] dt-bindings: net: pse-pd: skyworks,si3474:
 add interrupts
Message-ID: <20261217-mossy-unluckily-277abe3b3c81@spud>
References: <cover.1797515533.git.daniel@makrotopia.org>
 <a19ffa423789977f8ab22a425a39d30970f95a5b.1797515533.git.daniel@makrotopia.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="IikaexPBtESGKiwL"
Content-Disposition: inline
In-Reply-To: <a19ffa423789977f8ab22a425a39d30970f95a5b.1797515533.git.daniel@makrotopia.org>

--IikaexPBtESGKiwL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--IikaexPBtESGKiwL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ/KAAKCRB4tDGHoIJi
0gY6AQCTecle4Ze0oevPGAWspl/TQI+86o1c/zeJ4yf/L1hGOwD9ECMoGjdJwy9q
NhglgfnYv3Ym1gXoBG8E1gMUpj9KAwg=
=u0x1
-----END PGP SIGNATURE-----

--IikaexPBtESGKiwL--
