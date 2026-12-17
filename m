Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495805;
	b=QgctU1Rof8y6EEf3V9d8O8SflLE8T9XwodzBU1HQ99tjrQqat+WMtGNkaA8JY8mUu8NJ
	 vAkRfdQ1fzCdFyE4dnJ6Z66hf2xohrf30vDywZtcUxdK5a2w23KMEKNqpDweEokbvYxml
	 qMxWxxCatGAOZtYBtcrBQKff4CtSOgfQ1CSruiQ04VEZzlmul5JUrEvRKQOAyeZwP4CWH
	 +/m6c1Gp7mVXN9FUm5bi+MwIr5EJ2PfrqgUciy/C9VOZtLfDekS30Qj+xBg+qeQmvCmvz
	 JZu5Gaihq0Hz1EgvBIQY/wzYNUP3UJNDnTVC32DLEG+VewKcgQ7fmUxGOz1kH4V4q8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
	b=dC3hQ9GGP/EuRZKT8Dw7t+ALbfqOa1Gpf1AbUQSA0PegL9N4Uxrwzn3DKKWMbEAiaO3R
	 MA3NDFpb0MuyUXFkbsy9tLPs05adM37BzyPyvxVnuZLtdrx6PprH+kQ6rNMSqSNWkn9SI
	 7QCch3FxN8SfT/+uw4gbjuEZKI858CVlqpuWSJfrTVcu6os50jt1/+A/fag4Er00vnkVV
	 mBaeGyT7dQhDbHDhbgmuGr6xDTw5/aJGUKtq4RpWOpZOWO1eCgb9mdSlst9sGawK0HaQz
	 iqra9rTWmXNnDP4JhaNrekWuLEwc9F7P1IUETIlD2TfL2jXN41iZ19JsKn8R8EoS93A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aORS17LW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TbDG/eZi";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA6D606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA6D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aORS17LW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TbDG/eZi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2oJ806585
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:23:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PXfwPDMlWIgN3dhKH+YsnNi2
	S8k2aHJfrDSrfkAxgSk=; b=aORS17LWG4VoLmuIwuNUI3DDFwGjERVn8AwRR10V
	z/vUs+vhpfvPMcc8QlitgTbf4dOdcCtRljNB590z4HlPszTX6Q/63/pQHUrSemAI
	k4vQVQ0dF9VQc1ymPvVgn3AK0cHwUjnvJvrfWikoje5i8HANjxr8Joqy8sQYJDFo
	3kp2v82Xjiz2oPo9IcRrXB/BIEj9mjtXbY5XyF2vXvxu/5HiDorHMBU+73UzQTJh
	s2VBV1HPH3COXF8AJfbyGSV11OVLiTUms4Kq70cJTRjxs6upXD5Rr7zFtDKoxFV5
	TbW9pORZCAAMtCD+Xa1vn4uQdJOUcgfATD2lw8m0tUrD6A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cv1wh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:23:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso91758885a.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797495803; x=1798100603; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
        b=TbDG/eZi8m3TK/gO5kHzMG0ziRLXARnkTjA2ApCGpcof4pVb+wKVT2EBaj9m+1HtFy
         jghvciEwRYfBOQknjatN3C9ci/xJemcE4LwkwJS8alsSUYttpP4NpSUyYE97VDe6vagR
         xVf+Dup7ZnWxryCvM9GasJs+EVWLMnBWAo/Zym3ZdLnowww14FYAd3i/FvYB1nT9zt8r
         JRLfD5mQfm20ijMzYGJyzKFBReXq2Wt5hr/5AbI7H4ILTvDAxJLRJUvBuZcNP0g65+Oo
         0d42yG2xBVyKAI6bEk01LqV0pk7cBGMPNTa01UHUJPFZ4DnoHpXIqwRjIlJoJmnc3C+g
         TKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495803; x=1798100603;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXfwPDMlWIgN3dhKH+YsnNi2S8k2aHJfrDSrfkAxgSk=;
        b=mEHlouZTPDiLbFPzRJHF0KxwEKGlSgX1NNkroK758bYup/YVKzgWKuB1dccScpiBnD
         k65cPxqPBztb5XwIlrnwe/NPuwH6VZNViq2PE90XdYHDpfQUAFBPVTGmTUvHc9KE+oQi
         U9bdi93lW1BTvJ79rfHELW04TTgwdKU2t2T1uonUZnty9utKW46w4k1XquyH54VVpX/7
         l5PGJJAnFrIGtLy5xhs71CSDVYp89/W3NKkOaQEGdy5hHWAFeUYR/VW0Qyz06K8R2RjH
         jO+nt0fusGWqJtSpeiUPqRPZB9sdsY+8Y5jNsz0heQIvQ7Z8ctFw4rrc5/MYPX8frc6r
         zIeA==
