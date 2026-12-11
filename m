Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986887;
	b=j1zvtKt+LZ5vj2P2kvvoZnSgaJL8SY6gy2vMFlmuuIMPcSZUhEh7ckjZzAQThqu8a2H3
	 tvqViCr9yDOF6B7mosDC2iKLzRR925Y2V0sPH9X4aK75Lg+L+bYlzoemi3X0FbwAFeaP2
	 jd4tC6pypg6uUcihnKLMQwcHM+LHE3iBmkTB/mHr+V1s0fWraYvtiYORSLAAxlN3e05fk
	 JRe0PKpl6DPW0d4bpRL8vd8xF3ApXs2aNhyAby1ztfo/BLC3ZbF93zo9hP2kyw8j9tBRc
	 10wDPzFrRPVIFJHANtpNEtm+g6Xp3AT44V1Byz9s+sIPGp84EWGhis5gx/XLGBYVUNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986887;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=haBVGvOYrnhQO2uCkQaH91FBHlS8vLmABeYj8442jQo=;
	b=hi+saKDaerOY3T5B0/8Hcl75iJ/mJa+xqkgywl2f1Onh/mXI9jOPxeTvGxbJrWkSyJBp
	 a/Xmst41B9AEWXUWLHD82rloijKeJ/VNxx0RVqDknckie0kEvFbZx5MP++MjwG+KK9Iui
	 Uo37adkf/f0dkbLlOtXtSeacE4D2ZuNp+ON02ymo5TvKqP1lk+hMjHokrTir+Y00+tVxh
	 TBLFOveLqfroCl8ZqcXnVLM8nKrd2tgF1NjNKzP84PGdMSRdWrQkp/qg9i+7QpGm0ESL3
	 +lWCAx6zmRGoEVYutYGcQgrJ+j39e/daEmgPCQzTldtj+Q/d5XPFwv0rifkcnUaZDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Yo+t85Ps;
	arc=none smtp.remote-ip=209.85.221.227
