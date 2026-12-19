Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704104;
	b=svjyTx0fg7i0DhkB3E2qiGTrkhAWKtAKuDYFoQlPTMJgGaE+ynzh3n5kzuOE4XpK6Xy1
	 0LBMYIpHS6/CiLtUMQ6DwCGQCQLMVITGadb9UL/QW6GiZigq3W+eaQHRGdoeJDADkdm5O
	 Y0NOaxF3q1SeWtrlUAcaVAjcKmu9+gVu3lrvERJFwjn76SAwlxquqfHFjmiskr7usxDnK
	 kOJ9wtJT3nGUVemKshPyLKQYeBQCuKuTGQ0MKWUSq+0yD3qi+ZdmEKrma5Jm7Rn7ulpdK
	 D5pyElw341Og8OI4vTFuZIBCWz1VMP2ZttEeJeK3oc9X4RXiwcrCE4O3tw8z+SuROPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cwxg/vqmeH5jKpToIK2BiB9iNobhRXdKFkdNb1OaKvE=;
	b=YP/xcsMJe5ewS15eOZxt6+BzClIqUbTBnuDLrgjY01jdoCuj5opSHkrpgHjGIGgGcpLS
	 wLj4V7dJuhsrpN8Jabtg18PO7U5zLWk3GYU+EXJ3vcCrZCPtPf/DLRYlaZs4iY0K3HMTM
	 XqYgp7E9kA+5qEG2+7TDRK5t2yS+/k+SzBARi7jOeXKOL01bKlcVWX3K6w0Ht7qxNsK3X
	 dI/kgpVzItNocSzO4iAPX+CacGWY8rvmyaKvdBsGdYzO7pPIg65LR8SAtP5Fqh0OGJPPp
	 8gz07uOUkujyA/B6KyRxPwZPZJIgYE5s7AsIoqz/Pws8s7IUz7CuiowFRjNENKllYDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkHU5MSx;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5A1606A338
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5A1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkHU5MSx
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso425408eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704103; x=1798308903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cwxg/vqmeH5jKpToIK2BiB9iNobhRXdKFkdNb1OaKvE=;
        b=xkHU5MSxp9yx/jduTSLOBD3CHtUvesgwPuQRLbMUsDMkUDPQ3alXNMLm3YWQVbsjdx
         S2uc6Qna1gV/q5a2+jUlhZKWRRZqnL9oC6cc659D/d+2lMAY/i6lF+lLgsbLtw8Jg9UQ
         AwOId/sbb9A84lD6ecHazVv3myNuL1Bkl23FTkpivaXZilFj1Dw2eBPQRC8mOo6D5EcV
         SBJbeP41/Z7cOb1Ns7LuclQo8aohK9qVcwOZPBf/5oRnUy7+7JG8YtE7xN3xI8pipOZc
         YgT30QLD1mb6w8MoWGQu7UmkvgPzoYUrB1vB4a36duDzPlhy/LtO1tJMQrwRSlwLtwmw
         Fpkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704103; x=1798308903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cwxg/vqmeH5jKpToIK2BiB9iNobhRXdKFkdNb1OaKvE=;
        b=mzgGAyusLbq+Ax+aOT3hmm8o9I+vuPozkqgos1lJ0QWIkJ9EHkBCEhGBEqpG0YDGZe
         n/ga40gdaZFY6BQ3EhCQcwOnaTY4Tz6r8GWXCOWMINgfcpYBrHFvqEj93SDp75uVmiba
         X4gBRgj15UbztCzNAvvceAKSRcbuWtW3jTIqgkyM32x6ZmkPsoFllvG1c/2ze+oty8ll
         K7+qBusU5Ge1fvyp0e0zjOTzyaYJEoSfkj2r4Be/sWU0yNUBFLvHQqCsLoIbPNRuAxua
         FpuTqQdVtCsG+JaKlVFlxOLglm21UCqnP3pz1Sg4NfxGbNoQ2Xyaj4JZGWqZ69vTF7WJ
         AoIA==
X-Gm-Message-State: AB4q+uGI4PybhBpFOVEeQs5+Vz1cbVyZ8pxN9KEQXbyNu5P6z/Shh5VG
	h6zCTeONgqFStSG+5aHJbABqdpmLDCDtbvqUXMEw67Wrxb1yDobTiB7+9WiGu054cFM=
X-Gm-Gg: AZFdTZcxyTJ6Hc70KQZnAx2MZQO/uIGS2vSS+h2FUn/5RZ2SUPi3bP7P8UQ+sVNoqX+
	+RreGmN8FLubMzrJpxxX4vOP6XmrJYoF0lxN9tbh8eAv+nB2e0bSZ0Ha4QrI/IqrhJWYJYIJjvZ
	2tJqGYghx86PbQ1ZFR9vxjgYz9vqv2UyAAbr+UzADHO5WL35WEhFgE+CM6gblV4DcLmvgzANCTM
	QRc1UmL0TCaAWha8wLNX/Y/zX4Qap3X9hl816BlIh4s9fyvMs0LxFr8BkK/RSsxP30JpBtavbsc
	+RRjTKysvOnq8qiThqK5rfP0+q2FP4n3agCzv76uH8KvYXEmrYNpXOopwCR9We6wcJukDyO4Zl2
	hgswwyJCnTTWAdGlfHJDGXZt2OiLhogE3mATJOYLK0LQLrUtpIeZNI+k5dB9YJjbNAQCiW72L1s
	LvN58gJBHGLA6qzaq4AycfnbI3U9n72KcTfqhtWV1Q8xztWae3ruJxzX/kKYbsOMlyQt2bs/trS
	rCpK23ALkU2+NmxNVrRNLQKnz2aQGrxvLgN7X3RkVd50AshLjN1mULgtFj29YCBChw5YkVGlFtl
	wjt+QU7Sb7j2v1rKSEi4xgzwD9VW2m13O5HoqMglU+Pok8zXbU1WIwQWCQW4JIaBHVEup+EQdqI
	gyI4Y6A/yfR44BaN4I8wMnP948RqL2BH2/g==
X-Received: by 2002:a05:7300:7488:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a9a38e586mr3640621eec.7.1797704102921;
        Sat, 19 Dec 2026 10:15:02 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:02 -0800 (PST)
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
Subject: [RFC net-next v2 2/7] Bluetooth: btintel: parse FSEQ information as typed records
Date: Sat, 19 Dec 2026 10:14:18 -0800
Message-ID: <20261219181423.3038-3-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219181423.3038-1-deepspace185@gmail.com>
References: <20261219181423.3038-1-deepspace185@gmail.com>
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
index ca98bd106..090e34583 100644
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
+	rp = skb_pull_obj(skb, struct btintel_rp_read_fseq_info);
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
+	otp = skb_peek_obj(skb, struct btintel_fseq_otp);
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
