Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612792;
	b=LBxDQwZd6ftY01Ygp86N6jD7/rFKx0gj7/sSo+Uu9Y8sm5pjXF4637IxxIVySujrQQEA
	 rJAeQftvmbiHQ3CnLhCvVDq0ZNgpFDC1rfb8TWCrD3hPbb8Ata4yXzYoRxrMJCOYtRmjF
	 pLj32RqHoIOLIxvHUyQX5ktIJqN63SOSSwHGzDSIIrxcdcubJl1GJBrG0igxxWZH1h8Bx
	 GQYykzTp1Q1xbHmoMUAS0pOg5KwO1YGAd5/VoBYqqgJpkOGP+88FWcQjRockEC+TMe9FM
	 DTch/OXA4p9ssRUpPR+lazrtQzxL9zDtiZ4CdIlt0WHv7hiMwx73yCAKTi5OEfIZHqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RT42myJSuRJ96buGxUnnGSFEMUUbA7noURJVcVwON5o=;
	b=VaBj17SzXhMWbXyo1ZB5sGd3xjqBT1ot+4cxbF87u567y6eb96hRkSjOtdsdZO//m6hs
	 k4DXiy8jil+uy+I9WpvnyMzToCninimI1NY8n6X8msSovh4zfaoazYZoJynJbNhku8rWW
	 KqL1o6151Qe6MkOURfM/VVMecEi5lvqasLkH+I0nbXNXxRvzEfoWscDB1zvmmUrRHTvTF
	 Z4rbS2PAghUztGwTV2oY67bfRZVWIScaqXtB5t8kLkF5a1Vajh+rG8lFkcWc9QfA2V2ip
	 t2KmaDdHbUzYTH2f84pk5Up/0lN0WhrhsrK0wXTF456EQP1mgNbgq98pMG8cFi6OO9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNrNDEwz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="koFnS/Lq";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DBB606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DBB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNrNDEwz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=koFnS/Lq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu2w34041318
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RT42myJSuRJ96buGxUnnGSFEMUUbA7noURJVcVwON5o=; b=pNrNDEwzd1SKJYia
	Kuk+GAIFRP5ex9Eo+oEhnWsDosuS9T3i/P1y1bTvVxjoYUq/D8dgQd5oevcHjWR7
	sVlN/n85MHFfYKXI1Ap0m6R6as1v0i8yBYLhdvuz0yYTDmzab2eIwty2WJXEQIvg
	4/IDUHW+jhbv3wEoOeo2Chu8/vJQKp0Gsb7mYYvWG3Tl1m7GC5FwhcEKmqaH5W/d
	8PM5i1zI1IRtQD6RGB5TZY4r4AuBNmiriNFDX80VhdMpuU3BU129HHIgOVDTZI2F
	HkDYWX/IzUuTTMVwPWPMTuxX5M/cyXMgHPjDU0drnYItXpkrF2KJJ8h0afKLizGY
	/FHNQQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbah4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:11 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso1533822b3a.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612790; x=1798217590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RT42myJSuRJ96buGxUnnGSFEMUUbA7noURJVcVwON5o=;
        b=koFnS/LqQh+BwvkL027PV0gJOIIGmlldpuFuOxSWJ4ekA9GjLmc09HEOpRI5AKjf/4
         CZELUm0yfdDFmF+xLtmn3AIldEBqv3JDAiR0jojNq1ttdLm5jgUzY8HC+/xPD8x5Vddt
         Zq3oaaGtB4VVFxgauMwFHSPbjbrame/9jrW63sSBveRlwbqmyEkZ4JAPXaWdjfkKM7v/
         DIJb8HnyH1e8Ak8XekmnTITO6iJYyXeHMDksonWaxkYJkECdyh/Ku21jmiqMPpNdH+vY
         2B27/OgvhKR6iYsQWTT90GfbEOpbuhRkxsrpLStTsh+h1yHtSnpcGhIaJoVTOLctnZW7
         Th4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612790; x=1798217590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RT42myJSuRJ96buGxUnnGSFEMUUbA7noURJVcVwON5o=;
        b=QwZVkskBhLO8mL79tWKW+GphKvt03xdTbMJO/lwR7H6Cx4MqLaZ/p6ykVASS0WRWcj
         4fY6gqlTqL4LPMuMHadw1Vzj864odCDBlol2cZKVjcWcxiLo3t07OEkJ8VueD5f7LqUy
         gRU/qNLSci+9H/HZN5s1xSW4ZYGVkjLhOpkxV8fYhlzpuqw79vG0pkxV4uZvOriGenAc
         eZ7DA319zdcNtmdImcnyLb1QrRGL9l5Wj/RR+geyFr+Y8uK80DTTw40B7BTSjpSlOoQa
         lQKVpGQE+OUVzQyuPjydNENq7m51/ZjebTq6cKYu+DTOHv5bypPYWDGpzR2LDIgFJOfv
         yaBQ==
