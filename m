Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423963;
	b=Ubf7AzJCjb+UfT+JWdD9NEvHPM5X+QxlrlsQ3cGlg8T90gil7QTmXq7cONnFDa4XuUVf
	 xny/bVKjs8QdUquXyqR2hnW5P36sNw1vDGAINVvGe5IYlmOz3apDeRHhHw1qq+YkmCKoo
	 7u9GrEXz+mgpNO6knsFtBTR1m7AZyvGyNkIj+q2k7dIhZg4LNovbTlI1wMnNLCG3y1PSg
	 gk52fA1a6n7d5W5oETTpRtOVTu7cJCUBmTWl3spTTSmqz5rq0SaS0K6Gc0Z4WNe7FN68j
	 04ARrmE65ofUSmxORgLXTdkYsodw/wpjZbQOITS8+aEwHbFSUf76Ui/KWH/KpkknYjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
	b=1RqtKa4jVBJk7huCkUuNppVfD/VROkOANl0Jwaqh/XrCYLZTo7j/msBq4EkJbpNRP2X8
	 UM5K/Q/UaAkIS+wT1mEBPMiPh30xgxxdYZJafN2TCLCJGkaQLUajE8FNOWyloyisYBhZB
	 is28XTAXW30TO/j7tm0MPTj+slyuOEb8614bOMqTA8WT1crr7aM2C0OmGbvJyLj7oglF1
	 1+/OXG5FVBlcE2viKenFTCk7V9SV1Dqoy9x5P2gjWoJ7gKfhdDD5M7NjTrrs/qiWu8Ynp
	 NjZSpxgHzK+HVJKkaMJlz5BB4tPQG1llCkRY7reXJ5RCgJZbOIf3tjYqVCba2vyvH3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLKdkORP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UZ5mw0Dn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EE8606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EE8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLKdkORP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UZ5mw0Dn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3PZ1449670
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=; b=VLKdkORP0ljOJAuZ
	JwXN2CaM5bdjed7uLxNidfq352QzNxvrFgG+j6pQts9A4FTmcBH4LRleXZBx7d+R
	nwS7ophAf8fVA5m2KNrwGHz4auJ7Pg5jtZiZTsZw46ZX0BwQsRnHFI7+A7HMXqzE
	Rbi+3VHL+oy3Qwmryqbjmn7x+fsZDg4Fzxsa6Y4JqOjR4Celpcd/RbwNQcwfpE7Q
	V+rCEvwsDJLowl1praAa6xUbpd2FPRh/fdmeaRvdbrCImvI2HXyINVQQhkbZBtVu
	O3IyXuyFSnVgJui00gbaEPWuqSxp/Q+Gqq04WrvIzMafpwcV1iTBabAzRr71nDop
	DJzOjg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70at0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so1625492b3a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423961; x=1798028761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
        b=UZ5mw0DnZSI/QUcFqQTTWTYnCrLtf2fxN+Nawqw54VaLY+zANZNreXbTYKb/vkZZ0P
         u6cvCl+wZeILbpMJ7wANt8t6IqyPT349+Y93hx3ggzjEpJdJbWxf9Orsxqzv9HJrwZUU
         9k8rkAQ0JkIMok6RG5q0fPwE0ZfuCyn/E04/rx4sw/7qGxNSukf6oVdQjvbKsuv8wiVl
         BrPyvrdyx3hx+GAQk6W8xxBgqe5c5bQgTV9MUfKuWo2slFO2VF54/BzY4BqFe9pRgSyT
         oA71Gd0Y/Z1438yVvcoDY9pcNNmOgPVN9HMnF1zaNDvAGkHF0ffRg+k8ujdwQGhU8Xlp
         o98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423961; x=1798028761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
        b=WicZmIgmxPlAQhDMkye8B4vnxRqVOsG0flqZNkSTq4/4LedCSDnyhcCM4FfwB8PFBw
         n3gK0beacZvGEILHLbmBwbvPB/FwaLOt7PrtEDs+NEiADTg5uiyVM0BHqzQyEMT11NrI
         WCZOLB3EHbDtLCTDyitLNbb461GAsX/pM/ZeGbDbLJHwGLUJDD1lxAEiBDE9DEtmd2vB
         kuUvun2elxdR2h9jxOT8/pj9y/IiDBzpyHjfq5VdOLjBrH6+Zp4einNenDgMBIBtQGbn
         1jTmFtfGFZHAP5Ch8/IuhMqiD4CzN4ZYj9gpsEcvXif8QekeLKWfZSn69NG9kpATfqCP
         7r/Q==
X-Forwarded-Encrypted: i=1; AL+hErH1mZyWRdgwPbH1cwNZXHzWNgTiLpRFdkNTUp7Y4oUzSExcFcV5SWv1+b7/02dOMSXuo0xsPgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFppi6g/e9il2X5UQSgzxrGALf6knuNaW5Cz3zwD+4dtgvuuf2L
	zXgxgwWEcBfSnL5HHUBOC//8FYucQUlx0W7/yWTqsPTHILzoKw/0vonF02AUVUQbZlcKKIXhDfM
	0hN622/m+ItLLL2kqVbVljgI9DlMDuKD5sduC/Fb7kZekE+QbPLGTNLC2bbw=
