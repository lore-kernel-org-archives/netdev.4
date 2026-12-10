Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931543;
	b=htg0jHGa2gjJtd8iIu2SY2F7PFb66Ej0RvlqPptoP532OV4Z4XMMqLeysfqvGCk8Wgtf
	 vufetqbPRsOnCujSSY4YHQh52uVIKRw9xsl6TAuBarPOKLRqfifJXh+BEvw+ZrlXmATTE
	 CYjIf1Du4kZ4RLLHU+NY4Sftq4w8y5ze7vA9kMn1bWOVorecuPs2kCnOEftHMe+GPKU4V
	 LU+h5ZSXb1fDJt8tOqx4BFCXESz0RQUi1KJCEC7iO6Tbth8rHUQdhdChVfgXt/8lbSU5O
	 3U26VyQe5J+hOD7Ac5W8tW7y077x1xOz7PQnkerRJD+0vbbDdM0nth6AW9Jcj8hZb2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931543;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=3EsSCuBoCAaVFesS1c1EFGUjE5tKLWJpPwoY+7R9fWE=;
	b=4G6Xqm1UhfSZkAehoOHd4R3pA0DJt5Nl72BUYQpxFxf7cPOc5T+lwPCp4+0WRkq9yycP
	 S3vIyYGUUwSlEse4FvULTaXZ1o921C9Qn1VVFumFXQFVHYxyW7hczX+yjJ0BVMBcyRCZI
	 pnGRulQHI5sywiUzFDVYPOANvKVE4BBBQHJfg9OEY7iliSmRMn3gi74aPGlp8kiJ7n8vF
	 uSWArJM2/Bv3XQ3wYaNUnopcl6epd0yoRODOLfIvSlRujPlHuMWCGwflnvxjhdTHqP2N9
	 JwiCqL1YXrzJOgDgbsovcD7Dkvy+zWBy+5hAvBBHoWnqB4QYMCZMJ2+JlGGAOQKEIRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=PzDqgVBq;
	arc=none smtp.remote-ip=85.220.189.106
