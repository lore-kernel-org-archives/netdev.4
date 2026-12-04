Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383043;
	b=xuFoygZifIJ5Lp8rTBVCiXzr0dtnNWHKq/Z+dlLepMNW42N294YPATBeIDYYiCxnp3By
	 Z/5IfecTSGEZXwR47XsCNNBImpxJO2RoUGhsd0NuDlkJvR7CcenLyPHuPOmBJltvzC3jl
	 PEh5Gta9Fy3RQg7knJPPQSUMdIk9P/rw4zxZUW/+65QEJZmrITZsu2t3mBOANvGqdsicn
	 m0y/cgMR0hOD19rAQlDmOpxYctwWfFLxDSHv7BZWxCVtqRW5tp928Pi8T303Oj108JluU
	 seIF0gd33qMdfcMvvhPv3yl+Nh7QXyOFmrsc2afYQ0bDSutvxjKuY5FU81i9PBRfU+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H6BqXhb/NLhfhmLsJ2ULMIzn7+WxfOTagEte2N64etU=;
	b=QUDwiEvswtvas5bzrpX3FI7w+61+ABID/8D/SilW4ra9ot5pIo97IoIWhMBz9IhxZtAp
	 Kz3XGgCgs4FTzaMNG7xuxsoIXm9Z90FIwswCabcJOi6SsmfGyFoS/zMU6mATvGlOuwVjF
	 IItDNB5PkJ2PCNjufMZnBxgP82nCOPqvM5I5hw3MLkEsmMa87NhTt4AE3AuOYmGk/dB8A
	 hzg66ROeV7LwlsvXCNzhcG5ptuOvaN2fT5haKGiok0ekkv2FJMI9C6H6dDTqMT40tdsBE
	 dRKOiAi65wtiftphzhUps9UG2kvglYA7Pv2bm6f0AqyAwGxEVfrJzFVR0apOY9ZWQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E7VoEBhp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aivblxat;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AD7606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 11:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AD7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E7VoEBhp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aivblxat
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GTlt1974999
	for <netdev@vger.kernel.org>; Fri, 4 Dec 2026 11:17:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=H6BqXhb/NLhfhmLsJ2ULMIzn
	7+WxfOTagEte2N64etU=; b=E7VoEBhpsh41o6ZthwfPniU5vJbKmCpYbb37a/4b
	NQDw8jwwq31vp+gdHTJOEC4jWJC2ZYy0SbEJPgEH+R9ivNI01tfbhw1TwtD4ivHP
	0oTpzPQOq4st909ZigyaZ0D2g4KCnwprblE2c6HDk8OsMKTU18uWytL6N5oHEoH+
	QkIdboqpOe/kKEshNq+u7vlWV+fv7YDh+8CrpAQbE35Z9c+rGm1aoSdPTNfv+B3H
	cLYg+x4rYMiz1hiFonxajdkMywnc9E6MdUIpdpLiV2xMlhTCbNbTomzIobOmmOAR
	EAc46A/R2qlPxe85HU/iZiYMmwRJnUeQpoowul7XcZs/Vw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r11uq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 11:17:21 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99081ea787eso556240241.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 03:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383041; x=1796987841; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H6BqXhb/NLhfhmLsJ2ULMIzn7+WxfOTagEte2N64etU=;
        b=aivblxatMBfQYSipFacsTEVb/DFH/NtZ8hCpMNYmgvznJxR/R4Snzg1zZptc9V8/Up
         kMzqKY3nCK2eSzsnty/HMww88OhEgPWz2S131cEE+fafs/m33VyNnWiiy5f2te8rGFEE
         H6RUZSjINHNGrCHmFW7IukzEqibHj1ZqZ/NckT8F0FOFAApXXzNoOp1qfHo5wtKAfbHf
         GMD9YYHptXFzNwsLEagrICc1C0Np1V904sQTM7bZj9TBjtvgyXhvT3/5zRLwNp7Dcup3
         rKko1TvUmNAXZ68HIcaFiFqDEjgZw9MIJAIY1Cu3vl+xkttEtFQF1/Hp13gXWh1EAmzX
         /iVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383041; x=1796987841;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6BqXhb/NLhfhmLsJ2ULMIzn7+WxfOTagEte2N64etU=;
        b=SoxMtrTAIMdmUd3cjPzhsuBWa0psK+WLLXYrhMrh5oig10CTzcaBLhfTeOZaqMesum
         jTssuc547uie+/oDB14J98dHgmErqm0I7wX21ubBb26jP4Gx3DVLjgkcr9c/857Jzedg
         irF3efAs6+BxEK1FH53t5A5+lF1HE0bo1n1dHysmJf6Ka7EDMqtR1qz1eV4twS3K04C7
         rCV7enUzPnqRmSX3gxmnfvVqet52zUpsmNmNvFDaGCIOyFM5ASF4NJN3kEW3lJJ6GJWt
         1qX/PtbOmydjci3OiuUrePswFcLdd/a8AzeFW0SxhVDT0JcAchcw6LotJv3Ln2dCaYmo
         DwLw==
