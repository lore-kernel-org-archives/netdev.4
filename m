Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587829;
	b=5qwnekG9CcfaeDSM7JUzfmMXZZyWRzrNkG/PgPoDwzQLQ7jjbQqPBqLic6RHcvfU9t+0
	 wh7ohMQ3TirF+uFk70pf7YpIkA0if+99dInpx8Gr+bVJMCL4PsSI6yYyYYEqUU4sx0QFG
	 +NIz/9pefG2f/y6UHs9kKnnDs/kZLowAUXHw2aP+shGxulF7ecd5sPASo2zF0NbHO8syq
	 2OKTVzjO4HvPepDholIQ1QvS7AxjFYvSQ0t19SRKfp+5lZl5PcRyIpdQktdKiKx6wVoQ6
	 9UHge3M0PeyvXTPu62AYxGDTeWF3swHgDeL0alDagj0FuYVHz7zK6AjBEivscoNaFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=;
	b=t0jqnwzwsuIQgwr/fnh7MKVdI90w9vw/I13trWFFPEybazC59sh91FA/0v0ZyHLFRy0O
	 ToA7QmBKMVtI7JGVxcfmGNQVFfSq/9eC38MMjR4VDBQW1rkqT+9vbkJl9bpBB5T6U2n9g
	 aNB1Tu4dSrgV4gvLCSp9FwUJDO/hwmqckEHD0zQP74A1NvuQRpJdwEL2FxNkje9kqgbGe
	 QjFkAk2e8LV1l2fPBEaH1Zmy1iCkFK9WaGG5p8uWbbgVPGLGgs89M8ZSaPDniDjHWjvVm
	 oJCvMop8DF8+KqEZTLwUW+DComdmnGWdUxqqXO4rkywLWhsV5Lk8ecg0hsruNGHk7gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="C/WCbSqs";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hyaO6cCL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFA6606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DFA6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C/WCbSqs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hyaO6cCL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7pM3189185
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:57:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=; b=C/WCbSqsB+Zay4rb
	QgD9x3mDssnGfESDSsuV9PT61yTA1raAFUDevvpUr7rDzk/opSh7OHfbKpHwowK9
	xTwSHcHwrUEVz7Rnr02h/8PYnDFredTXKOKYdsr/SW4OheCj5aiATibygI+iA3k7
	OmwaPdXSNV8xE06ETrJMyq+cfVRfABq+LxPX7py891SUnweWIfQ1DPZGUyc+lufW
	kVnC3J73KygeY/GBtwbcAXbICb3bFmw5xL63uUdJoBYHn4tHjbv5AjeMvktZAykz
	fwbDsvxLyz03TtEQayKxLESLHp4qjMo19JgC9zCR5/3LVshK/M4DbXvbkW9XxKhG
	TICL0A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:57:07 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55dc6138cso5463275ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587826; x=1798192626; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=;
        b=hyaO6cCLJoWgxQi08S+PCdFpnFwKQUOnrfU8KRCOiNTgHz+vP8EowL42Pn+QxTdZVN
         ZrPFNeBY59MondznVmuNFMFFx2r+9H4IPJ30eCB+PRzBV09bHg3ClvJ8kHfES+M3rgis
         f0OFaS9XGK8OQ8YMsYaxvuJdGdMn5UsgV8pMQHU/StmHQU75pijcQywGf65HksfrkSI7
         a1N+dbrnuB5yQ1cnbTZ/tNOBm+Dpscn7h0rczaA/zByobsLlukQq9GOMtXA5lUgeDlm0
         sa9LtH+e9ZoIXvFHAIUTG1pqomhoENUGWIk4AdCEnM1vee2/dw8pKwgoJC/CE6ans+RW
         bIcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587826; x=1798192626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=;
        b=ycWMEbrQClRPP10wuD4BI+/shXL61nXmjPSgHQ6Xow44iz9NvL1WCdlDZpD9DS60lA
         qXklViMdjtY2r69vA2TcrrcPfqubElxojRB1qiDgK4FVGcBbcqhzxiIJybgFVL+WyRQI
         TBZNzSCx1+H23cNjpgriHqFDw6tm0/bkx5UOPWaLO52PuQcRypLxo7NsyxgOLB/+eNVx
         8QcfLEZZqGPIhPjFKASkufx6RFxCL5BE+U5xBOhTFF1S3mf8wOXGeK3k3s75kz7JBEIt
         nW0CC5VLJUFExKwzTTmzGJHrtFC5VN41YmoDCAkrix4F6FgZcNnQSiYk3tmJ4cZupc1y
         B/Nw==
