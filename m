Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612806;
	b=WZBuW3xoS41ifXXJJMCeMj54PW/nuRzy+otghJeVS2tFEvnukTHJJeVBBRP/9n87J98I
	 ZFX6R8LVuCYbANngGi6FudRwxUm0mAjfZpiPnVkNMYBeA8Fji1oszShEVQwbFuVPwPui4
	 d9g1tvCVlNZ6TM71bGewuvnDI4dSo9qlXMq1kDVPNqQXqnVUJSkiEmyxYBs2VKLztoR/g
	 KsqMDpO4QXSwWXSrbsmlWgK2I5Vc+NTGZhZlc6rBxkTc3vLb4QIovgY/w12YzcQvI/zez
	 /XDRMLU1Wj9qBt2Rbfk08pReF8s10wrgRtX+XqfkcKmQfkNZUwXlP9igHtVdPOxpcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
	b=VtKsnFmSCSkbuRKGbwQESGluRDFyZTejW0TF+bBtAWvuhOD1lzCNrCypfldcBJuj2U1c
	 hQLZ5+LjPqfatyJEQp5yqW4FlY3yX66AH8mXD5TBcmkFWbT/xkBfTd88whNCwaPiNn5GV
	 3MHjdd0QEihXJQFJCOv6cwxXvH3oI/w4AUQPZT70VhjKPP1jPPwqb1yTBSInURSL4nk3j
	 2csp9GDJZPYhdziVUrKx0KGV1gX2ZihqYmgWmGY7kdtFJb3zD5K+a0mbqSDXwX/E4wtTr
	 YqsDieIHgbMes/opVuBNCwVaWmRVejuh3sHWE/mgzEjMFP5QnrVcu1clqN1EE5mmg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZL8FUs7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvrdxQcv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4AB606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4AB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZL8FUs7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvrdxQcv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu0GL1053428
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=; b=aZL8FUs7+/J+xu4Z
	YidulG2Ym9JmDQT9/kzRPWgrJWBwkZNRNM2YKvRaSKNZQqG4Bw5QHisCsYp/cIgZ
	/czftw5bPkgbOwUjW/zsuGHjMXN2esNc4mXUQGMLGzvYAQHLDsoQS+ArTrg+/nlM
	Ls/gZgqRrCMIuFXzjvnbcP2y0fIKYHjvwd6LkS4OPIqXmxQpAGuw1dPma3rfVaaY
	0SRS2kFRWKCqU6DGlXuNKwhkzTqL4bdWrl5XcY04MMOoPQO/U/vhhYgC2rTq7fXX
	GU8uTuQ6XWAjS1fIrcsAVhRszVG/bXvVi3nTo2dQxW1eV7C5J38VCpxevtPjMATG
	4e3otQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpaxw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1911634a91.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612801; x=1798217601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
        b=OvrdxQcv3dnzfdDnwMdFw0QeRp5sUOfSqL1PQG1Ba+oMvQskFzjZo6TPhSBcawi/FV
         vejG08I+gbbuGcfWU0/u/lQ0NNR9rEFHne1NXgwud2CSQXg45J34XyHvoa2wJ4+K96Du
         fFDnn5e3L13k4S0DNTRM87zqJnk1a/4vOo9EgNFRNhOGXubU5Bqnade76WPLfUcygTZb
         vax+AWhvX7CtMTC2f706rgzzuZq8p/X7gzgyyk0379Aq3msceBGlEvNM1kqEpMrXijRF
         n1R/NXcmWstdkZ5NAJymnNzDsFldngF65sDv7SmS/mS24UcOOVcNFoJiClVL5Oq8OTeJ
         PysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612801; x=1798217601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
        b=BG3JJQgAKj8vOvEd5MFCq1/q1tWzW6sV06myTNM4q5pJrpey5+0FG4SxvWC+LMcOix
         z0RmeGIsfCEzHN3d8koL02s+5EZYz5HhWwg9M12KdmKb5npr8keHpJWH6FaOmIfuSrJn
         Eq/riFp9TlmZsK2aeSVPDPysNK/obVTuTYDYobUOa4kCPTzIOcWj0wTeHOS67DU8i3bE
         VEAX6B+fCvzLKZKcAsNyGclElc+PxGOQm1pJbIOytqSZNJVty+I17G/ZiC7dr2BKdzzF
         oEs1kXsCoMyqpZU/88wey0mIj2ov2MTl6nUFaavXTyuMAyF5f0yUsGxz1l37Psf9cbA3
         C+nw==
X-Forwarded-Encrypted: i=1; AL+hErGTGoqTmnty9/XFs4MhXhlqODg/LeFxWO/pJjFAgRz1HCyWBWTN/hhM6+pGExGtORx6fNyFcjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOsUEwUec1uyttZxbTZidJZvnArV2/kXhsqIxEpimCMlEK9iuc
	u8ya+niyFVMI5xDQTaGV1tOI+qYQxYZTBWQ7IRloYMTx/824ewhxsCJdGAv58VTAwGGVXzjk5hl
	2R64TrYe6I8xNJ0oq1RY5TJNL16YW2U78sagPhEveamVrAMPNf6HJhXPB5A0=
