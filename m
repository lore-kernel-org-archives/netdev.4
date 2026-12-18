Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609864;
	b=DhrHV+rC1K2nieLhHIN2hpOnwyXvBx+sdjWKVG46k44NSoJJ3Mmv//JvPfz+2wtp9COH
	 yMriGGPt8hkG/+8SK4S9h6eU78PqXEW6snGG9MptGdwJKzpP2ntaAWcCybvQo1EBvGqKB
	 ADCDydrDEJLsJhV5HMgbiCS9V3RSeNqMihzy3U4yL6H0xUIvagtWYDTiMWMJJ8l9Rwqs8
	 2HOP2++6nxUeJ1imQONo+aDa8j56T1eQU+YFKFQcb2vNFwDy2xapzUK2lbn78Nm4cuH/B
	 oOO8JiQ8QfSXEDHD2MJ1UtC6cc40FmmKuE8LXsTnWtBc9A5g5TKzRj4Jh2ATptRgJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
	b=Ru+2973BPLE6qV2z22E90r7Slx7VHvQcOJPfaFFnjYSc8JMHGDu0tSc2JEBT95C2IJkm
	 quqcKnkZ3XkD+j636TV1fINEn80rRzI1ZE5SEzS3kurKUZld9maUJWVojmBUvmR7W4p+m
	 aWcywoGH7NLwLWXN0fb/GIZ8xCotDBG6NEZofqP1wwMRlP6QrRA20o0Lvwyb3oHm87UpN
	 c20OJUXD4QJe/8UgoB8JClvSm++K7Cg6sdrVf83qAYuKut74A62ati4rH+H/XF1zqwhKk
	 OxZVumcVI7Vt1Xq7+F3aEG5NiRDDlYc3/9oB0/t4wYnixNmnb8b5rkcIYwZ5ZhUgShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="laikPO/C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcEQxR5V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF760606A686
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF760606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laikPO/C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcEQxR5V
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtxot755611
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OS3RaUChrOUs/v5hdmNPmaPC
	amWJjcVqzaDE0SfgK2A=; b=laikPO/CYr939XTt931PzGfwzGBKmRzF8j0qcxIY
	/6zJ7x0S3bi0G4il4FxTi1IzdsX8B9Vej56CzcIcSvvKbq62Q31scLZQoWVIghbS
	KSl/NkxhDAIUobWSMxgB28Ah5DN+bZjSmMv/Atcqw5dDZ5i6Bnl5YU2d7ncRjSIi
	DNBEbCGibpgIutKZQxOz++PYGfbM5Q+UBr26BDP4qfOaxBkpwH8zdEMUDm43SY4a
	QJet0yeepttN8Xtaw0o8h+nGOgMXOeEYxYhCJdhT9QGSSw/D4/fBt/pL/qtqJc2U
	8B/Ikk06S5suaRM36pWRnbU2nMWOfJ8hV9YNR4iTPdmljg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0rgq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so10872325ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609862; x=1798214662; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
        b=DcEQxR5VPlLSxiUzLcA5n62v5CrCkY2rf7aC4UH3UoG12sgT8YS0/dCEftnk6YHPeN
         fJt4Nu5UDbWWpadV+vbHOvMGH2tGG4ebvIwpb1UpmTagVoCE31qoQPeuLrnM1QWqHmz0
         CPA8W1UFNcgGfuCouTTURGXVGSvuqYObYeej2J5n3bMs4VG8SAUHsxURFfcwSZzZnLCj
         WLym36DZG5m3Y9LOpqyMhbFrfjuIMA85lpC5VRy+KmK9GM7Vv/3825aMmPl5Cvm3GZBe
         NsBeI2R151pZJ8TBHeHvBiIP6Z5Zb76Y1QcuomH6eXjp1Cxt+cvUP6eMEMbBa8IFihIb
         GPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609862; x=1798214662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
        b=v9HZj9CLTn8ijFJLxa4cvpCyvQjPz2/VfkFNDgz8glWKu3CGzUZ+gKzgAg0IuBTj/f
         fPW5gqxW+XFE1Sd1ybRGdmtg0R3AhduQGiLFxFtRe8iYt3HEnu2uuy6Y0DQX6xZXVSKV
         6FnVhokHGoiCdD+qshX55k4qmlY/8uGxOQisYtHZcKg8dVY4rU1m2mEFLMSN2uXQ0Ywc
         8laZTUWWkDvo2jd3qP13Ao+VblEjyQrt1kI/q86l+F2fWEjyoVYpFpyZ0Je+D6Mqr1RQ
         23NyjlPmMo59yD2xoLrGEjk5CPrK0Yv2WHOQGUqiWOv+WjH5OPW1K97F47j2uvoVbwZg
         8USg==
