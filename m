Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226923;
	b=v8+in7LyVCfF6zHMfQmNBQzjBsFxVjJ2csYJjkzz2RtirlEU4Ef7/7makSadUxvwDvMq
	 N1MNU/ddH3z2Xjh6M6v04OMUUsuloMy52yy46CKYUqu4yUjUWH+eX0+Vx5fvRUD2/45dJ
	 euzPfov37kN98lUqWPj++/ZH+pCq0Z9gB9ViLgX/lRP9WMdBnkbXUk6YD+ar0nqyPpU+B
	 2rSSzpTEDetMAGoeCq9qGcNmtTmb0CMo4KcqvKM26/ruQ/URNUnCxLTBkPT1iL4KamL7a
	 ISEX+PLrEM3Icfrl1/35IllBlxpoeiEVxGgAwIcqdAi0dnqQ9NqyAFSQdc6oWJwZz6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
	b=U/8AUnvJ2TKVGPL9qFqBhLLhAWnVjdqQm7z9F6hmff84HzVnWExVy/XUbLIACOrQv38T
	 yYnLVemGD4XXGtq2gwcdOWurrbD7qS5DHX8TslFlvOHNJN5eFACFkXek7dq4p+cS+fSyO
	 W9xVnOQPFKe6cwfM9lgtUj5XMiI7/OGgBweo08JVMryN/gS2p+tzx+SMO2WfQmEl/+TIF
	 QWEm8fJM6T408rHRRK4MaajHhSxeSiH3bJsROdAb9T3PTW9v4Gda/D5uR8A5viT164WDo
	 MoJVhc5sowohDUsSLFd48hneBH/Vj6UrYYxmjeW4R2zdHsxi+JDMiXUwA2ht3FFBDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlPylJ0j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HTSJes7V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE41E606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE41E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlPylJ0j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HTSJes7V
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3ew3B965397
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:42:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=; b=HlPylJ0jN0cARkfr
	Y2oW5CVzR3LzHs9kw9OZbPUR526ds6ZU+cFS0mZEVx8bvvfCibd8xXWW1dJtMNT4
	zoD6fe2bVSJXfO4wxTNhE9pdJipn8dd/ZckjZkrUpAs7X0/xxYBDuKyZnRZHkjp3
	nOeXouSuW3L0Mp7A6jC1R8wo2Rqs4H3ypNUjz1Z0YDkE+xdGyIgMxSyHXSsGbOLw
	NfeD0If2T/O4/fPsXKMtu+QyH8w8jCmHAaQxGx/ahpBZWQXyEeTjbaA2wSRiCxnA
	tNw0P25VBwWs//s/UCXK6+/kZIDtRbHzbXwMK7ra47VXFzq0+BIZBCkhf1VRRumA
	6bAu6g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvch5r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:42:02 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso334090a91.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797226921; x=1797831721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
        b=HTSJes7VJ2e5Y9l4y6xtdeMnSzXxtrqFD2TpLQcjBgiOsDpqbU5/9++Qz4DxNtq5ea
         yZKMJCmtG1xhso5vk8g+FyyucyOATZt7HvjKC6gLgc4H/NFa+1lDbpSAB8wzZaHkZwFS
         GsX9G4oeeRB+/N2s/Mzei5GwEKxOkugHEM925Hob9lhaMntm0n2bmC5ueFPvovxCDr4E
         vtVn8hsoOFrSGEgOlWc0fSuHeUW+IFJhVKVCj+qJB/4MkmvEh2d/QcbinInSGf5R96XT
         5SO4qHW4RMCEWSOP5Vcd/20WTJU7tXZG5hN3Eakqv3YuT6iYiobnspvhL9F2dPii8Y3L
         d6SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226921; x=1797831721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGx2eYMgCvPgUHp7otiA7LBzrg99cLRv26P/IbPLYW0=;
        b=zkKjjtIOtyHFQ7MkVeyYHMWuka4U8HS6NfbZwrRVUa6pEJ07t/ws5OwGD5FDhMiwxG
         e3d+gfZRkg0aLKyVAJ3+3Cs0CuZdJzVQCJMzjGQvXt9jaB8fYrHnzwBEOXRQkvSW7VB8
         6odYj10SRyDUTnOfTCiXPIzoQwdNtNpwP7+zMmPXvUGUZmRgsQT4XMHidu7yA3WmJBiN
         Dr4m3oMaF6AzzVUFVXzYkkKs/yG7wevfZd3pjDmi+scaL42Uit9xRh41uIVZSReL9ibk
         aPYtVtjDecGoaA8sCRHOkitiN8rBYPIBdJhAyd9TTQuI0eBNaxUTo81Lgp6S9U7lXUfB
         King==
