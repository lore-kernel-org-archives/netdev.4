Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424011;
	b=wFwiq/upIdOFXaXlBarlwKE8OKWF/Os5JVWTbvKJ3fO4NVwBirH3Tuv+WWOkB0sJgQBx
	 gLCBNK+Ac98FdUOYENGiv6EdBJIW0zNMsrzQUHZvKwS3RZe0ZEGhktzZ4sTrNmtfshFAU
	 tlKYWAPAn/77d2Nayvx/2+1xDaCgAANE4dLmAVSnyoefPhLbpV3femtmAvd/Ve5KfJjw4
	 /UV7MViN8DWv4/3nzpKj4OfzX1ZBa4aQ0yRN8H+a8Gw75Qxo+X6VYXoSOLWXz/7vvA0/i
	 CznKiVtTIVmDOPNRtA0NC/tiW5Dtr+3xzv6Y3PPJueifYCgaIYkbAKQDNcudcIntnVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2b+8tOVDmF598//1Lok8ukdUbh9gIStLCkhg1TUwPU8=;
	b=eEQKm9x4zEEA11SS9tM/Q4fsvXl6cCTiWNMxoCzQ5ecY8PwhuUJvIj2E97MGNxWza8eD
	 tts4QWShsThtvRnqHSJYCzQmpPtuiTSbVQlt9M+NU1dRpRyFjK2KIexVzbNpHIizMuCvi
	 q6m2LCrWzllhf7FCkz1uPhsmEURqSVHC0zk9MSBoPBGTauZN9bMf6pLfysDaoCEhB3aFF
	 GsRHZH4JJC9ctynt6Gc1CAkter2HvOgDb+r0VO+8oSNz1RZBZLDdJIsvMf04rCw9dXwJd
	 DRin47qdVMXV2AEU0AbELhfEVnep5Ee6BQkPMIOo4DYLwFdpR768JqFei9g4sunYGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkTgUtOy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IjAmmShM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86625606A326
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86625606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkTgUtOy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IjAmmShM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEGv2331011
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2b+8tOVDmF598//1Lok8ukdUbh9gIStLCkhg1TUwPU8=; b=MkTgUtOybMFGwEdg
	4WHszwpdsW5sziYaY6OvqDM4Ppwj7JJJdXzs9rsnq5ogjrFdVoNBLGrAq7Q6xobn
	iM/G98mOJU+ZpyxpaxAVgmZ6WnUwOy/rWvLxP2pg9LE8ZyhACXd7OMj3oi92fvAQ
	F8YmmCfZT4YUtrZ3+PEGbcIr3ThvriSCEkxnZ7DFSARCUbsoP1wImVCjp+okrHYI
	SKM1pg9qpmGjftjFHiOxWI+kYy7GqMl4jvGHj8PTizzUPxIzXFhH3PcM4P07lTQ6
	frhBdIWXpVGkf+/Gr/zBBUs9+vYzYlLOsUiQHpjZSG0lvYkud/gBudH/MjpyCIfx
	kmZP7w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53rf5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1893481a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424010; x=1798028810; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2b+8tOVDmF598//1Lok8ukdUbh9gIStLCkhg1TUwPU8=;
        b=IjAmmShMnM4PlBUFAvvhekRyB6+MsscEif1fCM1z/Ulqe7wi+JrUbJ3uu2kAsAuXI2
         KMVWIU1Vbx9OUJH6GDbgFPOW/EoxUyD2r52a5l2QW/hYalzBKo6A5IGMVbV6j4LQmnt7
         6Q+95A0R44YCvKK3fnTeztIwFRYVUeN4vjVBRDSa5mUMuW9LQ8kRShjTIUmngjOeKSS9
         BLrwgexKDTZqktgDEtoDYYBzo7LWDzqZPm3+D2WZpN5pUJXhlLPTjVeebz12JuchU9Bf
         4WYllZSKeiVxAivgaXC9XMaIfa639eRdp5Bvu4AERFpQe6yzfRBwNuEUhR8wnrKCYYd7
         /5VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424010; x=1798028810;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2b+8tOVDmF598//1Lok8ukdUbh9gIStLCkhg1TUwPU8=;
        b=2hSl2a2tMLGvIV30OwGOdk4tagXqdOLCxzPJjBhZkRDR7V9MNBdxTVOHPPYOiqbtVt
         hrs0s2OTZc+s4lC9hbLSSYBaQ3tjgSLRH0yGVZBk6rE9QqDWq860qOGbTa+dHk/7wFKS
         qO2s/u9Ei6Hswq2BlyJAaEt+MjLEhyKmjNuAjOcNHuAC6M0IaNAXIwytLBDdbYhIDYMB
         5EXY7W57Lo0BNGWwUoBiOvYYn6DrDbr5+oR9Yua8Y5kcI1IFMr6uXg58HzhkY7/TbO0s
         guiQPX6vTA3cXl3TT25rpoHD2jJV2zys9tLfcyimrstMPTf2lX1e9DOA+rlGue9OTKXb
         MYeg==
