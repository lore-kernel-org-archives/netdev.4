Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617292;
	b=SQEKJTJ1RhnjyWnk5OWCBM3gf/QI10DuHc9G7iQanb5vYfm3propgA5gd8QkGrTF0s6v
	 qH3px8NuFBaebFDqPwL3it8jpCWN49gwOIeXu3NdMmeHamWymVB2LPsDGcfRy/lr16Dz/
	 bTy1M2dXY8ijMX8o9Q6TEqBvpFIlMtFkLr/12by8I8SuvqelAxQw8N+SpSwgZFycSO70r
	 OCtr9eKK0u7IM5H4CLuxjHdyEmXVieJepSaTypsERGc9w8Lzqvuz/vkOEWAPnGQodMoRz
	 7US4zlC2uGZgtz6++veBTE1WcTEo80+oyc5ipXES7BViZUybmrWWiMArHRX/I4LGnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PML+pzsmH++fIaggeSbSp7Ai2fsacai5RRySBPVtaVY=;
	b=K4a2s2DZn72tyyz2qoqkTo3bY9oUS7qEnP2XbZhmTH/9+sL9L+99+EaCkU0d95gOttbM
	 Ra8pxg784UMS3isRSuoRKr7IUkqx0YRrFF5Zm8Pz+owigj2/TB23gMbSXwlpsnN5oE6b5
	 DcoyTMmL6VpSnwIrSwrIFelDOPKtZPaFrla61MsQgJA8Pm5K+wOdgqRYb1qVX31/BTJ2q
	 mO5dx2BmB8Q71ol3XpuDKjZUe2K8OkqA4d7gjV7n0IkPDqbFKox3HBoIpf+GyDBvll0+3
	 aDALlxQg03IzsQLIwt0nyoKk01vrucYpgwLi3KPozSOX5S0e8O56msl5Mu704ROHwCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN0X0h6F;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFED606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN0X0h6F
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2761c69fbso4878173c88.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617291; x=1798222091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PML+pzsmH++fIaggeSbSp7Ai2fsacai5RRySBPVtaVY=;
        b=NN0X0h6F2js9Nt4iSFP69tE0Nvb8R91cbCggnIeOUOjzBy4XyHRcmIVNZ3ajJuZ72w
         27C66iu1frclyQv5WT/j0MkuCrewD/emzDrk3nd/W8d42ARPElXUpusAdBcjWO+PFOBz
         VSlkmQ488dQ0oLTLg7XytKMg25+v4YHF8DrGll3+WLDd+xdxI7KK0wjipFOYCWcPOwpr
         ZNnh4JIFZtYghBmybhevmxifnWELS56VfYLn9BsrTn1S4P+j7y8JyGGbGjTIUiSuUboe
         Uyzy7MuKXToRjp6a0hK6q3h2eYIvychsOXQUQsLAr/inrrtjJCWdk3rjQZX23ysF8Z38
         tiRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617291; x=1798222091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PML+pzsmH++fIaggeSbSp7Ai2fsacai5RRySBPVtaVY=;
        b=XtgnATfYCO9D2e3GuYoBXRv1McsHOkwKuwGSz/Wborqh8BfEht2BC/4JSdzoJrDAxb
         gPmztaJZH4Zx2fuco+oVRF6Shl8oB1wg1T765WHH4TK1zbvEYab6PlaVncHFh66nrtBt
         WuAOT4bp/gpxxqsYuVojHwFK8b6IEA+seyoq3uTpmBk3x61VCsS1YSJn1Ffs7AVgFXhz
         s4WiNyrP/LOgV24/CddbjkOHn0/K+ZklFmP4eozOUsE4SHNLuuRRPtzDoRjtCEjoJeWp
         jA5SmsR/lCrZzjwC6lnPqFC9KhGOlZbltCwHgCj/eLc4OM1+imceCA+lszbdbqsZ29KX
         yy6w==
X-Gm-Message-State: AB4q+uEOU8qg2VTn40QVI+qJR3+Ib4ymPqrrg9wvWiX8gJyBhKj8Dp2W
	SrTB2uEtFTb08hPc2BZWS2fDRztjaE4uFjNdjLr14MpWQKnGlo8A6GuH30B1NGySDUQ=
