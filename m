Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543291;
	b=qAgSFkwkYTr8IevRcOxP+QPI9BFjQfmXzlUqKZV9abL+e7SHC7+QcxxdvfSLrS7mEa5l
	 Vt/iPeA4VRSI19/r/Ij4qWPRZwv4rgTcs54Y5kj8fN67VTFqRq7SALpppRmjlL3rrJD3+
	 3hxckPJh6jPVWlEBbNvZcJP5ql/ABeTvniTJiEgxLZREL1ZjZSvOf8dAz4qd4YWEN9YVr
	 fcY/jX4cluGQ2sg57ABI4DHQekPE4bCX/cNxJpaHeC/HG8nSzO1uN7feCrydAOyUirPVt
	 53TH7Lv9O7mQXbhUqpt2P9xRGo/qeALZxARQKkOfp7nXE7aArKVZ4bXEVkt5zQurgkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0apYsn0dtiv9ALfk1qpiRh2KSYyspTxoaPLXrRy0e6c=;
	b=AmrvZCIYcqDDHBCWh9z17RUlgVlo9dO/hfscCh7l6Pm5PidIJ5opGIrprAJ+1ZkJ8KoY
	 XNL4ywLvpdhnrrl0KiNHt5F/KxqgtGuXM1/Oj3JwwnzrEQNpwKn0fMPhSdAnTiah69DK0
	 RUx04tCgsrkSvBbhAlJyxGr/Swt/XghOgBKbZrXt62AGaVIidPd99lWTm0G2pM8oxglA/
	 qh5gspHt3nyGC74SO6+m+yPhn7YVirTHxNDT1tAeYTQuCwhW6yreugHnxjmdeAXW75OfK
	 dR8YkkO3hcHj4d+Ii3T+7et83+MpMy4sql4f+Eu+tSUUMrxeFni9ks3FMnfZx0Tx+kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ifAlS9pb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X5UychCn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F115606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F115606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ifAlS9pb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X5UychCn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kpeO2405860
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0apYsn0dtiv9ALfk1qpiRh2KSYyspTxoaPLXrRy0e6c=; b=ifAlS9pb2nIfi24u
	AELOCGw9MRDuTXPqV0MLV9VxqGM4XKpZdgIi52Nl+psxYQ34Gb4+/NO/XxKhgFXu
	uzTQyNNp9SGgZaezVnAUY1MNbJpOnZ2u4dIqrCNho8i9DVwqEkNXt2aRTd350Phr
	C8PSNmQwNZR4PndNJxs9K40QWupL0eKihCuL0aHipzatuH1j2+xqTlYD1Jx+VW6O
	q6kqOe3/4VmHRJ4ZyUnBQScNqUZM28SqadJL504R4M1gmCwKJewGhPLKQMg0vd2C
	GLS0nsE1Gg8stt9aA/aqJN33qwyw52IzVSdlmVGIRjM89CjW1ZuKED1nYY68zj/Y
	RegybA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qj4up-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:30 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f586c53ab6so60763585ad.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543290; x=1799148090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0apYsn0dtiv9ALfk1qpiRh2KSYyspTxoaPLXrRy0e6c=;
        b=X5UychCngk5FQd6rYw9ZOzyst6qO1bEqAYPjxre1t4qxSI0ImTs3MZkls+/7hHjgfj
         N4rMdZlG4T/MRZ7wXYameh2gLgBSsq8r3LPnDLxgqzxbm+MEMMVIWPPNHhbcm0g70eSq
         uCeSeRnK4xBwfvhU/OSB71g/fjTa/Og2QUI9CknlYXBXWvy9rB+SIz7sJxbbufsQ9Xp+
         4iT8gD2x5RqOaL2XrWvjRpzIJFn5ROPKhlyrvR3LnLAwPHZgJ4qgdafx4aWIJeuSeJDb
         jS3m30OkYGksU0khKemgWOQY3WlTG7ngCBdupYN1bd8WMdfYET+ZAw2+glpatMKWlxQX
         YrTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543290; x=1799148090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0apYsn0dtiv9ALfk1qpiRh2KSYyspTxoaPLXrRy0e6c=;
        b=ymyzW0ivrhOBaf68YD4EG92b2dPj9YzTEu8IeCkxJ58NFVv8afO7Ye1njFQ3PjpPJp
         EipSjOSBWSGZFXELvLpqqyd6aa2L9JjPsYShlZSTsta86QIKsQK0TUyAUBCXMrf9vL0j
         up0pOpkeHQH8HZOEkcTF6Xjc3mHq+qK2bEkbNj+xlopRW21YklB4g5K6n7OTQ3qA6qOi
         UXN908RxXW8TD9F6F1eDchJB/aVgpwM0IR95Na92uDUP6BEA9mTwBmT+LMUC21zKxgcW
         TzCFC3k3eyEq+uurE7bLhtPGIHwCl6qd87DHpjG6g2UPikLWf+kKPSD+Tuv9uoMBSqBC
         yCnw==
