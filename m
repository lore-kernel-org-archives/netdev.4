Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041098;
	b=hXlL8g4rNtoqwoZOXffPEM3ni1+bMlsUHyYWPIlheHbnTCQcERz5alFHY2C0cOjhQGur
	 Mxwiv8/TdXlXzit8Ola8ieYEYtQi+BfvdNjE0ELO2B8S7wd2nYfXzMuz4Cxg+VEZXwe4m
	 mhOIAuuDw7SG9O++ZiSmjVsDcRlwQiPV277lXotwMjS3h9Vokvt2p8UA8milqETHfmtOv
	 s0lYUQi/vO/5QjI/KSEQTlxD7/zA31DZGDaBgODezcWt2wK/VjYrECHCTv5Qeu1UIG1Yb
	 ngQnnkNBRzsTsV4dJlfDAhKoRL12T4yk5I7BBnTRLPGeGaeAz672sVIHmZQAADeZkbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DQcnV5RLwOzMt2AG4FZt0/8A6EJdQ4yJ/UIcrRX0KcE=;
	b=Bd55Uo7qPmBaYqQ0H5ndDvx+e7//OxsVgJyhtOVRcsaPJTDwcKxarHKGMp18gwM7lrlX
	 bk4VE7ZcrGz3zdsdHzglrUwY3TvFjI017b5wU6czltXSPcRzTieIl+Y2BUqzKhEBBymPc
	 4jNcOC9bHe9N3cNdBlzqoGXmY4eWrl9ySzjJx+d7dMMpFCJ37gRLki2AlMTNaQW6ItFBH
	 sofrhL0SQ0SwbQFJ351GGRpCku+vvoiu8gqND5FYyNRzM2j/sgML93V3IaCI7CJVXIs2v
	 VNYu8OIDf9bcCO61IAJNT60EMade4zqBNioUBspg8j6nOB89uVVcAWwgGEAqb+DjD9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G41sezOE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KqPXHAjM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693DD606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G41sezOE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KqPXHAjM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpbMn2701341
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:51:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=DQcnV5RLwOzMt2AG4FZt0/8A
	6EJdQ4yJ/UIcrRX0KcE=; b=G41sezOEdCFXSTxZSSIKRhngyl00rr1Q2kV0kNkw
	qWsNyvf2QjQHICIdK4xStMsag6LewpnsT5r6NY3FG5Srzda9Jf6Wd5gge9n9qP6h
	q7Y78SAjxBVYD5CAZZGEYjfiDDqw4B766sNJdWJepJd4n6EI7msSdLDlL06npfVs
	y9+SXky8Zol/5HyDkDCQ8K/La96vEU15FWeVkz367vMWzm3sm3fvhTG+WnV5E5pp
	vLnLXpdfmOpG3x7Ewygq6AP1sO8230zVBUDdwUul7InjPzUhh1qMnr5SYAiad4EK
	Eas+kzlh8g/GCIdFqgwR90gACzuhl75Vd8iNkn/4Emlbmg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax99ke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:51:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9545d18b186so522051485a.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798041096; x=1798645896; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DQcnV5RLwOzMt2AG4FZt0/8A6EJdQ4yJ/UIcrRX0KcE=;
        b=KqPXHAjMB3no2q+ccpjJAB0rCbv7NR07JzHSFhVCi5rNhRYVtzhyWqg11g/zY0OpGp
         8IpJSgVy1vdd/Tj5LkjnID3GMENDY5SBXmX1zGBKzEKKV6iIVqung+qSj+w3CM3yHmOK
         LLP4ufz7yBYNGQE/nmBzekPgixz185aSsF85esA8fYvSlJEdtjc2TB0vYfjZCYdZPvCx
         JIMB3Annarfcq85e3ASqn7wzgTI7RPNp/t09r6G0/tzZCi1x2TbzdMf5COIjm98ANoRe
         /Xw4bkdl99VZ26avkEznDHSTvfxfd7vK6kx0U/Pk12CpoA2eNABy+wii2kOciEkMkG1y
         aF5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041096; x=1798645896;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQcnV5RLwOzMt2AG4FZt0/8A6EJdQ4yJ/UIcrRX0KcE=;
        b=JZoa+6VZy8XLHoAKDaFOncxtYyXbxJY4GSG8czPFUJbyFuLw5CajQzT5oL7c41fBmB
         Fa5gD4hKCLZjXhnDJfaAKtYVaVjWwwanJqn4FiLhZKHmIMxnFttBK246vceC+KY4tiL+
         ro5Hs4Yh/SBhMltC73mraRE9BMRFEiobP9GzKcM2dMTifvZGxInA4M2ROaAEBhjNttJF
         57ayeKWPrgPuqM2tVoDKh/R2vbiEO1yo7S4kWgjvUu+4tX+kVNOpc2JHGFymJSYIwOdD
         VqJqS+5vwthuxt1IVv4HMR0pPxdybh4vg/BiLBfPQViaseXSP7EzzXP4RzcaZb0lBw50
         Dw0Q==
