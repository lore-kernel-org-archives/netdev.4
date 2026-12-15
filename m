Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329798;
	b=EaDlhzXt3Ke7hJOsIPt4ZC/TwTEt7N2NOxP/ygc4x9dk4trYNBQovFWqPNzkizwBZLyO
	 GPdsdgZ+WEUePuR5kcfNHz93Y7BghxurvkD6EuhismQvXefR8tGPzQfqOvT6iZ+PUrj9p
	 nf6gDpfVlBUAnp+X8PKGs+sFQQvx2xVxI6EYvtd0CA/T1l2c/vCtFiobQbMaW/3DEEWhm
	 RWcSxdkBZh/86y8ZevRfey60KgRK6gZ2wKj1E5CrL+uf6sR0QDaAVwK7kcALDQnXE9BNr
	 I+KWTl6VU+d/osMtiCVWHtk26krLpHM4QcdAbbP3Bl+W1LaLC5b/lBX1rkRtUOeFuUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
	b=BUyuinLIctUO/LNBlGzeI+89mKAJsvbpu28l27/zlrSiBKyL0e/+XE8p7M579g2Xj/ZX
	 zQ8OCX7bhcamBo6Ubj+uS0mpA7q9oy80JlkLl9tDvkwPEkahxjWZPt6oo6on06taxtbfu
	 keghvQ6ZDj6qI17vn/RGMP5TSPy0z2qDAWk8BOw5gOksyQ/2PfsqWHqM4mxuVnhk2zf0X
	 8w7ZL1hkteyCRUYoFH6h11W/nAaxIm540G6/TNWqZiGPWevM5HNyksA+Dd/Fr988Jsl4w
	 dONbZaH1GXrDYWLfouq6J3Bdc0yp6fqnmccC2Cj5mJiozr20Df56UmZwVZc5pP9EmMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBF0sPVa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYGRPlgF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E4D606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBF0sPVa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYGRPlgF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xS7x3215731
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=; b=lBF0sPVaOV6fNmSU
	Cyo6gLSUJnqD5d9mlIj0nn2oeosZltgEgwtcZdJTGn3Cp9FxccGoQ5mAEtl/SgIX
	/Ob3SSLmRYNSf9ysMpK1MbsyGZL1olUGBOQ4k5vHyscJghIdHX0ggeChVkWJKcG9
	Wle5w3yfhuYFyeuzTdlGC3NxnTk9hcgxjOEEVE+Px/JsmTAf4I5++WIMGsqHcja2
	NnVD4i/yqSQ/OrLFidPV6FZLUi732jrYUHBpsU7wMtM+9/jgjNkQIN0HO8Vp9EdG
	3WIIz6OUkbyYAG6dWEqQXFCGd8WliAzAGCyFM+9p6w6chFzD2qUopB5VEaEy9xT7
	mziuGA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtq8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so1492151c88.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329796; x=1797934596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=dYGRPlgFg6CAak9ypc4vFCbn8opJDV7sRsOtzVkWtOCT9wBXqhBLZ4tLYiJDhkS4Kr
         gaU9QQiznWV3kAtJx1UE8K7D6X8uydBhHdAqn3LcMFWnbg9X434sffQEwbVtIEi+mJ+1
         aGZ3KmQHnk0b0FTlydqTTo9l6qeGQkqF5JIZPqFdPcL5+QmmDwWk+NlbcYeORmh7BM/E
         LWfc/pBhyWyOe4mqTADbFRLW6IeyXcxSwTW99f09Nf7r7dQzT58SXgZY1rFTepspRB4o
         iTz1P72EEqoZo5lH9GTJ+5L/dCVcyYLntEGT6QBINuF4zjmLg+XXmLUfqUdzWdQkSNmk
         /paQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329796; x=1797934596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=10UeZCZmumDrMQhpzXoyEdAx8Zjv8rHWhQDRfSl/I7RHnS87I/kpl7x8mJGx4dbzXW
         DQMYhgEoLbbSwcg3KQrYgKFxuQhbCS+0Y0+Cm/RfLukeT8Z87iFRYe1CF8Yuk/c77JlM
         OqEIBtzVzvWoXrjfJX4WkAmpdwAA86YXkBaQT2AT3TEEqSX7fqiNkZIxqAdgoK2RHFRL
         2/oTglQCRg/pOUscTt4+Mrwml9R09rs2dxcVUaM4cewPvW0voeXcVEpRC+/99YYqWBne
         bKwgczNfMDY0hrCMtniKTIvLFuDiIoKDiYsZjVdphWhHzbHHrafedFpi3DstFzzIpaC2
         gEHA==
