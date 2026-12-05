Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492195;
	b=WNmPHjwzJxAj6Q4B8ZvbLDgXF6f9F25yl8DDBtPsm/yzwPgu7MEWO9QAHWFYxjB+5hm/
	 LRTMq7GyVZNxuxGgKFBJChHSkZ0sbu2GP1fJu9viQcNSn1yuBl7vThDCje4ZC6TjO2OvC
	 LgcjgE3SbaDKYvRTbtsuAqp5MBOL0ejQoeKIn/c1MzJAdCiZZQzJwOkJbAIS2TrHgh7HE
	 p6k9Dcw11JLnQmJ6opbJsofoszXPJ9GzcyeKNbbIeoh1KL7GyR832tUmuReZ1W6+rg/HY
	 5IdIRgysq+dPJw7xbSHJ/+hbow8j+7A5WSTl9pkqXaVRncFzuf+bJgs6pdnlJGcVPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LN6p2mZ3VMpWbzg3x5keWQaG4OMYwzhFP3e93wAydKI=;
	b=U2pbu1KRDwANXlVDUm1/K+uxPjKm4R2BQDIdspVfKGjuKN+G17vTrBE2a0jVg8oTB+Ym
	 sdI3fxl2158TIP1u9cEC78M3wsJW+i5iLX6qtxOc6lAM0MV+b/A/gbZjs/LkrHaTIz24c
	 evwN2Ayh2j/QguNDxyFY7R4SPcDPIouaGUzNCrIksbByu14JID7s4Wc/uaXzmb7eWXdQI
	 mxIMgzeOfc/2IMWeYj3kuCuBmPBxO/GAFdz82wUAu4FzyBT5RTgGdIcNCgl3gPR1ozVVB
	 G9HxRcLDEslEDD1v7hER0Akx4HtErduu1pd8G8KCefTHtp2n4jtmFuEl+BZHgVT/qSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MNEEBEmp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W0JUmpPc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E7C606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MNEEBEmp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W0JUmpPc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmmjI349967
	for <netdev@vger.kernel.org>; Sat, 5 Dec 2026 17:36:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LN6p2mZ3VMpWbzg3x5keWQaG
	4OMYwzhFP3e93wAydKI=; b=MNEEBEmpu2NIf1Demt3wZH0KI5wDIEhknpITIMBa
	hg8nlYs8YtMrm4iF7B8Lt8m1nYCEnmV9lJ292eNx91Fv7ImFANqVP/ciXVCU6/Ye
	MlQyogKe5kTjht/NhIXfc9OOvdppzsTqwwYDnRoHoahst8wTziUGUPLxbgi1a6kg
	FSCtO935VjZKlGnjGswlrTmGT0x58YjjG0YXKpMz3jwaKPbD5H5iOnYSIj6MmfjV
	VkbGOlxxpe04GXhimAE/jkxGMb8u8D7o0eyUe3rKhWpIvjKZ6pAPf5uD/rzL6qRV
	rVnHtEfUUd8AORF1ZP3dIsSWQRLlcWz+UZIABGO4SVTJkg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvshxs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 17:36:33 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e109028b4so1646310241.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796492192; x=1797096992; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LN6p2mZ3VMpWbzg3x5keWQaG4OMYwzhFP3e93wAydKI=;
        b=W0JUmpPcHAmv/yKuVyJKrKDkYyELHg6LX9XgEXN144aGThc69zFXxzhGCPwQkAepkE
         iwUH64w2jpzQb+QFKtQqSOG4JNSpqgvQmdZSE/EEW706QrLdaCKueaZPBfPwBiETf4DA
         by5kw/WKWx6gMf6MdO+PSW/09QdDg9wa8ukrymVa//lmEvYJCcyBXjSmnEzA7+K7xObG
         RmFwPj6KgScQPIgEt1B0vwb1B5wQpTMY3tRsR3nHRjc+FulOBSt7bGdWxm15iIeV73Gp
         ns+TpeZLV2SiKY0FWrSmuJQqG0NEb6xJ6laM/EZP6qBLiD4flUD84oq3jMPGhNb9OaDJ
         qQyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492192; x=1797096992;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LN6p2mZ3VMpWbzg3x5keWQaG4OMYwzhFP3e93wAydKI=;
        b=wVZpY4hCvuO8dviT4H5dkdpVlypF1HJA3ljk/ehHwrsUkcyCBfqijQi8ZrYH0gn4jm
         3368fghTHbCC9usNUm5HP1EtLh4OFgYoXSzXzbfBdS5lA+w/lWXix3/BpC5Vw1WIPGQG
         yIfNvWDWhAM7aoR7b/Vp1+1/mlquFvtbD130p2G8mqjfurhT4D+7HaeMnF0Zvtl2bCsQ
         9AU3RsYNJpSOYDjkvqoDsvGsTSZBIyT2dj42guBuNcFTE9Eyg7UwjJt6YF3cVHpU9QVY
         +YzgqxWkkOKtC8bUu2H5KOpVHUeC2fksvpaMbVscHz4AysHElQoc1666458f+aT08rvB
         Muvg==
