Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645558;
	b=WTJPPJLbXf5G0C9iXi4cF1uIMzLciyeLeruNjoyfe0xIOHyXZCNOvdaA3zqznjnGiyoh
	 un5f1ZgeACEi4dMIMF2nN1IxWwdlkyDx8rKNuEbfMcWOrIJgILKD1Dlt4dwRMh0VH0muk
	 Fp8FL8OQeUjdB1kM6x8xNP3fGkaQwXhALfwaY+nx0AP3KBDn0CiEk7N0e/N3jmBLmhvhn
	 6o0UWsCv3NcL0t9iiQmRTwxfCuttejMkJAYCGYl7gbj8UmDQzhNVnlZC6CZYSCSlDtg0m
	 HXnOrwa4iXSMSVOdm20/cUC/gqXsfBrVFZHcQxAklK/kCgl96nPWJBakk9yZmwb/VKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=;
	b=N8YCf6KZosT9TO43WmaNhwyxy3eAGPdHbqk/J4N4/LDCpm5/PBn9DXF56b507K+OK3Yy
	 loZkteo8VFl93R5RaFVJvMzyQjf1kFCRiPV8ZNp7u9eqcz3+npesX+3laUegpWhDI+/mw
	 BJmA0dXJ07OwldDSDWtm5Iei3Sri25VPI8ZeVmArGhlR+gBMVOagQzvyUkx3Wyd+H6Xia
	 /L/zqr4dHDaxsYspDiTsdP5KQNgN3AMh/vkp5wkb+y8c9Cf3tBhRtQKU+aS4GJKSAnUM8
	 QbXtkVJAEVkh/XiS/+ubS6h/rekztod/gsppmpoia075thptmE72bpIQbwAVgp32+bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJFYfiYm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9czntOk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1040606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1040606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJFYfiYm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9czntOk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7o7E3530078
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 12:12:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CsCxjcbnXCxtHFvg7nFksZQL
	/dhnVgILI+Mq4k+AVSg=; b=RJFYfiYmsSmDt9inH4js9uDvg5PC6+d46ZkZTce0
	u/zgU34IFUxR4DxsGETrdFD09IaV4euN96BrnOugoHhRi4TcI5zzqj5CmhZYqY6t
	WtNkM3/hIUUYPAI/XSeP/CxrOapMeXC5lwdeZ666m+ikmsaJXa8po9tCFIiXUyAI
	cnSB7wmrm3NOtShClFzvTq5AzPKNezd0oEmZ4G3udKKVxALDpg+moaIqNnyBm6r/
	JN8DfYy5ahX4tktZ0/umnslPIBlmzKKK7t3svwT2SeOel3DH5bYYYOBGF1uXQFa4
	FcSzhUSosDUOG6pggVKCbsS5GsQnHq9rNMtN9ApnbbJAiQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh07sc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:12:36 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d65ae19133so2786143137.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645556; x=1797250356; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=;
        b=h9czntOkaD6SvwLp9diGEceCt+qpNPOgGaxrWx2ixicjULvG5SXAqps+nKwWY9Nwl9
         8A4p7fERIcukeCBL2akE+KtJLqx0a74Tud8DgF6UuNWaYxRyPn/MSO91qDn2rQ+24Yj5
         iEyh0G0yUmwPoJVvGUNnoHHE5XLJs/scufkFs7a2BWjMSaN0un8+z+VA2u48uq6NHdJZ
         FJIXyKojeUsEIyi26OFA0nkSWkQVtAXmmFa0bEzNleNneCLrqOgt1+GmYmEx/bJNA7M4
         E+kjgEexzaxEfSrgQTCIggaaycXKPxNMEi3dE78xGE/y+oyKwBwZ7648g8B89bK2B7SN
         E1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645556; x=1797250356;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=;
        b=aexY/oJPbYWn1Ngp4ZkrqbAegN+z9usrF4TlPm+oOFTprxAXQnk4V14PMrbTEuw14r
         x4qE6mXnXC04w4SsvTpVxxIOT3/PcrQaF2iCetptipjt6jyb2A25Q+VDX2pTZhaGstOr
         kjrEmwsrQBHjYnYQjdr+K7zRxBtP6FqzPuw4NJ/PF6vQtSuNDxgdzT90XUu2vuEyGlMy
         UubR3OwY/BeIKN97B9OFbmDMRTzXQc10MOnKFaIMhMc0wKZ2SeHeguULnNgnv+1cpMmo
         LCZ12AGFS96d/PeV1BS1MJzEx01ytFeQwkD8zQuF6/SXWsNkSS5ZUFExj0qbBqgpaR+w
         TLUw==
