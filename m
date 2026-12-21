Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833750;
	b=slKyudrvwqH5xSN96ROQGcZe9fP+xDNtnH2uOqYDMDq8KB5KSIFxclMbgxCNB+2SnfT0
	 Xl+C82DCRembHGEAUbGkbw8sbybY/mVTRRB03j2dKn5gpmuvQ/UG9LfyxzaQcQmTzgQ0x
	 FR9CCCNWHNi49Uoe/necew3Bxl4FCi2sI+uxUduUm7yjWXUW/hX52SJ47InVdOR6atKNT
	 rv+OyxYnMuaohRIS2+uMY1dEGQorE+KC64EKVjzAjLg98HR7UQPVMvLLoDccEJ5VMjNj1
	 OOe8PfRi8yHLFxFgrELKxLhi5hkwTLRfRvCBAlwjk5Zdtx7xCi2oZjKZTDxZ6vSKZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
	b=EPM5OTv003eDfJyqGJpxozuVNSBBAULDRKST+ou3aFuFmX1rY2A6GRcUw/pJz4gwyBc0
	 DZILSMY6ktppDscbWn4QZla/WQW/so6Q5v1kyS/9nspgulZoqEsxxC5tlukEh+4gporWM
	 PyvkksuC4la7wdUPomrQg7WnLFIQNqzvGx8UDPuCZ0Tmh6d3up+Xx2VRapQh89Us/o8F3
	 C7r3q+EYkPolQNmXq6wl5k3DyKJEDAUpTxyXwDPBVH6naWvNdJ5KGFlYyPI3Qv2E+AP8y
	 lkNyCtIoCJWrUehxBvo7wnZuT/jjOiqX3Oz9ej6/R75kZKWTdfQfZJM4uzD1+iMUzow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C19606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C19606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aecg3602915
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=; b=dhuU8ai76ediYUuF
	TBPCtdVa0ARgoQfPZZDc1GAGJsVMN2Ddc0natEtRap2l1wFXUuLKzxbp4NTiExR1
	o5+cqikVVUp0Oddk8TKRjuE7n8GP8Wt1h8B2G0W56f3M8sPYTu9mxWbA82oBcQQ4
	HRqResQd72Ew/m+bi1F6vSxEJ8m8OUbwmTOJkATc6xrt9hVipCT9NQixTcPAJGgq
	5Yfayhkhr9WCEKCZMMvwWkgmf0vIHkHwKiRAekAFlLnY060VJ4DeXsv3ZYpSD3Lq
	0O5DnG5fEO2unOkNCBssIOUesJ/9XVLcyDCEUIr8BOm61vdgYFXNHL+jwWY3Edxl
	iv19/w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4rtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f716ab12f6so12862785ad.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833749; x=1798438549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=WVlcBCQUX3uWIwr3GI2tJ5fZ8levFTJiinQ/wVL6BOjoO/ci6XI880J6JAlWJ2o2ot
         FoU+J2RVRUY49/kTg7/BpIYddPyQ3dBU6xwCl3yUY9wkGo63nxUJQsg7aG18T86kHhpe
         YYx9vETKgy/jFvf+PLiDlSQRJrJF3hxs85rhnbIz19ewIEnoiT/ZQN3BoY5vdSzj41NF
         rAGrj/s5vQKWA55j3YOFLTmF6lGGKSaL+ZvZr3TlnXW8HF5U4fogD2KlxdGfz8cwRQAs
         pvnpvBh1o0OQ7hI2Tu0TpHzZr/7n4S07r74fkCKw2hJ9c75u4z9YYsKp2epxLoiQ99Nn
         cptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833749; x=1798438549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=nBmIjPgMHiU8HB8KmxYlw8mjE4qfdyRuYN3lLYg+acTXmyBF1YCQQWy4E4VQcJXtWp
         ukITYU3mRJCYLGNJAyfh3mBfLorYVruPcy6amFzAo7rlVzlSxyRtEJIf5nRKIndPIYdK
         VBd2DzJmhO9X5RNMv1dyNIiwau372ZmXkBDcFfqqrfHRETkbCZ2dvjBrIQm+1qSNwaEF
         3LA4uaCUCOzF1sxllk2c4dNiC4QHRlA5ZE8rgfkt9MraLRu8mDP+BnrZSl5LmEDfVEco
         76x3Td4kMjbfMOxF3Q+x/CyA3BzCXBp++P4jjLid3QKteOvqkhFyx5+k9UD4SnmNar+0
         jogA==
X-Forwarded-Encrypted: i=1; AL+hErErXZozmtddxs7euY/M8Bd8bwUACPp+PdLOKlnK71QxJMvlI7M+QzrDGKsHWyB6S6NZ/DCRGsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwckaN1KOfV7hH4GQ7Y2/w7mLumW2t+cHqlLcDhNuS4+VkzQEm
	GRBgYbbh0t7H+Bfgz5KA5VG8BQBFkpsKdlm8KHelaC6Kr9UT9N/OdED4B6vUO/aa2fnAfpE5dOE
	vmM1klJY4dkvENO1udeZ5j+v3DvcvaR9e4u1yPNcQEyfR8k1ONZ8ls/lGIqM=
