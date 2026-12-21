Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833776;
	b=Cv2SIdDwFvGJEEAAXf+eo7GsByKsF6nMkXHQ03q5UTVRI0rxgpblGxy72xWsyr9vvR7D
	 sjVJUNi8t092RfCOOjDLlAIbzehoYUN0mSJejFOTEuJR+3pXbRozhEe+zAUmNEBJoOwIj
	 E3a2sRYQjsvEH7zvCIHY0TvrMxrBC6DJXjtLl9BW23rWWiDgdMrr1r6s+0wf8Kve1EiNg
	 Mgv0i0B/6476iwtTsu/RnSNXtVyZe0RgSQ6AY4PFLInX/3aQQaIM0funcYOcrINxs8JKS
	 yDJjNi2TEPa2FHBEMYZJ8yxbCMFxrVmtOC8qDhtWJ8fECkiQpF0SRoeeomY7Kc2ZKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
	b=kjofiAFkwWbHztJiDpE9ypEcIag7RXVfupeo8LlvFCdRYcuVlQm5h2M+XfVF9mkj78xY
	 DhfNDuYCMSNs1JeODaTAKtcURr69jMUSzV4UKcAWmcHlfF6Zc0zaER4ry8kVsY2sg9DZ5
	 qv5pdpNlljs8Kf0d+c8p6Rx1B08PT5GdQY/SktBuAX2MtFpcKOU7QHkbTV1jCS6f3crBU
	 UUVmdevKIacLYIlX1v76cUqds/vx46wO/kg975mwhv+Fwzw2Q/47M7n5h3stelqCe5Lpq
	 TZDeCS/wsOk63DPaZVXA0l2++zXHQ8ruYpH9Nce+TrglCv7eURUV4eBCSGzX+WjqSFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aqw1lhKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTU92GGO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29E6606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29E6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aqw1lhKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTU92GGO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aoGH096092
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=; b=Aqw1lhKwRfBEW6Yo
	Shv7x1C2XAdnvoN3NxiC8naT+ZqwglAvjCIsuhW/s60XvTQbKJ4cf8/cPWuXVZI8
	QVkei03kDPHywGs/pSeVIAQTQzg8EMdlHeYFkxPOGgJVWnGmXaGbXxAM8xEEmy8S
	PTabcb1FDZhSclidkJYGhRPLwzHcbJ6FsVVbAF4KgNhRgtRoCYwOGi3qwCxdrPsW
	xTJ8fhefFs8AqEzqJGjjAzxtV5C1IFEC+QJ1GtDkHoEIEJcziVJaxZD5d8FwvQsT
	nrxhavSDEWxvdl8NhF1yHADybZpmxYH7FwEE+oL5uPGYEWMnrM2oIQ6I0kxSUTVI
	SZv5xA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfcthc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f583ef6a8cso15509405ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833774; x=1798438574; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
        b=bTU92GGO3VCao3SIEcDyCqRdR32zhL0rV+JsPyLJ1OF5FdStQkLU8f2+HQI0Qvj7Bp
         0w0RbEgd/BsvNWvPngzytzZoS4vu1Zv9gmRcKNwuqQSDbQwMgV2Sfa4ROqC02fHIHkzG
         YLA12FahFZzjsbSyxXfYfpvS8ywHtzgrhGYfqV3nIy6oPWV3WSICsSX3GWL3TDNG7Fyn
         JVELlL+wJloWSotZco/aQJx2L3ayCa1k0+JXVuLbL2/TVnwv3OtSNI/6AgzWwok2CRjV
         BsdbRMsnuJAegYclQY0SGPkAAEv1SNepFrnAHouZcc4YAqux2GV982/G8YWS/sBh3o1p
         kSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833774; x=1798438574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
        b=v9MyuAZYwHXED1cUJSc3rMcYJapr20uBZqUqMcg7/0/4SHX4BPnfM44SyygawVIssR
         PgXsBDsL8o0D2wbHRdagU4xXWnOWy+FENaAkLj5zuy/OrD2xzULgWgLQMUmeLXostVIE
         jdp+GQ04GYYT2UYefNfqukBBtto8BgbgB7zw5JMbcRN1vz++nglRJFPvZ70zfbTz9PXG
         fdCOo6GF2tq17ZM775Ko+PNJKzD7piB1EiMj+GM70rzbCJjbZGZ4Rtkir9q0gNoSKg0s
         wbq2s9/sCnZ+5NdabFrcd3AWxcpo8sqWtLXOsViaa0hZtk1mdW9VtYNdy0sutSPxvdLx
         eXng==
