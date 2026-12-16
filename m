Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423956;
	b=c840iNS4G0LMTFEq3CL48XddrTnm10U29jr9hVG7CmLXvLtQ7EDEm6a44oDBgD8UWjUS
	 hSoyFg+oaCXtXcL/qxBy/PDnow0APNvEPSYVt1BcNv0Csz35rzUzW1l3l/y2ezXRLiJF7
	 S/hHuFhb+oOG5sVNTItPLkTt2u/RZ9BfxisJXL9m9EEYwOZ3eYwNSMPd93DfJHlrRvAH5
	 G7b81cZHsrglGCyQpTdoh3RIHW2lM6QqdqjFtPSxuCTa4r2m8WTz9rfGAaaUYhXwOIfnJ
	 FK0g5VBhHrT0Q22nim9G+JQ0OqEQhGPRBbUhpx9ZLOSsQnIga10M+WlPUEBWqXtQevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
	b=k6cszKBFXKptL8BHs39R1PyGmKnl6k6n5DUWfG9GD6PZxE442hggVoPnQx1fdwqq28BX
	 s0vH1COWqGvmS5N4UfMES7FN5U3WhTQhwKCnp62t9pbIvBVYD7+k2g3uw76ZU6TDbNmsM
	 wbuh3BITuDinGUnRGpE+Ocz/FKVfms3sJQ3e8uERR2cHmoBzg92lsaW9N1+tPAgXX/1m9
	 U8EkMt1d3flqQytLkfxNPwvqRpRUMdYTORw7iXb51cvwIqMg9xY9NoI84kZJJLiuWs+yj
	 Y4dTKINgwzY1+6Kjp+IcNmbLwcT1ZQ52Vj18mWnt+TqgrAS8OaWoU+UCenHKnzLKDrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLEYjK3A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll1dgr7n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1F6606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLEYjK3A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll1dgr7n
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbTKo259333
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:25:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=; b=DLEYjK3ALCZzWrRZ
	CoiqnMVVLd94NkmS/4nJnQkfKzD9tz3ee2PLHvtxXdMy7R8qYh9gmy2IZw21Vd8B
	+gxWLxJo4WN6qikV76v0x/ZtOg3FefvyLmMW1k2xJ2V4ORA3eD01YuOwl64TEmsX
	T9mEdzgnpfAP+CUzeMtvmtQ9FLNviQM2fDJmSJePgMaPw7AIr/JTIs1lYiaWAgtP
	WT/088/IagXsE1XpeRrCRRH5GuAXabTuN33J0aMY2kkmGYDkK4iiyNarh//r2g/x
	VvEDFyC0FzTsTLt4VAceRHdK52KwIK6l7tsM3/pL4/j+FWio7Lln0rCM6eXGXzR+
	pfst+w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gpjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:25:55 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2445623a91.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423954; x=1798028754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
        b=Ll1dgr7n4gqDA6LRQ0kL4AZIMWQ1zmPILnaSXRXYETTdIkCmLQOp9TqLjWBrIxfO5Q
         9CcbhZLCQcZVJ2/HJRjtJrp61CO62GtNt939NyIcEFDRqr11etJlYL6M7zhep4jAu7mR
         mpUt7iwIx9cCCjVhTSm0HCaxeU57lzZWnfhM6Zxsqm3cBPa+EYVLVc2LsYe8pocIdu5q
         V5GfR1CmLHtaHhFPCin9+b8X/x/lqUHAxd8G07P81AFXTDvxyPnkqMaB+iiTQDB4FkpA
         Ajdg2k/xSdLeyw7qG5mBMJZeVpSWgVjBXnGUbDOfb6/cwsZIid0QIije3ShxMS51N+A7
         wS5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423954; x=1798028754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
        b=mtnxENYf9nb5l4P/Zg1opwsi9EyTm19UXL2tUglWYRYVJM+V8s2uqZSX8cV0tofmUf
         D2vHNTjVLV0ntvrQgUHoAKfM0Ak5y5kX5fXCSXS5DCAJ8Qu5xUDnxYfWGXoChPKTO4Hx
         C68l0kXja2NknFBCf36CB0p0etkDYoemnmqZR+RgzHuJNeGMqTa/hGnrPwi0zF5ZcMEu
         1u7pbk2hRjpwuuP8gIZU6z/yFqH++oohp4S7XAvy9/fa3PiAzSMoj5G2lWyPj8TM3Z/N
         eD2DQWmJy0CNlCnzBHNZI7+OZOFxgSj4pRU559/qnPlFtg2HEcfihYuVZdDC5Hb1SuZT
         AjQA==