X-Forwarded-Encrypted: i=1; AL+hErGwwt4MYhgLVSL8BrfqFsj/50yMQMxA92Fjg5CsUHWVhibudKUl+LTzh/9I620LiRILX8SFskc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Q1hctrUqk9QIiKodLaxuv9Hh24wi+Mv6ZfNJt5HcXndxEUDKJ
	fskXrcQ9R5V3Q2kSUiSzIS72E+n6uFpp2XJufoE0N+6Ox/9PDUSWJw7hJbHyaBk3ojyTXXGXI5r
	4juZqHkWlPNexC9zxW/BHJ5n4hrwrWc4/cTPeLSR/mSFU9HXDAmTbXYPOrXY=
X-Gm-Gg: AZFdTZc3z6dzhxqmgskdwCIQ5Qx+ipewHX49eb+NaCuPTC+GL9HpkUMaObXIF+78yf5
	+JUKGbYXYlOBXU7ggislqy29DFbHDdGWoWrhI1kEyBpR8Jg9gmF6SxiJ9WhW0WDYGzD/Valmg9r
	9JaBPP8J3tFM6wjbklgsuJomjfwiqXz6WAp20C1tkafiv+KedXT8KNSxPkds2YJp+M1Wp7Piykq
	fH+XdNpBZNzeEsuR+siUFQGukmCqcK8IXabihowx5GvApzXtG0dt/Qt39zxYSRJXjzry6tF0zOy
	uocmD5JreOUf/B+bppTInUsBSN9gMgKWwECAnaEFMuS/L/FMT13CjtrKSMCdwt6VUIAgdwTe5vG
	hM24vUK83+B1iIm05y9BuLaIwVqqOGvoCGMdc3nxmTD+rIdDGhffOUVwM/PKlLwkK2WI+jDvp8/
	qFsrjuS+XIa7SNolHU
X-Received: by 2002:a05:701b:2052:10b0:1b5:7351:955f with SMTP id a92af1059eb24-1b6252bc715mr8392319c88.27.1797329796209;
        Tue, 15 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:701b:2052:10b0:1b5:7351:955f with SMTP id a92af1059eb24-1b6252bc715mr8392277c88.27.1797329795605;
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3168854c88.2.2026.12.15.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 02:15:08 -0800
Subject: [PATCH net-next v2 1/2] dt-bindings: net: add Qualcomm IPQ5210 AHB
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
Message-Id: <20261215-qcom_ipq5210_ahb_mdio-v2-1-3f94c718e1d1@oss.qualcomm.com>
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
To: Luo Jie <jie.luo@oss.qualcomm.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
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
        quic_linchen@quicinc.com
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329793; l=3833;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=ouBhNYgtCxQKeRLKTAns8VcOBvTPKa0fUgoprsz01Hs=;
 b=DWxpcWJykQVhHzaaO44ecph12dxgJ2Jh3Qgjl8e3c9mPgLgFNTfBz6I3u7UWztp9tX7Uzmdnh
 lHSbdBMGyuvB2EzeDxHs/0pOyZbtkfu4b3C3+QpgyCUqmmF1Tdayybo
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX2KqOAk6CA/kz
 h5cD8TvUXvrVoVZFljZuEEey79cACI28CqillKXb2k3EKuKGILFYDU+T2R3hYIj5EGOe58PK+yS
 fBxgg+1hi/JpkuZikyXpPulBsVoqwNI=
X-Proofpoint-ORIG-GUID: ci_SkW6CGlzBv-sdy3mWp_FcO5OWkIKr
X-Proofpoint-GUID: ci_SkW6CGlzBv-sdy3mWp_FcO5OWkIKr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX5m2GswiN3GxR
 MKUr+36wMo1pEB/Xw5/TcJE9phSfPkzGs6EJzzJymDk3rEer9hfct6Ta5E06sOjmgaeDAH65ssA
 NvvG23JuNioLAsDujx4PVXu/FYeIDACmSnmbVXxiDcf6lWo8Akmfy+UUyfhjJILpPpoQde11o22
 NMORu+dm7HaIbbWvGdrmdYiHtCozsZ7UMqVoOydrpqmezTalBOwptx726ZkEAOX1NHICqdwOBsP
 yu1bermBQxwX57rW24l30eW5UYiZ3wD/iJSPyTmfur7lAskq72cmy9fzDVJMnAj3CH2Uz9hnVej
 0SYJIpNyOfgppPrQsFSEo+kUjuUEWE7hLyo+X6N30Gc3b1pFBUgNe6cJnILglPOpvjNq4h1YExF
 mUzpv++Q4phlEqeV6uv6c0Pb4eTSDfSPhToH+L2ud887zyBLu1yck+di2uAFlphDHbKrlZ1v8xj
 1yzHmS18ThaMrd2LluQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b211385 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZmQNSAdwoy7qap7d36IA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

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