X-Forwarded-Encrypted: i=1; AL+hErG6iXCKKRwHRsajCFMPB9cohsTikZqMHZ15moDPCM2yV6ElfWoS71dtnL+EITX6cItJEl0JoxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBs4iPW3jQsIXDk2igveSEVtM8WkEDAUHgPWHAE5YJXjBEzSkl
	NsG0nXULz+EI0OfD0pDVICPESbxpXPxk/+XmS2yjJIpRoLizvhj+CA2NLvnxro1EEne2U7LOAFG
	qnkwo8iU7wo9K5DWyDr/ed5zGdAhjQErgnvAE8CRc5jyA4Zmm4nGutMESMjk=
X-Gm-Gg: AZFdTZeSuorfo6STuIi7+TbuVDLWjOxaEvn6xQlX/M7iXi8fDY9vFYAV5TV0vWJfkzX
	YbywcUrCfJ4o1h6cJW5QDEVZju1tShMK4N0vFKeuP1uxe9JOv26vKSWM9CjdkwpFXgUoHR7djxX
	rS/AT2hYrIlWrygu6ayfZZZfjMccmoW66pDmclsFLWNz9+bEGQ76E4T3SMCDrBWHHScixE8NGHb
	ZoK9kuAREMuLMoUqZ+DiLqgQAjGJH4fC0/MOSRMTTBHSO5t1HJ6Z475/CU+6S6L36Et49iHtcwF
	4gy8h0/PInCru+PVkmkmdZ7eIguNkl+GLbUyr1DXBYb3N3IrieC4tATHZYn6x6o6Fbp3nQ68M8D
	PzlkTIveEIkz1nLr4ovPpV6GENHN3XjFcCN9c11rbMWJ0Ix0G381dm9hL6vQsmLp4zwkUQdr0KI
	7zy7wiPMnV
X-Received: by 2002:a17:902:d2c5:b0:2f5:961a:4f22 with SMTP id d9443c01a7336-2f5961a526cmr47106125ad.18.1797833774479;
        Sun, 20 Dec 2026 22:16:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c5:b0:2f5:961a:4f22 with SMTP id d9443c01a7336-2f5961a526cmr47105905ad.18.1797833774013;
        Sun, 20 Dec 2026 22:16:14 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:13 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:08 +0530
Subject: [PATCH v4 10/14] arm64: dts: qcom: shikra: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-10-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: fP3noVvNQiGee39VxFuO9f-aoivMkWmm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXy8ZjHtCpCPof
 Dx/DEs8fzvRAcTSiKgCy6RpEiPBlkrBmWc1rAKEzyAI62+apQUaV3kktt7A3OA7P6P911ETa8D2
 Q507OILC9Dn5f3ZNSrT19rk9Sd1zFG4=
X-Proofpoint-GUID: fP3noVvNQiGee39VxFuO9f-aoivMkWmm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6X/55r5A913y
 8oE67P7dKsdf8ewDh0nGpqKazLEzJkIc/XWkPUvIk2oGriL3kSC8z/TJS+fB0uCflXvLs2pqGyw
 QWkeaA5v5gusv3y4ibxYSELgjTyGQgtMIMPtLLyKgcTL2j39ff7FjT1kaA0zIIzu07fyWNGVFXa
 atlQmTt9ZM5HYdlLb5cYq0NVNStf/vpsejopyIs6F8eq43VuUeh5qDp/lT6+HtR4yr67cPLBb8q
 R2bBFAABquXAWzSmvZ4ZUhmIJoY29ABWXHeoJ5nk9geUV6EmdXUHKBtbAnZK/NCaeYaW2zqaE8b
 RZXDEK4FfxoVgfB65Z6/9NOwl/xwAuVx9UiZHpxYSyhcnYaQ5uvom/bDLnPUIOno0v4E4c3zZHb
 sheZht4bwJ7MfN7suS1fwefooqWKj9KxQ3kSgCkbrqB/d6szlX7kD3hlUH2DdwIxMCXMt9dino+
 f7Tf6BETFLsNkA7bC5Q==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28c42f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=tsJniCoxF0iYytplHVkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Shikra.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio87. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db1756982328b33a54e43de339377536954f..ba44059d4073c48d6b73e650c60b44d927317c17 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -993,6 +993,13 @@ sdc2_card_det_n: sd-card-det-n-state {
 				drive-strength = <2>;
 				bias-pull-up;
 			};
+
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio87";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
 		};
 
 		pmu@c91000 {
@@ -1306,6 +1313,20 @@ sram@4690000 {
 			reg = <0x0 0x04690000 0x0 0x14000>;
 		};
 
+		gp_mn: clock-controller@4713000 {
+			compatible = "qcom,shikra-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x04713000 0x0 0x1000>;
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
 		sdhc_1: mmc@4744000 {
 			compatible = "qcom,shikra-sdhci", "qcom,sdhci-msm-v5";
 

-- 
2.34.1

