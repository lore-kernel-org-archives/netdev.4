Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697174;
	b=eI28h/lCEur000YlMu5MA2gX5bE+sPFeItckzBgGveg253v/YfkSrS8DfTIaqHD5JtSw
	 P9XVKEWGGeadT4tBcZSZJf9vx3uU2XEYIlGhMXUWvJ0Y1rrdufOKRmAhidp5IzXgECMq2
	 dI+N8mW19slEVo6aqKq/I5KHMgv065/Z3hyrhf++ZRiW9UqGnvpwJ8MqoL3/DUxt1AVDx
	 OXqmBV0PIQkGAAHchJ39WrHiw35xeDsoTmT8S6wZOn+0vlbrRuW/H42D26AGKcVbO6726
	 5uT1RW5t0rGVuH1Ewv6eeaP9iIIXp67K/sGSl6gfDZeK/0Lb85/LPLblX6q5Iv1V6ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
	b=KjsxLfX79RfbPBAqEyebjN1xEvcM5dqNv+FfBL3naxvc8/lgE9Qr/cWlvtb3v7C+Kl7Y
	 I4qpEOrdPohR8FjNgifGpG3S4RBzuCECvnR3ApMg1D4UhRNkL8gptUZo9satBCGWgE3+m
	 Gg678AyV0etO9FwDvfnnYX7K0zXT4KSk7ZlG5ThgIgJcjOVGxIMElwsQjIeigrFv+ByOa
	 Mvay0J7d1HLdCnLaBPn0eiNHvRNgcM0+pYMI9UyQfDmMstahKlF7j1dH5n3kCj3CDjbIY
	 thnxqAD0ebkfN9otfIpRIuhWkEwGNSNMlAYyiKb/GhrIaqgn6r3CBl+RPuh0Dy43edg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICeEwAlS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRqzFhnE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D343606A690
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D343606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICeEwAlS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRqzFhnE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQfS420876
	for <netdev@vger.kernel.org>; Tue, 8 Dec 2026 02:32:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=; b=ICeEwAlSBo0x1UMM
	7YuOZK/C6exXsPcNU99y3xz5eeTFHyHBrVTA3YKnKhw9LqLggBgomj4aY8Iq7H0C
	4qTInf+AuicPLrJNLdKMkw7n70BigDnqeXdnZ0cVau0P0LUFtghjeG3ISDrxqNYk
	i8sHxcfKatVWBCQNYs5s8C3XPuEHExYFOZ39TiyOPmXjee6le1vQqVRfkQzAI0b+
	Odi/ciRQw6Ju52p5dUI79aD2T3Cwjv4oF5EFb7B/r+3jDKgfDzgC/Sa1uTYSTFo7
	faJkAqI4/Ozf4pNBA78dSQYst6v2AnnHG6MquoDRLEqUOaoF9LIYSv502Z/NQbz8
	szoosA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtaubw3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 02:32:52 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67dc4e966b5so4171766d50.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:32:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796697172; cv=none;
        d=google.com; s=arc-20260327;
        b=h1bK286mJLBdCTSAT98uDNl/UbQ/ryK3ibBPLYleGmdkCItOsXP4QgU8/9k1y+Rmnc
         OHn2tFzbpEc6zr72qGc52+MbBG30Do4NeN1zfQlqH3Ofg6CeczSQjQ28AduhGGfkbVkn
         0bxar+Ze6fBYNnVng/ZfSNmVTwuYAQwYVL2i7R0T3oBEUNNl/1kD66HrruuKpJl2Is5Y
         Rm+WzbwxsOmBaEXAGeZn2oQOFmwu6yAnxhEh4L3JGV5lMP+H9VQNlp6bN7feLIMbXNtW
         nZFjKB5zh1qxhjGfaPNGqlZGE+FKpd1VddAI2VVJv8GFrHFQna4O4lbD4u219j00sRfN
         e2MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        fh=Axn1nhjtbQqbLLdgxjkiRHUyjZWfK8kez53jMlENO9s=;
        b=qLG6Df0+8S4kpZH2gYtMJLJYCO9xJ48zOJiYMKyJ6fmxcCzsw79BaV5AZRwIJIKTlb
         K0EqUkMCoPU5MTdpJ/MB6u9zTzEsLxIXb0zA2xpCf4h7HbmHCgiNS6oIR/svXy5FUL7D
         zsXSgbhFamugB9W29D9RoJI93kKvlEftOV+Sqx5BQXwPYemkCGnshUKXsTWbIsqEvx0X
         bZQX1zp5XI6xbDri+F974QFJ2CZpC6rlCnDGqKGUMnOeRLJOnfCc+W1WvbHvmIPL+nLS
         /HNmu/JFrUJIt7mJOr87GF5/PBpHUKqB3RAwOF7iMDxsfUlUPtCc6nlslHttHoiyqUEq
         seQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796697172; x=1797301972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        b=PRqzFhnE5J/NMtU8Camt4JUxa15trUbDCpZwRxGi9X1536o8bG1eatLJCvmZdha9bc
         HLoC2buSHT45vJPaMTwl6j9aEfHm7stKCTzhSOM6xuElIRb0OyW7HJPJiQYQ8GBfKaHX
         JTX5lq0fDVOPYyGaPhQ329vRv+ZbYU32QiW4mJ1hiYJwPsJ6iZOwZ2VrL2kzjP5nmjrS
         LUnN2bVVK+uspn15wjFf6uwonS1SdaK7TXgB+RQ1JTzlvnpil7zyo8bFvGL6xkClIiOn
         LOM2uAYb8I7u9mtFrim6Xn5Q8Joj2FmXuMNkYID5S1eD6F0a8z+DRt4Qh013USXyQTNn
         DeAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697172; x=1797301972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        b=ts5ZEn+0dLETTAYNI5J2qtSvhQ4t8Vs4u0pFK+89up31xUO58yNRUxa5WSqynhX/0H
         maH7YMso1kPtz7R6Xwi/3z7dhUPRB1B7U6RdpQ9vFfO8Q8IPaKplCrXl6q/un8FVjWPP
         T2tSMWH/NBqm0N+jj4awKWhpRLqXsa/ue+rOmpVrvu2C2B1+kwUkTH7acXwMAVQ6CVnf
         6IcnwPSYF9DWIRlXDNItjGyEdew67TqNOPmTc5XdTbZ+hn0JTekUtlEmstsFV58DXl6T
         r7x0kezJTv6ZXvUxrWrArpsjJwJ9z0agYyUs9e3NL6yPMgBYcfMqgZqOWmytKZBCSg6K
         uN8Q==