X-Gm-Gg: AZFdTZdLcjrrocBk7B8mLPULaiIFzUTCFjCUXyWCx5BZVGk+OxmJ8M8XdbE6ghImAie
	T6+KAdoTpSuBT5YpjCt56L+wuJO6gsDeW/ncHwMiYXwS9yiuPDYvUe176IEiohrNpTWR5qka5Pn
	nTDkwMxomLxg4ZKU6iVsprLD6O0ZbhJV201DoEcX3z4woer8VlCxQbG9bfEQxlEPBQorvCQKbst
	IG8apthY4Aw0OH94bn0AAwDQ+DCtdGmQRzXLNLEIckk07mIQh7vDkrl8WP1GdfOSgXK8bG6wGP2
	R+UPPyTSI799U96MqX1s3Z95lGJrt2mLmxfMU+I9QNGRty530rSEB7C64iR2gZlad89J28ANjzw
	fhwwEDU78fzlYLtubm/rCTCJQn60YDZvAfQcmmm4f9JxWUrHYA8uRVpNg7DSuYbQ5M/gJNdyXbZ
	49Zx5JG8D9PvNkGmZnKB74muFjuJ640aloFufpDbkOFVLMYlSgKSespkFdQWWAMH/t0eFKectpS
	1H5FDng6xY7ZMwVMEz7pE8AL0Z+2iliejljh3x2x2jVBmW/6xvcZG2OGingCeWsLZuv/BejQJSw
	k1Nkuyx+oaNYBtinrqHvfkekYkycPOIonXT9GuZCXMNEMVO3GDyyHkHp/7XA95woiN0sVuwZ76V
	QXScsBte5sqbQHdSnjFoabvEHGpCk
X-Received: by 2002:a05:701b:45:10b0:1ba:bafc:89a2 with SMTP id a92af1059eb24-1bc0501f7c0mr7353651c88.3.1797617290520;
        Fri, 18 Dec 2026 10:08:10 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:10 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next 2/7] Bluetooth: btintel: parse FSEQ information as typed records
Date: Fri, 18 Dec 2026 10:06:04 -0800
Message-ID: <20261218180609.52-3-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180609.52-1-deepspace185@gmail.com>
References: <20261218180609.52-1-deepspace185@gmail.com>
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

Describe the FSEQ status and versions as a packed reply instead of
advancing a cursor for each field. Keep the two byte-array versions
in wire order and decode the little-endian words from packed members.