X-Gm-Gg: AZFdTZekGxx1bzemZ2IHU6ZAXTqzRexxQLeI0Ae1xYAf6gu0Nya4QCGOQKwqVFLZAd/
	Q9VHPnOlcrBe5yj7FizLqmlBjoKJOWSliFvvRvKctj6zPl5DpJGafIHGPPOAJD0R6PEB/XCx5o+
	OjdZDpvfU1DehOJA+N1LjxrWXeCVc0dxjndvJMJVjq65dDsPDJ8ThdllKfjX61XItIPEXV84hTU
	w32sF2ZkeCqFidmHVZ5zvT6lK1i4owGNwLWd7W5aIqzgPfYvGDBUKgKuYV+NDb4i4aATNVUMDIS
	mOp+5G8tWhaU6p4DATTr0lZQaEpIhSbgng1K8HjmtddhJPoUTewRJSKmnRAiIcxKcr1Rb36gInk
	MifQkCcQi85ZVA5qUuCml8dUFgUimQTM9aCDSyC6qVPiLpwKsigaM94B8vLhBckaeaz+xLNSbAD
	16k1I2UsaCaerJ8A==
X-Received: by 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr4785804a91.27.1797612800553;
        Fri, 18 Dec 2026 08:53:20 -0800 (PST)
X-Received: by 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr4785777a91.27.1797612800037;
        Fri, 18 Dec 2026 08:53:20 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:19 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:22:51 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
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
Message-Id: <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=1895;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=OUwtzN8SYAX2Kx1n8LEmOSMIybeA01BYwgspIEyD+zI=;
 b=oYPFvIlIvQxQL7njTQ+xJJIds2GRa8kW/bulZPylxOdG3LHWH0xkAmXKLu9k3KoGWLA4nm1Fi
 jGC2jw1oyaCAjb5ibPCpkCk330gZWrCE06RSs5NjYPRXJgzULGGarRl
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX5XkZrs+XFn79
 3JcH74rV/A4USrpBjKdsN/69fmGAicMt1UYJhhKl8CKfWmOLWWeLOPGBIXyN1K/8QFmEl7m6bOv
 1PiDmabKzmvJae0MuZ0MBZkxDZoUiI0=
X-Proofpoint-GUID: xyhqOl2Oa2XfFRFetMStxRadtT7WhTHl
X-Proofpoint-ORIG-GUID: xyhqOl2Oa2XfFRFetMStxRadtT7WhTHl
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b256501 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=O-PAig1LgHtqCISyW_MA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX85OmFRJ0beD8
 EahE0hqLEBHXa5hE0UyIVTeJXnG2H3zLHiYWUKy9ga6ENaXenP1/g62WwFUEz7iXWp7qwTOx7bW
 3m2RhZcfv8kB6r3eE0L3zsdBxWA84z9BZRlI4pZua5ENB+op3cE/Ccz7+YzdE30j3eLqkG1m8oO
 SCQgwEm9Ztsnap+8PgvoM+RFfYzoJdgqh3aTUrQWTeU1aYAZtfYybTmRgCDCQcyVLstSgbCB4nW
 7bVmhf61ql5tPELAm41F4DftCAIyh1wk8MsU9i/5RBrlkRexjrdFzaKi+7h1eM5dME0EdsNr8GH
 GhdsCKXoXlvGBgfjAf5k8bDJdK3oDxVTuKNf0rhxm9LB648Lva2r4wOlgx47uz9EUbet9Q8D3Cn
 YLn4tOxqsQU/fOY9NGqEDyrOSz3nPeSE+s4ESrG0Ye+WB4E3OAnNGLXSoOAfCzXwJ/pX80fyLRn
 w86XYUMegs2pviHINgQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180067

Enable the Ethernet node on the Talos EVK board.
Configure the RGMII PHY, its reset GPIO, and its interrupt.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v5:
 - Move PHY related pinctrl states to the PHY node.
 - Roughly sort Ethernet pinctrl states by GPIO#.
 - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
---
 arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
index 2ec3710a227a..c95ed55eab6b 100644
--- a/arch/arm64/boot/dts/qcom/talos-evk.dts
+++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
@@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>;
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
+		rgmii_phy: ethernet-phy@1 {
+			compatible = "ethernet-phy-id0022.1620";
+			reg = <0x1>;
+
+			pinctrl-0 = <&ethernet_phy_intr>, <&ethernet_phy_reset>;
+			pinctrl-names = "default";
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &i2c1 {
 	clock-frequency = <400000>;
 	status = "okay";
@@ -193,3 +222,19 @@ &sdhc_2 {
 
 	status = "okay";
 };
+
+&tlmm {
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio105";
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
+};

-- 
2.34.1

