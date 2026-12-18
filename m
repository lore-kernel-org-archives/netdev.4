Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612798;
	b=ST3UYwjFkixU8R2zEMlwGE55AOLYmCxavOCZEQ5ddtrCCGRA0VEhe0ZwTTAw8sXs5yNc
	 +3oRh8VG1pQJJhVzyIaxTWhTMbG23hxjv1D689sKVJqYemvTjE/+25hs8AHk3bnypzmjA
	 NTHp7M7jKk9pcVg0O8kQA6aCZSBYm3E2sW/tYPaTBaWlSgbjo3S1sEE3vAtmhFyO7GbPC
	 XBTBqRoUJQGXaJM2yGxdmceth/eCAkzh28xeeqkkYXUM0jIvW5z5qulrfBTObRyx8Tgom
	 FygTcyKDbJ5/9br4aSO+t7VtTcU8uj9TUE9+NXkK1cVp/eK7NzNARaPaYx95ua+5EIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bjy1FjYECYyj8u1NHDAJY2QayT4P0ZoiRWTsFAabF5g=;
	b=d/QrMVgHEMyFrjiXKqb5LIK/9hdcSu+ZE3+FbvTI/zm4g1nhU9CKlvojQClERJXsWhGE
	 H65s/IysoZusu3TapAZwLin0BayjX+jeoW7udTfhi/a0vrzcmaO7lhJA73mywD3jBXjxY
	 2ZGR3usGIQ5N/13dcg+vTMzbZdVTeXC+ByIoZECE0LppgrUMCdJU47EMVrzV1Egqd/vM8
	 YU9htHWGEVqjF6AlWNRoHNUEk0X4fBuHwfCvgwTKabBcOXYTPpX6ALoF4t7cuYvmWBnRz
	 lqh9zLczckDP00fKvA8ITImY7EdXYwBUVsIo3NM14tqcC8RDxhVHOHb06da+ulGNn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cg5JkfoS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X6rXNXf0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8805F606A685
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8805F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cg5JkfoS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X6rXNXf0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu0Td3034903
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bjy1FjYECYyj8u1NHDAJY2QayT4P0ZoiRWTsFAabF5g=; b=cg5JkfoSIXMSCCDO
	d+Kwm0AoC+OowfNa9OpXW+peCTVRO/Og4QjCzzavjO07Adfu5vT8wAakHcc0ia63
	Ew9FDXN+VLIzfZtFPi3XHRKbqS+vdDPbdntp65SavBQNeqm71WfNLyMwmtPzjDac
	yeglKpTQnDFHudxAnV4f4XC1JKFT8GMJ6iNw8oOWZG2St7CqUwFLG2Bs7PuWXuaw
	v6W95n2Rz16tsi9koJ0bRSThalBM91VM7zBRLniL22NGIqO70CailoQ4z1fh6q1b
	/gEtmXyqC/2Ulkdg4nvTHxtYCOqr94IAR/Duj4yWkytxUurd29gYIe25jWdvUXyA
	7h0NLQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp2j5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:16 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1641793a91.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612795; x=1798217595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bjy1FjYECYyj8u1NHDAJY2QayT4P0ZoiRWTsFAabF5g=;
        b=X6rXNXf0c40uUbkPBcDu0GW2XffJOHU1v9cfoxfMzta5YsuHZu8JwMamLOKbEiXgir
         6OTquGMKmrhMgdhdmwWNacHe0BKIDQ/pDoZxW/MMDaVZlq+eW6eW1zBt4jmWqyWJ2DG2
         u2ol/th5fQYFqLz6hTYdYEs/MEZq1txRq8QCx2skFneyNUwzxwaPqPZfZm6XxyUh7p1v
         HbfGoIhJqZ5bbRtaaf7tbbaJWSL13tYXAhCapoCacxIQawiORJhKsSh/EnHCI274lQVY
         89eBSJy399+yIxONONWYfFSyhF+HWjOBxee3OCdy3D/VucDjvdqiYmTGptSj8ZRx9koT
         GlpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612795; x=1798217595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjy1FjYECYyj8u1NHDAJY2QayT4P0ZoiRWTsFAabF5g=;
        b=HCfaeqmeYQNcJij8aDdawYHVfQhu9RJ9nu3PXU40iB8U1g4IZe5JwxpNV3gdC6lBGD
         CwyYNi+XKQicm5jdgaGdx3RpzYoWAKl9weMHylk4RiJraSMGIed8p9mDwW3H5Jwji6gS
         uY7MM9Vp4H/sqRxwquQ5iFHrsiMR7iejHzwAmgJDeriSr2ae1/rCUfcWQQgV6nr9Cwsw
         3u6SlLqyc7zhku7ip1hqCfu/CMcRUltVUMBSDMvA3Um0tVnqS1LhJEvK1hYjRqSZwef2
         jNWFk/oXMGtqSoU6bzOVqPm8vIlmXpZn4hHHjYIZ5KJfDp6KjBSq0sLZnn+3Ud1N2XZi
         mTmw==
X-Forwarded-Encrypted: i=1; AL+hErE+wlhxrxPFX5kgVQpQRXQPUEDAVSKa43njSbMXTGuuw+kuyxJZ2dUO6KEOnMz4R7+93vnJE+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSuVvGERJd4mT8xQCxMTUGFae9ZCyY5HNI1kUVze5Slx7vVC9G
	ykyN7jZ95PalWebNCiiyHf7g94hZYJQDc7DxCDUmZPdfGYU0xblOHvYB6LbPe816Txy/42XZ7rz
	aOHZs9U4zOAui3NZg1ejEqJSFT2IJ2if/srWRpfZlmUpFuk1TK69IaPr1+ck=
