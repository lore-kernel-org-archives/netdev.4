Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998294;
	b=zL1ZvE363dbHBOtpd0PgXEjwjCo8Gko8SpveG4PogrzPmornxlkPPvHKTsQ8EfeBY/XB
	 foLxKDaqRHSMAl/ZM/Z5syxG2Kd4ci7Vg5huAHawIVB8e1AWZ6G+lb4N68VH5R0OCdXad
	 V+jGOca2poL15GsmSE+oBw848qLtJodOARs8zx5U3SYdtUpjgx2nIxe9q/TAQXckEi7rA
	 A1+BeDh9kx/ppEWR7Wgc5qIKnX2FR/jsx+UoQ8V+iKDUZ+41djU/gP78K9GBQ4i6W7Vyu
	 nkg9BnT3p2imDAEm9zRoLu73uL1Wxkr7EoUxjDXBpDCJMhHuEppIKOiFpQ+l2FS3vxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
	b=vEDBf4LLq1VJ6fhigEL55pv/I3nx77cG0O4u8sDsVZ0/bLRaqXZUsSE2APWjaOtc895p
	 ITlBkVIihYC7ao3pDQvD+jEuCh0fFGN03d28owfjxd57IXjCyn7oFJHVtfnT2RD6BVMoK
	 j3KLtLsoiO4WJNR04ko5f6Kt1I8Lw9fU8fon05dffPNaCJu92SyL28X2uoMvYmyq4ei0A
	 3Crl9IsZFI4gpKYJItBCjFrIGl2rz134rErPW+5qCCTMmKyMw/D0Yyg5/tsskO3sz1jbv
	 +iiD6MsFHH80QOhKiEOPguhbhcfjp1ahVJfg5ZMJ9NLvHB/DdWfnahM/e43WsY59pFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFxfidbi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZwOZnLF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2976A606A693
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2976A606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFxfidbi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZwOZnLF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pHYY1474265
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fkv/mS926MQVM7Rm/ue4LQ
	1UYYSmwhS8ERa9Xfr2HG0=; b=dFxfidbijQu3DVy0PbpfwlmyM6dgFGvxqAWJiX
	otBx12xyMiFEe+U6E9yhIagkM6S4jID17iXeIDKhm3tNjyOo789LAu4OfDv6dN9a
	axqRpk+TR+xZXUh9V+yjVpmh5V08xEGbfYTWPeKnnLYB6msVXTr9RLy4fiKuA0ID
	eCdVs8TRqhmh6Gl3RvG7ergRzsfFsFA7gX/8ReQVsT5Ywyq88/MuJS5RCM42Cvim
	Y6ve6xjlfPg/XtArFOpG1kBwqRQrTwz4Lo1xwpB0ybpphJu/bcoWQW21tgslZnI5
	m0LF1UDG0JxlX2+Ue7nbbAOMfVRcayP6QxDwwszzD8E/gaCw==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1j8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4fb73e868aaso948306b6e.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998292; x=1797603092; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
        b=gZwOZnLFH51LXI3Lh6stWYr1luPF560UubChpk78d2TTutxgW/6ThsaUe9iRLixfrI
         m+qPXBqnJqzowOl9GwvqoKKqk1mDuIv9X8Xc7BoDVuyPlILDq2+KVWjezYekrsqiZ/bq
         AiFqZqEiRXk6Nhks+bFNUjWXXDbqQ+d7MlJye+AR/pDFQQFAh4Sl6mGfVl74TYrrGlDX
         p/8ka5htsZvN8bPvWafaReHwopDoSJwb87G3M2J1qUTny0sw1I1hWkpdgPuf96SeWgGA
         jYadIdSnBlmUp7TPfdyWI7ZMAHhR+sXcS80gmtxhT8tndkVcfTXzv2HvQIXIB3BuOJfn
         6UuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998292; x=1797603092;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
        b=Q0gPMa0zuHlen7LA1cACc6J7v2rCGUN306SmW0P5fYzlMKSW7NIBwMNlr00pJPXkw2
         7kVrCbQ6mJUUpmoKP8z9ONThgz9JFViUIY+zWKL9JzK6UFNSDipkN6Cdbcmo4xOX53ag
         3Q9XXW6jCfjzawuAVIwPeh9Anrrv0u836YVfStbepL14coNlh8Xc3WacpJ+IhkUr7+lV
         zCHK5Xk7KDykpavWJYDUncZQAPfnImMl7Bjj518esHy3rjCeMy9awyN5QIrgscxtEtIN
         8IRpvPtj5WZqZJHg2X15MHA3sevtcAPnX+VkSkWg11i4K9fKiTurLwBCEoU00mdWZeu3
         r9Zg==
X-Forwarded-Encrypted: i=1; AL+hErEKJb+t5CoirZeHqJEboETlO0nZ+4nzqubsFvZXhMDV2dTPxnjBezX1umZ77kcHDBtgPXJ19lY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/1VwgHLes0bPoDd++ipMRSmpkhoosYNNThEiYEBxRcnjOL2pY
	FaIyPpOTn1b+nsIdi8zWqon2Pjlo9Jwq8upC71gn7xqOBVtRznMQLku18yzT5CDrSbesBfKl340
	Dsa0wLyCXONVDwX2u1G/D9PT+FggCOxNbJPSsH6hFbINTEDLvftDWYt/1aGI=
