Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329800;
	b=13XfmX2pwekT/bPoAIo2/6pcOZWQUWq+LV+Eajaf4BphifdZpKzIH78pWgatEs6Ukdpg
	 boR4XZBkO9Y0ZJVfRPcv07ErNQ8x+9BogMzh33APyfXNmoWGuqBysK4D465UtEGqlszD2
	 88ECHd7zDibgEo3NNrPhEfuc3aDhZlZRxYKg40K0VS4KOUTUH474OOgBX3FF2gvy0hjW6
	 gljnZH+/74SeJW2Gr6qJizfefWKIGTE8Br35WBV8AgoJqJi8XnOC3OK0NbLPBrwzOh5XK
	 mkhPAq4pLigscUJcv80Ar+owEGE2uTC4lOrVQEWd/O8QXIiuNYjHW1O4k7QQJO+/8WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OmqgHDJXlFI/Kpm9V0jQzS+0FjindM4wdQJFUIlc8Qw=;
	b=IU5kufCZUfheod1d05uEwLkeCI5pCd4c5+Aba2B9Yg755C7xBOX9nn0J6oFOD1W2Idfl
	 U6taBuPmnanQTbELYwbte5SpZljdhESwpNRnvPmIDKEevP5bLJirck12GW3bZZep6/L+a
	 HaUkE2uwnRTUd+b2Ekx2unNBCOQn8qgz7af1eSsYym75Gi+KbpDZ7FVz1KFmvQgp70KcH
	 MhmYEvZpK5TPWbaqUaDZV9214FtzOEEVo0+OwSQXNlxorWCYUaVyg5MNvIVgyj3WRWxBF
	 oMdyeByh+qxuPqPBWUhdN+XYLp1GNR46zJwwiX/5FMIB6fG5+bxrLS23eMbfp7pX0/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mz3mdD6N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S6EqRgn5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E7A606A33C
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E7A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mz3mdD6N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S6EqRgn5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cmUD3917501
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OmqgHDJXlFI/Kpm9V0jQzS+0FjindM4wdQJFUIlc8Qw=; b=mz3mdD6NsCKS08UD
	OiEIyG95TRo+8iscoPREX3vNySl83BH/+HcPDkfCYrD/G48R0sWsIayj5HSUZwdV
	pPBO6qanvgWBhhlk1PY0PRLJtsnogsR4IvLQbmUanBydAvNH+husBmKkPtCyTMyP
	hW5brT1ZTA56dLvUwi/r4Z+BYgimjJCtABhh787WTBfZQWOwNH5szSRFT/kHMKsC
	Vez8VTP+hyiXduF8eW+m9fKDVAAsGdXisBE+00+eCnF/QRr0h+esUaAfwa1vno/y
	oZmHZZyzttjLTrqPBT+w9pSAfCLJWdSN5VmH2GpjPF7q17/xTEd2VCXzsbakqfkE
	CD1xww==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrr8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:38 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a489564e1so178988eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329797; x=1797934597; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmqgHDJXlFI/Kpm9V0jQzS+0FjindM4wdQJFUIlc8Qw=;
        b=S6EqRgn5H67tcmjzVKEXGBy1kw/9uPbtCPZ2HjgQt02nbHMhMsy4q5JAnh3JwXPyDy
         7CXDhzgCex4BMDEo5wIisnQ4GQiySktqRkv0EWbG8KFFoZD3AZFfmNF32t4m5JYEIIm3
         YPavdq0+xzwMVsFrJwedc0fJ3YiZ4W83LKB5it16EUDnskn9g07pIqDlLNcu8NNrqP/u
         kcc8oeXDCJCAchKQYZZ19dsJLx75bSn75ILZ3tVFQgna2QFhrL1Ss39vKWRhDV182q6n
         uyAKpmXIQAmmVYYxzBHIdXmRpOIsRu7SmslkQYHLmSDpaUDYCS39gB2mbZ9E/oMjEb6h
         8zhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329797; x=1797934597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmqgHDJXlFI/Kpm9V0jQzS+0FjindM4wdQJFUIlc8Qw=;
        b=ZVlV/L/J96erug4lygwgUDMzhO7t/pIPc9q3c4VbgpgsYdJHlrd4fPbv0/5xXogJ9p
         h5U0aF/6mlXe71KC40pwilheAUJ+1nhvYh2ERbksVWFlWBt7c3KSteXMZb2GJWi5Ef6v
         Fk2PqhZh6ydobKPxlFn5fV4jRRGDYZAcxLc+Z8Q1MBHjRVnnmtPxZ6DKEd/+xit/mG4S
         PXwhGad/nBeRPTpXMoiqJJg31K4rplNwD1VECSGkGD1/lcdqDf+AW5SHzQkwu4l5Tmjs
         pIMERsT30fmxbUrDc/BsNS/kn+/cXGwvNsdaEXzgZ3TYpF8kXgzXkphWx5wTFj1eytpf
         u0gA==
