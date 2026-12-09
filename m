Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814935;
	b=RvtU0PnM7AfnITVz0zEp8E23129Bx7gN4H3qxVqrkFMAyUgfQZi1lnUkvholSsAb1kMw
	 1oKsPl5Ivu+ZsLnivIHXxrkQiB/OvmFXAzzITDXMJW4TVQCaUUgahiUhDK6KfwkcQGqK6
	 RaACsB9g9Rku+blQm6byXN6KovJPnV5qRosybt/FSgRG0DhAEnWFAB1KjqYfULy0a3yXs
	 5QNE/l7ABHVphgohRHs9M3TvE5D8YFisdBSzF8YSDKhKfDdqRNy3sQ114MNF0gnqUlxbW
	 CJjFtd27bYs5MXDSidtBGy0Igqw0mKlAmu+wVwUXz6zCEL1GruFgI/T507vsQ4jCs4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814935;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=DZmCVb2couPvoVdBcAATUSjq6cvkNEdBnyiiV5P/8jc=;
	b=qxlHExErj9y0gt+y/A0rleZLl//CXcKeEV4zZqPmVGOhGe37zGjWvvDoCcoR/fWnuGsi
	 l+3QrAuk+txNim/qyP7nNzALJ8a1j34+i2ftGtI0VMaaPoQm+okeCNR+OLp9Rb0PTLUJY
	 2oM5uVyjrUltZ0W4AyWtljjp/Z8xacrU+bCTZtcggC/WaFAyHMhqFIN4xQLmWmUF9iUIW
	 5zX27579QE8LWkIa9nsrA+Q48m8xLMcpEKBYg6osoCiqtD4qmvOQrlWEywbAxNL6/Mhi8
	 SfuC21/xfyBifXV7hvnmlCVxcGN/+6WXcnBVgCOGxAVy26PmAfvo2dPkgiplGlZRKAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gb+zG8Uf;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7385606A31D;
	Wed,  9 Dec 2026 11:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7385606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gb+zG8Uf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DZ
	mCVb2couPvoVdBcAATUSjq6cvkNEdBnyiiV5P/8jc=; b=gb+zG8UfWuJ7YZQ6oB
	cTq5z+L8MdPOKNpFs1/pVWOA6W6AWAXpBQfXir7/s/LfYqOAe/cChWCoAOiLB3Pl
	0geK/ltNjZAV4aE7VMy49tcAea8EsWbJVeRxK++jGMTfLna9VGYf72xDR8+++VtP
	hrdY3Rc0NVHAKpVcTMrRiolQY=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXP0kiOBlrJ5jVNg--.4755S3;
	Wed, 09 Dec 2026 19:14:44 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH v8 1/2] bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151 support
Date: Wed,  9 Dec 2026 19:14:39 +0800
Message-ID: <94f44f8e72db6dd8dd9167e2aecd8309706e1ecc.1796814618.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796814618.git.zwq2226404116@163.com>
References: <cover.1796814618.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wDXP0kiOBlrJ5jVNg--.4755S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr45ZFy3KryUCF43ZF1DKFg_yoW3Kr4kpF
	WfArZ5tr4kJw15WFW8A34kGF9Yvan8GryUKrsrKw1Ig3WFya18XFWkK347tFyYvw4vgr1F
	qrnIkryxuanrJrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRq9aPUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9AQ4j2sZOCSWzwAA3w

Add MHI PCIe device configuration for Rolling Wireless modules:

- RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
  NMEA and IP_HW0
- RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
- RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM

Share one channel and event table for RW135R-GL and RW151 MBIM SKUs.
Keep a separate channel and event config for the SP variant so future
SP-only tuning does not affect other Rolling modules.

Register PCI_DEVICE_SUB entries on QCOM 0x011a (sdx35) and 0x0309 (sdx75):
Rolling sub-vendor 0x2099 with PCI_ANY_ID sub-device where MHI layout is
shared; explicit 1502 before the wildcard; HP OEM via PCI_VENDOR_ID_HP
and PCI_ANY_ID.

Add PCI_VENDOR_ID_ROLLING_WIRELESS to pci_ids.h for the official PCI
subsystem vendor ID; pci_generic uses numeric 0x2099 in the ID table.

Use Rolling-specific EDL firmware paths under qcom/sdx35/rolling/ and
qcom/sdx75/rolling/.

Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, DIAG, ADB,
suspend-to-RAM)
Tested-on: Rolling RW151 hardware (MHI probe, MBIM, DIAG, ADB,
suspend-to-RAM)

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
 drivers/bus/mhi/host/pci_generic.c | 127 +++++++++++++++++++++++++++++
 include/linux/pci_ids.h            |   2 +
 2 files changed, 129 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index b636e2c23b4d..7444b314d635 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -948,6 +948,121 @@ static const struct mhi_pci_dev_info mhi_netprisma_fcun69_info = {
 	.sideband_wake = true,
 };
 
