Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325924;
	b=oifJ+Mi1gbrv2wTUaE2QlqgllfvJaneSJN8dAg/1I8YMNeIUphekfA3DqO7LqmwUEchq
	 9PmB9uYC/PcO+CSM5IyvEPznLmMdpk3dsZGlLBMUSvzvJHh1EaeNRrSankTHzd4416nd5
	 s+A/qGsN5qN3whznEFx8vu2namOErvG6a1h0/eKIKPG+Mz4aMyikasv6JSiVVosZSckrL
	 lN38u7cYja9U0oc1fVihVyVFkSJS78jebEH8jCp54P+qvv539DdL9Cl8U7PQcd15B7V6h
	 04J3gEEr1v5rEm0SgEyhTdI1vzay+qwGSJLZ6XLotWX3/3u8F9+C6iwNKfddJGgb8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=;
	b=R6wopvbBX8Uj5lhJNyN9zZc/E0DwQ/GCdPAw88kP6T1zBUGpk2jg3DM0sgjiQ7W7lZAe
	 t86BbdFDrJm1buPdZsiBhVMI4Z6PJo+hPYTptmlem6dVNiLzn/47R81+ZNiiW8KwbWOhW
	 jJ13bXp4rTIryzgJOAvP289OrqVSZD8GtJkTge3peHLBVIuHz0m/xOuoa19ye1M3Hw8Y8
	 hiAxIvsBXqXBYwdqYeFJLCsdmlg4K32WcrrB2efOhcb+TO/8QxkJX175kBnDbV5CnfdvE
	 3VRDEm0w4JYm48n068l29MJFQyWLW0kbrDp4gcQyM79SnLV5yWWUTMYRkylomR9roWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVyfDFgr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBgZnu0S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E7D606A32E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E7D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVyfDFgr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBgZnu0S
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y63Z4029741
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:12:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SX4T2VFuW77vmdonK0A/T/oT
	caaNxYpqxLG5qiEPkYU=; b=nVyfDFgrif4W2aMAsnT6CiRzznF4f/eWCd0P35ka
	VKhYc1qE2Peyp/X0OUlstUcU8IPMOsJ/8k3THOC0oqa8NZhv+pv5eTCZ2Q8DaU+s
	BFJDZ8Yd3xqksXQQxZD0H8trpOWERzIlrz6RjGE73LQ2PkOGg4Q3kIYWBG6xUxwS
	SgqSsA+6wVlINuKq/ObTUD8DLUavf04/6OC7cl8AjoEeB2UTYmkH0l9p1AYSiaGJ
	N8B/MWTND/Y4xO18Sopj6li6N6jKU/+6Hz1/6COb667U9HeWtJGJzpJXv4tjYmPP
	90D0nu9+ZqBnR3p7tA1Wa+ItJwvgZqa0WMbTWbjct8kS+Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08u9v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:12:03 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53639e47be2so7313991cf.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325922; x=1797930722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=;
        b=aBgZnu0SgUybkBv+A+8qCHsuMAdxCjqni3CI7LcwVHeh8gR7c4x2DSKP8HqHSO3p0M
         wqHrRdXVIeGQIRbXj2/+FR3LIO8TNSVvW7vLbnHISLMZWMyF3PQU4Wk2SNBu4LUPWkjO
         3J5/fxAjX+/7I9JRKHBbg5nmt38v3hrXVRamNUBdWq2LwbjIp1EYiT91W/cPyu8j+HF1
         +jbzMtD8dUoySDXjAnoCJD9dTNNi6UowTDFT86WFprVQy1Xa/b2xO5tJrJ8M92SHU/13
         XkYI+aTK5P0lOPyuQ5lOPtyooHd3WjFnZaI0jhQ+rKjlwHPIDd6JVLVbJcvC5EWkwc27
         jpTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325922; x=1797930722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=;
        b=M5pmXNHZXM+jLfzol4OcgWCySLafVqL6fHCyrAP8CdGf+5NcsSfA2e4bDRtypf/UQU
         VglTYVKwGgbyff/SgevnDX9NvyAZvOauX69G33z2ZOtkHbdpZmRoe4H4J3O72AZi0E2e
         RJ+GPWZet8zi36KXYTk57gdCh5h1X8RZc61FQkSXuoWP/tjKdLRFOJYNCovzb1NaudBr
         8ekIJJQ4Llb8pN8YxseVwyqEsAi/zrnQxoqV8GAK1RiBHcykNf3hF6iXNGldAwrVB1PG
         6wSW4gprWTFY0/U/Kc3HUM8FNAvOvrLOrZJCFvUVPx3Wt+n5vjPb+gm8M+4Bq3VRmTUQ
         4pXA==
