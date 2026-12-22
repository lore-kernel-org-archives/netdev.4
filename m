Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942912;
	b=wBW1FqxN4zcNtY/KFilFXvakSkd396Y2FCN/SoKi7Vu7ImRWywMxnvhv7eKPeSP2L4L2
	 sf9/SaZLJaXO+d7bca23m9I9D9oHRMpae6pfTrnbR0MRc4tGC4/r/6wh2wNJIBA20CjtJ
	 /E/lX2n3OXCRte1PHeNjSa2SNt3hlapZNSNYfqId/oREWiQNpeRKdNlAkMWReXS5vRVn9
	 FHhbP91oi1hYusYjefGF1uEciyrZj8U7IctvPLCzJ9qFvjkYLJMCJjAsW4ZEWWNWgMm1q
	 ZB0jq2kNAXTk6HxGJn58ZWw5cUqiRHQks+kQKS9jbGoGj8z6Grov36d87lf2RoKV7XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
	b=Hf+8Gal4xmU8Y842mf4uKZRjpNO4EXbeBi6HTxSRcxVXQMYfmvNvwsafqgEP4XPtuAHV
	 /aTFFa7LOGomOhNUuGO8zktCwmT4uDeGr0og76mlepr+jcz68rHF3NPcRHaINy4YIZNWC
	 xK32pg5G7XvJKOxKuPRKixFHw4xTobBxWODH/S5F3CS6V44+cI0ZGfSs/rdzWGBGBuNnj
	 XwuIQXFKiG6jHkKFhh0R14mCe8HnulkMze/CDwP9TJLAGc2JM7fFlWxUpTFM/5T3ev77j
	 YvFSB2BHKLkJ8n2dr8hssC37kKmVi81dH5FLqqIZbd5YIG7dx2+5av4R4SDpdwyyugQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbFOA6pQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69067606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69067606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbFOA6pQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9Bojq2187716
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:35:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PlPoQK3/zZZqUZwDtuS/i10A
	Z8dIgTWa6HRLuCU+Cn8=; b=R5p13o46B4vna9JWvbs6z4HxvT8Py7fDr7a16AXR
	eBtOKLGovj3HTJjWfnDgnHHmf634vuzSel5K8IyMamncPJht+IVd6jGRVOnUNPhQ
	5T8lsK1ZZWBWjQvlJwE1RpMJSXz/7OUx7f8T435lsAWyVZwSHNnA5+xyF496AhJz
	rj1jEVSRX7tCCge40AN2zMiXEQkHI3mCEI2GRvMTLLU+IZIk6z02KcBpaDvT6h08
	jTYSAkm6YesubSoNomu5aMKnCYYmAyf9lVJxB465jTnYABXux662zCGg97GAWUAE
	hMA1GQVWmWbYUkVLrHm/Exhy0mZSOeyGiXFkLWeoLGTZAw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc40mx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:35:06 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa9241cf0so451574eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942906; x=1798547706; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=dbFOA6pQYQs7EkUkLzyNRy99419G1p832WTnWA29R2PHBv3SATlNjpqUjJh2c80WZi
         suSFgm2VcEgX8c2mOojbZGHthQb8Qvv/+Pe0Gm+R/AFSRe6FWVDtoPQqzMtxN5ytLV+l
         g19V6Lkl1t04zB0WS90r64JWUpMtSNwSMTu0V1pJm7RHbl6A2yoQNOoXYRIIWKTNj6H+
         HcQSqzWEKmhokuAirIdYn4u0avdymYVm/o9lHVkmqY26BCK9zPG2RAJ1Jyww48Eoh3zl
         Vss4V9qDMhPIy8mRN5OZgsFRuPVHj3NUlgxoKdbdoUVbHx4ELQr7gXNgmz/BFN3kPjzQ
         Y0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942906; x=1798547706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=E9PJ+2eDeP3V0/8oMJRik5hL8Yfz14WwdkVYctjMfGwirm89a/as0vknNEGJQUWzkC
         1e5O7OT7eyk9IUQNVy6QQpCothDF8s7q2irnm+jvfASAVx8BdPzBye10NuAcOqjQFUsU
         8KWb59w5xf2SSDlTJcissvTkT2f2oM51ObERMOEgvlL5D16GW7qVckK9bPWQSj+f1ybX
         KsCCCCRdT5rAK96tQiXHA/5UEPEZJOzCaRc2Z/+9q2pCiV7A1srUML75A9AjyszA3opC
         9Wvs7GwNh0lAFoAFDWT8XArHleezT//DlSPh+VDkkvTago2tROGmvT3e7xEt4M227zf7
         tUlA==
