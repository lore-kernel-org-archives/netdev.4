Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619561;
	b=TKz83IAzoVRmMA6kmnPLbjajnP+OTOodH+paj3TgbHyWlmOFENDoZLCjU63q9X4hkQBc
	 BIi0/SlrthZBTnt98mhQrR2iGM/MBf0LfXweL6w/pSvpKpEwJwu8OKLP836/O4hpRfDX3
	 N7h8Z9H1y1VhjmO/5QhJQkCXjlD8L1qEB3DW80UfqDiESDx+o6KRDSFRxQ7BCGxsHHckc
	 A3ak/AQWswnPabsxWIoUzoy447cbhi/mrJTgjomFymnkIRSMpLMNjVi5w59Y3J+31wFOy
	 OMwb0OLt8oX9k5l+4ckaxUdLp/Tfj6vV9XI8h8szDhhaoKCt57mh078RBR7HMXlXf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l6CCuEFU6SY6tj14W48uNjPb547Hh2AnUKiE90BYTC8=;
	b=0CHTs7DRkm9tU4LjCkeY+L90ry8xrB2NyCliygkFLLG+EeecJsU/C9X+t4i0FkC6E/K/
	 nyOZmOfgb7lv6rmvwnLDRNgI9TqF5Wrb9LWfxFOkLNBpgNDqWAFtf22j3N+eYrS4TKqsZ
	 7CM9DBQJUgex/EtVRl5YF0Kphoaad6Rcaq30FmlKEPCoeLP2nWnk/AsjIcgZcX05I6T/Q
	 JklDvHtshYxGIEzpUPYTjyA8teCmAdH4sVhsLVQXTI+Yff18+lDgQeqxyLMEk7tHsjh11
	 jV1mh9/jfhEJIPyASj726YAvfCeC7iyTe/nzC95+2UkjF9JbTrw1YiZuRC8ae+3heXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oi8LMpWW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wg2nh+xU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDDF606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDDF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oi8LMpWW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wg2nh+xU
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6amt32543915
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=l6CCuEFU6SY6tj14W48uNjPb
	547Hh2AnUKiE90BYTC8=; b=Oi8LMpWWdw1AI/6DLSJRdbLjcxzJvzw8c2nrd6qQ
	m8mPwlr32S53VRD2cQ/iQavEUHXfVmdgCouX0hESpsSdPhXLRIK/sJG2cm7bB/ck
	snL9V0MzbifNs09v0Ffiboid/nfTVtekAkuVDGTW+ceOMbrbgKqLxAT40UNVY15M
	61WibKnj8YsGJIU5xX3ZBAQBa35fCnIls0nz4+ySn+HcPCOnV8//y4I6KJY1dVOf
	b2Qngv/lYuizH4+3seRCEkN3vzhSQr5KCFJiaYuP/a8AtKeEFDHvI4J90NYodAkA
	rVlkhLP6ASlSqOT2w/UZeqfoQbe2apvT8gfpDIqnDyJX8A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xavk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:32:39 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9264e1e1959so105278866d6.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798619558; x=1799224358; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l6CCuEFU6SY6tj14W48uNjPb547Hh2AnUKiE90BYTC8=;
        b=Wg2nh+xUaXqGgrkMAgRYXMEo6eOESMbCyZxvLoybrvw281xm3qt76TiYRHCNceAInl
         UuwmsnAUrh/6okllzhKspFKBECl33mHguoqmKUlKvyVQ1+WSgdw75/6KNrVJANwDs6yP
         G1ZLHmCeqmib4uJUaTkvci53WKhCoxcpwK3FyuBRNXscyYZJxwtwxrq7ANuUH5tdR95W
         6jVl6AzasI8RreF77wXUoX6cWCuERjp4a7trmWl4EzjRp8/OsfgOgMmE+CuYV8gtFT5k
         HuqMcPctbFTvHMzh4e94DzkXULCCOCvTMvpUuV9aXXiZYvIazskdwEqllgK4alQSgzj1
         IBqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619558; x=1799224358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l6CCuEFU6SY6tj14W48uNjPb547Hh2AnUKiE90BYTC8=;
        b=ea6vGn3U+EQIaBChqw5L8VVwk8Wpv0YwDh7jo1JO+sKb3/hl8wMqnympDQlbA4CgiQ
         6VO6ve6lJAoNs5zu7/6vk51OsQvaoZc9Tmy+lHjvFHr9u1s6pOQ3z/4F4kb1OQPDbRFM
         mSDpIP2dvKhRkosmSFWbCgc5d8kJkzuS9T4/FnXQr3E9VNNF/oZheWWK8aaMp+jtbJez
         aZYia420+KuhsF46iQwGCETdQQ9mf4ZwPOZAkXPa9sFP9zF/wMI0gCYXUlP50Q6UiRm9
         he6ybWj3UqrNJau++orXFdB29LgK5hyD90UViydcCZESoGdavMTcaIy00XlKjEyXQd/L
         qq0g==
