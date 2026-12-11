Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998295;
	b=p6Xoxb29nuVr597P4RuwCkxS+FsW5z3LhS107Pfq/nBas6rZNnoKEM9Ycwg7TStubr3d
	 5InFaoGkk3QnIu8LnvvJtGwddLZTN4DUgyUxR84Xxm/AxKOniLCRt/lP5imjGilzij2uK
	 oW0/UZGK0kOMV39dQsUahxBSUgYiE8bZhGvM9YFIzzoTIl0zdP8jBbhmMAtMXRGEDK1q+
	 ZXoSiwCRG8OH7B9cKynhYuBZgkdIcxbky3vYPaiCkbDP6a7wc6LwIhKhOThU7ZjRCgeaV
	 qJK7uCxyr17+t3xDfsxiJyjEDf3AgGgnHJjHkHNttjiD30BWsANNTtxheZU9rvJn6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
	b=APkrP3w5sxYnOBuUNru0N7pVfz2TdEwkCSmGiTdymn/GiZtaXB8nZtwkN1HAB3ROXeDp
	 FSLV0fQ43dBTqE5oeCVcBDUUMJCrJHeQY3ak5oIeGTrqkAas/3hPqKpVqHdHkxPNWw3+N
	 BFL1Mww1gbclzjCTPSG7KSq3EQ5/OSPW/mMzYuUnOarnofK5ImwUooo5eLgCYr2COd0RV
	 0NKiTJ89LpndXPz5npGH/F8JKRQViKMTx4pWWNJWYtNVtI9EFrgWaomALBp/wNVROqf43
	 m995siP2ism91CI1Twc0Qfnx5/NPoJLHWCiqI3ZDQw6e0zOymz9E0SgjcROSzPTrO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JAAnZLAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cNp/DmRb";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F30B606A695
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F30B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JAAnZLAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNp/DmRb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pHZ73882516
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:11:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=; b=JAAnZLAuRxcl66Uz
	JvoRVVbjlONQK6KPiERS7i1Y8yHAHNugz4e9uj0i/IbtSSYRsTIYQOL4BOIgxbMZ
	hM782hSg0LF/Sc5HTjV0t9Xg5cR2guAlXe8Co7beyMOPDoFZXJosIxK4FzW9/Zld
	0kf3ZA9USdRmXqXmv7r/d+wpRo/eju/SSDRT0CRYyEdwE3GitDNqrfYb0bxHGrpX
	2I126CUgUsce99CQYAM1cCCOxdf3I5KUgALWaMrXek0WieFWluGNFV0E5aZt0yfc
	Sjrn49oZ1BmEy21o+vcrqsAWkA8rMbnMg/lVuccYy5lzKx16EOohEq8xgiwhckOj
	olAFMg==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1kx0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:11:33 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c734afb8deso1346440b6e.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998293; x=1797603093; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=cNp/DmRbNeISmeoGtbLi49d4hQbDhHktJa1OpP5s8EgV0qBRKukG29SMc1fZNrxOfl
         x0rm585C80VcIi42Gg1OoX9GPR09bdOsH2QL2Gm/WjT2tWKUtsDDwnKxylpBO7eQ5ohE
         MA0umPTmShnk0FGpdzOnda2+0v+O3GlmG9LCH6puI1T1hkQ7jR6akTuuhg55wzJ9aPtL
         1yNKk7YWqNFrChRo3/+j4JJmuPQJnBkR5m0DvTOh0Xh5ZldpMJqOLlpwN4J1spvGxI7y
         jGA8tSvrnjQ69LEO1HCd0b0dKA2XuvGK24d7wj3BFyUJnRM8FfaYlu05d6T1GNiaMOn7
         sfTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998293; x=1797603093;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=aIY0PDftT316eqHKIvtPACqhjJo5HkDeLGKBA+lJqb42v94tJFQr+3wkW9mfOkp7gK
         NCBbEDL+QSXhgK0ceuDjGEoI6GUw81puxJ0AZzQMgmQNAhnaqMIum4bnGzjyRlt+skfg
         qVkgE96w0QBXzYMA+oSwzHgcOjRH/FN3A+n+v3B9yCinVR7N1QecRVt2HoiqNNgW9tWw
         vIcov3i1t/NXh+YBoeykQqUuvxRSldlNPKGgHwILrxXdrlTPW+1yjk0pSiKpCpioUxUg
         ynie6PKdf9KOW2IuvBYHc6afOpfGxz81vORdJOewLeFmVa30BFJeFauldmalZp0FXzOd
         Caww==