X-Gm-Message-State: AB4q+uEUtQSKKIuDU7FEC6NGARmXm+2AglvZJRxNXd4g6+Rk3Hxjk1rf
	FtOGTpQDTxIK9tTmYeNpsBevUx5epRJQkOYJDZ8GfmRugfVTii2N5bK2fZejRBaPxGQw4avmWXd
	whrtCgXgMpoqLC0IkGOPGLXvpyAtGvAwGxPpuRjqOFTxcegNa857jkEm9rWk=
X-Gm-Gg: AZFdTZcItIFjalpNHMhbUTJMN4UxG5vnO2Y5ll3Aw8CPW0dZLkR0icL2EhV0wGzZDDZ
	HblPIvqmB0BmgnTg8ljbxBZS/XZ9GCM3iWoz/GVZBH2Pt6CtdlmnQzmc93JwyKIDsSCGuhK5qZy
	rQJyJx68NMhrz3HLDODJdmqsr2YQfi8VXmU4ymKqWsB/MH2zkdli9NRtUtCJl56r4YLoNpe8d38
	7xqhusRXcU5JFTc27WQl+Vxph4mq3rLWjmvEab9YeuJdkt/FWTA+wYZYysuH/e16jMBtPBlwwRl
	fESIvk89gGC/8Ywlh53RxdCTIXf27aW3agcUl2EwDy48S3Dvtuy3CK9g2g6PzG5lxM31xKTJyDP
	o7tQ+M1m8e0eC2/3p3tgsumSWMCxNwTG/hoeS2UKSrLmYK9zjBYNfAmuDaunXzdRkUXFyFgT/5d
	h/K1KE6D7jXJ3j
X-Received: by 2002:a17:903:196b:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f54887fee9mr36549885ad.3.1797587826371;
        Fri, 18 Dec 2026 01:57:06 -0800 (PST)
X-Received: by 2002:a17:903:196b:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f54887fee9mr36549555ad.3.1797587825688;
        Fri, 18 Dec 2026 01:57:05 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:05 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:50 +0530
Subject: [PATCH net-next v6 07/10] net: stmmac: qcom-ethqos: share common
 GMAC4 address table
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
Message-Id: <20261218-shikra_ethernet-v6-7-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=4952;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=hHkb45bNfzOQCDvu8hxJQAOd3KqFM8d4EW7Q+YgbKzo=;
 b=YKnHtOXE4ubmhhNUIUuMPpL/eiC6BuiadQFAkqEw2dMlGw1RLDBgFb8BvhdJf/jHnsP389ioF
 awzWeLwuf6TDH0+S7Yjfi/NpXjTTq6ytb9KCVzNYp5oMCidYLgX+eJg
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxv16eVEXA5Pw
 //5FNkb8BBlmU6C7JzsRUgop2ysGgsNpshBkll9ic3cAFuz2XhwtTZnPXMfByGcRWQpOxkQ8gAd
 RCcoXMTFCM7S4+a45lMHr+RGXX5jk5Q=
