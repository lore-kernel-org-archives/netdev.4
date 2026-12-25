Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165621;
	b=LGw5kqDvc9tfSpRwPxAulc3+62n2ZNrP+N906FHmtOav+3GP42KNdo9/e5UM70IMTVUN
	 E01i9rmHTSWnetPA56FPFxsmTUqyxlQL3NJrB9Dz5yHgqUkpJYTlK2FLbxiYqdTTvMf0a
	 vQC6ly0visgv2SKaT9LhoZDiawmd6kzfYYrJNM5zdmX100/+vHK+W6Zl9WhVCDLZOmbP2
	 o+HvTBYklGLf22e0+QtQuFnhnMV3R8aqxaGfMlrYVa09v262zmRTOuHNLVa1xXgbR+lhw
	 ZdL3BpsoNDhVof1SlJNM6iZHxtlp4Ejly1Q7P652um4BdAwmymBxliwLiIK4kcS4H5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165621;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
	b=TutB7QMq12j913M1S9INxNrvdYdhy6X+OxLxEVeX3Tje2S9zJdsH4u6IaoFLwpYr0IgR
	 2tmxVZASctiztouYte4yqUV26mVnU3Z8ttzhvUi5JWigwbJR943GSdaB1fzsviilFFVGW
	 F2rCHT/Gzn3gD/RtYD6x0OecMKf62VRBVAzuk9N0Av4nYnOn4QVK70fszHzyTv5Br8ZAw
	 5XVFMQYzBnLqBy0K+puJ0E4y6tF1cnpL6Eb39bzUWk+iKAvNSb8TxQgdUNRdmRJZmj7T7
	 nrYXu4/DUcSPFgplYkn2c6rblaP8T0i7LYxBaJQwT0lTeBoPBP+ZN/cesXfuWJzXTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbR912jq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVKsdy3u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD50E606A320
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD50E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbR912jq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVKsdy3u
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0Qs5n3253747
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TnAIj9+nJlqkZEHKulXkv2gr
	SkUjzBz+v9wjcUeJL44=; b=SbR912jqu/YeqCL6TEgsXqh48aW9w49eRuecC8mM
	RTk5PaD953d582ExJ1YEfidr8XI3K82q3QpKGB3rBr3xIERO8E2L1KatF4pP23jZ
	Uo9jrtBtDIShaBeftTODMPisFs/GF5Vw1CR4fS37OG66T3JaliX6+9Dj1xMmaX2O
	ec+0yAG/TVxAf0bmzcjZWiVFalRT/CsfA3tCiRkGfQyc/9hM8k1Si1aA/Td40RUZ
	s4ZwI7pL7GH6rnu9PJzUEOmjAD3bh8Q16qVfL4nEEn21G6CanDKcGZdX3CI5RbaY
	a6G9Jn8hTOYtQMG++CFdYQZxDBFGuBSLxMAjpjA+8TcJKg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278a2v2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:26:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38d15a426ccso1948566eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798165614; x=1798770414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
        b=gVKsdy3uVz6yNb3THZcqzgtyRiB16rKaDo3aSz8oicbbT5twZH0VKDhtxeCqGdf2NZ
         ooh4HHG4prnx98Cii0cXBUs1NCKvZ/qIOfpzGUT4CPWCSWbBBNGmIEVjxP0iYRMS7TeX
         JCLRwKvH2Ogdzoy6pqzt2yiaBQ9NWqRIgMSM3FMkhwtlT4woOEA9YfpTx5VtwNOaTyx6
         6K+vVrJKvRj1/XhKvHDTO5R7VuY/Zm9tovGlCHJ12QhuU7Y6Vl/cfa9lyMENd0O93VYY
         m/ln3jkbcR8simKc18NuBlNgoM3RVZjZLCZRxuVmFqquNPFlRQteijX6xZ6GlhpKJXU2
         k4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165614; x=1798770414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
        b=OuKAyZJEIaqFejtDih7Me+d8zYfLunUw1GVwG77U9DDtFfZbtfXtltVQs5PT7eNgoN
         Cm4vXLILHRBMQ3IpFY+jn+7Qqm51frPCZzkOB3CpQXGMhQlxN3s9TUWGKveCy+a91Tw3
         aCQ3JIDMYb9mFsqqRwT/x/c3UlFuTUJAVlFrzSaeSZL36pzRIzZ7W1FhoVGqhhOZbvRG
         BoGWfcSLm4vHk0xVUOMlwXy5efcdJsHXaU018mjbxR6y7ixQKyThH4LC0s5dEuaYYeoW
         oX57r3+RYBYdqwykvmkYhSRimo+mvEmi9xfFB5rtPTmF2Eocj/gwwTYuUuz5cO/XrQJI
         DmBg==
