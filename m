Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636158;
	b=ROhH8htjZRl3n5bFuHu9+91KuNXQNsQyRaVMOKA4mUDtyJ2LXRd7sg2yibkrLmCVPEaX
	 xEWwtt4Xk1gKO8kDOx0ycFLbAclug4CkGJ/i1JbXxofmBo2QHVP+68eCS3BhJQ2hoJpDV
	 Nh5tEsJ4UiIVAetPVGtjIuG/7srp2fDSR78CEFEk71rPs65qpHCScLajCyprzkuP4iLnl
	 IGsOYStSTM4JqP12I5VILJYI56+l5kS8goB4RRLNLy4OgfVrXGcmF7+kK2SIh4rSNb5P2
	 vnwnfl3i68FlLAeWO3ept/DdUf7lwXm2tUwonWKAGC9spbEqBN/h4HFlcfyDRW1xPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1TiKxMAGRkQlw7lsRUEcV73sQE/3VScQ0Uqt8hEe9KY=;
	b=LDBawEsOxnhRgR2fl9fqGwLhpBUQwoSEKkIZ9cXWX/5dJPHRt6rkO0P6QiDnkOWCeX+l
	 BOoH0PWHNYkS2TwhWsLp4VxiMHq964zjwiLknoO2C2IBUycFX+ZXualng/T+5PstdxJQC
	 xsDi8yj7ORHxfHoasApN9T+/RVaFNOcTuVwH0osSQ0PiMRRSdR3YwFi44GrLbIlmvGg73
	 iS/G8Ghz7XZecE6DIMsopNUhA9duRJ5yi3VrI9oGS+ptcaMaUEYVtVmjV5WT0hPngiZGh
	 WlA4N4NkBW5f0S7QffpmKdC9io3tHmb5XHLhb171UZx/YjTTKIoFJMgbgKzDNDtCe4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jz2OBFrO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmuoecAj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4194B606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4194B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jz2OBFrO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmuoecAj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9m95w2489916
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:09:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1TiKxMAGRkQlw7lsRUEcV73s
	QE/3VScQ0Uqt8hEe9KY=; b=jz2OBFrONlWZ3XbiB35q2jpxvYXF1G/zRHrFcCHu
	2GzgLxmjZlqANIDkNzdpxWMaS4saH1g76OKvCNmLInqzrN7F44KAR0W/ku/j4tU3
	ukimZSHxNBmpxdkChOFaaEEv7Gvhmr1sMIrlxhs7p9iNSBr0YnoNUHeUiGVecLnJ
	Y7Nmh6gC1d0yzCVk6DAEmj10B2l8nwaFYOrw/HQbAsLIrMKOlBIcZZheVDzpGVsz
	ME6DCSa9WSEN7mLIXqtlprkvQ487cWVBGDDP5MtfN7PuPXr0cgGpauxGxDB6BgWc
	51gJQev3IlsSTo6svs2Xv4KXAeci3pSvDIJt28zJqHrYxw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5gvf3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:09:16 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7b17fa68bso70318445ad.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798636156; x=1799240956; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1TiKxMAGRkQlw7lsRUEcV73sQE/3VScQ0Uqt8hEe9KY=;
        b=gmuoecAjeXbhzCJSFKXLgq+3heiUVm31qDfdld0DSr2e74C2C6sIodh1ZQSZi27HqK
         WIRvz3QkSMMDb8dhSjY2pAgXoqXGq4vy+UeEH/C0Z0QIB9xwoI1ld6zFZFgSuxmFcEGI
         SHOypQl+Zt/8Bq3pS0xKiIu4fY9OwLrSajQyVRFWg0Pop0ICXD7/ABT1EDNH/m6M2eTt
         B3dJD6MOML0MRx68j180silsB46Pk9aovNtgn6XFOvxJHlQibPKNq9Sq8b74oPa96riZ
         Qsy+FRAxEWHTwndFf6kqn1hHzcbOAguCRqXIlWcoL8t4XdjIlrajMhpOSxGZPs8elfQ0
         4/VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636156; x=1799240956;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TiKxMAGRkQlw7lsRUEcV73sQE/3VScQ0Uqt8hEe9KY=;
        b=1TuQrRrAE3yYOUlnqVTJ/ctNvIkT2FwppeJ+9WK5cbf0cAhY2LN4GlwheCOR135Qbc
         wtj/4FD4wq6cbNqcHRYSsEGiXJ7ENhyNbRxIRnaTl0/gflN/2TkAwNi8eJvHeq36geZa
         BiZHjSJzwk7oMOKpKH0sX813lEJiGnwI7bg8XIafjGkQGmJeMecaYO9VZcerXCrAQehr
         iHzHL49mM/kMh6D/b0Xm6KowZXKs8VYY5vg3LFK9NzNkwIcbywChkR2sPQdGSMTDVrid
         38MHaWJOsjcPNmBhY+WbIFVi5LEIgudt4uG9dH6B73nkSlfL1Bbe2MyhOo3+VcjXmoF1
         qfNg==
