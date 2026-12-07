Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637734;
	b=x+z7NceWmR3jpXRsyijEYyZxTuesOGYAJo/RLEbLfHu7gbcW3zcW2oX39l8P3ZQ85CGk
	 SRNXnP+ocSUFbfi0t0KpnsJNJ7vBqrjiu30+210gZ48+37Bkp6PyXwb6OSGlIJ6DUZ5Kb
	 SgaUogFz3xOKDGvwwqvMxuwogdVRpfhcCm7kn0L0GwcKMVkb729eojNFHpR/3Lc74U0IU
	 NEdaiSwfXuxSXms+Ix5nIABEqdBrPZF21kDYkBtVmukf9FOfxGdj+Bxt18qhpA3bbhI+2
	 pYiaKdD1KStySkff+ny+KR9hpovnhL6JH1yZJUKqpIGFEfckZKxoqwhjXaRVQAoB1pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=;
	b=pAYxoQa49CEIrZNATFn1rOUqWZZzDaLhMWjzBHBSqgnIwl+UKOGxUqKUGf026YLp+HoR
	 m6OatdAtjQxnhDUo6JdzNNzPHkppumQ+38n47jS/kgukw4KV3mEzwo4AotLLoHJdM0usX
	 AD3+I4XSDkAP7d9g8kC49RDMVzDuAblYY8+DLW5sY6eeb20PX7rsad6fra8fgx6OsXDQa
	 dy/E+3R4byc93Dysx7KnWHbjkWGRy58y3Tn59/jUo8/mZQVODlWapREyfEo9F652xRS1v
	 b73V/b9rNj8hlKXE14cLOQ0yYQjK4wNqP//TRUmJwNU0a7Gk+rN2nMcsqsknpt6bT3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NYQWHW6U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRTMVaq8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E237F606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E237F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NYQWHW6U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRTMVaq8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kC892543738
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 10:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YXgJGLV/tq7pFcPwLO+zXk
	ZwWXmmbVtvZ2wmIxSYRnA=; b=NYQWHW6UZhFXU2gFTbCEzxAXaZyhumqlei6h+U
	YkJ6GFZGHRu9x91zPJ3WSOiS20ribF77XI2RoxwAV1KfBceF4d5kHd0vXb9i5wNo
	hOLnLwfZhUskUAzTgjSowQm2hgrjkUvtsii5snogp7zqFHnxa6+O5CcwbENiHLyV
	va9ufcsfNrx1bWezG1l9WzwNySEeL0psGiGiV8UCXKe1VinNcKbFKCs/x8XCcw+8
	jbRM9axVs6eFifAZCLHvNFu2kD0LdFM29dDaZvhKlfnqZMd+YZWYtDzlxrY3AV7A
	BMzlR24lJT+XlUjqR3ErX0ndNDZl/BEDyZdWZDLKkHZK0Fbg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtq05j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:02:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ca6405c20so81053341cf.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637732; x=1797242532; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=;
        b=CRTMVaq8hM/Ug7ENclnPeikq3F23+J2EgeQrRiEPN6xg3h1gDq7jptr+Vw1wfN9g0h
         KEZxssS+zKgpmDth6M+AnnOsdospYEJPvBjkNGQOQ8V0FRQNeQWmvelOy+H8ZlA/Lkjg
         T3ErrAClSe3GCQoCynb1fHdF9iVrPa7qnsDJC/HOO9tYDWe3R/SCfTZe0W380YLzCnfX
         1iH9VdeNTjdns0Qm9vcTkJnn0G9a5rVTldzlvXnJSPCLovO48f0MaczT0hyFsx/RMQdj
         JE8d1FroBrPMMlUFfppHdj/zJCECjQbbo+BgtKbA+CzeSN32L/RlRZ0178t6aIIB42Og
         eo5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637732; x=1797242532;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=;
        b=R2v/rH4b8LXzn95qwaDf1sC54hGwIlqtfVAiftxMz+r4StRvaAShLxOpDrSl/y4slS
         E/9jFWeQSce7IcBXKux0xjiF/q3DpCaR1qJq8pS/lb5msX98eKnhUfLc9tmMeXqzFXVK
         FspSwG4PnvdUXm4eHTCL6/UGvoXX7jD8sQahN9/gurgHOTjGIgtxpKVHdpL9Z/BsT8PY
         byXPqUCHrlFa7S8AbGu0Pot7zJKf5ztIRqnTCKWrQKF57MrNju89bBbDrEm3iA2cm0Qs
         2VgYyZBKoefuVO8UbolpHRqdcNUkU2GoEYhCKtSMbjxFZXsLdf4igI6eBfHwMTdzHKrM
         eDpg==