X-Proofpoint-GUID: fevc8qdgiPhzdiS_Fup3Yya9wDJh3eo9
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b250373 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=koHM5ydvv4bFC7S24qUA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4Ij5HRiHgDZA
 6pHlmIIR8FyB+9c4CoFsfdfJsBjOsiQtehUrAfbazM+VZB7G1RbulLabxqAMlX0TayRn/5KdEnT
 ASVZRhiRuAZ39PHUJjnnlI0JMtt/kxHSOMz54bPJPWV47JJi+cXuI6qPN6N9hBc/mfc1avbM1zE
 klkcfb49RkkudxU0baPsI+CsGcBJdaQIfHDRxMe5f0Y+xiJ93NmlGIIBXdetP8QaopwIllyc18S
 kMmoDU95M1QLWd3aYDa7CNOrifnFJ9HjGaU9sZuyXV98dEX4fBpOcZOaOy2m7BWyF2loFsfMWvU
 fqmrmIq7DM3V0Lhe53scZl9B36Fwx4OX8n/vUYBLRchC5p05Af0PcrculryG1hoiN9QQC7fM93w
 sQB4ezDgtRkf2kTZDxLIV1zbCDGzT9MIZERIWZHpsOqEKUzFgqc8L6h8MNOV9uPV+SZ6Qf3wHox
 +O+nricbGDhWeK59DPw==
X-Proofpoint-ORIG-GUID: fevc8qdgiPhzdiS_Fup3Yya9wDJh3eo9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Several ETHQOS versions use identical GMAC4 DMA and MTL address offsets.
Store the descriptor once and let per-compatible data reference it.

Use its presence, rather than has_emac_ge_3, when passing it to stmmac
core. This keeps address-table ownership independent of the feature
flag.

No functional change intended.

Suggested-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 74 +++++++---------------
 1 file changed, 23 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 48864b9b06ff..d66acc0ecc03 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -100,7 +100,7 @@ struct ethqos_emac_driver_data {
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
-	struct dwmac4_addrs dwmac4_addrs;
+	const struct dwmac4_addrs *dwmac4_addrs;
 	bool needs_sgmii_loopback;
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
@@ -261,6 +261,23 @@ static const struct ethqos_emac_driver_data emac_v2_1_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct dwmac4_addrs ethqos_dwmac4_addrs = {
+	.dma_chan = 0x00008100,
+	.dma_chan_offset = 0x1000,
+	.mtl_chan = 0x00008000,
+	.mtl_chan_offset = 0x1000,
+	.mtl_ets_ctrl = 0x00008010,
+	.mtl_ets_ctrl_offset = 0x1000,
+	.mtl_txq_weight = 0x00008018,
+	.mtl_txq_weight_offset = 0x1000,
+	.mtl_send_slp_cred = 0x0000801c,
+	.mtl_send_slp_cred_offset = 0x1000,
+	.mtl_high_cred = 0x00008020,
+	.mtl_high_cred_offset = 0x1000,
+	.mtl_low_cred = 0x00008024,
+	.mtl_low_cred_offset = 0x1000,
+};
+
 static const struct ethqos_emac_por emac_v3_0_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40c01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642c },
@@ -275,22 +292,7 @@ static const struct ethqos_emac_driver_data emac_v3_0_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v3_0_0_por),
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -311,22 +313,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.link_clk_name = "phyaux",
 	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -335,22 +322,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
 	.ptp_clk_rate = 230400000,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_scmi_setup,
 };
 
@@ -999,8 +971,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	plat_dat->bsp_priv = ethqos;
 	plat_dat->ptp_clk_freq_config = ethqos_ptp_clk_freq_config;
 	plat_dat->core_type = DWMAC_CORE_GMAC4;
-	if (data->has_emac_ge_3)
-		plat_dat->dwmac4_addrs = &data->dwmac4_addrs;
+	if (data->dwmac4_addrs)
+		plat_dat->dwmac4_addrs = data->dwmac4_addrs;
 	plat_dat->pmt = true;
 	if (of_property_read_bool(np, "snps,tso"))
 		plat_dat->flags |= STMMAC_FLAG_TSO_EN;

-- 
2.34.1