X-Forwarded-Encrypted: i=1; AL+hErETbRZ6a26j5Kpxyrq8sRiJnEb/0Xz9ZGSH/AfZJqYv/q9mAX7Dx8VnBEDJh+auXrIiasOdNvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy4dIf+XzaJ0VmvYqbva1fAPiCrvz7AbjE7HSwed4Qdi7NKnGm
	v89/vjaa8WsoiqE11OZJNGx72ZGM4ZYWS+V2a70F6wTTzt3/PUD2d6NSQGxay1bP90ZvUB4lT1c
	buqSD0iQ4LVpKWDO5vqP685SCmiNvgiXlwxTJCZjbtuZer0163w7dMxgggcY=
X-Gm-Gg: AZFdTZe1uwWVfrSw4m3HYi1c7JbaChCwaglecSoQBJrAxL7D1ZLcFbu5HSNMYyEMUsH
	CCpo1N5cgUQlQmj1E1UQbXaMZ29Xtlz7r2e0AKplCX2Bq53dbOxlJcRISO9H8siMG1f8pl0WkgL
	8OHvgO/R6frRGz34EUyU6vHoQGZbb0BSo/ERNfMaG3teRs7bJ/xW6rqGMEJmVuRD6uJnLfXX9+y
	CVqTVCeq45Q2LHnyCEjCNUebLJ54ab15PuaQ/6/XNIvmUiVTlpcwEmTSawQNoQzR+PkANKMKOWc
	/ulSuN4/l/E+Fd9PKK+ktmGNzCv8w7AOKNwdvJZIsKSYuyg/ShdOgc6bXxjEEJeWzT+GNw8vk6x
	3y4nW0ZFJUkYHFmbQexBlBmsjCXriucaVBSQ5PyWSDfjKy/2OeH+qReLULWgtxwz+OG4tdg==
X-Received: by 2002:a05:620a:1714:b0:94e:54ca:277d with SMTP id af79cd13be357-9562a6c5babmr4832483585a.16.1798619558354;
        Wed, 30 Dec 2026 00:32:38 -0800 (PST)
X-Received: by 2002:a05:620a:1714:b0:94e:54ca:277d with SMTP id af79cd13be357-9562a6c5babmr4832480785a.16.1798619557774;
        Wed, 30 Dec 2026 00:32:37 -0800 (PST)