X-Gm-Message-State: AB4q+uEtLQR0wAxYkR3ocwI4+RfOj8p+v+VoKC7gUG3c0gPmsqGI2Bkb
	Fy3cSIYDPHPAIRtWQere5wIyy7WYAbMIIWe/ovaUVICH1aB5v53tCX89buNaBzsh+khlWFVQPZ8
	Kn2qdHzqwzxmFtHurjY9Crg3wRbhQUfIy7QilYst/dUqlTJ2D/Uj2U/NWFhA=
X-Gm-Gg: AZFdTZcs5ibmSPb0PJdtYdfz86mBWBdpJ/5cReOpLRLW5qQko9hfXsOR19lpzCzENTK
	6a43SLzVbcLpKDcZNiatNvVOnKylQSyhQ5yi9nTE4ZrVdU2ZzrsnHITl8uLl9Mfu5+JwfgyWGe4
	ouzfSeJc7s4RwTZK9zvqWMxmFr3SN3W7S9ZHCUw8ISdk5JY5ReWVaQGJ+AF8SH5V0RD+m7nv3vL
	WRio1WVn8A3R5IiL2lahc8U9B7dcvlflrE9Xg92TEvBZiY0a5SzbH+vj3xA32N4mnbguZK76uNo
	PvfhxIwPNAK9FRRnxp9bsLGRxPCpgFv31vM1Ukq3j7XVSbZWnPWYYE++oeoHrTB7Ds065Ms+y6q
	MvsY124TJOHAxUHZV1rXk7p3z6dz4db1DNenPXlMaXgB9x4EYqRQIe5MywjHYbfLmDIWBergoEz
	rjMauZZA==
X-Received: by 2002:a17:90b:398d:b0:3b3:c00e:bbba with SMTP id 98e67ed59e1d1-3b8dd26a113mr3869180a91.25.1797226921352;
        Sun, 13 Dec 2026 21:42:01 -0800 (PST)
X-Received: by 2002:a17:90b:398d:b0:3b3:c00e:bbba with SMTP id 98e67ed59e1d1-3b8dd26a113mr3869156a91.25.1797226920449;
        Sun, 13 Dec 2026 21:42:00 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45646ac4sm2497786b3a.45.2026.12.13.21.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:42:00 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:41:44 +0800
Subject: [PATCH net v4 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261214-safety_fix-v4-1-46e0555123c9@oss.qualcomm.com>
References: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
In-Reply-To: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797226909; l=3834;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=IuxVrmxI/ceeJ8ebk6BRLyjvJOT2eiPljxwiGILZyxU=;
 b=bRl/Dm7vJHq4j5pFHxAp3jNYp0csf4jUaHfr6+NEQcRYVoiImo9HBZ60wX/huNP8ilJy1sjk5
 6vS133FopFnBWVcGUKKInvV82pR3KOO+tRMFIbTy7r+ZMknCGLx1XZd
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX92LeFQzCF5Qt
 PaqmtWMdo8iR7akZHkKd/70aMwdGGZdioCy0hKcG6fV31FgJkP9TUka/Syi052dyzhMmWFvqDn+
 tEX98if0n96zQRRrgNdYic6x3zwvnLo=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1f81aa cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: FKWzz9FGME3UxOW3z2A2zOg085BLYY4W
X-Proofpoint-GUID: FKWzz9FGME3UxOW3z2A2zOg085BLYY4W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX+PDMhH41/ENb
 UR/LMektRBjk4VgyhRjfTbU8gPkzOh+pAbLqR28PFPfNx6Z6l4jk0OmozZ4cGKYmk+hfn8dTgeG
 TpwKHx/Jym1bOb+5SCXcry4CIrrIeWxjow9pvAq08YyHyyICffPaw9zOfDQDKtuzXEKG46kIbtV
 q5+mwlgFwan0sCI7IMdcLUmV2Vgb638wK69AUAu93JtXR8ViZexmsty2wSyVEAQC02B43drlcn7
 /EtBs3tmkf+tOakt+bOgKzHbog6dZpJri/nbkNxOXgKz22WiTl6ri1r7N9BzM1F2mdoBw496ffM
 xqd9egIMHsspz6uJl1NJcGgGKi8BRQdMBw6Ijp+e0fKR3p/ocvE1MLNKMOWtfLyDTWnVAo7lrKg
 xgOhbG1X/m7HybWMrFLTsljCm/Wnt2Fv8Q4ql4iBS7PbSPejVkFWxhPpZRj1hSK+3Ea8wfC1wX+
 T/azk7zE6T/dJVOrNwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140022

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