X-Forwarded-Encrypted: i=1; AL+hErHmmZFizxuvKlvnX1Z/vGX0M9jc9trxTGQVy8AnkcIOfUYBz3dQFYYXv3UTA+o8Lk7H2U6BfnE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q+CBZC+isUK8rMrvPNjk7rLKL907oxZ2UlMpTn6UbHzX08D+8
	Uw13SFLp01Tc8CCCrpENWa5DCIkE4PMknpAzgyfoqkXG5QnMdOzPvsXJZ3HknsPAB9f73OsHNuS
	0mYBHhRKvrWdrxpn8B1rnu023MpLesKuPZ5bdmFM4xKMU3V0qZ13oqmP05Aw=
X-Gm-Gg: AZFdTZeo2gJqXRuUsDdx2BcbajofA7JlhJhv2NNhQFamrsLC5KA5nhKhs7+smU4Aqtz
	Jtc/ekVJQeLyVzNEk/lPz06HL89k8ULdG0pXe8x1hKMJYhoaBw78VsGqRxWRn+4pg4JQwwy7qAz
	Mhk79bJQu9fsR/7F7KxgOZB3uifrTJUx01Tcvkz9HqaqPSO8tHpEZIq8yN9P5fnYh5fLlFFcT9V
	ep0dxy1XXox45Aps3Dq9jxb/dr+/sX4esfUqmPbWKe+RJMGqWvzBvNrsT2WuWiaOxqTJ0TANmOw
	Q/l8//OCSvQrxEkBdwCBP8uNj4Qc3TGwKdKeqJtt8stAmLdHO2hjguTt+5yUFuKGt7zA23YY17q
	bBh1QnKfDsDuBCfwxp3ELx+qPmQfUZSGTd6HMUpltZKz4ne6xa0mSGBgdCnqZapJE/7hPM06d0/
	y+7JlDH5nUxSrLgWwI
X-Received: by 2002:a05:7022:b14a:10b0:143:5cb4:30 with SMTP id a92af1059eb24-1b6250e5d60mr7097627c88.3.1797329797043;
        Tue, 15 Dec 2026 02:16:37 -0800 (PST)
X-Received: by 2002:a05:7022:b14a:10b0:143:5cb4:30 with SMTP id a92af1059eb24-1b6250e5d60mr7097577c88.3.1797329796377;
        Tue, 15 Dec 2026 02:16:36 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3168854c88.2.2026.12.15.02.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:16:36 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 02:15:09 -0800
Subject: [PATCH net-next v2 2/2] net: mdio: Add AHB MDIO driver for IPQ5210
 SoC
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
Message-Id: <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329793; l=10617;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=8giwrH0hssOb9/xnjnmUeed0y8wb2mVtTf3SBzIFH5w=;
 b=xtDnKbJYPNvwv8BpXuFvYQJ4+WbqNBilfHNsDvZTUTGjzfS//BntZbH43z/Ui0jsnvWBYFd6w
 hYo5a6LsHoDBGgYbi3Ic7cA7pnBb5cFQ9Z1Irpx865NMssAB3YOKIvW
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-GUID: sWBXSqZgNA_8sDNeTLfK--NEK7ix3KIg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX8KcCw2+qLijY
 PGXjQG3TKxM3Iyko9jWhkznl114LOJETX786XJUOe247/cYWSCVwDavqGzhqmt/wIHR2ib5gexf
 25kBOaFvSBqAA1LyEoLxOCQxFKdzqiI=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211386 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=E_i8urX0Uzc44ErhwwQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX5O838eznhXcf
 viDOdPdV5vl10r7jyHJSBrokfam0mAk72S1X2gcf+Wuai6V7Brmy0eK7TmRWJzauLJzXPUkz2bL
 aXWNzxM2pjUOyItddpXLF1MvB9bPnt8gSC7JhlKIQijHJpQyYkkxw6rsOzS9E/c/wyXaw6nd9Lc
 6fcnlEeKZ59yWIhPTqeCK/+Jpgk8HZjTa3cNcz3q6ijhJqpUl40YKWbUexD/uzAC/odEfM2SahA
 gOIBiuSsDg6UIiVjlZghKW9LkT11vprhQRuauBM9GRbKFTTPAgpPCIkvM3IrGrULwKNQaasDZui
 Ffa/mm2oDbMIbEC5/niooHffHWFECybSqayZaRKxgVp5BKdEhVpI9LYL9g/bX1W2tNLrZMCks5C
 lnS6QldzTlQO33qr1wuyKQAPnlJkxj2WxWQx6Ts0S9R/80VkzwobVee8WxGChqN+LBAnhXhOWue
 T+pmzGCdjOKEb2WsOsA==
