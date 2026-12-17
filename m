Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495884;
	b=aFYK3ZT6zwG8hvP0PEsj4hz/C/6HrGNQ46x2+Khih9NjfX7tFbLF/D4IXfR2hiXKqlyo
	 EoXHkgQ2CvHFyCrkBsPp4zp1Pu8ygItR5YQBikWHsPTudupe5IvmmsbfUS8BZhKJfAbFb
	 7Lj2Mo65RTQvzF4Th7AzojmpVjAuB8XjE0hliAf9+r8X5BUQEQienUTRg4xX7ohSv9gww
	 Q3bzLX33nJF9nKc+1j/E9ooWL0ktLtotktvx5bv5uhUl5iYDWMCbSvVaMVyu3ICxFG1QX
	 0poY4PDn897S/Ix9I8rcpxy2FFtDe1DWurADO3Lyg06GeY6gqzZ8wexo2cf85AAiOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PdluBXDTitx69YQlTuI0JgdcIkWJYVm1RSbcB9xoSK4=;
	b=stUQamhiBnlH5mSYsuF++2iImCp+Eqe5jnNZMLeZF74uXDmwukCbprb5BG+02Mt56SuY
	 7prmwDL++OEnqJ3fudQws+Lj5hMPuT2KacPAnqfbwquqO8oVvCulcDohgm/HXMbTgcbuJ
	 YXDgeN5tnKd6tLeWc86qY+2M1iXDi4oPjoVoXHJamsIeVcr/n4+PNrDE9oli7xuVsJZrj
	 WT3weUpZXYIxTWxpT95S7qmYoACadnCNMWxIQmGPiJCgqffFG+DjwkeN5h3VvHfUPwPeg
	 1JX4mn1yqQ/tvlScN04nsdEC2wXXaL9WSgZJkgm77duoTJEmZcCG8LM+owBjBF5KWrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EdTrSyJN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rj5X+Wju;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D255F606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D255F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EdTrSyJN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rj5X+Wju
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bhTW2773847
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:24:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PdluBXDTitx69YQlTuI0Jgdc
	IkWJYVm1RSbcB9xoSK4=; b=EdTrSyJNfYVejix9LUt28vh3I6kbb+tojRScOKkb
	3TduIN2jcQ68vKiuNFQsM5xfhr+qy5SYbxdt/3xqP93q55s5q5h/InIwMTBiCjMH
	HD+xjegJveA+1aYG5y+S094WYQElrnJL/d7W8mIzq3yuP1RfaLB9GO2qdADBLnbF
	cwosvSoLpCiDFwCUDSE+qaHQNotONOY60DNhGPVap23aFImtvw5dPet6fWSwidAj
	7SuECCGzEgJ6NOImyzZ2NVTI+6QT/4uuiGStWsKKEAQq9TdX2JlLO+hH5OJYAHNG
	gUkc50YaI7ISuyZnWoNWc+C31dBdKfrtGoPoFouiSApEiA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yg9b1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:24:43 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923c0d7e5edso7290436d6.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797495882; x=1798100682; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PdluBXDTitx69YQlTuI0JgdcIkWJYVm1RSbcB9xoSK4=;
        b=Rj5X+Wjur1NcN8iQtTMfEFNaIZ2YYMeE9HuoQQvl50aH33CUf+8AFIeMSa0th89bmy
         /6PF9e5uGwZ81iIB5diIt4elyZKmsRMtpgZXTyIF/YBMrFnAX6PcXbDfn30Tc3zVY/a4
         nwDRO8UEI9Yjb3kCGP40g93GSg79S6i/ePUvkpPqwZITTKnV+nMbhDmh5Z/Jo3D95Se2
         8TjXoOzdqfmzNg/yQJvLOaDVM9ES9rZLeiXnajrBglrDHSWvfDRudGT+MKimHb1iSIZT
         4+kjeh0+55PGxey25NEkdtXvpcGk76mJY64w1a6r+LXgETBNF72y8YrwgZ4oP1Kuqn03
         TQSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495882; x=1798100682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdluBXDTitx69YQlTuI0JgdcIkWJYVm1RSbcB9xoSK4=;
        b=AU+zXxkEuoBGpqOPhduCLr8zhKso5j3sSk9EemnpbDA8Ee5/hIig4foZYaZBAKXoSc
         4WmNQ6Bn/ETfxsmRohFkYym6HZvO5mpYLDA3OBbp9abHi/aKe/sNemTp4Klp9kFZ0Zpc
         o3UXxmNKC4YgwMw5ZRKLgGv2NJE8b1I1XDqqhj0hZdFV0m0C5kkgxNU89qWJ6cyIw/I4
         5hnBJUfIUyy3ElgEmUCOMbElbBT6LKbsaaJ5d8xO7+L7s9Ivb2YTqfXnSz4Ltpv+NmMm
         NkA/vM583htA2lTTbg6Nxj9Vgc/5An2Vpdh93mNEUXgvxQz51v3oYPpP/0/JVzzVm5Ai
         pBNA==
