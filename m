Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125332;
	b=5B3s97ymbF2UiTT75a+MgNATdBJt6B8RDlm8Gmovk0Fg5EJUQfwZe0SNY88QDo4IUQ5U
	 y6u4EbTKa2ckPekJb82HlBIXs+HJGKoAADV5Zn0Nq8s3o6T8PZSpwMXVSA5FiQC+HbbQy
	 qQket2gYisAuZILfQnA1peftO6SJjmEXNCn5tdZD2DdAaQDDpGZrNyhDjk+J10ujb+7+V
	 mwo3HQmz7WyPSop2E6ShFjKkq3WuQKLul/PFWxKdv22p0XVLgBDa0AcdgC3Bf2K7OxrFw
	 zZx2iLRZDASwkdLiRnibGQlIIM99TQjaz7ZPdfas3tpKCrmIG3rma6gxQWsV/fijc7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
	b=hcj701T9R3AihvbKa1s8HlygmOI+8JROWNPYns9YuKV+Fe/l/h7fdaMyjyfb2Ab0n3pg
	 Fc4zmSC1sFxgsTxcMzfXUnPIXN2GYUN/aKQ8gp3mP+Hnvdw02dBdYyMAFTSZIwtTshOOF
	 L7qbzqjoaUW9bYzgqdWvgOou8tjdvkSBOFlLBeDMZBNfq25cLC+brDeuFIz7ze5OORgL+
	 eLoSyWHZNAnQ6+/Oxv0LQmc2Aun2nBKVGm3cTwcrV7mZOMEa0/hM0LLSUXDyfx8RWQXJ2
	 ZSqFD7iwl6kL20B7KQor+yvEOEM6URKZPJArEa56BMsP9rSGxIwktb0CeWpa2xkq/9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TH43x0Cv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjPQjEXS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A48C606A33E
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A48C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TH43x0Cv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjPQjEXS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3JLk2701680
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:15:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8VYWb8ucIydJyDXAWgYL0Oil
	w3qf9ovfcd+jmAZn9zM=; b=TH43x0CvIiNhKCGb2dyjkzdGlD/Eevaujh84f7yf
	l2Jj4fDukEyjhzBVF+HkSNH8y2NXpvzKzbfH6ccyGOxc/S82t+2Ir96cMeIhSPsA
	jfOM1b2/lIj14yGWpOlN8xdKkhsSB3ynv3DmgBh4WdCK/QExHDwfg+2B80nYE4cs
	U8xE5EEcobNIoQHJr2Fi5PzQAbux/Xg0oMR3UYI624DxBuTl2JdZxvn6IRhDi9Bc
	SSDKr0AV5a1qkzDRQ3euuN+c5f7S4AJRZEATT5A857GfI/11BN2+VSttZLolpjd3
	iZzRn4Zw6LFkMhLqo3eVwMqhv6t4SAWXWjmVf18q4WCWyA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndgr5p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:15:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3823304eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798125331; x=1798730131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
        b=FjPQjEXSx7tnWip1t6mponwVRe6MB4LF448JzzqgH0qXzX4FnFRLf15LvlXd/1wpH7
         cH/lubTUDS9QyhK7cS4QMPcy8CEE17xjhqi9+9BvfSQGYwbhtD8ybFPuuUu+fhorCFMr
         uic0kdwWRcevwru3u+SwiPZoZID0+DKmxLS9h2jK9bxJEIhXSVFQq3SRNtf6Qd54aUUY
         AW1tEg9GxUoR8ezE/0rBBGOvnznyUu5zWjl2+LUB1VwvHSyfvtXFpJfX9soXvmue+bnJ
         EOkI6l8AD8HEzLq329r4HfCJt3SdY6PQ7pL2v5LskzkYxGKrxUAj84aP7Q9YP7PCo0EJ
         50xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125331; x=1798730131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
        b=KVmqxCm58cM3dJnBlHog0I916w+a8wc0TIpuFjfKQuTLNScn40Xx/yTPjjUKKDOCmV
         eeQTKlnJTSXVyaYTmpMjzh1u7C3zJbgLAX5l25tP2MfRmbClE0F7BcEDdvqw/nOUJHuA
         fH7uUWkbaFsY4RMGI3UCYG5q/twg4z5nGnq+4nKjXHSYZPvbFfzlbwKDdtzU9PrHqVY4
         yv28Pg8sJDu/kNjdZeqAzSTPQ6KyzHKp6XvEXkME4J1Jq43gbyzWnVrB5tJ/GhcMvwkb
         /M6oSl8CBoHyqIxJ6zHilJBJvGlOgV6AcRdeOZOQIzBSNNNVmx435lgRNHsLHsMkKHhN
         xE5A==
