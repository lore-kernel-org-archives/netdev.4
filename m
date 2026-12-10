Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873279;
	b=Brl4qAZH0+3BP0cfCrSxwq6XGe6BeICXaHguYStv9VvhjFdQC9KO1l3hRfS3NSyh5IgK
	 UdqvjmdzHMYKFH1Q+tyV7AqoBb+DKMLVoLeirZmO4nq9TchMixjx4qxPiaZQFIqcSYA4Q
	 wEbB+9YKKTpoU+DHm/adY5q06+KrJGV/ZMmBN1xSpoq4vBsLu/RLeMPtZKqnsRn+sojuM
	 XyBmGhDgoC3xJIHrAFLkH3PNGHSqmQ/Tw8G5xsaEUiGX3IAa4jKJQg+6Nb6eWpOk+mtfU
	 JyY33jAWYAzIst50vuoKsxVKS5zumowCmVJdr52pRZfiH9nL/huOB9M4hNdKTdAKfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=wrJq6LUmH/sg2z/2Ru3hwPmm325oB/PIIzBM1ZkModQ=;
	b=LZyJhMcwcolnAgy+vmqRLIKPDoT54kidV4hUnK8wsW5d2tKdBAT2QoS6okq3c2zLSsHP
	 alNE3/QFQ8u/cnmXu/T3Gp2PPcKRjDe9hcKCPBj2LZ73E3gSiAUXBvCkyBNSNIw1oQhPx
	 Pty2OJ9vgdt5ZrcML2hxcp59lYc+bmYXSoHysEq7tkzviTOjVhBSiv2NAe5P5cCDiz/25
	 UxUMkXJCFeEa6MSVi0sbzwY3xdfa+EXI+EUWNcK/kKX4C5fuEI2nYRk4jdK6o1sWxj504
	 XK4lXj/WMLh5+W3z1+2PPl4IsICsFF8XbyhpLLE/eNV/oeH+Vqx4hBshmuF4muApZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=d3MYFgrD;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69735606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69735606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=d3MYFgrD
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MIQ9x1534598;
	Wed, 9 Dec 2026 19:27:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pfpt0220; bh=wrJq6LUmH/sg2z/2Ru3hwPmm3
	25oB/PIIzBM1ZkModQ=; b=d3MYFgrDov9awYss8TQU1a+M/0rQ35uF9CwzRGmcR
	hJem6oO+vjH+oBtj68GQq/KQob+uDIBFS4PcoLrfU3uzOuHOKx99VUpmdgafFJic
	l0MmTPNF9wrdAjJef38F53n7fxFl8JObQEhIoLPLowFyNpTcbhiuKLG66rQOnsEt
	3Pvygfh9/LFjvPGPV3i/nMTHjp9TxJSJ+nZFHwz/H+09zrD9EkcYNgj9HPFW/Nvw
	eJJCEa99S12eayh5k6+zjP0F5XZd6/ACrdVfAIXlzqt6Div7oNZomG3FYWqvIAEc
	RXrXCWV0UqqWtROM1jJ/AnPICZaYWXnQYOK1WlaOn748A==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jffnus5ss-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 19:27:46 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 9 Dec 2026 19:27:46 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 9 Dec 2026 19:27:46 -0800
Received: from rkannoth-OptiPlex-7090 (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with SMTP id 3399E3F70B6;
	Wed,  9 Dec 2026 19:27:42 -0800 (PST)
Date: Thu, 10 Dec 2026 08:57:42 +0530
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: <netdev-bot+sinfo@kernel.org>
CC: <kuba@kernel.org>, <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>,
        <davem@davemloft.net>, <edumazet@kernel.org>, <pabeni@redhat.com>,
        <sgoutham@marvell.com>
Subject: Re: [PATCH net] octeontx2-af: cn20k: fix X2 rule in X4 slot matching
 all traffic
Message-ID: <axocLl1N5c86xPxB@rkannoth-OptiPlex-7090>
References: <20261210031941.1808953-1-rkannoth@marvell.com>
 <179687292581.3307.3970812657796962160@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <179687292581.3307.3970812657796962160@kernel.org>
X-Proofpoint-GUID: ZwAS_wmOjBWPaKPfag5a4gy4VjV-BWKj
X-Authority-Analysis: v=2.4 cv=E6BYNqdl c=1 sm=1 tr=0 ts=6b1a1c32 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=TtqV-g6YmW1Jfm2GSLaY:22 a=VwQbUJbxAAAA:8
 a=di0ATpxaisaa4VuMH4sA:9 a=CjuIK1q_8ugA:10 a=lhd_8Stf4_Oa5sg58ivl:22
X-Proofpoint-ORIG-GUID: ZwAS_wmOjBWPaKPfag5a4gy4VjV-BWKj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMyBTYWx0ZWRfX0AZiU8Ab6tx4
 7UOPAEEpb1dzRFho3GV8O/NOisXy2NPss7uySL7MsG4UFcIQM6jOHFtryBzCUUpwd1AMfyCyNRD
 klYlSjb3pLJU95vmFcDLK4BGN0E9OEby66acUrumZQPQEsy5U4pzyQdUAGSY0jpngsQ8ooqLiSk
 9S2Y9ZDGC5dYhPuWR0Hg9WZtfy6vX7+VdORyugHdpCPuBgFKDMdbDxXlB7eKBa77mF88e1YRsDp
 Wx90zzHz0+XWpIpKOutWssnJyBtHY4IPRzKFRT55Pv+vKzuNRCaUsSP/zR/DqgX3Gs7Vt8b9xi1
 1n3KZun6/g0D1ZPiy7IqOf0GwI2B1NMMl/BoxFDRFJDtpLCrgPcrgklCWcZNOE9bumGqoxygHX6
 IEIwByq8i4pazu6TTFI2zWl4Gvxux63vX5jpnGTmCZnRaOZrmrBpyxAnm4X2pyDRW7mW6dGTIjz
 eIxZnkUqpb4pApCQ/Lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMyBTYWx0ZWRfX5qcFJMcsi7jJ
 gv58E7wwSN6YxRY3UC6FBlp3fo7pXTAnC1tQt0pB1XuMBa0QHVMHC9N2bOMtzU/gWPOKkQR2GPE
 1DpjyL0Cyv5LV7Zi8I2qmAHcdjrwvMY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On 2026-12-10 at 08:52:05, netdev-bot+sinfo@kernel.org (netdev-bot+sinfo@kernel.org) wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
Issue is reported by QA team.

>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
Yes, issue is actually triggered in dynamic MCAM profile.
>
