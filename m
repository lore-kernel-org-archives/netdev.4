Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527237;
	b=jJvAV6lYnrq/KZMxMX1eA3HJU03jGqvEMHBySAcdcmI9mafHp/Nwnu2M4dTNqhp7rLrV
	 ukNYiLjeh7NDBg4XokONuk8b18wrQUeE2LjBpq7PIquNYFEdEmdgY5dLBuHeSckxLf0xt
	 rYHBJyiVB/gN0WwfU/e83V2Qg3XKQ7ylHM3CryKcK2/qzogAgoYum8RnkBbjPJctzTygA
	 9iu9Y98Bu22aHfH3yAq7c8+Q8EjrpyN4wHIOen7BgNC/TIk9xgdvaJLk1FDeTvKwpsKze
	 LBpXZfj+QqapsOXD/6EMPpY4zPVlO8uc4qHkFKDpK7SjX4TQcDqSrD8bVU0KuzpJ9iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
	b=IKaImTskTHizDpPmTHFTnVeEPy5lz0pDLL2h6GhKHUKqZPmsVBQZRTJTyUCHAjkxhyiA
	 qT4VMvv0yV5pOLm4OCMkFJxB3S0JdTRTXCrTx8l/F5DDWUvdPDwFn7ewCVEURSufmrafM
	 wNZyJI2gJXAe4PJ2IH+VGwyeXTsY/G0jcLYJ3ijwNmrWbtnID+nN+7VxX8tBJCljcRMH/
	 6cYiLjx1V2hx1JsElkD8fbBF4+7TQadqJkE7SNaNWfxkyQgfvnwNrg8cxqOCRzE1pMgyb
	 lvi/LfnouD34CzyviRmqJda00qB6OgKYD2T2v4uyNJ2hDownNcRDNt4DhM5Spxq3gSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V3/wDSjU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuyZ02yb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01924606A332
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01924606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3/wDSjU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuyZ02yb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcfqb1891588
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:07:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sEvWu3fjbKjFpJTJg1Ooahu
	sM0NSkuDOqIAqc8dw3g=; b=V3/wDSjUDktaUe2B1zAgzKjnaYa+hjhks6Q4a8So
	+YqCfCAhQobWtgnyZrExKT6SboGA3j9RZKvrnII/TQUuxLV2/SuYBidUXJ83oR47
	RifJ/YYnlz6xzlIRoVOVyIECJf3OQbuA1nBxwCHTc22L4OB93evmgPo86x6OY+NL
	bTEZhvucMzepqCbftC5tocLUU4rhUbv2UNZXb7rWFZem6VhRed7HWZJYzUEZ3Gd9
	MwW5BtYQot92HCEWvmHTXYX7566DQozsFEKRrLl5UdOcJVa4aIFy8RisHJnGj8Ge
	yIbNiem9guzMAek5bU61vZS6OFsoYYl9BIPHHqIBZl7Sjg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvehut8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:07:15 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a12a786133so562417241.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527235; x=1798132035; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
        b=EuyZ02ybxds//IUegzAWQo/yjZ8YrF+x4xVe7rocXXTkOg1Wj8TYoUGqMXjSzMh99H
         QfseS8E9UNhtQDOcCwTCAGVclAgX07YX+7+INa0UlCBChQ0Whtz1CuHkHBDFuYiQxGI8
         vBFUBu1owNnx/iOsZdA7uVXq4XghSDClYsYJhyy5Kg+etC24ujX4/xD/ZMnqIU+2/NnO
         jGmaH447K2HQl1OE6Lo8/mkgfBWG4OBJA7PphignvfB3bEZnZkiOHgO9//YXrYE/yra/
         EBcZTRvv62JPWR2zHSz1VcMvQ/B2j7kLYQ7F1KDG+vzzp9rwzTw6LeJRa7Zhe14sk0sl
         RVjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527235; x=1798132035;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
        b=Sl6U93d/Y9tmqO0M6gGHv91Em4b7pitHxy+oDhdNE8jUxpmHIe1nlBrFrkTANXMJ9q
         fdWoqojPKPyBOEn/WvnqQf9yn4i0SBq8FHrnMbHJ8sJ3yj+apCv3B1HQTOq/eA5/krmr
         dGg2/TacclTxOBmhM0Fz3/lqk3fpEG5Sabb5EPb2D9IBF/ZXEdvgOu3rKonc2DsH5+S5
         mUgSoqU+InFAuxNNI4bo6hyD1/Ie2HXrhg00olRVFnoVuAFLNNFScCpKW7r5jlDOo5jv
         J8YHORL6OMzhNeBLJBzABV8izGXd+Az/X0K+JzfJ/RqfGjianehDbCF7S2xIyaam0BL8
         IJxQ==
