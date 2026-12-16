Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424005;
	b=O2TwayPlYFVRX3coaIjPYigBupvbHyCOLMD7Tk+hVpfK6vFIAmBkLLIvn8ZqvQwpg+Ad
	 N6WpNzfdfiMTCSUiNcn7b1DEexPggtGqgfsjiHOvgwj7bEnVDeXHMRPD8pGZ1P/w5AmX6
	 UG6aKZb+8x8+kz4/LqBj3Fsu8rwb75DC/ESiIqSIWMV5j+VhWZ9fJUnZnasvrqBA2G0/s
	 7x+gF/DequiSY9I5LNX1BxlrpJLK/6fNwIakyZOC4a/XX2tLRPkHjX+lszDjFla3oJ8DW
	 tiqEiBYEK4K6JzkOoJbY9NJ4WH/KhOk2IN2MWJeAE6mxOFdFQuvYLJoDXESGTe+94KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
	b=Jp148zNmVQNC5Ox0fbGbN4dzXbthwaqoxHLSzDjH/RJLqzRAWeLYdLRKeJgKl0UrOB9Q
	 ll7SqhiZbS/L9zzZGJLqq8w7zrp15a22oqHByRorWnjrlU8tol6Vd17dAJLxyCJIh7z0Y
	 Rua2M1FER1x9jEfWhZAoMW6OySeWxHjvvWODX7Gpt3FIw7TmOLGI606n32CH7gQhoEG6q
	 Q00NIjD3z727SKxHJ94Ig1Z5sS/IchcnETbyP5KQKbpcXgQGIrXQVdk2kxk33QMEeN5i8
	 GXEysUCQYQqXhfm9R1nUJ+VYrusRBnpH9AM/VvFRGGQ6AIZhWJDoWHCFk9ozx+FV/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF8q1Rhp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSX3Ui+3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746B5606A327
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF8q1Rhp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSX3Ui+3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb4YV1449712
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=; b=WF8q1RhpbbaRKRaP
	BbC+3+86W5dgydmuvP93//f77cXY/Q6EBDwD88cuqyrWm02RkDBQ0Cvy44D6XVhg
	saCzjKp2NtnI8Zo6OXohzxXSJH5FdiixUpydmSUKkViNtxWuGaum97ZFz6PVEiOy
	fcYRZuPavKskf+yIJYNwXg+TRp19nHxAYMey/hi1bg0CkTzaCYMDhwVAjI+PY+oZ
	dUEbie2DQCwdbZjXl2JQkHyh/ZiATS+hmujtDWAodYI2nbWb1vPjZSPaphSuYK9P
	fC/vsgUjBz2isPUbgEjBT9OPRyQdWl4QU1a1zmJMjg5DS94TbYPx/b2UuMOMrkza
	td5khg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70axv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so2135228a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424003; x=1798028803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
        b=ZSX3Ui+3sn0EkRIL1qmc71PkQSip/Nl240PkO+ETVUxY5j/y9ODYhyU+xXvJ/rG3G+
         1ifOGEEHQXWtv7oUi+CJvtHTYjkQw2WC+z+arsa9ZXt7q1g+W9zidnCJV12VtNFd3J17
         dg+oLiS0eg60WWoHMXtW9yrOkt4i8UVOk+fciWfNdR4uoW8j7yEDmalz/eVvnzy8pAzj
         trsmwrmvU/bKEHOAAveGhiA59AP4SzeMN+8TrGgbAXK7m4JUHHqaraF6vAM4cAKTeWob
         lqS2GfkFlo75X8cLc+OEfZtoVc9lIAa4L6e0c22vEdLWkBprgYvP9/hHlw68JijvR2wF
         ZQcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424003; x=1798028803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
        b=uMgqm6b/pn3CHNmrynl/t2xA7Ta7rxLdVuKsFLQOyx3iCQ02MyzzQsCd0cAlZ4Lz60
         wh4FNsX/SCiCL3Pb7B7ApuvCPVxXlmTCq4fUJkuo1n3tQIaKA+qbA28/1OlsBUX9Ow6D
         63aEsr8SDMudpzOKAq4ss/MuCtXQOE/WGqTwh1OqNtY54Il3BCmW0tarP0S7VO4PnFUA
         nStK+QFRWF54AUGnbTKwaU+yRZJRr7gxlZuDM/xkT2mk0wShRsMmzPEnGBvvfgQl3xeb
         WNQ1NanzEb3SGf8pIpVgOalOjLin8+oowTZnBJnw4WvOz1Zj701RGE1X4elrDQgyRhu9
         ERTA==
