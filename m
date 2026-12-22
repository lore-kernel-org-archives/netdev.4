Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966603;
	b=3Bk/5LstemHiX8gbDokLBNflpCRnl58Y23lq7jLxIwDAqaR2Nh4osr92BVZIzDEhPGYV
	 95Iure9mOgQddm02mh8G620fqalUWcsxSQIlCu0Uz5peDYV55ITIwhxlfCypg/Bqh+T6t
	 yIQRoPRbVr3uN2F/8G9gS6gQzXi10Ee8dpCZM4FEqqDR3SVGWcJLndN6ri044idmKoTWT
	 Um+Nx4wuoRgjM9Et2azXM0co0pbhflEBS4K3+J3Iiu0zvcgGbwQegJu/CYhtdJDEQJMCD
	 6/E/jLQAbJFSMY48BWn6ldzTQkaZR2nl56hpnGL1MEJi9d70StQzbjlzjZDOsHF+Rdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+KA57Scy7JxC+OpVV7xjy9p/YpFa2dkrBShLLF9JlaY=;
	b=AwHiF1NJKjGZFxoFA/IBWLjXF2ZeY2XVK7RYaMA0mQP6l7xnrFyM+6j33Lq7YX533Dw2
	 HixZYGbuYZZP9TempsHQLx8wDTHJDGpdNS2TtRf19W4yJhlE93+w7Yw8CuYJzW626WM0T
	 LpsiCS226dYAk4O/fD5+9ngR1TXRwSInVekEAO6WaaIa9/q2h7iAf1jboG6Y56iGTw7fp
	 mwOzScC9Gvo5Hp66kasCfsIVwmG+iXG9FM73wL1ag8y5JM3d5D7JujfewZl2LeSyQtI6Z
	 S15eynDd1xyzJlU/DIPiHS7ri93D0Dl8tDMWy+e3ZRDGB7X13aHojBeK0XKz4A33x2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EFgn1MI1;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8A3606A687
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8A3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EFgn1MI1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797966604; x=1829502604;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+KA57Scy7JxC+OpVV7xjy9p/YpFa2dkrBShLLF9JlaY=;
  b=EFgn1MI1lgCXK5Z53XjBmf1o25BnSV1THqYieYExUSOhrEQ9lJJUW9qO
   56kYMNc9reYTpRnHkZzruWjghqq7xGELPZn9cI81aPa+KL2Ib7yOwcU+P
   o9F7X0geXesW0TpUr/tT/vSE/LWc9AmpH8y9pliBQvxPaqU5a7UT66rrj
   1gGhcJS9LAWDXGsk45G7M61uKle4R0V3YX1rmwI3weHIgCdn21z/lXIxC
   GvxlnXrom1hlLgIMD3tm5y3KUMxgGpFTJXml4+klUg2bH0HhdFWSEGL4x
   +B9olB8iFzAPz5JQN28sw1ncZELExLnYA1Y+1C3HJ7L7SdrYKpIfUJS1M
   Q==;
X-CSE-ConnectionGUID: y+k2WrzQQdu90d/G6DjVWw==
X-CSE-MsgGUID: VObAuEoVT3CUK/+6CDijJw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7098754"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7098754"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:10:02 -0800
X-CSE-ConnectionGUID: zX12lDNURUKk6UW9iCyRdg==
X-CSE-MsgGUID: w6Ndc1CKTD+UsAlRZQpAxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19000280"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa003.jf.intel.com with ESMTP; 22 Dec 2026 11:10:01 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	anthony.l.nguyen@intel.com,
	tactii@gmail.com,
	andrebrait@gmail.com,
	ivan.fedyunin@gmail.com
Subject: [PATCH net 5/6] e1000e: introduce new board type for Nova Lake PCH
Date: Tue, 22 Dec 2026 11:09:52 -0800
Message-ID: <20261222190954.3459950-6-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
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

From: Dima Ruinskiy <dima.ruinskiy@intel.com>

Commit 1fe4f45ea461 ("e1000e: Add support for the next LOM generation")
introduced the e1000_pch_nvp MAC type and related device IDs. However,
without a new board type, the device IDs were not associated with the
correct MAC type.

Fix this by introducing a new board type, to distinguish between Nova Lake
and previous generations of LAN devices. This allows limiting specific
configuration flows to their respective device families. For example -
the PHY access retry workaround, the PLL clock gate timeout change and the
forced 38400KHz system clock (SYSCFI).

Additionally, remap device IDs 0x5510 and 0x5511 to the new board type.
These IDs were originally reserved to Lunar Lake LAN, but never used in
the field and reallocated to Nova Lake platforms.

Fixes: 1fe4f45ea461 ("e1000e: Add support for the next LOM generation")
Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/e1000e/e1000.h   |  4 +++-
 drivers/net/ethernet/intel/e1000e/hw.h      |  4 ++--
 drivers/net/ethernet/intel/e1000e/ich8lan.c | 20 ++++++++++++++++++++
 drivers/net/ethernet/intel/e1000e/netdev.c  | 17 +++++++++--------
 4 files changed, 34 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index 704284188f23..b662ff2b715f 100644