X-Forwarded-Encrypted: i=1; AL+hErFyCS/uvTqvHkJCAykfIdEiqtR4XNENmhQp9Vitlpg9IeOw6oWsgfhI0spAby1pO2k/mQp3kfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnFoTgixMvnICuuKUosh4ISRO28VqSR4+f0eQuYrU0ufYIi/iH
	HGyghfH2GMknOJ2mxmCfQ+wV1GyNdyzKQ0mcyHRhcafTaXNAAFxquDjoOw0QzhiyhxavKdmQfwR
	QggrojbXWeYjDm3bEVRB0IRzIgtLgDYCWMORUAyzSWvHtdlJqS86PMnX/z2+eMJmk4aY=
X-Gm-Gg: AZFdTZf1Fmk0xBrbRUeFE81WbG2jAJn/HTVa5sAqNe8Oz4pNV9/OhA/7Afd4f97WH6i
	MdIwzGIdEnNrpM+j3zIUeFi4VLW4OM4e7ZY7GiYupD+D4zgIncAChslzqb+9QblwQ+8GFGdyY3+
	SMr6cdBCCn/Ui1vl0KfMqo+aZ2+CA5mk6Wja/jy/w5up9cRiMpy8AMIHQ9BioGy+HxK1EXIM4Gv
	N6VpUzfATVV2NvW0X3ozZOUt4cCishHmMGsVnoSJxRvcbljatwnYBe3lITtpBG3P8M/pnkRegPB
	wNZ3ksFDsbLEWqMTcQiwbnaJwSI6GfxHKWMYFDmjbUSzwN3V57DM2bQom9jSGUimh1fT+tZls/i
	4DN9EjcUcbHrjULCUhpBDTsNDrPlWVHJ1q8rzya5wfMxlBs5biQnNDw5FsxR+ty0nqiUShkt03u
	OyI4Qx4rh+gKqtYTfFdtFrJeBqfA==
X-Received: by 2002:a05:701b:4184:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1c9b7db1095mr9834387c88.20.1798165613605;
        Thu, 24 Dec 2026 18:26:53 -0800 (PST)
X-Received: by 2002:a05:701b:4184:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1c9b7db1095mr9834371c88.20.1798165613035;
        Thu, 24 Dec 2026 18:26:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm54319781c88.1.2026.12.24.18.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:26:52 -0800 (PST)
Date: Fri, 25 Dec 2026 10:26:46 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay3UZn4qcKo7HBT2@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
 <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
 <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
 <ay02eYwrnjBnZimV@QCOM-aGQu4IUr3Y>
 <2212ad09-a0ef-4c31-9cde-2b57a8043482@lunn.ch>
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
In-Reply-To: <2212ad09-a0ef-4c31-9cde-2b57a8043482@lunn.ch>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX6sFDy2fipsOI
 DdeQP+ImkLvO9L/Lxl8EiS0UQpyUtXhb71WicqAMGVNnoBGbwwYb5SrOJiABivwmDCTUMr6rKcs
 u9eZKTRDxdr1NEcpG8QScK85br8KaJr8klChjqN/O87TyrFALxIORpHTbgoHIvY/Ns89LvTU1eO
 8U76/z1cJ1Evtv65cSi3yuUmxZ04VN66mgk0kreElMoQzp9+t3nW8SULgFoZBhd8O6rPqLXKKPO
 QnaueYDyMf9FulftaQ1rYI5DcMNxfXEXHEgrS40yL0dRI7mcvEkaIADnA+W1m6N/5vWQq9Gr2sA
 TB6ZRIcUje3DREkuKJVhQGZO9v006CPWYu+puWsHydQoHQqjcM+DT0si/rhusQW5HBPUUjfif8e
 EzmLpbdKILVgi5jaBIb6n1iiJUrkiCklHtrv1y+rKviwu3BxqOUFSIu0Avt5ctHVO+GQaenebMF
 brBY+JQHCTLqjZGdzkA==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2dd46e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=3L59odn948ILZjuWtkkA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX1qJ7cuxdMp2c
 HRK+vGR75sFUAjf59QIcMCTVpzsEW1H2ywLr7bimWQuI5OJXqIt/12eMpzcG9nhM3/Bw6eSXOJF
 QBblaB9Nb9JU36ogO1sbPeUEhVKcuYY=
X-Proofpoint-ORIG-GUID: MmSeahjj08VhHfSgTHNKifFoziYDzl-l
X-Proofpoint-GUID: MmSeahjj08VhHfSgTHNKifFoziYDzl-l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250009

On Thu, Dec 24, 2026 at 04:51:26PM +0100, Andrew Lunn wrote:
> > Do you want that changed? If so, I can add a patch clearing
> > 1000baseT_Half in aqr115c_get_features() to v2.
> 
> Ideally, the PHY should indicate what it can actually do. Either by
> reading capability registers, or using the correct hard coded link
> modes.

Agreed. For AQR113C, this patch reads the capability registers.

For the PHYs using aqr115c_get_features() / aqr111_get_features(),
I don't know whether 1000BASE-T half duplex is supported. The datasheet
I have doesn't say. I don't have any of those PHYs to test. I'll leave
those as they are, unless someone with the hardware or the register
documentation can confirm.

Shawn