X-Forwarded-Encrypted: i=1; AL+hErEgYW0rzKi9FAuaCS6+S3HE7ZUyDsqs+Xsap5w7C1sAwvNYDJRz5PKuaqM2KKpm1cQbyutWbJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWOWuh2LV0G5PtMPTruGFMN4UHXz1iXaCbQ5XrMfGjlefMb7Xn
	h62QtwTFTyiDmYMPsNWcjxTZ8ykQdgSi3Dsu5J1VVNkzvOI2e7b4Lo1MzNYTp+pRsMX/v904wI/
	vYbU7jiAoUOvp5ceFes8h7lYyHmiihCARe3zXnKuWr3etPoU7ZXr5fkl8spA=
X-Gm-Gg: AZFdTZcWyZwhrWOYarVs8K8bsg0f01Myq4mJNN1kzyRhT879L5/DvcCC/2TyP2JaRYB
	zhASPebTWMZ4QpkZ6HT1NPp/Pzzlphxwx4J9OVpdW+VjXAP6vtFqo5HMPquwAGgeulWYaE5dfiI
	3s70tEjJ64NLU8135hanDbftFukueTk1Th1qSLDpT6OMG0iCx3m7mmj8hHOjfJpadqKWDnp6b6o
	+2OG3XxSCsOY0C++FgqXWBsHWtJadlv4Q926o25rD2pWRqF75/tk0YH073v+4JnJ8T/VXgBY25B
	sUewv4U/m8sanx1VimMr9BjstZvshSiNYvWci1ORTOxlXmQtlku4vSXfg7mK2MBeVUVcTWYjpsQ
	gOc5XKD0gioBwJ0R/HJipArR6qTcmRjCQ2p+s8clhBVw2xf9XHmPWGKuP3AOF+nhGekueREOUJe
	a3CNOikWrS5EIlZh8=
X-Received: by 2002:a17:90a:cf0a:b0:3b9:47eb:c158 with SMTP id 98e67ed59e1d1-3b947ebc250mr1638856a91.14.1797424003350;
        Wed, 16 Dec 2026 04:26:43 -0800 (PST)
X-Received: by 2002:a17:90a:cf0a:b0:3b9:47eb:c158 with SMTP id 98e67ed59e1d1-3b947ebc250mr1638834a91.14.1797424002876;
        Wed, 16 Dec 2026 04:26:42 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:42 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:44 +0530
Subject: [PATCH v3 09/10] arm64: dts: qcom: shikra: Add support for TSCSS
 node
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-tscss-v3-9-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXyNIOYBAxwRoC
 US7KMnT9s2vLAG0wx4k07E3kN0e0pngUHHPx1/GpFlJebmx3aEVI2VsFZgQ3nztSsylg9GFhFoS
 M0MgokaMbkUGgr3vpDLboVeEsraA0LM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/uMLoqcxJ9yz
 3Iz6RXmsFJqSIv6mqjn4Ugj1QsaWscnDbRkSsq0gtoP2qSdy/yfDM9YnvVE1cItHwgXB1dcXs0j
 tOM8uZ5c42ppvP6RouzRsHbYc/zpBFpk+s4rUOEYRf/VCf5hac1SqRpt0LNXKC89mR/1/A4nkgw
 1zg2y774lNd4tloqGJ2iNHRJNkNMlZqB5u+Qv9Pz6+HjQIS5iA00SSUBsVlVNL9REKpJcxYzNWn
 11srRj4M47vIoWyCgJeUM18xE+njQqxiAqPr7AUzUVuj68ErGgnh4JCfGXjJ02sHgEd7JswS6af
 5SpGEN8JWwrkc2dWG829wvx51yqB++ale8yCyufVBtAKs4OzwYBuMcj4a2FBje6cez3CiOcQJB9
 XB7SmmpRMdBADIwuTziD8y861R5tSvuRVjholCH9FGTGQOaP92EKMNTbOqo+qI0pDE3iVxSiU/c
 igcuSLLZdGlBIHsoFgg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b228384 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=gfsEk818mMD8xhq9cSEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: SPLUZhoiFzScBnLDRt5hypNfDVkwBztD
X-Proofpoint-GUID: SPLUZhoiFzScBnLDRt5hypNfDVkwBztD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Shikra
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..11c594ddb604 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2488,6 +2488,19 @@ compute-cb@6 {
 			};
 		};
 
+		ptp@4b00000 {
+			compatible = "qcom,shikra-tscss", "qcom,nord-tscss";
+			reg = <0x0 0x04b00000 0x0 0x2000>,
+			      <0x0 0x04b10000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+			clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+				 <&gcc GCC_TSCSS_CNTR_CLK>,
+				 <&gcc GCC_TSCSS_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSCSS_CNTR_CLK>;
+			assigned-clock-rates = <250000000>;
+		};
+
 		usb_2: usb@4c00000 {
 			compatible = "qcom,shikra-dwc3", "qcom,snps-dwc3";
 			reg = <0x0 0x04c00000 0x0 0xfc100>;

-- 
2.34.1