--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -118,7 +118,8 @@ enum e1000_boards {
 	board_pch_tgp,
 	board_pch_adp,
 	board_pch_mtp,
-	board_pch_ptp
+	board_pch_ptp,
+	board_pch_nvp
 };
 
 struct e1000_ps_page {
@@ -530,6 +531,7 @@ extern const struct e1000_info e1000_pch_tgp_info;
 extern const struct e1000_info e1000_pch_adp_info;
 extern const struct e1000_info e1000_pch_mtp_info;
 extern const struct e1000_info e1000_pch_ptp_info;
+extern const struct e1000_info e1000_pch_nvp_info;
 extern const struct e1000_info e1000_es2_info;
 
 void e1000e_ptp_init(struct e1000_adapter *adapter);
diff --git a/drivers/net/ethernet/intel/e1000e/hw.h b/drivers/net/ethernet/intel/e1000e/hw.h
index c7ac599e5a7a..259b5fb8dda7 100644
--- a/drivers/net/ethernet/intel/e1000e/hw.h
+++ b/drivers/net/ethernet/intel/e1000e/hw.h
@@ -112,14 +112,14 @@ struct e1000_hw;
 #define E1000_DEV_ID_PCH_ADP_I219_V19		0x550D
 #define E1000_DEV_ID_PCH_LNP_I219_LM20		0x550E
 #define E1000_DEV_ID_PCH_LNP_I219_V20		0x550F
-#define E1000_DEV_ID_PCH_LNP_I219_LM21		0x5510
-#define E1000_DEV_ID_PCH_LNP_I219_V21		0x5511
 #define E1000_DEV_ID_PCH_ARL_I219_LM24		0x57A0
 #define E1000_DEV_ID_PCH_ARL_I219_V24		0x57A1
 #define E1000_DEV_ID_PCH_PTP_I219_LM25		0x57B3
 #define E1000_DEV_ID_PCH_PTP_I219_V25		0x57B4
 #define E1000_DEV_ID_PCH_PTP_I219_LM27		0x57B7
 #define E1000_DEV_ID_PCH_PTP_I219_V27		0x57B8
+#define E1000_DEV_ID_PCH_NVL_I219_LM28		0x5510
+#define E1000_DEV_ID_PCH_NVL_I219_V28		0x5511
 #define E1000_DEV_ID_PCH_NVL_I219_LM29		0x57B9
 #define E1000_DEV_ID_PCH_NVL_I219_V29		0x57BA
 
diff --git a/drivers/net/ethernet/intel/e1000e/ich8lan.c b/drivers/net/ethernet/intel/e1000e/ich8lan.c
index aa90e0ce8aca..01201a3f49f8 100644
--- a/drivers/net/ethernet/intel/e1000e/ich8lan.c
+++ b/drivers/net/ethernet/intel/e1000e/ich8lan.c
@@ -6240,3 +6240,23 @@ const struct e1000_info e1000_pch_ptp_info = {
 	.phy_ops		= &ich8_phy_ops,
 	.nvm_ops		= &spt_nvm_ops,
 };
+
+const struct e1000_info e1000_pch_nvp_info = {
+	.mac			= e1000_pch_nvp,
+	.flags			= FLAG_IS_ICH
+				  | FLAG_HAS_WOL
+				  | FLAG_HAS_HW_TIMESTAMP
+				  | FLAG_HAS_CTRLEXT_ON_LOAD
+				  | FLAG_HAS_AMT
+				  | FLAG_HAS_FLASH
+				  | FLAG_HAS_JUMBO_FRAMES
+				  | FLAG_APME_IN_WUC,
+	.flags2			= FLAG2_HAS_PHY_STATS
+				  | FLAG2_HAS_EEE,
+	.pba			= 26,
+	.max_hw_frame_size	= 9022,
+	.get_variants		= e1000_get_variants_ich8lan,
+	.mac_ops		= &ich8_mac_ops,
+	.phy_ops		= &ich8_phy_ops,
+	.nvm_ops		= &spt_nvm_ops,
+};
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 4bab059dff24..4a90caf624fc 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -57,6 +57,7 @@ static const struct e1000_info *e1000_info_tbl[] = {
 	[board_pch_adp]		= &e1000_pch_adp_info,
 	[board_pch_mtp]		= &e1000_pch_mtp_info,
 	[board_pch_ptp]		= &e1000_pch_ptp_info,
+	[board_pch_nvp]		= &e1000_pch_nvp_info,
 };
 
 static const struct dmi_system_id disable_k1_list[] = {
@@ -8195,12 +8196,6 @@ static const struct pci_device_id e1000_pci_tbl[] = {
 	}, {
 		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_LNP_I219_V20),
 		.driver_data = board_pch_mtp,
-	}, {
-		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_LNP_I219_LM21),
-		.driver_data = board_pch_mtp,
-	}, {
-		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_LNP_I219_V21),
-		.driver_data = board_pch_mtp,
 	}, {
 		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_ARL_I219_LM24),
 		.driver_data = board_pch_mtp,
@@ -8219,12 +8214,18 @@ static const struct pci_device_id e1000_pci_tbl[] = {
 	}, {
 		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_PTP_I219_V27),
 		.driver_data = board_pch_ptp,
+	}, {
+		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_NVL_I219_LM28),
+		.driver_data = board_pch_nvp,
+	}, {
+		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_NVL_I219_V28),
+		.driver_data = board_pch_nvp,
 	}, {
 		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_NVL_I219_LM29),
-		.driver_data = board_pch_ptp,
+		.driver_data = board_pch_nvp,
 	}, {
 		PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_NVL_I219_V29),
-		.driver_data = board_pch_ptp
+		.driver_data = board_pch_nvp
 	},
 
 	{ }	/* terminate list */
-- 
2.47.1

