Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977288;
	b=Sr9k3D59pWGLHFZFMLUkCemB18XM5vLYMRxjEpIK6LhFAwt1CyFlEECxIBJzxhqiOJe0
	 BIjt2s7HJRuhn0uaZcBi3tZcW47k5oRYX/PXupVbbx6MxlLNKQbVGPyoj6iwyz3QmT59T
	 hBuQxMRsZaKk5nTSBMiX6bqtt+aD854CmVpBG1DSpAj1yM53Us09FwPf7wW7x2ehOQaXn
	 t9bSEODXyNe7AWFCRwyxrbsT3kq5/ZYbQ9cVIdbKU9KOfBZUjMV21HLpkQ9C5Ohe6CUTs
	 atOsmMbbobtcopo9UyASsMSZ27itI1ohuJxxVPqNwiRtfAtO3JQzlpQzUv4QAMs2V0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/tI3LiVS57xaRV44wAI/km3yKJ7s7dQtDkCaWUUF7UQ=;
	b=hUmT1H9Sc0PPa0/f/lKkW+h2UB2ycheoRMtvDKvKjxrmx+dXpOTtkZCqk3kT4yoaDqq0
	 S0wdiIWV/KrY0/Gc+1vjmGadgLrtIqmG1pilBoOnHRIBHhGGJdW0/PNpKC3ARYKQ1dxw4
	 dBhY48avRGw4vOdYpVCFzkv2f++ElI4qiNB+dDoX86MDJKxS3w/6qO4dfOPjzdKmnEFUA
	 zWB6P4Jcz5JVIfkga38Zu7PE81e0ETDsVLV2OjCk1OgQsPcqY3bLMbgr97xRKOi0y9Eo+
	 sWiXdYBliNXRSlHf9I2NDUe+udMi9cifdaTQ6osx6D8mSFJMRdMAdE148O2NT+tBv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Oqm/WYM8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsmgjcL9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6B4606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oqm/WYM8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsmgjcL9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u5tl1847410
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:21:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/tI3LiVS57xaRV44wAI/km
	3yKJ7s7dQtDkCaWUUF7UQ=; b=Oqm/WYM8I/dDVadSFQSGAK3o7o3gmxtKiDCQaB
	yDggR7CfHd7vSVsbwTOPcgAfej9ZjIOaGIcaPhfsNQlwSG71Co+AuIqRjCnEaYGe
	vHTm+ByHGnjW+yWbRWZe41E0VZ07Ja+YyMZvwQUZSwd66bssknV594u/F8slZytw
	CA2rTTEYoTdDDGBTqMUUdf/7/lQZ4YbpFmhPtQ4K7SI4BsmP8rm4KgxO0YnF7wAg
	g/tpOBIQx6r18sg8oeFkwmhG2QyZJy4GdMh8x385+IsnEqLoP9NmVB9saPL2sR8y
	tdREzogpm91Ce+tR21RGoVInabUZI1yETnzSZVwcymEjLh+Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9h09-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:21:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso400304a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977287; x=1797582087; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/tI3LiVS57xaRV44wAI/km3yKJ7s7dQtDkCaWUUF7UQ=;
        b=VsmgjcL9R1AKuTq57lbP2sdQs77huiUaCxReE0fTL5/L/dMJh5VvHmwpK3Iynr4ZSo
         LeuLfoFMuSEB4qJMmyq8awg/3tQmvctHPEGxY85eqKnE9TAAfmb0OdBdQwBkR3xKimP3
         kIaCE9zPk+RagaKQjHL6R8Ug5vZlwA9T2V1Xv5ZE4pnqDJStsQcidqREBh1VcFcEF2y0
         yAyNMGvAVD2Y9bmGKVzgPxGpcsEXPMvWvAY4UK/vqFPvcP/wlckBqWjg88WNSSuqGC29
         CWhknBTfxjlh5kEJ1XTMCF2L+hGpm1MJAKvHofYaLbbyRC44S/O3n7NGOH3plQkAGVpd
         JFuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977287; x=1797582087;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/tI3LiVS57xaRV44wAI/km3yKJ7s7dQtDkCaWUUF7UQ=;
        b=JfJOvaKdMYG83MkudPS9cFYTysy0weeruhCTaX6rs+s7Yr9RJezpXgUwulscG+ZuzD
         zlThjrfsRw7WWNFaongiivRtxeAicV0JA8CBNWpYeh78HLNefGu0LAm7RITzs9EzJDlQ
         H9+8o6jstjqrsrXXfkbfxGlaeuaM0CNBY3xlpNg/PktBXlBxzYBxO+qJoijU0uErQXhA
         BmZolpk+dVZlRBJNWkkdp097yvor3aOH1c+zOXkedGU7+GXeBmYi62MrdZ4GnYK7p2f6
         9yFHgdPauOmenTBAfx5ka0yOEejxSGvtUrY/RTh3OMsje2l1wn5zVtGhfI3JH5QZKqku
         bP7w==
