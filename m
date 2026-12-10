Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931542;
	b=s9rcySu9Z7SzWgxgZoEpkBSYXNcgYzStk81MnCNCAMQOnqMiBOXaXMG4Pl4Idubmjh3u
	 JyHb3clMMOswYI1d7PnU94Lcu1z5MAAfkEKjKvzKiD1AM8aDaaFFng2hfaMDv6WAfJnpD
	 QUOcB6iUM3j9R2gkDFqogSBEV4//wNmT7E8Pp8QKcyvapyv5mM+ELmdnm0nt9JZHwJ5bc
	 uOnJD7ob52udnif69No2cQMeYqbiFefgg2tymBlOB8zzMBaNmInhdls0d8f85pKcHH+k0
	 FBrpTZIMPcoDI7pYxIrJbqrhbF23oLJUbRvWNiVXwzWJ3XrjsHK78cCc8Ncj6y7zJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931542;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=7f6NUXHii0UangIOF9mLh2Ed+WYUMbBBRF+mOLTd8lc=;
	b=Io4Ib54MY3lcJ3ukIGGcKBYs8CxzpoTbDgSTHLKBlYK8PFIuxg+h0lsvS6guBsel3GrG
	 uuZIsKBIxloSkxGXU6sq9SUpxhaIDecXcYAq2gnxvaB9l0JiWdmoz/t19w7oU+PP5be46
	 Y71VaTxRumQy1azPUnIprQrzjG+Cjc/CNaScCjw3oCfa4QuLmlBzAjn9E2ZXn95MYKwX3
	 9RgwhDioPLVgcrZZEDRAP3T8F++8g+a9+iW2nzx3znb/0iOxf1VxPQIpBAf1y8ElSqvB+
	 pHGhcBHWcCm8OYjSM2vZwXx0vVNQZiFEJQt/JYlLxjWD0mP66ReDyPpz+6QIVMdmVRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=e1iRHu0Z;
	arc=none smtp.remote-ip=85.220.189.104
