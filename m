Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527182;
	b=RIdksgcNujlREm4gvjDVCOEZaeGtpVllp5zLzQk0XK1WFX3M+7bfPvP9jBYPufBSqBF1
	 KTqvpZdUPVFniAF3SCFUIpYmQ2vfNAWNLHHqgeoudOjilWWKXbwmr1ZbzJa+f1ctAa2ed
	 BQcCSK/4dt+T0YWZeuHdYPi/BpbvqASHEy8fUtOdhPhO5g8MEYGaOTeWPI/qYKgBj78MZ
	 mDAPXQZ2SICVwwO7+8AJqTRau0Tl79+9Sglf9aGrJOVHELRxOvtr8oDk7kXFDRWCkfnIh
	 T5IMxblW1HcJ8d6HkGaflOIhoSXCqTh4gFey1Nt4/pxYLRgX0ygiIKrDBiWH45tfhNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wMWZUwN5KSabE2Wj2TtbWtaq4xNHuu2XdCFOSu0j9TA=;
	b=rw7BhRLFVCEgeZ/SO/riYcquODG7wlFTbDX0dPpPHt43ryhv34R2D7WE/jYRpzzdbyRZ
	 6BX+C4PMOgrMFD0/33HtqODKZqJDd7ofZWkOYsoxfp1Ua/im7WChycJUs9c5P8QuZqpXx
	 94kFd18P3jKvPlGqTpUHZ+SHxdcYKrThH5iVykHFaLa7AD/niUTGkLIo+h7PVJuCJFx6C
	 tlRhZJmQIpDqdSXp9MWrV3hQew7TQpHbh0mV4ZFrCKhIWJa/9zEXuT+UtZ9quqLBAv0wN
	 MQ9EpsSE3gUGuIdOOSntN6SXBrhuQO3Y0hWSqiJAmlIXDJHyAwhnv+VL2+h/lhkqt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bsD+Zilb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GN3Ij+bc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61059606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61059606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bsD+Zilb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GN3Ij+bc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcdEs4027849
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:06:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wMWZUwN5KSabE2Wj2TtbWtaq
	4xNHuu2XdCFOSu0j9TA=; b=bsD+ZilbNoGInsd4spTXGh1dgovK2Y+vzMmyt1j8
	xudy7iA/G4IFddqJPkXPOKYLA1oxVsqOZ3xQ35+7qOsEH93Ed5ZEEbuUSEelmbWN
	TKmFdDCuQ4wkG52RdwYESBroBSzGioDTS3FyawCGt+aJc/M2nqpzxC5qJ1S2R0Rq
	T8IdHse12x0wR+UyjjpWyn8Ev+K0NTOzexNODnK+XK7kyEafE+ZlvPFvwzWuWp1a
	H1h8yXqngbYP35YMSEJsDrkm+8aAw2NVVVmW1UUUX39/YlklBIrXS8kB6fm5z28b
	OkUpCVK58tv9K4Sce61k84QPdu6osOFN2MLVIwnWVEnuCg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgk71j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:06:20 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso126822241.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527180; x=1798131980; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wMWZUwN5KSabE2Wj2TtbWtaq4xNHuu2XdCFOSu0j9TA=;
        b=GN3Ij+bcfXiFZ9h9Pln4J6GFBgDhMQCDKJpzKbAeXwmc+LbDjTFJnrexv6eoegotay
         vsYRaxkLL++UmyiA3x3IE4sVepzypbO2CT+IMe4J7p5TCCJPG6U/dxUfZfRhRMGqkhZu
         JWbIsHCVQm6REi+xRXXbsVEsO91PvbTxsh/liAjrj4SBprvnSnSMlPtmkLer2AwH6p5E
         mf7VFR669BCLGcJ4XnZyq3wQkMKKisHKYKfyphwgAISowDdBS7CxhVm3Sfb12mdWSHL4
         72i2Wn3TPj+4rQW7cSIdV6qx0XjNLszFYLodmlXOlQvMQ7m2CX1S0mU6alju6PPVroc+
         SC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527180; x=1798131980;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMWZUwN5KSabE2Wj2TtbWtaq4xNHuu2XdCFOSu0j9TA=;
        b=ZnFcvxYkRmOkXdDYAgxyK2Bx8xgWi0j0RAY2mz52roB3UTYvtvAHxheK7zy8DZXt7D
         ptkNuUpXW2/TkQ6MASR1NVY54fKOdzOwVEMDXBBT0GOSmqajuDKhChQXRfllLZunwdP1
         QAsk+DVi6zS+SzlvpxXJWXiaOY+0858m8Z4P32DvA/qETUWQ3e+lxX5KKan5zYBoQfMq
         GelxwDLYuu3y5C/gOt8coQPZ4JuhakOhavj5Hk0+CziHh3sdakZYjRf2/EUdK4+6Lp/9
         aa7ZbXKrq/R6BP0z8wUuV3YdlPZ6z9QAJC6njQdsUUvIxS8h7I5bMiTbIN/HtjOOqmQk
         kgpg==