X-Forwarded-Encrypted: i=1; AL+hErGuW2KMhzDZfR3hfW1LaQHo1/YeyiwkN4DuOMZhgmbNYf2MSXZ6S5aPHO+VT5e5z67qwQCGhGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1PmwxyUf1ZCs8igY7MMWyd7Y72Z5jRzamZlA0g1EfAQ/rK6kn
	a3iySJUcPfoWVnxqMqRSxHIIyNl2EsYRjUPRmZT7cIzSfpXFxHWGDcwMoCdWbYSarMIlDpsokd/
	X2aRCdAt9S7h5LKaAd4JgaaZ2teboE7rHynDHm+1xaj2T9lw+PMPQ88YjQfE=
X-Gm-Gg: AZFdTZdKgxpRgobmzgEqVhV6EZq77DqzqWyMPYAYQI2OVMXqs+Vf1Adj++XLr3vapz+
	Be6IbX8+3dDGUD4ThIO+15jjcCzDywVHs5XvzlSD9FYnM2H9rZ49mYJokabJxDk2v/tXRziNg7K
	c55kCzADrt5NfF+jWXIX0eBzvorhYItL+6OxMBsiXBE+WMeBp1OKSaLTMprCULlzlxxdsAUrchY
	HSggl68faWuFDutGCqVuolkjD9horkjBJ6tjmXkl3ffaXHU2C+0B+w2cWp5g5NYl7GOMxfWCOlt
	a3Vo7/Ot/GoJIJAFmVL9hjajZKCU8i2lGPuu2pXea6p7S7pLGDHf2LUh0qQ1oJhNp+VU+zbkHDs
	imlcFhCEKgroQizneAcCoen+043jduYoZzOtEkXkfBjLNfVUaSCMsaBHP4QkIfOv4e9CpMEMi1j
	c=
X-Received: by 2002:a05:620a:c4b:b0:942:a42a:78a2 with SMTP id af79cd13be357-94f121edba7mr159335185a.31.1797495802411;
        Thu, 17 Dec 2026 00:23:22 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:942:a42a:78a2 with SMTP id af79cd13be357-94f121edba7mr159329585a.31.1797495801766;
        Thu, 17 Dec 2026 00:23:21 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm11652620f8f.38.2026.12.17.00.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:23:20 -0800 (PST)
Date: Thu, 17 Dec 2026 09:23:19 +0100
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: qca,qca808x: Add
 regulator properties
Message-ID: <ayOb9842BFjd3eIx@lore-desk>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-2-elder@riscstar.com>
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
	protocol="application/pgp-signature"; boundary="VVQxqOeFT3p/nTbH"
Content-Disposition: inline
In-Reply-To: <20261217001248.2558159-2-elder@riscstar.com>
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b239bfb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=dDdhFc70yUFm-WreQmQA:9 a=CjuIK1q_8ugA:10
 a=7MT71KSCGyBFVDzxNAkA:9 a=IoWCM6iH3mJn3m4BftBB:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX5ac45hCnKlYC
 LVIFa6hMHNmlb+TjJgoC0OhxnkPq2E3KqRY2y3qrRDIXdaqNYl+ki6tPONJePapRrzCErBrWOQ3
 vLCF2CHcuhEK2tSDvaoHuFocakFlqJg=