X-Forwarded-Encrypted: i=1; AL+hErHGRsTxh6SU8D/xaiwwO3sAeW/AORMP3DOJaDXf9hm/PJShiniaWr9uU+NqOD+lwQkQYI3q9qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKWGBMdRmZ8fjLW568wYHa7ck2gSTAOWgX7Vdntx4dKTttePMq
	KzY9dAe5dnmfjzlOMUJfdVuM3yDPTD5kWyOaYSh96Ej8r2vbZHnVGJWcH78pUjhH7lkzpwu5kji
	NL5rr3AIqGiSb4FO0MwqCW0bend6ZNgB4d1XGNtcGd0Rc/fVD4NJjszxMxms=
X-Gm-Gg: AZFdTZcHy4anCLnNMsIkYZ+jmRbJj75h47AyZ8Y73+Uc77cYCbHu9aCbfUPXz8EYuB8
	wTY+dOk4JqIgmD8Gcua2BaXmz8R2LLA0KrswYpJOIUegQIIIZ8oQiym+ENhMHbqIqDVePNBXCvN
	+qGH+h+SlFAzK6s5vtfIo86FJp4mJOk5Iun4GrN9YUUNevbYLwc9HeCSAA9QASdh36FSs1Bm673
	pOnwbrCx0jXCvg8ogV1jpZY7IrcMspoZttZQze0X5lQL4ArWbmNeJpwl8QtSzHqsfrhxU+CzX4c
	uIGo/jcM4M1vmhczCo2pO/vtMX8f3kU2zJFx7RV8tUceSEVWAsD110xMANWubnwfITfqK6vpZRs
	vPMvArgKhos6vPV3tO6z+9xPgdeI3S8Y/XxvtzEQfDzFWA7pBvFsvb99NVr2XEadPLS27cdLpcf
	kP3cOCDO5m6w4lyIA=
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b9460723b1mr2542762a91.39.1797423954082;
        Wed, 16 Dec 2026 04:25:54 -0800 (PST)
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b9460723b1mr2542730a91.39.1797423953579;
        Wed, 16 Dec 2026 04:25:53 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:53 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:36 +0530
Subject: [PATCH v3 01/10] dt-bindings: ptp: Document the TSCSS on Qualcomm
 SA8775P and QCS8300 SoCs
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
Message-Id: <20261216-tscss-v3-1-28cc093b4321@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: CR2w_C-I4ei7tYxpz4hkEhJpn6V8kAY7
X-Proofpoint-GUID: CR2w_C-I4ei7tYxpz4hkEhJpn6V8kAY7
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228353 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=mcFP9djfoIsIUEB4waUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX3gKa94Nooxh6
 TfnN5i1pQH1xgcFvuq2SAghgd1hEbGnBoZ7FH+/Yzj25zLoBdQQcZp0ev2Qiq1PKW1xmXAxDcft
 fBL7PmbdBKi6yDrQGN0kRTPor6wNQzE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXxqNlrknIb/EC
 pQGyUg3WY81ZlsRdlkuUe1bzwUWMjr3PHCX6CzVEBpxmBU4Q6dEdHVqOSXulSE0hLOnR6iWExTj
 q547zr5HdWVwWcruDnENbk8/OlzeBd072Gf24eid7Y8Bx0CvPOtimVoUv78ey0ezJf4ZoH5nzyR
 7DWsTug5NrpAU6LZ1XHYvYRsvcyotToAZGBhvTWUKsnJ/Cnfrhnw/fDt1mJOTlwI2rtszUJiSPW
 MYjj4nT4x4wUr3nr3I/WxNgNSxr7TI3YlKBzBgnN0MCe+XosURyDSC7jjWFVqKJeiT0OR88edak
 /ggDUFZkjKsY6wiZlJtZXs+IpxoHMY859PzRTap3Xd8XL7Fx5NbvJkHRXvObXkgkZP8KaAHTG3f
 Uy/7I0EGQ45xAun7li5A/CHQ7YzQK2xU8JFmNMfuiGofZEmkoEmueUF+NVMwAD1KJUzQ/507hat
 fKdLmcFG7CEwFmusrVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