X-Forwarded-Encrypted: i=1; AL+hErG9y487ebLeV0ZoC5mx1kKaxTDk769NkgeYzwv8Q4ZFF3n/LrrlAI7AVCMYP1EaQWAcp+vEDoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbNynCqSX9mXOgP6TfZgoR1HqTJSwjy/RgyU9TPd9AFqiOLzG/
	vwZddCb9Rar51jf7GX4vew0usvnmxjs1N9WeekzFJ9jVcz5m0r5E+hj/bkjzI5WA2D/ITKcW+4+
	5QKLA1Ggb42G9AUHdyRNSpu9160kltth7y3x60AC/npXtKjb8sxktFb69MfA=
X-Gm-Gg: AZFdTZevL9whC88rT7qVdq87TdNRVT/nrwzlJMNPgPI/ih7wOjvv5KGexS96SjbdrbE
	7KJWRTIaBmf45aAZGINx/JcDfZgir0C/A3DhFsSlX3jQCfoimnicNG5s8NeBy5NE80nSCKoXxc/
	8DPyvNjI5rFr8fLFVegNEKimlgoSRAlVQEGA3j3FzAWUpPhd7ylWCTfBompkbhzUmr+1hjx4XMU
	2ZE7jnU71YNTfxiknLqBgl80Pkf3Ga0s+DB3o1v7KW2azr3cYs2HNwQpwsqD50WdFYZxiLnWEoF
	WAoaxhWM7fXXiZ78KC63O2YCabqvk9CF5BBTuJAC1m8eh+plBZkOHM744CvfSPbKZYele7CLofA
	Goj8PrzK3HXiIo7m/WaZ6IJIpO6toouXUjNkTauMjQhQ0o4HJoaypJ48CF9gS9N8ZLwUj9I83Iz
	g=
X-Received: by 2002:a05:6102:3f41:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7dd6c3567f1mr1572162137.34.1797527234515;
        Thu, 17 Dec 2026 09:07:14 -0800 (PST)
X-Received: by 2002:a05:6102:3f41:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7dd6c3567f1mr1572047137.34.1797527233850;
        Thu, 17 Dec 2026 09:07:13 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fd65bsm2414185e9.3.2026.12.17.09.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:07:11 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 01/10] dt-bindings: net: ti,dp83867: add
 supply properties