X-Proofpoint-ORIG-GUID: sWBXSqZgNA_8sDNeTLfK--NEK7ix3KIg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

The IPQ5210 SoC integrates an Ethernet PHY whose registers are mapped
into an AHB register window rather than being accessed over a real
MDC/MDIO bus. Each 16-bit register occupies one 32-bit word, and the
window offset is composed of:

  bit[20:18]: MMD index (0: MMD1, 1: MMD3, 2: MMD7, 3: MMD31,
              4: debug port, 5: analog debug port)
  bit[17:2]:  register address
  bit[1:0]:   reserved

Add an MDIO bus driver that translates Clause 45 accesses into offsets
within this window. The PHY address is not part of the window offset,
so the bus serves a single Clause 45 PHY at address 0. Probe fails if
DT does not describe exactly one PHY at address 0 or if the register
window is not 2MB, and accesses to any other address return -ENODEV.
Only the standard MMDs 1, 3, 7 and 31 are exposed. Reads of other MMDs
return 0xffff so that they appear absent to the Clause 45 PHY ID scan,
and writes to them return -EOPNOTSUPP.

The controller uses the AHB clock and the AHB reset for register
access, plus the system clock and the system reset. The register
window cannot be accessed until the system clock is enabled and the
system reset is deasserted. Registering the bus reads the PHY ID
registers, so the driver enables the AHB clock and deasserts the AHB
reset, then enables the system clock, pulses the system reset and
waits for the logic to become ready before registering the bus. The
system reset is asserted again when the device is removed.

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
 MAINTAINERS                         |   7 ++
 drivers/net/mdio/Kconfig            |  10 ++
 drivers/net/mdio/Makefile           |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c | 231 ++++++++++++++++++++++++++++++++++++
 4 files changed, 249 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..afa46c299084 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23178,6 +23178,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/regulator/vqmmc-ipq4019-regulator.yaml
 F:	drivers/regulator/vqmmc-ipq4019-regulator.c
 
+QUALCOMM IPQ5210 AHB MDIO DRIVER
+M:	Luo Jie <jie.luo@oss.qualcomm.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
+F:	drivers/net/mdio/mdio-ipq5210-ahb.c
+
 QUALCOMM IRIS VIDEO ACCELERATOR DRIVER
 M:	Vikash Garodia <vikash.garodia@oss.qualcomm.com>
 M:	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
diff --git a/drivers/net/mdio/Kconfig b/drivers/net/mdio/Kconfig
index 6f272fae4bb5..e4c3142e5314 100644
--- a/drivers/net/mdio/Kconfig
+++ b/drivers/net/mdio/Kconfig
@@ -156,6 +156,16 @@ config MDIO_IPQ4019
 	  This driver supports the MDIO interface found in Qualcomm
 	  IPQ40xx, IPQ60xx, IPQ807x and IPQ50xx series Soc-s.
 
+config MDIO_IPQ5210_AHB
+	tristate "Qualcomm IPQ5210 AHB MDIO support"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on HAS_IOMEM && OF_MDIO
+	help
+	  This driver supports the AHB mapped MDIO bus used to access the
+	  integrated Ethernet PHY on the Qualcomm IPQ5210 SoC. Clause 45
+	  accesses are translated into offsets within an AHB register
+	  window instead of being driven over a real MDC/MDIO bus.
+
 config MDIO_IPQ8064
 	tristate "Qualcomm IPQ8064 MDIO interface support"
 	depends on HAS_IOMEM && OF_MDIO
