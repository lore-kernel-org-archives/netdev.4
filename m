Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645592;
	b=V1PbGcS3yGvXgtgj9ZVGdQBHuo/Obh4Y/3daYDqjk2B/pyYuJfjnlspkJwsEI0hR8BR0
	 AJtwsOOBtSHPdtsd8CMnu6/cT7Xni9ZdeiOepXBp3q5VHZTuT4WNMU5hedEKsaHvL302u
	 QzTF+vRV8i813F9OX8dQPi9rB2Z81dd8Uc33ATV+HaXePOTgPlrkAy4rKqQW973ITwJkU
	 uD5vLtBPVGLJMhHnmzyYdGOItoJ+R//wLmwHMAiDMRSTlGFmMP0pC5KGdTRrOs2k09+dx
	 zxBxaQEla3uVLH6rOVzIXqwfWOUvFUFbIkyW5UqdCIMNuJHURl7T7Hxz0j21dDEEpTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hCuiWSXuIw/ekO/CPxCy8u4vCK2Pl1AtqIih+V+LW/4=;
	b=FZNyI7/yjsWkDiJRLlH9CcLt3y44SDPrbVOMbFQaGH7GIKWbrLej0Lwr3pGdUtsntHnF
	 g7FKmoyA7ezWH1xYTmLBwBlrK3HvN/7xjXlq23AmuLOL+wDWti4YgPxnOoowiXW1ntnfU
	 DR/yhcvYxj2WuXhTESOlvaU1F4qSuMyInAybTq2IsCjAWnML/GFPT8v02YWglqh2YGhBj
	 JGzgBScI1Px6m7fSCosIznDDkjtsTBDzkuKtWtEsn1+lA/HWqXdPRoGhKws999QZHoOHV
	 do+ZYkzDlAYutVIjspRMEtkRkZVr128EeuXvk5KxfT4GtT42Dps2JIW96cp/jjUV98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0HlXQMm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHSp07xO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E41A606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E41A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0HlXQMm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHSp07xO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APwaZ1528289
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 12:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hCuiWSXuIw/ekO/CPxCy8u4vCK2Pl1AtqIih+V+LW/4=; b=U0HlXQMmsirmmVGp
	TOGRYZKKPmTvle20EnetBoFEA+7a5MqQWiMeRTKyWnTVLVXxJ6XOVWkc5sNBFxNu
	2u5YnHUk5ZZ13rvzbgUbx5OfMObowIiUADTz7UrY3f++P3rYzd0G4/dgoHwhxXOl
	mxCZBbGmCy1k0VXUhzGLdGtDn6WA+I3fK+HUsUsLTnKH5TfSeTLfV+rmAdt9CIzX
	IY79UVMRAB7wlE6ypxAJ/0iMq/0/WH4jjDTaUlm7pt0wynSZBYRoMdXiGrSzD6ij
	c1zBLHmjk4M5I3pkFFJoK3iUaPhuJPmoeZwEBS+E9/Z1ElQ73hoURLJXfSCX+9Qv
	MM36PA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgenk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:13:11 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso2821966a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645590; x=1797250390; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCuiWSXuIw/ekO/CPxCy8u4vCK2Pl1AtqIih+V+LW/4=;
        b=EHSp07xOFE0dyWuAaxJI3rXn3Qoxat0g7XtxUVi4lZXMrfsMFjJuqMAN1D+C0WzkFy
         1CF3XSb/NpLpq173sbCI6ORZfOnf80+g3+Atc3/Q27oejUPRpvXEO9umZeODrbzuGgDD
         z8jUw52MRM3VLZuDs7qNQ0WLRnIF6ItoiuZH/QuqxLjwNr1OfuUIBUsyP02WOwI7M0km
         78nW8UNR/tcup4K2nPqo3vZSkD9Lee8bVQCSYVxtRZpY+iLft4SU1wQX+wSWm531BniB
         KO7zbaG5Mc35//aoVcKu5eFM5K4PkHYQZv/OKCSNq7cN4gQ5NLEf/M8w5AT2Clf26j60
         P/cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645590; x=1797250390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hCuiWSXuIw/ekO/CPxCy8u4vCK2Pl1AtqIih+V+LW/4=;
        b=KuHBKAydw7/9Ze5AblvRKr2U6O7uSkBtUutotL0D7wY+9ikyd9KPwKK5wrMFgq6/MV
         mVe1T6o2RGo1WLAnzA3JLa+EDbw3eqluOexVs6SPjs9sCVBSu8f8jfjVeejOitYDiH/1
         up6NzGLrw0KogGA2Ymqs6ts7eG0V0fkQPg29xrP7F55X7MVZi7cM9ygkdjJxaBdzJKKV
         rE1sVw6UsrTDnkxOr/4siejG2XMOrjIusWwol78j2zMHwK7stz1Y3ItUe1RXfrA6LRMi
         Uq6SVKoyUtY/2j6sbUk6wpy22HrdxvBA6nA+dQjCNYTKCP+E/cLyqH/GztCMvItGdlgB
         6i0w==