X-Gm-Message-State: AB4q+uGaNJZP3YX06zyNPwazc4xFMbUDsvokREd9Fh9+DuCSOUpquop9
	M0zy4awzPfKeZ93HOs+tL3VWM3LoBI3cHzIyJbsyoXHcX3BRZ3B5MAFwHaOemJlGGIRwiY2EpJl
	4vKfZqaM5tBDzvm9CuR4c9vKrgDToEvILJs4ijkinmSNWDtv5jrel3LL95Qg=
X-Gm-Gg: AZFdTZeAdd+sCZrjM7qztIlNuoco5p7aU4SJ8kfJOx+aVM/6UkNN08Tb5VhVPdhbjMu
	M+V2aoTrOjhKErVPe6Fhp4xrJ2JCmqDf+NaX1OIIy51tEr++Tjb1ZniAtfiP1hS/hMpxKMfupTw
	WLsm4ieyKN1TJQ7qdTf9MmRKFteDszPCtwzVzNYshRfWZAMwJuZ2BDV45M6AMMiXXwyvvn6+6kn
	U4/FVbzyrmAK1Pztzkr5Q6npDAKu6WQOmTK3w4gkjUi/qKZ6DZBUiZuMUj0zimZyns57zE7wGJr
	J/xQnJphIszPD3NpUGFr876rEUcLH+kII+COuk4Z6uLe1dJcBB5KT1YKUI75iucvI8h90R5TQc7
	d8+yJkmy2qff0PsY4NtPM5zuOQUsPASyPZGP4748OiGsGKBlwCCZRh76AvQGrgqkVz4FcbjzPtC
	hktF94vQ==
X-Received: by 2002:a17:90b:380f:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b8c2f2709fmr622894a91.10.1796977286424;
        Fri, 11 Dec 2026 00:21:26 -0800 (PST)
X-Received: by 2002:a17:90b:380f:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b8c2f2709fmr622859a91.10.1796977285728;
        Fri, 11 Dec 2026 00:21:25 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ae52asm11764615ad.66.2026.12.11.00.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:21:25 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v3 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Fri, 11 Dec 2026 16:21:11 +0800
Message-Id: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHeyG2sC/23NTQ6CMBAF4KuYri3pnwiuvIcxBspUaoRqWxoJ4
 e6W6gITNy+Zl5lvJuTAanDosJmQhaCdNn0c+HaDZFv1V8C6iTNihOU0BnaVAj9elH5hrmrCaU3
 UrihRPHhYiHXCTqgHj86f0g31DaRfmGWt1c4bO6aXgablr75f64FigpUqoJGMKyHk0TiXPYfqL
 k3XZTGSH9haKH8EFgUhKCtoCU0O6o8wz/MbChb2FwQBAAA=
X-Change-ID: 20261202-safety_fix-3fb031b0f589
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977279; l=5169;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=wblUHdic0Fh1GoNJWBppkLTyHLHLxe8v9bHKxzvHGtE=;
 b=0b332E7OFqGbe9Eav2+idiw4HH5Ks00GuZVg60b11dh5jD2C2jilu1pvtHtY30XmkPiBdCbWt
 ut6czNlwA12AAH/qsh2k5Zvqp+uwY8nv2+0yYTzxFgorA9utp69aGqp
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX5fx+0T4dIuNL
 ciP3dt5Ginn7EqS0dYzzlZT1vME7LRnVMGo1oz7eZVWep7A6DsI5I1dc7q1LCK0y3serC4tmewa
 UNzZZg9KKFnTTmk9S3yY8MxOv4iDb3c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX3vgjv/eJGCuQ
 BkocaomSXcTJxIWyo5/6mvMIK6A0EzNGF8RkwaZ0UyybOiCDVlfqBtKsuizlIr75W1EyuYz6nG0
 POV6M5vQq6xmYTSW4+pjysSUkMVZHSPrBazVYXN+otDcCDrD/41m/bxqnqR0KWEBB/VuicyzZNd
 45KxbL4uCDLXS0ETANH432kQSw++WV03jixU5hTB93Pnha12tfjO6Zq/KXevNg/xO7ziOnbtK7K
 20N+XZOi3q/Nzd4keYhFLy5PFSOe8EfXlOusInvV/760reP93KtYGYYsJMu6YqHpjo6ROVLUS68
 hMzzaI05ctxyKF5WTJ7n1A+tkgLGSXgq6bxtUWe5P29IyxTMYmBPWJu9P0iPc//2Q1mbJz++Mj0
 zD7B3HDdRPqIQVadoUKjpP2IyhhcYubDrVEICUu0zBj0vLo8G5KnRlrwHcjQzA1dDpL9RQEpDlR
 ECP693v4HU/qd9q6kDQ==