X-Forwarded-Encrypted: i=1; AL+hErFvrP/Y2XyVs03dNtyKBOlodQCKEJkgxMkYE08JcxI3vm1Itm5Yqhzh4Eq/8mogxilGGo2eJKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVGe0pU9mx2R2Upo8MPwYk31kmVmlDy67uHg3Z6/l6sJ18GFFR
	cXsF8xULF3l6rJJLP2bS3sg01Y8VVaSL7I64P4Iu1oZXUgmYii1l28FFeSSUj9w4d+ongqaSXsW
	V51uYGuLAuSKpxFrmgZsHe6R3vHOTXgA8M4WQ3kaoDW1Y1Ck+Q2bcS929sAc=
X-Gm-Gg: AZFdTZegvOAQIzEDy77Tc733IfZp5MZX1x4IJ7fOjFiyHfa8nurnu2u+gv3ImPA5Hbx
	y34f13u4trp0c9DFCFDCu6N1mpy2HQ+wPvSVawGP1cng+Xkc8hAjxQgR/TXVvAMHVA8js/RvogN
	5ir2rBxX6nz9E4vbQHixv7shi9ZwhxbtcqDNTVoYAhAkyywcLfedOgeCrmV6C+DWsofFqASbJ7k
	wOhqIw3nGZfK1lM6KrGcdUmBHctCDfnwz7s6VnJeHFUp0p6aXJrHeAXZmCLKeoztxyBYeSB2sHZ
	TwjSluYEf353V1B7V1nzh9jO+pBuUInJN0bsCp53fpiFo9GrPcgRjE4l77efuI0ZvStXLciJ+YW
	HuxFYzxJzgJCTqL+osTK73Gh3w+rIldYV4k3YhH0Jc70ddDyWYh5mNAVn4fRt6jjjcfOnV4dHF9
	SktH+9vGra4tKdonQ07Bb/s/M=
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5193 with SMTP id d9443c01a7336-2f88b375222mr3020915ad.29.1798636155987;
        Wed, 30 Dec 2026 05:09:15 -0800 (PST)
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5193 with SMTP id d9443c01a7336-2f88b375222mr3020765ad.29.1798636155531;
        Wed, 30 Dec 2026 05:09:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm176478235ad.44.2026.12.30.05.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:09:15 -0800 (PST)
Date: Wed, 30 Dec 2026 21:09:08 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org
Subject: Re: [RFC net-next 2/4] net: phy: let drivers declare Clause 45
 registers
Message-ID: <azUCdLNVq_UUT9Em@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
 <20261225035510.1254120-3-shengchao.guo@oss.qualcomm.com>
 <7b563975-771f-4ce8-8c48-c204ae833488@lunn.ch>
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
In-Reply-To: <7b563975-771f-4ce8-8c48-c204ae833488@lunn.ch>
X-Proofpoint-GUID: W6pUxgi8WKPsihzUd8ArMl4huWxgSayy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX11I4I9Ha49jX
 lVkbtmlmc+JrTD73EPwPrgL3IZI+QSoepyjBqapTCbhWAzTvJaWAKMGMriWIOUJOJ8I8is6ZgVb
 3zDYALPz1aOMEVH38oXKwszxBACZv84=
X-Proofpoint-ORIG-GUID: W6pUxgi8WKPsihzUd8ArMl4huWxgSayy
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b35027d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=WbNBOzJEkXxQ98qQyNkA:9 a=CjuIK1q_8ugA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX1OI0G8SZ/1Di
 Loo3nd7yc2b0OhAmDvWN/h592HHYhgWC6jA73tiPYVYcC+AwlFRl78kpDWcVyzWrpY9VJw7brPg
 21QoRiHeANBGbam204oL/6gR5e7f8zRAu5P7cqdnva0HC36t379N0wvBE/0rD4ymqI7mftKBAP1
 wrSe58V9SoKoeEl96bJvJV29meKlRigvNbyh1o5xpijxlMIVmbh690/YfXhGKybGc2yquTCc+Uq
 Tv5+XnalEwqdHU1R6SGnaVtan/JP2hsy15jW0zX0QU48JokH7gtP0Nmqek0s1iHSYtN3o30bwTx
 rbE9oK5Tg2WlpMJSnLshOysrD2Z0zWxAkYBi92b8jnCUW4H2RfhinQkqDpXtBmIRef0LUq7pxAz
 kP0k6StUcE5ooDs52J6Mxg767+EUUxZw26Qn6WDX9K8i9LrbrI0kRDaXCbwf63FV9YbWlGOWdTO
 8QSSKutnNO7Bnz3Lmvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300050

On Fri, Dec 25, 2026 at 10:06:39AM +0100, Andrew Lunn wrote:
> > +/**
> > + * phy_probe_c45_regs - find the MMDs of a PHY found via Clause 22
> 
> The name is also not great. This does not actually do any probing.

Agreed. With the refactor the wrapper goes away: phy_probe() just
reads the C45 IDs over C22 and sets has_c45_regs if a PMA/PMD is
present. If a helper is still needed, I would call it something like
phy_read_c45_ids_over_c22().

Shawn
