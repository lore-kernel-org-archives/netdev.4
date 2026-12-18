Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616013;
	b=vgRJlWeFS16CQSh09PjdeXAZVZjx+V8T27EQww8ecMSKTcMPThDOhgDYM3AI7Ep7b5AQ
	 Y0HqdcQrJrz8Z2JnoLhgOp+wOXElRnyUZZMDuS+Zks3bWnLQDezhhMk+6yKoIhMJCPNMO
	 KDTU8pWfQyNOxSCstJQJ8LwyIVyvRJnxU/rTIBrmQqmVxOmaLCudlwGW+btIRCI1vtajC
	 +h/LmsqVtEqWZjOvPBFh8Pee+w5y/UQcm6tRaweqqxuNj6LjgUWP+w9BXDd/t7erXxbvq
	 H35XrBy/My+zJrsT3kpakwVI7yMwSODXYhs57YFHxF7pHU4rrRzUAxxlPo1DPdH80ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=;
	b=wWaZ9TbbOVPO5AWKGct94VsPRNAMoh7QYP/rKqLZhJKEviWHCI+g454K8Odie0LOwQPC
	 wwH6AjxdMdP6UKODcAHWoVIFF9++6SioZZQKxjG4ZvKnG+qRMP+H6++FZr7tEvBR2qXGK
	 FgdKfy0/SM7ShPIrPwYCDPX+bBpdSRVcpntqXZwDCObt0/R2l6DziqDeb5NeqdLRaBA4U
	 iT0/OlW3ZWhw8/2FthhgIxYmYWqlnWgGrUvSZ7YiEUYM1AESlGohF3tm6/DIayOi3y/Az
	 UOv45deNPbiiiQgVKZA2VuC9LKqWuuuz3Jv4yX2sVFeZ7Cx1pqasa721z5P2wdaLpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iFtovzSX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJRH1yQx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76652606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76652606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iFtovzSX;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJRH1yQx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFts483018522
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:46:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5oCoDRM04M/6Ia3Z5uRtr/Ie
	5NQi5tW8EKZfXM0kxj4=; b=iFtovzSXQ56IuyCZO+CBCQQVK4JAQbX4KbIN2VsD
	yK3Wu8ElsHQ1Rt9V5NYEzHayGlZxIB6T1HAel89qQJqcQsjFbD8sTDsIH2Nv8XYw
	2P9PXvQrp2v5i1tiGTyjKPKRpuVnZDr7NU4P+lwBwHv2Ivc2sgzyj7u9drU8LGAW
	4ktian0XvhPpSK8ZblUioMnBnXTKl0X5cZpQjmYANhdMVNjI1y5P47RVUC4ckT1A
	lgq0bXUUeHpB6Ronc55Vth1smICZZhOkAPrDyiijciRTSIWK1FyaeDGZy+p/DDTF
	XPPKriyUPT8lDYYe7V4nfLiErYM8FRalzO4LsbS55zPOlQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a3tqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:46:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e82c0d587so397959285a.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616011; x=1798220811; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=;
        b=gJRH1yQxS5XxBf6Kx3uJD4izRHYsakFB8/10/VXgGGezTU7eVPw3u+k0hPgGEpC8E/
         Qdv3Mf9ZQ/Vxu7oM5E0vjGlPp8CYWBu7hE3GmrBapnXMlrfMZmE8gBVQsOkW4ZeE6i3i
         cQ6VCL9+d9bh0Jy4NXZkfFEx5BvDuPsHjB0CwweQfShXVOF4tuDhg3puqKyHWsRXpV8p
         ZiDGdzQoEX6quSbcJMqw6NCz5xhP4RZQQV5tR2NDGjlhuJo99Wz1s9D4pGsyBKky8Len
         6OuSY+6MPZMiiIfd0h0ef0KQBMthtuDtaMkRhlsslzdTt7vpj9LfWH7gwk3pHXJtXUOS
         blCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616011; x=1798220811;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=;
        b=OkOiQ0YIHfIbiCosS2tbV35+Dlgn6apxGwAAjcBU33I6Ma8citVgXfptrtnmgEznNj
         PBKijKaZF+E7C7o5IChrD06ZVJ2hbtcfXNNKLwLscYaApjnlWwRb6VN/9BCR43uZAK0B
         LY5amhBfVfL9aTk4gGXWsoCNmYeBPWzX+XLs2XYEFQO6EZrqFt1iKzZmzfeYlgg9Rq4t
         jMCZr/5iPyvixJX58ajxQBWvu0XW+Q5Rrmq8TBHJ7fMbHvdT0LAlEyupdgz5NAMiE8MZ
         GrYEej3wjCP8lFlHLpJzljiKyMj94siNEPzAbhbKsFCYEQQUIqmRYM4YgEOsy5m3LHvS
         bGWQ==
