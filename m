Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833802;
	b=3S9kH+sVE3RQrmoUG9I2WHO4XJlBMOqz9J7V8mGvn51SAdmZDxPF2IXZwlsABHC07u/U
	 Q5VZxshszQey7u/siIE7BNTahniqdaxptfdxwFdM/s1PQFuMz6sxush8bzI8hhfhusERu
	 Orsa0sdgHCLGyKajlcw5n2btLLmofC4hDjIYiesb+03OuhiUloexXe86Vjh4LsF3WHoMD
	 Kpkb6UB32LVxxw9BOY9tEBtZe3n/3ehNbX/Ly5Dxda87DteuaQNv3bgFQMf7+v3U8jSTQ
	 1LDj29aSMMWVFDVmYXUwSdftC89kPWH0jvzBQasZDNOZ000ZlA8mwpyejFGIMwkmRjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
	b=IctHh+0R/NhLNM/PFDiTpOnxe/8fnP/QCHyjp8CLS6yf96DsCBlz7Ge5GDcJYw31bgy4
	 FLgTHtT0U+KQL/DchEwPN7C9TOadzFXp9x+y2K1cp+0u7Aq8LXHWfCqCsAA90mS33IMPB
	 yfYARxzR26byWJoKtloFtOiUyCgLG7L/j4sW7Dyeq3jiVDFJQkhwLT7K0+Zi/dgv4EbWW
	 JgHhw5rdUQfPlw78fWAVDWkYuU4sK8VUDucdAOd/GxNHyrbcmByZrJwevrT0A/9Ey8ukW
	 1qGtaVbWst4medBqlsZywaSfuYPxhy8M2g6U6X6NG0Yum/SIPT1jZoL8qp6fGakFRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GNl/tlrF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73755606A33C
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73755606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GNl/tlrF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4akrJ951618
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=; b=GNl/tlrFukqYZBDs
	h8Z/xO/hIGsAq0MvkeOirswTIzcgWdvkeHoscsrLHPHcXR449VN2RAgYG9/T0XZ6
	gHWHoM5DLxLXFY8gIkknfCiT3RZn+Ot/oLZblpzD1Oqm0S+nZcoFZM1x6Oo1569O
	Pamprc8B1RjLqn/ynp2C/FxSdyDZAyO3o1JTg/yYGvYiPy8DIuij/w2BKhbkBxpb
	3Fug2wEWOx6tDPeO/Ib/fUxv0FQFbZBVCB7cPh+WTm+sfbY+q1MXNCJwNcffKxi0
	rLZ3tciCrlvx6ItKgsiYhwlHUn1lMdNjkr+QZmGhIfwQ3deugD+QS5CXrqII+kTa
	CZhnCQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8msrv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53522770cso30450105ad.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833800; x=1798438600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=b4ouPFe8jvw0inP5HFsB3/MZOkNbTDfQWr2BnZPI249tIjPGPB/R7Sh9R90Cj28hu4
         cvWL/GaFD5txaMdzMJBZKdEefXxle6NBrFS+CR4VkHnovpEvuAD7tyHjYGbv449ea7tq
         YELWYm0g6qUdQPkD8sxS5jmQdDisQnaqAOow9g/nsMb99W11kb0hKZQm7CskTVOO3+Uy
         Ekgyqbr+VNQBPqI0Y460nFQGrna+J0JydwgwlK/hCvCPo3RzfOnVcl7dnt8482xCQ88f
         UI4qRJeidPpRzMkGF45knwrsg+kB5PVG5k1E6tFnkGoD2fTOPMOiomOwJaZQUwsyIidy
         ktqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833800; x=1798438600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=o+Rx3PysXqJKKm7IyniiGcSZDo5p+RsH/JU5yU7M3g3dzzdGcZJaDJvxmjhJ3vSpum
         NgnViF4TZTFVfO5i1X3c3TPsjyME47Vi+7zuRjFF/rMzW8dgZVDc+xm5dqa2yyAg2I5u
         BzbAgg/XJwgoyFMmaaqAOHFSMkkCyTRtk8CJhb97MXQBFrDJHqInvz91iNcHJPz+xO89
         DD79/4VlGzqV7yhhwK1Yq5W7XA7sy1DxKgmasQLFXzl1nFWHyczclilvquSTPXkOeRmi
         dAmeAWKS0nmAEYjDxCUu2oUgjRGAKdo9jo81wTWJKiK0iSg9HkK7Npf4gw2piaoPDmXe
         u/mw==
