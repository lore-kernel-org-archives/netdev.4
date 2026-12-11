Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977295;
	b=CknVFjrjdpxYan5MVJRY37DRS8H16ekG0LLFDfFPDxW5bzXW9ksIi3RJ98OZAuQr4NLh
	 rfLHPVLXQ8uyjMT6141nQOWW35/+9as66unlEdEUHZ4arOMFfWfLrvXoAcj8eTCEmtxVt
	 W9t1ve0K2lZaLS6Vu1h61CFoC0jC/I1Q0BCUHkTsqPkKKY9VCFGlnxDVGzXed7upk1NeV
	 PmbpiX49g8HBACy5atcx88NhrVYCFtoBC2K58LK/J3KeSKgC9c9y5UIMuZc/MiM5uouod
	 zkCXpwQN2MyOFtrfdX63ogJO3fC4Q6amocFH+eXot6WfgPXULfkX5EPP21AyGFXtSyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
	b=MFSFJJ+gJiwdXQubcSiGTXDo/cDbI53FuV/q/8KGSS4N2Du/4CYUakMsYATQsP4J+CvN
	 UbUx+FFVeqOLkAYoTV948nK/cNFLB0nJcBr+HUt5mkKZH52bC2tng+lQ58gThBiYx/AQD
	 sF44/ram6n+91jd6E3BrYhty9dydlMRKsL4irERZ2hKn+gwrF0FzavkE+wdTqSlxjYDv3
	 U0IDncTYw0yDNnfLsniGGBdvMl6cSzr7o8k6IqUuSPpMGJnKUFwMR/B5Wa/Amn4lNgWhN
	 fXG+fyCSLVyiyd8o2j3a/sAa92Eyxx8YGZtFFUqKys55esLPb1NvrtFyq1kY+DyOE2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fq/z0w06";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aRtePvTt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00E8606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00E8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq/z0w06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aRtePvTt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ufw02576906
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:21:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=; b=fq/z0w06JTyewcKa
	ZG9WWbKrqSTkmUzg97jCW8lXrtc39cVz4J/eTtN4OQxuj11usgFAduKaagfccwpj
	ZP6Uakz2oOhs8HPY87aUH1SKjT5BOlCd3qit4tXqbMenT2OtPAOUouwl8xSIqa3I
	umMFGRPKoVK91Uki1PJH4VrirOdYm4bbIQEfyVJLJukS8U7asU+GCsCcIItTpNkR
	nKdohioNvJ7YVfPJqqnU29b5dKf0UYcNtYEgJA61dD4XwUxTVGYwVzA9q1Y87cM7
	g0iRAPce1Fy5GVsQQPWQR9aFhcNbuwAMxJQTDlaG5wPnHcNgyFsC0hJ5B8O75+KV
	TsbmlQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htj4rr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:21:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso10760505ad.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977292; x=1797582092; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
        b=aRtePvTt6TdkFcz+IuRc9u8n/MKJh3ReRnj4Ltpt6YpO7hIweU/aR6gDD0fMx76rEy
         2akJG18LlLgCfhlR1HDufYGjB+Jn3g7shWJRdckou3uqQKoUPchtxfDjGlILtO+rp+IJ
         xp3mWYO/MPSG4GVWqqJ9VH2OlVRZMq/IgdJF3uhXxeE6UGDVdeOhnQDhZVWcOfJMJSNF
         sv+ngVrI/JT/3WndBzKCSpjeqsCQWaqhD7Cwz3vb27PpKzBzvXMlwn+Qq1bQqsVE1d0i
         VS2FMqELIA3iEeaYEKVFlJux5OPKhSJKutI0lumNqEuh9owTlXXCVyCSCN6FMEn6kwVh
         x6Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977292; x=1797582092;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
        b=CRShaddhFojU5pxuEcppcJY6kfy00bRZzCepHWsbqLxe4tqCImcPZ+mA7ocks/RHld
         AhPWEAeJkKzW+yesD8nRO/V0DH2W1gN7HEWsvfuzn5k+pY8TgDButG5JQ2zLwLW1kD8T
         cKepxVCXuIu4TRKjWNS3kDlPCBfgwusRMEm7zqchlXhM4AgObhMARCW9gupKnJbDUtgs
         y5H/KxyDFRk7Fya7dtsLHo3IQmASr01BRjM8bY8Nng/1zrVUWSvG/pDAKp0OWiwL8qAD
         ufwdhC8Iicfy+460zeX/LQi+j6QVknv5FwzEORxzSXs4hdskhjhQOQ+rmWFE1FOXvrkm
         Vr5Q==
