Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960049;
	b=JoW4x3N4+IHYYohW+WxJXY+ttuyS7x0d2r7V8R1nS5U0O+2ZPH6UBUkkM6qP6gjChG8e
	 lcWFlXRPykRGEvyaHkSVQidRH5WjkNwyivI3lG4LXFFG9XkOMG0BbCqy3Y80ec/pkjo2u
	 r1SI0+h4MLIFBWaeSRSm4cqeeWflBVFEseb3FazvMiCVpGjREJ572MohnvS0DOVsJV2qA
	 hXwn66kvyWXDvV6TAvXqgQrt10pt2GEklaYH9QGytW7/xby23aNQ1XxkVU8EJY5jDQ33P
	 ckHGcxQEVzJ339nbPBIMvuZHBJyRfWvbye1QGBFGPU9wSiRBKl0lM/cif46AmEKLpOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
	b=nqshL9IfyfGnypGzGNukkH5WwZy6gi35k9rq7Zg8Hn6cVfr8dt/0ElL/bULBliRwYiNx
	 aHWz1JbL20x323mSXgyiPdMC7ZvcfZIGOlvQIU8ZfvVptYjdaWYtJQBMo6GvS6YDOCwdJ
	 Q/UkDK7Y2iU6/EtwfZ7BRP9gULObpagUeb46uuv2eBcG8mybivQGd0t5bT4x+4U0jqNUX
	 FpnkjRPo6H18/Oz87Jyh7/jTfYbwPLPMFhAM+Zg0A9d9KitwjSYIN6WFNAp95k5V6o6zS
	 sy0KOe4YvII6iiZTLYI5E1NRduHOvMxboWw2e1bPT05tdAAFc5dNz+FN72TVqxuiqkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e66k0HEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jdpgj9Le;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02667606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02667606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e66k0HEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jdpgj9Le
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH40A82722780
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=; b=e66k0HELJWzVTNhK
	rB1j0ktzGrQRDsDW6YVf2sWKf9Kzp+XjysDr7eks1cwX1bFaxK5AIL2OnbJ1h4Fu
	bsp1paFa+eDtmtgjsuD++tRHtKFERGgv95yXACbSHOm+uDJ+nyRu4YXi/PA885ky
	S2FzPAPfTRuV61aHkvpjeSFbV43dJAtf1RLcV10ovpN2hJKvPkMTzO+A7fSlZE+a
	i88iLPSVbFjGYympUDn1MGkiQDCofdcGYV5cRLIcUwdJm5Jaj0r2FzxzJrs6YBqN
	pGWeScWi5Vug8CGg4roILCeUgs9bDENXVi0ZGRTDmBOMf8lQvp0fVnRAmgBTbAAF
	zaE8Tg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnkt8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:20:48 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so1369967a91.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960047; x=1798564847; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
        b=Jdpgj9LeZ4PQvI4ocwpq8b7w6aXZJ6LfFPYbwE+cEiq8fgC+2ejtck7F2traD0SzNv
         7K1YXSubFb6LF4CSQuNDTkVqopXe7Zgrbl6FFTl6AZe1m6JjIeF3+fBaITNPknqMhuG9
         qCU+h8rvElAXkiO12c4u+XrChYquqTNDZRuZKDByfDVNMtm5LyRsrL777mJL4Zhi2T5U
         6ikGpoK2GmwGpBBWL2JUbHHozunwmBDoRYk+3x08FP0cUjLKMHLyQiyh46JV6dU2kvqD
         716Bh9QEeNZPDeLO1sV7E+G26OtK60lYcJS096Z/JBW51KRCndItpqyN6bXFrQVQ7Gr2
         gQlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960047; x=1798564847;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
        b=hPDpy20Uj6TpKRbHPu/33t01idsRoVd5GhlhinBAe2WNPObtp245sDWkW/VR6DI8bF
         IyilRWAVlbtdrQ56woehqdoOCGC4T9PHeG8Ne1Ai1n9mNs5gWm42dUm7w35bx8iw0dmu
         FmtlTgy+K8ceJruQZKwwN2OaPE7b/htuyvC7IgCCJGiyr5tFwtP39beAQypYLDLdjY5T
         nD3DxOwKzjHKNximwlHFSn8g9YkdszSf4TB8f/pHlb0PohOtqvHWbVehmbTjSfmuv4x+
         CDgiE/JgXgeWzVZIaZsq5qpr7FTvEc/xn6tVSumNovh77jI2gY8B7yMS+XjJf4p9vB8D
         aGpA==
X-Gm-Message-State: AB4q+uFnfH80HcUf124q7F3QGsiNLJwo/bT47LCMBMNqGbIgwnRC4FR1
	jy6cYQvrsHyu0YBqSPDc2QI5Ju8vBk+cl/g5FoIt12uBiY0RoOAQvyS1ky+MW252zfawxvJ4106
	ZQlIHVeI8XGc6ZlvEeQ2ybVsBCApKrT09XvO4Ah71d99QaCiTiwvoUjBVzDw=
