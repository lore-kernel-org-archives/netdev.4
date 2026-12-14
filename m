Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260032;
	b=hvHpLl9mEjJW4sU2d0YccGBaANla13JbgAfJccxuxa60nUp0ik0mPhUyuOPpoaVSUoeq
	 BwsoY7+r2ywlE/P9Nbk1m7GjigYiHbRil2BvZxI5aMiL4O6T/7yVgHXJHxMcgy6FehzfA
	 od8t2LbEfxHxDL5vChALwy9WXYhgGxM6e/Z8TuwDhoIivvvnxXcEiu2S+KAesYUD0oOwa
	 VJdyf3joac2P0f6J5lMXIbeyBRO0Q3euvh4JmLgtmWDJ1i1R1pM9tR/3qJRcAD4oxTwtz
	 NsoG44soGw0fp5pN3Nnyku6e9u80aXZOzDTkf41kDUNFlGtwHyKYO16Jif4Bj4zw5cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260032;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
	b=XReDbN/ptfSuhbJKuLAojn1FGTiQW8rht45h4MkE028cm92wzPGO8+YYBzDx9T0gS1Wq
	 0EfT+TQZtiOnRpV/kO4SdK925LByR4lZotGmN8FZEGaF30ZBRiPsRcOWFGqcCj6giuVom
	 jDN1WvJNMpfCF4ucpmYCY/c4Mu4wMTOEdeGTeqoMXmDBvn3xV9IgYG3dErUU01F9bKteb
	 L47VFBPzw8C9ddPFDvjIV+vrZXBjEYJQGPvzYb+A0vYmDXhF8g+cFCHhGKc0P7PTjyTGw
	 GSUyyw2oGkdtIhXrFEZGiTy8cjsoRvaMKeH9DGrddQbDu/yFrdVjfMjA3J/czOgc0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTKUYyEO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXgxXHh1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58641606A699
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58641606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTKUYyEO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXgxXHh1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjwOU2297516
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=; b=lTKUYyEO23susl4r
	lQ+c2833d2D9UKEwhY7UJpreCY46LIfmXWmXnF+qXAmLbGDpbJwzwqELB/wdBgHZ
	5LaSf8fVp7cjVlMV2zbRwl5/rP8KBcW+tJ6IrhfNs+dIAF2s1PWXeTEavE0WBn9H
	OKNIiX35SjcVsDA0EzXrcoUnnnlXdQ5LrciY326doad0R0BxPHB/n6hYbwWtZtva
	+UTan7BKMKimO00IjEQzfic1Q17MowJkvc1DvtFO392yOKWCHcICsDnToyd2nphZ
	dxykHFoIihIdIe4s8hy+56AtxRuwskbSaaSoP52b1HZeY8Kd52UNdwBA3pcNJJSK
	68Ur8w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu97g2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:53:51 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2569794a91.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260030; x=1797864830; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
        b=SXgxXHh1wuWgkttNNDRngE/bGQeElaQO6l//teWUqiJIVzNeTTGQ25en8V08WpWNxb
         fLBq0gb29EJ3MHzrJgWrY98lBRAT4FA9bqWeuU86gvHd3gCnh4uDzeGkUReOsQG/PWDx
         I9vdNa91KM+Xel34nYFBQ4vaR/hIocMePcetG5adhiPZSW3sbRmbxjBloJLog82brku5
         q4cAInHb6ADZr1XGvCvXK/OaH6SZ6wYRvkrXmCMWi2OECtP8ivyXpPfJUSAihIB1IQWI
         4JDVn6hESLNd95S3haHlJfS6weYTJXm8mNYKuq3XZHMsVYDYJWiI5wCF/KoOXlxwj7U1
         a8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260030; x=1797864830;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
        b=Fx4moFUoYH4xlyFKhmpNjuI3JPDmbtft8UYsxr847RB0RR+oZcPcq1lnX8nt5HwaKP
         voJyA8AsSzP6CDcdeV1D6n3pS7Dg8MmQxE46DJEhIznpHG5MXOD4/PnLZ0v93Ywr//Z5
         djXoVpLgx1XNvGs/YIKHKv7dbmvZ7J/rqYW+07BUunS/7a5If8yhH2fr96nt7r+IicKL
         JDaKh+XTYurK7ctAXO51xA01r88ewhN9zMWxylpwbGvVFEAPX2c6wTlpafdK6vYQR3AG
         VUNIGm4McvwdXhuOC23DPQ0xNZwgFTk7nc/grKbBJTeDS+XZ+l78mFSPivsUtCNkN1S4
         9LgA==