X-Gm-Message-State: AB4q+uERqB4cKiEz4N7KpDyW94cUU1wpPCzHlWyODojawEwCOOC0xQL5
	K9/fcYLEOkcYnDyi9rNTVFPRCDpg1OZ1KsdPxrOVrdpdPri3Ho6bFzHOO+uZ4fK9RThQMN8aA+7
	Qlr/OlxtDfP8OcINPU/UEB9KIX7TqPRygZMD5K7vAJya00h7oimbC4unCrEY=
X-Gm-Gg: AZFdTZfFNmeNunDn8nFKZbnSQvJhHfhRdRe9ORc7vSpOOt8J4A/IQICfDDlYceCeoXz
	99o/ww+PF1e7Jhhy/kHiLEOdI1L7f1apwbjVmFrkTV/yFX6/EuDxs5NArGpu8greNdN3cZJZSFP
	xc9BZEdh+OnE0dCGx1CIAbuXgO+WFE1fx6HnoSdEEF06zHfRDAyheJJqDxh6HGBcjKwF1LB5inJ
	hAru8vHdRsG4jqwQFiB1Myo5XwDPGFC6FE1CQ0EmQbNt5AUHx1LA78MQ6IaTSY6tug8pQkuHKiK
	yRMmpp/unNRk8SidI9W6+HhBollCVR9XL6ZU6T4kXjxeEegcxcNgIe4erwVOqawkRmp4uT2etVj
	IGvkfrskq6gt1vX3uRgbcwNqkiGG+AhhO/YBQITmRs/1nFLhybOjuKHSfr23Ih6hlJ9XUJqsWQ7
	rWA5fU7w==
X-Received: by 2002:a17:903:3708:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f47bb20719mr21973915ad.49.1796977292494;
        Fri, 11 Dec 2026 00:21:32 -0800 (PST)
X-Received: by 2002:a17:903:3708:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f47bb20719mr21973765ad.49.1796977291971;
        Fri, 11 Dec 2026 00:21:31 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ae52asm11764615ad.66.2026.12.11.00.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:21:31 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:21:12 +0800
Subject: [PATCH net v3 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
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
Message-Id: <20261211-safety_fix-v3-1-b083bfdba935@oss.qualcomm.com>
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
In-Reply-To: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977279; l=2641;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=OlFFgokJB2gP0Eta6VsOf+if33xfSLQrA5NPzgGk1iY=;
 b=Cm7QahEMe+YwXEguyCQCWZAJiOdqpntMvItLhAvp1O6xneM7DLEvoIp6yjRYXcgOit9hJPsWr
 R4kD1FvFuZUD2q5EwFopwydU4XMJxcsXZ6C4DNt4neo8ErC+DH2nFXE
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX+VyRdw/oAkE9
 r1AoAW5UedP4re1WXKXJhDZxwKcsHvKpt5Qo1PsYt4DFY0jE2AYnARFpnWW5KGAJFO/VANUXB5V
 ITYi9t7uTkQj4gj6bVgAnsfiXuBBQAGz8Z6U7E5sffGThGm0oK5DSv2swXZhH85YKjEM/6u7NVt
 X0CGMx0LeD78ehqWdrWK7glz9sniG8KmThmEs+/dqxwEsJF9k2r49fCJH8Ahd6XLdkObJpj8xh5
 9VQOPAZLXWUXqr80i8gR+ggxh3vJP557L8N3yTW/eYWizW2jupfUISrJybcvdLmv/bFRNCJDUd7
 nJ+iWQ9RXx5DSaCVdMfUNGQtgaOpnxvj3Ww5sy2552diX6NKtyCsPtQu33ugnOI2lMHHBYlcVvz
 TTNdoTXKU/B3302xAHBgTjo8OrapWQr3EtmZ9SHHmofppjbj8yAUzvLIsGxyi/hCNLpMcPTqVpZ
 n6yFiAkGotP0/R23bfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX4xmQKaFyY7H6
 KVwr69fCrsmrTzo2iO+iIbQic1ISgDN0zfdDULsD3kleza7bLdHZsImRk3K4CGB2OFS9bAHmku/
 XxlRrNuDMO1RSTOnJ+l7PpT37B8fmeE=
X-Proofpoint-ORIG-GUID: Q1A6Hss8N73Cd0KyQr-gP3H3EdZsmq_j
X-Proofpoint-GUID: Q1A6Hss8N73Cd0KyQr-gP3H3EdZsmq_j
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bb28d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_mac_finish_serdes()
via the mac_finish callback on subsequent phylink_start() sequence.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..dbd3b53b31c8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+
+	return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +967,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

