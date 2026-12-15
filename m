Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315856;
	b=IPWM4WMjObyo6iVHhU6q9NooFefTYhQmqYiFomxb4IqM39q/CjMwyjycQyRX99421EbX
	 l7D1Fsmal0sTp4nlKet9TOEnNu7rk0ulsB9cAilmsFpZ2fUep2+83z8XxQ5HzkbVyA30v
	 NAz1rrU+LxMVzck/GUPl0lbBPxUINifsMrchHCPaDNbNeUnkKcKjn7vPc741hF6NKcbQo
	 +AFFMuh7MjrnXNoRceqa7JcbblqVeAmLy+fhWVgvKfyoYE8vK9WWF6QfgXPr/GVKJ34lu
	 YnCN/xxQa/ujcmHiDoVLYdZo5QOZ4/PtElQLydmJzc5eSsU23Q0m10pZ0G8NQfUoRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
	b=qNCQuJYmm1rwYZkuK3DUlWD7RUbf2Tyah7qZe0xlTTJmn9nSgnAcqymfAKUi3d4FgdOh
	 nZfCW80/LK70c5xKKOVD5asMQBTbhXazXOJzpDSOGUGNf/3Du6290SYNZobLusXhIEukr
	 CWAalvt9Heh8K0d/QOQFUFL6czmQpQp85Kt+FWw/Nwki6Cf4EGT8uc0PHj2INEt4ywRSH
	 y3IXgEwDRcSDRd6RlOEoNLlQ8iFSm9mEaySAZc7EPDerRTtoRNP+Tmk8gVLqu6KeCnGI5
	 jeyIdZhEsbgRsvE/VXaQsTS7hOXuRkUoaSk+tU4D1RU25d7hB4KkMNuGBuuAzqbozAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvxsHKCd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtjkrYux;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B83C606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B83C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvxsHKCd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtjkrYux
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKGj2763124
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=; b=HvxsHKCdvxlayz8H
	Q5vbCTjAocWxri8w3XX1uK0Hp/Yry5+r3OwVjXccfWsfhBb+JOUMhAyrCJeVGyaW
	dEj6wV3dIrp3AScqGe6aqNEGX4ESTVJl+3CavEtuTTE7F6ROV3vRzR+E8t117s8n
	Og2Grdx+NiI4Dq+f3GS2UoguhZ8PYs0GvjPtasC5d8IXPXbeC+nOV6Fjm2dK+wRj
	t8+YlLBq7sGHbLIkmilpAxJ1/ll1N9GupFI9REa0Cvw6UETZwlGiMhhEshScPhU7
	kFQI3xf3/hB6NtOq/gtC3Dmr+z11A0SiP3FwazQa2mEnSENgTMzRp2W4rK84mpOa
	nXYz5A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s9pf4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:24:13 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so296796a91.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 22:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315853; x=1797920653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
        b=UtjkrYuxAMcqWwzdDmf14eeTGxrKSd/KlhvDbkI6ScUypInY59CXUKIMBWhbtBDErB
         mB7TsViv0rUS4DbUCndBEjJy3O95XSgGoaVhEbH46k4RH8hFCOM9V+2MuZvkWuKKinop
         NsdNYqLuiJkztLJely1OLqHjEUObTJqCl6qKEW2qcS9abZd58GtFqcabbnP0OUZDclJo
         h8Mwk3Blqx/GSFNtA8a6UvQhIezBBa2X8KV23bqCTAq3ntqU3YbD423N0gg0YlEFW2Zt
         y/zO8Uzd9C4XtKYBm3JHcOVij0irgtnxy3zXM6+w7HVKaNNysPrnKYmrihH8sbFZ/Kbp
         VcxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315853; x=1797920653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
        b=mU8HzXG8XgYYcIeBGoH/82FG8H+W3OamZvHOOXjcjfmYCclNHfUQb6NVXSYzi+ux4Q
         Gsf0tPt4vUHpeXtmy/ny8++bLuT4rjSzQrFdM9LGZIrqsPteztLsFeUZcA9byDVxUM6L
         Q0RccIJiEuY/1J5Obh99u1rE8QPPcsd2zYKSWnb7Agt8lNhJTpabN9piX7XW5+D3EYyC
         wQqTO+jZ2tEcGvKPqkN9qbegtL31+PKgSmwWFnuUFXiRH0uqjy0T9DQa5ovqp/Lw/qry
         MypalqNCZTd7aFXxJBC5Td9likoqX1CewIEgiQXtWR8y+bsSEnu7+f25Bjtl7YfCcvjr
         HeKg==