X-Forwarded-Encrypted: i=1; AL+hErHx1pzTnA6/jvP5IGLihBXU60bVJA9M40+xe11Hn1O1Xy1t7qYzFx5RiInzr9ffR713WGTexY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgsV5oPA3JsqYGpxeHFCEey06EE6OjVKBW6WRi7txPWdZ89JfZ
	WElKihqAlh5wXakv8Gy2Rs3Tz/Mnw7HomLKN8qReOBASRlsb4tleJFMR3m4rsdLsbIhE7kaklGu
	Ew4IRiglnc07cdUUOMEOg2rmIY/I3QaiYk3PCarB6GCMGrlscxBEuReSosRM=
X-Gm-Gg: AZFdTZcajVK8j70UhSyLiYey9nYsIGJfu8ehxxQdeEIqr8GKnnLDHADLDVQkzSQlwib
	bgiiyZz64o2YjEHtDEax6CtEDB9+gkB2mbROd9cI1Aw8ea0BwIglUSpKSnNxr2Lo+Ev9iRZv4H/
	Eioo8Ujte55wTnA6KHzRFkYjv2wsBY9Zi7yzZFAFjF2XinL6Uc8SeWOWF3tXxDpcvxFYkTKwwY+
	yXc0zgPE2JvdO03PbOf29T/G2J34QQkCXNjm54vBmt7HyIrf9hFqlLUXfV0lhgRt0sqBJjfGqf/
	FlgBRBhh3HZv1R90Gdow5fJU4W422zlm19bfzf7wfK4Swlew4lSYXO9pibTYF0LNobhjweKHLAJ
	/fdSSP4uVG7BopdShPp7BA3ShJoTAWg8mz+paDEu3z0gPrmAdWka5OuGX449JpEgmzrDnM5KNMl
	8=
X-Received: by 2002:a05:620a:f02:b0:93f:5ab9:fda7 with SMTP id af79cd13be357-94f126c797bmr165790485a.42.1797495881838;
        Thu, 17 Dec 2026 00:24:41 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93f:5ab9:fda7 with SMTP id af79cd13be357-94f126c797bmr165785585a.42.1797495881118;
        Thu, 17 Dec 2026 00:24:41 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm10962561f8f.24.2026.12.17.00.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:24:40 -0800 (PST)
Date: Thu, 17 Dec 2026 09:24:39 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, hkallweit1@gmail.com,
        linux@armlinux.org.uk, Daniel Thompson <daniel@riscstar.com>,
        ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
        mohd.anwar@oss.qualcomm.com, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
Message-ID: <ayOcR8qO5-814Y_r@lore-desk>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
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
	protocol="application/pgp-signature"; boundary="IspHDxWifUO842Le"
Content-Disposition: inline
In-Reply-To: <20261217001248.2558159-3-elder@riscstar.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b239c4b cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=ee_2aqc6AAAA:8
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=wZnfNr3Lboi4g5QMqMAA:9 a=CjuIK1q_8ugA:10
 a=cDelEVnsuZ4R-Awk3sYA:9 a=pJ04lnu7RYOZP9TFuWaZ:22 a=VOpmJXOdbJOWo2YY3GeN:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX2YZ7FQ8xU1sE
 C3U5wU8vxdZ1u5yj99T6rE3yGFadpMOoEY1IJ5zIsa00wCEqikR8x6CTnwJgA2VHzqVqKfLpRbq
 Ve9IJmfHD3/GKOGzfwxnfIhb+erIRd0=