X-Forwarded-Encrypted: i=1; AL+hErHlncLal4Jk0u2ma/z++e3KHD3idURHAt7gM/EvDo0RDvaaLIuFm0oACNgT3EWbGWcYalQ0u18=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHtN7JVhDarUnnZaesi4i33GoU3i1t1DU8D+U345wppL8st7Ey
	IanvxTK9yhEhJ0U0L8UChzTCvKer83F5OXULsUGjs2HAzzNx08126uy53RQNAXgWLctK+fWIQkk
	FbicZG5As3O6gBMgUUcAyEVrqKBeWUsuJd9iHB5aCZWPDZcU+KrqmjR1pJJ8=
X-Gm-Gg: AZFdTZcXkwHeCiLYY3mTCKxy7SEpZSV8OfMpCgNCwRaPxJypPUZidsZBEjcNqBof87w
	VB9bj/RP5rf54qp9BhHWUvDJt+aNFvHCiTJbsjTC4PnuwH3QCzqqzi9Zk9PPVVjulLxQzPuecVk
	aTTmAZHtseualLvFbs81hpUFl+O5ekWYGUqn0Gm1PdZtgukf1vIlPMkjoQu7+yhnnMa7vj/JgUM
	bfdeGMyPar4Huy28yXYcVzdkvzv6J70cF184qyPTth+BujAHUUUBJpoVBOThZyqC2HcaIxDz3NX
	dsGRAyTlFpyB8b+ShyaRfQDuli61gNKLlPHh9Uxs9LPIbJQm7lupk5rZgD24eICmxbBidLUXUP1
	wH1mytG2KfTg9T9XLKx91YGIxVYnVYYcghhvBc2l5/AKd8/nV4PvoutmbyghvwUmLkMEpJFz0Ys
	gryuUQvNOrJiypwA==
X-Received: by 2002:a05:6a00:80e:b0:8e4:758d:48b5 with SMTP id d2e1a72fcca58-8f2123b4ea0mr5022355b3a.50.1797612790051;
        Fri, 18 Dec 2026 08:53:10 -0800 (PST)
X-Received: by 2002:a05:6a00:80e:b0:8e4:758d:48b5 with SMTP id d2e1a72fcca58-8f2123b4ea0mr5022326b3a.50.1797612789477;
        Fri, 18 Dec 2026 08:53:09 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:09 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:22:49 +0530
Subject: [PATCH v6 1/3] arm64: dts: qcom: talos: add ethernet controller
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
Message-Id: <20261218-qcs615_eth-v6-1-540d2af629e1@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=3225;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=It4S/CvhYJy9sdfIheuhJ8pJ5qLFmrNoX2OLXZmMIGU=;
 b=r2ZHpFZYFmXzNLkaDwdNg2n1rysQI1UF8uMZQ/qmIqmp8RCUdevYVgHaoKTXlL32m3WCA9gH3
 R/fYcvEgoHYDha6SbZ8/64Xk5KKbl8IDuTLEhezPWRh7SaX1MPYZxs2
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: FRXwwLbZvm0WRPWkDtpAke4acgsu9sPn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX4Qid+aZVMaLf
 l5pTAtLtPcz6oSrbqZsdN5DS/PdSaF+nES7URADhfQ+ToUB92Rrdz6mloKahNFK8aP+HJdWErqG
 oDr2Kr8AJyJZSg5Zy+mlHYd/J9k0zKw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX48KOsL/nK5C/
 OomhCdElH9hW38vdPty1YQDzQYzVn9MrfA4tXswWW3n7o4Lxop21WSRa04i8CfKY7R435Kn8NNz
 sRiSdSJ0HPBJ+cUEj5jAlB3uKafGgBxhZMIJekSoU+ZH0SpzOPbccbGXXQYLjG3NDySdeZ4zSlB
 UYpSMD1M8NPYa0igexhzasu/3D0vgr48zqlD8w31Gz2NA+UhQ9UObNE+lLwb8w9AkqZq4bRBz91
 6Y6ACM1eQJIo1IugGHtRcEzs5/7t5CC3OlL+QTz5NKtC8iB6nwl6FBFyiuXOuy1YvukNiYHlJ8H
 BQAQtPw5kkS812uCGXoga+Eaeq9dTVBGoGpr8LklcGlqG4ZdV3s5XVlR2DQkkJyjFgqQhFDaW5v
 1EZe2q5HUv8q14qBhroaRe5LHMREvhECQBdtsPP93pU5r5SnSG7M2mZltlUt3eBFSU6qrLTUz1f
 ao4XOOYdfyKpvfaynTw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2564f7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ZWzSwBzrMbhtH_27vQkA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: FRXwwLbZvm0WRPWkDtpAke4acgsu9sPn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180067

