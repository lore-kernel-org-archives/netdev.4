Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833789;
	b=QswgsytXdp+9TIrXlqbA4+t8tQzsk+wGfI+dykUPswGOxBB7/2YqBVljJtEk1H3JpVhT
	 Qi+sNJCzQ1o92zEDwKQkZrHGvTyD0F0lfwCG9Zoh7BJcAbQ+/0x7cd57OL+9Syhdh12Y0
	 FGvWIxNB0J/fx49SFK92oeeZhgtj5ugSU3QyQSWaVwV+dxC1yWB5/6jYUTHBHBlPoAShI
	 jOBKi9r83zzFx1zObhpWf0FfMUlo+K1mbOS0LU0ksUeXDit+EAXw4I7Srm8AiPcoGXnOs
	 ALWbbn8yxrf2E6/rklbJoIJtl7ehN1CmBAoH6xOCRVwoHdtN+GBkSlTwcRjucZNiXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
	b=xRbaSb5YgtiP/vsfbsLtfeN4UynUW9fmOE//eqIbSUg7Y9x64eZ4o+B/zXQAr2eeYASp
	 Kg5yfpJWTj/u9PuLTz/r2GWjHN55l11RDlKGy3ZMsmH44Hm+TpK+b2HiV0Mj+WFqnaBFQ
	 AWVrJHAzP5nDjKuUZ5FRzNG2DsgNqYXHo7m3H9KBYICWiXfXTrbXuhpa5qws80AQaTD/Z
	 OHYH7ie1tFux48pl1EcYMNY6qO+8qN/hEOlDJQ0MGgT0J2VbabdQS6NS8XSFgjT7VDOgv
	 2RgtdIxOySjBA9oeZJNFWnCJXa1nXQASuOPk90O51KFAxpsEm3AfGildcFR5QXA7rrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CFB606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CFB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aP6t1986076
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=; b=DqicViHNU1C4KbgU
	wOkPDlF+Mi4MExTlBNXKmkq87r9vREw4MKQkfM/KZNhFJY85Z1kwCbz5m3LtdKrf
	wm2qcwXI4wLsbqhD0ad6QZse+JXaqcYxEB2WdDi6JfqE0H5AkP2zLgmPHo0iO4Vx
	JBQbEumJB5eWboPrwKNSOduqJlLwXw6tAQqB5s2kc0t1WWq3TGYiLXeXIfAjvnah
	OL/gKRU4inDQSfpTTKtlPv1QHvZUZpJqs2o9RtA06s8p4OESXA+xGX+AejmxRZiD
	gt8S7ajaQbQRmw+dMWgewSHDVW7ZqOyWmF8D8vS7Ogz8T1X8H4Nbps45yifKbP5S
	psnl0A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrw3tk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9bbb6dd03so1485094a91.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833787; x=1798438587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=ZDogwpEfOOdBGOP06Eec/xcHZUtPLxgfKiIrdJ7XRuNHyOOLDT15exlSrmZz0CNjfv
         8rXoiaBT54POBbL+hyvhV4cGSoUeae5FFvnQ4yKpk/wA+UUsR2ZnJbcri69fkzgfQI1t
         EAbfoOzWSsNjbZ5CL/mP2bnSOOEOaQjVOSsVBUufHehQmsbvQY1uoiyRYzjqZyX+4j5V
         5ALaAXnfpgx2nMMUDPRV/rqkP5mYXUZho/xNQ1fu0ccCwAr0GC2feezSwOITRzTJvSRi
         3Q70T3ZOV7wYnwiHTKQYIsJ0mS8e4KYjtR/u8vaKlu4PZSxXpQW12dPrLMy7/afaR0Rl
         94Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833787; x=1798438587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=ZZBXzf8zPzZUfJKrzGlFzMz5IpPeEtI/9LIu8VgJ2AQX6DldYnBVZlooXC6vXalm4J
         9mNos7s+tNymcGdfrOJ06TGCnsZvxx8h6unJoquCNLajDyABGC5HeXJ5ecPCsPCp4DR2
         ifB+L1uKZr0+eGmNyvDrjLW+ZINuMLYvk91qgv0RBWQ8awQkas8TQwHAebf+ro8WRvT0
         +bZeEVXGxW3abUg6jouIVAcrU7K8IfQ3j388tvNQyKrVekBUBAMjZvltfhPLNFEpSH1L
         j9KUwyu7pCcS54r5MKVeRLL7byCDfdWJhrLvZqWyAZSyFK9sCAyxysviKbLpqHhlGDTe
         SuiA==
