Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708454;
	b=c5aT38jv7CJRS7WjwyFfEmKM+I09jMamkJfbRTF2cqGwP1Vh8LiCyiGf5RIFJOgWB7Xm
	 fPZwottTTrvcBpFXSK5BARhnbhiMcQ45qy9UDPxJHpq9tuNbpRkq8GKZ2ZoL5M8PKapLz
	 0hTnc60NvR/EHgRaAaWgvWJPzpONiHTwIXCwQ1bcuIdxARWiL5wvM6tue3xHmgFzoKUO6
	 H2JJ5i50GRdIfLULEYOCLYqa61t6OR+wfvjQwTL/d08QBdvx7weRxD4OlItdpD7YcxMer
	 FE291kSp/hgWOmLDVoGmosfqWt+3IlC2JAOLuXIn3Wwx6R2KB5KqttwMiZxPz8j0wqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708454;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bbMyX59ucl3m5EouE44F8oZB8CDR4944G5q5OTuVjTk=;
	b=1d6SDRwjPZgbQbhmdPMhfAofi52oB6thI7N0wSob7OpylWI8faDzNc+5ug3vi5MF9SR4
	 Ai4GDpOtyMaB81d104KhAIdIli/TNfV5qd1OXZLF9+doCKwSIdJyYGWVGczIzzDEGim/q
	 ruYCvPqIB+oEulMYHFxL+tICEjxwf1Y8Ifo3EEizz/1NrYPRL2W4kaIhTXwqTF2Ta8D0m
	 rU+2dFqobPEnenVlDGhK0lwyr2Q00AJf2yCPMVFwwdJpAnplcprxl8iWKCuPby1MdPJNw
	 vMShScu6VGOb00c6lNMLEv/taTWnM3F28TApMyD0J/6W/R9DNarKZZTcvxhC32YrClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="Oe/aD0+5";
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182B1606A690
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182B1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Oe/aD0+5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798708454; x=1830244454;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=bbMyX59ucl3m5EouE44F8oZB8CDR4944G5q5OTuVjTk=;
  b=Oe/aD0+5E1Q8wOZwLDgXxMdH4SvCAs9TNnDP9YTqERwIIVcIP7XD1jdU
   S6NPVEokHfImZR892tkDmRgQt0PMRs5PFaC3e6DIn0OGJ/sZ5aWkhoIEJ
   67BCghEiLVW1WYmBDQEaJjBFVloS0ygKG1a+2A/nVP4Sw66EEgQUWi+qc
   7RxxtUrmCprQWcKTPlARduCMH+8/gi9lKyZn23t9yae6eQDBDwfAyJ2za
   WCrF+1viLDcVDR8QVKBa9ccYArdXeSvl+YmneqtEyv0RVkpwnY1oham/n
   jrPv8nyZtpEXRl+WQ6VBUJ3806dDUxHJVx2RCJFO7EQmjIHCnFKi3nKDh
   Q==;
X-CSE-ConnectionGUID: 7MToVcf5SYiUKJx2aFE49w==
X-CSE-MsgGUID: a9JvcJjZSsuoieB99p6sQg==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38502126"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 09:14:11 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:23977]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id 4349cc21-2427-4911-b847-3480741b102e; Thu, 31 Dec 2026 09:14:11 +0000 (UTC)
X-Farcaster-Flow-ID: 4349cc21-2427-4911-b847-3480741b102e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 09:14:11 +0000
Received: from dev-dsk-giladben-1b-8ae09a52.eu-west-1.amazon.com (10.13.227.3)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 09:14:07 +0000
From: Gilad Ben Yakov <giladben@amazon.com>
To: Jakub Kicinski <kuba@kernel.org>, <netdev@vger.kernel.org>
CC: Gilad Ben Yakov <giladben@amazon.com>, Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>, David Woodhouse <dwmw@amazon.com>, "Zorik
 Machulsky" <zorik@amazon.com>, Alexander Matushevsky <matua@amazon.com>,
	Saeed Bshara <saeedb@amazon.com>, Matt Wilson <msw@amazon.com>, "Anthony
 Liguori" <aliguori@amazon.com>, Nafea Bshara <nafea@amazon.com>, "Evgeny
 Schmeilin" <evgenys@amazon.com>, Netanel Belgazal <netanel@amazon.com>, "Ali
 Saidi" <alisaidi@amazon.com>, Benjamin Herrenschmidt <benh@amazon.com>,
	Arthur Kiyanovski <akiyano@amazon.com>, David Arinzon <darinzon@amazon.com>,
	Evgeny Ostrovsky <evostrov@amazon.com>, "Ofir Tabachnik" <ofirt@amazon.com>,
	Yuval Sarna <ysarna@amazon.com>, Shai Brandes <shaibran@amazon.com>,
	<ena-linux-upstream-maintainers@amazon.com>, "Osama Abboud"
	<osamaabb@amazon.com>