From: Yijie Yang <quic_yijiyang@quicinc.com>

Add the Ethernet controller node for the Talos SoC, along with its RGMII
pin configuration.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v4:
 - Rebased onto talos.dtsi.
 - Moved over the common pinctrl and MTL queue setup to talos.dtsi.
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 88 +++++++++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..a5290b16f2b4 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -696,6 +696,64 @@ soc: soc@0 {
 		#address-cells = <2>;
 		#size-cells = <2>;
 
+		ethernet: ethernet@20000 {
+			compatible = "qcom,qcs615-ethqos", "qcom,qcs404-ethqos";
+			reg = <0x0 0x00020000 0x0 0x10000>,
+			      <0x0 0x00036000 0x0 0x100>;
+			reg-names = "stmmaceth",
+				    "rgmii";
+
+			clocks = <&gcc GCC_EMAC_AXI_CLK>,
+				 <&gcc GCC_EMAC_SLV_AHB_CLK>,
+				 <&gcc GCC_EMAC_PTP_CLK>,
+				 <&gcc GCC_EMAC_RGMII_CLK>;
+			clock-names = "stmmaceth",
+				      "pclk",
+				      "ptp_ref",
+				      "rgmii";
+
+			interrupts = <GIC_SPI 660 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 661 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "macirq",
+					  "eth_lpi";
+
+			iommus = <&apps_smmu 0x1c0 0x0>;
+			power-domains = <&gcc EMAC_GDSC>;
+			resets = <&gcc GCC_EMAC_BCR>;
+
+			rx-fifo-depth = <16384>;
+			tx-fifo-depth = <20480>;
+			snps,pbl = <32>;
+			snps,tso;
+			snps,mtl-rx-config = <&mtl_rx_setup>;
+			snps,mtl-tx-config = <&mtl_tx_setup>;
+
+			status = "disabled";
+
+			mtl_rx_setup: rx-queues-config {
+				snps,rx-queues-to-use = <1>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x0>;
+					snps,route-up;
+					snps,priority = <0x1>;
+				};
+			};
+
+			mtl_tx_setup: tx-queues-config {
+				snps,tx-queues-to-use = <1>;
+				snps,tx-sched-wrr;
+
+				queue0 {
+					snps,weight = <0x10>;
+					snps,dcb-algorithm;
+					snps,priority = <0x0>;
+				};
+			};
+		};
+
 		gcc: clock-controller@100000 {
 			compatible = "qcom,qcs615-gcc";
 			reg = <0 0x00100000 0 0x1f0000>;
@@ -1642,6 +1700,36 @@ cci_i2c1_default: cci-i2c1-default-state {
 				bias-pull-up;
 			};
 
+			ethernet_default: ethernet-default-state {
+				mdc-pins {
+					pins = "gpio113";
+					function = "rgmii";
+					bias-pull-up;
+				};
+
+				mdio-pins {
+					pins = "gpio114";
+					function = "rgmii";
+					bias-pull-up;
+				};
+
+				rgmii-rx-pins {
+					pins = "gpio81", "gpio82", "gpio83", "gpio102",
+					       "gpio103", "gpio112";
+					function = "rgmii";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				rgmii-tx-pins {
+					pins = "gpio92", "gpio93", "gpio94", "gpio95",
+					       "gpio96", "gpio97";
+					function = "rgmii";
+					drive-strength = <16>;
+					bias-pull-up;
+				};
+			};
+
 			qspi_cs0: qspi-cs0-state {
 				pins = "gpio44";
 				function = "qspi";

-- 
2.34.1