X-Forwarded-Encrypted: i=1; AL+hErHa+K5xHCBLDkQ0rYK2PaSsFToneyKAvqPl86X3l6mBnJk3AEyOEYPivpgjrI2nM6o9uoIb5n0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UbmK7kRzLMV49y5KeIVedvGVWPLYjyvYeCq1vXgLNgPpBvdIK
	ad4PepE1qqvJ1R6rInJbhCpbzwCw53Tsl5n4sc5k3fuTk8Dj2rfvdYfgqkQ0sHIxNU8rOcfc+5u
	j74rFRSq81eqTsx7ZGkN/lf238ni7NwiPm5FwRgdUSl+qvUHlN0fwnSOk27Y=
X-Gm-Gg: AZFdTZekvIiqUEFuYwCEojtX4uROgSEaAe2CvdXnSY7YAZl7gOZ3xoTD6xcf5M9QveO
	cSvPaFX4dKGeKXeGnbgWXPTUi7OsADWK0s5lz/qLVh1RKMEU6FMZ9SdvQBPkyZdAPrEVLHEkQuv
	1Pob9e4oLljw0ClxXYcNN0n4sV22ptPuvmzi+oFgfpKJUcgH+DI/+g5TCgjS6uPslrzTAAug7x2
	DL377SfCRkh+2Lo7aQtv22oyomumnSmu37mzwW7PChF0omaWI+lsVWXL65ergteAg59qRJ+F3FM
	aaOOJXVNr/ZhM6by2/AkOVtD31MbGL2/EPO+u9olF3TM6aJfP0eoiSItv6TVQwgfavsEkV5VBya
	FDkagE1C3Jcooxwb/AovA/WFSAahqKlc0WZw6NfgccQq9vDUdZMgfXlZhl7tHzBVeW5jqNdB2ET
	9/zj+TmwUz5chH6caj
X-Received: by 2002:a05:6808:2396:b0:4e5:c2b4:33a3 with SMTP id 5614622812f47-57fc6357056mr3109091b6e.45.1796998292759;
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
X-Received: by 2002:a05:6808:2396:b0:4e5:c2b4:33a3 with SMTP id 5614622812f47-57fc6357056mr3109061b6e.45.1796998292328;
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce0dedcbsm1028328b6e.8.2026.12.11.06.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 06:11:21 -0800
Subject: [PATCH net-next 1/2] dt-bindings: net: add Qualcomm IPQ5210 AHB
 MDIO controller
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
Message-Id: <20261211-qcom_ipq5210_ahb_mdio-v1-1-74e61b918ae2@oss.qualcomm.com>
References: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com, Luo Jie <jie.luo@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998289; l=3833;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=ouBhNYgtCxQKeRLKTAns8VcOBvTPKa0fUgoprsz01Hs=;
 b=QqxjTieIYRT+73UMTb32yFfHWep8UuSTa5RYVUgbzkw9hKhWQiXpBy8jFFVy1oA7i0Q0TIu8e
 laEbs9bSvgKAvjiBldWq4cWkQR/JXwcAORDfPrjkswbDHrk1RrL8tgF
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-GUID: uXO_W6gholel6Fs8k3A--dGtWixzWU8d
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c0495 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZmQNSAdwoy7qap7d36IA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0uF8f6fE3CI7
 UowIeyH9OFMgrI167J5js83TAZve5w9ALwSDS8OJ8jA8sQvOFaHoWDHfOhrtuKC/6WWCFVvQyjw
 ltlaNzppExZKvXO0kiZRChMpzeOyVIjYdrjWCcvdPdl3dYLeEqR1/zYyPH2gtplhAMg/yjx42ao
 9hFMHRI2aFsGX+997H4PUL6w1x+F25WSW4hwjAEkFlTfo2DE3edrhT7pCcSbk6N/bq3UF0QyBm5
 AfAJ7WH6Th3K+dtZZcSSbyCCIUxvuD/3HWEyXy2qObvfJ2buRN0haUng2ZAXK76q6QSXRHFy87I
 Xx7stNTgCQ5NasDQd8Q2jcOHIYyyngsdpAZZLv8lNBbf+kBlpsGGnwyZ3eslAs2jxBhDWJ0y6S4
 YmAo2oi8wL56HDiFFFkCWEsQlkI+qnrKQ2f0eubQdBVVvN/+uRoGnMJwUOtGiiMrmm/6Dl5J1OB
 XrVR646NdhBoEtQIsAQ==
