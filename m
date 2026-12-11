Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979058;
	b=A5ZLYMaxYKvEpbx2xaauktoUAMLefwe4bD+LHFXhKu2nF7ssvZjA+zvVr7qUROPpiPJu
	 ME0718ZSjGEV0PVQz8DP96eJysWHvZpypITH5DKyIvcCmkQ2shNl9fJjTTPH1FGcJkD/9
	 QaM6JjHrDdKqm30wEyPrpu67vZDsIQAtKXjJeW4GcIhJhUtxYavpivW8EQULwATMxUE6Y
	 J6A+eTZ0ImShp3cNJjypKftcq347LB581FCLO6o9ticrZZ6CgvS05eCy4By3mwmvC+OT1
	 zYMrlwyrNefLBhO/yr2rnmRG2NIsUOzxGLUNRRBimiDhJvzWRodR9xA22w6c5YeBYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979058;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q818H4HvMMUFJybdQEr+hapVbUJCIPUklgPzRJGsy/g=;
	b=fJI0JwGepaBzR3+GBPwYXKl5Ndiqkt/eSuwfbl/nbJvS7WAL+v/rXqv4g+/dfPFqxqTb
	 GmnjtMcjv0q4d7PkGlp66VEBbAjFbuyI2Z8Iy32XPqzS/xiYPmcAujSihkEpExLzpruju
	 0LzNRpMv3zM/o7VyfBSupZXcCkb6jnocQJPtJ5so+7C/3TkJihVOySKjegvH1fxnK4n6m
	 ryKjcQLf7piVjU1rfk9ThiG1etSIr1ZrH7snXbey+ZTaTayJtSqHpyaTBOPrNALHWJDzm
	 64Zk9aDLhnCDculH7bcattnFtfisw+5izuppI5pvSJMSElqWgyzsBl1AgcRUm1yCvzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QegVZ0PB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FA3606A69B
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QegVZ0PB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B921F0092B;
	Fri, 11 Dec 2026 08:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979058;
	bh=q818H4HvMMUFJybdQEr+hapVbUJCIPUklgPzRJGsy/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QegVZ0PBLE64nl+OjBszPDlMN6bkq1+V9cOtaJoOHpB3OSm8lAcxdVaHZtJod0jOG
	 l+XZIkZJRx/03bmICBDd5ji7Nn+bxR+NkscyfOJEuh7rQHGCKTrz4Q9Jg0hjO61vwR
	 8YH0efIpul7y8Mhw9fArzubbwYnWVYCGwesPF3o7BuBsqpEA3dqQDBUg4U6Mb7AZ4u
	 xS/MhmnSsEhHfyAo7Q6/3/kOdP3Qly4+Pe48ohtZFrrl2egbvgqyAp0jvRyr4/hxUC
	 c1bXbkbUFXNPMraPKRzmnLRghnS0bvsQUZjcIEGBlCnBv1PrhOjIwVmWVuklHRn2Ml
	 NxymMrjVAmg8Q==
Date: Fri, 11 Dec 2026 09:50:56 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net 3/3] net: airoha: npu: release PPE statistics mapping
 on deinit
Message-ID: <axu5cMW6a1Hm2N8n@lore-desk>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-4-yyh94306@gmail.com>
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
	protocol="application/pgp-signature"; boundary="9cfu3NCdr2qQRRFF"
Content-Disposition: inline
In-Reply-To: <20261211014852.2956651-4-yyh94306@gmail.com>

--9cfu3NCdr2qQRRFF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> airoha_npu_ppe_stats_setup() maps the NPU PPE flow-statistics region
> with devm_ioremap() on npu->dev and stores the pointer in npu->stats,
> but airoha_npu_ppe_deinit() never unmaps it. Because the mapping is
> tied to npu->dev, tearing down and reprobing Ethernet while the NPU
> supplier stays bound leaves the old mapping behind.
>=20
> In airoha_ppe_deinit(), callers already clear eth->npu and wait for RCU
> readers before invoking airoha_npu_ppe_deinit(). Release npu->stats
> with devm_iounmap() and clear the pointer at the start of
> airoha_npu_ppe_deinit() before mailbox allocation can fail.
>=20
> Fixes: b81e0f2b58be ("net: airoha: Add FLOW_CLS_STATS callback support")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

I guess this is not necessary since the mapping will be released during npu
device unloading and airoha_npu_ppe_deinit() runs just before it, right?

Regards,
Lorenzo

> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index 2aea420bc..c3dd252b8 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -357,6 +357,11 @@ static int airoha_npu_ppe_deinit(struct airoha_npu *=
npu)
>  	struct ppe_mbox_data *ppe_data;
>  	int err;
> =20
> +	if (npu->stats) {
> +		devm_iounmap(npu->dev, npu->stats);
> +		npu->stats =3D NULL;
> +	}
> +
>  	ppe_data =3D kzalloc_obj(*ppe_data);
>  	if (!ppe_data)
>  		return -ENOMEM;
> --=20
> 2.43.0
>=20

--9cfu3NCdr2qQRRFF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu5cAAKCRA6cBh0uS2t
rIhMAP9OMpe0hBbPB1EF7efS7aoOt7YD5nTgIi7R48hDcEzflQD/aPO+nLyt7MnD
KlfzNQMfvdwW27dfKXP9sR9ulWGF6Ac=
=5V+H
-----END PGP SIGNATURE-----

--9cfu3NCdr2qQRRFF--