X-Gm-Message-State: APuU4Z9WlkjXnibz5Sr+opk5lAbPkvSYjetXGeZalAz+7cd1vk4fhMBg
	Ww+x5Fz3U9VB21uFctsPhQktvfjfj5m4sTGwzPgxrf47HFl3ftEY/QpwkCCNAGudhHPMuYC0ucR
	OJeIh2nUR32Kg5b1hZfVqkjDnW0oOe5Z16UGifvIDm+I/wKjPtSbQkgn0tqU=
X-Gm-Gg: AZFdTZfLtLvYpioLrtANlURDS+eJ0ZEBebX3vwhHwlFGd6vAMq+v49t/AWaEfo5x19p
	V5Bri3P9hHgrUnc1MBa2srOsmISTLeHxMdObeyztTuFlVC5B2dcnNlxOMXPPHut+RsYbaQnFOgI
	t58OKR+K2LAFt7y6cQ5bTRgiRkSfGr+dkLInTPkDU9jcCR7xZ8ZYaxC4srJlC4VsII6x0sr9jYR
	dBTDb9ZxzYzyNBHi8RTcDa3qwHPlMEAOFtRPXLFXwG43YIxSOjjIGySRqZtG5l6zhpTOxLUNya3
	QO6+v+dJS68cOHSaXc+pCdEw4sgC7GjFk5grp3i6TTxUoo0OkIZu4kuPjicNog7brvCp5jRS7KG
	3N8wVcsgKTvjscmrmeG+X76zZS088Wjn6qF2rKNqZqiRE517xiIX6mlklsbkN1g==
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr1171024137.25.1796383040905;
        Fri, 04 Dec 2026 03:17:20 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr1170999137.25.1796383040306;
        Fri, 04 Dec 2026 03:17:20 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm5041118f8f.38.2026.12.04.03.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:19 -0800 (PST)
Date: Fri, 4 Dec 2026 12:17:18 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Savvas Etairidis <setairidis@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, saet@hms.se,
        Andre Pribil <andpr@hms.se>, Bela Scholtes <besc@hms.se>,
        Michail Georgios Etairidis <miet@hms.se>
Subject: Re: [PATCH net] net: stmmac: hold the MDIO bus lock during the MAC
 soft reset
Message-ID: <axKhPumSOfAyUbRE@lore-desk>
References: <20261202170439.2911343-1-setairidis@gmail.com>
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
	protocol="application/pgp-signature"; boundary="CVnWj2UkPBoziEBP"