Subject: [PATCH v1 net] net: ena: extend support to 256 reset reasons
Date: Thu, 31 Dec 2026 09:13:58 +0000
Message-ID: <20261231091402.3128-1-giladben@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The driver writes the reset reason to bits 28-31 of the DEV_CTL
register, which holds only 16 reasons (0-15). Reason 16,
ENA_REGS_RESET_RX_DESCRIPTOR_MALFORMED, added in [1], does not fit
and is written as 0, so the device sees a normal reset.

Extend the reset reason to 8 bits. Devices that advertise the
ENA_ADMIN_EXTENDED_RESET_REASONS capability read the 4 most significant
bits of the reason from bits 24-27. Bits 28-31 keep the 4 least
significant bits, so reasons 0-15 are written as before. On a device
without the capability, a reason above 15 is sent as
ENA_REGS_RESET_GENERIC.

[1]: See Fixes.

Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descriptors consistency")
Signed-off-by: Osama Abboud <osamaabb@amazon.com>
Signed-off-by: Gilad Ben Yakov <giladben@amazon.com>
---
 .../net/ethernet/amazon/ena/ena_admin_defs.h  |  1 +
 drivers/net/ethernet/amazon/ena/ena_com.c     | 23 +++++++++++++++++--
 drivers/net/ethernet/amazon/ena/ena_com.h     | 10 ++++++++
 .../net/ethernet/amazon/ena/ena_regs_defs.h   |  2 ++
 4 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/amazon/ena/ena_admin_defs.h b/drivers/net/ethernet/amazon/ena/ena_admin_defs.h
