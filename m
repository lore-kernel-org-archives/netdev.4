Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770276;
	b=v5aVaqmRa72NBf1gX4y9Cp8Xyk4QmLzFI9WCEBKhk2B+draAu1wG1ZYZM0Q608PvchZo
	 4WapN3c3T2IqQEaN65r4BNz0qkffURiRtKbX/sgD3/2gbcMGwDxI/s9d0tSnIt54QLIYh
	 QBckttW+0ZS0ul7/u5do6K4FhAvIQYl89koPFuKm1eST5M5ChFwa4BKqvdnjEMzHK1ClG
	 yRymzT4rWO0nPjZ30GOpExVxWMWZ81wzBuA+gDppzfSFM00R/JrhoZN3UAa1L9ezTFzXx
	 smA8FW/Pha+kZEqAGUUZ3Vzum5qFtzANXVCLybVeFtNhrXauc0OOP31Hbtr8VhgJzdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
	b=viaG0Pp7GUm2v7TAmikZG2ucp8pJhOcVvB/eqnRug+K8rpfa/i4ymYBMBai2XS3ICJrC
	 cy+8HRx1eyd+KsNZv/0JW4bu8M8eXlHSB8S8Fbk78MIJPjzE6F+DbMaTVx/LTdKmrMb2E
	 TBW5LR67SPiJ3vjqDJJWCkxo1Wl8DgcX2uCyzXKEju/vAM2GqMWGAvPxhT0B9rFUlXbrm
	 gHscB4qYkknzW3EDs6vVlYt0xxldlhVHNz9unA+BYyYArstHmCejBJQy2hRvCtY4ST+5X
	 teilKgSI8ZWKey7ZWMxExX1yLmBVkS9xXDeoqY7XohqKx4W6PZU603ugZ3OSX5DDjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYTh0MzU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ak+6HZ4o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43EB606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43EB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYTh0MzU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ak+6HZ4o
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9r1SY1915381
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:37:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=68Q98e6SZcP4oBoaWAAg24Sp
	/ofmKlMToOcGkOpI4o8=; b=PYTh0MzUrU1eXZTdwKDc5oeg9odZIfgplqn4hd6U
	cCnPVUqGQPysWWvni8inUnHfrQSJI5M1bH5LMHDQ2CKo1JSVanY7aJYuSujyFEzP
	q8a7gDNE1YInsG2Q7w42EUv5qm16O/Unvj3IfBkZF1dWX7hgx9EiJu7TdUsyiUbZ
	83FutFfljVf6Z0RbofZCl5HG+lFMnfY5HYYWQ/0f8LiP+jc9Po1gIDdYHMuEC2wP
	/VAryc3Mq8BLz+SKNXmy/R2L5jrp+JueeQY7DTjAhtQLQoQOqSnn5nLE4/pPBsXO
	psGp6nEuFTfnrxE/qSHxUIkq5b5D7W7px6WtZRKZjie//w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfaysg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:37:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso5243399eec.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 04:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797770274; x=1798375074; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
        b=Ak+6HZ4oesXpVQ93sYSMdAt+BlLvpAkO7iMTv/lVz74NMCEqbvp5BzLV0pMw/IpLMe
         SLgky5VLHjaIUOFIopw9zK7sUwQrx8SDNQ4m/32PlCLbTKt3Ump3Y43hcZmh1LfNmH9D
         66fBK3f6cJoI0avdXsqmAH/PUXpmXq65uaNaAKkyOWIsZ0/qez2+OWt72eowiBJwHyA/
         o1SiavVj9S4keECpX1AcR05FEawRU8IR7chMkMbJPpcWMqEJLX8EIDDvmf1pgT7VYpey
         U+gO6JOxgcXwSmuw7rnCqFO+THNcYq1en67Xo6Wd9uM13XC9FVQ2n0Z7IAOTaio7h4v4
         ySgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770274; x=1798375074;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=68Q98e6SZcP4oBoaWAAg24Sp/ofmKlMToOcGkOpI4o8=;
        b=n9tF5YB/EWyjidSiftHGCVm7xOrhXd3RNQV76zqas7/xE4fTFQXTIfl8wj/oxy3pqT
         22iAAG9e8V7uScV7DlAY9aVqS+c3TjlHbeA07D/xMG1VkIvQKjL11ubufTR8O5jK7+tJ
         74j5DlgRHPQAcaQ3tUONSYiXt+vB+tmbzBYvStp1OOfyw0NCFTn/igLmkND0MO2obR0v
         aoicQK6qnNyzKhGy6GQ+mp+sw1LlWudW309sVN8uZOz1QiEKhj042szY136As2ZIbahl
         UIK4PV0PMvBpxOYpk3tgJcaubjVOWuOP9E8TMpppJpd8cLToB+iWKd58t0idEuI2kWLf
         EF7Q==
X-Forwarded-Encrypted: i=1; AL+hErFTXeon54CfzXxmree06yWZJVqCENkDKJlfQR+4SGRTZ3+RfsF8CRO8573DsGtcuPn2lRE6T2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL+J3Pa8hZGBOemq9V1OMTd9AarctZf7lWMbsQG5kGGaeGCtqE
	hbLImSxDTRZjDYCtrvq0tTRGJI1YYbqmI5XKcKite5gLBlyclPtGpprvchuAJKH7tv91vA4+yAP
	9B2UQCu8hkzhKQ8laDKFogjmRzDBpY7kcEUDGE9CYFOWBfn/JFEzBfNr5qd8=