X-Gm-Gg: AZFdTZdAS/hZ4zpsQi2uluwki5I/bfjoJlbHsq070wv1TIMvSaSmuThbjLHp4i1I7UR
	wdGgYh/O3+bQcIYToMXzhDuburM+KG9vBSEHmd0wnJmDheBFpbAT/dxxqCWg+WwvAaumfR6HhtC
	XOrtbwhqd9xhgTuhr5vL0flHCAk2pL7LE7gwYUopZITGWRQhpsLoDOtWLwoXjHYH9CzqzNIVYn/
	YtwXRRXqec20Q07HG84emIhqflEIs6etGlJzQinPBnwlaaSHq3EqGDU1IdgYFWKivE6X6BFBZjU
	bX+aNRM7ZddxGhCuZ3o6uBgQnN9vHh+8Th1CK1sjWhssqrJCP66pz5pQ+JxhYPz9UFVh5FD38Ch
	yIE9Wk1wDwtic9MKzp8Y1PMvkZpzca1VnFrMAojWm2vUPTLpnZkQWmlgC5reFB6fMX3ZuFXNovu
	4m2RC69+8xX3mlGk4=
X-Received: by 2002:a17:90b:2245:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b94d093050mr1110101a91.14.1797423960465;
        Wed, 16 Dec 2026 04:26:00 -0800 (PST)
X-Received: by 2002:a17:90b:2245:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b94d093050mr1110064a91.14.1797423959726;
        Wed, 16 Dec 2026 04:25:59 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:59 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:37 +0530
Subject: [PATCH v3 02/10] dt-bindings: ptp: Document TSCSS hardware on
 Qualcomm QDU1000 SoC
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
Message-Id: <20261216-tscss-v3-2-28cc093b4321@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXwT3X5rt9gJmE
 JdgRgjHtgqLLhZSdQRyGnBBxBq9TKHYSSwiPnE6fOsWba5VelqjPf1k91lQKbm3dMlxiUprmuwT
 bGj/zHgrFBTh6fMtGEUSZrHhGPoETnY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX3oYP5LvkaTW2
 8C9dfeWNc0KfoeJ70eL+55g5VjHhcpB69tbARWSeo3+fjw9sPd61s72HdXEPTABWEMNZ+WZD10z
 rj3fzCwKKHxce9UlWq9633uCXuFVO59M75VFqfHgaFILOGDr3WVM4QnTlTXOyRJ7c+2AEpYUzDb
 DMThyn50MkNa6bJlZv3G07wSAoDwvKKr1sZMDGqrjj8+CMU3bF0D5L3NgOKMdTJ5JR72xA2FzhD
 tgV1oVpzJBsRFWZJBZ5LbkntS/jJqodFYWV4aUXysMzYh5US5qb1aw0UC7eKJxZcqwwz7C91kOu
 MEihK9AepJu+DNGaexoKLZMqk1Wc0traI2Q5Pvnu/Hf65q3dKCLPchJmJCF3+LoUs1FxdPrsWaM
 zs7EPG8Ks8fIuBJW/1X4KDXyi2u1hIPgkUUGf7az+k/Ysw4JEdYxREp8JjPDRPA+sVC+Q8aHM5a
 8HEjJCa4aXcw1VbHmTg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b228359 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=bG7T3eTEKvyUblibmv4A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: rCD3fi1v4ZmNzzhFJHJHPIXXxIJZ5ynu
X-Proofpoint-GUID: rCD3fi1v4ZmNzzhFJHJHPIXXxIJZ5ynu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
on Qualcomm QDU1000 SoC.

TSCSS is a time synchronization subsystem composed of two main blocks:
Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
provides a continuously running counter used for timekeeping, while the
ETU captures timestamps for external hardware event triggers.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 .../bindings/ptp/qcom,qdu1000-tscss.yaml           | 99 ++++++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml
new file mode 100644
index 000000000000..e0eccdec41de
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml
@@ -0,0 +1,99 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,qdu1000-tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Timestamp Counter Subsystem (TSCSS) on Qualcomm QDU1000 SoC
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+allOf:
+  - $ref: qcom,tscss.yaml#
+
+properties:
+  compatible:
+    const: qcom,qdu1000-tscss
+
+  reg:
+    items:
+      - description: TSC register region.
+      - description: ETU register region.
+
+  reg-names:
+    items:
+      - const: tsc
+      - const: etu
+
+  interrupts:
+    minItems: 1
+    maxItems: 16
+    description:
+      Per slice interrupt raised based on an external event mapped to
+      that ETU slice.
+
+  interrupt-names:
+    minItems: 1
+    maxItems: 16
+    items:
+      pattern: "^slice[0-9]+$"
+
+  pinctrl-names:
+    minItems: 1
+    maxItems: 16
+
+  qcom,etu-slice:
+    minItems: 1
+    maxItems: 16
+
+  qcom,etu-event-sel:
+    minItems: 1
+    maxItems: 16
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,qdu1000-gcc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      ptp@1da0000 {
+        compatible = "qcom,qdu1000-tscss";
+        reg = <0x0 0x01da0000 0x0 0x2000>,
+              <0x0 0x01db0000 0x0 0x10000>;
+        reg-names = "tsc", "etu";
+
+        clocks = <&gcc GCC_TSC_CFG_AHB_CLK>,
+                 <&gcc GCC_TSC_CNTR_CLK>,
+                 <&gcc GCC_TSC_ETU_CLK>;
+        clock-names = "ahb", "cntr", "etu";
+
+        assigned-clocks = <&gcc GCC_TSC_CNTR_CLK>;
+        assigned-clock-rates = <500000000>;
+
+        interrupts = <GIC_SPI 329 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 334 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "slice1", "slice5", "slice6";
+
+        pinctrl-0 = <&tod_pps>;
+        pinctrl-1 = <&gps_pps>;
+        pinctrl-2 = <&hardsync_pps>;
+        pinctrl-names = "slice1", "slice5", "slice6";
+
+        qcom,etu-slice = <1 5 6>;
+        qcom,etu-event-sel = <1 3 2>;
+      };
+    };
+...

-- 
2.34.1

