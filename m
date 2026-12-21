Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839363;
	b=pL+17pI0EtG4TqhZyb7Axbx4cxqndOA9QPze5JPVwhCntmJVrUU2UxAW5wvlMeqKAqM9
	 8uRDyTgmZ4Ncu5OpbSUXxeRvMYlxMrzKtJ7NiEOcXWI/KP2KpepAqEBw5N6uVPpiH4z6W
	 AIr1E4PNGUbyczxhgv6QMmCyWCShlkqJhRaviiqSPgIQgZnx75Ux+CVgH8Of4JvLx5N59
	 NrgFheAkBRVZmzTMDhqCboW+8FntFjTwCJw18stNsc8mVSzPTc4jL66S8paFw3Prbly2M
	 xtfT3+kSv38DkLBsquGw6GRUrsc7mTtViuwcxIolh+l9Bhfx09098P7EUg9rCvQ2hhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=;
	b=g4O6xo2feOvSQ1+NJwrTNKw3LRVIH15PGPZ0ebXL75h06Wu5FdmraG9/feZD7qhUjInL
	 Kf00TwdSQWUoR1dYGAPB/tWGD9UHZTf37nfTYpf43cBgz6+CY9MGk0mBqD9TCKt9mHgE8
	 1U9cuUeVg0yhziaLR3aKWFOEo68NJTmMRWLBDSEXybgq1WGPwkRWduSx3wvnfdC947loi
	 u8vaSfByJQ26hnx2W1eQNCdWJV0QNVqbyRColjLRIh23Yr6FoEj4MD6URQSB1U0XtGjhX
	 P/MeYMcURX7QXZnub97UNofSv9Pn3SaJmAkEB4ZccBRMFpm0kvo1SO04JnBysoUOrEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEfgopRs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afkT7wp+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1F6606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1F6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEfgopRs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afkT7wp+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6hSWe2269147
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:49:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=80p85NRv4zWCutk/9nyNLZ
	RhoONsU3FxUONFFYZ6uyI=; b=LEfgopRsAUle8bA4fElqgUtctY+tZo0h0OVQNl
	KaZOfOfakue+j7MZfDge69/C4OUsA9c+bF8hYfp2UhqC1PcjBa0TwDNWQG/YGue8
	ZvM/vMy2bvhCrZGrEZduD2SgDxMH4bVorY86DrHY97aOp19rmfCIVexporlJQfXw
	6PMTIMk5BxklzteAX79k/nM7ioSCxMHjnor3H/JEeRqyiMAjoDR3kn68XVUGAF9e
	hHz+OYV6SxeC4V0uxiv829bUDTeFNU+Y5+nAyVv2/zzz9rAKnF7jx8OScKgPfSDZ
	1gSS9957yRdlFTXcC2KH1ELCIoaSM/2RCZmTWuz8FtpzAxwg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jr6sd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:49:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f56acfa90eso30017885ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 23:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839362; x=1798444162; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=;
        b=afkT7wp+i5jTMkqPB6kfL8gzkdnPIQp6JhQf9K83kgk05MjY4zU/0mc1FM1nD3BAig
         DaTa8e0NYlVohRcc0rlvDo/cjh2gwrjb6w5Tev41KBl5awQ3LJF12oL9DWNDQrEEbUrw
         bDwkQxiG+Zy8JNWBmNrC4zvRVLWTC8lj0CGMpgXkYyrrDKPrrAzA00TzhvMsfpI+jrLl
         6Bne2pAzEB5cpndc9Lxx23RMMXHNc3hHaYI3Yc1vzG3atQNXAYTIz2bKdHnbi8crQ7zh
         a0J998LWIglHjF5uT+Dr0eTJzC8dO/iycXqgtAu063FgTVNUMBRsp2H7sy0NJ/T+++Nf
         2oXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839362; x=1798444162;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=;
        b=ysSSoqwhP4HT+rPka6Hj+Gbs8mPz66MpfX/468XbYDUhS2WfjSuxDQYvJi3sckdL88
         dRb99H0Z26c6fR/o2zzhAPxBqVCeKUCGeqxjEw8uGDAUaXhC7EGMI3KapHah/I9TDxZn
         tib4gtTCUD75KtV96/gZCydoPPV9yb19ojJFM40xastJHROiIW4sERrZYchHtT7zYsms
         mrF6ml3cC70rEBFaGwJ5u9LuQ285Qd7HU7Di79m7bZzkzZBt5M8f7Eb3j+JR2aB1iRlu
         RtJ4nzX+YQC0g0S50UjUIkvYDPZ+t3CJbt//1qj9HdsU03g76Gj0Km0F8r2mY0nVy2AL
         XvjQ==
