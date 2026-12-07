Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645587;
	b=x2KunkxXlAm36cVkbJUlenXG56CZVFhIDlMGp+z9R6bQnsIsNKBFuQNsOF5McRyXrtnW
	 hCwqM1HPyIoMuS+j51r80jNc31THII1G7Q3rwVe53qLDNF8m6ykMHFpnkLBtiD6tLcGg8
	 Y288A66T6DJIkPcYhPgutzsOrZDN7+BMC509euucosDmIKAR/ctS5uO9N06KhAdw37xRe
	 +TikeJqnDzTQnT/JRgY0EOmxhYcWDd6cpWOtl2vpq5JJKwWr15sGWyOGRFAYNf647Mb6U
	 bFmfZ1BTjGk4uddarXP22tadMbWiNWRC6UttEMovLu4gdSvoTsQ5bj7qGbslwON0jpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
	b=SJiV8lWmjfQI4Z2Eaf29kLS9AYNKemnjPKBWjNXaQpc4ThCIk45/MV2V1XvD9QSmoU4/
	 suk15bN6ABlgDgYvTs5/3sbcNvzU8mOKtErSH8BuPfpiU3xnE9cWB5WbEDH5xXevULk6v
	 lhz3r4PWULd0nYsd9FjvbQ4A3zg4e478eu4jP2JN1T+z4mfoUY2mBZ5ScXN/Gtky+uO6r
	 k+fkHyWgRAFhlq/mCKbP1CDKgBO3F2EYyUBY0w7/Br0WWKYvn8xJcLj7AvfbaHA5Dw7Vm
	 GwvqC4wrmZN217o934jAU2JecWZHjKR42m72r5hsEVIGWnluR+rrXrscNev5+fALsdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vrh6hOSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNa9pFY3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40060606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40060606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vrh6hOSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNa9pFY3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsB5R2889190
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 12:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=; b=Vrh6hOSguzMzM4a6
	8iZo5ZsQyCYEcWD19XTmsd+XeujOiMDu8DF19BUG4qjT5SY7+PBohZm2aN7WxWsk
	C/RGk1r6pJjUdRr7kIfeh03QbPcPcjhhvHKW0JWIbrWWYvRovv/vwr1x68ryyiH3
	re/n21XnHoxvGAwNN1E9WptSA7ewU1Ei6cGlKCs9tuwbizqtEUm+H9xclyDWFWYc
	mA1C+ugYTh3GDvgTuxk5LIYtV08Tvaf/k6ukNlMwcQBcnkytVQaJhtynVip66fBx
	EI6//pGnYszwgUUqUbF/9j7bfQXSOciOFNcp7VwpdZoHruCrIwn8sSaE1xmUihnr
	3vBKkg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf409m4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:13:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso2969813a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645585; x=1797250385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
        b=GNa9pFY3gjU+T9ZI+agTwTXsfoh5yjTGugea6cCbVzrl+WgRbBtP0IayPQWEq0PmRr
         12wIDKUaudTL+v0IdZOgfYOekW+skD8taagxq3XxTy+k8pKSGRd2sjY1x6QXUbIQkPCN
         eCnHakweHwVuPk8omcwxN+/GdqXMDv0v+lJfm5YSSuHKSp5576c6+ojop+VXZkcTJSBL
         ra1DK9yQSG5+n32ZqArPUJPs7acSn1z3qgxWcJbvnXFAOZmGSGJJD6h5CdwLOtL9JwcN
         ui8oVrUVkd7ufmlid6MUlG0Mn5EPUN6Lsw8vL2jIhZbGpWjWH4I1pLPh0HxO7CNGivdW
         z4ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645585; x=1797250385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
        b=w/qECJHfUfMMPxs7W5SB1p/R2i0fw8c6sCwDR7cWNYe8cBeJwP1cb99sHtQV2YSW8P
         fEvro7LkjtX+0sgy7QSRRMfPUzvRoAprtqTn6hQ7k0OA04hNKdG0f/qcRbXTQo/+uenu
         m4Joc+n2Oa6m7M8qP40DRbR0rRKqtrFfShPioQdzkdksHOFIhUcaQ+t6p/E0d3DO8XOk
         gpN9EgpCC6KmIj/S5D8HpGNAXCWF1dwYXUGfg781QNGKfOG3gG+43t4JITG+7Ev8VMBc
         88xgMNO1tqU0qkWL4p81nzV9XeGlazGI+8xa7nm5XDuqBCfbx/8UN9n+9xWVpSkllM48
         dW+Q==