X-Forwarded-Encrypted: i=1; AL+hErF8P55AxDA6P+arqHXbfkTK+suo/sZVLRFzPtp9vjq3whp3kMJUnx0IlhwIFC0NUlclsywp5uM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5TTv3Vp+QH37AsT0moTqeYmo5n62BjUJq3e1yHqZfnOxMqCFC
	iJODhXejy44LC62v5qHn69gckM6USj2I0GvNm5fQZEj4FeLXVZGpPJjmtIF2ilUa31dY1FQ8sF9
	AIf6HqzeEgcEha8GLYSGBl6Y1MU4AcMcsRncm7uOX1GmQnT9IqBBt72YFHFY=
X-Gm-Gg: AZFdTZeGa8q0NnlLiF02pkh4Q1GdnaR2msFCKNi6mbKuDbqDT377DD1KfVALhfAgBK/
	6cKhQG/aTGwKJSYSPFeMGCiaTZaNtf8iz8gN0Y54srJFet/xKhhKABo23MkiIAtREEIiRWCVK5A
	eP6ENhXHOA6wWYJVVQHd+xZYeSpp+gG3eVO/NSLwF0OTlm3Ir1fukoi91qZ4QVdmlulF8Pi9o+z
	4jSV32FkU0rfEqkDKW2VDTUfDstQ28y5S2BFYhS+8x/a719dDL7UTc7gn/kdaL09ZF01FuOkZrL
	/gaKRYorlw04VD8YazIrd5RA2NOEqFiqeqwHAUqxmkKT1R/PmZWvjfI06bR9OvAj8p8EhBPyulF
	/+SbW52beqAqz9Fk08/BDWQlUSnIV88RPB+BUcXqXGGDQDViuR4eOtj4V0OTnZVFY4GmoGRvb2U
	s=
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr1130465985a.8.1797616010525;
        Fri, 18 Dec 2026 09:46:50 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr1130460385a.8.1797616009959;
        Fri, 18 Dec 2026 09:46:49 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5093sm9953375e9.1.2026.12.18.09.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:46:48 -0800 (PST)
Date: Fri, 18 Dec 2026 18:46:48 +0100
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
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        Matthew Gerlach <matthew.gerlach@altera.com>,
        Boon Khai Ng <boon.khai.ng@altera.com>,
        Russell King <linux@armlinux.org.uk>,
        Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        Peilin He <he.peilin@zte.com.cn>, Nicolai Buchwitz <nb@tipi-net.de>
Subject: Re: [PATCH net-next v16 0/5] net: stmmac: introduce XDP rx
 multi-buff support
Message-ID: <ayVxiNbpJi5Exqsj@lore-desk>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <179761092846.382735.9681343076371487738@kernel.org>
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
	protocol="application/pgp-signature"; boundary="YcGVNJJVauiG6s5t"
Content-Disposition: inline
In-Reply-To: <179761092846.382735.9681343076371487738@kernel.org>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b25718b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=5Ya0qptI5zJjs31VOUAA:9
 a=CjuIK1q_8ugA:10 a=zgiPjhLxNE0A:10 a=FIC2d_jRH6GUlD4Jw6AA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX2VEFwbc3OIll
 OIqpUD4EvUnECTICS821MpdlCpcV5Hk+gjCSPBPpUFth0l8Lr0Ijj89z9cUunq3wtCzUM8HYRzB
 CzgjfkJwu/P2QqGx7RwGJSR0uYuuU2+K6z9pHqWzXoihhkTOnkAa8sgyFwi8V6TvGZV3sTf3uU8
 FUbXbyUOs/KqyHOZdb/aMXfQWCJHZwH6zc1Su1iEV28BD4dHpecBWYyjS2z/bA4AQRA+iGu0t4s
 0LDtE3x6EKf2YPD/0haS2zZFTs/nVRucbwoBiQ3KvRY/Cmks4WpX8L2B07KwJsOZI38W2KctgHN
 IwnikQbtCb7TqNIvWDqNwg8UlTiVVGzUm/9+sAzL8i4q8igvpSWMIRqclDAI5MgLmJ/uSNEIXrD
 XuWRDTkgCmPacCZZZaeifiCV4EZkOv077b9M1mXJBOJvy4kV/NBGuFhZRt05xj4uWWpc0Kpgyw8
 8lglaC8XnQvzrqqREyQ==
X-Proofpoint-ORIG-GUID: YQ_06L9y2BuG8kJC-1A3H4plhaVRs5MN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX77kid1UmY5se
 pIbFjh81rrI7VtZrJtjsI/+5HpfKDO3LakgP3LtwmW7iDt1JXWy/jKTpLF7YiWwyL0g3fDItmf9
 o0tRqjOue9SmN+HASz5aP9U8QNuqgM0=
X-Proofpoint-GUID: YQ_06L9y2BuG8kJC-1A3H4plhaVRs5MN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180070

--YcGVNJJVauiG6s5t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I series has been tested on a Qualcomm rb3-gen2 board.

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

--YcGVNJJVauiG6s5t
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayVxiAAKCRA6cBh0uS2t
rCaPAQC8/NmqGpJEevRoX1teARw+2w/nc5wPUE2xOOjZSrJ1owEAzqLmNXa8orKM
7KCfQPabkw/ZnNPz5bBQYUcR5kr9yAY=
=+EOr
-----END PGP SIGNATURE-----

--YcGVNJJVauiG6s5t--
