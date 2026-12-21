Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833763;
	b=bGwwErgql/DxWUwkfUKQi7dGUB2bL/9rv2/NbRFrJQfcNz4iD7llelmzwFqVqb2CfuYE
	 chDtTJLDeozc0i2tRcw8G3ZePYpl5yaN0KeepOpgQSSWS5jP9pBAAeJCBS98C41azrbWL
	 gGA1IKaBNjdH+EeKN3tLE22wMKP9mbI3V2CjF8ZL1SC72Q/runfXS9ErAwcdyX6gK5PUN
	 v1OmD0Y4RIfsRQgFc/xG1Y8dmRAmufuSxdX8aqxDB4s0aFdU6bPhC/ou6GBX6YUYOzuAM
	 M5LdO+KuEZvQU8bUwmunAFH0bBdx5hNzuZtR4A78lC9O4al9S3AxVu2dh21yh5ocdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
	b=LdVK3bgseOiTQaLfZKr1OkHa6L25sw9XNwUohyC4JOoW0exJ54/H1WPkFIQm71o2/tUd
	 yHrgw2yYPlY/6SSymwxhOZa+VsuP85FQJKbTppFj1XMtvttLBsV0qJ2zHpS2rQ7Oc839F
	 mZ6KHUid8sRoIgxGt6hVdoUAzb8A6+A8HKUznYvL6W38kw095H0TEa8SHEpsAs8VX98Ge
	 UAgKD5r7Z1PGhEX7wEo4HKBfH5iKkbB+1vG2DL7tp7waCvXjy/Lqe7RYzt4b/I2FyuCZb
	 PElHZ8HRY695BC1fdFFOvpkFr5qaPtqAQ46y6LFGz6wwXTS+3r8uDi0qu76VGuJzfkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB02EmQp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0717606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0717606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB02EmQp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aM5r2308729
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=; b=TPBrV1BH3vQuBW9o
	lrc9IklS1b48DL03WePkp0bo1jJc2CoEWbW+xdtOjVoUubC/X8gVz8+jcLw0yC43
	d9GYBp3LJdqvax6KcMP3iCiE8md7U7gVswwnE4hX1Xv//73iyu2zV0TeAleA75Xs
	EeWGa5Rq8wSJab/X5kk/d2J0gNe8JWiLrhkYVkmWtj5XRMc9l6/dLM/PzUV2SMQs
	N0lLC9gPKuvow/xE66Qu1XmMxQCAyorrDHhVeCQ5KpXE98rHFtBku3/mEYGvKncX
	ZzX7VC3nvYQSjRkxbYjVYbhPpUddS+Icj+Wv8aw5iHfh+5ctqulV5kA3g78KD/jY
	gRRYCw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmew9q7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso11587155ad.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833761; x=1798438561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=YB02EmQpPuHSndhjMMm6SUwBJJYd/UTt1gRscARCDVh6yqpL29URvxYgA93kNs3qQ5
         ltLkHnIuSdWbxlP2tIEJTVb+gBziDXAGVyeBe6KpqkMjio1rn2ppn4aArY8W6ih6x2eF
         ePt38uV2M5A43BoBgPYAwNu6fZZ4QJTHrXIj3E8If/ExAvwqEnFHjr4AROrtmthPVWkf
         lSt+X2VALzvGFJFsGJz8/klyvtUdk8fiEgh2xG6Wv1kWbfH9SC2fQUiCY0MhASANaIbw
         ZjjXMpEfl43m/H1vQtREw8QXE3o+n3rUSH47YZVlQt8tBWbF7xB+FfmcIlRazrc78h87
         BmGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833761; x=1798438561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=uiuOw6pFMIWeEU+De529uhdFFrsJuJuLUCJhYiXH8xfOLQVMrngT5t1JznbeE7XI2b
         Z3FXz7imqj+csowANluEjajfvWGH2l+i7PYil/sN6DdanJncD/OEoYw1cBBNftMZGkk6
         wyg4CczjS7bB5Jz3VVr3qK3XOS3+XMJexk0F+iZ64b702PnYhjYOXyViAioaOpNKQBKm
         40i+SrbkGgFfA79LNcxQARUS1yKpEVdL0l6F8g6Sk9ilAE0lJH5vjMoN958YtDFuTOW9
         v4KxL2zHafdCwgsnywBOptdLAVxbOByCir0EOlzHS9iVPMhI3goHDUIShpXcYL+WO6cM
         6Ynw==