X-Gm-Message-State: AB4q+uFc+N2+KIn3K9MNtyGv6Z9HPYVBYyhtKD5WyHVQxjjMiwi9ll+t
	qPSkalP/ptOD6tqGKWXo5GzVzFgvZnCBzZ9y3kT57XIWAlRxfqRns8/nL+npj7sELWdtENE831H
	+YRW8rZJYY/qnlnpWO6fPRTer4ZEX3vySoFUNDuv4RE9QSypPfoPKYKQb5XU=
X-Gm-Gg: AZFdTZfSu9xHBu3TzLebzBe4QplYDGjCmGQFhiqJ1bPE1h3EUuy5OXwP0cg8GqW19M/
	Sm2tFJwAm4DYCxj/b4ngZH/Bf85zjFUfnfdKVoVUtgCR7SUIychWWLg09ErCQ1MeUpIh5ufiaNh
	USFtT6f+1RybnqNqLUivwh+vdhzJeFvU8L4cdf3lfTdpTKegCm3mAFwJBV6iVzTm7Mw+EEc9Yvr
	zdhIiwX09INzgECPim14Tw56o3/O3nf/+qoz6IaSEW2WdWSlQII1nL+t3XAUEdd7XD+Uauvouwz
	Ie1/40af3S7P8SVc3tkTRtMUMd05BcR/hOOUUuhWnvHvI9LgLMaHbUOIegoNrLK9fCj1wvfgd2x
	myKR/j/O0AO/6Fw+OOedYy/2Nqd/khhUYgpaKB1aZPv8vVPWu+M4bLvy6D+e3PJGR3EC+x5ebzo
	2l/t8=
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr5189310a91.10.1797260030149;
        Mon, 14 Dec 2026 06:53:50 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr5189275a91.10.1797260029543;
        Mon, 14 Dec 2026 06:53:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:49 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:10 +0530