X-Gm-Message-State: AB4q+uEYoNS4ikgA8PQH13mP1GhOTr+gTsXZmRtsMFR5cvMY6HKRZ8Bt
	vATcw6PzFPebDb2mS5wsgNsbJ+bLMKX1GkZ5p/VLaANER0PQRDw021HUREceNvZQLbgsrAnPXTw
	wkXcs6sSmBKygqo/+6dElp4w3tO3ERHV3owiQTj+eZKYcw7Ql8IlNT/BpmU8=
X-Gm-Gg: AZFdTZfZv6unMkItHavbhwNNe+1U1jrdmj3KuEpKdQORfDaqL9XiGg1hu9PzLEthRuz
	m5BmT0n9/GqShjbWE7G+q34rk3SuxZbsEB008aDYevwrrSX5z7FuQncXAehENK+vctYqodVCtVT
	UWJm6TP5UVSit5Az+4v3A1sZ29hyzVsTuB9mBVwBaguxDOUkd5bUU6Jq8UdphN6gstaHrq8QAav
	UIeYRvu3p/lRF6E4Q+FTHqXFtN9mr7KBlsKr7Y63M29B22VIpk5H/2tEANszYaae3fbGpRd3swG
	RyqToSyiNnePbz1/k1poIHdcVJ2JWeFdZQ0ndIe9IOdCSV704O89pzU2J9hEN1QaEasW8qsNUth
	lzeXf1XyNkKCrhWbCwy/U48OlqioZesLvbT+jZEqSOWV5Ar20XdZd4UXUD/68F3+/ADimk/TiR9
	q/y/ut9fFhkDaxT1251LF0Zkab66wRFVKk
X-Received: by 2002:a17:90b:2dc3:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b5e0539987mr7797163a91.1.1796645590220;
        Mon, 07 Dec 2026 04:13:10 -0800 (PST)
X-Received: by 2002:a17:90b:2dc3:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b5e0539987mr7797122a91.1.1796645589644;
        Mon, 07 Dec 2026 04:13:09 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:13:09 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:12:47 +0800
Subject: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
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
Message-Id: <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
In-Reply-To: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=10199;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=ruos5OHqIZQl6jzXChHLvzvo/Zs+Vb979GVK3GmaSpc=;
 b=mcdpi3b2NfWOfsamqhQDn7r0xhPK/w5hXbHKCgEBx3MhEKU48iazMNlqcOqSGJAvyWmLrt6nd
 bltyuZbGrNWDF8HVK3eRTIkfQuoDkwhpSSBfUVuGxI1DJs/zu0bvH2R
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXwn4MkmrqtHer
 tG4OwNDSXfTss12WDIsvgtpu9HlaO4i6DmN3Hzg2k4VhVJzfh9pWwhle+C61TcqWojdxOWckQZk
 OFqtpJsz+ccEr37jvJQlHKlaqQEFjXY=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16a2d7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=7pUvUFEsdrcunpLPbkgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: zR9-tuRp34Y3M0JIUbGelA_JZ6Spxzkk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX50qmW/+U4WGn
 pg8EG2zwFQaiZXEu3BFkUQ/IMcB+i05o/t9bTiTQyDEBwSGH5am7Z6BJ1wI2hCZ6FNhXxoPtIcW
 5R8RXPuQFMkcrjzdJ1GFqDUNfS+dw9go2k/JQZPj/UdJ5L0Z/Yw7JQc9639dCN7U0z78PwZ+Pos
 PfxuV9kw8Mwbb5YkXqYBi8m92LhI3wICApTjnX8PHYhVmR6CHTHe+KkiWaproZbx6Xi5hmUVagE
 DA1Zz/o5AdP/gNkosSa86V6JuOYqPn6vTBPzNi8CS6vk+phDC82/gtThXIxv7ZCoWrMnDXpvcY8
 Eh8we6MfhXck6Wf4Uo/taGJB+3MLYMiz3gGlvZsTp5BUEusDoHIVEnPl1HEjwtOn5qFZobZAErH
 2xzrt6iMDkLt74amBB02LVY8QmwoyP/tIYMmsy5V5xCnecRaEF3A7aBx5tlLic90veoYdaJVZZr
 ZTTVyaLCZRNgVul2JNg==
X-Proofpoint-GUID: zR9-tuRp34Y3M0JIUbGelA_JZ6Spxzkk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

MAC fault HW interrupt is enabled by default at power-on. Stale status
accumulated during boot asserts the HW interrupt line before the handler
is registered. When the safety IRQ is registered in stmmac_open() on
ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
is preempted continuously, leading to RCU stalls and a watchdog crash.

Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt
enables and drain stale status registers when called with a zeroed
safety_cfg. Add such a call at the end of stmmac_hw_setup() before
request_irq(). When called with NULL (existing call in
stmmac_safety_feat_configuration() after request_irq), skip
disable/drain and re-enable all features directly.

Rework stmmac_safety_feat_configuration() to support both HW fault
interrupt enable and disable. Disable the fault HW interrupt before
registering the safety IRQ and enable it back after link UP.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
 3 files changed, 115 insertions(+), 28 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index f8ab347f7b5b..b9c185c3bbbf 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -278,6 +278,7 @@
 #define XGMAC_MEUIS			BIT(1)
 #define XGMAC_MECIS			BIT(0)
 #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