X-Forwarded-Encrypted: i=1; AL+hErEUeKw0nfbhdaMc+xEth6ZWQvX1bAEclYM4dP7w4zz6m1f1e4QOGFP3BnjLKMPmL/0WkBucglU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMY9YoLDPALX38qqgPh3CaMX8K2+IG0qXqwIvmv9FMrlZYwxjk
	zMR9KiGFMkCjvDIrsl1oGYWy1G8p2TeHhbwvsBqiddZvJ3iVYqVBVFa5PNit8qk+ij3/kQhLHwr
	ZsSuL/tOgwCiZ/sVGkWJnEIpfDT7kKEtBNxwFHBI1cO0KPsn4iN/2ww8kEVY=
X-Gm-Gg: AZFdTZfSj7ShFHMcVScOahvlKRVKpZrKTxHQ44TIXwMLANZRuFOcQ0FuIgE5MVBuG7e
	kZYHDlnEfI6JUw43xO9E/sPLdYR03n8wsv1kDNx/p8Q4q0Vvtng5CcZ3d/NYIs4KC0mGpp7rqhk
	mo5Q3+69la+1qFTVBlG8cmULInGEF/ppzWNXpj8+1Ey6bSD3QDZCZ+dDJsVagUOZlUui9RMeNm6
	gPJaM1JvUS50orExx8UDElx/Rsm8Q5X+NbQ4r40meNTacSUEZmmhpxytvzLYY6TgbsxVjyZBJoc
	3p1E1+Ji66YMd4ZvtoI2vwzJ4A53/+ueR4l4i/laz6XIPiO67RU9+ZmblagpK/g5eBDrI4tRjKa
	KxnmxynuR9uUAmmi7OUZXKIa32SGKBn5NBe2d5N06X4DQQzO1ozdLw8LY6GaMSg==
X-Received: by 2002:a05:6102:2921:b0:7a5:391c:37ac with SMTP id ada2fe7eead31-7daec795f58mr4936078137.10.1796492192393;
        Sat, 05 Dec 2026 09:36:32 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7a5:391c:37ac with SMTP id ada2fe7eead31-7daec795f58mr4936063137.10.1796492191825;
        Sat, 05 Dec 2026 09:36:31 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm11652088f8f.40.2026.12.05.09.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:36:30 -0800 (PST)
Date: Sat, 5 Dec 2026 18:36:29 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Lai Peter Jun Ann <jun.ann.lai@intel.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: do not toggle RX VLAN offload while
 running
Message-ID: <axRLnaG7bttJPhoL@lore-desk>
References: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
 <179649197135.3305.11939436772334098751@kernel.org>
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
	protocol="application/pgp-signature"; boundary="rT3y3uqUJsjlmnJl"
Content-Disposition: inline
In-Reply-To: <179649197135.3305.11939436772334098751@kernel.org>
X-Proofpoint-GUID: AMX7ZfAfONwUwX3CAmfoBinAxw2ADkyo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX+A1kY5WkvOz6
 x/ele7SWe3uYPrQ3QV4WFvpQYlf8V19oD6mB4fodPqtfkoQ4hmb0LY2IF9Yn+wW6ZDKJblQxQYv
 fZVos9IMmnf0Mwnw2gQkIiV4IZlgN96pTVwg/Kh9hYassvkFfdjq/DJx8EM16Z5TkUGccXMo7/L
 PXDhZDNbSKT6QI5jFxSCQKSMXhVdXOoxjphjK3chwULlBe6jcPMOqHnmOxCwwcY/G6CGNM/jm6T
 xHxlH/R2/FRX7pal0pAjJDurjZ6d1nrSc8B1X2QRT8cxfiq0KPM2RGAzbm5RNSb++NFxS8pB2sw
 UjL5dtLw417xjKrLASkZJVHa/vAvMRcDlLUXgVzlVJQtvVjjubJriaxbpiPmccTx7qzCDtUQu8I
 QDUgdVZCRp51akVEp4pD/sfrVJtILyLgL6sWugVaD9lEUBDGVdRH1cR9fxhpSeMj3yFZcUad2dI
 U8aw8opD85FZAAGhOOA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b144ba1 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=DawnFhhPAsYLNWhNuoQA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: AMX7ZfAfONwUwX3CAmfoBinAxw2ADkyo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfXw0Gk3ulfCyTt
 CJa27mzPjLCTRq+VWORD2RT6pK8ZEAp00x0E/hVly7dfkuru0hoW8ApbUb2WQ0RQzj43EtZk8gs
 BMBAzhF9rE36obuftB60yYYtbGXwusI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050070

--rT3y3uqUJsjlmnJl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

The issue has been reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a real issue reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the fix on a Qualcomm rb3-gen2 board

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--rT3y3uqUJsjlmnJl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxRLnQAKCRA6cBh0uS2t
rK/OAQD9+uhtefbvnkr1XaQZfe6/u3cJ/HmgMyenEIpR9fVdKQD9HQeJiNPfFi14
uRx0SrL9QGsMvi4Vk2CfCk+PzkaX3A8=
=faQJ
-----END PGP SIGNATURE-----

--rT3y3uqUJsjlmnJl--
