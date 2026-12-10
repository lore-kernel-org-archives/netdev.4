Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900969;
	b=V/ra0nbcKHfUUMSuq3CreepmfzryQma3s7n6NwX3wTk6QVnl+KQr2xeAGXNB0OFWlY+U
	 cjY9rIWRr3jcvpBTFgOORfN3IrUm/iYM4gzjy7AU66aD+y/zTQ/nWECdGt/KWqp0txcaU
	 IO/P/AjjFPCe6zoicWxqQNwbkX9IwUpton20WPWjxk3UZ0MKUX0bl+Dfdq+TM3d1unscV
	 drLZVBbRaUCMqWDSx+a/plK+dsnxu/H1TqT6KNGRgUM5jWIedghS1vrSpH2RYs+Ez58cf
	 rs0T1Dh7izecG1qDYDDHCdawXKKam5C6SweegYQX5S/YYb8SzmOucPiO4P4gpIf/+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=;
	b=ERb6PqTgz+1YfVf6trMGIKibb5wZGietqt82FUHqu0/ZYdcEbITjIqTc9XdAMSqCUas4
	 /NPYMUkZksVcz0IAJd40lDRIRqBXwrIrLLV4G4M7J5VtNsCCwdPrU8kDw2Mq7yr4x4LVZ
	 Yys+GRE5ZVncw62Uxt/zJujAqVd2JgL52owwytNG1JXfeZCT8eMK6cSS4ubQAjYPljgTg
	 p1uZlxNzt39tDukBkW/y+0mWUQmCNKSHciW8BvzOgN3a3pvW2qEL6YcY8JmAVszw0UESr
	 QFvKiSaB9xbZDEjJcHibtdo4fDfjyyjV6sIDkf4xBRqAX3jF2+2DfGHRM3UlVmBGclw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vj+hlCud;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U57+JRXZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90573606A33F
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90573606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vj+hlCud;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U57+JRXZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJINM2667649
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:09:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4R9l1dTRz6ZCRNoWvIyd0Hsm
	GxUOwcAx7RXU1FC/oFA=; b=Vj+hlCudniIiJarPZaogobhR6scHr9VHgvzig5Ir
	Bs6UCbqz6Su391H9n2QkJpOiGHOyptGVenjuscyKGCutDm64NOL2Md5FLrhEZXwm
	K7AhLZhXPl01uZOd70AyR9V0NW1zHd0xGZ3btcK4u8JxwxsrCU4D+qS/Q4wESokd
	KCNcgzudZqJn91pF6BwantY/g50LEr0b7Mzx0PzccSPb24rfoQpwYJLuzBdESCtC
	GNVO5TI0DSdwN2NlIBIqsvIF4nox/b6/XnjTjjyVTRfoNzD9gjntTKliYqwOpZA4
	Km8+X9endBKdbPzmByo0IGwStPzT3ub7uRNtI1e4GJStCw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s05b4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:09:27 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so463774137.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900967; x=1797505767; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=;
        b=U57+JRXZtdENhjm7+aPl4nmaqnm/OLBzjHqMYerEM8Z2ualvrkUnjqD4QgAmW9wxlx
         a5rKnd398fJRAiHvwVvgL4Y1g+/Y5qi6b52JXQZyl5TD970n3VMNIZBmvLWZGyXbS68L
         56Qq0/NeMrYRC7oOlO5fxQaLeuDKVFl9lpphqo4ld0j8gTOJN9llHuPvp8Dn0CPI9dlY
         /70UuciM8WMxExEhyxnLNokZkDjSoZMMySJrGqN+pSeReQHkvp89O6sUWxSrIsnbYyr2
         93pLSC5u/JOnXRONGp36g5EEY4VPHZ/EYg/2LqLydQq4RukzEL68qhp5gwg2P++B+Z60
         BtbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900967; x=1797505767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=;
        b=Xh9XJf9Kpyr5E0NEKXDRS1OvhlRTZm+yXSwmfOur5W36nXV6QwkjILpvI394qSO1q1
         SXJTRX2SIQf3nTEmVT+btGyvXb8QUOR3Qt30pk1XlVVcbJ+sWGIqLwGEYZKor/FRzVyg
         2mjW1d9PZtj7d2bKre9nZo+s9Dj7h4/SqFq01FZYg7RRPXVlp3JEP8m6nAJu1BxRXhkX
         f04NzgS6BiReASKQKdUJHGe20tj5Syd+VqB4OTtoQnl/cv5v7gGzB12qRO3iGAhYqiEB
         uMMlFeVnE3NpWwWU+rHet30AsljkgeKZlwf5u3ZgCKL/fX385DV840wVRIS+2Y5KrAcg
         pp7A==
X-Forwarded-Encrypted: i=1; AL+hErEGskci1llVGWWBtqW7slMZBavmlCBC/6dUJKLaG0861NaUCanTDZ7ov/nRZypW8HG317oC6jA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsFciKr5nh7HHXF1HDyz1+TPVi/jB0HguqFgIyddtlue8q96kz
	QhqZ7hnoGNcAeSCibliESo8DDrD4LvsjQnenj0boUce2XtCTI+VhCWCMzF63to+Ud2K4AM7dVW8
	mOFEDBpK+LQ/DFi+WfVmEokWEmJW1AMv2tUCzCOhmj1NL+DnPjcX5yKlEVNA=