+#define XGMAC_RXFCEIE			BIT(16)
 #define XGMAC_RPCEIE			BIT(12)
 #define XGMAC_ECEIE			BIT(8)
 #define XGMAC_RXCEIE			BIT(4)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 09194b9d8322..38de6ff94439 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -839,26 +839,80 @@ static int
 dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 			    struct stmmac_safety_feature_cfg *safety_cfg)
 {
+	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
+	struct stmmac_safety_feature_cfg all_safety_feats = {
+		.tsoee = 1,
+		.mrxpee = 1,
+		.mestee = 1,
+		.mrxee = 1,
+		.mtxee = 1,
+		.epsi = 1,
+		.edpp = 1,
+		.prtyen = 1,
+		.tmouten = 1,
+	};
 	u32 value;
 
 	if (!asp)
 		return -EINVAL;
 
-	/* 1. Enable Safety Features */
+	if (safety_cfg) {
+		/* 1. Mask all safety interrupt sources */
+		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
+
+		value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
+		value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
+		writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
+
+		value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
+		value |= XGMAC_DPP_DISABLE;
+		writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
+
+		/* 2. Drain stale status registers */
+		readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
+		    !safety_cfg->mestee && !safety_cfg->mrxee &&
+		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
+		    !safety_cfg->tmouten && !safety_cfg->edpp &&
+		    !safety_cfg->epsi)
+			return 0;
+	} else {
+		safety_cfg = &all_safety_feats;
+	}
+
+	/* 3. Enable ECC control */
 	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 4. Enable MTL Safety Interrupts */
 	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
-	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
-	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
-	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
-	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
+	value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
+	if (safety_cfg->mrxpee)
+		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
+	if (safety_cfg->mestee)
+		value |= XGMAC_ECEIE;  /* EST Memory Correctable Error */
+	if (safety_cfg->mrxee)
+		value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
+	if (safety_cfg->mtxee)
+		value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 
-	/* 3. Enable DMA Safety Interrupts */
+	/* 5. Enable DMA Safety Interrupts */
 	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
-	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
-	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
+	value |= XGMAC_DCEIE;  /* Descriptor Cache Memory Correctable Error */
+	if (safety_cfg->tsoee)
+		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 
 	/* 0x4: Only ECC Protection for External Memory feature is
@@ -867,16 +921,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (asp == 0x4)
 		return 0;
 
-	/* 4. Enable Parity and Timeout for FSM */
+	/* 6. Enable Parity and Timeout for FSM */
 	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
-	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
-	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
+	if (safety_cfg->prtyen)
+		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
+	if (safety_cfg->tmouten)
+		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
 	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 7. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
-	/* already enabled by default, explicit enable it again */
-	value &= ~XGMAC_DPP_DISABLE;
+	if (safety_cfg->edpp)
+		value &= ~XGMAC_DPP_DISABLE;
 	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
 
 	return 0;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index ca4c7fb11b73..86e022cdf6ec 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, bool en)
+{
+	if (priv->sfty_irq > 0 && priv->sfty_irq != priv->dev->irq) {
+		if (en)
+			enable_irq(priv->sfty_irq);
+		else
+			disable_irq(priv->sfty_irq);
+	}
+}
+
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_info(priv->dev, "Enabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg);
+		} else {
+			netdev_info(priv->dev, "Disabling Safety Features\n");
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg);
+		}
+	} else {
+		netdev_info(priv->dev, "No Safety Features support found\n");
+	}
+}
+
 static void stmmac_mac_link_down(struct phylink_config *config,
 				 unsigned int mode, phy_interface_t interface)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
+	stmmac_safety_feat_configuration(priv, false);
+	stmmac_safety_irq_configuration(priv, false);
+
 	stmmac_mac_set(priv, priv->ioaddr, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
@@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 
 	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
 		stmmac_hwtstamp_correct_latency(priv, priv);
+
+	stmmac_safety_irq_configuration(priv, true);
+	stmmac_safety_feat_configuration(priv, true);
 }
 
 static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
@@ -3705,17 +3740,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3787,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *dev)
 			return ret;
 	}
 
-	/* Initialize Safety Features */
-	stmmac_safety_feat_configuration(priv);
+	/* Disable and drain FuSa HW before IRQ registration to prevent
+	 * a default-enabled safety IRQ storm during request_irq().
+	 */
+	stmmac_safety_feat_configuration(priv, false);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
 	if (!ret) {
@@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct net_device *dev)
 			irq_err = REQ_IRQ_ERR_SFTY;
 			goto irq_error;
 		}
+		/* disable the irq at bootup and only enable at link up */
+		stmmac_safety_irq_configuration(priv, false);
 	}
 
 	/* Request the Safety Feature Correctible Error line in
@@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_device *dev)
 			irq_err = REQ_IRQ_ERR_SFTY;
 			goto irq_error;
 		}
+		/* disable the irq at bootup and only enable at link up */
+		stmmac_safety_irq_configuration(priv, false);
 	}
 
 	return 0;

-- 
2.34.1