X-Forwarded-Encrypted: i=1; AL+hErFwaZlPzXbdzGQSrLshdftkNBlRhM2DRNWhPrErvUAH32MSUMRsqvFuljHE9BV51BUggwcuEp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIwi+scVJQQ3dWBmek++RlxNH4tWnhc6NNBs7Q9hb6xx0iGNh0
	AakNBEyaP21etFITqbLt00uacE1n6Gr1Jn2Rax9qdv1pdm0C1Y9TbjLZ3waDKmHT+YkmSpx/545
	Vks2Na17RU8K5xjDPQeUK6IX+plBd60Lj6p2gxoBwFLEyPn0VvoCqYHPg8wE=
X-Gm-Gg: AZFdTZc80uEGwg2pb7wLw4xC8htapvYFcz/7utrkQhp8lEPOX+BoEXU4ivJ96nt7mYN
	bcS+FPWm5lajKN4U1S2d13V491dprhS3SB6EQognhKpwOhYox2ZhWvjwZs0NzDP4Xywxd+njKzJ
	FQ6pVRLjeqxWse4YnvXUjXAgENOw0bFDXI0U/qbV1xnYPYYQP60yA6KEAgF7oKtQve1GegwJDma
	Ukwe3OKZQPfiying0zqKI727zKDKaTBevUrP0zUg2bNuBsYBiPSAvhdIEPOSVBu5nw6AfCzM9FP
	M5UmY4b1z7mCCpL/am5uHKQlFy+JpTy0KJJYda8RbHXJ8Q9rGZhBa4OVQpAz3eBovN5iBV8PCi7
	dlUBv4MwfV/VWWSyFIT5t4Zwg3hM6k2j1q4k5T2CM6lI99Yrl0A3ADJvBmQfdJWZER8gSKDmjso
	M=
X-Received: by 2002:a05:6122:1c84:b0:5f0:3c86:b786 with SMTP id 71dfb90a1353d-5f1bfbad099mr1312521e0c.20.1797527179936;
        Thu, 17 Dec 2026 09:06:19 -0800 (PST)
X-Received: by 2002:a05:6122:1c84:b0:5f0:3c86:b786 with SMTP id 71dfb90a1353d-5f1bfbad099mr1312432e0c.20.1797527179226;
        Thu, 17 Dec 2026 09:06:19 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm13952914f8f.30.2026.12.17.09.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:18 -0800 (PST)
Date: Thu, 17 Dec 2026 18:06:17 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: James Clark <jjc@jclark.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Furong Xu <0x1207@gmail.com>, Serge Semin <fancer.lancer@gmail.com>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net v2 2/2] net: stmmac: xgmac: fix disabling flexible
 PPS outputs 1-3 before core 3.20
Message-ID: <ayQWiUW7je1ig_j6@lore-qca>
References: <20261217120421.1533890-1-jjc@jclark.com>
 <20261217120421.1533890-3-jjc@jclark.com>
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
	protocol="application/pgp-signature"; boundary="LgUXQ6kSrin/sNC6"
Content-Disposition: inline
In-Reply-To: <20261217120421.1533890-3-jjc@jclark.com>
X-Proofpoint-GUID: _L2pw_GzfMZGgRGC0oU3iRySSroXLSv9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXwV6YhZH9ReuP
 Ld3f0Hetw7nT0kIdrkMNQHapveIAwyO0aSopdl6O+m7QlKzcHbXanwoXk3JizUYD5TauVBewdQB
 7G8ZEG8lO+yvZFXtKXky4z/45EhlLk38VB3KK2EtkdfZhqYrhDdNFBx9l3MaKcQptLzhWPsAH9l
 8EhoNKm8MD3rEFoZJjsONNzfTpbbm622K4wdUtzBZCQS1P4LBCx1TsRjEwP7WAilZhqHstBgzMp
 V+T/As/sF7bCN6CFTu6/jrhsvaXWqxOSOc8mu1LB11QoDNlVkxlnFyJA0ySU/HM2s4S1SRf+UDZ
 gKpo2Y5dAFN6TMrCDmgISQtVf3Js7YBpS9V4MKMd4/SeDllUfQvSpFe8wgD6CJTFCkDmuHBCJuT
 YHpZJpuvZS3cxzbk1aAPz8Ht0aS5CBXO9LAXrj+I+6RTHmJJtRPdjRPxHHO9jikNQZ1MnbNhuaI
 6Px3bLp3BGzjHLC8wtg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXzGFJFbpcZ4J7
 Z2IGhf0C18EaVliDBAL3x6F6k5H4aELOQzyrGJYo7iHUEeT4sFG4W45MAeU0SErg0lG2xEu4f33
 387tegI8BwTnWWvzhs+nzi6TyDJvNlE=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b24168c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=idZxcIp9AAAA:8
 a=EUspDBNiAAAA:8 a=G9iHWPJaKgzlnZ1UemQA:9 a=CjuIK1q_8ugA:10
 a=XV03nZDeEsHoC14SaxwA:9 a=o1xkdb1NAhiiM49bd1HK:22 a=NzLqzEvlDKEySyxblcRP:22