+static const struct mhi_channel_config mhi_rolling_generic_channels[] = {
+	MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
+	MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
+	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
+	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
+};
+
+static struct mhi_event_config mhi_rolling_generic_events[] = {
+	MHI_EVENT_CONFIG_CTRL(0, 128),
+	MHI_EVENT_CONFIG_DATA(1, 128),
+	MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
+	MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
+};
+
+static const struct mhi_controller_config modem_rolling_rw135r_config = {
+	.max_channels = 128,
+	.timeout_ms = 8000,
+	.num_channels = ARRAY_SIZE(mhi_rolling_generic_channels),
+	.ch_cfg = mhi_rolling_generic_channels,
+	.num_events = ARRAY_SIZE(mhi_rolling_generic_events),
+	.event_cfg = mhi_rolling_generic_events,
+};
+
+static const struct mhi_pci_dev_info mhi_rolling_rw135r_info = {
+	.name = "rolling-rw135r",
+	.edl = "qcom/sdx35/rolling/prog_firehose_ddr.elf",
+	.config = &modem_rolling_rw135r_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+	.edl_trigger = true,
+};
+
+static const struct mhi_controller_config modem_rolling_rw151_config = {
+	.max_channels = 128,
+	.timeout_ms = 8000,
+	.num_channels = ARRAY_SIZE(mhi_rolling_generic_channels),
+	.ch_cfg = mhi_rolling_generic_channels,
+	.num_events = ARRAY_SIZE(mhi_rolling_generic_events),
+	.event_cfg = mhi_rolling_generic_events,
+};
+
+static const struct mhi_pci_dev_info mhi_rolling_rw151_info = {
+	.name = "rolling-rw151",
+	.edl = "qcom/sdx75/rolling/prog_firehose_lite.elf",
+	.config = &modem_rolling_rw151_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+	.edl_trigger = true,
+};
+
+static const struct mhi_channel_config mhi_rolling_rw151_sp_channels[] = {
+	MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_UL(14, "QMI", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(15, "QMI", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
+	MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
+	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
+	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
+};
+
+/* SP (2099:1502): same as generic today; kept separate so SP-only tuning
+ * does not affect MBIM SKUs sharing mhi_rolling_generic_events.
+ */
+static struct mhi_event_config mhi_rolling_rw151_sp_events[] = {
+	MHI_EVENT_CONFIG_CTRL(0, 128),
+	MHI_EVENT_CONFIG_DATA(1, 128),
+	MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
+	MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
+};
+
+static const struct mhi_controller_config modem_rolling_rw151_sp_config = {
+	.max_channels = 128,
+	.timeout_ms = 8000,
+	.num_channels = ARRAY_SIZE(mhi_rolling_rw151_sp_channels),
+	.ch_cfg = mhi_rolling_rw151_sp_channels,
+	.num_events = ARRAY_SIZE(mhi_rolling_rw151_sp_events),
+	.event_cfg = mhi_rolling_rw151_sp_events,
+};
+
+static const struct mhi_pci_dev_info mhi_rolling_rw151_sp_info = {
+	.name = "rolling-rw151",
+	.edl = "qcom/sdx75/rolling/prog_firehose_lite.elf",
+	.config = &modem_rolling_rw151_sp_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+	.edl_trigger = true,
+};
+
 /* Keep the list sorted based on the PID. New VID should be added as the last entry */
 static const struct pci_device_id mhi_pci_id_table[] = {
 	{PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0116),
@@ -961,6 +1076,9 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 	/* Telit FE912C04 (sdx35) */
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x1c5d, 0x2045),
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe912c04_info },
+	/* Rolling RW135R-GL (sdx35) */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x2099, PCI_ANY_ID),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw135r_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx35_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
@@ -995,6 +1113,15 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 	/* Telit FE990B40 (sdx72) */
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x1c5d, 0x2025),
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe990b40_info },
+	/* Rolling RW151 (sdx75), SP variant */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x2099, 0x1502),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw151_sp_info },
+	/* Rolling RW151 (sdx75), Generic variant */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x2099, PCI_ANY_ID),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw151_info },
+	/* Rolling RW151 (sdx75), HP variant */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_HP, PCI_ANY_ID),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw151_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0309),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx75_info },
 	/* QDU100, x100-DU */
diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
index 63774ae2bf71..e4c5eb9fa3a1 100644
--- a/include/linux/pci_ids.h
+++ b/include/linux/pci_ids.h
@@ -2644,6 +2644,8 @@
 #define PCI_DEVICE_ID_SPACEMIT_K1	0x0001
 #define PCI_DEVICE_ID_SPACEMIT_K3	0x0002
 
+#define PCI_VENDOR_ID_ROLLING_WIRELESS	0x2099
+
 #define PCI_VENDOR_ID_PICOHEART		0x20fa
 
 #define PCI_VENDOR_ID_HINT             0x3388
-- 
2.53.0