X-Proofpoint-ORIG-GUID: xylLA5FZjY-YNDiMbxS-YlpThuGI8TVV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX73h3A1ZVSWBB
 EHrSfHi7+kqN//qB1i/Nd9hpXFVdpnjjkbGkJ0HMIjgbKU+zSIhZQexByfVZsinJkaDT0VuyA1a
 wGLX1oDJDapr7eShsZP6GDJz54LOFfRnQzoZIpO68+yc3XjM8Fms/uuoWHBcgwoGs634tA8unH4
 lQqqnUQrecMuwQSNTF4n2CXV8waHBF0cEY2FDyhQ8uKiZd3rJJVIiqNrpThnjWEPdz7myaQDSHM
 GSzpQ+s+IHnE9HPNrxrO7G+18A65p6lYMs5EdQzLEthLnMMfcQA+JwApeZPvBvs2Ayh4OJ0x1Ec
 FNHU19ObSr8+sprD1XW+Xv347j+/HxgaFds8W0TbEsldFks+Nm2SXQw+AXBr4dGXzJfwbtbpOsD
 OsFFN7WRlfU78oqI3JxXycFwfoIWpIlRln9jwCAvlBc9Y1CxttgzBaXw2BUDPkvv65q7dk7JR86
 7LOu/y95JiFfse+YHhQ==
X-Proofpoint-GUID: xylLA5FZjY-YNDiMbxS-YlpThuGI8TVV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170033

--VVQxqOeFT3p/nTbH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Daniel Thompson <daniel@riscstar.com>
>=20
> QCA808x has four different power rails (although in many board designs
> the different rails share a regulator). Add each of these to the
> corresponding DT binding as optional supplies.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v3: - Added Krzysztof's Acked-by tag
>=20
>  .../devicetree/bindings/net/qca,qca808x.yaml     | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/qca,qca808x.yaml b/Doc=
umentation/devicetree/bindings/net/qca,qca808x.yaml
> index e2552655902a3..03daef1c7a4e6 100644
> --- a/Documentation/devicetree/bindings/net/qca,qca808x.yaml
> +++ b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
> @@ -17,6 +17,8 @@ description:
> =20
>    By default this special PIN is set to LED function.
> =20
> +  Additionally, up to four power supplies may be separately specified.
> +
>  allOf:
>    - $ref: ethernet-phy.yaml#
> =20
> @@ -25,6 +27,18 @@ properties:
>      enum:
>        - ethernet-phy-id004d.d101
> =20
> +  avdd18-supply:
> +    description: 1.8v analog power supply.
> +
> +  vdd-supply:
> +    description: 1.05v power supply.
> +
> +  vdd18-supply:
> +    description: 1.8v power supply.
> +
> +  vdd125-supply:
> +    description: (1.25v to 1.98v) LDO regulator power supply.
> +
>  unevaluatedProperties: false
> =20
>  examples:
> @@ -39,6 +53,8 @@ examples:
>              compatible =3D "ethernet-phy-id004d.d101";
>              reg =3D <0>;
> =20
> +            vdd18-supply =3D <&phy_vreg_1v8>;
> +
>              leds {
>                  #address-cells =3D <1>;
>                  #size-cells =3D <0>;
> --=20
> 2.53.0
>=20

--VVQxqOeFT3p/nTbH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayOb9wAKCRA6cBh0uS2t
rOYHAQCASpGvQ3crK+bKWFNtZXpby9Ve1W0iupXJ1Wy2SoGkWQEA2WKKP/fEA/w8
kHqqtH0pIklMhTNXgA8V1CqX8zA9eQ0=
=9xaB
-----END PGP SIGNATURE-----

--VVQxqOeFT3p/nTbH--
