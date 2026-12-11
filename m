Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963542;
	b=kicLtPSfLAEJ/U24N3KWN1XaaJ8mphHAdwOzlO8nwUHC8PfzEf/pf35hwk5jvbc4Q+Pz
	 FnknMV2x5VheEEtg1z2cRw1gPNkDQozJ9OXLLV2hqwWqn3T19+bv26cHZ1PYzS0M0AXrI
	 8IIB+tmicju5ZlFS9dGEeeuPAhKqLzTTQK2Y0xnTffODb4Djc2mbODBKy1ZEMrWBZp1nx
	 9pvwpZmgbT3fyJFZLVY/M9Kd2PTKO5dZCYubQwlqU2XqfK87MlVr4vWqJQrYIxF/aiEvl
	 cvyokbDOL10eoWS0umhJmFxrBNueSrasUtAdbgRdBKmJsb7kba+Y1gThkQON26/7NYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963542;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=hnU9QtYqh52b8f26HGAyjlZ9L3sAe3ptSvobHtmgKP0=;
	b=HYDdxQcukMLjn0a8vAyKsqixSHs/O8x9pH9raa8oX6BSokJ81/IdGmiRmEP6mUZpOxFG
	 5UI7RatC6owHic3P4jHOSSx5HI3ogpSgkQvX602XUUJyjlKG/Uld21wgGRSwZMNZhifba
	 4CyZKL0+CxpFFCGj8isNCK3ymEZgmiAsYPsUxj3O472C55foi89OC4baAEjJH3urDMmkn
	 ov2tArm61EVLEO396VapZyWU7AUXRpv9JuCeBk+7ZRYAQK2TSJR/LcvEA/58Ml8aCBR8C
	 6aP5Qn678kS1SKQBJTryiexW6yCpCupY4XkUPWE9C37SqdilSOzkaXVKUHgKKEHp7cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OtRe41fD;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7DA606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OtRe41fD
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso220351a91.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:32:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963541; x=1797568341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnU9QtYqh52b8f26HGAyjlZ9L3sAe3ptSvobHtmgKP0=;
        b=irrq8WlYQsWNVJfy6pPISpZoHZGB0rlhMYy0zrzeGJOQ91tLCNo7y/n3ts1CgdAhlF
         HM/qsbnBlLdDVsfZpjiDbfFslsiSgHJvrClRrrjkokPty3e5oH+DNyMAENU+09zfMxYS
         PEtCnRY3V9eocU/n9gdb8tE8ACBuB05felusycx7v++Uz3ry+zMqvsOXEgtQAuxR84ra
         ygYlRZ2YszxfNWJY7e9RarXzNH656j4eA48GbV5Is8cwq1JiA6CZUGrotU4q9lDkCQt9
         frdeM20ScjubII77qr0baUx89OUcdrwd2zRjGdO9nHpoEl/mgulD2+iMG2zNxDmPuEHc
         EuzQ==
X-Gm-Message-State: AB4q+uGpitydBazc10kgMaqbNyO0WEhJr7gP3d+oUUFSGBCgQI5NOoBe
	bPyOsP3/pi1cP/QGxC26Qj558r1APF8/CwC+mKcyUOGp/2Kmqvm7IB8LuqX8tBeUcbT+VINDBv3
	OK0l3yDQbgodvygEkxNXYdNyoCUmq+ZWFTi7GFypKIXt8S6ExNQyysbO2xl04zuiCwcLpQWA3T0
	QVnswP/FyuejE+sKhnQwUzkOpIh0EFlRQBpSd7qMDDgH2hWHoOQhNf5KoKhWqwvwQ5kiN5FtKvD
	/ylYcVPaaFdpmOMtQA2Zg==