X-Forwarded-Encrypted: i=1; AL+hErHBP5cVQYSI7EgmZFOaviUZJJawzxPSJ0Xyqu8DntQVtqw4F9KaCJ1T8/eA+JhjjMJuyDD2suI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOpzgucOSJQWSAZFKobXexJF0a+7Vhq/1J5ZXTsIDP7DRlGUuv
	qABobebeGM3xeDuZgq1N0E6vQ3U6Tiws3ax3YMpgAJ+ZKLxfC7HF6BraX/jlIfPYrTgtRTViZIa
	oSdDiZMPQBA+Goe0G16mcHcJmyFa5JhQJmMbUrS9xDxhvA7HLnfLGQSYM0nE=
X-Gm-Gg: AZFdTZf6y3BKYyHvN3lNN90L4fvlLnYeZSxAjkNJN6KtbdWKP9KjhFhhA1cOjanyQf7
	oCoCYlqNiGtM7+8ioSptpEsMn6G/88EqT1tDraW+wr6l56V1HGV0z6OBzm35KFSe+xgOO0lxFi4
	hEpYxgo/+j1XkJ3gfUKy2iriTRoKXEMlvhmlIkL4Z0i3sSzN6R3M75npRnFCe+gCXwEV1G2W08S
	GISHwtn4KnvfDUnBLn+tK8snfazmf3YTC6/v4ahRSdIGn3fdlTsXCUzGhQoaTciuaoh/hNoIrds
	N/mayav7fr0ZAPZs5WgxAQHyepvVIjgn2FIzFfoA4lMPcVR/jnz/wlntv/w/FvcCzoC/4VbYZdO
	YjAnSPOMIroxnAlHNmQzhzg9sEtbiJHMsYzuNHwpz17bY+yEC0A5oL8EFxzAIHM5c+lN/ljC7u8
	88GusAG8g6XR8N2rtn
X-Received: by 2002:a17:902:ec81:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f77226ec88mr171756845ad.69.1798543289608;
        Tue, 29 Dec 2026 03:21:29 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f77226ec88mr171756525ad.69.1798543289038;
        Tue, 29 Dec 2026 03:21:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7a4f45381sm113590845ad.14.2026.12.29.03.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:21:28 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:21:12 +0800
