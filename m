Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423999;
	b=vc36C3kRtAIeqBW/mkHf4He4XnXKZlyFmBcwMMiaFABkZW9QYKluwJb1gs1EvCCFCj/X
	 oFgLK/+O1wJYQqAzX3JuZ/Kao2tR+O1xCYJxW0YyEKHLUR43gatTF7RRBL1W8FkEgaq8i
	 f+4lG0HTchnw/Wxw6rT7VZ8wT/pCNSA7rHsGvRERVlFAnvjGWAfqgd1JqMooqkH4sOTQZ
	 jy2PoMUkmzV8cWlXSr5GL385hu+6Nr1cdIn9pbdj3lQd2rcTyXXOo7qwGgeKp44I5zjze
	 TOu3k6P9+Vyd0h/vmYJ5hMryULLGr5QissTsT7e2/mBnRx37h7aVKoAt1V3EOkUl21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
	b=qEm/FR4CoJ4Zm96168T6ntZ4fHmrEWnNkO1pgD6/bok7pbNJRdv0m7q/niDMgBdDwcCl
	 QHtTVPjYALKfincGYRvluzWYNmvGZeKG6DWbDU+TTjqP/SZc8Nu6/ayRXePLuLKAoyemp
	 9lavLlZhV1VAbz4OO8Z5Yo+v1uREGBN8SwA4bv6cI2IMndaCHObq0YIXBW9TTCr2NBcOP
	 jYBPxXyFaT1rxAmExEfUQuvuESm4XDgbgUhbXhiKxEprQJB/m54syoz3OaJiDEMhvSECf
	 BbWROTG9mk8tJq16O4glvTg+X0Y9ad9rC6Ok6z2WaZ1XPWR3gAVVYtqVgII0mLu4NJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBKoRkWU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1ysxwaw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36376606A32D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36376606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBKoRkWU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1ysxwaw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbYGJ3507117
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=; b=FBKoRkWUdlmkZjVD
	RVLuvczLfwfhOlOgDRgBcXkSCIS+KQ6pRuDgDpypzRZhM5v3CVH19/YFlaHGgCcZ
	bE1TMYS8uTpoqTpj8IUb74QUJSCTfA0t8MAlDDrF5L23CTVfE3eclNBOFI4I74yh
	qTyhIlYeAe4Toa4seYuT5cA1sTKVxGh6UUlVYQjN/ApC4tmdWKCCyXtObABNDwX3
	HyAMYHMUsdi4VdjczKhDVctuuQr5uEwEWrU2AQC0YHUSMI5jibw10xGUvk1Oi2h6
	iuy9DHClQ3E03QcwLkFFekMskCH8Xy+4w9pc15r3YThKpFJCFkhluUoiD+HaaghS
	r8IQoQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tww2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2606002a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423997; x=1798028797; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
        b=V1ysxwawjNspKSHaBdwo297wS9XZhYm4noJHu5KFTpyJygzqetx56158NkYnWOeiFq
         qyVJjhtI7zWASKxYOnSX/Yg/YnxlPKgyq7HHn0C5/lUUHmHDfEPhcr1GuD22gihTb8Ue
         ShwN/FHe2YF8pSGlenp5BE9vhO2/V1ApuaxlBShe2cNPyc6dYbeCLqU4QtdLcYEG0TJE
         PBSlD5H/ZcX0Avxh/VXcUqJ0WaIm1WR2cf5duO3xJnvJWf1akoOsA1DDl+yiX1gMPlUT
         baZSYc3NJxFwmf/l2PcaSoHa5kZTGJpftXwjPVEHJbObXqFv/koSm2VjiNO/pn8VAazj
         Jp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423997; x=1798028797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
        b=Sq/Yp8r4w7z685JrgPbnm/AsE8rlTU71dkf+EcNrV+TN44epvDcSjwTrGa0gtYvDOe
         U4Kz+IUiBSXE67IvEpC901Wr1Bfesf59fYlLKGp7qd/23NFiDATzpWUr2DBUIjanqtVH
         K4scXTCjBX3oHz27sMkLut5Dba6t/OiiY/IF4smLKuZl7pAguzksJoSxgcrPtVruezrT
         NXlUmAOKNZYHMaosfxPdCK3IsjTMkTunMmAgeNHGJcEszcwPq3PN11tsEr7BMK9Rp+UY
         CDH3nb647zKqbShup1H+4hXFtPwOtBgF/llHsPSO2SnY1Lpi20HeAfXDaf6KCzDEpqXW
         yiWw==
