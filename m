Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636099;
	b=FNcE8/XGNsctrjVLD5R1NiSoqh3QqdLJ2b2s+Ei38uafzMo87vDKpbvtNUv4pCloTZzz
	 ZPLMYGAYbyd1FOQmrQ6vGAvOK77JNTaN/yCWv5jnAAXV4hDkX4EYawH+j7+P5E/dK8gfi
	 2Ff2Ea8cam0VeCS15KBW35wNkTAijKyTpO/Os3UeFFy4Sfmo+LzwXX37si0JwXxWcGjEr
	 LPd6rZreqjO0JWbDeOrcgTG8dlfqmY0ghPV7cNqF4AjqlpNazp/sb9iuCoc7KDJXXnzVg
	 LAZAiUClGXNhrJ4cdrRoNWldC/7QvpsIu6cFVfUpyZsgsnNIcHfuiDunR6FAcciJtkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636099;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RZMwRFqtm7fhpw2v9cmnv3t6WGoLPU1sowZR00QJVgo=;
	b=VQqnj1asizS1CPHs+pCupzKpN3gqphzWLsPOE8+q40/qOIbaWwpU2oJGu4ze+orjWmY2
	 9OrRC1D/oMZ6jgV2urzsQRnZSG0dnVFKXcRCU6yW9KgovRNMvItaGU/uiBG+w6rc1Li56
	 MVdFw/Ra5WP6PBf9dPuEk+aclrs07JNjXG+DbGO5WMbIHxFWBR+Fg8VV2AMqswd6TLb9F
	 GFcvzfac9D13PV5osHou0+k6ryBaLUl8nuJYE5Eiwki7fWJ6DSj8Xy0pl8lnY+MpmnEYl
	 /nW8h4+UPNn9ygiRhLFT3fFczI4io5Bw/rohkwxiRqRFG1PA3RsqfHR6uiKuEkfsipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIZi02OD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZPKUSUv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CC1606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CC1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIZi02OD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZPKUSUv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9mQGf3737975
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:08:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RZMwRFqtm7fhpw2v9cmnv3t6
	WGoLPU1sowZR00QJVgo=; b=cIZi02ODTxs2An175Bz3X3C8sf7wHGyDNdhM7Nfj
	P1dIegokFUsjlPwiQRX3sSuJ6VzA5JbATQnmeWjfg3URE51U+kIXQ8uxtoZBW4qj
	lqlPNi9FPmaAZMavw4KD5iU5knTZUHMWRdL+af5QBDvtSLc5kegS43yx+bxkoxi0
	esyA7cLZDDUne/aqEiSSZosBupAP0Fa3G7/qzM0LG4XFizLtlg8JaeUaRC8AOawO
	KVszqBC3uS8sPuawhQbjIEjVZA7CGReKGz8ShMszHOEz32FZ8UEX4SibB6QkLfTR
	MAQ8lKiYi1tK3GpsXU8JswVyw2Z5BQ+WP+Mv7oVRDR+zIQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevttpf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:08:17 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd66551e02cso8386687a12.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798636097; x=1799240897; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RZMwRFqtm7fhpw2v9cmnv3t6WGoLPU1sowZR00QJVgo=;
        b=hZPKUSUvQN7L67oT9mIOe9WltvTY7GenB/9mXbGZ12UKW1ByOua+qIehDTPizzvKwf
         Lu4y3z5EfzCEB0ZDKl5zBotGhMT7bM4PTLlX5s92LtCMQtlmmKL5oHS4KCxgMBj4xM76
         DdDZQGmzAcwnckgQ6IaVjvRoslM/9FlAyNe28n96Fy1fB98v1rrjluhGLqd6l1k23b5O
         CSjrZuZHvSJzic3WmCkQWUdjvl98r9Tw8pvFtoskrck3DjScq7f3jzwJ//sg8Mn9Wi8L
         upDqwSwSCe79heAWnQtErjPvT81Yzc3uIk+c9MIhm8SNy7rw+v+sVkGV1Poux8gwsRy1
         v3jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636097; x=1799240897;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZMwRFqtm7fhpw2v9cmnv3t6WGoLPU1sowZR00QJVgo=;
        b=yCNNEIrLZXPyKomoCW4pEIFkii998c/SPOUqDuiNvW0Bbag9A8iObHZ57BkzJDdRcg
         CmhjG4RZhmHTmPz65VvGTWf+hOHkK1GCYiTEWx14QuyNci8HS3Q9DdnvwB1cW7/BP2r5
         gnDORtPYx++fRXpMuf1LsVhPrS8rwGP064vKPbqWANcOKX3VRI7NI2+VqoPIZuX4uOSt
         C4dMgG403c5cnC0EIpFzH91az0tIRJ7nwoIJCKJp/IoMbE0tLl3yu5j0OhVO+yuC7JYD
         s5vWPoJT5HP3kUUYh0aJRgEZOPIb/rCsJsjquiduUwSDHBpBOGIfsVaiLS9P+74mVvy9
         olWQ==
X-Forwarded-Encrypted: i=1; AL+hErHWqtFO75pYkNDVY6R5JKyqkdRzJ3aHwM0pfSb/kEtZcp1ZZP7bSIqVFTk06hOAViaGof3k86I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+IV7p4J7alcaLM+R9a1CjZ5N8M0Eh9e0Gm02EA263OfOVccKJ
	ikru8UiEdPj+Uk1k8CZECH2N9h63DSSxM8gKL/gvQR81HMam9j9vMVEZ5i2UstDToSGXhstaoVM
	OCdBbW+eSo84/pVg3Xz7/mAFafonBRDUkf5iDNnzbm+8iExO8SZyI/rd0M5c=