Consume the common record once. Inspect the two trailing OTP versions
as a second record, so reporting the status and other versions does
not depend on having the OTP data. Keep the existing command and log
formats and release the response in one place.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 drivers/bluetooth/btintel.c | 129 +++++++++++++++---------------------
 drivers/bluetooth/btintel.h |  27 ++++++++
 2 files changed, 80 insertions(+), 76 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ca98bd106..a9005fd49 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4122,34 +4122,33 @@ EXPORT_SYMBOL_GPL(btintel_set_msft_opcode);
 
 void btintel_print_fseq_info(struct hci_dev *hdev)
 {
+	const struct btintel_rp_read_fseq_info *rp;
+	const struct btintel_fseq_otp *otp;
 	struct sk_buff *skb;
-	u8 *p;
-	u32 val;
 	const char *str;
 
-	skb = __hci_cmd_sync(hdev, 0xfcb3, 0, NULL, HCI_CMD_TIMEOUT);
+	skb = __hci_cmd_sync(hdev, BTINTEL_READ_FSEQ_INFO, 0, NULL,
+			     HCI_CMD_TIMEOUT);
 	if (IS_ERR(skb)) {
 		bt_dev_dbg(hdev, "Reading fseq status command failed (%ld)",
 			   PTR_ERR(skb));
 		return;
 	}
 
-	if (skb->len < (sizeof(u32) * 16 + 2)) {
+	rp = skb_pull_data_as(skb, struct btintel_rp_read_fseq_info);
+	if (!rp) {
 		bt_dev_dbg(hdev, "Malformed packet of length %u received",
 			   skb->len);
-		kfree_skb(skb);
-		return;
+		goto out;
 	}
 
-	p = skb_pull_data(skb, 1);
-	if (*p) {
-		bt_dev_dbg(hdev, "Failed to get fseq status (0x%2.2x)", *p);
-		kfree_skb(skb);
-		return;
+	if (rp->status) {
+		bt_dev_dbg(hdev, "Failed to get fseq status (0x%2.2x)",
+			   rp->status);
+		goto out;
 	}
 
-	p = skb_pull_data(skb, 1);
-	switch (*p) {
+	switch (rp->fseq_status) {
 	case 0:
 		str = "Success";
 		break;
@@ -4164,72 +4163,50 @@ void btintel_print_fseq_info(struct hci_dev *hdev)
 		break;
 	}
 
-	if (*p) {
-		bt_dev_err(hdev, "Fseq status: %s (0x%2.2x)", str, *p);
-		kfree_skb(skb);
-		return;
+	if (rp->fseq_status) {
+		bt_dev_err(hdev, "Fseq status: %s (0x%2.2x)", str, rp->fseq_status);
+		goto out;
 	}
 
-	bt_dev_info(hdev, "Fseq status: %s (0x%2.2x)", str, *p);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Reason: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Global version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Installed version: 0x%8.8x", val);
-
-	p = skb->data;
-	skb_pull_data(skb, 4);
-	bt_dev_info(hdev, "Fseq executed: %2.2u.%2.2u.%2.2u.%2.2u", p[0], p[1],
-		    p[2], p[3]);
-
-	p = skb->data;
-	skb_pull_data(skb, 4);
-	bt_dev_info(hdev, "Fseq BT Top: %2.2u.%2.2u.%2.2u.%2.2u", p[0], p[1],
-		    p[2], p[3]);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Top init version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Cnvio init version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq MBX Wifi file version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq BT version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Top reset address: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq MBX timeout: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq MBX ack: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq CNVi id: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq CNVr id: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Error handle: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq Magic noalive indication: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq OTP version: 0x%8.8x", val);
-
-	val = get_unaligned_le32(skb_pull_data(skb, 4));
-	bt_dev_dbg(hdev, "Fseq MBX otp version: 0x%8.8x", val);
+	bt_dev_info(hdev, "Fseq status: %s (0x%2.2x)", str, rp->fseq_status);
+	bt_dev_dbg(hdev, "Reason: 0x%8.8x", le32_to_cpu(rp->reason));
+	bt_dev_dbg(hdev, "Global version: 0x%8.8x",
+		   le32_to_cpu(rp->global_version));
+	bt_dev_dbg(hdev, "Installed version: 0x%8.8x",
+		   le32_to_cpu(rp->installed_version));
+	bt_dev_info(hdev, "Fseq executed: %2.2u.%2.2u.%2.2u.%2.2u",
+		    rp->executed[0], rp->executed[1], rp->executed[2],
+		    rp->executed[3]);
+	bt_dev_info(hdev, "Fseq BT Top: %2.2u.%2.2u.%2.2u.%2.2u",
+		    rp->bt_top[0], rp->bt_top[1], rp->bt_top[2], rp->bt_top[3]);
+	bt_dev_dbg(hdev, "Fseq Top init version: 0x%8.8x",
+		   le32_to_cpu(rp->top_init_version));
+	bt_dev_dbg(hdev, "Fseq Cnvio init version: 0x%8.8x",
+		   le32_to_cpu(rp->cnvio_init_version));
+	bt_dev_dbg(hdev, "Fseq MBX Wifi file version: 0x%8.8x",
+		   le32_to_cpu(rp->mbx_wifi_file_version));
+	bt_dev_dbg(hdev, "Fseq BT version: 0x%8.8x", le32_to_cpu(rp->bt_version));
+	bt_dev_dbg(hdev, "Fseq Top reset address: 0x%8.8x",
+		   le32_to_cpu(rp->top_reset_address));
+	bt_dev_dbg(hdev, "Fseq MBX timeout: 0x%8.8x", le32_to_cpu(rp->mbx_timeout));
+	bt_dev_dbg(hdev, "Fseq MBX ack: 0x%8.8x", le32_to_cpu(rp->mbx_ack));
+	bt_dev_dbg(hdev, "Fseq CNVi id: 0x%8.8x", le32_to_cpu(rp->cnvi_id));
+	bt_dev_dbg(hdev, "Fseq CNVr id: 0x%8.8x", le32_to_cpu(rp->cnvr_id));
+	bt_dev_dbg(hdev, "Fseq Error handle: 0x%8.8x",
+		   le32_to_cpu(rp->error_handle));
+	bt_dev_dbg(hdev, "Fseq Magic noalive indication: 0x%8.8x",
+		   le32_to_cpu(rp->magic_noalive));
+
+	/* Keep the status and version information even without the OTP data. */
+	otp = skb_peek_data_as(skb, struct btintel_fseq_otp);
+	if (otp) {
+		bt_dev_dbg(hdev, "Fseq OTP version: 0x%8.8x",
+			   le32_to_cpu(otp->version));
+		bt_dev_dbg(hdev, "Fseq MBX otp version: 0x%8.8x",
+			   le32_to_cpu(otp->mbx_version));
+	}
 
+out:
 	kfree_skb(skb);
 }
 EXPORT_SYMBOL_GPL(btintel_print_fseq_info);
diff --git a/drivers/bluetooth/btintel.h b/drivers/bluetooth/btintel.h
index 71d91e2e3..c48205c49 100644
--- a/drivers/bluetooth/btintel.h
+++ b/drivers/bluetooth/btintel.h
@@ -193,6 +193,33 @@ struct hci_ppag_enable_cmd {
 	__le32	ppag_enable_flags;
 } __packed;
 
+#define BTINTEL_READ_FSEQ_INFO		0xfcb3
+struct btintel_rp_read_fseq_info {
+	u8	status;
+	u8	fseq_status;
+	__le32	reason;
+	__le32	global_version;
+	__le32	installed_version;
+	u8	executed[4];
+	u8	bt_top[4];
+	__le32	top_init_version;
+	__le32	cnvio_init_version;
+	__le32	mbx_wifi_file_version;
+	__le32	bt_version;
+	__le32	top_reset_address;
+	__le32	mbx_timeout;
+	__le32	mbx_ack;
+	__le32	cnvi_id;
+	__le32	cnvr_id;
+	__le32	error_handle;
+	__le32	magic_noalive;
+} __packed;
+
+struct btintel_fseq_otp {
+	__le32	version;
+	__le32	mbx_version;
+} __packed;
+
 #define BTINTEL_GET_ROM_DEBUG_INFO	0xfcde
 struct btintel_rp_get_rom_debug_info {
 	__u8	status;
-- 
2.43.0