X-Forwarded-Encrypted: i=1; AL+hErF3EHHGt+DHe5RYYumR0PGROUbnD07VZDFjGPAwuRPKI/5u/2sGANFLIxJWznlT2+AlGV/5l0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAz0Axu3RIzULRekd584la1+FDnaatF0rWBBg4P33Y77Tixcsk
	i9toJltZAqOt1hCIUGy82jkD2Itx2WGwq/+o9FFQn6qFaR43w3FeFfe1UDM0EagXzFlsZoOu9SU
	p9tvABT54R+S7UT14VhZ1+8g+Rjx+6noQat+eDy6yAuL23mrA2uHjYa5Srww=
X-Gm-Gg: AZFdTZfqtwqmwzghNpA9cf1M0Olw1DCxoZte2w9nY0Pi+3OGFjmpL804q/U3kmOIPKw
	5cvJMsRb3Q3jq9F5fa2yi2j78buc6K2vFxXSWcseyFCFylX3Z74eRDE1PFQR4Sq8w7AQnN8H/Wg
	9au1qUjSNkWSo4nG4vfIc9P030b7K6+6tjr2ydfh3Ko+KeMi2EagBtC5maSDpZC+6uisKOvu3Jt
	4HD6VEphsaWp9OANf33C/uBAJcAwg97gxQ1pPQwDyxPuc78UKGtHq89ZkorzDfV6XYnv+rieQOu
	agI1YdZzjPJRSRqXT8c9UZlzsk01uMYVpXH7p8jRF9nEtML5wvvdtgmn/wlGwAVP+U1mMJ0wAW9
	ZcthSL3SoaOw2Dk+dqVZibwYZszAREalW4vIchGPkVaO7v4AtlD5SpNs6IjxekzFnhbn0WgNfm7
	5izZFlgQXC1oUshVnyu/KVQn73ww==
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580235eec.2.1797942905563;
        Tue, 22 Dec 2026 04:35:05 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580155eec.2.1797942904910;
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm33149700eec.14.2026.12.22.04.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Date: Tue, 22 Dec 2026 20:34:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypubs34IxORgQzC@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
 <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Proofpoint-GUID: zUgpYKsaYdVTVG6cKsoP8fg8FJwUgQiV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXz9NON6awU5QI
 nJtXU/eH2iwadZsMK4KklxOSKrUQK22pCVu7qURN4/aRvJxfUu45e926hTFFbEGAsML1Ok07MhK
 TAUWCQD1yPCReCcjvOoUe8yAu3nLS2EHqP1I1BqFUPpNNHWhAIEVJwyGY5F60Njxzz7cRlQses+
 UEH5aWSPD7AFawTJy/5AqyM05tG9kjO/+NLW3L90EmQZlc1jawkoOeflo6ggMF/jcvvAWnX+YzG
 jIiiKNRhYANXFecTtqk1dXgop2d7Nxco1XzlQHypwRimdICv2jGNtOV3EuGI0E3LK5ijOftlwIe
 ClmfQTtod7y3dBeTqvYfItR6xdm8AOvN3WEEy2fu3ZBbwSBFWnU0S87uTi9wRk7X0qc75CzyYmp
 Tan6R0lKCCfDaHwLiRSK8ZC2xfoVnOKC6eEDIRagOL8OE+UmfdkVrjpiQCed54l65a6NNgJV0/f
 fp5xmHTH+ONDM5cmm8A==
X-Proofpoint-ORIG-GUID: zUgpYKsaYdVTVG6cKsoP8fg8FJwUgQiV
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a6e7a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Bd-a4zKhCxC42M69MgAA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX8ohHX52KZ/fs
 ey4mTkGfh3HwcorLwhPDCDCeTEkGYL1Qgs9JrOgeTp1McrvDECDgEmBhmT9ACmfRiTSOfkMf/U7
 9nRkgptCpjcoCXO1xREbZHXWY/IAb5I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220033

On Tue, Dec 22, 2026 at 07:36:35PM +0800, Shawn Guo wrote:
> On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> > Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> > DesignWare 25GMAC IP.
> > 
> > The Nord integration uses platform-specific MTL queue, DMA channel and
> > timestamp register addresses. It also requires wrapper programming for
> > USXGMII operation and an EEE clock vote for PCS link-up.
> > 
> > Add the Nord platform data, select the DW25GMAC core, describe its
> > register layout and configure the ETHQOS wrapper for USXGMII. Also add
> > the platform-specific loopback control needed while the MAC is being
> > initialized.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> Hi Ayaan,
> 
> I've been testing this series on nord-rrd, where eth is an AQR113C
> connected over USXGMII with in-band (Clause 37) signalling. That
> exercises EEE, and I'm seeing a problem there.
> 
> Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
> XPCS receive path breaks:

Before 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C"), the AQR113C reported no EEE abilities at all, so EEE was
never negotiated on nord-rrd. That commit makes it work, which is what
exposes the problem.

Shawn