X-Forwarded-Encrypted: i=1; AL+hErG4uZjZUh3BU7zAW2LPcaDBC7BisuKnJfw+5YFSJRT47kMQE7eZvyDKBHUmhPEai3O/M2oqDJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uED33BpDKq7btBcXKv3yFIHq7lmWqKfMzNg8Bpj/4JSHl4Jgpr+
	eK69dlVLvS7RRcLQEXgTyBttR7Yt/DOAgikEtvVQpfndfNK3boeIhSpbXfFUjjtsL6VeJT5uLNz
	NJsrMOxrxQF6d5yA4NUCtJANoz/V+PR18T+PaVlpyCHJX12jMEboylBLEjl4=
X-Gm-Gg: AZFdTZc2/81+qiQZ/gDKig9cpVnO5+Xr24ELUKc9z1y3mutCuE0mrs12E8kUQqVYd2M
	0LNDblHSvTVHPTyVHfzxasqlehFEUhmGJzqf/OEncr3GfqF9IbNNaiWugE2MYiHoYijqTDqDnaL
	FcynvyEPpuYCBgIy1IwxBiQWiqowa9IvBJL9/9mNoUYqJDoslIfVz/PHnZbvjplD+mwb+yYyl6A
	ebjNneu7AixWxAKI7/kx9ahnxhIbuOJa4ZznwGmtiq2JSyp5gI7oIPGNT4TNE7YPlxU5eN+Rpb9
	rlOHlozCtcK5Vq6NELvLKMPG5+FCwOKxEibivgith6fNr46R3Gx32BRDjKct/kMUGnAj+P3ZiN3
	1aepri/dkG1yhohbh19AeqSfiksAHaO2zqRs2nFDCvYqVH+WuB7DN942hzTRRqSK5Rv+1YIkXGR
	kQVzbSmVyGX/WT3XU=
X-Received: by 2002:a17:90b:1dc8:b0:3b9:47df:93a6 with SMTP id 98e67ed59e1d1-3b947df94c2mr2129513a91.32.1797423997240;
        Wed, 16 Dec 2026 04:26:37 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b9:47df:93a6 with SMTP id 98e67ed59e1d1-3b947df94c2mr2129478a91.32.1797423996749;
        Wed, 16 Dec 2026 04:26:36 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:36 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:43 +0530
Subject: [PATCH v3 08/10] arm64: dts: qcom: qdu1000: Add support for TSCSS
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
Message-Id: <20261216-tscss-v3-8-28cc093b4321@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/vry7qPBeLKH
 1VkTH4YdpzHgQgu82CY1KfjniHdLxl1QId/AtnOollthlNSOKm7v7b185DBI4wnkEb+xjG7jfYw
 b21TFfBHj+DhpOsRT9NYTL/kGjlS6W4en0M98tl+CcfoU800cj1536w6soVmrOIb9MFoA6x7XV0
 +whEyReAk83tKne1cNzCk9K6gA8d3WZGfVIcHulCVyew/ezphVazli+A0SpPHA9q+k/Z+U38bk5
 mfcOBonqY5znE2scFldvHahgmDava/I8r/G2mxdCtA34dhb8w7mH+6Mj5QW+TJJnlW2pFcBhGJE
 niB9lvPDEIqxW5ekxTt1qqBHRjS1k9HRyWab3bA8Cr/oM6LzyovP+XNhK0T+RtD8rXb7LHb50ZW
 uMd89kGt3BS1qxLiyYGMESxt7JwkGT/XDqTgsWGRtx2o28BDwF482/LraIG9lumoGek08VvlqsS
 WktFfJttnPPgpj9tiYg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22837e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pCDFdeNEuqTB-y8mxvIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX+ypUvE9UyxpJ
 +IBonoK3MxKprUn1fe2b0/kq8ae3+nYDTxcMG0ThSH9n5RKYDpVwQjSDy3+s/3P6sAfCacesvZW
 unPJyrgKbwY+g4DGeG74uPRtOKM2Q4E=
X-Proofpoint-ORIG-GUID: -XbQkx3K_AI1o8HuyJ-nRF_4h7rjEq9D
X-Proofpoint-GUID: -XbQkx3K_AI1o8HuyJ-nRF_4h7rjEq9D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm QDU1000
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qdu1000.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
index 30a18360ef2a..8bda7245f207 100644
--- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
+++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
@@ -877,6 +877,20 @@ system_noc: interconnect@1640000 {
 			#interconnect-cells = <2>;
 		};
 
+		ptp@1da0000 {
+			compatible = "qcom,qdu1000-tscss";
+			reg = <0x0 0x01da0000 0x0 0x2000>,
+			      <0x0 0x01db0000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+
+			clocks = <&gcc GCC_TSC_CFG_AHB_CLK>,
+				 <&gcc GCC_TSC_CNTR_CLK>,
+				 <&gcc GCC_TSC_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSC_CNTR_CLK>;
+			assigned-clock-rates = <500000000>;
+		};
+
 		tcsr_mutex: hwlock@1f40000 {
 			compatible = "qcom,tcsr-mutex";
 			reg = <0x0 0x1f40000 0x0 0x20000>;

-- 
2.34.1

