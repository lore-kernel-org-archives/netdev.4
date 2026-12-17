Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537598;
	b=P5GgM+kqQM4AMMGSGCVNfY8q/1oxtxCI9Xchgp5KeeEXmBKVqU6Ej5bw+LqZVUV268mK
	 mzB3bcd5WUCHvduSSb0guxadWhI7JDyi5dUCZPnxoDf+/WuiTFcVdRogX/GALFVzXpjfj
	 VuubEXvP8Kct0P+8HdZIFvrBOgs4x+Egd6sG0pQYQ0y5zgSl+l9NKK0L0ie9Lm+9qWZBy
	 KJf+Yc3p0+BXLozIGB7nPvmprtjd4pLY4lHXE0TXXAzBq2gcVYpMHZ+QGjJhNewteL4+N
	 Lgs+H+fBf+netoWu5SUtO3SpXNfrEzFluGQgQtd56ktqztTZSSTxggcNJHNMdwBlGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537598;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FmhmZoHIrJCQlytwHssBRD0YCp/FIMHupIxvIYq8CHU=;
	b=STruPEQ8JW8JM7cWQZSOMoLBylBn/ieQxA4167abTTt5cWW/DC1Jx3Ms5X3CQA/Nh0sH
	 CG3vKp5qa9hDrPEbSJR96TMwAnlg/jUlwoSlPQ+146I7/7XKpoqTMedXVNeuM6j1yk3qw
	 8Lcfzxv2gBWzsC2KaDvl+s5aWd4c4BX0DhtTpAjOF/QzyW8sJDSzynM42BG7EyxMnZ9Sr
	 wfQ5bPGrF38hMnKOjYslHPwx0Q31PFwX6kyUQ+/sjOJQtsi03vnSemIpMrPjh0/Ft1uIN
	 aqkkqP+dJ3Sbh1AgE7SXqWyGT5qep9XRWIBLdtjgyf4fTvF8tEplbm388JS4m8heTsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSCSbSKa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09863606A31D;
	Thu, 17 Dec 2026 19:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSCSbSKa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC4C1F000DA;
	Thu, 17 Dec 2026 19:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537597;
	bh=FmhmZoHIrJCQlytwHssBRD0YCp/FIMHupIxvIYq8CHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nSCSbSKaY5lK5kNFDuldL2QHHlGGzsPQXK4E2lI7GT/ovxS9Qhi4/RImlKU9Zat/g
	 Ibtb/Xof+R7ahgxAAC7YIlBQKOfq3wz5KJsUqpPnpyxPkray25q/R6N7qzOtM2Ox2a
	 duMmsE2WVP9ieurPrgfsflYWtlgc+cLJamhf3agvhjiEthH6Ni60gHKhn9W87BbSRr
	 qDCtiiXITztVZXeIU13CMVrR1uX9IFn2kDz9wJuQrzktfWsLTFZw4t0XsrsZFEzqNc
	 h6JdYWBcRg540dxNWnwi4GYcp9REGHKJvraQvJ+r4RzPaN4O99rxoRnRuakeiRDuBN
	 VAdhAUDf8kE5A==
Date: Thu, 17 Dec 2026 19:59:52 +0000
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
Subject: Re: [PATCH net-next 3/4] dt-bindings: net: pse-pd: skyworks,si3474:
 add reset-gpios
Message-ID: <20261217-baton-perjury-3bfed5893aa0@spud>
References: <cover.1797515533.git.daniel@makrotopia.org>
 <cca466f42cdeaacf00ad6a4df0a0ef93123377d0.1797515533.git.daniel@makrotopia.org>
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
	protocol="application/pgp-signature"; boundary="4UKVXi6kmTwP0W6u"
Content-Disposition: inline
In-Reply-To: <cca466f42cdeaacf00ad6a4df0a0ef93123377d0.1797515533.git.daniel@makrotopia.org>

--4UKVXi6kmTwP0W6u
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--4UKVXi6kmTwP0W6u
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ/OAAKCRB4tDGHoIJi
0rX/AQDKDqSbYdoCS2y9MtNVNswmiSScD8qFHRndG8DtvZkT7QD+L7/nLQ6a2qoD
mbpS0bRT+00VMR4cR7EyxlFqZ5swFAI=
=nD9q
-----END PGP SIGNATURE-----

--4UKVXi6kmTwP0W6u--