X-Proofpoint-ORIG-GUID: kTKgp67gv9b6Gb2LldDwyWBzfFsRDNIE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX/hGbEu7NgIsO
 FO3WOD3gJRBkIrcCcj1QtgsXjN5t/WOoljbgitvZCQYHmZxjv/54jyR5z4uHk+WPM299aEYF/re
 ccrtPZMe0PugVngTO/o9HjfxIVIlr1bELkuayACEhXwHvbWC8alzQsWfbI+ORCtEz1m54wEvZ/o
 yXv6vjDiX9r/mZLIfr6bma6uROrRGmNTEbNeJOKZ7Y+bjZs5kFyI7B+AwF7/lKGIpX0ikUHsurM
 DC7FHyQCP9ARXyI879Mpl/koMGjnqneXWYalipj32rnYsGa4ToxJa9XXhpcITwkaeIr3KME+iFq
 P16LZXoZThZMbyGACCOJx/5eWuKc+411cGZkwHl+vNRSas1YS04x2Q/uBOZB/sBIgOJL2OsUU8q
 Vz4YG7uxoHxIMzaCl0oqQ+nbCS/5WfOEiXLfk4EbWP8icPOmv5lnsxBWCRS7sBnkoKoZ7wfzAKQ
 VtiQuGZmVl/WN6GCYdg==
X-Proofpoint-GUID: kTKgp67gv9b6Gb2LldDwyWBzfFsRDNIE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

--IspHDxWifUO842Le
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Daniel Thompson <daniel@riscstar.com>
>=20
> QCA8081 appears in embedded board designs paired with GPIO controlled
> regulators for its power rails. Add logic to allow these regulators to
> be turned on during a probe.
>=20
> In order to avoid the complexity of tracking state for suspend with and
> without WoL we take a tremendously simple "always-on" approach to
> regulator management, essentially relying on BMCR_PDOWN to conserve
> power when the phy device exists.
>=20
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v6: - Added Maxime's Reviewed-by tag
>=20
>  drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
>=20
> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808=
x.c
> index 59084c03e7a95..ec05b77b99542 100644
> --- a/drivers/net/phy/qcom/qca808x.c
> +++ b/drivers/net/phy/qcom/qca808x.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
> =20
>  #include <linux/phy.h>
> +#include <linux/regulator/consumer.h>
>  #include <linux/module.h>
> =20
>  #include "qcom.h"
> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct=
 phy_device *phydev)
>  		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>  }
> =20
> +static int qca808x_power_on(struct phy_device *phydev)
> +{
> +	static const char * const regulator_names[] =3D {
> +		"avdd18", "vdd", "vdd18", "vdd125"
> +	};
> +	struct device *dev =3D &phydev->mdio.dev;
> +	u32 count =3D 0;
> +	int ret;
> +
> +	for (u32 i =3D 0; i < ARRAY_SIZE(regulator_names); i++) {
> +		ret =3D devm_regulator_get_enable_optional(dev, regulator_names[i]);
> +		if (!ret)
> +			count++;
> +		else if (ret !=3D -ENODEV)
> +			return ret;
> +	}
> +
> +	if (count)
> +		fsleep(phydev->mdio.reset_assert_delay);
> +
> +	return 0;
> +}
> +
>  static int qca808x_probe(struct phy_device *phydev)
>  {
>  	struct device *dev =3D &phydev->mdio.dev;
>  	struct qca808x_priv *priv;
> +	int ret;
> =20
>  	priv =3D devm_kzalloc_obj(dev, *priv);
>  	if (!priv)
>  		return -ENOMEM;
> =20
> +	ret =3D qca808x_power_on(phydev);
> +	if (ret)
> +		return ret;
> +
>  	priv->led_polarity_mode =3D QCA808X_PHY_LED_UNSET;
> =20
>  	phydev->priv =3D priv;
> --=20
> 2.53.0
>=20

--IspHDxWifUO842Le
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayOcRwAKCRA6cBh0uS2t
rMHXAP4lGWsb4MF98qohAqgAw1ZE85AzJtOuXS0GYh2ybmiiwQEAtRS7PdlC8g8S
WhffxOwPB8dBr8yokHp5EvO39EYHzQk=
=lgNG
-----END PGP SIGNATURE-----

--IspHDxWifUO842Le--
