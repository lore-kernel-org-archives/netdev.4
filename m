Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423987;
	b=X3x8HYs42NL2Y1gfcft3URsMgYZbTTsIZH2OMkFpyxLdBWGtlBq2dVsd5iu95i9mONIy
	 C+iG35eIJr+mevHVpZ78awTGrqQjtf24xjS1BSVFsm45x0yuc5cYKrLeqLWTvzlqqAqOf
	 XXwy5SXbHagg7xd+l0ynUlBJBkZDaGomtZ641u8GSK+s+fOnLpUQGWJXnXT6pLb3uEYTz
	 qi8nTMlKiKqArdI4/cChtP7h3TrYSr8am377L5pzHBc6TsL0xWc+QxTcX0nnSyJoI90vh
	 t1SFZzyTTLa0iFMEa2rtYzdlnuC0Qp2uc8ltTgVj89pfyvCo4JHXwsuB7HEiRc5WkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
	b=Ki3J+S+VxKGfwtDGFjBsB+3lYUSPTIHmngrr1BiGG1oxwpcgzPhQ54/SSItmUDoM8A6z
	 lhDSu9+zwcp7D1iLGHhL+e7rmMwfTV9WpG5+Qqofm0BHqFIxQ1ayf5MAUm6ZnaCi1kFLh
	 7724iiYtR8B2XsFGwatNLHUYb5JY49RxP2gTodRl85fCv40NrSfrvMZ5tAuRV99txI4aE
	 4OJWWWnpjO4emgk7NV22oZrmiAk3qORgYmbXfQIqLganSswkqSbE5GErBFUXRy8IXXoke
	 DsKXqaUv//aZOuZFSZR6A9ImDjFyzAHz3xksZZ2OcfwD4gaCHXGg1iusogA1Mo0cENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="plbaW41/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcpwJPFN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453A3606A339
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453A3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=plbaW41/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcpwJPFN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6o42935476
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=; b=plbaW41/x3UO6KUL
	yrtzWP8TYBNXWhLXhtBy3to7wZDnfwwFKMiDFgVK0S7zOulXwyQUpIJC427jWLC+
	pylL6qZYnNBk0jzF4bxlDr8WbeOwa440vb0XV975CtWyC4UcP6hDhLcgutPMUeK7
	SSc9KR4QVkfTyiROcJmaw0sZ9SEc4SwFSxyLP+Q5zM/tRwNDS1lCGqiVaWwtS4+I
	SQSM1h8ierVxDkO0jIwcIhYt8U3YOZOn1NBlRZLeYNfE2sp5d2a3s2jrBRaBLc4t
	bGHqNmfaddsy1rdabHONYzRjQyaknfCfHUdmxdYAW/RJkiuKX002wRRpr0HaF58X
	tZURKA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46guew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:26 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so1259572a12.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423985; x=1798028785; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
        b=BcpwJPFNNkx9iDIp9X5G9AKiBR42bW6w8g3ET/QYmPVcfMDWshFUE0KoQaTDqpT+fj
         0WYIwm65L5150bRWqREELX0STgVxFNhevc/hU2N7wd18zPwEmDw/HgMzMswv1lPAquKB
         fLZsjXTzGQj2wL/1OjNZkUQgCc3nYO03cUjk/MqBFx8XVmEbB1duXQvo8drIWKXJk0yV
         oFziWWoE+7D4Dwoq0F5SxMs48r4DLF3of3sx2WsU2XZRMbwTDmJy2dwTFr5ZOlqd+EtN
         kCEIApkvCX0BJZAlumUCMofWil2rzLpSqHl/C7cWm0iMQoKOc7FySH40kG2dcyq9n3d5
         afJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423985; x=1798028785;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
        b=BK+Sz/A9f4Lq+6TojiMpzJ0WCn2tDAo7ZRZ0ng/4BCNMS2WOMF/0eRi4xD+WAOY8br
         sf5Go4jakHSsqaADAq8C2zK17+1PcvNjc604p8curD3DdiepD73CzyJ/nk3/MetBoMQn
         aBDUcotQrBOcAm55YsMm3zfO0/XPy8EQ8DNHsf4S82d+IXdIzy6Sxii5sXSqW3wgyrJL
         FYlNp/TRLqpXcEodRlmKOl4JFEYfAUqeIIsDH5HGQ1GLx4NvMr50jt3bSTCo7g2k1glL
         hgnZzWVBcXDPVBGhf4zcH6PBYonXTTkuFw3Zjkz6ClCCDbQ7xGOGz4xiXyIC5kEfvWMg
         KZmQ==
