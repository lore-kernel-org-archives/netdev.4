Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833757;
	b=BYrf7tFj/iYka13EI0cv82PVL0T8LR5Dc5GMoXuZZY/AyOKdwkpasFSh5OSxinJ+BMtS
	 mX05z00AfZQ7X5kYmSk853FdG2J1mEhtjzXrAkozxgWqLdNJlp4CAOSspNGxxjTCFqi4G
	 ePDPYxlSaoDbxEaJNZf9pQLToizxZ86yD9AmifeP8/y+rMA8iF/PYbW97u+f+YqRMuXuV
	 ZM7EPjHxjtUuGKBNETDW2lYBI3VYFpSdJpyDPouGGZkbuhaM4STEWJR4ojAnMqbFxqiyx
	 myaf3pKfxZWw1rWBDo+RzLQMIlyYkgpXD01YohGq4NoDaANrlh6lpmRCMKT9D2QULQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
	b=MwN/Hyanpc/6egVtikhvspr5OJr5DjdiR5XbwhoYQIdCFbfctPzpkNv/bg4sG4LFN90v
	 J/auwAprNeNU0nZMezx1leQ70+Kw5eYY73ZID31jGkM6XvSRN7Nco73jPKCC/HdEF7jUL
	 iUq9PBzS0H1vU+u+hzsvtjsKR+IyYqUk4DlOmaN+6XxTgeT6oVUnim5QPJ6tzPmetc9pU
	 GuzwAM3oVLVvIEbQ4vUnoDEktz9xKeJbn67hbFu+7qOTEdA58XwF9hg6KpD+uORviJFiu
	 436/FWa7tRqewUa9nmztkA8bKDgLnosWwPAnbR6YnMqWwJ3bTmRJmDseqrANmu+NZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A69B606A337
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A69B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4akOO095637
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=; b=GqDM7BPZ6JnH7/UW
	MJ7BGZT3CAhskJjP8EIOv28bM/p17pi7ml8jWzq9+1YY4KxnnA4xdk87Cp6gyhpy
	PceeE5BIRbjGySt6mi4v+LB1OXRFF/JmCDZxAdmbSqdr2GQQBsmU0aS20beV2OeH
	PjE0wX+itfOxT1MWxa7TLbem7zRj2GNbIFaflYxyc+RWDDRk8c+FmxbFzfEoZ9x5
	rSIwTp8LMFaphs4WacmprKPBDyDqAd+EY2y52rrCCq9Mt4GUOSL6ztx97H200iLh
	72esRrxvH6zFkJuSOFFU0zi5KeMuQEjIf+xPVpnDIFNESn0/voJrhxdPVIBc5xTf
	WhptYg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfctf9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:55 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so26862545ad.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833755; x=1798438555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=CEioJrMmlBjX09HAO69WrvVxgIFTIhd1CEGjxBkNPzfnYAxmk05Y8UgTiEzDF2K1bP
         4NK06jySm2tPxXhXYmsymIt/x1F0fwErmvt3S5nys7OLy4TzU8vQWZuGHK+VnTv53hw8
         VrgwHkqvH4LV4htf60pnTDRMD4cn8jyvMS8QSF3kEGpbmda6RLYakCb7UF61yTJ+uy6K
         ErcBRq/Q6GBbxV1Bfs0e0+WPKHU46aGoISplEXIuDACUdvHfQuVth/30fDaIUpSFxfoV
         ivPKRXdHdt9h29gVGujZZty7pzbeHGnCqdMGRTZXVhpRRPTWFAQXVK6fA+ZMi4jVYgzt
         9CRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833755; x=1798438555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=wIaMfQ4R4NexO0pJDJtULOp4jquHvRJZ+WaJfaXsy3WCjmC2iBFfqsVTrD/rc2BI4V
         qF0wsIidx0odWjY8miGmvVO9YUzzy59Lwwq8hYEIZAVJK4dgbNOv1l5WoGqDOtSvOOM8
         EMZ7GmBDVw343Rqp5ULHQoUnLSbQGNr/yaSMSa6MmmpTR19Dvrft7zbGQgeZgVN3+OGF
         54qQR9yULagUA/IiqMeH62pon9nCPtkFyhEv593wmm4eJHBkvbFHc3rDQ27Ov11Zul79
         CUkrB3c2mexGrKIveuQP32CzvwazLswoUOOutoinDMlzZuTG0nYLBuSMo6OJU41B+F2l
         peLw==