X-Gm-Gg: AZFdTZebl9lf+F5rx+q6b4X5cGxuftZ+ghERGfxY+TV4ZC9B1y48LqvPp4NhPNpllif
	wt4Spp1DMADsXtqcMsPaO7/7ygmbdTUdxyr6A3h9Sp+JjtuHMWobTFvpVoPIqHnpXoZqf7DUbaS
	75wfxLFTH0Vml6HDAIbwMtLgldWlqWOrDGxeG4QvyBIJ+0YE69NAfFBKdjvVphE3DqEXLsoeC0k
	LgwM2WRUOBrcm+aAcNQ/C7iYLOGXAZYvbA1ktCxaaaPO3nfD5qBTRm9l6jDs1Z+00bbsA3xiAAT
	YyP9uAxFIQV7bhhDY4VOoISHBA7fGtD+jDIp7ZE0YiFwUXdndSCTURlRhlBZUmvu16I6Z7k1QhK
	CYvtcpx7y+34HXHHZ5mM6eh849YkomXusAEod9kpWkd0/f9eEn6jTWXxUSKCWc/42msUHAK6svS
	f9QRxyzXBmySbNS+6/
X-Received: by 2002:a05:6808:c16c:b0:4f5:dc0d:e005 with SMTP id 5614622812f47-57fc60debf4mr3109433b6e.22.1796998291525;
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
X-Received: by 2002:a05:6808:c16c:b0:4f5:dc0d:e005 with SMTP id 5614622812f47-57fc60debf4mr3109387b6e.22.1796998290943;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce0dedcbsm1028328b6e.8.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Subject: [PATCH net-next 0/2] net: mdio: Add AHB MDIO support for IPQ5210
 SoC
Date: Fri, 11 Dec 2026 06:11:20 -0800
Message-Id: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIgEHGsC/yWMQQqDMBAAvyJ7bsBda0P7lVKCJtu6BRNN0iKIf
 ze2x2GYWSFxFE5wq1aI/JUkwRfAUwV26PyLlbjCQDVdkBDVbMNoZJpbwtp0Q29GJ0E1Tl81t5q
 bM0Fpp8hPWX7fO3jOyvOS4fE36dO/2eZjC9u2A0jtcauDAAAA
X-Change-ID: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342
To: Andrew Lunn <andrew+netdev@lunn.ch>,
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
        quic_linchen@quicinc.com, Luo Jie <jie.luo@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998289; l=1726;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=+1EKmLRVoyDjV0P8eCJ0OhNSPfnf2mZjPjA55AyqmtA=;
 b=aU6p4Y0kWSageaNeyq6b1Tpc9XXt5PWlaPs5I07iXssoV95g5HMX2JnrcrkHeqjwD7duepMMJ
 S+RU8u5vNqZDRCA9SzqSWi8J7RbaB9UGCmH7A8+kMM77/zJGx9BM/Jl
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX54Ph4DOv364d
 +vZvD6fflFp0DU3t0ie5h0vo8vYTQ3oOya0QT+Sa7U7t14PtMugaozQAMAmSgefeVVYOAyMP6Gb
 FJyaPJD/h4LobND0rT7J4z2GM1Uw0xc=
X-Proofpoint-ORIG-GUID: LmbheiUwpa0hj5sPbRedq5xny3ukY9V6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXwDNqTwEZk6pY
 S859JLaxEcrf5re8Tw1tNzJZvaxLms0ag7F7IW0GkFisqFXez5+XLrphDt8fvrn5EXFDpOC9neN
 XxtS3KnBJ7+d6SSemrfAPbkJgjECHryx5ZAr5oop3fTLnesUZ8J08fur0HWjJw4GgBKBB8lXvEp
 cgRnaA9KORElN1lBXq8+83ONTX4HFercNUdPyeiNupuVqq/HnRdFFuWOCI9uDtLzmRu1e9xoGnS
 xuFzaJhBGNG9sJFN1L0099asFhffStOKuAS7DJF4R8V0XPh3sdACjHNaBgqVScrhq5UItD8/OtI
 ErGIVu4zmODSofgIBrt9ZtsPXI7C2xLXoKrTqvk0T01+Dh2tjnxGVSMlrnStcNdr3Hl/nxhPdxN
 Omq2WaUg1bj6vqUiNEYahe2ubhLIaElZC3MsZgUXQLPXj72MfBdt7K7gQp4YOj9OJVuUJ1BhRTi
 cxeksyJUJ9exkKPIU5Q==
X-Proofpoint-GUID: LmbheiUwpa0hj5sPbRedq5xny3ukY9V6
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c0494 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=tjBcdYvHYE-aS3iDw9QA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
register window. Each 16-bit register occupies one 32-bit word, and
bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
MMD31 and two debug ports) while bits [17:2] carry the register
address.

This series adds a small MDIO bus driver that translates Clause 45
MMD/register accesses into offsets within that window, so the PHY can
be described as a normal child of a standard MDIO bus. The bus serves
a single Clause 45 PHY; its address is not part of the window and is
taken from the PHY node in DT.

The controller takes the AHB clock and AHB reset for register access,
plus the system clock and system reset, which must be enabled and
deasserted before the window can be accessed.

The patch series is organised as follows:

1/2  dt-bindings for the IPQ5210 AHB MDIO controller
2/2  AHB MDIO bus driver for IPQ5210

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
Luo Jie (2):
      dt-bindings: net: add Qualcomm IPQ5210 AHB MDIO controller
      net: mdio: Add AHB MDIO driver for IPQ5210 SoC

 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  10 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c                | 234 +++++++++++++++++++++
 5 files changed, 354 insertions(+)
---
base-commit: f1c42c4dd54f1c80f9f0398af73185b2c08fb691
change-id: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342

Best regards,
--  
Luo Jie <jie.luo@oss.qualcomm.com>

