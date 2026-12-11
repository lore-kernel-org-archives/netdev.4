Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963554;
	b=1G7MytY0wV7vtYxM3vFetq7DqRurA24kvs3OUPElBY42IsV6/jr8L1TLMO4Vt6c/+bVf
	 hOHeoi3FQ5tT0Yg2/79nf2ghiDMyM4W7dwkpcr9pNycAElprq/AfbBkV6KjkjI3JwW69c
	 /oCYw/tuW4eOKkvQmDMGPXJlOrETgeVk9eCOKjoAV9k8OTlX9hf1d36Hhvjw5OiR7QkU+
	 5dTu6gawKH+JFqYVILGPAIlITuoZ+/RiRnyy7TxbWoyFcfyXmdzt21aezHADpOs9xl3cV
	 3pZJ8xpqMWIZup0pjn077QBjK4BgVJ1BJ8C33YCUAfjAAvasgf++bDwLGKSsR7Oj42g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963554;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=f5mnP4n4c55r6UwV6ioT2anlzK0DTiMy0NAsMcC72bU=;
	b=NlTX8ba6vbQrfaeeaJHWLlnXMNKx5XUjaWBXUWfTg65mIgllZcA0rX29PiAFKlv8W0Na
	 g9DMWiMTgT+yDPnUVSCSi4JdvvugfpegfZRAfnA60WolXl2YOrFR0T9DXbNbdsDKlF+QB
	 tWMUk3CzAPCQLJZ/DykXT+auLsHfT5KLoxtaOHIb6wmXhVyjZ5r3b1drmmS6dc65mYjhh
	 UC+nUjmb+uOGudKZyy+bAVbJIsOfc3X2ymQ2wBKwV8p5VvF6uwsAuUloMJQ6eTTO4wHgm
	 bJOojWZuDWjoFrt0oVX+/bwfS920RXA3qNyYWHi29lQJhJ209BWWX2Ctp9ciaq/Uakw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VI1EY1Di;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84510606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84510606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VI1EY1Di
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so295223b3a.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:32:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963553; x=1797568353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f5mnP4n4c55r6UwV6ioT2anlzK0DTiMy0NAsMcC72bU=;
        b=oHmEfpP56yA8c6pRUTMrBbV67uzN0sHD7DWqsuuiu1pl5kMQ8G7EIK37OrT5uj83jc
         1Oe85H5FnYVqqIMpgRXRX+AbIJjZzR8VN9Lnkjg/p10LWVbJlZqtNE5Ebe4PLFgntp2D
         9wQ4mOgV8YndON8FK+qQO0GYbte/usCV3zlHV138ha2ZTV9An9PqyQGFzpOmKAl4rmU3
         V9TRgTjmTjKAyhTFvwjFq3R8C+SChmP/ez64aXmv3s/vvlRMcfOai1dZyzYm9lXg4Ck6
         3J9ge88CQLeIyK9ikJWEqckLVoTDqtY2GwoJVuO7YXG2RlY80Wgxa4yTJmV9In+rNwsc
         p7oA==
X-Gm-Message-State: AB4q+uGB0Z8rviHMTqh/uYQLYbWuirvndKDKVBa0UbpQOkfZZ5rBD+Je
	JVuMvNYCBIcqa4bjdKM2dYlo/SzJyovzxS9gHqBq+aG9kDhOcHybuPbF24/tovnjK82P/cfNxk4
	pkytur2aAQNYnVRkgAwiYcVu0KCuMpGEMJDYuN5NDnyYNJfdJmAhMdfpet//mSQ9FeCDu4rf5Fz
	mzNM7bZM0R+17phgLtHN99eNjV57z23ld2zDZc349cmur9ZhtqS2TcDbbpI45v/KAFT4a0UJWCw
	RSSFwdM8dC7CXSmGiE=
