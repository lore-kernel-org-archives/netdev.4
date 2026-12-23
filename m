Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041570;
	b=HtfXDDeo1BVOivbS7D9/P1dBoSuxFMl7j6Bh8TjD2hgXTYlSSKpXiq628FRvaukUfMbp
	 B/i6vJ1dyROa0+H0iGcYcAKG0ncgYI+YyUsGWVd3tcraLvoY6uavlpwSISWOs64ZcKvqY
	 hK1OvmuHozTKKIGiU111yJcnzrfHDu8XltYmg8SuQ2Qr4HHetL6YJaf3dC2UIrLe5Fz3w
	 hjj9Dx7hdunuEXNV7V7T5EPsHrfFtCMEzsZxbBm1Z2XINnmfU89+OS+ylq71lcUl/QXF8
	 91RLcJ4cb5uAkfytwpMWDeeKSJA+gkjM/UO3Uhg+CSquZPKLA0TG9Ndl1OyUPD/4hJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=;
	b=cbuTN43zNzpOUoLhJW4kz95pQMLj06GDY1XoD3XW7+B31dsF8GH6yS//+Vcamij1+UAQ
	 HjekkNIKN48pTAZHY1ZWjD/1gD/taWrsYaGtKrgfGPDWiSboNswXlEKJUBi/wkDz9Cq04
	 hSouWcnstr2BABZ207Zl88FmkYCFr66wtKADy5DZ+E96yrSj9No+AEXoASwNEOQ0pXIrK
	 b7IViOejxk8Ier7wOkLMJItPNXxQXklaV82RMRDYk8UsFmClW/TAfm+KiApK0mFcpQxJ1
	 yJ6WA/gsSfN5j1PKCcLoO9uQNep3AZuGYf0RAGTCxhmjhyN5uetLdp7X/2732VHVAZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1DWOMU1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0of8Lp4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C10606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1DWOMU1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0of8Lp4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpnJK4120341
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nQQ3Emi2VBMaEBtxqYH8rErG
	nPGftzp/H06re5nMlqY=; b=m1DWOMU19TNJgLFCvGivCL+EINkFBtUSrhdAs90v
	vbLPAtaXp773sLR9EbvE6jmm5qJ60wm0vZ2nQ88w026lwXim3rQBo9Zmmxg4j3i7
	nSMOpkTcGjWv6SwVRFT9LeJeC3OTkVONJM3nJ4TT0AtooU2D2o4boFRIjzGZZLDA
	f5RzuDlQ/v25rVG2HAww00/emnESgteTxS5wrqdiaYGvLaOl2XHrT6y5RbqBq5ew
	9cVTpqWB9w3w6QMcBI28Rzas68XYGTFRvZ3gSCu4i4/5OYupZDmyQP8bWb/yGgNh
	pGHN1pKogsXan4vqkZqbOSI23qkLrFGkK0tdJV90X+0dEw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3ysdhh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:59:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9534bc86563so346322885a.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798041567; x=1798646367; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=;
        b=J0of8Lp4BSXYfJThsaFhFGQ1zxbFON7VNtCGNjOBFeRRhFEH0ldQh94VVbHF5PLcOk
         vSKUEcay6zUE7tAC2/ZEJj5P8HjQZwHNxIhnhBsFxekGqfCeLH/WIjo/KFPvLiAidogk
         jkS+eQM89VRz352kUFvy2XOJMISn/dxxOxeQekKJh4wIlrN1bNZ/X4QSXT0SAgvO0qzK
         wjs5bjS9VT7uGOMAP6Jff5bRjf2Ft573v8o3x029YNIulLqwl36Iz/IhdfRit+QMKlGz
         K0t7tuAO5QGZ4EYu7yGZER6XZz9epb6N28vG3/pTVg4nnZhcDhn2Np6lVHQLc9ZWdW8r
         m43A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041567; x=1798646367;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=;
        b=OugCfdQdHjrn8GVoVLydCbZqBD8Ggah7IYO4YmIYguhPScjffyp990uUW6ok3638g/
         UPqIgDLwbFzD9RvGdZc0IOU0Tu1LjPfLfDTT3jZRoOq6QIVJTTmQUtAsLjXq070JFEcE
         yNJ47ZfdPX/Qe2snrWRY87rBbYxZIY7sZbuY4ALM0kLF4L4hgBiVwtemifRUg/esR8Ag
         kt+pUZnaAOly5/yBQluU974dL1f7A3jd+eh+mHG8gyPcxYHmTE4yCjPeI4Rer4ojoIEf
         qUGLwJVtM4piuvWj4bzwndsyrFxJRWODfiogydQlLQHIRLnYawOPKsmurYyoiq+aT1VZ
         TmBw==
X-Forwarded-Encrypted: i=1; AL+hErF4O8vlh+UdiqSHGHPNPmblFFEyqd59UelTll/47/guk+9RSOlYJViq0BTtrrR/6J9dRozUmdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwMVwW8Rgp92j7VSIkFr8pwGEanqXg8c7OOuUpd/3DR3QQ1Oka
	Lx9Wc1sYY0KMN9JZPT9LASEq5Qr/Ngr0mnmo7pOdy0WGFZvq8YTnxzCSDXJQL2GBFZ0mufZ1nf0
	sEKxHylrynEGK1G+2CLDeV5GjcVYU7tbJDkHJ6vEkaEck0chnXNyMk8f2BrI=