X-Gm-Message-State: AB4q+uG6M1GoIwX+F9WwVEwZMWXYa0ADcKEyg4AQ0xBYirbsOfqeG5F4
	iWPdKqLhcMzsrRYjXUrfanZQZBzhtBjGelQ2Wbgyl01Z8am+zYoCEJl5eHNbpoqGU8O8pU3iAvU
	VH0LquHUAvvG6zmVz8ZJbZGpfejksDdEDDaHbm8kAC7AdZsLE6Qtq6A+vLIc=
X-Gm-Gg: AZFdTZd3P4DqBKk1urLStwJx8fZrTCXx7c2aHwH1Q+jFh3VCE1yYd0sfZ489yzjXuqU
	xZwMN0YoGbKJq8UIz/ynttS2jRjXC+c3oZvbKuRiSf+/WBKSUCHynwjIvnNzvoti2w5OOB7TYeI
	KzudCldxAgXgyPruEvSXMDgwpN5JAG/JXxjobdh3ew1lV/Lv5sv7C1wlpvydBsPo4naRISn6S5o
	w/gJ3cpPym70PWCKPTWW5qERvuZkGsdWElKmc9fPq24q73dEecjhEySf2SqYsNee0DIU8HLxFvl
	Hz5OqNwW/6gBjZNXf/OiXoplaTer/MFXrstCOkoR7877MWhYHagyVXS2cByvUz5CUEmzGw/9YwB
	pq8ZaaWXm1RM0nvTv2Je1zKEssvwjXp/cuEvQ/YatERObtk1tpe0UKydhRLfDMsDCj0yYxXS4sH
	kq+m7ntxzR+ZEcmQBo
X-Received: by 2002:a17:902:ec84:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f741d6263amr11981525ad.29.1797839361581;
        Sun, 20 Dec 2026 23:49:21 -0800 (PST)
X-Received: by 2002:a17:902:ec84:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f741d6263amr11981305ad.29.1797839361091;
        Sun, 20 Dec 2026 23:49:21 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm25892895ad.16.2026.12.20.23.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:20 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH 0/2] net: stmmac: add FuSa error reporting infrastructure
Date: Mon, 21 Dec 2026 15:49:06 +0800
Message-Id: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPLZKGsC/yXNUQoCIRSF4a0M9zkhpQLbSoSYHRujGQfvVYJh9
 p7V48eB86/EKAlM52GlgpY45blD7wYKo58fUOneTWZvTtpoq1imyQdXsOQiLlb2riXvKhpmcZB
 Rcn71mSHKRmvhD/FodKD+uBTE9P7VLte/ud6eCPJN0LZ9ANWHSLiPAAAA
