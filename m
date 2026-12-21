Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833795;
	b=AXEQjacDDng92FwKWkteIeHKwj0U3r1Ro1ALh9EJHeRv2uRBIl+znnFF61X4yJpJrbm2
	 3t7KooBmRxe7UA5oMz1XGyotoXb/fqlFTZ5rLwX0cpukOWJ8ajxjTTjOMRfYNCrgL18Q1
	 2rbbLLqVwr2kpELECD1LvrzEN5JoVOvknB28D3zuin80mEVZdEVldN34u9pVctxCt3hze
	 VM6OhF3wrxyKQ57JmG1izQwdfNGEbECIAdhC7ZciURSmnJbBMhm6f5yXB8hw2XEMEk3Vf
	 4fdgC+Ha3MF6mgBNYiJk3gQbWvBSdgbQMVzwwSjLpVaYtEyQis/OYPZYh3MBK9odRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
	b=3TSPpRiiKZWg4kknPmZWlLeZYMxxW+tQR/hwSHEhkDdWvbd7hHDjpeeO8sp84oeGtpoV
	 nYO45R2hEoJ6FGagaPHiajgovzVT52ziSTKuogak9vV0J+k9SK+LS7B4aKaWR16YEjYVy
	 M0KihWAceHdPmGLItwc/M3oVAIPdPkR5Aca7x5I6oFOrCknfAA/k+y4Z9PZIAeN6sByrT
	 7NWCJWbs33rgyYFm4mKZXARSTnER5wFhPwxsgpvDOELkFcuJ5BM9RVLoA6ouy7abHyaNP
	 e6IuIxIHFYvD1MrPsVUvuqZ5Ad8SzJ3KjAlgu8UpPL7pyuFZj3Z+ImW5Hn6uSxamyrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF66606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF66606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aRl81414260
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=; b=VcQmSQxCqkd4Z5Kd
	WS7FR/k3DnNxz+6deUqC3OWNJKtlNUkSsxpwLT7mX2Z1oOZwoNi/OMqUVVCa/coq
	kxBBzZ2sXL6XCtGhPPxZu7kCHFH8R8Q7uenINANEJkFMOuf51JYReIH4O0AfITgg
	eQb55kR7ysk9s1bj43p8nkOznEeIplD3EQg5MiJ8u7CK/XQ3xnwqo4AoPVjs33eH
	4GCAJmXpcrc7uFPKAPMwFULt80aIwrpHp0VfAjEv/RAVMG0AGJ0uc2HvSTA55A1K
	apX1AL3QG7wJ444+RzzjocFN8F6e12ULHlmJEIQN+G5laxTwoWH9yMSefVoNLXsM
	mj0TuQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544xed-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:34 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso36228955ad.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833794; x=1798438594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=H9oU8q08AzKaTScjwjG7so41r+sEVJ9hJ9oyhPE0ECHE59TMVQhs1HavooHri5V087
         h30XBIpoy0AgK7WqxZxnFPBLhf15a/sMxXoUnTS3c2BIdbKr5iIOq9dyBX4znCAYpcet
         M0yFamzWDiv+YX7abto/xrYW0xVf1HPkSCA2N4mhXtEGuotVNumpPQvvXyUdkNLBF4Z9
         DtGM5/CSobpUo3y9l853JmRJWKUt9QwamKhbqEYq5J2z1T4SXctWVFB5zbPGP8gfJPX2
         n7d8Al1HxSdZrhs2WPs4g4jJLQjbce6qOVrnYRkRnB06BSxTxyI6T0n4iR39+7WSOUmC
         7n1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833794; x=1798438594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=nHH5pCqihPZhKc4mtYH6wV9vCCfwvvtA4HG86GAfciTy4jgzJN9JVdO7XPIuxI5iQi
         lU1HPal/1Moz1qA4PSxB4B/MAAzofnm20ARa0oG6Wp1XXNE0cKKCPCU+kUDH5El93nci
         VrZbvl6vUfTqwqt2HQYZJoHoqZKomR5hwnuAl5+sOXLnxYsPYwFStfkpjbcn/grlwjYI
         VYsuKJsEeiIZru3+MlY28fDDNpwrbsBC3ZZh1Fivgc5m2jkpqamOpEt1WTnVhBWNek/i
         9N2qCbzgOo06vUjZ63oFc0521X0MP0WskH9tciMV4R3hewlgtJ0yxV/6AspmCF4WVCrL
         CO3Q==