Content-Disposition: inline
In-Reply-To: <20261202170439.2911343-1-setairidis@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXz3c7Sa4Gbyxm
 1/I/BcKSDH6GdWzHwFDA3a8cQAxD2Tcz2dCg4OHv7xdgO0YEk6jpdFuD7T/wBgdsHaQnROvSq3J
 cUftanPG+QtFAWA9MBpknFI9qqjjyoEO8lxWNxe7DVbRtEDL3mj3pueLutKNHt9TibllOIYeDPq
 38NHoEt1dj6tN5X7rJmOtj3H8aZDSNzgpBz1++Pt7nAUU5ySWlf18XJatbi/Fc4acQjouA+EE6G
 kRtNvJ+YM/3A0sQp2xCihe5qeRCMWIQdfKKL02EMIb5jF9xOseXxAM9uzmcWZi0PJASr96B7nne
 5uHrbNSc05dLhdIhh26ioJaLXDhOTvkIsTURrMO+CcFhQRw71mmWaepOthyfEaa21yzfML61jeQ
 +5q2IWK9K7ys1QHtMLamsJNKgngCl6+YbCiG1J59wWu9WlZoRT1s7rfEtA/Fw4RJx6dDpCmHcZz
 0foE4okTq/aX2Jyo2mA==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a141 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=42HPU-xKUVu5XyP6:21 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=s86zGsG6OUEQ0xMHEuEA:9 a=CjuIK1q_8ugA:10
 a=Ni2vtogw3-V3_oy5AYYA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: REVyVOY0AWDnn5684DCd6mFce_ZMRvAN
X-Proofpoint-GUID: REVyVOY0AWDnn5684DCd6mFce_ZMRvAN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4xUujLox4JCT
 XdnG9DL31Weztu2pl6VFaUz56R9Wn66+m3eR0VFYVTAmzC4ldjqUZBQJ6Hq2itsr7RZ0vs/8wyl
 3OkSS8mTMXXWwCX/L8O6lLKFCNyf8OM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

--CVnWj2UkPBoziEBP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Savvas Etairidis <saet@hms.se>
>=20
> The MAC soft reset in stmmac_init_dma_engine() stops the MDIO master.
> If an MDIO transaction is in flight at that moment, it is cut off in
> the middle of a frame. On a Realtek switch managed over MDIO (SMI),
> this was seen to store a value in the wrong register (0x00bb written to
> 0x08a2) or leave the switch not answering.
>=20
> Take the MDIO bus lock around the reset with stmmac_mdio_lock(), as
> dwmac-dwc-qos-eth already does for its pad calibration, so that no
> transaction can be running while the reset happens. Every MDIO
> transaction holds this lock for the whole frame.
>=20
> On two boards, forced MAC resets triggered the corruption within 250
> resets without the lock. With the lock, 36000 forced resets caused
> none.
>=20
> stmmac_init_dma_engine() is only called from __stmmac_open() and
> stmmac_resume(), neither of which holds the bus lock.
>=20
> This patch was developed with the help of an AI coding assistant
> (Claude Code). It wrote the change and the changelog. I reviewed
> both and tested the fix on 6.6.162 hardware (36000 forced MAC resets
> with the lock, none failing).
>=20
> Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet co=
ntrollers.")
> Signed-off-by: Savvas Etairidis <saet@hms.se>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index a685ce4638f6..1011e08f20c8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -3331,7 +3331,10 @@ static int stmmac_init_dma_engine(struct stmmac_pr=
iv *priv)
>  	if (ret)
>  		return ret;
> =20
> +	/* The soft reset stops the MDIO master, so keep the bus idle. */
> +	stmmac_mdio_lock(priv);
>  	ret =3D stmmac_reset(priv);
> +	stmmac_mdio_unlock(priv);
>  	if (ret) {
>  		netdev_err(priv->dev, "Failed to reset the dma\n");
>  		return ret;
> --=20
> 2.56.1
>=20
>=20

--CVnWj2UkPBoziEBP
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKhPgAKCRA6cBh0uS2t
rDbXAQDWL2rWuXb3FTdiE4mgobceibRE4ILGX/I3+ZcHqqgcQwEAsqlWe7v/KfAP
/Z2o1DkaQK2S9WDyekeoSRJLAHZePg0=
=ftPd
-----END PGP SIGNATURE-----

--CVnWj2UkPBoziEBP--