Received: from smtp9.goneo.de (smtp9.goneo.de [85.220.189.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AA9606A336;
	Thu, 10 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33AA9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=e1iRHu0Z
Received: from hub2.goneo.de (hub2.goneo.de [85.220.129.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp9.goneo.de (Postfix) with ESMTPS id C1D59240569;
	Thu, 10 Dec 2026 20:38:54 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 119C2240115;
	Thu, 10 Dec 2026 20:38:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931533;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7f6NUXHii0UangIOF9mLh2Ed+WYUMbBBRF+mOLTd8lc=;
	b=e1iRHu0Zg5YTA+wq5S0+TK4cknIXm1Co5NG2NHz6I4ziKui1yNBPlFMjAL73oumloGab97
	dz6xm4Wzkp/MD0+r8IAY0QO1NWX9Ot6fYpalQArWpckPbfwF0J+QtoUrvbgFwe4su0d+j3
	TJWHVL0/737Kb+QUYXahqtx6gClifFOPURQSCyOXq1NMfams6B5dZKtOwV1AlagOqr1pcv
	Pqi++LCNcqICISHaQ1005W1QPsm/NvKwDilHi44IUba4rjVU9k4AC1JgJfRVMKjflWK/yM
	5pqBtFKGpHvM1eK+Lb7V9gYtesRbXEBB3DwlzbGqpDeDh/l7TpXgjbIYJ6HfWA==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 831DC240090;
	Thu, 10 Dec 2026 20:38:52 +0100 (CET)
From: Til Kaiser <mail@tk154.de>
To: netdev@vger.kernel.org
Cc: Luo Jie <jie.luo@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lei Wei <quic_leiwei@quicinc.com>,
	Suruchi Agarwal <quic_suruchia@quicinc.com>,
	Pavithra R <quic_pavir@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Til Kaiser <mail@tk154.de>
Subject: [PATCH net-next v3 4/8] net: ethernet: qualcomm: ppe: Add IPQ5332 BM buffer configuration
Date: Thu, 10 Dec 2026 20:38:19 +0100
Message-ID: <20261210193823.1419650-5-mail@tk154.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210193823.1419650-1-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-UID: cf4233
X-Rspamd-UID: deafdf

IPQ5332 has ten BM ports: ports 0-7 serve EDMA and ports 8-9 serve the
two Ethernet ports. Its smaller buffer pool needs different reserved
buffers and flow-control thresholds.

Configure group 0 with 360 buffers, reserve 12 buffers per BM port,
and apply the IPQ5332-specific thresholds.

Use the existing PPE type dispatch to select this configuration and
the ten-port BM table size. The BM register addresses are shared with
IPQ9574.

Signed-off-by: Til Kaiser <mail@tk154.de>
---
 .../net/ethernet/qualcomm/ppe/ppe_config.c    | 36 +++++++++++++++++++
 drivers/net/ethernet/qualcomm/ppe/ppe_regs.h  | 22 ++++++++----
 2 files changed, 51 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
index 3dc1bcc8949e..1b69c94e095e 100644
--- a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
+++ b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
@@ -280,6 +280,37 @@ static const struct ppe_bm_port_config ipq5424_ppe_bm_port_config[] = {
 	},
 };
 
+/* IPQ5332 BM group0 shared buffer limit. */
+static const int ipq5332_ppe_bm_group_config = 360;
+
+/* IPQ5332: BM ports 0-7 serve EDMA, ports 8-9 serve ports 1-2. */
+static const struct ppe_bm_port_config ipq5332_ppe_bm_port_config[] = {
+	{
+		/* Buffer configuration for the BM port ID 0-7 of EDMA. */
+		.port_id_start	= 0,
+		.port_id_end	= 7,
+		.pre_alloc	= 12,
+		.in_fly_buf	= 40,
+		.ceil		= 30,
+		.weight		= 7,
+		.resume_offset	= 5,
+		.resume_ceil	= 20,
+		.dynamic	= true,
+	},
+	{
+		/* Buffer configuration for the BM port ID 8-9 of PPE ports. */
+		.port_id_start	= 8,
+		.port_id_end	= 9,
+		.pre_alloc	= 12,
+		.in_fly_buf	= 128,
+		.ceil		= 48,
+		.weight		= 7,
+		.resume_offset	= 5,
+		.resume_ceil	= 20,
+		.dynamic	= true,
+	},
+};
+
 /* QM fetches the packet from PPE buffer management for transmitting the
  * packet out. The QM group configuration limits the total number of buffers
  * enqueued by all PPE hardware queues.
@@ -1806,6 +1837,11 @@ static int ppe_config_bm(struct ppe_device *ppe_dev)
 		port_cfg_cnt = ARRAY_SIZE(ipq5424_ppe_bm_port_config);
 		group_cfg = ipq5424_ppe_bm_group_config;
 		break;
+	case IPQ5332_PPE:
+		port_cfg = ipq5332_ppe_bm_port_config;
+		port_cfg_cnt = ARRAY_SIZE(ipq5332_ppe_bm_port_config);
+		group_cfg = ipq5332_ppe_bm_group_config;
+		break;
 	default:
 		dev_err(ppe_dev->dev, "Invalid PPE type %d\n", ppe_dev->type);
 		return -EINVAL;
diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_regs.h b/drivers/net/ethernet/qualcomm/ppe/ppe_regs.h
index d08ab02bdf79..967fd7b5e6f9 100644
--- a/drivers/net/ethernet/qualcomm/ppe/ppe_regs.h
+++ b/drivers/net/ethernet/qualcomm/ppe/ppe_regs.h
@@ -404,19 +404,23 @@
 #define PPE_PSCH_SCH_CFG_TBL_DES_SECOND_PORT_EN	BIT(16)
 #define PPE_PSCH_SCH_CFG_TBL_DES_SECOND_PORT	GENMASK(20, 17)
 
-/* There are 15 BM ports on IPQ9574 and 19 BM ports on IPQ5424, and
- * 4 BM groups supported by PPE. On IPQ9574, BM port (0-7) is for EDMA
+/* There are 15 BM ports on IPQ9574, 19 on IPQ5424 and 10 on IPQ5332,
+ * and 4 BM groups supported by PPE. On IPQ9574, BM port (0-7) is for EDMA
  * port 0, BM port (8-13) is for PPE physical port 1-6 and BM port 14
  * is for EIP port. On IPQ5424, BM port (0-15) is for EDMA port 0 and
- * BM port (16-18) is for PPE physical port 1-3.
+ * BM port (16-18) is for PPE physical port 1-3. On IPQ5332, BM port
+ * (0-7) is for EDMA port 0 and BM port (8-9) is for PPE physical port 1-2.
  *
  * The per-BM-port tables PPE_BM_PORT_FC_MODE and PPE_BM_PORT_FC_CFG_TBL
- * are at the same address on both SoCs, IPQ5424 only has more entries.
+ * are at the same address on all three SoCs, with different entry counts.
+ * IPQ5332 also shares the remaining BM table addresses with IPQ9574.
  */
 #define PPE_BM_PORT_IPQ9574_ENTRIES		15
 #define PPE_BM_PORT_IPQ5424_ENTRIES		19
+#define PPE_BM_PORT_IPQ5332_ENTRIES		10
 #define PPE_BM_PORT_ENTRIES(ppe_dev)						\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_BM_PORT_IPQ5424_ENTRIES :	\
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_BM_PORT_IPQ5332_ENTRIES :	\
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_BM_PORT_IPQ5424_ENTRIES :	\
 					  PPE_BM_PORT_IPQ9574_ENTRIES)
 
 #define PPE_BM_PORT_FC_MODE_ADDR		0x600100
@@ -426,8 +430,10 @@
 
 #define PPE_BM_PORT_GROUP_ID_IPQ9574_ADDR	0x600180
 #define PPE_BM_PORT_GROUP_ID_IPQ5424_ADDR	0x6001c0
+#define PPE_BM_PORT_GROUP_ID_IPQ5332_ADDR	0x600180
 #define PPE_BM_PORT_GROUP_ID_ADDR(ppe_dev)					\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_BM_PORT_GROUP_ID_IPQ5424_ADDR :	\
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_BM_PORT_GROUP_ID_IPQ5332_ADDR : \
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_BM_PORT_GROUP_ID_IPQ5424_ADDR : \
 					  PPE_BM_PORT_GROUP_ID_IPQ9574_ADDR)
 #define PPE_BM_PORT_GROUP_ID_ENTRIES(ppe_dev)	PPE_BM_PORT_ENTRIES(ppe_dev)
 #define PPE_BM_PORT_GROUP_ID_INC		0x4
@@ -463,8 +469,10 @@
 
 #define PPE_BM_SHARED_GROUP_CFG_IPQ9574_ADDR	0x600290
 #define PPE_BM_SHARED_GROUP_CFG_IPQ5424_ADDR	0x6002f0
+#define PPE_BM_SHARED_GROUP_CFG_IPQ5332_ADDR	0x600290
 #define PPE_BM_SHARED_GROUP_CFG_ADDR(ppe_dev)						\
-	((ppe_dev)->type == IPQ5424_PPE ? PPE_BM_SHARED_GROUP_CFG_IPQ5424_ADDR :	\
+	((ppe_dev)->type == IPQ5332_PPE ? PPE_BM_SHARED_GROUP_CFG_IPQ5332_ADDR : \
+	 (ppe_dev)->type == IPQ5424_PPE ? PPE_BM_SHARED_GROUP_CFG_IPQ5424_ADDR : \
 					  PPE_BM_SHARED_GROUP_CFG_IPQ9574_ADDR)
 #define PPE_BM_SHARED_GROUP_CFG_ENTRIES		4
 #define PPE_BM_SHARED_GROUP_CFG_INC		0x4
-- 
2.56.1