X-Gm-Gg: AZFdTZda8XiwtDXSjElxYHm6HoPWNN2d1COw1PuaY5wI6G9YdnnkAYdVkj2f8pBUatg
	mUnjUXxlOCxIi54rgkF2czfB7ByEqPipFMnj8FS1r+60RaaXzSit9/F8dIPqjA3958TvqKND8qw
	7vlcDIA7zl67IRXuXXLKOsLd5DgQ1WRUtfzzyRMR7WuIfPs2zkNao5B4nGVdNwUsylSspkY7Unj
	yZB+ysKyD2DlGXh6ywFGyRRDVFNuTJPh9KVooPfQLT/xTdQ74/tXMN7oVoUiQbuKrpVLE+wGkL1
	rD3MLcJgSEoYQCawPZaI3AVQ75gHQyPd6k2ksQShWnj0r0CTz6CyszC6k3xSf/3h4HzCXOEhrxi
	dwf7R70lOaBrd/Qfk1RjBciTkvFLqBBfXsYQnL8HAKpXEo8mvHksmulWFDOlmMijxd+g=
X-Received: by 2002:a17:90b:1646:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b8ba7e28a7mr1234928a91.48.1796963552884;
        Thu, 10 Dec 2026 20:32:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf2c7183sm493503a91.1.2026.12.10.20.32.32
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:32:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3875029077eso1513054eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796963551; x=1797568351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5mnP4n4c55r6UwV6ioT2anlzK0DTiMy0NAsMcC72bU=;
        b=VI1EY1DiRtNtlMsslhNVdOeOCyCcHSJ8WpNpOckg5ERJ/9PFWJwstZOc2E128ECnyX
         zVt119moH4dP9P8qdfoa1S03wRzDhUmcLfpQSyI0sxdAJS6d6UPqMTVD41N3jCo/6yuE
         U3VnYjMs/YwrB1nlZPBOakfQ7Sd1ELhdkJbLE=
X-Received: by 2002:a05:7300:4343:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-389e365218amr1768494eec.32.1796963551067;
        Thu, 10 Dec 2026 20:32:31 -0800 (PST)
X-Received: by 2002:a05:7300:4343:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-389e365218amr1768451eec.32.1796963550381;
        Thu, 10 Dec 2026 20:32:30 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm1549941eec.11.2026.12.10.20.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:32:29 -0800 (PST)
From: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vsrama-krishna.nemani@broadcom.com,
	vikas.gupta@broadcom.com,
	bhargava.marreddy@broadcom.com,
	ajit.khaparde@broadcom.com,
	mkubecek@suse.cz,
	Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>,
	Naresh Kothana <naresh.kothana@broadcom.com>,
	Muthavarapu Srilaxmi <srilaxmi.muthavarapu@broadcom.com>,
	Visakha Erina <visakha.erina@broadcom.com>
Subject: [PATCH net-next v2 3/3] bnge: Register dump support for adaptive QoS TX/RX MBUF counters
Date: Thu, 10 Dec 2026 22:32:01 -0600
Message-ID: <20261211043201.170957-4-ramakrishna.koduri@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
References: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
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

Dump the adaptive QoS TX/RX MBUF counters through the get_regs_len
and get_regs ethtool callbacks ("ethtool -d"). This data is only
available when firmware advertises MBUF data support
(FUNC_QCAPS_RESP_FLAGS_EXT3_MBUF_DATA_SUPPORTED), which
bnge_hwrm_func_qcaps() now records as BNGE_FW_CAP_MBUF_DATA.

  Dump offset         Size   Content
  0x3800 - 0x3877     0x78   Adaptive QoS RX MBUF info
  0x3878 - 0x38db     0x64   reserved, not written
  0x38dc - 0x392b     0x50   Adaptive QoS TX MBUF info

With MBUF support bnge_get_regs_len() returns BNGE_MBUF_REG_START +
BNGE_MBUF_REG_LEN = 0x3800 + 0x12c = 0x392c. The RX data is placed
at BNGE_RX_MBUF_REG_OFFSET (0x3800) and the TX data at
BNGE_TX_MBUF_REG_OFFSET (0x3800 + 0x64 + sizeof(struct
queue_adptv_qos_rx_info) = 0x38dc).