X-Forwarded-Encrypted: i=1; AL+hErFjTj3+/h7EifhuUPCdhLSlpRtDL9Qdmu/xSVayQ94C98GLzmYdBX3GqnC8P1qdVcjUUTLx5TU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/DMed9F6MSsvSMx/tX9MWKcXqV9yAvnVaADPv4JFDFMqmxir5
	dE+1kAUqPlzA3Fmepx2ODcZS7K5myXZ/hZ+7VEjMq4GJSykhSLsfRlKcYXGbfjnt20MtFKmX1C4
	n2tj5VSwS7g1jlLrf/Z3qYfHpXK1B0Bo3YDiQwyrDc1hw6OYEN+SVjCbDKDv9KZnxdCkpIJiWog
	zOEnPGvPhvnasyaiModbluUOYO4gHRWNFKhw==
X-Gm-Gg: AZFdTZeCaoOlb79ONYRr3fYvleFb2UxZCBMTWaNJ+QoHdptixCNBA/9HoezxWGuii7M
	sY6251xEV0nl7GJiKQIzF5gSr7p5AHoyC0ZkL2moCx5C0mVGTlgGDYOyReJ3B8J8j8KJq7Nqke2
	MKL9tdQtxjTUfB4Nh1UjnnHyNAU0cX4PEZs8XooM4mGWlfaQOgzrgCMuawFg==
X-Received: by 2002:a05:690e:1508:b0:67d:b0df:9090 with SMTP id 956f58d0204a3-67f7244c606mr4174093d50.93.1796697172002;
        Mon, 07 Dec 2026 18:32:52 -0800 (PST)
X-Received: by 2002:a05:690e:1508:b0:67d:b0df:9090 with SMTP id
 956f58d0204a3-67f7244c606mr4174068d50.93.1796697171507; Mon, 07 Dec 2026
 18:32:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com> <179664591192.3307.9932457537290365759@kernel.org>
In-Reply-To: <179664591192.3307.9932457537290365759@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 10:32:40 +0800
X-Gm-Features: Aa3M54o7-9odkulgQrKmR8C4bFcB42ajkxj267otww2p6vl2XPAup_63B87eITw
Message-ID: <CAPTcHHScMvdevHmj0iRavm3Fs754HLcd41oEJ7rhNJ9EyEtszw@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX13BZIQ/ZO18s
 6jkOicHKvyltfkFOUd2+t1CGHnO1toCIavpbRfV2T8W8Zcx/s04V303Oeq1UVdlRzn26Hw8dRC9
 Ru9A7QydB2jwQsj00DQ1C0yPob+YJVw=
X-Proofpoint-ORIG-GUID: mW_72N1l6mkQFP4SH493cjWokwWB-F8M
X-Proofpoint-GUID: mW_72N1l6mkQFP4SH493cjWokwWB-F8M
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b176c54 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=5gh2P14Abs8el6nbJ3QA:9
 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX+yJzpg1JeMtt
 +JznITH+JRFK2ixLfiVKLEg9pV25gFCQOzDz5nN1IMX+szSwHYP5JatDyC4d3go5XlzNiOeAjtd
 2STEk7CqnCrdKUNW7u0w4pKdLIrvb9CmVnssN68qSxAN8RI8k0dFdx50PkIYm9MYmzG5nwhJzlt
 lVpjNv/kB3IHuacpg8R+ivJ+iqW51pI0OmYwZw6yG44ps88pFM0OjtzoccMok23ZqqNqeOpCmlM
 IASYkW84CNLviSxpHX6cM+s5Z0FdlW8dzN3V7DyBU4MIyuPQ3rUbaZwRp5qXRKbnRIgVaZ4Xn08
 4UQOMnhFH7gSH+9mnsce55yFWoIjnP+qU7rF1C6oiCsPzF/6XuUQSeCGfdoRY5bUd0a+6QPSRIg
 jDJ7IQ1ovK/CjcYDT0sCHQEsS+uHh6ZgLvsDmSb1Lxyd7DDhRB23cL5sVc4kESdmOAPvotbCnxK
 2IVwCDnnzITxFJs9eXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080009

On Mon, Dec 7, 2026 at 8:18=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

This change was tested on qualcomm SA8797 soc, the issue is a random
issue, it can be reproduced in 1 out of 500 power cycle loop.
With this fix, 1000 loops passed.

Best Regards,
Hongmei Xu