Subject: [PATCH net 2/2] net: stmmac: don't touch gated MTL regs from
 ndo_setup_tc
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
Message-Id: <20261229-stmmac_tc_fixup-v1-2-d3f8e69453ed@oss.qualcomm.com>
References: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
In-Reply-To: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Richard Cochran <richardcochran@gmail.com>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798543275; l=9412;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=YJFGDwNapvazYki+gqEdQFNUPtx8HtoyocFMpthH7uI=;
 b=CuH7NMw8uieHwgZiN0scnEaP6PQYqWohDk+Povdp0yUoaLiJoVwuNiYoAEETY8yNunzfYy1lS
 4t9kqe4TJRpAGfHYOgERLejw0SVZxorIYIeRNjPs7SIBX4ZqpuEwrNK
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b3397ba cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=OHck3LJs7ZpJWnvbrAEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: aJ2YKcvoXqIsSNj6lBCgFzPBbOLCGSXc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfXxKSee2Ei9JwE
 CoNQsbe652IDtt2QEjIXn01bYwatEXu5vndCOU49qfobxiCzUyqt1BqPpqo29RUZtCG4J0ean4i
 0jbCWbykpx1FsmfF0xQiI/HzzeARxJJsweqm/i00aXtDUpbi27ITBY+jg2cimbpSuUD0ZNE9oDC
 d/mQBH1gMvWJ9M00kezoY7b4kQs6JGg42+ETbY587STJbplnRmmGX743VC8nlizKQWcT4B2VOtl
 D03eXuSIaP2ezkFmLjhGOAEOPdeCt/n58nq7prF+DrIKy0dPtsI+Cm56CDTP/1T0lDbjE8PkZ4B
 oq8eUtu0i59loTcjsdt5JEIiis60MsNYiiMIt7039dVE+IQ9X8Odq/BF+ucThAKML6zTy7GJWzw
 f53AARzGsMdbheX412KplgHPkzUp01pF4pgTkn7NHikQq7B2iS+TrCbDBWplUnhV+5BRAgf6Br8
 NFA8ao6qPO3LqWN5ibQ==
X-Proofpoint-GUID: aJ2YKcvoXqIsSNj6lBCgFzPBbOLCGSXc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX47esWWzCsK5T
 7iCwS7tJjka8Ozyl2B92y/h0ddXwO5oD4QbNr7a86T+pjJ4hVR6UDADiF5fJScB0QExRv/HnbZ+
 yx1OFHQWZiiMnaK7+LB6wktUFSa76LQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045

ndo_setup_tc() can be called while the netdev is closed or being
suspended, when the EMAC clocks/power domain are gated. The CBS offload
path then does a readl() of TXQ_OPMODE via dwxgmac2_qmode(), which
times out in the ps_eth NIU and raises a fatal NoC error:

  opcode = Incremental read, errcode = Slave error, time-out detected
  initiator = chm_apps, target = ps_eth_0

This is hit by qdisc teardown (cbs_destroy() -> cbs_disable_offload()
with enable = 0, including dev_shutdown() after dev_close()), and can
race with stmmac_suspend(), which gates the clocks outside RTNL. This
was observed on a Qualcomm SA8797 SoC during link down/up stress
testing.

Add stmmac_hw_accessible(), which checks netif_running() and
netif_device_present(). stmmac_setup_tc() now holds priv->lock around
the CBS and TAPRIO cases; stmmac_suspend() detaches the netdev under
the same lock before the clocks are gated, so the check cannot go
stale while the lock is held.

- CBS: when the hardware is not accessible, only the cached
  tx_queues_cfg[] is updated. stmmac_hw_setup() already programs the
  queue mode and CBS slopes from that cache on the next open/resume.
  The disable path also skips the register access when the queue is
  already MTL_QUEUE_DCB.
- TAPRIO: a new schedule (REPLACE) returns -ENETDOWN when the hardware
  is not accessible. DESTROY still clears the software EST state
  (est->enable, per-queue counters) so the TX path stops enforcing the
  stale max_sdu[], but skips the EST/FPE register writes; those blocks
  are reset by stmmac_hw_setup() on the next open/resume.

Fixes: 1f705bc61aee ("net: stmmac: Add support for CBS QDISC")
Fixes: b60189e0392f ("net: stmmac: Integrate EST with TAPRIO scheduler API")
Co-developed-by: Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
Signed-off-by: Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 29 +++++++++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c   | 67 +++++++++++++++++------
 3 files changed, 77 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index a3701a803460..95bd88626532 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -435,6 +435,7 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt);
 int stmmac_reinit_ringparam(struct net_device *dev, u32 rx_size, u32 tx_size);
 int stmmac_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 			   phy_interface_t interface, int speed);