X-Forwarded-Encrypted: i=1; AL+hErHRyIfmwb5aLyvPjfYJN2zyVPA1GdvHe9CmB1LntfxQvaPEsjwn5fp3E9TdsFNvoolFVJeDP5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhCkwPWiOWYnC4Wt6E3L+lrX0E8O63HTNyJkj2nRW5EPXFq+fF
	JIMgxUrMHeldWXHgKXnoJ2DlYYt+J9GcfObOeRy3r7dDKYB5hDxZjhWwNXRCaMf2l301Rq3DsV+
	SKWIIKvndPO6qDgfSiIF2m4XqP6WQC9Uv4GZ9/JHcaqXNDH+hWtJwFD4v0H8=
X-Gm-Gg: AZFdTZcNas0mEwjJRMVmng8WKtLoXr4o4jFJyd3O2NCLX6cAWXg3SdiGagGXiawp3uO
	3vi1vHf2K51QzqbrhaiUPz3bagv7VUaV4XJ7wMQurpe2xH6vXtAILaLf/UW3YXuew++4cZs9iky
	wBohGW5AqhCAUYCfMQdQz4099d2PgWCuvDqZgTO9pA7ItEAiRMW21wkPto1aNUrPaYqkw3ftQK6
	+vbFhMHN3gGZNCsXFaUhwgCK28LyWHqm9g7iV71OdvKiAPIfnnPdvq8nYOMGRJpHEDO9OU9OATs
	VwsaUcM1PKd2jVRH+gaLxlbj77KScVLZKkERd+kBLq3n+xR666b97KoCR3H18NEXf1FRvNwQCJF
	fWwSeabRuBGQv23opXCdixkRKTWgWEcWBd5AR8sMau69a7erRBrUodRXj6QM0Qf/XFfWbSkU5cd
	sIYbfoHiry
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54330195ad.21.1797833761551;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54329945ad.21.1797833761102;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:00 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:06 +0530
Subject: [PATCH v4 08/14] arm64: dts: qcom: qcs615: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-8-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-GUID: R3TzSyGSw6PuyM2mghPKzj7BkI-88Yh5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+IFqxGXaS120
 FcM+6lHPGLaa8YcppZRXQgtdXl9LbhHB938JaWEEGw/t+Xx21QLKv25zRLZ4MqLNn/H7wlflCcE
 pVOGGZWOcksSZHhUB6frECbGRuqMvVbKtcQP4eNLQrFj/jYdSeFsNRuk04BhnFlg8n5naV1SpZw
 ojv6V4Qbx9dR4MrGDQKgPpAuBEzAVEfcyT+SOOIy9OA2mAFsPhqgxEGba0Ll9GkjMTm65U0oJ63
 5GQSaiM5dJcy3V/vNGhxbZW0QZyA7vaItXtngdPCVauelQM7NW+8yqkq2ulQ1uGRjlfv4lK91b2
 93M5W6XagR5Yc+azKN3WhsHUePnAH6NZSYtqYqm43kHTeLGSbG1pM+BN2OUosU0olhSQEq34KKl
 GyeuvS323YCoyt4ZKwI9suWKxVWswwkYAo8JhsCq4d8HJV3AzV2kY3Vz2m2Vhm7WMKNbvskNcmY
 tKltSDF0UvRzItem38A==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b28c422 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: R3TzSyGSw6PuyM2mghPKzj7BkI-88Yh5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX48S+BlZ/jeWR
 TramhvheWftBo1IqgurUX0miqDdgSREuBDr7M9C3PEfBH3tmRXU4Sb4OrCxB6gcb8F1YfHrWCR1
 HrX1ADW4qAUoh4ifmW+crk1lmuGebmU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS615.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio29.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892e7aa65296850816dc9ebaddbe3af..a6f195509ac2e27a4862e49e82cd9a0fda67d153 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1626,6 +1626,13 @@ cam_mclk3_default: cam-mclk3-default-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio29";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci_i2c0_default: cci-i2c0-default-state {
 				/* SDA, SCL */
 				pins = "gpio32", "gpio33";
@@ -4031,6 +4038,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs615-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88df000 {
 			compatible = "qcom,qcs615-qspi",
 				     "qcom,qspi-v1";

-- 
2.34.1