X-Gm-Gg: AZFdTZcjrQo56pxb5uq0iB1zBsz8GyJ29qKTsxQe8O7TnOO3l/FwxPjFelGlBOWy/Da
	ZSG6xx/1BupwmsPke+26F/IUv8+6W33tOLNPZxa7FqnjDrTRjRYeCKWpvNmn24LnKP3fB77lkA6
	6PE5HW1Pjwr9Gl8kj+Ykysk4+8YhRiQRvwkF0RdigA/Y0J9xAfssIQBt7UP/Tv0MjR/x5zqBjjC
	S2M6G7bWRo3xmSdGVrgTihexftIq3jVRCFKbckDpIq15qTGbvO7s8ptibtUVoHJEw+WqmxaUQJ+
	ETPaLSPKcMvzjjvXXh9h/XRf/USPXZudFxh2Waz5e6WzIlz0g3KcDor6VdaYnF9L8bKqu4s6cUr
	2SiBYGFL+PkpFhGEBJJLjf7ZHhcn7NDGS2bk9o6Qha7BEc8y1Fto4/LUyQ62Uz51wFehf9eWByn
	5Oa5XY9iji
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217145ad.40.1797833748672;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217025ad.40.1797833748227;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:47 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:04 +0530
Subject: [PATCH v4 06/14] arm64: dts: qcom: sa8775p: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-6-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1AXVW/UWhnIx
 RKfepUhYBDIl14BlMdul5dKgk3vMj8VcpqJEvf2lOcPGjxhT/ziXiFoPYWFb+eQ7M/SfJkDgb7L
 3IjLKxGza0gWdiLLMnilLDq2SQzGdvY=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c415 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qaJfFEnBwp12TzHMd1oA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: DfVuyAnI4YhkKxaRFIux2n9jb_babTu-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4b8uNY2R2G21
 MLHNrK3cLyWMvk3Wwzz1aSe/GrarwaJFrrVdufCOGe/Wr5ShXZAq5MiUwsCiKNN82GBiQCx38Qt
 l3MPH8yvIB2GKtElrxzdY+4hbMWxoOKoK4qTSNZ2tfIAMBM23klg0P0qjK1zFTWhKzWqpy+oDQS
 +dDWSZVbFM49Dqe1ILU619Mbys+QNhzut+5jdUj+lHWYJzitCxFfujwRTJNzWJW1T/kvYQinKxH
 rPWsoH2vODFccAt/Dwmh8VQRbN8X3mj1gQ7sMowzsUjfN/1/rZFnmd4PqzC5tZ3yDhms3ms9CIP
 QrskSOquS1v4AziEDlx20MQ9SfO9ZOl7JZMYtg04xdyICNLOYlevHNJzxbZj20in5FjpTbiXOKm
 fv0Ao70I6tcGwgPzjiRb3MWiYGMNQ+AMOvaBQbBhy4pmxgvDpW/9IKSkiE0r26IVLicryfHlIJt
 YPD5ZPXdE4gq+S8LsmQ==
X-Proofpoint-GUID: DfVuyAnI4YhkKxaRFIux2n9jb_babTu-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SA8775P.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio35.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e1cdbb7d67a992172861a5a10a05a..4bba23df8a95d306867e22c49981dd8c22d4a6e4 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -1849,6 +1849,20 @@ lpass_ag_noc: interconnect@3c40000 {
 		qcom,bcm-voters = <&apps_bcm_voter>;
 	};
 
+	gp_mn: clock-controller@88d3000 {
+		compatible = "qcom,sa8775p-gp-mnd", "qcom,sc7280-gp-mnd";
+		reg = <0x0 0x088d3000 0x0 0x1000>;
+		clocks = <&gcc GCC_PDM_XO4_CLK>,
+			 <&gcc GCC_PDM_AHB_CLK>;
+		clock-names = "pdm", "ahb";
+		#clock-cells = <0>;
+		pinctrl-0 = <&gp_mn_active>;
+		pinctrl-names = "default";
+		assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+		assigned-clock-rates = <4800000>;
+		status = "disabled";
+	};
+
 	usb_0_hsphy: phy@88e4000 {
 		compatible = "qcom,sa8775p-usb-hs-phy",
 			     "qcom,usb-snps-hs-5nm-phy";
@@ -2515,6 +2529,13 @@ dp1_hot_plug_det: dp1-hot-plug-det-state {
 		bias-disable;
 	};
 
+	gp_mn_active: gp-mn-active-state {
+		pins = "gpio35";
+		function = "gp_mn";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	hs0_mi2s_active: hs0-mi2s-active-state {
 		pins = "gpio114", "gpio115", "gpio116", "gpio117";
 		function = "hs0_mi2s";

-- 
2.34.1