+bool stmmac_hw_accessible(struct stmmac_priv *priv);
 
 struct plat_stmmacenet_data *stmmac_plat_dat_alloc(struct device *dev);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index afa5b9e0a495..f4b5195ec497 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6645,10 +6645,29 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
 
 static LIST_HEAD(stmmac_block_cb_list);
 
+/**
+ * stmmac_hw_accessible - check whether MAC/MTL/DMA registers may be touched
+ * @priv: driver private structure
+ * Description: the register space may be clock/power gated while the netdev
+ * is closed (stmmac_release() drops the runtime PM reference) and once
+ * stmmac_suspend() has detached it. On some SoCs a CPU access in that state
+ * results in a bus error.
+ * Must be called with priv->lock held: stmmac_suspend() detaches the netdev
+ * under that lock before the clocks/power domain are gated, so a true result
+ * stays valid until the lock is dropped.
+ */
+bool stmmac_hw_accessible(struct stmmac_priv *priv)
+{
+	lockdep_assert_held(&priv->lock);
+
+	return netif_running(priv->dev) && netif_device_present(priv->dev);
+}
+
 static int stmmac_setup_tc(struct net_device *ndev, enum tc_setup_type type,
 			   void *type_data)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
+	int ret;
 
 	switch (type) {
 	case TC_QUERY_CAPS:
@@ -6661,9 +6680,15 @@ static int stmmac_setup_tc(struct net_device *ndev, enum tc_setup_type type,
 						  stmmac_setup_tc_block_cb,
 						  priv, priv, true);
 	case TC_SETUP_QDISC_CBS:
-		return stmmac_tc_setup_cbs(priv, priv, type_data);
+		mutex_lock(&priv->lock);
+		ret = stmmac_tc_setup_cbs(priv, priv, type_data);
+		mutex_unlock(&priv->lock);
+		return ret;
 	case TC_SETUP_QDISC_TAPRIO:
-		return stmmac_tc_setup_taprio(priv, priv, type_data);
+		mutex_lock(&priv->lock);
+		ret = stmmac_tc_setup_taprio(priv, priv, type_data);
+		mutex_unlock(&priv->lock);
+		return ret;
 	case TC_SETUP_QDISC_ETF:
 		return stmmac_tc_setup_etf(priv, priv, type_data);
 	default:
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
index 5df6ef1dd438..3574c901c948 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
@@ -335,10 +335,17 @@ static int tc_setup_cbs(struct stmmac_priv *priv,
 	s64 port_transmit_rate_kbps;
 	u32 queue = qopt->queue;
 	u32 mode_to_use;
+	bool hw_ok;
 	u64 value;
 	u32 ptr;
 	int ret;
 
+	/* Called with priv->lock held. If the device is closed or suspended
+	 * its registers are gated, so only the cached config is updated here
+	 * and stmmac_hw_setup() applies it on the next open/resume.
+	 */
+	hw_ok = stmmac_hw_accessible(priv);
+
 	/* Queue 0 is not AVB capable */
 	if (queue <= 0 || queue >= tx_queues_count)
 		return -EINVAL;
@@ -373,16 +380,20 @@ static int tc_setup_cbs(struct stmmac_priv *priv,
 
 	mode_to_use = priv->plat->tx_queues_cfg[queue].mode_to_use;
 	if (mode_to_use == MTL_QUEUE_DCB && qopt->enable) {
-		ret = stmmac_dma_qmode(priv, priv->ioaddr, queue, MTL_QUEUE_AVB);
-		if (ret)
-			return ret;
+		if (hw_ok) {
+			ret = stmmac_dma_qmode(priv, priv->ioaddr, queue, MTL_QUEUE_AVB);
+			if (ret)
+				return ret;
+		}
 
 		priv->plat->tx_queues_cfg[queue].mode_to_use = MTL_QUEUE_AVB;
 	} else if (!qopt->enable) {
-		ret = stmmac_dma_qmode(priv, priv->ioaddr, queue,
-				       MTL_QUEUE_DCB);
-		if (ret)
-			return ret;
+		if (hw_ok && mode_to_use != MTL_QUEUE_DCB) {
+			ret = stmmac_dma_qmode(priv, priv->ioaddr, queue,
+					       MTL_QUEUE_DCB);
+			if (ret)
+				return ret;
+		}
 
 		priv->plat->tx_queues_cfg[queue].mode_to_use = MTL_QUEUE_DCB;
 		return 0;
@@ -401,14 +412,16 @@ static int tc_setup_cbs(struct stmmac_priv *priv,
 	value = qopt->locredit * 1024ll * 8;
 	priv->plat->tx_queues_cfg[queue].low_credit = value & GENMASK(31, 0);
 
-	ret = stmmac_config_cbs(priv, priv->hw,
-				priv->plat->tx_queues_cfg[queue].send_slope,
-				priv->plat->tx_queues_cfg[queue].idle_slope,
-				priv->plat->tx_queues_cfg[queue].high_credit,
-				priv->plat->tx_queues_cfg[queue].low_credit,
-				queue);
-	if (ret)
-		return ret;
+	if (hw_ok) {
+		ret = stmmac_config_cbs(priv, priv->hw,
+					priv->plat->tx_queues_cfg[queue].send_slope,
+					priv->plat->tx_queues_cfg[queue].idle_slope,
+					priv->plat->tx_queues_cfg[queue].high_credit,
+					priv->plat->tx_queues_cfg[queue].low_credit,
+					queue);
+		if (ret)
+			return ret;
+	}
 
 	dev_info(priv->device, "CBS queue %d: send %d, idle %d, hi %d, lo %d\n",
 			queue, qopt->sendslope, qopt->idleslope,
@@ -1018,6 +1031,7 @@ static int tc_taprio_configure(struct stmmac_priv *priv,
 	ktime_t current_time_ns;
 	int err, i, ret = 0;
 	u32 *gcl = NULL;
+	bool hw_ok;
 	u64 ctr;
 
 	if (qopt->base_time < 0)
@@ -1062,9 +1076,22 @@ static int tc_taprio_configure(struct stmmac_priv *priv,
 
 	mutex_lock(&priv->est_lock);
 
+	/* Called with priv->lock held. If the device is closed or suspended
+	 * its registers are gated: a new schedule cannot be programmed, but
+	 * a DESTROY must still drop the software state, otherwise the TX path
+	 * keeps enforcing the stale max_sdu[] after the next open. The EST
+	 * and FPE registers are reset by stmmac_hw_setup() on open/resume.
+	 */
+	hw_ok = stmmac_hw_accessible(priv);
+
 	if (qopt->cmd == TAPRIO_CMD_DESTROY)
 		goto disable;
 
+	if (!hw_ok) {
+		ret = -ENETDOWN;
+		goto error_unlock;
+	}
+
 	if (qopt->num_entries > dep) {
 		ret = -EINVAL;
 		goto error_unlock;
@@ -1175,8 +1202,9 @@ static int tc_taprio_configure(struct stmmac_priv *priv,
 disable:
 	if (priv->est) {
 		priv->est->enable = false;
-		stmmac_est_configure(priv, priv, priv->est,
-				     priv->plat->clk_ptp_rate, false);
+		if (hw_ok)
+			stmmac_est_configure(priv, priv, priv->est,
+					     priv->plat->clk_ptp_rate, false);
 		/* Reset taprio status */
 		for (i = 0; i < priv->plat->tx_queues_to_use; i++) {
 			priv->xstats.max_sdu_txq_drop[i] = 0;
@@ -1185,7 +1213,10 @@ static int tc_taprio_configure(struct stmmac_priv *priv,
 		}
 	}
 
-	err = stmmac_fpe_map_preemption_class(priv, priv->dev, extack, 0);
+	if (hw_ok)
+		err = stmmac_fpe_map_preemption_class(priv, priv->dev, extack, 0);
+	else
+		err = 0;
 error_unlock:
 	mutex_unlock(&priv->est_lock);
 	kfree(gcl);

-- 
2.34.1