X-Forwarded-Encrypted: i=1; AL+hErHkpVZO9vmxRU3Cb3T7DS4cWRbVp/Y21atxhQhyUlRqUtbWVtfJ+0GVyj55O9gfQ9X5CDI89dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtcXz8z1ZeDmN74g9BJIMQj2sWc16O5qa/q5iDu6vvkHJBKSkU
	rpiGkKrvplgWJ/xOIYjZfTPhTY2LB/cXDG+c49Cj2Rf+wYZcujiUzJbbwQSQoKIBNLMnKqv0bve
	Rb0cMSN4J7qu2BpMHP93/OHYhxvpnoeNlOAMRtM6R2s98fQHFFaH3REy7uH4=
X-Gm-Gg: AZFdTZc8FsTGKyiqmhfUqdkUy9MYvFB1N95jvZLK+xxvPwQIqNpn9yx/yQOw60id7D+
	DSS8Z3855pmF5Q76Wz2F31EgUP9ty5BP2B4zAr54gtp0N2a+Ph+ZPkOlbE3lYB6eTKo9dlYo8fT
	TPOx9+8santutrAVwC/dECectk0DIMSYABiRumLvd1amICTce2rLbvQ7WfEJaulIzSwhnaOA/dA
	DlpcJA+7+VXy5Gl24vMKSEUxy9oCn9O5Wqh8C/JXPt//hxMZOnRozCsgOEgZLkTImh3hkp7Ayex
	WgIedFDmUF0lNFNSKTn53n0ynWxt2q4qGy0509I0Z9WRaOCNscL3Pm6FaI9cNGf2I2rDxcQ9IBP
	atUp1u2tA5ZDU+s+BPwvkfPw3koepaXDzqy2SBR+nFmpG0KMSyBkSn875QAuIGj7VkNsvXKnK
X-Received: by 2002:a17:902:e014:b0:2f5:3937:e5b1 with SMTP id d9443c01a7336-2f58079f21fmr2049105ad.24.1797609862404;
        Fri, 18 Dec 2026 08:04:22 -0800 (PST)
X-Received: by 2002:a17:902:e014:b0:2f5:3937:e5b1 with SMTP id d9443c01a7336-2f58079f21fmr2048545ad.24.1797609861646;
        Fri, 18 Dec 2026 08:04:21 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm103835045ad.6.2026.12.18.08.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:04:21 -0800 (PST)
Date: Fri, 18 Dec 2026 21:34:14 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
Message-ID: <ayVZfgkJGkwC8Cg+@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
 <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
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
In-Reply-To: <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b255987 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=fivwWKC0vpiR4hN2evgA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: g--MaMd8fpUZ34RahZdQcOBks0EzK-J1
X-Proofpoint-ORIG-GUID: g--MaMd8fpUZ34RahZdQcOBks0EzK-J1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX/ijZ5hgN/8sb
 EYE8x5USQVxYBMGhYP4n/XFpShQcXCDsbK2VN9DItERoyDNfUAcDWfX1g4GfxY8O6RMXYBZwWqD
 s1p706ZurxPEsSH3FzqmxEi7EuTv3Jom6k4C6MKoP68QydaxC4nDgzbBjvnVzZBF+Z6JLeB+KWT
 siljgKc+S0Kvj8hRlruVu9isI8iAuS0JfUIeqDk4Sqseq8Ii9+QPGhr3fXYudz8T2pPhOdoTapp
 yBqLHPq+Fqbe0mJ/yQ08ul5+4M5YbbaB7XmbDpWLgLWxB6rRsVJNA1Ni304N4KdOYBi+rXTSlbW
 n3MWYLqc5ZLq6Z1pLCeo/gLWUmO6BdF7wFJNyhbYixGUn0uogEQ6SFxX1pRqwyGpI8CmJAjcsZI
 lSUyJHFuEq2olsRLNYb+OxK8+z4emjohk6rKhrlIMmnmL6cYjxS2o2TaIze6kCyxvG1LRzv2Vow
 V25p/docAuUZkN0gVLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX/MkVsO9MQzOA
 82+vR4jTVExj1fnu6p8CGIF9YZnHIYaOCaPx4I4snmekp6VZoxuiqDPuJVMjTSzCsDXeWdrEQrD
 5r24xGTWP7vYg6/kHxuLvVh4K4nh8y8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180063

On Tue, Dec 15, 2026 at 11:57:34AM +0100, Konrad Dybcio wrote:
> On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> > From: Yijie Yang <quic_yijiyang@quicinc.com>
> > 
> > Enable the Ethernet node on the QCS615 Ride board.
> > Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> > pins.
> > 
> > Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > ---
> > Changes since v4:
> >  - Use level-low PHY interrupt rather than edge-falling.
> >  - Removed MTL config and pinctrl states already defined by talos.dtsi.
> > ---
> >  arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
> >  1 file changed, 48 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > index 142dafb04324..56a226906b6d 100644
> > --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
> >  	};
> >  };
> >  
> > +&ethernet {
> > +	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
> > +		    <&ethernet_phy_reset>, <&ethernet_pps>;
> 
> Wouldn't it make more sense to bind the PHY pin states to the
> PHY node below?

I agree. For v6, I will move these to the PHY node, and also use the
ethernet-phy-id compatible in it (Sashiko suggested and its something we
already do on other QCOM boards).

	Ayaan
