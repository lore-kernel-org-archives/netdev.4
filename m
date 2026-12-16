Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403114;
	b=R1Q5f93GaGiuHt+NPglrMn6n6iVyGYpdXa6Sjc77svIQfNTIWHJMCM8UmDNVNp6mRx4w
	 yXmqmhIGLRjWN4Ez+FWp/+/jTj6jvBA5azVfazMiZR3QmIUQrv9Ka8DpGwr52WsOlFL4/
	 CavLvmonChPmociUB97+bOwmD/QkEFsp6izaecyJoyesVZzZ3jOBGiAlE2OIp9SqGuL82
	 HP89DUxpjz0sOCuZwTcNZrMrLJoNOZwkH+xErJNogBOQ/K7zBCPlmNKC5aJYEGxAC1Gk9
	 3JmGAphqkhruxjlMHxdejowsiRRUyA84cZecei+dWdecxVXg+d7r1kS1gP7EBoDba4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
	b=V72HzHyuzarsqK3EiIw2tKPbAXqTvK+qEu8SskeQw2IbHVyOQzQ7DjwbnluLL5QnY2H+
	 W09Z5jRpVVPiIkZAWw1dQVvtW7rQNNuzmOhT3PxjorUzzGb1M3ilBxho8ArLygYGq6xpT
	 15hKhLXJGG9Sun97rruQ2kcTRqvl4CBh8x8/UXbFXeCS/0GXe6RPs7YlvPpqSdc/ucI9t
	 JFb6QNPygMTmt15KtRH/GJfHVFpBcB1e0XbEBTazRjh3wu5UAuLdBL1HezGPuBhhXZLng
	 EjuXeR3z+Ob8Gjzi3AGETVCqxPjEA1EVyCL9L0pNNcORCxBfmtbCW2hi1yHfYjnB/zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMJZ5y32;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wwg25fwM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0122C606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0122C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMJZ5y32;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wwg25fwM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bUqw088942
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:38:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=; b=JMJZ5y32cmJN2IDR
	5qnrzK1QYIg/WrCT7Jj4KvypNXnHO206bHJGNfYt/TaZ+jc700071Zz+mDchTkFE
	iwSodvx+2QzwtPrwEpJwHJlW9TIHpGJQkgGOJZH/pBHesszdGrfZskGPzLn4jOth
	JDGTS66b1j73qvPiuLQmHMZakrxRg3ZSY7sdrOjBURPUM7yeyN5Q9MiE9T6+GvYZ
	MjrsiOV8pZICctWKMu5CMINqRvDMfz+Dq2FcP1MIhJMlGZ2A7H2Km+DK0MLyJeWR
	NoQsQupLsVoMd8WXG2/q5oNFoXqtE7sdaMY5gVBuDLn3gctneBT7nwCv+LXO667f
	e/2Kcw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvj782-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:38:32 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f95aadso18368675ad.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797403112; x=1798007912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
        b=Wwg25fwMmFJst2CSL6Y+lxwBMiGsOQuG7H5ncjs0Rtdzw262iAPJFP3DMV2RLmdNmb
         KpL86DhDOJd9bjwlhhTa1tvN9r2Cyq6pce9/kWndmCUPWey3Zm6rLWqQaYj4nXC4gEDF
         EKKXlMuAf2ejs+NLwXU1vMz18+pLh8RZS1zYRDea+8rbu/z20xxeeA0sNkjSOwz8q42f
         a+TO2eaoZm63ZY/OyPSjo7S8t0tA6cgAOx7lWkUqkhhISFRHMuh8GmWDVQXwcjBax6GQ
         /T74NrbC34XPa32pecVTtR4K8Lg8Kv61152R9zn3UelhQ8Jzh6uiVcLg5ZwN8T8gTFUb
         9qhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403112; x=1798007912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
        b=2alflYhhMOnH/NelW2lASpTr0u18q2bkKXKoIZK7Eq8W6l7ijMH+Rr8NgHId2HQA23
         lzOMs7mkcEfcUaxJ420ELBkE0cO+q/oVU3D9DUdRniaMcXi1bNbiywzq/7l5R03V31xH
         X2XNKQBIa3OEgvu+/yI3Pna88cFgLckh9/S35SPvjxsDOAk7hYvdIeSJ6oE8wp+NtDc8
         +2CvI5dq26evObFyfCV05Pb5tkhcOr9c0yGkRATS+8W3vFYqK+WXb0p/uRaRMSJsXqf0
         Ik85pua7RwVRbYGk4+V3cqM05JthpsHfnouQ6nsNC+UCJiY5PLez3zewEAYupNgbO4hr
         UEOA==