X-Forwarded-Encrypted: i=1; AL+hErHuLyrdeZMNKEY+13zfuoR8+T+uXAhLTB/z4Ugc9SqI03PWnxMwJlL0CYv1JVILB2QrxNXkEiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaCg6q07oHt3tX49u0GKw+JQumEm5yzx0Mlmz9Hbhz7tyS2smt
	apAUCDbVkQyEgw1tUKb7KSBKEZGKFbX7HdKgoEJfARJLyy4xSHwOE6N9obxM3sCwRn8lMIkKddx
	21iC5j3eaAxfIWu2YCzKEIl106Lqf+egt+nyz0Kf9omrl6E3/bBzu8aTs96w=
X-Gm-Gg: AZFdTZfkDHLVW+QgjimmOABjo5gbRW08WsqelK8+XfB3EuitxuR6vFmVXWYufJPdhdw
	ko8wIRGSXiWFbqbsTGKv0inqnYqdAVMS9fYqF4qm6Y9a7dtHm71/CL1pPRyb7S+VNAsbOcKYu9i
	0ZzvyetSjgbc88Y65Q3qmtOPecdylUge1qkezYO2TqFP4KNA1Ve46sfxF7rgPrfVCWty07QEyoh
	T5Og/z/4FQgWM35yfu87hUxKn53W4/yUlAfZt2AgkfLeOb8HnKxzXTNQHZNRpEB/2l/PPECntbI
	o2lTtGS+00oGhdwTPFExzQ6tDxTWqZD9KOMdKBXHdxyhxj2Upsm2442me4IBHfOpTUBFDxOHCA5
	NL30DB2hA7/c1OMBMsiM4JATbdaQzzLKbPGMFYUIUjDu9wUHiv8qvAkAlah1qqjhuH7LMM9HDBA
	+qXgJvRpoJ/wJHNKo=
X-Received: by 2002:a17:90b:4c51:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b94c958be2mr1713379a91.14.1797424009588;
        Wed, 16 Dec 2026 04:26:49 -0800 (PST)
X-Received: by 2002:a17:90b:4c51:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b94c958be2mr1713337a91.14.1797424009053;
        Wed, 16 Dec 2026 04:26:49 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:48 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:45 +0530
Subject: [PATCH v3 10/10] arm64: dts: qcom: nord: Add support for TSCSS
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
Message-Id: <20261216-tscss-v3-10-28cc093b4321@oss.qualcomm.com>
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
X-Proofpoint-GUID: Lt6CB82M7tgyRClrLu_Ptc5YhANP8_tv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXy8z3mCrSdA5O
 +MiE9E11orIFE9w6ZzzUgpR7c/40UELq7B+p3jc1WOC0Ylr7xDer336netF62aRdQvPTlHniXdb
 ZjwNq0whl1XXkZsndc86Ngz5rosm2r8=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b22838a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=CYmVgZtmzWouJOFkMRAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX8/2IOlxWaETL
 fUXAjgZPlIJIv0bKnjSqE+o2gk6BSACrh/lf+dt5xhqCrDQYC0CbQhS+a8a/GucusdKb96bM73s
 j9ZibtjlSd0hBmKQK0dfb2UbEWZaSBKEYi2ZmFe0hcY3a1eXrjTRy9VPA+o3eOZFXa7vJWyb2k8
 y9lIDMRWb1JH9mTdUH1abizg81Bo4eyzFSzEBzhEmyeh4U4xpJejKGMp/nJchXehdVzcsMswLMR
 qzt/nMSKxrxSDviZBoumj1QH9L9xbPqPtR2AfPhCG0MK/VvmvmOYE7uVYyjQYNMYk4RdmtipxWB
 6Dv7unIdDGTslcwmdzD8ZSArRcVi0kqF/8rGFrZZQTWoz/uOhiZHUneyPgYEtw9XWuZUx0wRB/2
 RoLexInKuZNdZEAMsmbG2V6A82MXMNO25hwpk9DxqSoqqn0vMCEYGBbRq/zG2vouHmp/I6m9po2
 P/CzLo85NX6XbpE4v9w==
X-Proofpoint-ORIG-GUID: Lt6CB82M7tgyRClrLu_Ptc5YhANP8_tv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Nord
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  9 +++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 10 ++++++++++
 2 files changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde..e22332cbc29e 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -2674,6 +2674,15 @@ &clk_virt SLAVE_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS>,
 	pinctrl-names = "default";
 };
 
+&tscss {
+	clocks = <&segcc SE_GCC_TSCSS_AHB_CLK>,
+		 <&segcc SE_GCC_TSCSS_CNTR_CLK>,
+		 <&segcc SE_GCC_TSCSS_ETU_CLK>;
+	clock-names = "ahb", "cntr", "etu";
+	assigned-clocks = <&segcc SE_GCC_TSCSS_CNTR_CLK>;
+	assigned-clock-rates = <250000000>;
+};
+
 &uart3 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S3_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..5068ab031620 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2161,6 +2161,16 @@ pcie3_port0: pcie@0 {
 			};
 		};
 
+		tscss: ptp@1c80000 {
+			compatible = "qcom,nord-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01ca0000 0x0 0x20000>,
+			      <0x0 0x01c87000 0x0 0x1000>;
+			reg-names = "tsc", "etu", "timer";
+
+			status = "disabled";
+		};
+
 		ufs_mem_hc: ufshc@1d44000 {
 			compatible = "qcom,nord-ufshc",
 				     "qcom,ufshc",

-- 
2.34.1