Received: from localhost ([5.30.7.13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm616605275e9.5.2026.12.30.00.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:32:36 -0800 (PST)
Date: Wed, 30 Dec 2026 09:32:34 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev-bot+sinfo@kernel.org,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Peilin He <he.peilin@zte.com.cn>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit
 for DWXLGMAC
Message-ID: <azTBohUM852MukEL@lore-qca>
References: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
 <179803234069.3287.10655544732108432756@kernel.org>
 <ayvuBsN6YQJSIVke@lore-desk>
 <20261229175333.67734c21@kernel.org>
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
	protocol="application/pgp-signature"; boundary="KO9OkB25FEKMqUNr"
Content-Disposition: inline
In-Reply-To: <20261229175333.67734c21@kernel.org>
X-Proofpoint-GUID: TW_5DzpyldB03AugLQreXLvdkFPZzuHF
X-Proofpoint-ORIG-GUID: TW_5DzpyldB03AugLQreXLvdkFPZzuHF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX0p1PjeRdBJPE
 OWqd4djfezCr7cFcCbz3Ee35DSOeE2RKwgBuNoSJZ04aD6OtQC/rJriVmH0t6RqYRqAkfgrgZW3
 DTlMZMW+apK9/rO58XHmy7pDA9b9yi3Dj5XCosxYyD6db9ZBEdxf9VWKnulInQOJkqYqlcVohg/
 m2eUOTk4X6a1/KQZfpQ+1Aw42GG4/CSo6RlMvEYZur4d2CyJuFjQWbYSPXtzdulMjMhg4uWNkPb
 XqqSQR3H/Ub1pKWdyoDviRMJcT4XDqL/ATEsAlqduRMm28qd5HCv6cGBkx5AvglPa8ttzpy0z/7
 fVnfIc+m6F4RI1I5wbzkuObIhqyfsYH9ybc+S+TJ0aHAAdfmEJNSI6pkQtTCS+W4CEXTa7R6WqA
 gwFLBDaKO/UjVQ/cwhovqxm7OC+hr1Fao7RpT7U015wq8AYwwHarFF1+hidxliIMnxd6e+Eashb
 9CZEbKpY/mGrARwjGyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX2ye0kbilUwmB
 VF8C04pPA245UrMwy/tlAUdPLktc8HLtv+KdM3iHJ/NCxsxgxEyHFUaBphMxs+/36figC5YAKlz
 kkz1YC19n6ufzRz+P8XT+VAh7MsN1RI=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b34c1a7 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=V7fhSTsUpYQqxhHPvmxt+Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=ZSqIyXEH5g7ALDuOx8sA:9 a=CjuIK1q_8ugA:10 a=Iol8fLeiY0a50Mz2J9oA:9
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300031

--KO9OkB25FEKMqUNr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 29, Jakub Kicinski wrote:
> On Wed, 23 Dec 2026 16:51:34 +0100 Lorenzo Bianconi wrote:
> > > This is an automated message. This series looks like a fix, but its
> > > commit messages seem to be missing some information:
> > >=20
> > >  - How the issue was discovered, e.g. hit in production, hit during
> > >    development, syzbot report, manual code inspection, LLM or static
> > >    analysis tool scan. =20
> >=20
> > The issue has been reported by sashiko in
> > https://lore.kernel.org/netdev/179772814015.3147.13873630655765076704@k=
ernel.org/
> >=20
> > >=20
> > >  - Whether the issue was actually triggered, or is only theoretical
> > >    (e.g. found by LLM and not proven at runtime). If it was triggered
> > >    please include the symptoms, like the stack trace or kernel messag=
es. =20
> >=20
> > This is a theoretical problem, I have not been able to reproduce it sin=
ce I do
> > not have the specific hw.
> >=20
> > >=20
> > >  - What hardware the change was tested on. For driver fixes please
> > >    mention the device (and if relevant firmware version) used for
> > >    testing, or say that the change was not tested on real hardware. =
=20
> >=20
> > I tested the patch on a Qualcomm rb3-gen2 board.
>=20
> Could you PLEASE start adding this information to the commit messages.

ack, sure. I will do next time.

Regards,
Lorenzo

--KO9OkB25FEKMqUNr
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCazTBogAKCRA6cBh0uS2t
rBQ+AQCmcBjrS6VV3Xz2X+xPanpDfUTRFvKVX2wY1rD1QrgMrAD9HcSQL5SWbbwO
V6Ee8cETBXv1buhQlsYOrn2Ie8BQ2wc=
=8yMK
-----END PGP SIGNATURE-----

--KO9OkB25FEKMqUNr--
