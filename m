Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027259;
	b=f/6/N6+ixlWbSzyOl0sUWlZVgW6oejDKmKssyLjR3ywRfJsC/fF28ikOtdRbdMmnRBBK
	 ng9EzlEepFNbYwfXIRfwEwb99yhxV4UGa626edel4+03i1xow+NCf1lwlxXw8Ikheeefu
	 zRzLGf+mFxe26n3c6NTdpsWZwck0pe9QaOmLddwCD7ZTYrDE7q8VK00Hgu6i+Ee2WpxUP
	 KahQcPhyHBPxvybVb2VuEFSbEGfcg0bpcIa4SzqGZfuIlTn2QPupMvNIvOqiNt0AuXG+5
	 ARVx74G/V9Fa8rtntHW6rShn6UN1DWiGbrImwebNUXtZ/4YgGWX2thr1DALFUzk+KTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027259;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kw32Lrva9nBneKzdj8jG47cZNaTp5gkvolAgAU3TnzM=;
	b=qP9iqJDmvWpHhDIyGIFXIW4E+lyMO6Jl+2nkF7GnvYDgKk34DuTQ+0F8caR+zaeTmBg6
	 6Wu0s5W/kNfAwKBrNILmRuNO/0K8MLpOPYwogXHADb7LCL1fUuSMwqtgzHbIUg+XNywyQ
	 n6lEdx4jlBZcObztpNv677NHHbl/P7NBz72LsGkeSLmjnzIN3cLjqYFrKxXGWZlPiY3wM
	 A7L5oebVV7hb+WqAycm5TU3JYoG/zlCSvwVPFWuukehyDpBgie0i/Su3hi35bFnXxI2c6
	 G7H7cacnQOm1PjQRu6F1COZas3YiaLjBt44kBKWDxLnpy6YO9BP89a2k3HKaCGK57lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv6QzrwO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F4C606A339
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv6QzrwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB881F0089C;
	Mon, 30 Nov 2026 08:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027259;
	bh=kw32Lrva9nBneKzdj8jG47cZNaTp5gkvolAgAU3TnzM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nv6QzrwONyUDlSZ710zmOz/C8WJvlpwjua0tMdC3i/RiKl0/cA22TpYzoX7rDxblI
	 AFeSf2kNlX4qyKb7P0UUAodaP+5GT3WYmZykZHDeFkt5aAUqgjy3cX1hBKvCyG+g0d
	 C5lC8irLYX3pWyFPgm6iqGOMdEOyNd4vJhLMuFQzjoEZPbjbesqwk2spr2vuJXfbuE
	 EU+ECNAKJbXFPZwKk+KYYSuX1i4HPZej/5EyMJ9fd8VpwCDelkPaHzKHe9xuBykhLf
	 mTboNjF2qE1Y5B4Fj4lWoK8LRplCGUAmX6JJL9vPiCce0KjDhK4mdbcRV+VlrAcAkZ
	 iUhC2hCi+uVYg==
Date: Mon, 30 Nov 2026 09:27:37 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Faliang Wang <faliang.wang@airoha.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net 1/2] net: airoha: fix NPU mailbox notification
 ordering
Message-ID: <aw0zeAQz3H1rv0eH@lore-desk>
References: <20261130034106.869059-1-faliang.wang@airoha.com>
 <20261130034106.869059-2-faliang.wang@airoha.com>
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
	protocol="application/pgp-signature"; boundary="plXdNZP7I9uPutUc"
Content-Disposition: inline
In-Reply-To: <20261130034106.869059-2-faliang.wang@airoha.com>

--plXdNZP7I9uPutUc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> During automated reboot testing, NPU mailbox communication can fail
> intermittently and prevent Wi-Fi from coming up.
>=20
> The message counter in CTRL(2) notifies the NPU that a new message is
> ready. Write the function information to CTRL(3) before updating that
> counter, so the NPU receives the function information before the
> notification.
>=20
> Fixes: REAL_LINUX_SHA ("EXACT_ORIGINAL_COMMIT_SUBJECT")

This does not seem a valid Fixes tag.

Regards,
Lorenzo

> Signed-off-by: Faliang Wang <faliang.wang@airoha.com>
> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index edec6b111895..7f7cdc2553ad 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -178,10 +178,10 @@ static int airoha_npu_send_msg(struct airoha_npu *n=
pu, int func_id,
> =20
>  	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, dma_addr);
>  	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, size);
> -	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
> -	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
>  	val =3D FIELD_PREP(MBOX_MSG_FUNC_ID, func_id) | MBOX_MSG_WAIT_RSP;
>  	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(3) + offset, val);
> +	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
> +	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
> =20
>  	ret =3D regmap_read_poll_timeout_atomic(npu->regmap,
>  					      REG_CR_MBQ0_CTRL(3) + offset,
> --=20
> 2.43.0
>=20

--plXdNZP7I9uPutUc
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaw0zeAAKCRA6cBh0uS2t
rI31AP0QQbN0lPQqGx1dGrPTehxKOIgc5It35Ido0e5La21lVgD/VzccqeH2sMvT
06A9kikWDn8XoRwdkjv6X1Oh/e2g8wg=
=ceez
-----END PGP SIGNATURE-----

--plXdNZP7I9uPutUc--