X-Forwarded-Encrypted: i=1; AL+hErHf70htBPQCmYqFCQppNOUoPdbIMJ5wlfJkF8S5/0x2k2dAYGmaBK0yo9W04Yd3d3ceKZsu5ao=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWsnEpN3y7eC/fQCBah9Up3S1OY0UjjXGS4o2/ugp/02cWCLCl
	zu5uMAg2GEsoHrSsk0GEkt4chZgsodVQUo/iaWjDHiLcx64IpAai/MPhBS1qFaHExE6qP3tLGGa
	b+XZHehjqCHhAJA+AG+/aJkWIXlYdLECfm1jea6oBj9yeS4rFE+22d+IRiVY=
X-Gm-Gg: AZFdTZciM8rMoxn0CUVdvu3V/abqBwVUWYvZDIrLb+qX/3+hBl7h2ErbW+/lLgrwhxc
	aXPxrmgV1etFAK58HshtE+ttM4xy3UC7gIyg0SEZKF+2Dw7+BgMOkY/5WldShh52wm18NPvMsIk
	TKDK+Xq7dRGD7YqCctLVJQ13/tnuj5NOxjY8zwz5c0/VoZGvm6pc39gOHyhDWxMp4bLjNqqhMkL
	mn480907hNIHTIVr8Mcuue9nkGfL6t869Xh1AwuSK9XgrYbONnFI4lnydl3ju1i0NojDeqs/NOO
	S/mjB3xywovmtvXq/+v6XvOpibdRIEjqlwr4nCSoTscChiPdzsaaAo0vgNc3JpH+T8qwhDaBUAe
	YbUU9UYcYxtYla2OEyyDjoh0B0DKCowDn+jJuJC47Ptt5VJfWPswwsR0a2Dooldy/bMnYPZazem
	s7ghPg2A6JdZhSHMQ=
X-Received: by 2002:a17:90b:4fc4:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b9460633c9mr2239864a91.56.1797423984923;
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
X-Received: by 2002:a17:90b:4fc4:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b9460633c9mr2239841a91.56.1797423984420;
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:41 +0530
Subject: [PATCH v3 06/10] arm64: dts: qcom: lemans: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-6-28cc093b4321@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b228372 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=cV2z5tzyjUHL2YBgtoMA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: gdg3RlQWdfzu-br7P5KKszOUkyehuBmV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX4vWq1ZoHCcHU
 IzkZx3BBzGYZexe4pHybvEVVg/pWjJ7t7txf5qLGShWKHxU+sYUBlmfnHcoaa4zvFcwkf0TplmP
 ork6KnnEd17EsKigrJltqTmnmbkRTGg=
X-Proofpoint-ORIG-GUID: gdg3RlQWdfzu-br7P5KKszOUkyehuBmV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/6kiScXrxpz0
 kxMEivK9BISSwAzzLmY5slfO39Mh2w+bs1FdoPd3R/4gOQ9RaMbvJYvm4nhRUZp3GRkPBDwPwEK
 ppsJs7yq8WTzUF8PVsMXYak/ywA2no/QgCFPDPf9lb3cd6vTOvCkxRhyWjtD9vLCxBH7504aKXY
 /zfVeZVfWcA3x1NxGSr7qTeS28HSs6zZNwXBMo0hgB09Sc/xRIKR5TSSQrDbXG4U0qzISL5zl4n
 32o8gljcMDZCMujivk4zKzRmyxCcseIBYofvA52eLsBf4m1MnY28+C/XFIRRXyv86IbzCwNWn0N
 BJy8xr6pb+ywA5NwXd+jSbEYpV4yYzAR3DLoGgvt8D8Fea2OOIxfHINdzIqXGiEjzQWFRUcGEs+
 L0E8IJ+LBrR3ng04bPU5JmVbfFwHG2cuLJOPgw25R0NpJBjFktcTeCRMXOgc4YdW6OcoUAsHAeq
 uyjhcd07fCQLNWkjgYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Lemans
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 9 +++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..073b755e9f3e 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -3310,6 +3310,15 @@ data-pins {
 	};
 };
 
+&tscss {
+	clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+		 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+		 <&gcc GCC_TSCSS_ETU_CLK>;
+	clock-names = "ahb", "cntr", "etu";
+	assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+	assigned-clock-rates = <15625000>;
+};
+
 &uart0 {
 	clocks = <&gcc GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..25a2098919b1 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1732,6 +1732,15 @@ pcie1_ep: pcie-ep@1c10000 {
 			status = "disabled";
 		};
 
+		tscss: ptp@1c80000 {
+			compatible = "qcom,sa8775p-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01c90000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+
+			status = "disabled";
+		};
+
 		ufs_mem_hc: ufshc@1d84000 {
 			compatible = "qcom,sa8775p-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x0 0x01d84000 0x0 0x3000>;

-- 
2.34.1