X-Gm-Message-State: APuU4Z+Ob6xwqA4hsgCZtmv7jdn0tC5Q1x08ZAk/grKmIpENk0PF3IES
	poXFLHYrUZT6+7gyXZu8BvciQQSJZFt/ATzvYUcWpTiDIl8aV7e1OhL1F00z7q2orv9VVHlOu6D
	Y6Ilo3fUScNtlhll16MFKjkB7UtFuRnxmRIoIqhdaNXFeXzLm7nsIvJwjDho=
X-Gm-Gg: AZFdTZevLUjkMSVynO5sbTjxK5X+/v4fwauM3od7SoH5lzKScmcZHjlLIulOet/NY36
	A6rQANJ8rQKXjTx3JHEfN9WlKRODvXnBmLvRCC0+3Oeok4jMVeIRXDjoy3RBDi+OQL6g/9dgDyV
	vA5kTXiGdLY+QOKoLWkKwwM7uIFVq0x9EL9LWJfNcvWOp1UfdtwHWD8d6ksRm9emevK0WSzNb8H
	3XGpTN2aO6owRVRvTEEGlm4I08P08MJqKQ/e+XpyNKWQpTkdroUQHYSPnN2HzsC0J902Hf+2hzN
	6kEUGKe0SoEM4TMK6uLEZCF5bdxGQlx04t6VZ64U26zeWPM7RXFY+FLM4HVNUmSsJCmXvmV9d/C
	S0fbcsHmciN33lM5+r3HlW8Z02R5GQoqwqi2Ut7+NSf6LucVgdjviS/EqsqTCv60=
X-Received: by 2002:a05:620a:6c11:b0:93e:c12d:4ecc with SMTP id af79cd13be357-94a72383bd3mr1868560885a.44.1796637731786;
        Mon, 07 Dec 2026 02:02:11 -0800 (PST)
X-Received: by 2002:a05:620a:6c11:b0:93e:c12d:4ecc with SMTP id af79cd13be357-94a72383bd3mr1868558385a.44.1796637731306;
        Mon, 07 Dec 2026 02:02:11 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm375480095e9.10.2026.12.07.02.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:02:10 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next 0/2] net: stmmac: preliminary RXC gating fixes
Date: Mon, 07 Dec 2026 11:01:54 +0100
Message-Id: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCMBAF0KsMf92BNGIquYq4qONEB21akiCB0
 rsLvgO8HVWLaUWkHUW/Vm3NiDQOBHnN+alsD0SCdz6M3k1c27LMwqULy2eVNyfrvDmWFM7i7qc
 wXQIGwlY0Wf/PV2RtnLU33I7jB/2HKXJzAAAA
X-Change-ID: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXzij7rhpyv9CN
 3KVRYpu0tL/VhmVdc3rREuFSjlePIYlPVTGbJqBXqaYgYhDxY7U6cclV1JR4QhsvrCo4ArN+5gR
 ViBDGrGg7NkTuBf5luADPmjc2L4CTe1xXAigzMMCUBUeuNM2iEHbwpk0TttAEqsPFY3swpr3o2K
 YuuR+zJh4I3rPMo44NcO6lKK2IXFfFUbzdAdhDt5rU8yeGH1JOeBBF+OGWM1dWzOR0rPRnKs4Ll
 4I+BBQQUpy+8lN0z5eeBa/1GSXiHjFcFynsJV+pF8LEyiUZojLMd/laSpu699qwTTPi5ZIhf+4J
 ZPTQj2zlBIvgBKVsGGgQqYbraYu1K8x1Y3Q8Irk3EERFROCWKgBLHuQ5Hfg1Godvm9frobTaGL+
 Ymmq/1mtMRndqdlgcIEnf0MIuuoXRSEluJQ/rUes9NCb7tYOnuKVkzx9ZLMUlhRUUG1AgupmYDN
 uBB/ngL1rQ8dLlY7Vng==
X-Proofpoint-GUID: oSQ5seRuf5PeEIGU28PIcMFPSLLbQeXF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX8My75Fq4a7Ta
 tVGb1ZUnfDphNXnNhvJHHVkGax3VbDVKqscN02/XRQTZkjcwyLw0rjjMVb+URgj/IuLpCFr/OFo
 NEHSlhZPyO78inHJY3Bh94x0xCzKtfI=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b168424 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ieApJITQIGwm7QG_ewMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: oSQ5seRuf5PeEIGU28PIcMFPSLLbQeXF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

This is a preliminary series to fix MAC/DMA registers configuration
while is RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

---
Lorenzo Bianconi (2):
      net: stmmac: implement ndo_set_rx_mode_async callback
      net: stmmac: keep RXC running while accessing VLAN registers

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++--
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 79 +++++++++++-----------
 7 files changed, 85 insertions(+), 69 deletions(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
change-id: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

