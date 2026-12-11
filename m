Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986900;
	b=vhAxvULC7W8PF5iuzZEP9HBSLRcgUums8pmL8CLqVvmJKp7rCyLcjSkcgTq6kZtuBYcl
	 jDpwggoWF4/Ctkeio7T6tcBqK9eczZQgDyec5e7RssOma1dUMnbErHtv0rvL3hilThMTn
	 UGjX3WuS6qI3++mJSPTNDFaGgsSKhE3fWEBhEdWlIn+axgDzrqilUE9x5zqukU9Rl0Eb4
	 0XZcgULG7N29ONJQMkq5Srheogugs6iWidA0LBJDNi/ORjtnQ/oSxGrCuxqqI91CflOUC
	 33nlGLK2KSQvZYr0c9h9eiF765DC/YQb7x65DkTi4rMG/Ulv/WDwj8GN5qXOVnVgfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986900;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1lsMHaC853ILB4EFceSwO5eQVpC5nb+YKuffUJjok2Q=;
	b=haRXvk6qIoLBr7BEoCcYAt5PP/4xESepV/Xn5ryi/qJzSOU75Y5gszFLPlC98AiL7rpU
	 1TvOnfASuA1KsTKmYB6t+t3fYRDc7YCokaEIpbqAB3GamR62NkQyXFkyRGBLQxPDlq+fF
	 zUVP6/nSxRwvUwve+kIYOCLGm9qTrXoqYEcZH7wl6xOSRjV7HSa1o7UNhAoVurIHV0fDd
	 E6vOEp86OKLKhcviTSz4O7nCmo3vj2OYWEtGYBnPWQjvq91vSboV9LXeIx0+tY/CdeKtW
	 FuX2bivd7J3RCmizWvnL4aVhWN5+E1NEhdjwUsgH5aMhAt3YiuYVY4KN2MJOfl8yqKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=D6hmKsGI;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A80606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A80606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=D6hmKsGI
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so544931a91.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986899; x=1797591699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1lsMHaC853ILB4EFceSwO5eQVpC5nb+YKuffUJjok2Q=;
        b=tc/aIXiMzQqmXYx3dVuuQPyZ6rNNMuWLt/ESnw07XgS+CBo7N+JVQ20VamncTzInbP
         +YaQ7FibAqE/abmOiI+aX24aGY45UbLmT6heX3dZNjxhB+NGvw0RJ7myJD/KEZLGtdGg
         XJbHyM4KCToqDPtsSpeqveIvzoy5i1897lacYv4dFQ/PgNMIv+lDmCN/hx4KrgLCZsTt
         0RsKe4B33fr43XnT51zn/XVIU515qKr0yOIRTtNKzapmEMMODXrndJx3h26M1xvIp7El
         EJgT41OZ92z8c6aBnc17T5xnVR0JtZ/Sq5fUxWjN/P4TENyNHhKyQShP5h/sUABYGIa6
         3SSQ==
X-Gm-Message-State: AB4q+uFqycBTHAW6e6uvuWnWDN/65Vn40RdOTv0Q2idNxzKYqzbeMcYo
	DV7KMrBn/hzo3tn6EAeLNPxJ9S0/2bXvOi4thGJhlu4f0Fdlhld9tib+uvkUdgVjS6B6EbD/Zwj
	13Kq/VHrG40SZNip8eWgtcmwhuj7MDQHjN4QNi93ArSnfwqnGw5qIkFbEXIYCB0nYIe9KcLC7U+
	KbhBnMBGsIDTDUiZvDX5VSZ7r1yYnmK6AZuebVu5T/DOQDaBG6n0z4xEg1yNa8lEauSi3o5Rg+1
	yB+forSHN0+s9pKwtdgNQ==
X-Gm-Gg: AZFdTZc1GTGa8oue3ETLuKIKNZ0/jYjDXZyNv+OhwhimtuAWIRwojCN5Hfe2pmcqXdx
	FoXVX0LTmZto1jzdjzchy6wkhzpCa0f5UCCl4j7Umeml3q8t6z7dsR2HT+/blfql8oc0JSPtPPj
	zLfnAuMYNxt71IXykPhix5NqwFWcQYiD1+XZNqxcvyY8uHrC0Iy0conks2rxuhtIEFwjS6MPLCK
	HUovk2RtePrNgLpGzxF3KEEb9fygm0DvTkud16znXSCx4ZkQbBWsBfnA2YRSXmrgGs+aCOru8OG
	MlaAtaNSRwZGqf9a1RwGAPNYlSz59J1sswq6iXgMMNUQmTNLBFH6O2LaDnJxlLT0d58FqD0vXjw
	QK5e3jb0tOctL6I4olGnTtV7+0jAOUkGWsSvlnv8969U2nb4L+gE0RNZKbaq78n98DeQ=