X-Forwarded-Encrypted: i=1; AL+hErG/fNJSCZrMtkoYZSv/CunsYsi6uTgcRojk/ibWbV+po9IFD9ehH1iBWvdO56bi52lBC+aneWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qmNarllOuA2Co+ORS8xFMlrTqPRU1Vvk5yp4k2XT3gQUe4fPf
	7g1c2n0VI//MsJLu9hLj5RrjtFb3ZViz3lX1Q3db/3AAxJhC7wpq+C8XgPUFBwuELUrkV8ehpEn
	cESijGtwXtzdSaQVOxU2iR9isc09+g8fpBqI0/e5Mc2oiLISImWAdPsrtjdo=
X-Gm-Gg: AZFdTZd40vbe5we+xYla1lzP7waK0tEfKtv72cf1YqX9ZiBYpwiZaMunLf7koWR0NwW
	fSaiMXPyGub1ULZDbaXM9tPejQEyMQDqowBu+XVB9ebXCr+eFDMQIDS9Vgkmew/ZmLaoMH0Nso+
	fhvoEUX0UqtmN8V87GV46ooLMkrjOrj+Be6OZYoI5Li/PcymBgu7F9baQwa01omhRnC3ys0+B04
	opXRYRh2A0I29mvTKJfytOeqSvwJM3u5XaNlgIxXkh5fwxX+giIUz3X213F1hJkBU5OOf2oUSVq
	w4GYMPYyNSY2cUS3/Ka19wCX+EgNkjoNRnghS/PJ5lBw7YQT5wwZjKf9FqhB4/b8L4JjoObPaJ/
	pejduTfmXrwe2IJq5t19VEbEeh8ZbKIKBAXq8pHgvDxbY6osluB/5ckdSFHfMg4lBeqjDaX11f1
	Q=
X-Received: by 2002:ac8:5fd6:0:b0:560:2999:ed66 with SMTP id d75a77b69052e-5602999f18cmr69362741cf.61.1797325922399;
        Tue, 15 Dec 2026 01:12:02 -0800 (PST)
X-Received: by 2002:ac8:5fd6:0:b0:560:2999:ed66 with SMTP id d75a77b69052e-5602999f18cmr69362051cf.61.1797325921715;
        Tue, 15 Dec 2026 01:12:01 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd867866a0sm50502815e9.1.2026.12.15.01.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:11:59 -0800 (PST)
Date: Tue, 15 Dec 2026 10:11:59 +0100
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
Subject: Re: [PATCH net v3] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Message-ID: <ayEEX-6Dr-4Mw2F_@lore-desk>
References: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
 <179732471391.3294.17878501813801075374@kernel.org>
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
	protocol="application/pgp-signature"; boundary="MbVUUlUnmfHeNY1U"
Content-Disposition: inline
In-Reply-To: <179732471391.3294.17878501813801075374@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXwHNvwsHmov78
 DruQapZnUkUvA7z80rGMvAKPuXnm+URbw5gK2wiajxh0k948qiVGI0I3t0yNbocBaqukYvH/iaG
 f/QYukP9KK/rnCLArW6LUw8VqQzLPSmAj04m44CHKDk9NlrH1YHm+1mC1YOj2JHOsJ717qEUY1W
 KL351LrXtI+LRSlt89jrqxMNcA4g9wtlZQW3jocIia6fpAr03oMEKHriIS/2DcY4odraXhInu0b
 FEm2fUK0/D+5Pvk+MdmhMmB6mnOjo++DF+ZhTKCV+4jh3MpRmihujCVPlc+liXI85VxUj8xhTMI
 ZvGJYAA14zzzN5vBCDbT5lzW0aRWWDH9PcCfMq2uPGER84moTJUntCCBwFE1iL52Ex6s+AoaRR0
 V/wXaRAPAsWpsepz60uymT7kLIyDWfoQOiyhA9IyCwg2UJKl/33zUwPTQ04e22XOnhfQQY+Xvy5
 BSq3hTqkbJ7fgw1cQbA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210463 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=aIZG6MNf4ZqybCMPAnQA:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX+894Oys27kQh
 pkuX/i2sxwHSyfHUaV8QvDX15Gyg7ugqgqlGHU0Y911EeP9VEKXwM4KTz4DthsjpkFpcRdtSwS3
 LwxjwHo/IZPzOFfpWgFmp043bX6Wtlw=
X-Proofpoint-ORIG-GUID: Yo_mOKW2w0ghUKeWVrSm8lXkJsuaxMKw
X-Proofpoint-GUID: Yo_mOKW2w0ghUKeWVrSm8lXkJsuaxMKw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

--MbVUUlUnmfHeNY1U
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

I tested this patch on a Qualcomm rb3-gen2 board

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

--MbVUUlUnmfHeNY1U
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayEEXwAKCRA6cBh0uS2t
rDaPAP0ZzQpvgpMsjLd8RKzWK1O4QiK9vztD07ywSztXZy0ftAD+PloLeC66Kssu
QAqmzyZ1swgPSS+5T/5q/uNNBRdohQA=
=b/Mq
-----END PGP SIGNATURE-----

--MbVUUlUnmfHeNY1U--