diff --git a/drivers/net/mdio/Makefile b/drivers/net/mdio/Makefile
index e02c66a02545..bd82ad320b30 100644
--- a/drivers/net/mdio/Makefile
+++ b/drivers/net/mdio/Makefile
@@ -14,6 +14,7 @@ obj-$(CONFIG_MDIO_CAVIUM)		+= mdio-cavium.o
 obj-$(CONFIG_MDIO_GPIO)			+= mdio-gpio.o
 obj-$(CONFIG_MDIO_I2C)			+= mdio-i2c.o
 obj-$(CONFIG_MDIO_IPQ4019)		+= mdio-ipq4019.o
+obj-$(CONFIG_MDIO_IPQ5210_AHB)		+= mdio-ipq5210-ahb.o
 obj-$(CONFIG_MDIO_IPQ8064)		+= mdio-ipq8064.o
 obj-$(CONFIG_MDIO_MOXART)		+= mdio-moxart.o
 obj-$(CONFIG_MDIO_MSCC_MIIM)		+= mdio-mscc-miim.o
diff --git a/drivers/net/mdio/mdio-ipq5210-ahb.c b/drivers/net/mdio/mdio-ipq5210-ahb.c
new file mode 100644
index 000000000000..340c0081e35b
--- /dev/null
+++ b/drivers/net/mdio/mdio-ipq5210-ahb.c
@@ -0,0 +1,231 @@
+// SPDX-License-Identifier: GPL-2.0-only OR BSD-3-Clause
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/mdio.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_mdio.h>
+#include <linux/phy.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/sizes.h>
+
+/* The registers of the integrated EPHY are mapped into the AHB register
+ * window, with one 16-bit register per 32-bit word. The offset of a
+ * register in the window is composed as follows:
+ *
+ *   bit[20:18]: MMD index (0: MMD1, 1: MMD3, 2: MMD7, 3: MMD31,
+ *               4: debug port, 5: analog debug port)
+ *   bit[17:2]:  EPHY register address
+ *   bit[1:0]:   reserved, offsets are 32-bit aligned
+ *
+ * Only the standard MMDs are exposed; the debug ports are not.
+ *
+ * The PHY address is not part of the offset. The bus serves a single
+ * Clause 45 PHY, which must be at address 0.
+ */
+#define IPQ5210_AHB_MDIO_SIZE		SZ_2M
+#define IPQ5210_AHB_MDIO_PHY_ADDR	0
+
+#define IPQ5210_AHB_MMD_MASK		GENMASK(20, 18)
+#define IPQ5210_AHB_REG_MASK		GENMASK(17, 2)
+
+/* MMD index values */
+#define IPQ5210_AHB_MMD1		0	/* PMA/PMD */
+#define IPQ5210_AHB_MMD3		1	/* PCS */
+#define IPQ5210_AHB_MMD7		2	/* AN */
+#define IPQ5210_AHB_MMD31		3	/* Vendor specific 2 */
+
+struct ipq5210_ahb_mdio {
+	void __iomem *base;
+};
+
+static int ipq5210_ahb_mdio_offset(int mmd, int reg)
+{
+	u32 index;
+
+	switch (mmd) {
+	case MDIO_MMD_PMAPMD:
+		index = IPQ5210_AHB_MMD1;
+		break;
+	case MDIO_MMD_PCS:
+		index = IPQ5210_AHB_MMD3;
+		break;
+	case MDIO_MMD_AN:
+		index = IPQ5210_AHB_MMD7;
+		break;
+	case MDIO_MMD_VEND2:
+		index = IPQ5210_AHB_MMD31;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	return FIELD_PREP(IPQ5210_AHB_MMD_MASK, index) |
+	       FIELD_PREP(IPQ5210_AHB_REG_MASK, reg & 0xffff);
+}
+
+static int ipq5210_ahb_mdio_read_c45(struct mii_bus *bus, int addr, int mmd,
+				     int reg)
+{
+	struct ipq5210_ahb_mdio *priv = bus->priv;
+	int offset;
+
+	if (addr != IPQ5210_AHB_MDIO_PHY_ADDR)
+		return -ENODEV;
+
+	/* Unmapped MMDs read as all ones so that they appear absent,
+	 * which lets the Clause 45 PHY ID scan move on.
+	 */
+	offset = ipq5210_ahb_mdio_offset(mmd, reg);
+	if (offset < 0)
+		return 0xffff;
+
+	return readl(priv->base + offset) & 0xffff;
+}
+
+static int ipq5210_ahb_mdio_write_c45(struct mii_bus *bus, int addr, int mmd,
+				      int reg, u16 val)
+{
+	struct ipq5210_ahb_mdio *priv = bus->priv;
+	int offset;
+
+	if (addr != IPQ5210_AHB_MDIO_PHY_ADDR)
+		return -ENODEV;
+
+	offset = ipq5210_ahb_mdio_offset(mmd, reg);
+	if (offset < 0)
+		return offset;
+
+	writel(val, priv->base + offset);
+
+	return 0;
+}
+
+static int ipq5210_ahb_mdio_check_phy(struct device *dev)
+{
+	unsigned int count = 0;
+	int addr = -ENODEV;
+
+	for_each_available_child_of_node_scoped(dev->of_node, child) {
+		addr = of_mdio_parse_addr(dev, child);
+		if (addr < 0)
+			return addr;
+		count++;
+	}
+
+	if (!count)
+		return dev_err_probe(dev, -ENODEV, "no PHY node found\n");
+
+	if (count > 1)
+		return dev_err_probe(dev, -EINVAL,
+				     "only one PHY node is supported\n");
+
+	if (addr != IPQ5210_AHB_MDIO_PHY_ADDR)
+		return dev_err_probe(dev, -EINVAL,
+				     "unsupported PHY address %d, only %d is supported\n",
+				     addr, IPQ5210_AHB_MDIO_PHY_ADDR);
+
+	return 0;
+}
+
+static void ipq5210_ahb_mdio_assert_reset(void *data)
+{
+	reset_control_assert(data);
+}
+
+static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct ipq5210_ahb_mdio *priv;
+	struct reset_control *rst;
+	struct resource *res;
+	struct mii_bus *bus;
+	struct clk *clk;
+	int ret;
+
+	bus = devm_mdiobus_alloc_size(dev, sizeof(*priv));
+	if (!bus)
+		return -ENOMEM;
+
+	priv = bus->priv;
+
+	priv->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	if (resource_size(res) != IPQ5210_AHB_MDIO_SIZE)
+		return dev_err_probe(dev, -EINVAL,
+				     "unexpected register window %pR\n", res);
+
+	ret = ipq5210_ahb_mdio_check_phy(dev);
+	if (ret)
+		return ret;
+
+	clk = devm_clk_get_enabled(dev, "ahb");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to get AHB clock\n");
+
+	rst = devm_reset_control_get_exclusive_deasserted(dev, "ahb");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get AHB reset\n");
+
+	/* The register window is not accessible until the sys clock is
+	 * enabled and the sys reset is deasserted, so bring them up before
+	 * the bus is registered.
+	 */
+	clk = devm_clk_get_enabled(dev, "sys");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to get sys clock\n");
+
+	rst = devm_reset_control_get_exclusive(dev, "sys");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get sys reset\n");
+
+	ret = reset_control_reset(rst);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to reset sys\n");
+
+	ret = devm_add_action_or_reset(dev, ipq5210_ahb_mdio_assert_reset, rst);
+	if (ret)
+		return ret;
+
+	/* Wait for the logic to be ready after reset. */
+	usleep_range(1000, 1100);
+
+	bus->name = "ipq5210_ahb_mdio";
+	bus->read_c45 = ipq5210_ahb_mdio_read_c45;
+	bus->write_c45 = ipq5210_ahb_mdio_write_c45;
+	bus->parent = dev;
+	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));
+
+	return devm_of_mdiobus_register(dev, bus, dev->of_node);
+}
+
+static const struct of_device_id ipq5210_ahb_mdio_of_match[] = {
+	{ .compatible = "qcom,ipq5210-mdio-ahb" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ipq5210_ahb_mdio_of_match);
+
+static struct platform_driver ipq5210_ahb_mdio_driver = {
+	.probe = ipq5210_ahb_mdio_probe,
+	.driver = {
+		.name = "qcom-ipq5210-mdio-ahb",
+		.of_match_table = ipq5210_ahb_mdio_of_match,
+	},
+};
+module_platform_driver(ipq5210_ahb_mdio_driver);
+
+MODULE_DESCRIPTION("Qualcomm IPQ5210 AHB MDIO driver");
+MODULE_AUTHOR("Luo Jie <jie.luo@oss.qualcomm.com>");
+MODULE_LICENSE("Dual BSD/GPL");

-- 
2.43.0