X-Received: by 2002:a17:90a:e7c2:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b8ba80cecamr2006515a91.40.1796986898900;
        Fri, 11 Dec 2026 03:01:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf3363fbsm921716a91.3.2026.12.11.03.01.38
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:01:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso806791eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796986897; x=1797591697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lsMHaC853ILB4EFceSwO5eQVpC5nb+YKuffUJjok2Q=;
        b=D6hmKsGIhiy7UU0BH0Yw0oM1nSkmq46bu8oVU6N0zb7j46nVCeOZxTYgIeZrMl/V8U
         TAA8+eZfQgm8uV7nL+k7WGEpJIRO/35k+0ZsUnajwNwzvtQ57CpBNL9vniHly//C4W21
         ZM/x64/oZTPODGIgRWrnNVuNkphteE+jmioL0=
X-Received: by 2002:a05:7300:cb84:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-389e36842demr2343330eec.23.1796986895411;
        Fri, 11 Dec 2026 03:01:35 -0800 (PST)
X-Received: by 2002:a05:7300:cb84:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-389e36842demr2343285eec.23.1796986894695;
        Fri, 11 Dec 2026 03:01:34 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e6ff316fsm4846774eec.0.2026.12.11.03.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:01:34 -0800 (PST)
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
	Muthavarapu Srilaxmi <srilaxmi.muthavarapu@broadcom.com>
Subject: [PATCH ethtool-next 3/3] bnge: Register dump support for adaptive QoS TX/RX MBUF counters
Date: Fri, 11 Dec 2026 05:01:07 -0600
Message-ID: <20261211110107.188901-4-ramakrishna.koduri@broadcom.com>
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

When the bnge driver reports regs->version 4, the register dump carries
the complete PCIe statistics (the version 3 layout) followed by the
adaptive QoS RX and TX MBUF configuration, queried from the firmware.
Decode and print both MBUF blocks:

  Offset            Length  Content
  0x3800 - 0x3877   0x78    RX MBUF configuration (120 bytes)
  0x3878 - 0x38db   0x64    reserved, not decoded
  0x38dc - 0x392b   0x50    TX MBUF configuration (80 bytes)

The 0x64 bytes between the RX and TX blocks are reserved. They are
skipped so that the TX block is read from the fixed offset 0x38dc. The
total register buffer length is 0x392c bytes.

Memory sizes are reported by the device in cells, so they are converted
to KiB using the reported cell size. For each direction the dump shows:

 - The shared pool memory, the total memory available and the cell size
 - The RoCE enabled COS, and for RX also the PFC enabled COS
 - For every enabled COS (0-7), the reserved, shared, shared combined
   and in-use memory, and for RX also the headroom and headroom
   combined memory

The firmware may support only one of the RX and TX queries, in which
case the driver leaves the unsupported direction zeroed and it is
printed as such. Each block is copied out of the register buffer before
it is used, and its length is checked first so that a short buffer is
reported with an error instead of being read past its end.

Reviewed-by: Bhargava Marreddy <bhargava.marreddy@broadcom.com>
Reviewed-by: Muthavarapu Srilaxmi <srilaxmi.muthavarapu@broadcom.com>
Signed-off-by: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
---
 bnge.c | 172 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 169 insertions(+), 3 deletions(-)

diff --git a/bnge.c b/bnge.c
index 7ee86d9..f21ac2b 100644
--- a/bnge.c
+++ b/bnge.c
@@ -16,6 +16,10 @@
  *                                version >= 1: V1 stats
  *                                version >= 2: V2 stats
  *                                version >= 3: V3 stats
+ *   BNGE_RX_MBUF_OFFSET -      adaptive QoS RX MBUF configuration,
+ *                              present when regs->version >= 4
+ *   BNGE_TX_MBUF_OFFSET -      adaptive QoS TX MBUF configuration,
+ *                              present when regs->version >= 4
  */
 #define BNGE_PXP_REG_LEN	0x3110
 #define BNGE_PCIE_STATS_OFFSET	BNGE_PXP_REG_LEN
@@ -30,6 +34,11 @@
 #define BNGE_PCIE_STATS_V3_END \
 	(BNGE_PCIE_STATS_V2_END + BNGE_PCIE_STATS_V3_LEN)
 