X-Proofpoint-ORIG-GUID: _L2pw_GzfMZGgRGC0oU3iRySSroXLSv9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068

--LgUXQ6kSrin/sNC6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> On XGMAC cores before 3.20, disabling PPS outputs 1-3 with
> PTP_PEROUT_REQUEST after a MAC reset returns success, but the output
> keeps generating 1 PPS. This was found in the netdev Sashiko review of
> the enable-path fix and reproduced on a Terasic DE25-Nano (Agilex 5,
> XGMAC core 3.10), where PPS output 1 is the periodic output on JP1
> pin 6.
>=20
> In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
> outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
> While PPSEN0 is clear, every output carries the fixed mode signal set
> by PPSCTRL0 (1 PPS after reset). PPSEN0 remains clear after a MAC reset
> until an output is started. Since commit 95eaf3cd0a90 ("net: stmmac:
> dwxgmac: Add Flexible PPS support"), the disable path has written the
> stop command without setting PPSEN0 for outputs 1-3, so those outputs
> stay in fixed mode.
>=20
> Run the PPSEN0 check before the disable branch. On XGMAC cores before
> 3.20, disabling outputs 1-3 while PPSEN0 is clear then clears output
> 0's field and sets PPSEN0, stopping the fixed 1 PPS on all outputs.
>=20
> Tested on the DE25-Nano: disabling output 1 after a MAC reset now stops
> the 1 PPS instead of leaving it running.
>=20
> Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> Changes in v2:
> - New patch, fixing the disable path for outputs 1-3 (Sashiko)
>=20
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 49c9cd44aaab..828abe001680 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1170,16 +1170,6 @@ static int __dwxgmac2_flex_pps_config(void __iomem=
 *ioaddr, int index,
> =20
>  	val &=3D ~XGMAC_PPSx_MASK(index);
> =20
> -	if (!enable) {
> -		val |=3D XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> -		val |=3D XGMAC_PPSENx(index);
> -		writel(val, ioaddr + XGMAC_PPS_CONTROL);
> -		return 0;
> -	}
> -
> -	val |=3D XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
> -	val |=3D XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
> -
>  	/* XGMAC Core has 4 PPS outputs at most.
>  	 *
>  	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
> @@ -1199,6 +1189,15 @@ static int __dwxgmac2_flex_pps_config(void __iomem=
 *ioaddr, int index,
>  		val |=3D XGMAC_PPSENx(0);
>  	}
> =20
> +	if (!enable) {
> +		val |=3D XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> +		writel(val, ioaddr + XGMAC_PPS_CONTROL);
> +		return 0;
> +	}
> +
> +	val |=3D XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
> +	val |=3D XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
> +
>  	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
> =20
>  	if (!(systime_flags & PTP_TCR_TSCTRLSSR))
> @@ -1237,7 +1236,7 @@ static int dwxgmac2_flex_pps_config(struct stmmac_p=
riv *priv,
>  }
> =20
>  /* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so l=
eave
> - * it unchanged when starting outputs 1-3.
> + * it unchanged when starting or stopping outputs 1-3.
>   */
>  static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, int index,
> --=20
> 2.56.1
>=20

--LgUXQ6kSrin/sNC6
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQWiQAKCRA6cBh0uS2t
rAtMAQCv8lXA8211//I4H87QCuz8XZ3Do6fMHvpvmYGhy1RATQD/UxEPnAfzqaHt
8EQzFFc+a7DLJgdkadtnqRoiuFQ3Zw0=
=odmG
-----END PGP SIGNATURE-----

--LgUXQ6kSrin/sNC6--