on Qualcomm SA8775P and QCS8300 SoCs.

TSCSS is a time synchronization subsystem composed of two main blocks:
Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
provides a continuously running counter used for timekeeping, while the
ETU captures timestamps for external hardware event triggers.

Introduce qcom,tscss.yaml to hold the properties and constraints common
to all Qualcomm TSCSS bindings, referenced from the per-SoC schemas via
$ref, so that later SoC additions do not need to duplicate them.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 .../bindings/ptp/qcom,sa8775p-tscss.yaml           | 97 ++++++++++++++++++++++
 .../devicetree/bindings/ptp/qcom,tscss.yaml        | 78 +++++++++++++++++
 2 files changed, 175 insertions(+)

diff --git a/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
new file mode 100644
index 000000000000..a0e50bf43f7f
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,sa8775p-tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Timestamp Counter Subsystem (TSCSS) on Qualcomm SA8775P and QCS8300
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
+    oneOf:
+      - const: qcom,sa8775p-tscss
+      - items:
+          - const: qcom,qcs8300-tscss
+          - const: qcom,sa8775p-tscss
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
+    items:
+      - description:
+          Summary interrupt raised based on an external event for any
+          of the ETU slices.
+
+  interrupt-names:
+    items:
+      - const: etu_summary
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
+    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      ptp@1c80000 {
+        compatible = "qcom,sa8775p-tscss";
+        reg = <0x0 0x01c80000 0x0 0x2000>,
+              <0x0 0x01c90000 0x0 0x10000>;
+        reg-names = "tsc", "etu";
+
+        clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+                 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+                 <&gcc GCC_TSCSS_ETU_CLK>;
+        clock-names = "ahb", "cntr", "etu";
+
+        assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+        assigned-clock-rates = <15625000>;
+
+        interrupts = <GIC_SPI 766 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "etu_summary";
+
+        pinctrl-0 = <&cci_timer0>;
+        pinctrl-1 = <&cci_timer1>;
+        pinctrl-names = "slice1", "slice2";
+
+        qcom,etu-slice = <1 2>;
+        qcom,etu-event-sel = <1 2>;
+      };
+    };
+...
diff --git a/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml
new file mode 100644
index 000000000000..50b5e54f3db0
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Timestamp Counter Subsystem (TSCSS) Common Properties
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  Qualcomm TSCSS is a time synchronization hardware IP consisting of two
+  sub-blocks - the Timestamp Counter (TSC) and the Event Timestamp Unit
+  (ETU). The TSC and ETU are exposed through separate register regions.
+
+  The TSC block is a timestamp generator that maintains a running counter
+  used for system timekeeping, and is functional with just the AHB and
+  counter clocks.
+
+  The ETU block captures TSC timestamps for external hardware events. Each
+  ETU slice binds a slice number to an external event selector. Whether a
+  board wires up any ETU slice depends on the vendor; interrupts,
+  interrupt-names, pinctrl-names, qcom,etu-slice and qcom,etu-event-sel
+  only apply once a slice is connected.
+
+properties:
+  clocks:
+    items:
+      - description: TSC AHB configuration clock.
+      - description: TSC global counter clock.
+      - description: TSC ETU clock.
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: cntr
+      - const: etu
+
+  pinctrl-names:
+    minItems: 1
+    maxItems: 32
+    items:
+      pattern: "^slice[0-9]+$"
+
+  qcom,etu-slice:
+    description:
+      ETU slice number for each entry in interrupts, interrupt-names,
+      pinctrl-<n>, pinctrl-names and qcom,etu-event-sel.
+    minItems: 1
+    maxItems: 32
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+
+  qcom,etu-event-sel:
+    description:
+      External event selection value for each ETU slice listed in
+      qcom,etu-slice.
+    minItems: 1
+    maxItems: 32
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+
+required:
+  - clocks
+  - clock-names
+
+allOf:
+  - if:
+      required:
+        - qcom,etu-slice
+    then:
+      required:
+        - interrupts
+        - interrupt-names
+        - qcom,etu-event-sel
+
+additionalProperties: true
+...

-- 
2.34.1

