Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833783;
	b=J4Tcf65gOvpzCrNvv/6OQzSXCJUp5DSD1NkuzMO6NYwU8cc3t6XP/qR6AFZWMIS1ly0u
	 JuV36UzqUSSXP7JGZY0lZlWOx0rXZIvSAZ/jfnG8CX4yoFGk3SXg1hx4Xo4/tcGhHfueR
	 ghy0OZJL8aWfARi34ceUcp8xX+H12zSzXaH33diJed3dZPQPSRIjotdnvuCZKbBPIROAG
	 eh7PkBHmmNg9UdKnb1o1wsRl4GISTgwf6lNnSnrISubCLhxCDym0OmyrsMQgDz1xvI6xt
	 VcgKrnuIWqtL9KpHb2SGf2NqrjV6U5yVjTcGp6Z663dyAl6Aa5yVngoGaKQ5QW4zqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
	b=pMtkxYMGeulYqEz+bZT8ZWxckbiRM6GtyuMYGVSuY8HX1yR/s5jSI0rV3Aq0WOi0utA2
	 h0YiY8spYPFg3snRxbYBQ9nTTlwdGvVsQFGaiH9acRlgV+8oyKYSwkSw4+r9B3N4Vh8GC
	 JxlHt3Z5TpVKxL/yJvl9uaQqJOwKGJb7vveQR9YfuLZwfxX75rY8bHH3HIO+QKNKBWfbV
	 euStnpmBy0jkuYZG0aak/T5mwjIbdQ86nJBi1ox10UGx4ThbxPHzsO/dBn60yC6ze/wZy
	 tuMPqCUhVZJXJapsgVOAXwDo1reAS4TlTz4uztv3U0gA8r39iFl3P2hBeVI5gXrmBjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDAA606A33F
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDAA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL62HFQ3319180
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=; b=UR555cItt2oF/HyJ
	wrxoQleHtaKEsydlHsDbb+Nq6BGT58HfUblb+nYRcARb29hR74Y5tig3l44bkU6O
	N090DFaZhkaiu7IP2+BX9U22kliSRX5yYJryr+nivQ2M2+p2kIVHs/expX2zZyIr
	y5ptm8JKgDRCEJaQmagLSx+IgI9Rdp+5maBmlBzAx3mKLBQWABwFElnJ0dI1hMB1
	tEOC/UKnMiLjZPqWJ/gK73Prs1KQRFRv57VpRxFfFXEwLjZTQRLVgzJX9D1Idlfh
	X4+4uByrb7UonYSabB9DqVKzyKjMM0ekkWe+iV6jWQYFPkru5fm/dnmxbrPGvlca
	PG5h6w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r1kj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:22 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso37209605ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833781; x=1798438581; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=Or4SHI9PrpJto/PimIFjfnz1WlUoCzkE7dV+OGtANAAlVM/JTpbEP5yP/6mku/v4xQ
         Tlzu70/k3LUSm6mg54GaBXUDTpDt8Jyoxokl9ec5qV6cXhs9W5J8RiSGkmvhnKKumGIE
         E9cH9UzUWHDhMf4HvpFPXVXP1E04bZOfmUuEIrLjkCeaZsJO5qaZHnjisT7cvU+4b8zk
         BLm//wNaSiYnfp8a1jJJHFI4/iGCbSPpoyTErAwis3+FkKOSdnrQAh0d+u+FwdtjsBjJ
         5Mkj1Slwy8/h6IfcXdd+To2Jzz6JHbXm1LZzdcUWu2BcyPO/CwtnnWceGDkfziKLmXM4
         df0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833781; x=1798438581;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=jUdCIkkTaM1gMl8nm1IMo6bSz8kVK2B2p4pnVYniIIctzj7G8QZ7HQg7mDQ1k/ABhb
         HYM+DEidd+r48mwVnx/4kHspKGwBUyE1DGnP+uBCDkhM2/livLvKGkMxP7fuOajpHBON
         QAY4a8mEbPyjx4Z8j1AovK/OX2z1lBjdTLJImY/HfQs3zz+3WOagNZz1czrSF6ozF2r3
         Mq77tjekCqEI5QwrHsXTYIKdLUoyr44EA2Y9O58b6OX7JQeFuN3TAtfffcwvTfFtGI1G
         YycZltOwaVwIHT/zGMy4HeOtO+rZpgMwCfzhGCCk+RhSeht12GPF5Z3K9OfO4F8/Bi/a
         aLFg==