Received: from mail-vk1-f227.google.com (mail-vk1-f227.google.com [209.85.221.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72088606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72088606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Yo+t85Ps
Received: by mail-vk1-f227.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so576082e0c.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986886; x=1797591686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haBVGvOYrnhQO2uCkQaH91FBHlS8vLmABeYj8442jQo=;
        b=ypWZItIbvaL+IQi8+/UYnYgvxvrJQ/DNM5A4DfqRvCuIkLNU4xnlfOnEv6G0w3t00A
         g2rNH6biTsnzsuA3YotOXBdg7jj3IULmJp+G8u5CaDypWsQ9o/DMc6MOXhuJ1wT3tIcu
         4xcRbHl5AkqNY1DMAgFIU0pc6ki1YHzaOnU3lydF2njp8W50x7MTyiVwKboNzoYuVNZY
         DpR1LA24YxxfGT/bivqLZ/RYHrdCICYD/Ax1wF5JaY1qamGPhrA+EMDOS0dfKimzot5F
         RSWNXOYQFLrUE46RTMQ23XYvfxgytVLi6L8pmOdI1oQBIKAjblkG6NkM0vExZMqLu5vC
         5qtA==
X-Gm-Message-State: AB4q+uEdbh5UWjQupIl681hjf4txp1skB2gdsvXCnka2R7uOlgJIesY4
	ZWxYsMbAN04GRE5aaSMdWxhWF/dAZwx6VhbMFtBr8Fr9hhLCV58rn/wXFhU5XBin1ZLvayF/MIs
	mR3kDyZI2LnkfmZr4c+CnFA816e7vw2kDQuqNOV6T6ww5YaOS4qbRRLov7FA9FvkdGgfOkSqsMm
	AIaQQ2FUZPTfX5jUtY4nNnQEPFJxK7oit8Gv21cn85iPU8b9bcZSiWBN8Wu0vErABH7y6ac/+Ht
	euK/Mst2w+j2cYSO4E0yw==
X-Gm-Gg: AZFdTZdkUGtyxCaUq40vXTCJBQWZHlK3vbLalvrNaXXJVzzn2qCQl0/swbCxK4ZdnJl
	lQEnSKPqcq2kmslHq3zWODRkvE6/gYfGkjfRHYM5QTlvuY646vW9iJlvcjkZ3d+K6qI3d0RvnjD
	1MQUbMhYP3Lav1WHDvdvx51Ynh8oIhbWcsAlLNQptXhd+B8Q5x+yJqDj1OAJ5dmKthtIlGxRwsN
	X1FO5CwdWlQPwRZGpPRVieZgUl07l89Uf3VQr8LcQNLztCU7GV1DynlkA3n7vaLzKRv/0Pr5vLs
	eKQ5jlxoh+tYpdfGgF+kMh1dKv6EcdvMbUEqBzj0XGDJDX/8WHoI4YrB1M7/CzsBahWXao4iwzy
	fbKkD32aLn7b9QRVl6eNcIBeEkPQZSdnySygOd4Hiu1iKY+j6/ZGexfgPtwBz7LSE3RNWmskD8Y
	GzAYN5R3m7DM22+k4Lu7xpdQzw2ZFCYcJmFxM0Aaz1K/c=
X-Received: by 2002:a05:6122:f06:b0:5f0:12f8:d4c3 with SMTP id 71dfb90a1353d-5f0675d7de1mr2069084e0c.5.1796986886202;
        Fri, 11 Dec 2026 03:01:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a12d2b7a4csm84344241.7.2026.12.11.03.01.25
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:01:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso933174eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796986885; x=1797591685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haBVGvOYrnhQO2uCkQaH91FBHlS8vLmABeYj8442jQo=;
        b=Yo+t85Ps8pgzF1WQhjflDUNgoyJJhE0my0fpYhIDMh8i3XV2mOcT6YTxTMaJpsab/V
         OgRy6X5L97AI35Ee3HUxPsjKZUdv2RYKuGI7vhfjqf/9WzgmEEaAk8VOVFC4fGhIdou8
         YpRaAobqT5M9eltQYrhTPGstWC8SPl7NuPiS8=
X-Received: by 2002:a05:7300:7fa2:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389e35d8650mr2196814eec.7.1796986884651;
        Fri, 11 Dec 2026 03:01:24 -0800 (PST)
X-Received: by 2002:a05:7300:7fa2:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389e35d8650mr2196770eec.7.1796986883871;
        Fri, 11 Dec 2026 03:01:23 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e6ff316fsm4846774eec.0.2026.12.11.03.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:01:23 -0800 (PST)
From: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
To: mkubecek@suse.cz,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	vsrama-krishna.nemani@broadcom.com,
	vikas.gupta@broadcom.com,
	bhargava.marreddy@broadcom.com,
	ajit.khaparde@broadcom.com,
	Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>,
	Kumar Mudide <kumar.mudide@broadcom.com>
Subject: [PATCH ethtool-next 1/3] bnge: Add register dump support for Broadcom ThorUltra devices
Date: Fri, 11 Dec 2026 05:01:05 -0600
Message-ID: <20261211110107.188901-2-ramakrishna.koduri@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261211110107.188901-1-ramakrishna.koduri@broadcom.com>
References: <20261211110107.188901-1-ramakrishna.koduri@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The bnge driver supports the Broadcom ThorUltra family of Ethernet
devices. Add a register dump parser for it so that "ethtool -d <ifname>"
decodes the data returned by the driver's get_regs() callback instead of
printing an opaque hex dump. The parser is registered in the driver
table in ethtool.c and the new bnge.c is added to the build.

The register buffer is laid out as follows:

  Offset            Length   Content
  0x0000 - 0x310f   0x3110   PXP registers
  0x3110 onwards             PCIe statistics, present when the driver
                             reports a non-zero regs->version

Only the non-zero PXP registers are printed, as an offset/value pair.

ethtool_regs.version tells the parser which data is present, and each
version includes the data of the previous one:

  0  PXP registers only
  1  + PCIe statistics, base layout (96 bytes)

The PCIe statistics decoded by this patch (regs->version >= 1) are:

 - PL, DL and TLP signal integrity errors and the link integrity
 - TX/RX TLP and DLLP traffic rates
 - Equalization phase 0-3 times (ms). The device reports them as one
   64-bit value that packs four 16-bit phase times
 - PHY LTSSM histograms 0-3 and recovery histograms 0-1

They are decoded through a table that describes the name, offset, width
and print format of every counter, so that supporting further counters
only needs new table entries. A register buffer that is shorter than the
data it should hold is reported with an error instead of being read
past its end.

Reviewed-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Kumar Mudide <kumar.mudide@broadcom.com>
Reviewed-by: V.S.Rama Krishna Nemani <vsrama-krishna.nemani@broadcom.com>
Signed-off-by: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
---
 Makefile.am |   2 +-
 bnge.c      | 159 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 ethtool.c   |   1 +
 internal.h  |   3 +
 4 files changed, 164 insertions(+), 1 deletion(-)
 create mode 100644 bnge.c

diff --git a/Makefile.am b/Makefile.am
index db22be4..f915cac 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -28,7 +28,7 @@ ethtool_SOURCES += \
 		  sff-common.c sff-common.h module-common.c module-common.h \
 		  sfpid.c sfpdiag.c ixgbevf.c tse.c vmxnet3.c qsfp.c qsfp.h \
 		  fjes.c lan78xx.c igc.c cmis.c cmis.h bnxt.c cpsw.c lan743x.c \
-		  hns3.c fbnic.c hibmcge.c am65-cpsw-nuss.c
+		  hns3.c fbnic.c hibmcge.c am65-cpsw-nuss.c bnge.c
 endif
 
 if ENABLE_BASH_COMPLETION
diff --git a/bnge.c b/bnge.c
new file mode 100644
index 0000000..df680f1
--- /dev/null
+++ b/bnge.c
@@ -0,0 +1,159 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Code to dump registers for Broadcom ThorUltra Ethernet devices.
+ *
+ * Copyright (c) 2025-2026 Broadcom Inc.
+ */
+#include <stdio.h>
+#include "internal.h"
+
+/* Layout of the data returned by the bng_en driver for "ethtool -d":
+ *
+ *   0x0000 - BNGE_PXP_REG_LEN  PXP registers
+ *   BNGE_PXP_REG_LEN -         PCIe statistics, present only when
+ *                              regs->version is non-zero
+ */
+#define BNGE_PXP_REG_LEN	0x3110
+#define BNGE_PCIE_STATS_OFFSET	BNGE_PXP_REG_LEN
+#define BNGE_PCIE_STATS_V1_LEN	(12 * sizeof(u64))
+
+/* Description of one PCIe statistic.  @offset is counted in 16-bit words from
+ * the start of the PCIe statistics and @size is the width of the field in
+ * 16-bit words (1: u16, 2: u32, 4: u64).
+ *
+ * Some u64 counters hold several smaller values packed together.  The driver
+ * stores such a counter as one host-endian u64, so an entry with @bits set
+ * is read as the whole u64 and the value is taken from @bits bits starting at
+ * bit @shift.  This gives the same result on little- and big-endian hosts.
+ */
+struct bnge_pcie_stat {
+	const char *name;
+	u16 offset;
+	u8 size;
+	u8 shift;
+	u8 bits;
+	const char *format;
+};
+
+static const struct bnge_pcie_stat bnge_pcie_stats_v1[] = {
+	{ .name = "PL Signal integrity errors", .offset = 0, .size = 4,
+	  .format = "%llu" },
+	{ .name = "DL Signal integrity errors", .offset = 4, .size = 4,
+	  .format = "%llu" },
+	{ .name = "TLP Signal integrity errors", .offset = 8, .size = 4,
+	  .format = "%llu" },
+	{ .name = "Link integrity", .offset = 12, .size = 4, .format = "%llu" },
+	{ .name = "TX TLP traffic rate", .offset = 16, .size = 4,
+	  .format = "%llu" },
+	{ .name = "RX TLP traffic rate", .offset = 20, .size = 4,
+	  .format = "%llu" },
+	{ .name = "TX DLLP traffic rate", .offset = 24, .size = 4,
+	  .format = "%llu" },
+	{ .name = "RX DLLP traffic rate", .offset = 28, .size = 4,
+	  .format = "%llu" },
+	{ .name = "Equalization Phase 0 time(ms)", .offset = 32, .size = 4,
+	  .shift = 16, .bits = 16, .format = "0x%llx" },
+	{ .name = "Equalization Phase 1 time(ms)", .offset = 32, .size = 4,
+	  .shift = 0, .bits = 16, .format = "0x%llx" },
+	{ .name = "Equalization Phase 2 time(ms)", .offset = 32, .size = 4,
+	  .shift = 48, .bits = 16, .format = "0x%llx" },
+	{ .name = "Equalization Phase 3 time(ms)", .offset = 32, .size = 4,
+	  .shift = 32, .bits = 16, .format = "0x%llx" },
+	{ .name = "PHY LTSSM Histogram 0", .offset = 36, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PHY LTSSM Histogram 1", .offset = 38, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PHY LTSSM Histogram 2", .offset = 40, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "PHY LTSSM Histogram 3", .offset = 42, .size = 2,
+	  .format = "0x%llx" },
+	{ .name = "Recovery Histogram 0", .offset = 44, .size = 4,
+	  .shift = 0, .bits = 32, .format = "0x%llx" },
+	{ .name = "Recovery Histogram 1", .offset = 44, .size = 4,
+	  .shift = 32, .bits = 32, .format = "0x%llx" },
+};
+
+static u64 bnge_pcie_stat_val(const u8 *base, const struct bnge_pcie_stat *stat)
+{
+	const u8 *p = base + stat->offset * sizeof(u16);
+	u16 val16;
+	u32 val32;
+	u64 val64;
+
+	switch (stat->size) {
+	case 1:
+		memcpy(&val16, p, sizeof(val16));
+		return val16;
+	case 2:
+		memcpy(&val32, p, sizeof(val32));
+		return val32;
+	case 4:
+		memcpy(&val64, p, sizeof(val64));
+		if (stat->bits)
+			val64 = (val64 >> stat->shift) &
+				((1ULL << stat->bits) - 1);
+		return val64;
+	default:
+		return 0;
+	}
+}
+
+static int bnge_dump_pcie_stats(const struct ethtool_regs *regs,
+				const struct bnge_pcie_stat *stats,
+				size_t count, size_t end)
+{
+	const u8 *base = regs->data + BNGE_PCIE_STATS_OFFSET;
+	unsigned long long val;
+	size_t i;
+
+	if (regs->len < end) {
+		fprintf(stdout, "Length is too short, expected 0x%zx\n", end);
+		return -1;
+	}
+
+	for (i = 0; i < count; i++) {
+		fprintf(stdout, "%-30s : ", stats[i].name);
+		val = bnge_pcie_stat_val(base, &stats[i]);
+		fprintf(stdout, stats[i].format, val);
+		fprintf(stdout, "\n");
+	}
+
+	return 0;
+}
+
+static void bnge_dump_pxp_regs(const struct ethtool_regs *regs)
+{
+	u32 reg, i;
+
+	fprintf(stdout, "PXP Registers\n");
+	fprintf(stdout, "Offset\tValue\n");
+	fprintf(stdout, "------\t-------\n");
+	for (i = 0; i < BNGE_PXP_REG_LEN; i += sizeof(reg)) {
+		memcpy(&reg, &regs->data[i], sizeof(reg));
+		if (reg)
+			fprintf(stdout, "0x%04x\t0x%08x\n", i, reg);
+	}
+	fprintf(stdout, "\n");
+}
+
+int bnge_dump_regs(struct ethtool_drvinfo *info __maybe_unused,
+		   struct ethtool_regs *regs)
+{
+	if (regs->len < BNGE_PXP_REG_LEN) {
+		fprintf(stdout, "Length too short, expected at least 0x%x\n",
+			BNGE_PXP_REG_LEN);
+		return -1;
+	}
+
+	bnge_dump_pxp_regs(regs);
+
+	if (!regs->version)
+		return 0;
+
+	fprintf(stdout, "PCIe statistics:\n");
+	fprintf(stdout, "----------------\n");
+
+	return bnge_dump_pcie_stats(regs, bnge_pcie_stats_v1,
+				    ARRAY_SIZE(bnge_pcie_stats_v1),
+				    BNGE_PCIE_STATS_OFFSET +
+				    BNGE_PCIE_STATS_V1_LEN);
+}
diff --git a/ethtool.c b/ethtool.c
index 30a1d97..abbb6d9 100644
--- a/ethtool.c
+++ b/ethtool.c
@@ -1271,6 +1271,7 @@ static const struct {
 	{ "fec", fec_dump_regs },
 	{ "igc", igc_dump_regs },
 	{ "bnxt_en", bnxt_dump_regs },
+	{ "bng_en", bnge_dump_regs },
 	{ "cpsw-switch", cpsw_dump_regs },
 	{ "lan743x", lan743x_dump_regs },
 	{ "fsl_enetc", fsl_enetc_dump_regs },
diff --git a/internal.h b/internal.h
index 50d43cc..de540de 100644
--- a/internal.h
+++ b/internal.h
@@ -416,6 +416,9 @@ int igc_dump_regs(struct ethtool_drvinfo *info, struct ethtool_regs *regs);
 /* Broadcom Ethernet Controller */
 int bnxt_dump_regs(struct ethtool_drvinfo *info, struct ethtool_regs *regs);
 
+/* Broadcom ThorUltra Ethernet Controller */
+int bnge_dump_regs(struct ethtool_drvinfo *info, struct ethtool_regs *regs);
+
 /* TI CPSW Ethernet Switch */
 int cpsw_dump_regs(struct ethtool_drvinfo *info, struct ethtool_regs *regs);
 
-- 
2.52.0