X-Forwarded-Encrypted: i=1; AL+hErHJhsTItbGI2WehRVi8fvemxSBWPV/tc6l5Cw1mdIRlW6y5p43R0uV/Fo/TKjmh/FymuuEJWCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2DhpfUbTe/3g8v2OF/CPjUKH9SAguA9SLSlw2KSF770QJNJCq
	jVWhi9wbi7+9Xkt2uZ+SgPdkz3AWz00NTF40XsCZBVVZhjudtzfbqxCRMhsDPV/B2S3QUZi0+WL
	5MNsmqW8Q2VjYkBx46iEm0WKeL6E5VgzIYIO0N5Xkh2tdLd9TXGypx9ABIjY=
X-Gm-Gg: AZFdTZf7tSYedVnmW/M5+5P96tOkVb7X6LwD0RFlcDWtMeWVr+OIEGrnOT4bow40X6n
	WKstXRnn8V8LZ3IPglsT7N1ZpjvQoXofG7QExBCvHDXeUOBDjcSGDye4WO2u6cKO5zAs6LNRcWd
	pFAr7GaGmFCW8GgpySlR8NKPvekQsYTs2R4IXwYLPqQdI5siIvFrT6EMbb0N4MAwC5s1J+h1GVA
	xDVv3ksbU7fJcxrAP+LvBl01xNI77sZZRKZP469a/VFt5c6vsdlWfoL6lcaNUyIjRhLIJB73ni6
	yFxSRl8OW0j+I9Yl3ybQJFxkhZUFLxW09NDjZbCrPVRglK1e62pYmd6PMgMP99zdvPyanfyYbz7
	cqDwHVQ/D3UMYOnJ7R9KDCw/d8K286gB+hHe/P62r6gCiL42y4VBy9DzLqxO6nMzYHBz+K4BdiW
	g=
X-Received: by 2002:a05:620a:414f:b0:94c:978e:6776 with SMTP id af79cd13be357-9562c003ffcmr1037761385a.77.1798041096334;
        Wed, 23 Dec 2026 07:51:36 -0800 (PST)
X-Received: by 2002:a05:620a:414f:b0:94c:978e:6776 with SMTP id af79cd13be357-9562c003ffcmr1037755885a.77.1798041095730;
        Wed, 23 Dec 2026 07:51:35 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm255024925e9.5.2026.12.23.07.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:51:34 -0800 (PST)
Date: Wed, 23 Dec 2026 16:51:34 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Peilin He <he.peilin@zte.com.cn>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit
 for DWXLGMAC
Message-ID: <ayvuBsN6YQJSIVke@lore-desk>
References: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
 <179803234069.3287.10655544732108432756@kernel.org>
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
	protocol="application/pgp-signature"; boundary="a9RQAcrNlZV2dNuf"
Content-Disposition: inline
In-Reply-To: <179803234069.3287.10655544732108432756@kernel.org>
X-Proofpoint-GUID: ZiLP3vq5TzP0GRtQVWtqeSOB8L_ZehYK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX7NG2ybWwSMXA
 qbHPQCt/LYSpDIAIVXNiwZQkhbP1vF6wwsA3ny0qCMuue3kUj7oK4dyYq7D0ijHUJN5qgqNLdNE
 6/QTEX2iqiE3fTxxNx15VjGl0pQIh7c=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2bee09 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=jeKYxtEjmYGD5WCmXysA:9 a=CjuIK1q_8ugA:10 a=HN9EFXHyHOq-MI2gXscA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: ZiLP3vq5TzP0GRtQVWtqeSOB8L_ZehYK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfXy5K0SYUOVK6s
 SoM67hFs2F/b02m00n+H/q3kbAlPrzxDj7OCrveCw3goDpop6NyZb943cTDQuoqVet1TFLVeYi6
 kRQwY7qLe1b2LcE+pqyblKICtYaiAy89JFT/E6nY79vQaaQ6Vbrz4UpSMRHM3tKm2BHGJcR3Aub
 Jr3PRmVB9fumZzjiRPaI71AUJcUR/ISsrli3wfuP6vfW7Cff5aMEH2YGwjNpaBoknu/d8c3eqPw
 bLftx8Z5YJbbgyQeUC/+0gvLciRx4qobMkitBdOb7bxpv0bzceeUlwx0JoEYTHA8w770pluzHUX
 w9cAeJYIYpbSaXXqPbMOimVyMSN7L7rkhNrjwlEfhq+N++/o47ps7tpJjMVdgAbgdt8M4SRiWqk
 Jm8pdG3hEN4MWrnjEsR+EK8LqQf+rD4hIDj2hYZHlwbcJTCs0f8UCihavxLPclfmt/fhmxCOUye
 Uze83WROhKfxlK0Tjeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230061

--a9RQAcrNlZV2dNuf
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

The issue has been reported by sashiko in
https://lore.kernel.org/netdev/179772814015.3147.13873630655765076704@kerne=
l.org/

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a theoretical problem, I have not been able to reproduce it since I=
 do
not have the specific hw.

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the patch on a Qualcomm rb3-gen2 board.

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

--a9RQAcrNlZV2dNuf
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvuBgAKCRA6cBh0uS2t
rKTSAQDxurbvnz+jrdhXkQM19HtJDq2ZOxyXqE5mzYFK6khDnwD9FQFJLvOqWPxg
X6Ok59TPL0XmKztl82EBg7qU2wZaWQk=
=aPAa
-----END PGP SIGNATURE-----

--a9RQAcrNlZV2dNuf--