X-Forwarded-Encrypted: i=1; AL+hErFNidF13qLjmlZAWLqMLwIq6P1NyhRPApBcDA6Do8aTOHUwHDQDaJremi8odZzGFfRrDhW7bqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhq37Mvj0R5aHpafNeCAHxIRDhNHV3LmMwnYua1rLoj3mIqI91
	J1+oNvn4vHB2u9KwJgToi0FOmdFe8foOYFwC528njsPLw4zR+lW6Hs1vHAU+BgIvHjy1g1g5N7Y
	C+i3GVc+zgZ0P5arorlBrp0nxGSZv19SLjg6ih0NaAamdtIJlAJWbLspm8g0=
X-Gm-Gg: AZFdTZc5M+wFvvEVvxoxOIlxRLbehvxwZ/xTQzrfjJZTLhDcK1JyNsBTiHE8ztB6Qfc
	Bt3Nf4LhdTz6i2pmyilltf6dpuxpf2k+8k3BeTaKc6CDzNGLfudCONIBwzyl5BuIBsAvsEZ0eWu
	ppnyJCGGG3CTpuHUXtatB92aeOEV6ZU68MFFTv4nB7ahRJrcPtg7zhimb9UtUp9YfZDqk/MvM7Y
	cs7IznZaBTjT+Cgt3ryTOEyqj51WUGcE3bBMntu3DvyaO6yJRqMOFbaH2yM2N8j/0AoZwEjz+mi
	MW9Mtcy2LXfPfEaK/61h1CswFgSjcXp4yXGA90S+kTRGdu9NgTDqjpO21hznQ6JZtopqFUOe5AS
	PuJmMOaqv49KJZS4I7Q5Z4/OB2I2vpGudsiAhZ4kcvSfLM9QXrEddYWgCRqkgSptnLoXrhkaQ77
	Vb9Sg8RKAy
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590665ad.20.1797833780908;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590285ad.20.1797833780459;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:09 +0530
Subject: [PATCH v4 11/14] arm64: dts: qcom: hawi: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-11-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/EBWgClCbY9m
 d9kWfOuEbfp08rUnkR2qxxquMShoXoYtzb5HXeIg/t64kpls1XLn+D1ndzvT0jaAJ4nY0/xFYM7
 3EdtPseDSjkcYtjfTDVmLa0zrc/GL5k=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28c436 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=CcgRtDh0wOWpDZ8DwxYA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: XA_crv9zyq6NMYcBZwwFOBxicoZ6wWdp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwdGvc1+h90Oa
 UyfTzqZL2Dsao3hJieJy9+DGJ1e9XUl3lFcvCWKYIa+2ZvVsT0BRXA79vXTTy13xZjnUcpuObpb
 Lja2QhT88FVEcdQA7CZF5WJ1iyN8LZgBGoVw9dz8fbPKbSHdn8+EmcLd9wtqhoaQzm5yiI4k6EX
 4Z28GnMEP+sfF06G2JeHXGA2oc4q0rs0KWDvFbPjFKEdw5Zfah5q9T/86QOnlevbejxkyKMpdyZ
 DPAv+6BVjws57+GSOSAmsNYPrK5b2uzDHuUrlycUslnv/Ezq1mkxeTn+CFE3m55kcqheya+Le4x
 MTRxw2dGK+H4eu4l2mYNGVDxK8Ek4L0+cZ4Hx1bbPbyX1H893F09Yx0I16icaQbBXftJcZ+LB8Y
 J7GzXasDSpnmB+ZXPd47SwHpmjKSA6ZjjpKdcPJiiwIWey8oeelKbPcBqJsi0PzpwhLEhHGB7NN
 RnUfT4UVeG27EJcOJDQ==
X-Proofpoint-GUID: XA_crv9zyq6NMYcBZwwFOBxicoZ6wWdp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hawi.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf74a1471a8cd25102f777aeae32000..b0b739a7cd377eaa2a708d6c64cebd2e62d98161 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -2018,6 +2018,20 @@ cambistmclkcc: clock-controller@1760000 {
 			#reset-cells = <1>;
 		};
 
+		gp_mn: clock-controller@176b000 {
+			compatible = "qcom,hawi-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x0176b000 0x0 0x1000>;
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
 		mmss_noc: interconnect@1780000 {
 			compatible = "qcom,hawi-mmss-noc";
 			reg = <0x0 0x01780000 0x0 0x5f800>;
@@ -4657,6 +4671,13 @@ qup_uart5_cts_rts: qup-uart5-cts-rts-state {
 				bias-pull-down;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_uart5_default: qup-uart5-default-state {
 				/* TX, RX */
 				pins = "gpio54", "gpio55";

-- 
2.34.1