X-Gm-Gg: AZFdTZcwEtkiXDZo/93AhsXNxLS65dz18SecoYOfZlApZ9oktJNFRJ6GBP8vK+A1uv6
	jWTAknwpRu90j8sO6GfAyUsQGw7yfalo8QRIe9b5uP9By40x2WsGcQ+dELAjYXoyyfK5mKMdbmX
	iBS4UBzIDhObBhEgXExXG5lgkTiutuOLyRd/q7Wh7CFI2yVBBSIfiQu9Ut8lsysx/5x2FeMkHj8
	6Qki7copyQLRlsLob9wOPHQd1n7cfc8COG9vPFAP1pAeVhuKP4USpd+wkXZrRLdhYuc147vRBJT
	NHq2EnYsrO8NJ89O8ZFsTPzCDDbKfMrOCQ8bjsGmJ5rKXkLNeKR86kPLL7Ee8J8d25yaKISVYAF
	7OUb9iTdfIW3vX4XWFa3mITSg9174O3Y3CIdJZ1+LLl4nOp/OKJq2Tu3fLKLuSJ+sAEP4WZ0/sJ
	MYZDPT045ocHkIJiDPo1jOxLZ5Q5KkJnD5dPbK2B1xxjk=
X-Received: by 2002:a17:90b:4c84:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b8ba7dd8d4mr1104919a91.48.1796963541434;
        Thu, 10 Dec 2026 20:32:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc40cc95sm376700a91.5.2026.12.10.20.32.20
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:32:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so521096eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796963539; x=1797568339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnU9QtYqh52b8f26HGAyjlZ9L3sAe3ptSvobHtmgKP0=;
        b=OtRe41fDYzqq/ap3jwK4ouV7Nvvh6/ftkiPqZ9Qslo/YrZRYXcZbnzpdZHVFAxF69f
         BxMW4k0108WeHmDjtQLyfv5Cd6RbLetlp9bJW6p2wwGcbarVjCClaKImSDFoEHd6dyhy
         LDhIguHHrxKEEaZyE5HRlG7+FflrhkH50NZkw=
X-Received: by 2002:a05:7300:578f:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-389e3638849mr1523870eec.22.1796963539532;
        Thu, 10 Dec 2026 20:32:19 -0800 (PST)
X-Received: by 2002:a05:7300:578f:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-389e3638849mr1523845eec.22.1796963538770;
        Thu, 10 Dec 2026 20:32:18 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm1549941eec.11.2026.12.10.20.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:32:18 -0800 (PST)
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
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>
Subject: [PATCH net-next v2 1/3] bnge: Add HSI definitions for register dump
Date: Thu, 10 Dec 2026 22:31:59 -0600
Message-ID: <20261211043201.170957-2-ramakrishna.koduri@broadcom.com>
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

Add HSI support for get_regs and get_regs_len ethtool callbacks
to provide register dump ("ethtool -d") support for the BNGE
driver. This includes support for PXP registers, PCIe signal
integrity, PCIe Latency Histogram and Adaptive QoS TX/RX MBUF
registers.

 - HWRM_DBG_READ_DIRECT request/response: used to read a block of
   device (PXP) registers directly through firmware.
 - HWRM_QUEUE_ADPTV_QOS_RX_QCFG and HWRM_QUEUE_ADPTV_QOS_TX_QCFG
   request/response, together with the data they return:
   struct queue_adptv_qos_rx_info (120 bytes) and
   struct queue_adptv_qos_tx_info (80 bytes).

The extended PCIe statistics (HWRM_PCIE_QSTATS and
struct pcie_ctx_hw_stats_v2) are already defined in hsi.h and need
no change.

For reference, the register dump (regs->len) built by the driver is
laid out as:

  Dump offset         Size   Content
  0x0000 - 0x310f   0x3110   PXP registers
  0x3110 - 0x3347    0x238   PCIe statistics (v2 layout)
  0x3800 - 0x3877     0x78   Adaptive QoS RX MBUF info
  0x38dc - 0x392b     0x50   Adaptive QoS TX MBUF info

Areas not listed are not written and read back as zero.

Signed-off-by: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Reviewed-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>
Reviewed-by: V.S.Rama Krishna Nemani <vsrama-krishna.nemani@broadcom.com>
---
 include/linux/bnge/hsi.h | 149 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 149 insertions(+)

diff --git a/include/linux/bnge/hsi.h b/include/linux/bnge/hsi.h
index 834db3991691..1bebfc032e47 100644
--- a/include/linux/bnge/hsi.h
+++ b/include/linux/bnge/hsi.h
@@ -12900,4 +12900,153 @@ struct mpc_cmpl_hdr {
 	__le32	opaque;
 };
 