X-Forwarded-Encrypted: i=1; AL+hErEZGUOwW9hyzGmhuHSrfG2lvGd7jXGwZTkpSUmhdjKtAaf9C0j14VrgSRMbSlvv0Fujjtj6Z3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLiXrXG49FYppvquKEhFKq/PJmCTxuPBOBlCUYBQTm7sRS8b2Q
	XiDEoV0j4wDWhelEEgosmTuOmmd00hYXrYgYDntf3BrkpH6zOu1hh3mclqzHMy/8CuOVXnmbJSg
	k/0v1mbwSSmrtP0lyJ1s2XujMSgRSeQYSoTbJLbbFqHofAVazvalPMvvIljM=
X-Gm-Gg: AZFdTZdHzd8Nd5rZYkqxg5BSfx5e2Zh4jtPTE1u+YB77PbyuWjh+mm+2QfO4i3oZ+7y
	o6g60HGX+TQhfoyGNER+xz+Xb7ZOIhaYTeqCNXaTFdWVKUwym9BQNrX34f2Qrhtx/eg5T1xahuy
	/Plf7BuAll2sGz7uNCH3QgG0I3Q6y5vF8qAAD7WIbJdtAOuDW/AR+b8aNSbiFeSd1YFNP4mYil7
	Z6S3ROim4hjRZ8a4zyeUC0q+YaS0hhpOfvxpmLqvEppEWiJhNXKEHjOQBOxUjACCTFeRbmC+It9
	ICjiGOoG5wWbEW5tHFj8TSzl2EwL0BJvaBXsQbYRJvqaqK8epIUNUu+dPYsbiu3AJSUNZyR0WFC
	sR1EaqpilHvM7esP0mnzFZvj6Zm1nqt9Cbpxnj1GPJf593ZQxrmTUA6b0MEHgch+dZEGzOKJPG1
	4MNT6TqcFB
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082405ad.60.1797833793848;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082095ad.60.1797833793354;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:11 +0530
Subject: [PATCH v4 13/14] arm64: dts: qcom: glymur: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-13-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+cJwz94k3Ojn
 vyyNm5pGhvNSl0XIwoPNF8QjVFkcK/vWWu4V20St91UF0BCf6Ux45QRcJvyi5Ao2JhcmV44+Zsr
 Lx13GwGFOIQzVIPZ78kjjWfW4/HLwtMrDXC5MeEXfoqc3sCNfc1RKWz3+8TsbP0Y5po4rzjBb+s
 Y86t8Q68rOSt+I0fm3avJZ+GrZwRd5feVo2QVuO1rQKh6zHyw8+XmM/LmpJFz0j7Wv/8WAHmNh6
 uhtj7Ln4P0FM6vQWZa871KD/NbLMYirwdqIvAcxlbto4rDA1LuBacrSFZ6GOfmnOK8+PGCXTPYs
 zKaEUVnNB4ZNax7oj+yw6nydLc8wQJ1vi+Wt/ITrN1tnAvHs1N5E7eUzrtCSE6ozbi555PFfuZF
 UQ8p1ZyMwwakRqvaYOhNoOb5Cf7sEKc4hMx/p5cdJQtBd4LlPsXEfs8L3HPnIwPrLg41DbTsali
 +8Vxxk6SQUeDSZ1rD0Q==
X-Proofpoint-ORIG-GUID: paoZLfXa68V9nxxkw5l8nmiKTiyBB9Ye
X-Proofpoint-GUID: paoZLfXa68V9nxxkw5l8nmiKTiyBB9Ye
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c442 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXxX8wtQXKYsj7
 p9HS5McfnMVNHqkBP00LRx3w5s1NOk/hsrY81HCN5UHpic1clTJWGwFEw7eqWdv51PK805z+v54
 pasOWb8yfS9Q49yYi0R30OAYV1u7Z/o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Glymur.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f4326912f89fc24dfb151675aab07e8..bd12b98eb0a7445a33c043adf982da0df882c7e2 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -5077,6 +5077,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,glymur-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_2_hsphy: phy@88e0000 {
 			compatible = "qcom,glymur-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -6418,6 +6432,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
 				bias-pull-up = <2200>;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c13_data_clk: qup-i2c13-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