X-Change-ID: 20261219-stmmac_report_fusa_via_uevent_ethtool_reset-9f99ea4f521c
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839356; l=2781;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=XMHunPjRtW0Uo0vXiHQ3iVjCZW5lZs2L/mYw8FVIiY0=;
 b=imab+MbcEMQ+oaoTIuD1LjohVpB6DD1TYknRkXW6OGv7GLKMiXPA3NFnQbt9smX9yVj9CrGkn
 jQTxlbJaKpMDa4AD3CXOtJ0ufrVfwWS3jBytcPTb5FEITYoKfUQ07bB
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: WEp2sewbEwvvhTI4HKVct3ncJYNEhofh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfX1oAE7Na45CKZ
 5M0qYY/o2SU8W5cXQHZ8DqrUHDxFaPe9Bss0PJLG9a2ZfcEhiwB59NM9tDuVqTDYsoswlcs8UQ/
 H+HttOFFN/j5wwV22dqTfHAprLlVLes=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28da02 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Rz6NB3Hfx3r6ZN0rDR0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: WEp2sewbEwvvhTI4HKVct3ncJYNEhofh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfX+ClyUote0lgb
 6EW35BY/SCOYVnEH9u/beVpl+S9tXCB6PdzpDQ/co5Jd4ZeSAZVzr58VFNWQGczEAGO+wKoKbbF
 QSGMuBRqjxQtCYRg1xoKutahtIymmgBKuXUM87UQuY1Uj4SmNrka7WZ5xoWZ57weRnbXj5O3TJg
 9cxQTNh9k88HrK4TSJ4TjeOMbxfvEv4r6Lh2+NLyxeWXEOuDtE6nIs1GGEeOoRgWSRprxJTD3Wm
 zhraRPAi0DnG5Zye0EubwXLHbyD0Uw8++7UA0ThC2dDHSu3lu2z35gImIIqQlhbFt8HVeC2HnKD
 8VLYo0eJtTmWc7R5a583p69vvbQ0O/hMZUoqu2LPxOPsw/iCvmF4spQEIqmdt0YCoSZ5GymDgCt
 CiujEmGaBncKqg8P/qWZdEmUAVsuxOQvNkkqLlAn1C8tnv397QOJ/i9OVpDTmbp9t/q9meEasDm
 1VOosLANof/56AvxCiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210021

Functional Safety (FuSa) applications running alongside a stmmac-based
Ethernet controller need two capabilities the driver currently lacks:

  1. Asynchronous notification when the hardware detects an error, so a
     safety monitor can react without polling.

  2. A controlled path to request a synchronous full-device reset after
     an uncorrectable error is handled.

This series adds both.

Patch 1 reworks the safety_feat_irq_status() return convention from a
single boolean to two independent bits (STMMAC_SAFETY_UNCORR / CORR),
introduces STMMAC_FLAG_HAS_ERROR_UEVENT as the platform opt-in, and
wires up the error reporting path and an ethtool .reset callback
(stmmac_fusa_reset()) for synchronous reset.

Patch 2 enables the feature for Qualcomm ETHQOS platforms that expose a
safety IRQ.

Design notes:

- stmmac_fusa_reset() calls stmmac_release() / stmmac_open() directly,
  consistent with stmmac_reinit_queues() and stmmac_reinit_ringparam(),
  rather than dev_close() / dev_open(), which would trigger IFF_UP
  state changes and would deadlock if netdev ops locking is enabled.

- RX error promotion to FuSa events uses a threshold counter
  (XGMAC_RX_ERR_THRESHOLD = 16) rather than triggering on every
  discarded frame, to avoid flooding the safety monitor with transient
  CRC or checksum errors.

Hongmei Xu (2):
  net: stmmac: add FuSa error detection and uevent reporting infrastructure
  net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent reporting

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: add FuSa error detection and uevent reporting infrastructure
      net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent reporting

 drivers/net/ethernet/stmicro/stmmac/common.h       |  5 ++
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  2 +
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 12 +++--
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  8 ++++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 12 +++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_descs.c   | 34 ++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c | 37 ++++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  5 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  2 +
 .../net/ethernet/stmicro/stmmac/stmmac_ethtool.c   |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 54 +++++++++++++++++++++-
 include/linux/stmmac.h                             |  1 +
 12 files changed, 165 insertions(+), 8 deletions(-)
---
base-commit: 30c32ed49bb6dd9c786612372ae651273ebf1919
change-id: 20261219-stmmac_report_fusa_via_uevent_ethtool_reset-9f99ea4f521c

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