X-Gm-Gg: AZFdTZdn5ryvguO9eJsOD1TVbuIeDeaIiOmCbYEi26CKR2Xg+eHAKweMSi5psFKQ+aV
	zDxd8qzZgmtBcJLYheLyeJHqRQKxZjjQDhPFBjlgzfszSBvd3CTD3wb3ZkAGeFVPShxbNn8FTom
	1gQ1jpNcQV4L80b1vyihp3zOrukKvp/NhQgzFj/QuLKXFcTwvcsswgkgLX3hq8sBGwfgf/KH2dF
	YmimnHr2dGK7ybxVixtYPiCSqxuJ0qS5F7AZGpkZ986hurz9yTp4k0FKnKxcrn8bKbkY0SIv1qc
	jBG7gxrrzdUTRsf9V4uAQeSYPUQDdTCsvmcbShqbyTgXCIfVHQAKS0mZOpTR3pTWvfXNdIPKZ+G
	LH2q9CZW4w9eqTJiNGVIMLYJ7/sXaFQLKOWCrqWrCq5/Ez30bfOHTzxKHtj1L028BZBexfo/VqA
	==
X-Received: by 2002:a05:7301:4188:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38aa795bb60mr3610223eec.14.1797770274112;
        Sun, 20 Dec 2026 04:37:54 -0800 (PST)
X-Received: by 2002:a05:7301:4188:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38aa795bb60mr3610199eec.14.1797770273594;
        Sun, 20 Dec 2026 04:37:53 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm14772506eec.5.2026.12.20.04.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:37:53 -0800 (PST)
Date: Sun, 20 Dec 2026 18:07:46 +0530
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
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
Message-ID: <ayfMGgf6fYeFfOms@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
 <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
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
In-Reply-To: <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: VA5qPy4NbZykOCuywQaGUtqwvNixI1Ug
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNyBTYWx0ZWRfX7zLj3m65ESGq
 0eUDdsot93b4PFyJ6Qr48jQUTpFEzZNudEdzfusnpBAuqM6DjFtvjgQgS2m9KaYXWtoyf+ECBGA
 +TWpmJqhjMDozXLD+caXXqrAJXeuips=
X-Proofpoint-GUID: VA5qPy4NbZykOCuywQaGUtqwvNixI1Ug
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNyBTYWx0ZWRfX/pHW1fUjWdrS
 ZaT2lU73i7/dlRnSsW147zC9caUG/UQBX8Zl6dBOj57miXuOVqtxrcoRSBnyfMRKf1kGvbdCA76
 2Dz2Lf2FyDNbb8M6ozQ2szbNWQXQEvBb/PsRh99DTzGeZK3SSi88HA3szZ8iyI9KCz5zIAZHvkZ
 UjjL+YNFWMk7a+FHXajvmKNAou6etBy+5LWIDhD0J7SyRFFe5dS08jE1RZ3Z/03wIUGklq7WGEJ
 A82IUoWGJLczyprUhwCzvKDEye5yHncBJUiI6Y3LSrtjG6Ti2bItJ2kgG9kn0SZ6G61xHBNojpK
 2BKGDnDOlgvIWhHebgFTnGOmma6EgodDlHmhAUjPn1CMonnGJm9xjG8MxR9JZD9XLi1lCn/tP/W
 dBY/LTV3GRQzPNXdd8F3nvqtCrRhQ8VgG+07tQX5SVk2iTdagnpt2JajDGVAX47UiNmDxEF5hpF
 UrPTpPgJSTqaRsHINbQ==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b27cc23 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=AJ2sGVijLHz5hjSanlsA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200037

On Sat, Dec 19, 2026 at 12:29:09PM +0100, Konrad Dybcio wrote:
> On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> > Enable the Ethernet node on the Talos EVK board.
> > Configure the RGMII PHY, its reset GPIO, and its interrupt.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > ---
> > Changes since v5:
> >  - Move PHY related pinctrl states to the PHY node.
> >  - Roughly sort Ethernet pinctrl states by GPIO#.
> >  - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
> > ---
> >  arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
> >  1 file changed, 45 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
> > index 2ec3710a227a..c95ed55eab6b 100644
> > --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> > +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> > @@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
> >  	};
> >  };
> >  
> > +&ethernet {
> > +	pinctrl-0 = <&ethernet_default>;
> > +	pinctrl-names = "default";
> 
> Hmm.. my views from patch 2 are challenged :) is there no eth PPS
> on this board? Would muxing that pin be wrong in principle?
> 

No, the Talos EVK doesn't have Ethernet PPS. QCS615 Ride listed GPIO91
as the PPS pin. However, Talos EVK lists it as a QCC8334 reset.

talos-evk-som.dtsi already configures gpio91 as a plain GPIO
(wifi-reg-en-pins-state).

	wifi_reg_en_pins_state: wifi-reg-en-pins-state {
		pins = "gpio91";
		function = "gpio";
		drive-strength = <8>;
		output-high;
		bias-pull-up;
	};


I will post v7 after the merge window in which I will move
pinctrl-0 = <&ethernet_default> and the ethernet_pps state definition
into talos.dtsi. qcs615-ride will override pinctrl-0 to add
&ethernet_pps, and talos-evk won't carry any ethernet pinctrl of its
own. Would that be fine?

	Ayaan