X-Gm-Message-State: AB4q+uGIU1/Ve+3tCtGwOwh2U7bqSLggz9oD+yEd9xXMI2C2KdaaHAo0
	OggOCS3GteTzI3B0v9NAodeULqbA8cBoTQ21wpEGblfv8gTz7b3tUZVy4sVBhfSUVPlxyGP0j1h
	9Ms0ImgbhxBUhFLki494nulMaLUfrWlvxJa9MzqTEi9rgaFSA8ksoQD/817I=
X-Gm-Gg: AZFdTZfkgvTjS4r7JRorvTj+vJhnp9hhZL6OO+sFUVafzeR7hSLIMTL2p67gJrCZhpf
	VZbLtqe3W7zDZHx3CVJKlSDPTsywuVYqpB+0dF7h8nYcVR7h9Z84vJBOIHu5DPo5/7ZNGmU8FOR
	vV+YoCkRZEGbPnweZ7upmeeoOVZQIaQTMlmYcD3cC50vPr+pI8ykqmIe7sJjxTHXiXzCxRs18Mu
	HKzZhL6LbuF8IrMiONXRnYGEhWstb7w1UGiK92shdomL1OUfnrLeoapjBFEYDTN2Gnz+PWtOJsV
	6Xhzp3Ok+hIKCAK/zTNWe9ksbbPUr/3gVKvUpQ2OsKnSNqx1yeNFbLasrcT96jKKye2Mxyj96pE
	OfBJy/F3KiQE2Ex2aPI7vqamdgZAGJ+YYaCI6u7eQhVkBMmL0SmcNS7E9nLwGYJkSaamoEIu/Ks
	T1nOPC9XmzGIVwCmjY
X-Received: by 2002:a17:902:e84a:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f529b3ca3bmr7263745ad.33.1797403111898;
        Tue, 15 Dec 2026 22:38:31 -0800 (PST)
X-Received: by 2002:a17:902:e84a:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f529b3ca3bmr7263475ad.33.1797403111369;
        Tue, 15 Dec 2026 22:38:31 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm14776425ad.76.2026.12.15.22.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:38:31 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:38:12 +0800
Subject: [PATCH net v5 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com>
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
In-Reply-To: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        lorenzo.bianconi@oss.qualcomm.com,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797403098; l=3834;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=IuxVrmxI/ceeJ8ebk6BRLyjvJOT2eiPljxwiGILZyxU=;
 b=3ukMbRZImWCkoMKgBNt0PkE5Svi+Iz5bKR9ib63IMbFW0zronByfx5RQAHGRFNBSMaXXlpec0
 pgtioYoL2CBDI5M+f/UvJ2RD2QVJhmZtJh5wM6DIcXx26HgkAQg5lxb
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX5tV+uriwNZhb
 YX2HrzMQCLRe/ZOTaAm7r0QUKDwSNwBV9eOpI+PEIknPkNeTXtzq2sPwOe6VEwb9jsN36n/Tph5
 SyZcaR2C7AC+jFGKw4nsyBFbcw/qOmQ=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2231e8 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 6WS6qZ-nvML0JjuzVWzh7dSlFTB9e8Hc
X-Proofpoint-GUID: 6WS6qZ-nvML0JjuzVWzh7dSlFTB9e8Hc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX1OwzpjLOqt1n
 fWDjBBeBeszBtQc7ZS1Btkwxh1lHemuCNcIc97qxUhTo8OBFG8+K5wHuChV6htgvj813CkMFuK0
 3YWfuQi9RQBBUAM0iuik9d1gToy2xLwVl3XEBHRRfyxy0mfyeehUD5EJCW8AqZH2uhw4WpPL3Ub
 iLsYMzXYZDtwS4hFXOYVQ4oaMzd6QU2SkjTKUOKQXC9GKr7GGOwWOrPXqIUFR3P//ZBNGhadCA4
 G6ev/qyXRUM+pTkxhnJ9qVbLufFfzhTK92XjwtCbguF9FkqlZn0I5whrQakCXUeHK5gaoLBN48n
 karFUE8vcfgscxxNIlsjguReYB3w+4SVStiqfphhQAUuuR9qTf9dD2RZZwwuBwTPGwnkSqOUMAu
 wH/FzK/qUSD+Yn/x7Tuqy4qUty+OVoTpr/CKtsxenN8jAoUItzU19ccUtmmvYAXcEFxd6MiHBF2
 MVBwmWlULpUqK7BIegA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160026

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
and function clock enable), and performing the pre-reset check in
stmmac_reset() before the actual DMA reset in stmmac core.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 15 +++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c              |  3 +++
 include/linux/stmmac.h                                  |  1 +
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..6596b5b9d74c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +965,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..bfbbfa2aa0dc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..d01ab35bc712 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1

