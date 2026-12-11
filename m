Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978675;
	b=srz/V+fb1M9Ilslbvu8LqO587B/hvTtsJ39nC5GjxiFYzPrn9rmsh+4UX/TVv4mOjjyg
	 s701/Imv6PwaPQCGLQjVT0ZQ7rHLdDvN1Lg3jHRZWh6ZS5nF2ieXEzOggSoaWP2N7Ni7N
	 RIQ9gLC7h6B/r0mMiFZLNJwvTUTkUzrdH1mugjxG395J6vb1boeT3ts+hW0KJwW7IiwE3
	 TdCk4sGc/zEcXwDEvndOAA+Ocm4ZiXuucJEnTNen7lvLipBArtK3O5hliTY+CXKwFzxdD
	 29Cw5d9zjipQEE6iEOcMeYC4YhsGP31IEubqlIXbj/ft/2nz+96oppBCstTdAh2uAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978675;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IPJc2Z6zAkDW2xUPiwy7P5jDCltWEbJX8T9qxFTCl8c=;
	b=JAkPMxKkQyI84q2IrQHzR4aClAoRmauRn0KKVR+TlkTNPMTzSaqDfrp+J1uFCtDL4wOP
	 N11AIElWJ+TTSt971HF1JXXGrlLWeUlMa6fmGp/ONf8fGvRfA/vTJwp9jFcstpVXIW+pW
	 mH4Vo/LDsS6OmRWvDngFnf5qD6sZNwJjZGwlRrOAauvgG81yh+dB4VKQvhQbgkIqZTdlK
	 LQPnz386hUtprHeNNIp+aG69USNGt262/6Q7TZiiSdURc+6ve+Z5WSRfFRkXyAC/eE0eh
	 S6PaYGIHx0hO2Wtv/WYQbJBwxFLipgb1AK2vnQwljW1ge5BUO1hAcL7EMEyyPROHs3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+Qe4O2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B34A606A68F
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+Qe4O2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365061F0093B;
	Fri, 11 Dec 2026 08:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978674;
	bh=IPJc2Z6zAkDW2xUPiwy7P5jDCltWEbJX8T9qxFTCl8c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J+Qe4O2dKj94AXMjpByZnR44ypY5QTUfTy+MeYmEKwHCU+crELkguskgQjZAPGdWL
	 jdCfE/NVFs4QAvFGvKjPWGb0upZEZs8TzFuDi3V4SwZE/UggKfbAXtIjERvs+/XQzx
	 mspWDoI+1jlCQmKoxw4E95AIPeY47OmDjxTVGJU5KFssg3qzidmzyEr9QE/rA/Zw35
	 5FPjma5EU4ilZAn86ljfxv7UZ0AhFPzO8PeoX2JiJsr9dS/NP1wZe6PVnK7zlte63B
	 +yCQVQLFUB4IipolAr9/06SEQGWG6EYWHky6lv0R1Ga/AxGohNZHG4Onf0JZsBZiyf
	 eHN8ZewPoJJ/Q==
Date: Fri, 11 Dec 2026 09:44:32 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net 1/3] net: airoha: npu: acknowledge only the requested
 WLAN RX IRQ
Message-ID: <axu38MW_uf9u2XWS@lore-desk>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-2-yyh94306@gmail.com>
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
	protocol="application/pgp-signature"; boundary="mT5hD9fcZwk9xhkC"
Content-Disposition: inline
In-Reply-To: <20261211014852.2956651-2-yyh94306@gmail.com>

--mT5hD9fcZwk9xhkC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> REG_IRQ_STATUS holds pending status bits for both WLAN RX rings, and
> the mt76 IRQ handler writes the value returned by
> airoha_npu_wlan_irq_status_get() directly back to this write-one-to-clear
> register. Returning the unmasked register allows one RX ring handler to
> clear the other ring's pending interrupt bit.
>=20
> Mask the returned status with NPU_IRQ_RX_MASK(q) so each handler only
> acknowledges its own ring.
>=20
> Fixes: 03b7ca3ee5e1 ("net: airoha: npu: Add wlan irq management callbacks=
")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index edec6b111..41e3d0d19 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -586,7 +586,7 @@ static u32 airoha_npu_wlan_irq_status_get(struct airo=
ha_npu *npu, int q)
>  	u32 val;
> =20
>  	regmap_read(npu->regmap, REG_IRQ_STATUS, &val);
> -	return val;
> +	return val & NPU_IRQ_RX_MASK(q);
>  }
> =20
>  static void airoha_npu_wlan_irq_enable(struct airoha_npu *npu, int q)
> --=20
> 2.43.0
>=20

--mT5hD9fcZwk9xhkC
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu38AAKCRA6cBh0uS2t
rPb6AQDFPCnpIAuXbMMD77As92Cz8t9m25NCc1FfevcPs1knhgEAgt8unAMAVSsw
+JGqN+OUvvOT67rRCi9YN+XU3xbFawo=
=CGh+
-----END PGP SIGNATURE-----

--mT5hD9fcZwk9xhkC--