X-Gm-Gg: AZFdTZcu/1UOOsRU/KjI4z2DVywNhNXnAQZel1fT6S/0niNBCo5zWC8Gviz2qc2r/1z
	txwEOK3G2BIzK9JNVmJDhBOur8Hqh+oiTnSevsXv8UYZyrESO1iH7nXO5FE1zQ2/+PmLT+03IGL
	WCHcLrtjOermaFvksJXcaglqaudfeJuwjlf/LfzelSwOAiYznSeJPA0h+cQ8FR3Q4kJJNFtqv0+
	3wZauGGRfFrqJhNxnsVcLZPRfhoIx/aICjBfsBgEywAMYK34CFGK/Tqyw0hLenEELyDa+mLN/Xi
	mJEZw8Z82oKSWGs3ejRaHugTeNHQRh+o/LnMgujAQazkWfmU3gmuskL6NVvpV4l8IezQMZhIkOQ
	0NtOLgQZ70yl3VqNSgjEf4dy2C568D1EDSrS9ZjLDeGcDAzG05yAGivMi84MsyBI=
X-Received: by 2002:a05:6102:6890:b0:7db:451:6348 with SMTP id ada2fe7eead31-7db48e982f2mr2921955137.8.1796900966645;
        Thu, 10 Dec 2026 03:09:26 -0800 (PST)
X-Received: by 2002:a05:6102:6890:b0:7db:451:6348 with SMTP id ada2fe7eead31-7db48e982f2mr2921932137.8.1796900966064;
        Thu, 10 Dec 2026 03:09:26 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm13305555f8f.16.2026.12.10.03.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:09:25 -0800 (PST)
Date: Thu, 10 Dec 2026 12:09:24 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev-bot+sashiko@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
        rmk+kernel@armlinux.org.uk, jacob.e.keller@intel.com,
        netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axqIZGWH8rGgdMA1@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
 <179686467423.3148.4449783753922969804@kernel.org>
 <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="hFT+Nmr3awUViw3Y"
Content-Disposition: inline
In-Reply-To: <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX/fyepKc4H4yA
 53Feg8aVvTmj4C9kRWiBYLOsBKlrViWyUspcQl8wJKc6rNP8V6dWcRmHLRu27A1sa1R/rHzgEJo
 ml/ZhRd0MhJ9iaVFpwftJSqX8qeRRlgi+j5c/9JeTcvveS5VDDhx2M8OdAQNVN8coXLyMCKRdqZ
 akQwp7MUlfjJf8HGarV4NsIEcd7pv4ozFstS5gF2OV0F7ki/d6OfULEHvg/CjQsqj5QxdivW5Jw
 x4eVqzAcKkVyNdzK0KKbc6iI3GzHIes3X3TzlPefYB88b/SF7XWgqn19uLIdOuwhU0DW1uJuyRF
 SsifH39UaUy96fNnmsyE1zfaaZPC4s+4M+aNrLokoEZm9pyIdEUpELdkffnRZ//0TMUrFbC9OnE
 99myu3FYRbTKsNTW0FlffHTbWfUIjOUw1RYIh2mRK3kPpwGGAkCCZhcEo5Y3tV0PKESEJuDy1Hg
 F7vIYhe8PW6C049ql5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX7PBZsAZVJuFs
 dJ+9796JySxpiCTdwEY7/2Lc1nU9wTfL1rPqH1GULOqO9/bxc++JZ5Fv1MtlENhB/058VOqV49k
 gwWQJY6b0lEOw6IkYJl3NNaKo42ilL8=
X-Proofpoint-ORIG-GUID: euEq1CB3srhIuRM1lR7R8H1219Zb8zva
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a8867 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=mHaswUVHAAAA:8
 a=VwQbUJbxAAAA:8 a=HQhvVHQ0yU_2DQfHir0A:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=QEXdDO2ut3YA:10 a=EyZt6MSGPHtQkxrcgokA:9 a=ODZdjJIeia2B_SHc_B0f:22
 a=q17kjr3EgrvRIzgHRMOb:22
X-Proofpoint-GUID: euEq1CB3srhIuRM1lR7R8H1219Zb8zva
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

--hFT+Nmr3awUViw3Y
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, Maxime Chevallier wrote:
> Hi,
>=20
> On 12/10/26 02:04, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] Four stmmac ethtool self-tests now fail every time:
> >   stmmac_test_hfilt, stmmac_test_pfilt, stmmac_test_mcfilt and=E2=80=A6
>=20
> > [Severity: Medium]
> > Does this break the filter tests in stmmac_selftests.c?
>=20
> Yes it does :
>=20
> https://minimaxwell.github.io/stmmac-ci/days/2026-12-08/series.html#s-30e=
572aea5dc-stmmac-selftests
>=20
> But, that's not a reason to reject this work though. If there's any
> issue here, it's the selftests.
>=20
> [cl|s]ashiko says to use netif_rx_mode_sync() in the selftests, so far
> it doesn't seem to be a function used in drivers, but for selftests I'd
> say this could be acceptable ?
>=20
> Lorenzo, can you add a fix for the selftests in this series ?
>=20
> Maxime
>=20

ack, I will fix it in v2.

Regards,
Lorenzo

--hFT+Nmr3awUViw3Y
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxqIZAAKCRA6cBh0uS2t
rFF3AP9BTqj/MvKx/Tld/m1uUY8lxXsCWz+SMAx7o7zBiKOKwAD/RPhwt2uIgGf0
6bQ6Cp2GRoqkrTgzpUPivHb9of23FQE=
=DaoZ
-----END PGP SIGNATURE-----

--hFT+Nmr3awUViw3Y--