X-Forwarded-Encrypted: i=1; AL+hErGqBi4q6ueeANkcnEhvnMU3GQu/PRvA4lH5N041vWTipvtORvw44BFVBnpkgWwAIZJe4loAOvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW15fwnrKcmetp/aMIa/Ui/b3MwX07M8DoQg/QlRC7223G8ZND
	1HRkPspAWVMV12eNcLkQDDc3Fn6+C+Q0tME8SFjdx0s0v2vewy7VccEznLc41lmvSz7DeHnTZ+X
	K9iwPq0levwrykZsp2iVqpfGUEDpvFcBOBJZpb3hrlIWe8OCpEoDECrEj6Nk=
X-Gm-Gg: AZFdTZeaLHS+OwLLk1ZYXHjyBalMXhsfaC3p+UJDajidLBl6EG74412GhTIMXtBbXUl
	EZdVDhR1rRPKSw9gQEBAc+5hM9pLAUs/5mAoEBM8Cw5LLBL+WaNLhlZMMzFk15E3gFgblZ9jUbr
	0apRYBBo45xjhCFOU00iIKkdlXRpoavpOwUIhc4mK6g26X0A/9du25FbhDSFUes43pxTYt1hU+l
	a/DiQ1ZFZTQZ22Vng8qdo3aABr0DNLTKs4eS84C62t+mFT2fZndx092lcCIpoRZi3yR34/0HuTP
	1Nfcmsis4T8r395mpxRML2pREJc6uZuFN7mO/t4D0CHuzUEWg9X3Oz9EF4qCBXGgjKG3i0IW0U4
	XHgBYSW69R9vtnhjyntoiHjGcAZbm9Q5VSgrCKceZGM5AQzUz0ocR4aqw7km5vsBMS42cPALjmV
	/Dmqg=
X-Received: by 2002:a17:90b:398b:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ea05c616mr6428466a91.64.1797315852717;
        Mon, 14 Dec 2026 22:24:12 -0800 (PST)
X-Received: by 2002:a17:90b:398b:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ea05c616mr6428436a91.64.1797315852107;
        Mon, 14 Dec 2026 22:24:12 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:11 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:39 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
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
Message-Id: <20261215-qcs615_eth-v5-3-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=1655;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=L6nWQBr1Ufk5vGMu1P9STATIu8o4c8kdnClMPZ2jX98=;
 b=P+rN816Mnbz5UwtKNLfOuiRYq/BkBCUx62z8Cksg3zIk1pgQ47vr5U9p8VOma8ztCi4NM3MyU
 FPsoMUGgrsVAth67LuiQKAQcsrFbFDaC0YBUlMGSW5N34OlYh+EEm6D
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX6GUu3OG6D1pj
 j5Hhs1X2AW56LqyQ1pB2X2artExjxWiP6ArFjMl6msMdf6wSlhLE3J3/5uFkRbEdBvqVOowi59S
 /3teNkVPOHNH96eWqMBBHNeQT4nmWBA=
X-Proofpoint-GUID: Nv3mM3tKKskD1-AHYx3pluLekJZw3p6c
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20dd0d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=2pJHI85jRlGR-6_JyjoA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: Nv3mM3tKKskD1-AHYx3pluLekJZw3p6c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX/UHwNZyD9mbN
 pMuF61xOUnytjyyauiqtEkhQbHln8KlzPuI4ppfwwpaXu1o1TOLc3+EgFaBz7HVsteTAtA3+8Rf
 xEY8arVAS+VTXV+s6EvP4vyKJTVoXTPn5LYLsoUgOxT26gfUYBE2qbC6X7sJym7p7xqCPPWQbmc
 L9c5bAGJeQkJHgciFRGPiNdGBBzWoOxxlxHmRKRBYnL6ux6K8mTfp9TasWUS4JnieaMaHcLEEOA
 xYCncNYwoIhCYmX0t23hN6egN5wF+GAmnUM9ddKb7ylbLPgEfJvRhyB6SHnAI20lpreIk05ysYb
 Or9XU+XPqISHIAUWhli4NSvwywCHZQyBureAJY6zJM9s4jAkcxciC7XtuHZfhsyPYFVqJKGgP9u
 ox9kN6UqSfiiwgmPGPP4YrVn1Vl6p7SfXsUQD77bsVnPfC6gpWLrw079V6FzxdKbNDv3xDplOw1
 bkIwH1Qy1QPy2r+V18g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025

Enable the Ethernet node on the Talos EVK board.
Configure the RGMII PHY, its reset GPIO, and its interrupt.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos-evk.dts | 43 ++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
index 2ec3710a227a..2a9e52028e3e 100644
--- a/arch/arm64/boot/dts/qcom/talos-evk.dts
+++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
@@ -112,6 +112,33 @@ vreg_v5p0_out: regulator-v5p0-out {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
+		    <&ethernet_phy_reset>;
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
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <0x1>;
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
@@ -193,3 +220,19 @@ &sdhc_2 {
 
 	status = "okay";
 };
+
+&tlmm {
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio105";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+};

-- 
2.34.1