Received: from smtp10.goneo.de (smtp10.goneo.de [85.220.189.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CFC606A33A;
	Thu, 10 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CFC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=PzDqgVBq
Received: from hub2.goneo.de (hub2.goneo.de [85.220.129.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp10.goneo.de (Postfix) with ESMTPS id 2B0542404A6;
	Thu, 10 Dec 2026 20:38:54 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 86D7524026F;
	Thu, 10 Dec 2026 20:38:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931532;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3EsSCuBoCAaVFesS1c1EFGUjE5tKLWJpPwoY+7R9fWE=;
	b=PzDqgVBqoX77Knf69nIHvp8U9p7bscjvHzpc8Ojtk9Bv/W3oViMC+oy7TkIXsoNSDaVPHH
	1+nVYlwBLCIdWqwrQJfZmr40iC+9MC26mFk16jrnMM1rpraC9cj16h3DVF2BrV8KuGO2CH
	WwK3yXSdSk/3sMrDetcbQtK8SjZrhbO4runAF/bDn5RV8c5BFGQGsBer7DIYhUzZFpFk7a
	/DlSx27c3XxVS6a3HctT9jKBV16mPlUEq8yOnHnsImxKRBlKdDQK/JEWKtpd0XhGZEoEgn
	ZKIDcEdnDBcQW4tFnUjOyisIBlAuUniO8Ko/hkN8iHv9mQswuynAlXgJ1pzpnQ==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 0954C240264;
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
Subject: [PATCH net-next v3 3/8] net: ethernet: qualcomm: ppe: Add platform support for IPQ5332
Date: Thu, 10 Dec 2026 20:38:18 +0100
Message-ID: <20261210193823.1419650-4-mail@tk154.de>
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
X-Rspamd-UID: d476ab
X-Rspamd-UID: fef038

IPQ5332 shares the IPQ9574 PPE architecture, but has only two Ethernet
ports plus the EDMA FIFO. Its PPE clock runs at 200 MHz, and it needs
four interconnect paths and the GCC sleep clock.

Add IPQ5332 platform data and a PPE type using the hooks introduced for
IPQ5424. Exclude the unavailable GMAC/XGMAC 2-5 register ranges.

Clarify that the common parent and rate apply to the NSSCC PPE clocks;
the GCC sleep clock has a separate parent.

Signed-off-by: Til Kaiser <mail@tk154.de>
---
 drivers/net/ethernet/qualcomm/ppe/ppe.c | 72 +++++++++++++++++++++++--
 drivers/net/ethernet/qualcomm/ppe/ppe.h |  2 +
 2 files changed, 71 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe.c b/drivers/net/ethernet/qualcomm/ppe/ppe.c
index a374bf014e79..0a98ee7846f4 100644
--- a/drivers/net/ethernet/qualcomm/ppe/ppe.c
+++ b/drivers/net/ethernet/qualcomm/ppe/ppe.c
@@ -20,11 +20,14 @@
 
 #define IPQ9574_PPE_CLK_RATE	353000000
 #define IPQ5424_PPE_CLK_RATE	375000000
+#define IPQ5332_PPE_CLK_RATE	200000000
 
 /* 6 physical ports, 1 EDMA FIFO and 1 EIP FIFO. */
 #define IPQ9574_PPE_PORT_MAX		8
 /* 3 physical ports and 1 EDMA FIFO. */
 #define IPQ5424_PPE_PORT_MAX		4
+/* 2 physical ports and 1 EDMA FIFO. */
+#define IPQ5332_PPE_PORT_MAX		3
 
 /**
  * struct ppe_of_data - PPE private data of IPQ SoC
@@ -113,6 +116,29 @@ static const struct icc_bulk_data ipq5424_ppe_icc_data[] = {
 	},
 };
 
+static const struct icc_bulk_data ipq5332_ppe_icc_data[] = {
+	{
+		.name = "ppe",
+		.avg_bw = 0,
+		.peak_bw = 0,
+	},
+	{
+		.name = "ppe_cfg",
+		.avg_bw = 0,
+		.peak_bw = 0,
+	},
+	{
+		.name = "qos_gen",
+		.avg_bw = 6000,
+		.peak_bw = 6000,
+	},
+	{
+		.name = "timeout_ref",
+		.avg_bw = 6000,
+		.peak_bw = 6000,
+	},
+};
+
 static const struct regmap_range ppe_readable_ranges[] = {
 	regmap_reg_range(0x0, 0x1ff),		/* Global */
 	regmap_reg_range(0x400, 0x5ff),		/* LPI CSR */
@@ -187,6 +213,36 @@ static const struct regmap_config regmap_config_ipq5424 = {
 	.max_register = 0xbef800,
 };
 
+/* For IPQ5332, there are only two Ethernet ports, the register space of
+ * GMAC/XGMAC 2-5 is unavailable.
+ */
+static const struct regmap_range ppe_reserved_ranges_ipq5332[] = {
+	regmap_reg_range(0x1400, 0x15ff),	/* GMAC2 */
+	regmap_reg_range(0x1600, 0x17ff),	/* GMAC3 */
+	regmap_reg_range(0x1800, 0x19ff),	/* GMAC4 */
+	regmap_reg_range(0x1a00, 0x1bff),	/* GMAC5 */
+	regmap_reg_range(0x508000, 0x50bfff),	/* XGMAC2 */
+	regmap_reg_range(0x50c000, 0x50ffff),	/* XGMAC3 */
+	regmap_reg_range(0x510000, 0x513fff),	/* XGMAC4 */
+	regmap_reg_range(0x514000, 0x517fff),	/* XGMAC5 */
+};
+
+static const struct regmap_access_table ppe_reg_table_ipq5332 = {
+	.yes_ranges = ppe_readable_ranges,
+	.n_yes_ranges = ARRAY_SIZE(ppe_readable_ranges),
+	.no_ranges = ppe_reserved_ranges_ipq5332,
+	.n_no_ranges = ARRAY_SIZE(ppe_reserved_ranges_ipq5332),
+};
+
+static const struct regmap_config regmap_config_ipq5332 = {
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.rd_table = &ppe_reg_table_ipq5332,
+	.wr_table = &ppe_reg_table_ipq5332,
+	.max_register = 0xbef800,
+};
+
 static int ppe_clock_init_and_reset(struct ppe_device *ppe_dev,
 				    const struct ppe_of_data *data)
 {
@@ -219,9 +275,9 @@ static int ppe_clock_init_and_reset(struct ppe_device *ppe_dev,
 	if (ret)
 		return ret;
 
-	/* The PPE clocks have a common parent clock. Setting the clock
-	 * rate of "ppe" ensures the clock rate of all PPE clocks is
-	 * configured to the same rate.
+	/* The NSSCC PPE clocks (ppe, apb, ipe and btq) share a parent.
+	 * Setting the "ppe" rate also sets the rate of the other NSSCC
+	 * PPE clocks. The optional GCC sleep clock has a separate parent.
 	 */
 	clk = devm_clk_get(dev, "ppe");
 	if (IS_ERR(clk))
@@ -321,9 +377,19 @@ static const struct ppe_of_data ipq5424_data = {
 	.num_icc_paths = ARRAY_SIZE(ipq5424_ppe_icc_data),
 };
 
+static const struct ppe_of_data ipq5332_data = {
+	.type = IPQ5332_PPE,
+	.ppe_rate = IPQ5332_PPE_CLK_RATE,
+	.num_ports = IPQ5332_PPE_PORT_MAX,
+	.regmap_config = &regmap_config_ipq5332,
+	.icc_paths = ipq5332_ppe_icc_data,
+	.num_icc_paths = ARRAY_SIZE(ipq5332_ppe_icc_data),
+};
+
 static const struct of_device_id qcom_ppe_of_match[] = {
 	{ .compatible = "qcom,ipq9574-ppe", .data = &ipq9574_data },
 	{ .compatible = "qcom,ipq5424-ppe", .data = &ipq5424_data },
+	{ .compatible = "qcom,ipq5332-ppe", .data = &ipq5332_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, qcom_ppe_of_match);
diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe.h b/drivers/net/ethernet/qualcomm/ppe/ppe.h
index 33b876d2e079..ff4c87ae57a0 100644
--- a/drivers/net/ethernet/qualcomm/ppe/ppe.h
+++ b/drivers/net/ethernet/qualcomm/ppe/ppe.h
@@ -17,6 +17,7 @@ struct dentry;
  * enum ppe_type - PPE device type.
  * @IPQ9574_PPE: PPE device of IPQ9574.
  * @IPQ5424_PPE: PPE device of IPQ5424.
+ * @IPQ5332_PPE: PPE device of IPQ5332.
  *
  * PPE type is used to identify the PPE device of the different
  * IPQ platform.
@@ -24,6 +25,7 @@ struct dentry;
 enum ppe_type {
 	IPQ9574_PPE,
 	IPQ5424_PPE,
+	IPQ5332_PPE,
 };
 
 /**
-- 
2.56.1