X-Forwarded-Encrypted: i=1; AL+hErEwr607wFT52khT1XyICWUSRZd+8UbittAgwFC/5n5yjKfUQzXpzlGXv4wtOPHwieNyLdLSvRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOv1K7RJfYlb06GtRYR37PgwWN/ZlbPW7SRxW46WQdtMKU7mAE
	5ZW5qNP8KPog4st3GgHeUCItfAzxyUgWwThRAy1g4eKhq4JpmDOyLAaA7sVcNIob51gIyRXwxcv
	37y4g5ZndtqpeQFMjy1blrTgx2PDAbd/XUx/jfxV5VthVJZrG0XmOPobHpgg=
X-Gm-Gg: AZFdTZerVVFFPOtlDO4jRDf0dUpVusYuTRUwwHll9YfcNbbYlY+TWFJhIpzZcw+ordA
	MwTL2vMXcRAPGG9B5Zf3wAEjQ0tUmBX95g3ZOMlUdCQs0NGxNEggV9fgMV2jea9DeSkCGsxpktX
	07Zoa+vYjYKwKcpS3VJMp+vPOk5L2oKBuLHcT597ZLp2NTBBTQQBOgWMug7ll072/O0t+TNMtx/
	SKZ/nbOshaPTO1cevrNlk4IFAbpT4apKjmu6Ps/1VRHTIZVyOpdKdB6Gb4/CWnikrhHM7sWJMkD
	ogEvbRPdfBi+B3FEAC6l6aBLPpiIad9a2X+Na7tRn/fCD0oHsICNhk5YXAq56IfFJCzbjVPCKAg
	nQnbty2oymbt+YganjdtrOqDj94MgNvk5Sj/DpsHY1/6fTMIFwgl3wu2jT1h68wYgwnGihncpnZ
	hTUT0TXrCD
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197355ad.73.1797833787332;
        Sun, 20 Dec 2026 22:16:27 -0800 (PST)
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197205ad.73.1797833786880;
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:10 +0530
Subject: [PATCH v4 12/14] arm64: dts: qcom: kaanapali: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-12-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX9OTtJUEiLq+y
 f3/o06S+VtoQlNsZ4eepyqtcaQNhDdB/zdznLNYvyE20qCSraO26Q9WZNW1vj05a/S5ZnMH6Cl1
 wPxXo+EnpkvMsWMSqM7wbhn8Pqc/Zpv8a3H4rjDTJwDq5P4dDHw1KWNYoE/mbu7aecSaUdVtqHV
 lrMJqoBvMr8KuvRTLVyPqCBTaAtoMu8Ay79zWM7yUdDMfr2D8GX1rqyYW7wJVNL2Cq9Yu6iWjpq
 o3x68n330bfLWFHp/AFpXLu+FGrp1+4VnVDrCTi003CnvQz8HqToY86N2OeOvgxyFZ9hBDz6c3+
 S8GuB2MKwq+NmVDW6WVSjDqPtQcxCi79Wgpe8ST2ISdCsBvbqp87bToZqQFJKlYEWuSrCLchE4R
 YY3n3U6Q/xYebjkHxd7HXXv23c9Y5LxhK7o7QQAmTcZz+qfcyIgy2u8+x9g5RUud6dx6OqXFFvl
 6TItpfMd7P7AVIcdsbw==
X-Proofpoint-GUID: 2N8dmX4WIU9EQYdvrTN8ec9zP8J_9QDS
X-Proofpoint-ORIG-GUID: 2N8dmX4WIU9EQYdvrTN8ec9zP8J_9QDS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX9uWB8QhM9Cqw
 v/LFqjaqU9an7iVYp3u16sQLxtsW5QPjs2lNufLR758uHHsiszuHWMHOHmGWyleNWegVJKuwqa/
 OLylH5z3oDINfQ57V50fopVKXdMU1pY=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28c43c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Kaanapali.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a1b02503e3c56bbae85c764629535..9c90ef409ed4cc64fbad8e4d84c6e48f31698c1f 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3549,6 +3549,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,kaanapali-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_hsphy: phy@88e3000 {
 			compatible = "qcom,kaanapali-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -4998,6 +5012,13 @@ qup_i2c4_data_clk: qup-i2c4-data-clk-state {
 				bias-pull-up;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c5_data_clk: qup-i2c5-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

