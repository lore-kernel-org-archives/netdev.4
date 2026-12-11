Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979411;
	b=TAVj4j/mlEtXDRqwiFpVpGGD/cqFO1yuMNae/rImm11inzNCzzu/Tu5M3OYO4G846ETq
	 GZnjG0Eyrixsf68nyxbKSrVAfIIF2fkbQkGqBEPktcnI0LHqIrCwpzI4ojjqJ/bADrRk4
	 YDcpY9NoL6m1yJKxDeTXtTdcfTlV7JKOzEsMFW3yZIjDmDAfkYyxNQxImBarVAoBK40x8
	 Y3RAkPSXkdslZwjFHIyG0KLlQeSh86V5B9jlTwtnLz8wzFB7vUetZzm8+f6GQJsZPnUQa
	 4ytliqOmVY+2EP67RjaCdzMImhPT4urKnZ3y5X6P0SLeI3UGzmLrddyKNbjfx/qsljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979411;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=enDTxlXQuB8eMoVDBTW1MEdvTWLKAYu9O17wWgCYWPw=;
	b=v/MNJmESlsCv0Gt0LaF25sHeI9w7+7Z2VupEndOdbru3vrX2qddonAf/VZ58MrDYicTX
	 KzSkofSTI7CvRQ3B5B3k3N07zCvOhmSM0XPA/8D3/LnIunJsWs8luno2nV8X6oeOTk3ix
	 Ze93iHzf+Z5fqlLsvCk13pvCMl5W1LrvaPmNWbB2YFIhSyHnwxoaOHe2PZgMIC0rJxC58
	 cRp+P7APbnnbHoYoXHqsh14YufgSbgKgDqH7X944m735wDQkUjEzgkumALf0x8d5Cm6ly
	 JbAF/UxKaHvrRBHqYe6oStU0NrGfC5dmNny8QojXnLaHpjlT/3RYZh3G8wu3OfRfzqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sz0F7S37;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9B5606A33B
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sz0F7S37
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0081F0093B;
	Fri, 11 Dec 2026 08:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979411;
	bh=enDTxlXQuB8eMoVDBTW1MEdvTWLKAYu9O17wWgCYWPw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sz0F7S377qhzcx+ijyszloBorFLjnBPV/ntV9rDVo2zhHghQMzCNcR/cuH3sQq7KH
	 +oAYJBXyYhRZUmcfe/1SnwSx5gZEbTralaabSad6Y8sZ5ndA8MICjU2f0onloYmaeZ
	 44+9k+zzTiLIDVWD0FEylt6WY5IM6QkbMrinCWeWUz5OE5CEHZesKXk+M2RLws1ReN
	 9RBuof1I2EFAKIaucWFoWEMMXSZgAKqZN/e8wvBnBmTkMo7edOjQ8qHmLTM/kjNRgv
	 BwdniGXmeQZ9srr+utsE2B7dCTYTmmlPYmnZxuaNlk2VzAuP54tqoaXt+or3FgB5nx
	 9jqS3G4IOGXpQ==
Date: Fri, 11 Dec 2026 09:56:48 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net 2/3] net: airoha: autoremove offload provider device
 links on consumer unbind
Message-ID: <axu60PCsM6vIXill@lore-desk>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-3-yyh94306@gmail.com>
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
	protocol="application/pgp-signature"; boundary="A0vm/TVIYDB8K86r"
Content-Disposition: inline
In-Reply-To: <20261211014852.2956651-3-yyh94306@gmail.com>

--A0vm/TVIYDB8K86r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> airoha_npu_get() and airoha_ppe_get_dev() create managed device links
> between an Ethernet or Wi-Fi offload consumer and the NPU/PPE provider
> (for example during mt76 PCI probe or lazily from Ethernet
> airoha_ppe_setup_tc_block_cb()). Using DL_FLAG_AUTOREMOVE_SUPPLIER
> keeps the managed consumer dependency alive after consumer probe
> failure or unbind until the supplier itself unbinds.
>=20
> Use DL_FLAG_AUTOREMOVE_CONSUMER so the driver core tears down each link
> automatically whenever the consumer unbinds or fails to probe.
>=20
> Fixes: 23290c7bc190 ("net: airoha: Introduce Airoha NPU support")
> Fixes: f45fc18b6de0 ("net: airoha: Add airoha_ppe_dev struct definition")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
>  drivers/net/ethernet/airoha/airoha_ppe.c | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index 41e3d0d19..2aea420bc 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -630,7 +630,7 @@ struct airoha_npu *airoha_npu_get(struct device *dev)
>  		goto error_module_put;
>  	}
> =20
> -	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
> +	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
>  		dev_err(&pdev->dev,
>  			"failed to create device link to consumer %s\n",
>  			dev_name(dev));
> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ether=
net/airoha/airoha_ppe.c
> index f5369c457..43542ce73 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c
> @@ -1565,7 +1565,7 @@ struct airoha_ppe_dev *airoha_ppe_get_dev(struct de=
vice *dev)
>  	if (!eth)
>  		goto error_module_put;
> =20
> -	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
> +	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
>  		dev_err(&pdev->dev,
>  			"failed to create device link to consumer %s\n",
>  			dev_name(dev));
> --=20
> 2.43.0
>=20

--A0vm/TVIYDB8K86r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu60AAKCRA6cBh0uS2t
rBbPAP4+U3S700jlQ8rqdT5vqf668D+37p+P56OriUreozzd2QEAyY+d0hxM2pOy
cMe9QVR+SQI7Q2ZGFJiOO7zvHzNPCgI=
=O2ik
-----END PGP SIGNATURE-----

--A0vm/TVIYDB8K86r--