X-Gm-Gg: AZFdTZe6cAy4o8cvQIFFBJj0zf/sf76qsqmdxcH9FeNnCBZSdRtFXfRBbOrQBxocn5X
	A9nRiRhWRDfAnaYB4KRq/v+LQPdKlw3ZCEHxtI4v5Em0sW8URKbrISPLaUNdDwWFns2RcXz6BZL
	00E8iorONazSds+VoYRbc4v6D6rnVOkbybflQn0f4HBWaOkNlhQDvyOC3zDqg2X8Vozmi1MwY4U
	AWpfWZiuPE8YQoqkOwZM8X374Rx8eQ5Z/OD6M/ZhAWvTY+MXRu9PmcvX1s0Y2Ts9U2F3Vj/W0m1
	zCdovzj9s9XFWVfHdiE7MrBzXWh7uMupJjgeYEGiW5juJJDYwqrO5UI2mHzscNm+Q2iollC6MhM
	41KVWtqIwe+Da598ArqLZeloDhAc4OaxUG8Cbj/09xwTYg86azH7Z92vonvSZhJfcDv8rdywn/n
	E=
X-Received: by 2002:a05:620a:4589:b0:955:b4f3:4b3 with SMTP id af79cd13be357-9562c9bc244mr1092869385a.50.1798041566522;
        Wed, 23 Dec 2026 07:59:26 -0800 (PST)
X-Received: by 2002:a05:620a:4589:b0:955:b4f3:4b3 with SMTP id af79cd13be357-9562c9bc244mr1092863285a.50.1798041565992;
        Wed, 23 Dec 2026 07:59:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm255971115e9.1.2026.12.23.07.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:59:25 -0800 (PST)
Date: Wed, 23 Dec 2026 16:59:24 +0100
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
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Chen-Yu Tsai <wens@kernel.org>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v4] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Message-ID: <ayvv3BS5IHt0xQ9w@lore-desk>
References: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
 <179803124857.3287.1220194533431381083@kernel.org>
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
	protocol="application/pgp-signature"; boundary="P7r5fw6Cy+RtWIWW"
Content-Disposition: inline
In-Reply-To: <179803124857.3287.1220194533431381083@kernel.org>
X-Proofpoint-GUID: jbVMJsDT2Nb5cKkjBOFnUdvNRWVunLoG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX7AEGjP/M/vNR
 v0q/0SFRM7G88sNKRVoBs+y+4D9Kvw/ipRXpw3iK8NEZlskusL3oxopsA7GGM8X0jn0BgKKAQaj
 r+3MQI12G5V9vnss0RlCJw07rMtf+LRqqjxdXr1WfFzxfTHeS37CAU5oj69GZytTdas9oAJUUw/
 hPh0So628Mh4yOwHGOyJEPnfizNMrkN0aIdHzxLz6ctsYbIYvi5DU80252rCh1kQ60UcrBAB8nu
 x+kAY7g9zCuTvzCv0oe8dyr7TvMdMu9Iqr/BmQlFB2Dz5+VBmIncGKiG+JjrpDbjZWeg9+DfzW0
 y+bXlhgZwmvKAiB0Wp55kYfT9hu1QcSCIndBE4i7GpHdRjvV5oVfZtAs/cpwSTVTbrGIOBe+Q54
 HjABPdgm0a9Ig/aiKV64xvHaNanAb4SYWb5K/7JYnmgkGQTRtrhgGUUjCz9QsPB7Uk3HEyq/P7y
 mAWfcoInOC0+L+Y6n6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX1jgOgN5tBhtU
 73A+0HX/5Z1Ay1o/gtgWFMqhDwf95muBEa1/tFA8Hy0qIHZK5uIAjs7E9p1SDd11HZGW5xdcRW4
 RxVBUo0qRGQbLDI3LQpigYB1YL5I2s0=
X-Proofpoint-ORIG-GUID: jbVMJsDT2Nb5cKkjBOFnUdvNRWVunLoG
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2befe0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=jeKYxtEjmYGD5WCmXysA:9 a=CjuIK1q_8ugA:10
 a=g_nqLY6ndgkNY4-M3IcA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230061

--P7r5fw6Cy+RtWIWW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 23, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This issue has been reported by sashiko in
https://lore.kernel.org/netdev/willemb.2f46da59961e7@google.com/

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a theoretical issue, I have not been able to reproduce it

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

--P7r5fw6Cy+RtWIWW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvv3AAKCRA6cBh0uS2t
rH2oAP9xhzl26vzchGsnur2jCp6xS/es3oFrPJ20/WLOPUPgRAD+MD/LtoKXXHpX
dsQmkZLdL2kYk208pY+LRECJslyPigQ=
=AyBN
-----END PGP SIGNATURE-----

--P7r5fw6Cy+RtWIWW--