Subject: [PATCH net-next v5 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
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
Message-Id: <20261214-shikra_ethernet-v5-3-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=4159;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QDbaADg9LeMsFRaIY35gyIuH3MBmbB25ZG36D0ZKYEM=;
 b=03MEYsQJrRuVlsxo52MaVsySnV3d+TDRmAOOQGqaflL7zSSUcYMgsT0sZEVQQBogGsm/+8S96
 o55cDUKlkBYD8q4DXXsJCeQutciP11UCh/tL1ac/LAKK5uze+6ojkcG
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX58EjTsgf83Vk
 2lCmPLBIJopUQiMLMo50Z33aIlcjdwzryWzkX4QMg4p520/1lJQmEb1Gi8HenLpFMKWWuiE7wLa
 9SSz33GD7OGneBHkV9UbftFHYLgu2ls1gfFIbCO3W7BAec7EqVVFeBTJMOVq+rAXV6/nJuLSim8
 wKys+/M8s1V6NoUsJ3EkXbte1im0+RtXU8hGSLzTOSsi+gk6YjR9LzlIufvr9NPOhDfWTC9m8Mo
 Cj1Fh37QSYk9ma+PptqbT5i9nIYQSvoYlmo612FTvyihwhkhuSDA8BzDZOnnZDPKHxoT0u5p/ox
 ASu87Y6epgh7HJ85yOhNdBArmvb8nJimUQPmb5eAEyVToztrS+aOn6CTU5JbVWFr9m/XeGWtl0y
 Q23AX17enSUEwWcDBzS0Z7gOR9mSRql9FKYBKZnn0r7r0bt5bb9qPqgor6HGAXTcR+KnnIkk2nw
 haCJ6tK1mvEiA97zQcQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2002ff cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=iZY8vWlYZPOy4iMPn4IA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: otJV_6rD2OSOSl2v53cabgZW9LBYv3DV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXzFDrmKZmhLuJ
 PPJw3wFYTKjt+JzdX5tlcGcfs7WUJhrCo7pndHFKXxiiUMw+ptg04w63cN8KKxzyckEFydX5XKg
 1uOHBefjtAU6A4VI+9k3jvinwqBo1ow=
X-Proofpoint-GUID: otJV_6rD2OSOSl2v53cabgZW9LBYv3DV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Shikra's EMAC requires two additional clocks for NOC interconnect
access (axi-noc, pcie-tile-axi-noc) beyond the standard four, and an
OPP table with required-opps to vote VDD_CX to SVS when the NOC clocks
are enabled.

The three clocks under the EMAC RCG gate DMA NOC access. They are outside
the interconnect provider's control.

Add qcom,shikra-ethqos to the compatible enum and use an if/else
block to constrain Shikra to exactly six clocks and require
operating-points-v2 and power-domains. Shikra's EMAC supports RGMII only.
Existing compatibles retain their four-clock layout.

Add the relevant compatible to the binding document for snps,dwmac as
well.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: simplify the Shikra clock-name constraints and explain EMAC clock
ownership of the DMA NOC access clocks.

v4: moved operating-points description to the top-level, and added
power-domains as a required property for Shikra.
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 44 ++++++++++++++++++++--
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 +
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..3dd2bda1af51 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -14,9 +14,6 @@ description:
   dwmmac based Qualcomm ethernet devices which support Gigabit
   ethernet (version v2.3.0 and onwards).
 
-allOf:
-  - $ref: snps,dwmac.yaml#
-
 properties:
   compatible:
     oneOf:
@@ -32,6 +29,7 @@ properties:
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
+          - qcom,shikra-ethqos
           - qcom,sm8150-ethqos
 
   reg:
@@ -57,9 +55,11 @@ properties:
       - const: sfty
 
   clocks:
-    maxItems: 4
+    minItems: 4
+    maxItems: 6
 
   clock-names:
+    minItems: 4
     items:
       - const: stmmaceth
       - const: pclk
@@ -67,6 +67,8 @@ properties:
       - enum:
           - rgmii
           - phyaux
+      - const: axi-noc
+      - const: pcie-tile-axi-noc
 
   iommus:
     maxItems: 1
@@ -81,6 +83,14 @@ properties:
       - const: cpu-mac
       - const: mac-mem
 
+  operating-points-v2:
+    description: |
+      For Shikra, the OPP table specifies the rates for the NOC access
+      clocks in "stmmaceth", "axi-noc", "pcie-tile-axi-noc" order.
+
+  opp-table:
+    type: object
+
   phys: true
 
   phy-names:
@@ -95,6 +105,32 @@ required:
   - clock-names
   - reg-names
 
+allOf:
+  - $ref: snps,dwmac.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,shikra-ethqos
+    then:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          minItems: 6
+          contains:
+            const: rgmii
+      required:
+        - operating-points-v2
+        - power-domains
+    else:
+      properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 69d88a9b1925..6f52ed99c752 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -76,6 +76,7 @@ properties:
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
         - qcom,sc8280xp-ethqos
+        - qcom,shikra-ethqos
         - qcom,sm8150-ethqos
         - renesas,r9a06g032-gmac
         - renesas,r9a08g046-gbeth
@@ -569,6 +570,7 @@ allOf:
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos
                 - qcom,sc8280xp-ethqos
+                - qcom,shikra-ethqos
                 - qcom,sm8150-ethqos
                 - snps,dwmac-4.00
                 - snps,dwmac-4.10a

-- 
2.34.1