The 0x64 bytes between the RX and TX blocks are reserved. They are
kept so that the TX block stays at the fixed offset 0x38dc used by
the register dump layout.

RX MBUF info (HWRM_QUEUE_ADPTV_QOS_RX_QCFG, 0x78 bytes, offsets are
relative to 0x3800):

  Offset  Size  Field(s)
  0x00       4  shared pool cells, total cells (2 x 16-bit)
  0x04       4  cell size, enabled COS bitmap, LLFC enabled, PFC
                enabled COS bitmap (4 x 8-bit)
  0x08      80  per COS (8 x 16-bit each): reserved cells, shared
                cells, shared combined cells, headroom cells,
                headroom combined cells
  0x58      16  shared pool index per COS (8 x 8-bit), RoCE enabled
                COS bitmap and 7 unused bytes
  0x68      16  cell allocation per COS (8 x 16-bit)

TX MBUF info (HWRM_QUEUE_ADPTV_QOS_TX_QCFG, 0x50 bytes, offsets are
relative to 0x38dc):

  Offset  Size  Field(s)
  0x00       4  shared pool cells, total cells (2 x 16-bit)
  0x04       4  cell size, enabled COS bitmap, RoCE enabled COS
                bitmap and 1 unused byte (4 x 8-bit)
  0x08      48  per COS (8 x 16-bit each): reserved cells, shared
                cells, shared combined cells
  0x38       8  shared pool index per COS (8 x 8-bit)
  0x40      16  cell allocation per COS (8 x 16-bit)

Changes:
 - Add bnge_hwrm_rx_mbuf_data() and bnge_hwrm_tx_mbuf_data(), which
   issue the RX/TX QCFG commands for the function's port and copy
   the returned counters into the register dump buffer through the
   descriptor tables bnge_rx_mbuf_reg and bnge_tx_mbuf_reg using
   bnge_copy_regs(). The copy is bounded by the size returned by
   firmware.
 - Report register dump version 4: the complete PCIe statistics
   (version 3 layout) followed by the MBUF blocks. The MBUF data is
   only collected when the PCIe statistics are complete, so a
   version 4 dump always carries valid PCIe data. Version 4 is
   reported if at least one of the RX/TX queries succeeds; a
   direction that is unavailable reads back as zero. Version 4 is
   specific to bnge; the upstream bnxt driver reports versions up
   to 3.

Signed-off-by: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Reviewed-by: Bhargava Marreddy <bhargava.marreddy@broadcom.com>
Reviewed-by: Naresh Kothana <naresh.kothana@broadcom.com>
Reviewed-by: Muthavarapu Srilaxmi <srilaxmi.muthavarapu@broadcom.com>
Reviewed-by: Visakha Erina <visakha.erina@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge.h     |   1 +
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |  29 +++++
 .../net/ethernet/broadcom/bnge/bnge_ethtool.h |  10 ++
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    | 100 +++++++++++++++++-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.h    |   2 +
 5 files changed, 141 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge.h b/drivers/net/ethernet/broadcom/bnge/bnge.h
index 07c0a21f2ce3..db55a5862f17 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge.h
@@ -64,6 +64,7 @@ enum {
 	BNGE_FW_CAP_DFLT_VLAN_TPID_PCP			= BIT_ULL(22),
 	BNGE_FW_CAP_VNIC_TUNNEL_TPA			= BIT_ULL(23),
 	BNGE_FW_CAP_VNIC_RE_FLUSH			= BIT_ULL(24),
+	BNGE_FW_CAP_MBUF_DATA				= BIT_ULL(25),
 };
 
 enum {
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
index f6ceeb521680..d011d7bd41f1 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
@@ -1888,6 +1888,9 @@ static int bnge_get_regs_len(struct net_device *dev)
 	struct bnge_net *bn = netdev_priv(dev);
 	struct bnge_dev *bd = bn->bd;
 
+	if (bd->fw_cap & BNGE_FW_CAP_MBUF_DATA)
+		return BNGE_MBUF_REG_START + BNGE_MBUF_REG_LEN;
+
 	/* Reserve room for the largest PCIe stats layout so that the size
 	 * reported here does not depend on a one-time discovery at init.
 	 */
@@ -1897,6 +1900,15 @@ static int bnge_get_regs_len(struct net_device *dev)
 	return BNGE_PXP_REG_LEN;
 }
 