+/* queue_adptv_qos_rx_info (size:960b/120B) */
+struct queue_adptv_qos_rx_info {
+	__le16	rx_shared_pool_cells;
+	__le16	rx_total_cells;
+	u8	rx_cell_size;
+	u8	rx_enabled_cos;
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS7     0x80UL
+	u8	rx_llfc_enabled;
+	u8	rx_pfc_enabled_cos;
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS7     0x80UL
+	__le16	rx_reserved_cells_cos[8];
+	__le16	rx_shared_cells_cos[8];
+	__le16	rx_shared_combined_cells_cos[8];
+	__le16	rx_headroom_cells_cos[8];
+	__le16	rx_headroom_combined_cells_cos[8];
+	u8	rx_shared_pool_index_cos[8];
+	u8	rx_roce_enabled_cos;
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS7     0x80UL
+	u8	unused_0[7];
+	__le16	rx_cos_allocate[8];
+};
+
+/* queue_adptv_qos_tx_info (size:640b/80B) */
+struct queue_adptv_qos_tx_info {
+	__le16	tx_shared_pool_cells;
+	__le16	tx_total_cells;
+	u8	tx_cell_size;
+	u8	tx_enabled_cos;
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS7     0x80UL
+	u8	tx_roce_enabled_cos;
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS7     0x80UL
+	u8	unused_0;
+	__le16	tx_reserved_cells_cos[8];
+	__le16	tx_shared_cells_cos[8];
+	__le16	tx_shared_combined_cells_cos[8];
+	u8	tx_shared_pool_index_cos[8];
+	__le16	tx_cos_allocate[8];
+};
+
+/* hwrm_queue_adptv_qos_rx_qcfg_input (size:256b/32B) */
+struct hwrm_queue_adptv_qos_rx_qcfg_input {
+	__le16	req_type;
+	__le16	cmpl_ring;
+	__le16	seq_id;
+	__le16	target_id;
+	__le64	resp_addr;
+	__le64	rx_qcfg_host_addr;
+	__le16	rx_qcfg_size;
+	u8	port_id;
+	u8	flags;
+	#define QUEUE_ADPTV_QOS_RX_QCFG_REQ_FLAGS_COUNTER_MASK     0x1UL
+	u8	unused_0[4];
+};
+
+/* hwrm_queue_adptv_qos_rx_qcfg_output (size:128b/16B) */
+struct hwrm_queue_adptv_qos_rx_qcfg_output {
+	__le16	error_code;
+	__le16	req_type;
+	__le16	seq_id;
+	__le16	resp_len;
+	__le16	rx_qcfg_size;
+	u8	unused_0[5];
+	u8	valid;
+};
+
+/* hwrm_queue_adptv_qos_tx_qcfg_input (size:256b/32B) */
+struct hwrm_queue_adptv_qos_tx_qcfg_input {
+	__le16	req_type;
+	__le16	cmpl_ring;
+	__le16	seq_id;
+	__le16	target_id;
+	__le64	resp_addr;
+	__le64	tx_qcfg_host_addr;
+	__le16	tx_qcfg_size;
+	u8	port_id;
+	u8	flags;
+	#define QUEUE_ADPTV_QOS_TX_QCFG_REQ_FLAGS_COUNTER_MASK     0x1UL
+	u8	unused_0[4];
+};
+
+/* hwrm_queue_adptv_qos_tx_qcfg_output (size:128b/16B) */
+struct hwrm_queue_adptv_qos_tx_qcfg_output {
+	__le16	error_code;
+	__le16	req_type;
+	__le16	seq_id;
+	__le16	resp_len;
+	__le16	tx_qcfg_size;
+	u8	unused_0[5];
+	u8	valid;
+};
+
+/* hwrm_dbg_read_direct_input (size:256b/32B) */
+struct hwrm_dbg_read_direct_input {
+	__le16	req_type;
+	__le16	cmpl_ring;
+	__le16	seq_id;
+	__le16	target_id;
+	__le64	resp_addr;
+	__le64	host_dest_addr;
+	__le32	read_addr;
+	__le32	read_len32;
+};
+
+/* hwrm_dbg_read_direct_output (size:128b/16B) */
+struct hwrm_dbg_read_direct_output {
+	__le16	error_code;
+	__le16	req_type;
+	__le16	seq_id;
+	__le16	resp_len;
+	__le32	crc32;
+	u8	unused_0[3];
+	u8	valid;
+};
+
 #endif /* _BNGE_HSI_H_ */
-- 
2.52.0