X-Forwarded-Encrypted: i=1; AL+hErH8pwp3kTbpBcghlT6CQlloaBzI5S7rHMY7QqJpdbyXJP4KfPUGPTZ/YSLmODIQEbqhDa5fR8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZkspD/DgvS7StJTx5O5gKXUsVJWAzKrR9GA9VbFFhcbWNBI73
	qoAvL0EJcrom1x7fecrRPydNZgIb9XEaCuCoBDgbxYiKxlNAy//YHdPpLw+CSHfevgF6s6+/daC
	EdCXy/EZWcWt6dC0D4zMY3/Jkw0kKZbKZRGOAns23wyPCYjN/TpxfaeK8Ess=
X-Gm-Gg: AZFdTZdwi/E7PVPiEYYbTgywCbWaXbVI7WxHk/LoSXuog7Ycpa604+J3eeHv7Y28ywz
	CS0ChcXp+jFG19hvaK3eP2Q191W41N7oyu1uSXlw0TdtBtN0iacT4z/aEmN/9ri/lOTU3zNxMN3
	tN7VUWlU7R0LFKEX7RnvhmZpeTEA11g8NIZEh0sSLAKPj9vkaPiV8PnO4nAUST/Ya7IiTcJSBpq
	V2JksoPj8ODe5fV6/qAWNk1nCmrj2D2wtlxtBhmNiwnyxp2pB6/Uh+GIuDwZMaAjfCIoILbNyIO
	NMdoFo8flhofrh9MsOPKVyqKubBM73+lNx83Ay2wXlJVoKIfWdDJ3YfSZsI0JXbmkEr7Eeb0TRz
	jqD2ML+IlJcZxWlENFzNtUAz3vajY/pWEofHFUhEpZDvUag3NH3vXUjM994X06g==
X-Received: by 2002:a67:e7c2:0:b0:7cf:61e8:c508 with SMTP id ada2fe7eead31-7daec7c31femr8446758137.21.1796645555844;
        Mon, 07 Dec 2026 04:12:35 -0800 (PST)
X-Received: by 2002:a67:e7c2:0:b0:7cf:61e8:c508 with SMTP id ada2fe7eead31-7daec7c31femr8446717137.21.1796645555253;
        Mon, 07 Dec 2026 04:12:35 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dc5e609a9csm2055728f8f.58.2026.12.07.04.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:34 -0800 (PST)
Date: Mon, 7 Dec 2026 13:12:33 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net] net: stmmac: reject XDP TX frames exceeding
 descriptor limits
Message-ID: <axaisUn7y2KWnUxn@lore-desk>
References: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
 <179664531075.3307.18436633638051675762@kernel.org>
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
	protocol="application/pgp-signature"; boundary="pC78hkWSKbE4fbMO"
Content-Disposition: inline
In-Reply-To: <179664531075.3307.18436633638051675762@kernel.org>
X-Proofpoint-GUID: eBd1VHwgZNZhMnmNeL1P8Ma0E0Fo1n6Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX/meg3SVujBpg
 3I46mpy6MDCho8k9880JK2XtKgSjvjouyIp+keJ2FS6Obl/B5e6dwAenud5H/DL3iLxVIFMPzij
 c66OTiAqaMUrUm5xELhi94TGI1iaK00=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16a2b4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=tNWLXHXCNqi6Uo4PuuQA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXxEuTNfWYkqG0
 N1GqvLo8rhpheQbd98qOIdDJlEqmKloUd4GbWeTia8TUHu6nocPYJMuXvIr1/GzHlTdLaKR08Hz
 hwJ3LPAUtCXXO4xX0eF6Kx/Z6hzhdAoiphuFbijqgbyN+PmrirXRK6CWzaD7rO5Iy4y8b4vQmFN
 6K1WyuhNZUo5pyAJkHkmiCtOL8Y4txSTay53/2aKCJNeY2Tm89Hc0q0kYoXXWYQaO5CO2Q0jIaO
 L8JHLoY9xk1cw10cif4k3Tfmy3FzaiOFAK2bmLaPekaCzOtPox9F+0j6bC9/U+D9qW4r8jTQ9fs
 Se6kLjGZruECzaV8JU/82HqCsh/uelh/V5Ivy5FlDbukOoWFnZTJpFL6tWpDjxa0KE8TO2H000m
 bQKfnW1aIQ1x8KWDiWnDUxIYCPZ/4zJ6mf/xOWES/nBwaYnY7d45lmrbWXQnkEqZ/wo7jMnoSb8
 vCpRZp7LHOHrfklxVkw==
X-Proofpoint-ORIG-GUID: eBd1VHwgZNZhMnmNeL1P8Ma0E0Fo1n6Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

--pC78hkWSKbE4fbMO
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

I discovered this issue during code development.

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a theoretical issue, I have never triggered it.

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch on a Qualcomm rb3-gen2 board.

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

--pC78hkWSKbE4fbMO
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxaisQAKCRA6cBh0uS2t
rGcSAQDvQeE+4twqj5CKIGgDnr4oyldbEZlt9ba4ntJMHzv3DAEApqxPEAaoZ+eg
lIXriSOtvHXoVeC6B2EcDpPC2AYz9Ak=
=5dSb
-----END PGP SIGNATURE-----

--pC78hkWSKbE4fbMO--