+/* The register dump layout is a contract with the userspace decoder. Make a
+ * mismatch between the offsets and the firmware structures a build error.
+ */
+static_assert(BNGE_PXP_REG_LEN + sizeof(struct pcie_ctx_hw_stats_v2) <=
+	      BNGE_MBUF_REG_START);
+static_assert(BNGE_TX_MBUF_REG_OFFSET +
+	      sizeof(struct queue_adptv_qos_tx_info) ==
+	      BNGE_MBUF_REG_START + BNGE_MBUF_REG_LEN);
+
 #define BNGE_PCIE_REG_SIZE(reg)		\
 	sizeof_field(struct pcie_ctx_hw_stats_v2, pcie_##reg)
 
@@ -2010,6 +2022,23 @@ static void bnge_get_regs(struct net_device *dev, struct ethtool_regs *regs,
 
 	if (bd->stats_cap & BNGE_STATS_CAP_PCIE)
 		bnge_get_pcie_regs(bd, regs, p + BNGE_PXP_REG_LEN);
+
+	/* Version 4 is the complete PCIe statistics layout (version 3)
+	 * followed by the adaptive QoS MBUF blocks, so the MBUF data is only
+	 * collected when the PCIe statistics are complete. At least one of
+	 * the RX/TX queries is expected to be supported; a direction that is
+	 * unavailable reads back as zero.
+	 */
+	if ((bd->fw_cap & BNGE_FW_CAP_MBUF_DATA) && regs->version == 3) {
+		int rc_rx, rc_tx;
+
+		rc_rx = bnge_hwrm_rx_mbuf_data(bd,
+					       p + BNGE_RX_MBUF_REG_OFFSET);
+		rc_tx = bnge_hwrm_tx_mbuf_data(bd,
+					       p + BNGE_TX_MBUF_REG_OFFSET);
+		if (!rc_rx || !rc_tx)
+			regs->version = 4;
+	}
 }
 
 static const struct ethtool_ops bnge_ethtool_ops = {
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h
index 95608eee1298..b920ea0a96d7 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h
@@ -16,6 +16,16 @@ void bnge_copy_regs(const u8 *src, u8 *dst, const struct bnge_reg_desc *desc,
 
 #define BNGE_PXP_REG_LEN	0x3110
 
+#define BNGE_MBUF_REG_START	0x3800
+#define BNGE_MBUF_REG_LEN	0x12c
+
+/* Reserved gap between the RX and TX MBUF blocks, never written */
+#define BNGE_MBUF_REG_GAP	0x64
+
+#define BNGE_RX_MBUF_REG_OFFSET	BNGE_MBUF_REG_START
+#define BNGE_TX_MBUF_REG_OFFSET	(BNGE_RX_MBUF_REG_OFFSET + BNGE_MBUF_REG_GAP + \
+				 sizeof(struct queue_adptv_qos_rx_info))
+
 void bnge_set_ethtool_ops(struct net_device *dev);
 
 #endif /* _BNGE_ETHTOOL_H_ */
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
index 4a8b030b545d..f9276837e0b7 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
@@ -18,6 +18,7 @@
 #include "bnge_netdev.h"
 #include "bnge_vnic.h"
 #include "bnge_filter.h"
+#include "bnge_ethtool.h"
 
 static const u16 bnge_async_events_arr[] = {
 	ASYNC_EVENT_CMPL_EVENT_ID_LINK_STATUS_CHANGE,
@@ -642,7 +643,7 @@ int bnge_hwrm_func_qcaps(struct bnge_dev *bd)
 	struct hwrm_func_qcaps_output *resp;
 	struct hwrm_func_qcaps_input *req;
 	struct bnge_pf_info *pf = &bd->pf;
-	u32 flags, flags_ext;
+	u32 flags, flags_ext, flags_ext3;
 	int rc;
 
 	rc = bnge_hwrm_req_init(bd, req, HWRM_FUNC_QCAPS);
@@ -671,6 +672,10 @@ int bnge_hwrm_func_qcaps(struct bnge_dev *bd)
 	if (flags_ext & FUNC_QCAPS_RESP_FLAGS_EXT_EXT_HW_STATS_SUPPORTED)
 		bd->fw_cap |= BNGE_FW_CAP_EXT_HW_STATS_SUPPORTED;
 
+	flags_ext3 = le32_to_cpu(resp->flags_ext3);
+	if (flags_ext3 & FUNC_QCAPS_RESP_FLAGS_EXT3_MBUF_DATA_SUPPORTED)
+		bd->fw_cap |= BNGE_FW_CAP_MBUF_DATA;
+
 	pf->fw_fid = le16_to_cpu(resp->fid);
 	pf->port_id = le16_to_cpu(resp->port_id);
 	memcpy(pf->mac_addr, resp->mac_address, ETH_ALEN);
@@ -1819,6 +1824,99 @@ int bnge_hwrm_port_qstats(struct bnge_dev *bd, u8 flags)
 	return bnge_hwrm_req_send(bd, req);
 }
 
+#define BNGE_RX_MBUF_REG_SIZE(reg)		\
+	sizeof_field(struct queue_adptv_qos_rx_info, rx_##reg)
+
+static const struct bnge_reg_desc bnge_rx_mbuf_reg[] = {
+	{ BNGE_RX_MBUF_REG_SIZE(shared_pool_cells), 2 },
+	{ BNGE_RX_MBUF_REG_SIZE(cell_size), 4 },
+	{ BNGE_RX_MBUF_REG_SIZE(reserved_cells_cos[0]), 40 },
+	/* Spans rx_shared_pool_index_cos[8] (8B), rx_roce_enabled_cos (1B),
+	 * and unused_0[7] (7B) to sum to 16B.
+	 */
+	{ BNGE_RX_MBUF_REG_SIZE(shared_pool_index_cos[0]), 16 },
+	{ BNGE_RX_MBUF_REG_SIZE(cos_allocate[0]), 8 },
+};
+
+#define BNGE_TX_MBUF_REG_SIZE(reg)		\
+	sizeof_field(struct queue_adptv_qos_tx_info, tx_##reg)
+
+static const struct bnge_reg_desc bnge_tx_mbuf_reg[] = {
+	{ BNGE_TX_MBUF_REG_SIZE(shared_pool_cells), 2 },
+	{ BNGE_TX_MBUF_REG_SIZE(cell_size), 4 },
+	{ BNGE_TX_MBUF_REG_SIZE(reserved_cells_cos[0]), 24 },
+	{ BNGE_TX_MBUF_REG_SIZE(shared_pool_index_cos[0]), 8 },
+	{ BNGE_TX_MBUF_REG_SIZE(cos_allocate[0]), 8 },
+};
+
+int bnge_hwrm_rx_mbuf_data(struct bnge_dev *bd, u8 *reg_buf)
+{
+	struct hwrm_queue_adptv_qos_rx_qcfg_output *resp;
+	struct hwrm_queue_adptv_qos_rx_qcfg_input *req;
+	struct queue_adptv_qos_rx_info *rx_mbuf_reg;
+	dma_addr_t rx_mbuf_reg_addr;
+	int rc;
+
+	rc = bnge_hwrm_req_init(bd, req, HWRM_QUEUE_ADPTV_QOS_RX_QCFG);
+	if (rc)
+		return rc;
+
+	resp = bnge_hwrm_req_hold(bd, req);
+	rx_mbuf_reg = bnge_hwrm_req_dma_slice(bd, req, sizeof(*rx_mbuf_reg),
+					      &rx_mbuf_reg_addr);
+	if (!rx_mbuf_reg) {
+		rc = -ENOMEM;
+		goto hwrm_rx_mbuf_data_exit;
+	}
+
+	req->rx_qcfg_size = cpu_to_le16(sizeof(*rx_mbuf_reg));
+	req->port_id = (u8)bd->pf.port_id;
+	req->rx_qcfg_host_addr = cpu_to_le64(rx_mbuf_reg_addr);
+
+	rc = bnge_hwrm_req_send(bd, req);
+	if (!rc)
+		bnge_copy_regs((u8 *)rx_mbuf_reg, reg_buf, bnge_rx_mbuf_reg,
+			       ARRAY_SIZE(bnge_rx_mbuf_reg),
+			       le16_to_cpu(resp->rx_qcfg_size));
+hwrm_rx_mbuf_data_exit:
+	bnge_hwrm_req_drop(bd, req);
+	return rc;
+}
+
+int bnge_hwrm_tx_mbuf_data(struct bnge_dev *bd, u8 *reg_buf)
+{
+	struct hwrm_queue_adptv_qos_tx_qcfg_output *resp;
+	struct hwrm_queue_adptv_qos_tx_qcfg_input *req;
+	struct queue_adptv_qos_tx_info *tx_mbuf_reg;
+	dma_addr_t tx_mbuf_reg_addr;
+	int rc;
+
+	rc = bnge_hwrm_req_init(bd, req, HWRM_QUEUE_ADPTV_QOS_TX_QCFG);
+	if (rc)
+		return rc;
+
+	resp = bnge_hwrm_req_hold(bd, req);
+	tx_mbuf_reg = bnge_hwrm_req_dma_slice(bd, req, sizeof(*tx_mbuf_reg),
+					      &tx_mbuf_reg_addr);
+	if (!tx_mbuf_reg) {
+		rc = -ENOMEM;
+		goto hwrm_tx_mbuf_data_exit;
+	}
+
+	req->tx_qcfg_size = cpu_to_le16(sizeof(*tx_mbuf_reg));
+	req->port_id = (u8)bd->pf.port_id;
+	req->tx_qcfg_host_addr = cpu_to_le64(tx_mbuf_reg_addr);
+
+	rc = bnge_hwrm_req_send(bd, req);
+	if (!rc)
+		bnge_copy_regs((u8 *)tx_mbuf_reg, reg_buf, bnge_tx_mbuf_reg,
+			       ARRAY_SIZE(bnge_tx_mbuf_reg),
+			       le16_to_cpu(resp->tx_qcfg_size));
+hwrm_tx_mbuf_data_exit:
+	bnge_hwrm_req_drop(bd, req);
+	return rc;
+}
+
 int bnge_dbg_hwrm_rd_reg(struct bnge_dev *bd, u32 reg_off, u16 num_words,
 			 u32 *reg_buf)
 {
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h
index 36a5b6854eb0..fd7f1eded240 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h
@@ -72,6 +72,8 @@ int bnge_hwrm_cfa_ntuple_filter_alloc(struct bnge_dev *bd,
 				      struct bnge_ntuple_filter *fltr);
 int bnge_hwrm_cfa_ntuple_filter_free(struct bnge_dev *bd,
 				     struct bnge_ntuple_filter *fltr);
+int bnge_hwrm_rx_mbuf_data(struct bnge_dev *bd, u8 *reg_buf);
+int bnge_hwrm_tx_mbuf_data(struct bnge_dev *bd, u8 *reg_buf);
 void bnge_hwrm_dbg_qcaps(struct bnge_dev *bd);
 int bnge_dbg_hwrm_rd_reg(struct bnge_dev *bd, u32 reg_off,
 			 u16 num_words, u32 *reg_buf);
-- 
2.52.0