X-Gm-Gg: AZFdTZfKuyJabmWiFj6YAkbU4GlScTv1OYovCGkqzSydBWCyw3eenYTKA3SF/VgHS7Q
	vWj9j+DIlr1O/yr1Ph4gvOxD9UQToXi5dTaJ0RgVEV8MTH1g6WaWIyfN8hls6x5TYNI6YeGQqiz
	Xs5UQdP4kUeOnyIGAAw/2k356Slpww3124+CJt8ne+DbiutT5XIz0J3tRx/LUZmLWnGTeF8PcnB
	4pvYNS+iOUk72vWep/6iwks033+thJFOMTNo8YCuezXNpz2cDqBYTMMOyHf5MTq5Hfn7VTxLYes
	RhBhbtjqF9PA2ZBeK8XEY3h04KVLS2aYiwrhCp4Yolp7dkCCzqwJ0rcFsB1/pRLQze1eNDPVsJW
	cwXdwGVZpUO1AF4hpYk+M0SpxOzvtczim+8I5X9y7/egQoI+cmlwSZE7UQQ7eTOuh+ETp75p1CT
	d1zqRvHPwGmGQIyA==
X-Received: by 2002:a17:90b:48d0:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b9701fa0c3mr4943846a91.15.1797612795362;
        Fri, 18 Dec 2026 08:53:15 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b9701fa0c3mr4943827a91.15.1797612794795;
        Fri, 18 Dec 2026 08:53:14 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:14 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:22:50 +0530
Subject: [PATCH v6 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet node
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
Message-Id: <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=2323;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=n4CUlSPOLYC0GDxZrvRFEE768NwEL8Kgrdwq+k9KLgg=;
 b=m1xP0hQCGdY6m9aFzGZJFMLG/p5DJIK5FiLoAKuWj7l927di22cQyk1Pil/n640Vff7OHWI6y
 ZQbdImqGtS1B6C2msMqf6+s0iiur+xTVupmqQU7Fkm2bbuTuVlI3xQY
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: K1rQZKoMPy6h0wxxH1AZL3V3638xLMsE
X-Proofpoint-ORIG-GUID: K1rQZKoMPy6h0wxxH1AZL3V3638xLMsE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX21brpae2jfbS
 xig6q7Wem91xqyi94Ij3bpQG1FXDPV2qB5Q5HRJC9nLmaK6qEqlGl3CrTR0qvDc6Y58Qqd2F+5B
 d/6F6dXQLIizU89PnOrayhuWwvuWidw40W4c6b3LlgVJc5le8l9vIbtLZggfk8+CjB4wmN3vnwM
 JMdF2TUC/cAqPkZPmdUhyTeacq86oKaP4TCfZAG7+hiPjsm7WJDrvHdMpcG4SMp7Hg5JX16WP27
 fmVgm4l+yj+uSa5MZHIdKYrFOrb8lv75eL1w7qWJerUnEzSsFeDTWo2kKPNVXwrnbnB08JEGvar
 PaWQTyUGv5o7GrMJ+CnyfhX4qkAvkuGhNkMppnFHbJlCZQq2kjt6M2y1xk4EHMWivlOyq69cVkl
 /Jk6k239PnD5Lg3oeRY60gTAlsRvYCmHCw4xshbchEFvO9m9Q5JG2pCr1bxF9S3krOM8TLT4XYi
 9v04S8A7nuZyERaDt7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfXw94Vh/NvaN1z
 JjI8Yby3k9Q9vqJ1LgHi7OljSZ4eO4TVdN02CKtJ6vGpR2/WC6zxIKJQ8OWtSCVpHaL6MAKDUzH
 BDqjHJImaUQjwx+WPLRb51ZEfgm2gSo=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2564fc cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7gBMkAJJJI1wru3UXjYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180067

From: Yijie Yang <quic_yijiyang@quicinc.com>

Enable the Ethernet node on the QCS615 Ride board.
Configure the RGMII PHY and the board-specific interrupt, reset and PPS
pins.

Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v5:
 - Move PHY related pinctrl states to the PHY node.
 - Roughly sort Ethernet pinctrl states by GPIO#.
 - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.

Changes since v4:
 - Use level-low PHY interrupt rather than edge-falling.
 - Removed MTL config and pinctrl states already defined by talos.dtsi.
---
 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 50 ++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
index 142dafb04324..3e036d7056b3 100644
--- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
@@ -346,6 +346,35 @@ vreg_l17a: ldo17 {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_pps>;
+	pinctrl-names = "default";
+
+	phy-handle = <&rgmii_phy>;
+	phy-mode = "rgmii-id";
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rgmii_phy: ethernet-phy@7 {
+			compatible = "ethernet-phy-id0022.1620";
+			reg = <0x7>;
+
+			pinctrl-0 = <&ethernet_phy_intr>, <&ethernet_phy_reset>;
+			pinctrl-names = "default";
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 104 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -537,6 +566,27 @@ bt_en_state: bt-en-state {
 		output-low;
 	};
 
+	ethernet_pps: ethernet-pps-state {
+		pins = "gpio91";
+		function = "rgmii";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio104";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	pcie_default_state: pcie-default-state {
 		clkreq-pins {
 			pins = "gpio90";

-- 
2.34.1