X-Proofpoint-ORIG-GUID: uXO_W6gholel6Fs8k3A--dGtWixzWU8d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7FCBzyvDh8qO
 vXj3atpz1U1r04ucXMoMAwcFePWSY43gW9UIKDLBF+HXOq/MjsgvOn2WM0FjCVOsvKaGbuVNhrn
 MbvATvrN9uY7PRDn+ycgvrevPARbHRc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

The IPQ5210 SoC integrates an Ethernet PHY whose MMD registers
(PMA/PMD, PCS, AN and Vendor2) are not accessed over a real MDC/MDIO
bus; they are mapped into an AHB register window. Add a binding for
the controller that exposes this window as a Clause 45 MDIO bus. The
window gives access to exactly one PHY and does not decode a PHY
address, so the bus is limited to a single Clause 45 PHY at address 0.

The controller takes the AHB clock and the AHB reset for register
access, plus the system clock and the system reset. The AHB register
window itself is not accessible until the system clock is running and
the system reset is deasserted, so they are resources of the
controller's register access path and are described on the MDIO node
rather than on the PHY node.

There is no MDC clock and no preamble, so clock-frequency and
suppress-preamble do not apply.

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml b/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
new file mode 100644
index 000000000000..d1e531d5e847
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/qcom,ipq5210-mdio-ahb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IPQ5210 AHB MDIO Controller
+
+maintainers:
+  - Luo Jie <jie.luo@oss.qualcomm.com>
+
+description:
+  The IPQ5210 SoC integrates an Ethernet PHY whose MMD register banks (PMA/PMD,
+  PCS, AN and Vendor2) are mapped into an AHB register window instead of being
+  accessed over a real MDC/MDIO bus. This controller exposes that window as a
+  Clause 45 MDIO bus. The window gives access to exactly one PHY and does not
+  decode a PHY address, so the bus has a single Clause 45 PHY at address 0.
+
+allOf:
+  - $ref: mdio.yaml#
+
+properties:
+  compatible:
+    const: qcom,ipq5210-mdio-ahb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AHB clock for register access
+      - description: System clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: sys
+
+  resets:
+    items:
+      - description: AHB reset for register access
+      - description: System reset
+
+  reset-names:
+    items:
+      - const: ahb
+      - const: sys
+
+  clock-frequency: false
+
+  suppress-preamble: false
+
+patternProperties:
+  '@[0-9a-f]+$':
+    type: object
+
+    properties:
+      compatible:
+        contains:
+          const: ethernet-phy-ieee802.3-c45
+
+      reg:
+        const: 0
+
+    required:
+      - compatible
+      - reg
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+    #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
+
+    mdio@1400000 {
+        compatible = "qcom,ipq5210-mdio-ahb";
+        reg = <0x01400000 0x200000>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        clocks = <&gcc GCC_MDIO_GEPHY_AHB_CLK>,
+                 <&gcc GCC_GEPHY_SYS_CLK>;
+        clock-names = "ahb", "sys";
+        resets = <&gcc GCC_MDIO_GEPHY_AHB_ARES>,
+                 <&gcc GCC_GEPHY_SYS_ARES>;
+        reset-names = "ahb", "sys";
+
+        ethernet-phy@0 {
+            compatible = "ethernet-phy-ieee802.3-c45";
+            reg = <0>;
+        };
+    };

-- 
2.43.0