X-Forwarded-Encrypted: i=1; AL+hErHNgWaPZH+rw6ES64qyWwyPSF0cu5pXYUp3owrsb0sRykGSkI5yQbhQ8Bd91aNYLMxsrodpthQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uElRvoowMJ9ADHuI9cG06h0fzg9MZC4UVucHrly9yGH3FNKknay
	V3aXFa3S5ywi2bUoUzAQTwZy2jbk+M7ba4mhPYlKgYjNLeXWne1PBXNqiy+GTkEEG6pid9M81b+
	SSqCkNH/PjIErNgTAadSgdtfMLqgY38htD5VUNKMXgC7Pv5fggSSdgCeCCwQ=
X-Gm-Gg: AZFdTZc88AxIKZOzQ9hYqNhRzesXSlEWVeOX7+Gfe0uE7xQ1sAXdZcEGH72f4V9Mv0C
	EmNAmnh2MY/vTnpxXpt9w2hLnWLPaR6qhZAWSF863BO42d+HULUaJTpNgv85pz9FVz7hcTxVVle
	D8L2w96pFzdXwcVNhoomypenKElyNUrlwBeA7d93Zieo94ZMx0LOF2XrCfrXbtg6/xeq8q/e4I/
	z1hyIOy/+SbRr+N/FGxD+fsULwBu9SPyBpxcfep9AsA7n97kKPBqPsH6XFx50bLirJNse0kZSLr
	JSP9hX4XFRMcylqxPv7PWYg6pVc0uG/Kb7mbq7SSQPGhpGVldIp8TzVTb0TknmzmqBpaWXHKmpl
	Zve5moJCy7MW/ZBJFlY5REnAE+RC63vyl+2dsvXjFkqxjPCycmvrV02AoI/kcxFGu95mnURD5Md
	Oycsl+QoaU
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566285ad.34.1797833755065;
        Sun, 20 Dec 2026 22:15:55 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566095ad.34.1797833754664;
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:05 +0530
Subject: [PATCH v4 07/14] arm64: dts: qcom: sc7280: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-7-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: OyKhO_TJMKFFCrSeBhMimOxZyuHsbRAA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXxw9T7M669IPo
 RDY++f27B5ph6Roq2FyW5+cjT83A0jz0XyZ8Jd7EuU1Yu2IvK9LpsBidmLEXqbFR58TA6nZqVtE
 MzulR0dfCexTJz3RealRFKLatZPycPM=
X-Proofpoint-GUID: OyKhO_TJMKFFCrSeBhMimOxZyuHsbRAA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX0AsBpZKdgUuG
 hp2pzE2j7CvPk5wisujeIBS+16PHjjTumEI5KPEwsWrkCnJuAhMVcKOMk+w30zOBYe0qnf2yuAx
 D/5zfewKuSsOZ74oy6OXftGXF5WOLxQ36MKll768GKP7Ti5uWS0ulmgcVPW94CakBYw6PRzLpgk
 X1INCf2MXqWjkmFf0leYPI2+nXTVP/GkzFJWightTsybRVX+6tBFGaYlMO2LvV3d82btQmSR7Y0
 EliYRBqu9CTke/QYu8NVCwGZVn76iXiLRGjXT2cWurjIAyf5DT3C4Az7PG83KxkqKJKtt2R71qu
 FrV1SHu3iaBr4V9Ftn+HGg7SKC7kBH25psZBzTLHdgCUyYoTD2Q3mjFJVGMzr0kC55BDi2aR/MZ
 pNdae0VZQei9MwdKITeDcy/Pa/Bv7X1dqoe6uZo3Dnkqfpr28YO90XIThgL5gkzU6kPKaPreskD
 locE2npxxamxJJpA1mw==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28c41b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=55rzOMT110cgr2862UkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SC7280.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio60.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e8e036f5a57b25deb9555d6a3be32..dfb838a0239f296a73ece2503811a09470229110 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4459,6 +4459,20 @@ usb2_role_switch: endpoint {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88dc000 {
 			compatible = "qcom,sc7280-qspi", "qcom,qspi-v1";
 			reg = <0 0x088dc000 0 0x1000>;
@@ -6689,6 +6703,13 @@ mi2s0_ws: mi2s0-ws-state {
 				function = "mi2s0_ws";
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio60";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			mi2s1_sclk: mi2s1-sclk-state {
 				pins = "gpio106";
 				function = "mi2s1_sck";

-- 
2.34.1