X-Gm-Gg: AZFdTZd3U+MDUgdszsuuoBPQJQ/waL2rgrOoHSy2VfazoSW+d8f+N0zMSQw4bQBq9sE
	8GfrFHTmHCfkBJW8Rh3OQPivqPIGx9E+JIq8mFoyOMchu8MQYRwwzkGpAKIGl2Tm/Y5zXdAulWL
	yZ/Ac6jSAmdaghQ8mKVGA1bQK+NlAQZC9vj81NJMSW9uTxq6cYT/AtLwm+unuzpuoTLJrn32+0p
	JsAKz+2SeyIpEMwbjUjg7kRcnKk94Wk4NZgMu8DgEKk+9kfxoOfVb3FwPTiZ6CuQTZB9ebq4C7c
	U+3YsYMCaGpZDW7TEu2STHLidFVaj4ypAiibuB+X4GhjYmw9e71Eq+puMMJoX+TYSr3uiYm+Aif
	60v/pleEMt1QTjgKn2ORlXaQPSEzqGKiYlmPr++FIlk2wWcQrd0ZzmNRPNyLnMJHGazCnUeG/aE
	KNEX+l+UcntTrZTPzFj9DP9BY=
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:43f with SMTP id 98e67ed59e1d1-3bc0bb70779mr16611554a91.25.1798636097141;
        Wed, 30 Dec 2026 05:08:17 -0800 (PST)
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:43f with SMTP id 98e67ed59e1d1-3bc0bb70779mr16611535a91.25.1798636096665;
        Wed, 30 Dec 2026 05:08:16 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm52882170a91.14.2026.12.30.05.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:08:16 -0800 (PST)
Date: Wed, 30 Dec 2026 21:08:11 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org
Subject: Re: [RFC net-next 2/4] net: phy: let drivers declare Clause 45
 registers
Message-ID: <azUCOybHjg6RxXbd@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
 <20261225035510.1254120-3-shengchao.guo@oss.qualcomm.com>
 <10a04062-9ca4-4700-8937-915876f61b0e@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <10a04062-9ca4-4700-8937-915876f61b0e@lunn.ch>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfXwA1+8zGUBQai
 0vxUzxuaGvT77/bsTbGaD4XIvNfFmA5M2Ex6o/RDLjr+U5tmUxBIINNWQuCvZmKzNAlu5zrN9BJ
 5zZMNr0BZeUDAtS7wZLgrITE0JLlDp8=
X-Proofpoint-ORIG-GUID: 2gVmWHVhCDJwadd-tGqii9IIY8lC3B0n
X-Proofpoint-GUID: 2gVmWHVhCDJwadd-tGqii9IIY8lC3B0n
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b350241 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=V8C6DlwW7EQWtFq_vfIA:9 a=CjuIK1q_8ugA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX8XZGvoJLmUZd
 iT64EPwvFnMHFJiwXH1g4dyoOsnWOVcgtDF5Kzd3E+JQaicAuV65sMGuWoikv/RQ6Kkw2wALTD1
 v4bY7goqxJnjZRybMBvGyKfTzX1/eTwULAe2E1Epgzlu//CwGrs+6j7cOaY5g0T7XQxOOYbae9n
 FNXqgADtEGtNp2Qdg1X9iJlZBZwO4fOBj1EHnOk9ozusVnLDQeOdWXNKKM+a5rYsqrC0KsyF0QS
 27SlR5mSdnTuE7+hc/TFgApLP777sZ43mazi4D5uwzkVmKC/fXeSVrl+8MW4rBwlr2DV4Cjp6Ov
 lTCfQyHk1oqQu1f7B6hNFZ4HPSERhYjY5b16ACRMHnZoOd1i038X1Ehzv4snZmr8f+HqvxVnB/J
 KJszzts70abMBZTOA5f6ktRLy6oDRYFZdll03Iu9mx6iDurufzTddzz2KnK5Jxz+dyACNMz+uY5
 5nznJZYNM84cJjvQ4lA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300050

On Fri, Dec 25, 2026 at 10:05:00AM +0100, Andrew Lunn wrote:
> On Fri, Dec 25, 2026 at 11:55:08AM +0800, Shawn Guo wrote:

[...]

> > +/**
> > + * phy_probe_c45_regs - find the MMDs of a PHY found via Clause 22
> > + * @phydev: phy_device structure whose driver sets %PHY_HAS_C45_REGS
> > + *
> > + * A PHY with Clause 45 registers found via Clause 22 has no devices in
> > + * package read at discovery. Read them from the PMA/PMD through the MMD
> > + * accessors, which work over Clause 22, and if the PHY reports a PMA/PMD,
> > + * set has_c45_regs so that the core uses the Clause 45 helpers.
> 
> There should be existing code to do this. Please reuse it, refactoring
> it if needed.

Yes, this duplicates get_phy_c45_devs_in_pkg() and the tail of
get_phy_c45_ids(). They are hard-wired to mdiobus_c45_read(), which is
why I didn't reuse them. For v2 I plan to make get_phy_c45_ids() and
its helpers (get_phy_c45_devs_in_pkg(), phy_c45_probe_present()) take
the MMD access mode from the rename above and read through
mmd_phy_read(), with the bus lock held around the 13/14 sequence.
phy_probe() then calls the same code with PHY_MMD_ACCESS_C45_OVER_C22.

That also fills c45_ids.device_ids for these PHYs, which answers my
own open question from the cover letter, and phy_get_c45_ids() stops
needing a bus with C45 transactions, which mxl-gpy can then rely on.

Shawn