X-Forwarded-Encrypted: i=1; AL+hErFLFwqZLR/9A5FyP9Jd+FNnjUuAGkN+q5Dvi4jQmQTX1R4/F2hf6EOaXPnT6DgHSZClaKOID40=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgILNSxrzbkcYduStku7lGzfDeE6CBdReC30jhQe1uV9WBvsYa
	806mtUBfQmiNKe/M5wUAJNJD8LfOEtpHsw28Rb5zePxLIp2IVwukkKFRYF+o9CRr6uXdrjTVxZ9
	PyBBHVGqrZ3yOjcKSkF1c5f4CVac5DG2lSLEUoIkpDOQ1ecMcDUwyEYJ9ypA=
X-Gm-Gg: AZFdTZdofnWObh179P9SrCqMOUrGWvNJvYooj1SZO4h4DxFUpFEa50TfCbnJLAM4YEh
	HTZp0QiaaIYE/qU47wN/qAiXv9vOyrJmju0D8eJdXd1oG20MEn16tw5Vdk0ng4JfTZoPgQZirF6
	F8tfOIkaLz0tOfCHa3ScpShNeha/gpz7rnDGCLrzZkMdsYlmv+WVlagLy5j/MpAiuKskkwwHCAu
	6hWBosLMgHRsRGiCsEE0GGbbpguEi0g8owBX6/6Hl2xaJ8+QjoZQuL9Te3J0Uy6rEYPteNwUcCV
	gPj/WtFOncWbT8RMWXHVycit+CMKhAudiL8MM3FNeFLsw+e89jvcMd/6fxmA4+X1wwDZ+0n5K1w
	+C6YhS/nDrxUkgD5vQkSpgtv2Hl6wSuNwUdBUpJ3LtcYgmGbELg0mpHZ+3d7clv2gUciBpXjyNb
	0WOHrs2aU1xxlGQaTG8OAiAqnQ1Q==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr11974195eec.19.1798125330567;
        Thu, 24 Dec 2026 07:15:30 -0800 (PST)
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr11974144eec.19.1798125329988;
        Thu, 24 Dec 2026 07:15:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49606239c88.13.2026.12.24.07.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:15:29 -0800 (PST)
Date: Thu, 24 Dec 2026 23:15:24 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay03DJaLf7jjoFGU@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfX3n5LWbfJ96+/
 nKf0vATssNMY7Zfp89VIGFeR60CnZleHBicZkfzcNiPmX4cVJSy+UeZybNH8nmKQ1xNYhR9Z0rW
 VzhAyGkP5iIuprU3cHXGCXm8sJPtL80=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfX2mZnkzbWDd6t
 yf05unCQZj0NGQ+W2tZxJzshykpnZ9xEbM7W8x0K5nsGO6nACyzdqcHdDPDfDcdd6t8CFr3vvLE
 Ry6JnQEYut4teELzNwuj+DsBbjddXsEoOgzVl/oyibSlLDCC92JSe4lKS6Tv1Cu5piTgyVrfyT8
 7l3MFgJ24ZwdizY/SRAKU9XogbRwmmV+isGDQ0lJrXX7vIqoEvKl1idFvutjA3tm2PlcB+auWcQ
 Yd62abAjaf5KtxSSslP8w/F91Jkf6xWxc6oMQItDWT7RY07VjVyPNa+6Wf0C4f4C7ns/0OJS0id
 a/C2hE818Ny+CQbGTFpg6ojwI609ne6WiM35/TA8qtyQozHtST252hlyTyUjmcLw0AtKUTGLYYL
 lAOWCnejx0r3eC1oJYfYygyFJ3JzkkmmTsDI5M+pclhME8PmgIibB6sA7dKKbGhHSMXtNDig+w0
 E097UTmlEx/vMtcIs4Q==
X-Proofpoint-GUID: gMNElHLo1BpaE2bdsoiVtEhBc4qaGA46
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d3713 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=CSsoJzI2LgSZYhioXTUA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: gMNElHLo1BpaE2bdsoiVtEhBc4qaGA46
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240060

On Thu, Dec 24, 2026 at 01:17:15PM +0800, Shawn Guo wrote:
> Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
> AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
> misreports its speeds in the PMA extended abilities registers. It
> doesn't. The PHY in question was described in DT without
> "ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
> phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
> Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
> 1.11 = 0x40fc and 1.21 = 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.

0x40fc is a typo, and it should be 0x41fc. That said, 10M is also
supported. I will update in v2.

Shawn