X-Gm-Message-State: AB4q+uEcbr57B245Vk8jClNvkEYNVBOorwYXD+7YAIsiz+w/RFmiBSb1
	yzdWE0YqDpjXGlP8HC8J8wX/AWJl7JfecqsY44yuP8g4rEtnqta5dSFBB/F1KnZ2aLeFaD39v14
	BQxa86MkFufDRNRhrNJagtL3mxTB+R+q2qvk+uSO1hqXmLnSJig7GI84NuhQ=
X-Gm-Gg: AZFdTZfNsU+XBSNvK4DpzY+1MY0StdO75pQj5lmcmEpGN8lFOUMIF8PGbJPxJuQkQQE
	qz3LemOnh1OEPH/Ll2FqEvShEuEqJMT3SZF6pNs8lKdC3rItaKNeIUUs0mIJ3IfmlxjMD9gzbSP
	NXbjWzoRismQPVbbIdUiT+T5LBgI27mrnRoublir8D3xLPBeKrLyfSG2/T8hruFm4RP2dQpJaGF
	jruKgzSB9aVqDIO71VqxvL5hmckjbVzyblyW7R5CrDdLGWavggNHOqmZa7cHs2Z1qWJqIKwLJVu
	WSF0qBiPp+yuFeqAXDrpzmySPzCsPfhEFsflWZXTyJt/BgFF4NmavKwzRRzBMMEUOldlVjf6ZrX
	p/qZ9H+KZp+Lo6rM0z86jh/33/e4QpVFbpUe2Ji5hE9c2mbAzzPGNUHEoTCOdRKbSeSRaelB7fa
	2mq7OWu+x1rVxBzI8OYKObBXd1QT/0ThaZ
X-Received: by 2002:a17:90a:d88f:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b5e069fb97mr9286943a91.54.1796645584739;
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
X-Received: by 2002:a17:90a:d88f:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b5e069fb97mr9286911a91.54.1796645584278;
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:12:46 +0800
Subject: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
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
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=2647;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=FcvqKX1chYU5FLs7cS365kxAn94URHgmLKka7AzInIk=;
 b=sETJYTj5tqmCXP3bNX8+rHY1pDyukFsQIQXU96xiuOHs0/51LuEBDRM3ZcRvPX/jL5MgpCMb2
 jx+Rs3q5OpKB1A3CMyJnq5dq6YJyzBzBdVgq5mIptPy9uGhdbiXa1Qm
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: EnBWbI74D1fmWdjdOheIZl93X-ruEx1p
X-Proofpoint-GUID: EnBWbI74D1fmWdjdOheIZl93X-ruEx1p
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16a2d1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX1R0JnbVqeudz
 7btRbYFpGSR7tR2Ps1J0hDWep8Nz7uEI6Io/aBWTuErHTBhCVbXHg4922A+1oy0vciFINEQRMCF
 7qHVMsyUEt35Mn72QUaisz/5dtEmEVo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX2Eu/wAoALx95
 kAkdizYWI6cSVub64LT9kmX3RSK3RchrCcc32T4vHwxggMK9RDobHatseag2CQOLTmL0UFaPD2J
 CPD5ohlapxQ8IxA8wREWOUTgbdcHgCFRub1b+MJrtZqpm3xu0hy+XnJzNzf1A4fa/Tz04ylCwHy
 H9wzISCCurZL72ay/xgwHvJepf8WU+PR3kmsBVfgMKmWQRuiCZH4UOB7otu7biY3whmVAu+qRyd
 uj++0Mc+HlWq4FO9pCo50Ow6fGoR34otpOqlAksDlPnsIKKa7+wjsrT7GBzqieEiriQ5UtCuPqE
 wG5eRNsbk2YC5R6drqHWtAJsElvRMvHh2h+ts69vx92b94HhmTlBa/3HIOgGaYPH/VmoROyYeSt
 pN3JmOEA9Mv3F0FePz+0u6XB5qeCPIgWdPqAL20Z2NojwtNhzwuRIk1LFPj7W/0sEC1ABZOMfeB
 xOslgXQnglbWeZQgFig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
on subsequent link-up.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..e1c8451d5371 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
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
+	if (priv->hw->dma->reset)
+		return priv->hw->dma->reset(priv->ioaddr);
+
+	return -EINVAL;
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
+		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