Message-ID: <ayQWvxBXgjn6LDxS@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="aZcw7aU1xG8LAPLd"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXzYJ93axtqYUH
 +DX3b8yHO/hTbzU2oj+89ZOcZT5QFJUFySrtKZUxpwDM024t5W6F1RFcoGnQfZSqY6mnlRUn7zm
 o2vC3HWT+jpKd1hWke40ljl0nmpqsMI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXxjPmSi2h7Lmi
 l8+8E18kiVJg7ZuEcWxTq2PJIi9FurgT1+bsHkJJzvp+9sexPKvqmXXZcXqbLPlt1w0KG10ILTm
 DdPhbj8b7/4xL7qBhSSae+ACBkT/LhS3Coh1zhsmeMsXDBqf/PFC708Fl06CVVAL3+dHABTiKWL
 SIRGHYe/3kYgS9tdxXqoZi1ORhuTKJgdbLTjdnt274dL00bDyXTMFzmc+kC/z19oEtdSK46Qw9Y
 Ff6plnh15z3qBffrJtn4/ZvnDIk9Ae7+CQYXyeHRLtCF4R0ykKa7Z2+diKXu3S87bcSrvCiUzI2
 mvo2QlAQyHGH5Jp6bMZVgMHEDiJ91ND8hY6sVc+otSjqeKs2Ixc1SCCGYqHPox9JjzZ/CY6Y/H0
 dU/yzTX95N9kuhSqrXE/0iKxUPPolq4YVOM7t5Skr2zLWt24tqiu6lJ4BV/l8N+mYc3VmBxdXik
 clJrX8VXTsqm/Hu4U/w==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b2416c3 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kBgcdTnnRznAZsmHZvIA:9 a=CjuIK1q_8ugA:10
 a=kbBBzulqT5t3MiJsfN0A:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: B-gcAJa5MIr5rrr5YS8Wbg1BLBU0x7ce
X-Proofpoint-ORIG-GUID: B-gcAJa5MIr5rrr5YS8Wbg1BLBU0x7ce
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068

--aZcw7aU1xG8LAPLd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The DP83867 PHY has four distinct power supplies:
>=20
>   VDDA2P5 -- 2.5V analog supply
>   VDD1P0  -- 1.0V digital supply
>   VDDA1P8 -- 1.8V analog supply
>   VDDIO   -- I/O supply, which can be 3.3V or 2.5V or 1.8V
>=20
> The DP83867E/IS/CS datasheet (section 8.3) describes two power supply
> configurations - "two-supply" and "three-supply".
>=20
>   1. Two-Supply Configuration: VDDA2P5 and VDD1P0 connected, and the
>      VDDA1P8 pins are left unconnected.
>   2. Three-Supply Configuration: VDDA2P5, VDD1P0 and VDDA1P8 are all
>      connected.
>=20
> VDDIO is a separate fourth supply present in both configurations. The
> datasheet specifies that it can either be 1.8V or 2.5V or 3.3V.
>=20
> Some embedded board design expose a GPIO-controlled regulator to control
> any one or more of these supplies. Therefore, document all four of the
> available supply properties.
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  Documentation/devicetree/bindings/net/ti,dp83867.yaml | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/ti,dp83867.yaml b/Docu=
mentation/devicetree/bindings/net/ti,dp83867.yaml
> index 4bc1f98fd9fe..e78f08ded3d0 100644
> --- a/Documentation/devicetree/bindings/net/ti,dp83867.yaml
> +++ b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
> @@ -118,6 +118,20 @@ properties:
>        Transmitt FIFO depth- see dt-bindings/net/ti-dp83867.h for applica=
ble
>        values.
> =20
> +  vdda-2p5-supply:
> +    description: 2.5V analog supply (connected to the VDDA2P5 pins).
> +
> +  vdd-1p0-supply:
> +    description: 1.0V digital core supply (connected to the VDD1P0 pins).
> +
> +  vdda-1p8-supply:
> +    description: 1.8V analog supply (connected to the VDDA1P8 pins).
> +
> +  vddio-supply:
> +    description: |
> +      I/O supply (connected to the VDDIO pins). The supply can be 1.8V,
> +      2.5V or 3.3V.
> +
>  required:
>    - reg
> =20
>=20
> --=20
> 2.34.1
>=20

--aZcw7aU1xG8LAPLd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQWvwAKCRA6cBh0uS2t
rHBMAQD96NRFshYZKcKwnBlPdDdYodRdgpPOpFzCzV+ozOOzwAD6Aw/1EQs4UFYk
HsFIAU8SI2rq+bwo8EbU43VaTYiWyQY=
=ZHFr
-----END PGP SIGNATURE-----

--aZcw7aU1xG8LAPLd--