X-Gm-Gg: AZFdTZe/baMhMwE7Fuco7pOxl8zEPRr4iRpUj0xIeYeCVKwJ42Q9mhfHGTVC3NHKih+
	VJ4gxCCzABOPYUytuV6/6w/+0Hy6QqIIAvf3JBt20nkpUihXg/IVnyGpZbAasdpwJErbewNtpov
	tuH+m56F+1yZTWFNZIEvDzf6tck0NCH10M2HuNC5fHUUcSoZbQ2XhNyUsR352EYBKcCVqExi0k4
	qxls1r9G8l16swv/MvUVREo8LqdVxyMaj9izwI80HTDlTYOftUJdYF3LbaFLncwVRZETNQ6nYZ/
	L1xqv1EAS67NoC7BT9i2NBQg9rui2HOiAzsKTyJrEx3EM2/289P/lRzMJGsqs1Izjerijmx6lz5
	qAGZCr5ghpPeveFt/Ggb1iNMOVKTUgKf+PlIPqDleBHA7og203/tANZXyIlXus2Gl2i5nq9YVMg
	eCZ/vvIpbZZ2JDBQ==
X-Received: by 2002:a17:90a:9513:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bbbaf8fd45mr1892461a91.6.1797960047420;
        Tue, 22 Dec 2026 09:20:47 -0800 (PST)
X-Received: by 2002:a17:90a:9513:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bbbaf8fd45mr1892440a91.6.1797960046907;
        Tue, 22 Dec 2026 09:20:46 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:47 +0530
Subject: [PATCH RFC net-next v2 01/11] dt-bindings: net: pcs: describe
 Qualcomm XPCS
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-1-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2405;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Y/cDPmI4wnef6HlE3HqYYbK49FjDsIUz5jxzowN+cuk=;
 b=YkqcwPg0NuEbNK8y1KhBwaRs3zg6ufRdbJhLK6K7S7AnS7II+RNkD7v569OhsFZVQJJpcpU8X
 ToTQNYRt1vGA8yl0Wo1/MhraWcp9TPqYKh0VDBKGZEn8TLTFRsuFkxm
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: Xi6lJE6KqYo77AkUlOP0-c5Je3EZVfuR
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2ab170 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=S20prIfZlSYRO2Q4JxwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX8f/j97vd3Fvo
 YDCDVGf3JNtIXgpAcPHO11oo3QYLE4q3//fvizMWR1glL8iSTXOpE3VonEpL7IXeDVp+yN8lvHR
 qTUkfxvOQ/DGZvWjQQHMMfLGm0p/pJk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXzAnHE7kujvBF
 P7TWMOyhY2T4r0Zbzu30GgvieEkkC3AUFVBuGOdOBtEChdvwA9LQCPHF7HyFZvL6bpPT23heeZ5
 HWWckNcKoFbQAxbJHsPsNfHMpEl6I0gxed/8vhJAGXLHG8eWGVZCANMZfvhb4WBlUEC+FMNGgCH
 42YzI/I4Jg7PDp+ydJxQI4dqEJOBo+30xcRmOQbE7o63Qdp9IrGDPX3RZjT0gY4eb9ysU2DEisi
 J5MVljI1ZpKbaA4YsasruHIkysg3ULB+TmUeJ7N9qxT6GdjaJ78tehfSpMqR+1yULDoHZ1BTi0x
 jCb0p1CLRS9q0Mc12Q7XtCYyCdL4aiNl9It+CA5i0H/fGMKnpaA1QdV134FJ0uLIOt2oQ6ud47q
 tjpJpJ/9DbWkgcCo7lw+/zEKjdmyy79lhxDcbduoIYOMDn/BOLTViAwXQ7xmHya23mw5CaAip0Q
 D6UDmVhHBD4Ja74ABXw==
X-Proofpoint-GUID: Xi6lJE6KqYo77AkUlOP0-c5Je3EZVfuR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053

Describe the Qualcomm DesignWare XPCS register aperture, its
register-interface clock and the optional EEE clock. Nord is the first
supported SoC integration.

This binding is derived from rockchip,rk3568-xpcs.yaml, with one notable
difference: the SerDes is owned by the MAC rather than the Qualcomm
XPCS.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../bindings/net/pcs/qcom,nord-dw-xpcs.yaml        | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
new file mode 100644
index 000000000000..4d19efa2ae40
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/pcs/qcom,nord-dw-xpcs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm DesignWare Ethernet PCS
+
+maintainers:
+  - Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
+
+description:
+  Qualcomm SoCs implement a Synopsys DesignWare XPCS with separate memory
+  windows for the IEEE Clause 45 PCS registers and the vendor PCS and MII
+  registers. Each 16-bit register occupies a 32-bit word. The PMA is provided
+  by an external SerDes.
+
+properties:
+  compatible:
+    const: qcom,nord-dw-xpcs
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    items:
+      - description: Register interface clock
+      - description: Optional XPCS EEE clock
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: csr
+      - const: eee
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    ethernet-pcs@1a14000 {
+      compatible = "qcom,nord-dw-xpcs";
+      reg = <0x01a14000 0x5100>;
+      clocks = <&csr_clk>, <&eee_clk>;
+      clock-names = "csr", "eee";
+      power-domains = <&power_controller 0>;
+    };
+  - |
+    ethernet-pcs@1a94000 {
+      compatible = "qcom,nord-dw-xpcs";
+      reg = <0x01a94000 0x5100>;
+      clocks = <&csr_clk>;
+      clock-names = "csr";
+      power-domains = <&power_controller 0>;
+    };

-- 
2.34.1