X-Proofpoint-ORIG-GUID: SQbzua_nmHOEpJ2W99d1yl2-a_PTFL-a
X-Proofpoint-GUID: SQbzua_nmHOEpJ2W99d1yl2-a_PTFL-a
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bb287 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=P-IC7800AAAA:8 a=J1Y8HTJGAAAA:8
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8 a=8b9GpE9nAAAA:8
 a=meVymXHHAAAA:8 a=PHq6YzTAAAAA:8 a=COk6AnOGAAAA:8 a=phlkwaE_AAAA:8
 a=JfrnYn6hAAAA:8 a=98GRDTgOW1eaCSEXrjUA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=y1Q9-5lHfBjTkpIzbSAN:22 a=T3LWEMljR5ZiDmsYVIUa:22 a=2JgSa4NbpEOStq-L5dxp:22
 a=ZKzU8r6zoKMcqsNulkmm:22 a=TjNXssC_j7lpFel5tvFf:22 a=uKTQOUHymn4LaG7oTSIC:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033

This series contains 2 patches, both fixing regressions introduced by commit
5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ"), which
added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a functional
safety error, stmmac_reset_subtask() performs dev_close()/dev_open(). During
dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open() calls
stmmac_reset() shortly after serdes_powerup(), the external PHY has not yet
recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the DMA
soft reset hangs. The fix registers a fix_soc_reset hook that enables SGMII
TX-to-RX loopback before each DMA reset, providing an internal clock reference
independent of the external PHY. The loopback is cleared on subsequent link
start via mac_finish().

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ storm on
the dedicated safety IRQ line. The XGMAC MAC fault hardware interrupt is
enabled by default at power-on and stale status accumulates during boot. When
stmmac_open() registers the safety IRQ, the interrupt fires immediately. On
PREEMPT_RT, ifconfig is preempted repeatedly by the safety IRQ handler looping
through stmmac_global_err() -> stmmac_reset_subtask() -> dev_close()/dev_open()
again, leading to RCU stalls and a watchdog crash. The fix masks all FuSa
interrupt enables and drains stale status registers in stmmac_hw_setup() before
IRQ registration, and re-enables them after link is established.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v3:
- Update commit message for both patches with detail changes
- Add disable and drain logic for dwmac5_safety_feat_config()
- Add XGMAC_DCEIE back
- Add a IRQ-safe spinlock to serializing safety status registers
  accessing to avoid race between draining and hwirq safety reading
- Move safety config call before phylink_start() to avoid safety being
  re-enabled before IRQ registration.
- Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com

Changes in v2:
- Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
  the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
  parity checkers for XGMAC ASP 0x2")
- Change in patch 1:
  1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
     dereferencing priv->hw->dma->reset
  2. Remove plat_dat->core_type check before assigning the fix_soc_reset
     callback
- Change in patch 2:
  1. Change error status clear to be based on RCWE
  2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
     XGMAC_RXFCEIE enable on mrxfee
  3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
  4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
     enable path
  5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
     but all-zero
  6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
     ensures no spurious IRQ fires before requesting irq
  7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
     asp = 0x4 to align with enable path
- Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com

To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Clark Williams <clrkwllms@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
To: Russell King <linux@armlinux.org.uk>
To: Serge Semin <fancer.lancer@gmail.com>
To: Suraj Jaiswal <quic_jsuraj@quicinc.com>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rt-devel@lists.linux.dev

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  17 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  36 ++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 119 ++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  68 ++++++++----
 include/linux/stmmac.h                             |   1 +
 7 files changed, 212 insertions(+), 41 deletions(-)
---
base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