X-Forwarded-Encrypted: i=1; AL+hErGTLemuZA0HNB40mLzxjTWWlkA3M/uyt2vjSha6pUEtPnXYfFUeBYepswgAoCepuumTKXxaE0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uESfNR6dJKgCzoP5HvJLb5GZJqJPt9a9a13UfCWsDenoEv8DVVH
	qhFRIdSBaDKwlWUxdCUgxMQMc5Jbkf3nOfrDUGKgERu6uWuun/Ou7TWHi8x/dT+T1/beghnLWIU
	AfMLAe0izDI1evXS6bnDbsE/1E8ks/PT8HomiEtaCeCGP7x2jmpcQLN2we9Y=
X-Gm-Gg: AZFdTZdHQTPiCIyCNh+E3LyXugQMNcMiIry+uI/56ebgb29UJPHB0uSkIryrMxU5/Bd
	Qz2pXNbfM+MvxhnSqC46Be6MWrVaTr1oX6M11zSXvL1T49ZhxJrNHYfJUy/w3tW7WrZSHAmL+L3
	DJ3zJb1eflWSpT+93UaS+F7vNZY/PQVhFNu2V5tUSXINQ5ZsfLGabpriAnM+pTV1GB/t99gRh3c
	gX8uCnGAYlHsDAibDsAnXc4Qhq/NivqAQUZQop8pWc5NPrs16FKDKnwzNtPMZRTkkmIwTzQQq9E
	GaEALTPAzw6JfkGTcQB0C8gxyxpi0QHg3R0SIxn6LO8iE+/oYx5I8uNbSXsYXJEuxy9wksYZKIE
	vIFnQXozHpW7Z2yJ3avh0EvNS0qbpqTVwCMU+8JL4eoORr0d+zT9pTg7/TGi7/9UUeWVJIQcFAR
	XucWuTMrny
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980975ad.9.1797833800318;
        Sun, 20 Dec 2026 22:16:40 -0800 (PST)
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980715ad.9.1797833799842;
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:12 +0530
Subject: [PATCH v4 14/14] arm64: dts: qcom: hamoa: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-14-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: iwHH6OB8IWnxgOuP7NHR2_XrCPkMAfkC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX9I98PNi6IzEX
 aITfZRfQPk3TH1J/6/HEaomw7cV+k+7O7lAZsuBxKJa++DPJ1ew5YOojX/WxcbGGyOkYf1kfJZl
 I1QOifwClsXDN67aa44Ehqwgc4q22v8=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28c449 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=DO2NJgmpt7y3e2KGL1IA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: iwHH6OB8IWnxgOuP7NHR2_XrCPkMAfkC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwh94yy/nnUCd
 H/r8AS/3klIbVjJa6kMQFFo7AZJ5Rf/Pm2/eamgBiT1j9cuK5uJj0fqj8Wl4x654fImO9b2OB5V
 sDpKsNP5EgXVTlSqk/rScmmIki3HrPXsu3Mkzm5cHjd2IyZlT5kIoEsZFTnuyrkPJRC0cIh2xVj
 i+qmcgfuVON5BmJ3XR5tNTQXrAJ4cEr/37SDBKYfjmGwloSUxx7bCFd7kPX8P0tOXzSVxriErKN
 WRLz1KDzkGDyXNVrsHs4qrkRjsEhVrOot11fkBNozXJTouuu0XCbLUNwoCZKTt+4plWIFiUVKrM
 oqAmJdXlybsoKrhFYKC2UCYk9qnLNCMOuTbiR+Hf8u7A6RLI77IxyYe9268jm5cxyBdXE7zCvpU
 YqzeIbksEwZO9YImBfqmSuivvKlZuF1diMlzTgizwbyUBtIsMbO3k8t4oE7rROqeqvDc748JK1Z
 gyrBAM7tuaf0mwCArSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hamoa.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..012f8960f433a900384b2d4c0fa374fe7f051326 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -5126,6 +5126,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,x1e80100-gp-mnd", "qcom,sc7280-gp-mnd";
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
 			compatible = "qcom,x1e80100-snps-eusb2-phy",
 				     "qcom,sm8550-snps-eusb2-phy";
@@ -6452,6 +6466,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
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