index 898ecd9..f504e64 100644
--- a/drivers/net/ethernet/amazon/ena/ena_admin_defs.h
+++ b/drivers/net/ethernet/amazon/ena/ena_admin_defs.h
@@ -70,6 +70,7 @@ enum ena_admin_aq_caps_id {
 	/* ENA SRD customer metrics */
 	ENA_ADMIN_ENA_SRD_INFO                      = 1,
 	ENA_ADMIN_CUSTOMER_METRICS                  = 2,
+	ENA_ADMIN_EXTENDED_RESET_REASONS	    = 3,
 };
 
 enum ena_admin_placement_policy_type {
diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/ethernet/amazon/ena/ena_com.c
index 9b14cdd..4ee853b 100644
--- a/drivers/net/ethernet/amazon/ena/ena_com.c
+++ b/drivers/net/ethernet/amazon/ena/ena_com.c
@@ -2358,6 +2358,7 @@ void ena_com_aenq_intr_handler(struct ena_com_dev *ena_dev, void *data)
 int ena_com_dev_reset(struct ena_com_dev *ena_dev,
 		      enum ena_regs_reset_reason_types reset_reason)
 {
+	u32 reset_reason_msb, reset_reason_lsb;
 	u32 stat, timeout, cap, reset_val;
 	int rc;
 
@@ -2383,8 +2384,26 @@ int ena_com_dev_reset(struct ena_com_dev *ena_dev,
 
 	/* start reset */
 	reset_val = ENA_REGS_DEV_CTL_DEV_RESET_MASK;
-	reset_val |= (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT) &
-		     ENA_REGS_DEV_CTL_RESET_REASON_MASK;
+
+	/* For backward compatibility, device will interpret
+	 * bits 24-27 as MSB, bits 28-31 as LSB
+	 */
+	reset_reason_lsb = FIELD_GET(ENA_RESET_REASON_LSB_MASK, reset_reason);
+
+	reset_reason_msb = FIELD_GET(ENA_RESET_REASON_MSB_MASK, reset_reason);
+
+	reset_val |= reset_reason_lsb << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT;
+
+	if (ena_com_get_cap(ena_dev, ENA_ADMIN_EXTENDED_RESET_REASONS))
+		reset_val |= reset_reason_msb << ENA_REGS_DEV_CTL_RESET_REASON_EXT_SHIFT;
+	else if (reset_reason_msb) {
+		/* In case the device does not support intended
+		 * extended reset reason fallback to generic
+		 */
+		reset_val = ENA_REGS_DEV_CTL_DEV_RESET_MASK;
+		reset_val |= (ENA_REGS_RESET_GENERIC << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT) &
+			      ENA_REGS_DEV_CTL_RESET_REASON_MASK;
+	}
 	writel(reset_val, ena_dev->reg_bar + ENA_REGS_DEV_CTL_OFF);
 
 	/* Write again the MMIO read request address */
diff --git a/drivers/net/ethernet/amazon/ena/ena_com.h b/drivers/net/ethernet/amazon/ena/ena_com.h
index 64df2c4..e0253b4 100644
--- a/drivers/net/ethernet/amazon/ena/ena_com.h
+++ b/drivers/net/ethernet/amazon/ena/ena_com.h
@@ -19,6 +19,8 @@
 #include <linux/wait.h>
 #include <linux/netdevice.h>
 
+#include <linux/bitfield.h>
+
 #include "ena_common_defs.h"
 #include "ena_admin_defs.h"
 #include "ena_eth_io_defs.h"
@@ -42,6 +44,14 @@
 #define ADMIN_CQ_SIZE(depth)	((depth) * sizeof(struct ena_admin_acq_entry))
 #define ADMIN_AENQ_SIZE(depth)	((depth) * sizeof(struct ena_admin_aenq_entry))
 
+/* Macros used to extract LSB/MSB from the
+ * enums defining the reset reasons
+ */
+#define ENA_RESET_REASON_LSB_OFFSET			    0
+#define ENA_RESET_REASON_LSB_MASK			    0xf
+#define ENA_RESET_REASON_MSB_OFFSET			    4
+#define ENA_RESET_REASON_MSB_MASK			    0xf0
+
 #define ENA_CUSTOMER_METRICS_BUFFER_SIZE 512
 
 /*****************************************************************************/
diff --git a/drivers/net/ethernet/amazon/ena/ena_regs_defs.h b/drivers/net/ethernet/amazon/ena/ena_regs_defs.h
index 51068dc..2624500 100644
--- a/drivers/net/ethernet/amazon/ena/ena_regs_defs.h
+++ b/drivers/net/ethernet/amazon/ena/ena_regs_defs.h
@@ -104,6 +104,8 @@ enum ena_regs_reset_reason_types {
 #define ENA_REGS_DEV_CTL_QUIESCENT_MASK                     0x4
 #define ENA_REGS_DEV_CTL_IO_RESUME_SHIFT                    3
 #define ENA_REGS_DEV_CTL_IO_RESUME_MASK                     0x8
+#define ENA_REGS_DEV_CTL_RESET_REASON_EXT_SHIFT             24
+#define ENA_REGS_DEV_CTL_RESET_REASON_EXT_MASK              0xf000000
 #define ENA_REGS_DEV_CTL_RESET_REASON_SHIFT                 28
 #define ENA_REGS_DEV_CTL_RESET_REASON_MASK                  0xf0000000
 
-- 
2.47.3