+#define BNGE_RX_MBUF_OFFSET	0x3800
+#define BNGE_TX_MBUF_OFFSET	0x38dc
+
+#define BNGE_MAX_COS		8
+
 /* Description of one PCIe statistic.  @offset is counted in 16-bit words from
  * the start of the PCIe statistics and @size is the width of the field in
  * 16-bit words (1: u16, 2: u32, 4: u64).  An entry without a @size is a
@@ -49,6 +58,42 @@ struct bnge_pcie_stat {
 	const char *format;
 };
 
+/* Adaptive QoS RX/TX MBUF configuration as laid out by the driver.  Memory
+ * sizes are reported in cells of @reg_*_cell_size bytes and the per-COS
+ * fields are only valid for the COS set in @reg_*_enabled_cos.
+ */
+struct bnge_mbuf_rx_info {
+	u16	reg_rx_shared_pool_cells;
+	u16	reg_rx_total_cells;
+	u8	reg_rx_cell_size;
+	u8	reg_rx_enabled_cos;
+	u8	reg_rx_llfc_enabled;
+	u8	reg_rx_pfc_enabled_cos;
+	u16	reg_rx_reserved_cells_cos[BNGE_MAX_COS];
+	u16	reg_rx_shared_cells_cos[BNGE_MAX_COS];
+	u16	reg_rx_shared_combined_cells_cos[BNGE_MAX_COS];
+	u16	reg_rx_headroom_cells_cos[BNGE_MAX_COS];
+	u16	reg_rx_headroom_combined_cells_cos[BNGE_MAX_COS];
+	u8	reg_rx_shared_pool_index_cos[BNGE_MAX_COS];
+	u8	reg_rx_roce_enabled_cos;
+	u8	reg_unused_0[7];
+	u16	reg_rx_cos_allocate[BNGE_MAX_COS];
+};
+
+struct bnge_mbuf_tx_info {
+	u16	reg_tx_shared_pool_cells;
+	u16	reg_tx_total_cells;
+	u8	reg_tx_cell_size;
+	u8	reg_tx_enabled_cos;
+	u8	reg_tx_roce_enabled_cos;
+	u8	reg_unused_0;
+	u16	reg_tx_reserved_cells_cos[BNGE_MAX_COS];
+	u16	reg_tx_shared_cells_cos[BNGE_MAX_COS];
+	u16	reg_tx_shared_combined_cells_cos[BNGE_MAX_COS];
+	u8	reg_tx_shared_pool_index_cos[BNGE_MAX_COS];
+	u16	reg_tx_cos_allocate[BNGE_MAX_COS];
+};
+
 static const struct bnge_pcie_stat bnge_pcie_stats_v1[] = {
 	{ .name = "PL Signal integrity errors", .offset = 0, .size = 4,
 	  .format = "%llu" },
@@ -328,6 +373,119 @@ static int bnge_dump_pcie_stats(const struct ethtool_regs *regs,
 	return 0;
 }
 
+static double bnge_cells_to_kib(u16 cells, u8 cell_size)
+{
+	return (double)cells * cell_size / 1024.0;
+}
+
+/* Print one line per COS set in @cos_mask using @fmt, which takes the COS
+ * index and the memory size in KiB.
+ */
+static void bnge_print_cos_mem(const char *fmt, u8 cos_mask, const u16 *cells,
+			       u8 cell_size)
+{
+	int i;
+
+	for (i = 0; i < BNGE_MAX_COS; i++) {
+		if ((cos_mask >> i) & 1)
+			fprintf(stdout, fmt, i,
+				bnge_cells_to_kib(cells[i], cell_size));
+	}
+}
+
+static void bnge_print_cos_flag(const char *fmt, u8 cos_mask)
+{
+	int i;
+
+	for (i = 0; i < BNGE_MAX_COS; i++) {
+		if ((cos_mask >> i) & 1)
+			fprintf(stdout, fmt, i);
+	}
+}
+
+static int bnge_dump_rx_mbuf(const struct ethtool_regs *regs)
+{
+	const size_t end = BNGE_RX_MBUF_OFFSET +
+			   sizeof(struct bnge_mbuf_rx_info);
+	struct bnge_mbuf_rx_info rx;
+	u8 cs, en;
+
+	if (regs->len < end) {
+		fprintf(stdout, "Length is too short, expected 0x%zx\n", end);
+		return -1;
+	}
+	memcpy(&rx, &regs->data[BNGE_RX_MBUF_OFFSET], sizeof(rx));
+	cs = rx.reg_rx_cell_size;
+	en = rx.reg_rx_enabled_cos;
+
+	fprintf(stdout, "\n\nRX MBUF Registers\n");
+	fprintf(stdout, "-----------------\n");
+	fprintf(stdout, "Rx shared pool memory (KiB)\t\t\t: %0.02f\n",
+		bnge_cells_to_kib(rx.reg_rx_shared_pool_cells, cs));
+	fprintf(stdout, "Rx total memory available (KiB)\t\t\t: %0.02f\n",
+		bnge_cells_to_kib(rx.reg_rx_total_cells, cs));
+	fprintf(stdout, "Cell size (bytes)\t\t\t\t: %u\n", cs);
+
+	bnge_print_cos_flag("Rx PFC Enabled COS%d\t\t\t\t: 1\n",
+			    rx.reg_rx_pfc_enabled_cos);
+	bnge_print_cos_flag("Rx RoCE Optimized COS%d\t\t\t\t: 1\n",
+			    rx.reg_rx_roce_enabled_cos);
+	bnge_print_cos_mem("Rx Reserved memory COS%d (KiB)\t\t\t: %0.02f\n",
+			   en, rx.reg_rx_reserved_cells_cos, cs);
+	bnge_print_cos_mem("Rx Shared memory COS%d (KiB)\t\t\t: %0.02f\n",
+			   en, rx.reg_rx_shared_cells_cos, cs);
+	bnge_print_cos_mem("Rx Shared Combined memory COS%d (KiB)\t\t"
+			   ": %0.02f\n",
+			   en, rx.reg_rx_shared_combined_cells_cos, cs);
+	bnge_print_cos_mem("Rx Headroom memory COS%d (KiB)\t\t\t: %0.02f\n",
+			   en, rx.reg_rx_headroom_cells_cos, cs);
+	bnge_print_cos_mem("Rx Headroom Combined memory COS%d (KiB)\t\t"
+			   ": %0.02f\n",
+			   en, rx.reg_rx_headroom_combined_cells_cos, cs);
+	bnge_print_cos_mem("Rx In-Use Memory COS%d (KiB)\t\t\t: %0.02f\n",
+			   en, rx.reg_rx_cos_allocate, cs);
+
+	return 0;
+}
+
+static int bnge_dump_tx_mbuf(const struct ethtool_regs *regs)
+{
+	const size_t end = BNGE_TX_MBUF_OFFSET +
+			   sizeof(struct bnge_mbuf_tx_info);
+	struct bnge_mbuf_tx_info tx;
+	u8 cs, en;
+
+	if (regs->len < end) {
+		fprintf(stdout, "Length is too short, expected 0x%zx\n", end);
+		return -1;
+	}
+	memcpy(&tx, &regs->data[BNGE_TX_MBUF_OFFSET], sizeof(tx));
+	cs = tx.reg_tx_cell_size;
+	en = tx.reg_tx_enabled_cos;
+
+	fprintf(stdout, "\n\nTX MBUF Registers\n");
+	fprintf(stdout, "-----------------\n");
+	fprintf(stdout, "Tx shared pool memory (KiB)\t\t\t: %0.02f\n",
+		bnge_cells_to_kib(tx.reg_tx_shared_pool_cells, cs));
+	fprintf(stdout, "Tx total memory available (KiB)\t\t\t: %0.02f\n",
+		bnge_cells_to_kib(tx.reg_tx_total_cells, cs));
+	fprintf(stdout, "Cell size (bytes)\t\t\t\t: %u\n", cs);
+
+	bnge_print_cos_flag("Tx RoCE Enabled COS%d\t\t\t\t: 1\n",
+			    tx.reg_tx_roce_enabled_cos);
+	bnge_print_cos_mem("Tx Reserved memory COS%d (KiB)\t\t\t: %0.02f\n",
+			   en, tx.reg_tx_reserved_cells_cos, cs);
+	bnge_print_cos_mem("Tx Shared memory COS%d (KiB)\t\t\t: %0.02f\n",
+			   en, tx.reg_tx_shared_cells_cos, cs);
+	bnge_print_cos_mem("Tx Shared Combined memory COS%d (KiB)\t\t"
+			   ": %0.02f\n",
+			   en, tx.reg_tx_shared_combined_cells_cos, cs);
+	bnge_print_cos_mem("Tx In-Use Memory COS%d (KiB)\t\t\t: %0.02f\n",
+			   en, tx.reg_tx_cos_allocate, cs);
+
+	return 0;
+}
+
 static void bnge_dump_pxp_regs(const struct ethtool_regs *regs)
 {
 	u32 reg, i;
@@ -374,7 +532,15 @@ int bnge_dump_regs(struct ethtool_drvinfo *info __maybe_unused,
 	if (rc || regs->version < 3)
 		return rc;
 
-	return bnge_dump_pcie_stats(regs, bnge_pcie_stats_v3,
-				    ARRAY_SIZE(bnge_pcie_stats_v3),
-				    BNGE_PCIE_STATS_V3_END);
+	rc = bnge_dump_pcie_stats(regs, bnge_pcie_stats_v3,
+				  ARRAY_SIZE(bnge_pcie_stats_v3),
+				  BNGE_PCIE_STATS_V3_END);
+	if (rc || regs->version < 4)
+		return rc;
+
+	rc = bnge_dump_rx_mbuf(regs);
+	if (rc)
+		return rc;
+
+	return bnge_dump_tx_mbuf(regs);
 }
-- 
2.52.0

