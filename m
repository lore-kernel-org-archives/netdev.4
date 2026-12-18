Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617312;
	b=PB5Rtxd6lpqf/hcSCQ8l+GCN/C68PubBLGSyDomGAbEEqsJeWE7WO6NXC7NzmSqdxexC
	 Uors6lTBRL7mEepHLLuemiWpt9YsYFMIft42C89mQHeF9AlESqlu1vpLabe1lqiZP6M7U
	 MJIHTnPyStA15PLpZn0ipa1VVj/ZJGIcMcr2M6Uu9/MgWsj+ITzOsCj71TuUXmJOdQ6zP
	 0wWt7WwicP2zrGmKW2v7sixGJ3Tl/FsIsBBCNUt3W/X9K31KLa099IiMCqD5eBB2c7S9V
	 7ArJ3I75yatOt+BaeWO9A4NwkMggrcb69ZyddDkqGasNtBPXqPd6XGgSbR96r0/MGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=svRZkCk5pWtsqH+xs999UXfa09OuOsmdE8oNxtVrtZA=;
	b=i2SmJyWElyktCNJ1Ei4cdAkw87tgDPHF5r/cFelXNfosFMKmFI21GERqh06VgUAhaDpz
	 yqEnZswUkHUrQNaBCCEQUYKl0IviK5NdeCbJQPl26bjE/Fl6HFF3eFEKNxc6ojvxQMTPQ
	 BQCEir9jZCv18aFrQQiJMgaLm96NQeItW/N1tMMt/oDP83B4gBwoJsppNwQVDx4scDMwm
	 D3FlOkdfl8OjOc1VNbaaFSBLVGnZ7ZsN3rqJyE9CfvfY0jYcrI8U+/Q9IfPLcegwL82f8
	 jY5wmg+gi3Zj3E3BlZNu0KVqWgCIMAwYctCdVFdOCKddnzqnX4RjKtt0HmiKGhnQX0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgorWylk;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085AC606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085AC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgorWylk
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2030835c88.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617311; x=1798222111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=svRZkCk5pWtsqH+xs999UXfa09OuOsmdE8oNxtVrtZA=;
        b=QgorWylkPV/dEEJZdt42VKX81DmTgnhJl90Nadx/1Gkd2k9yiEAZGvf3zUSZGX65pq
         /dNz+S3Wd1Z83hvCEjYKLt2g9RHNitP06HSoEBWIS6jsy7CXM1hqT60Igu6hoYmcX/0h
         TDQ+5HUfD656hNdFsNdMJyeLL4JN8TaTqIdhiJKeC/qxyedMmvXzSJcVavozCyyGkZw/
         d1ZigNeyrbGpWXO7DaGl0AOG5JT7obb+zXaFmuWJvr0E9RECVw1tlonlHtXyjIcxuAUa
         PhkDKgPtV1dzWUgWPXOOZ9bPQhhvHwogUbMTEZ9//jo0XH9LYf1L8eEyE0bXb+Luy6Mt
         yEwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617311; x=1798222111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=svRZkCk5pWtsqH+xs999UXfa09OuOsmdE8oNxtVrtZA=;
        b=G6NMeOR71/EnJnf95wTtvkAT681MtFA1KgwtVcuP695PGjce/uCEUtFCmqERcxcG7P
         QxqDo5YxsDRCpTVqxF5b+W2zEZERH1aeCQcxUahHluCm9A7u/VPZpW6v//9bKhW99LhO
         JJL31W2XCo52C4K/TwaBDQc0znPEymTZDU530Gg8fkU/5lavBDHqVcqgvuZ0kN0UdmzU
         KTZW7irpBqd0xXPxp6Hn51N2tYvm2jlTGJx4IUJD7qstXeohp7mu4npneW2dvPNLL1jA
         4Wl4t97gte0p8nqWeoHSpqLSngJypJsKdZhV1Cs7PEpIyWP5yDeQ3fRY7hdsV1pSIwR6
         pIlQ==
X-Gm-Message-State: AB4q+uFo489eMyjQlcbWdrqVAB52LRpj5yl7H+GgxH9EzkahgySqtknU
	nLDpppSSZaPVs7boM2PCWf5w1m/B4NMiyzHkuSoMsgvp6iRKDGKPWBwPw6mZ9Q2XHHw=
X-Gm-Gg: AZFdTZfpQDWB+LyXkoywYQzd2kvKEsNWq5aZcVCn5c8nUYWh2iD/BpO9qMeoC0KYJx3
	SRCLEH82MY1HQplnxFaEOjYNYhBw5OrnS1kzYtsIarJLvKUYMlC8lJ/5PCsFdURTrvshd1TX2Im
	kcruOpx3+D6jhmJvwuYNSa/RmpEyZVcC7p5CyUXqe/p8pFRE//c9PCDFEz3hwCUSXocH29bTQ4o
	ep/zokaFoYAXZ5K3hbOIEITlxZlNcaeUkHIlaHnr56NEqeLD+I3q31be12H8CsVm+MxCOaWWSDt
	5xpKOKxx/Hj9RhKdC/L/G8AtRbZcHynWVkFztkSU1mJrHXgCUvOTPKDGM8nwkOfd9SNkMxEjZZP
	Fh2hEwuyQku242qWnh4pMXn+GBdL5wZeyeBwB9kE3cgwv/EMEyM9T2FVjhLYmlyu3hTu0Ft47Jk
	f7eDv6LJ/WN+y/8/BtHqImwF4uub03ykA1y3P5ULZfmcgIDxUioOJcEPIatGIrhn29EVnCgz87o
	WEzGYtS2lDfAljSi34nkrN5p9W4TMJBf9Jorsci+l7bO2a3aERhPRVpZuCZJli8rRE9hiufJFXA
	inEfAIhTm4X96Yy8Kr7zBtLevkTpIP5bjWXtKdoT6p1zQc6X6k9teR5v1igYWpOoSu44K70xSML
	Qqj68QHcjbeeSPkvBkvprTVE19cgA
X-Received: by 2002:a05:701a:cb96:10b0:1b7:86d3:3c0d with SMTP id a92af1059eb24-1bc09e42467mr5412373c88.9.1797617310946;
        Fri, 18 Dec 2026 10:08:30 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:30 -0800 (PST)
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
Subject: [RFC net-next 5/7] Bluetooth: use typed skb accessors for HCI and ISO headers
Date: Fri, 18 Dec 2026 10:06:07 -0800
Message-ID: <20261218180609.52-6-deepspace185@gmail.com>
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

Read the event header before cloning the event. Keep the pull after
the clones so completion handlers retain the original header.

Use the declared header types for ACL, SCO, ISO and driver command
pulls. Do the same for the two ISO data header formats, retaining the
timestamp choice and existing error paths.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 net/bluetooth/hci_core.c  | 12 ++++++------
 net/bluetooth/hci_drv.c   |  4 ++--
 net/bluetooth/hci_event.c |  7 ++++---
 net/bluetooth/iso.c       |  8 ++++----
 4 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9a..a59bf98f8 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -4082,11 +4082,11 @@ static void hci_tx_work(struct work_struct *work)
 /* ACL data packet */
 static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_acl_hdr *hdr;
+	const struct hci_acl_hdr *hdr;
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_data_as(skb, struct hci_acl_hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ACL packet too small");
 		kfree_skb(skb);
@@ -4114,11 +4114,11 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 /* SCO data packet */
 static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_sco_hdr *hdr;
+	const struct hci_sco_hdr *hdr;
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_data_as(skb, struct hci_sco_hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "SCO packet too small");
 		kfree_skb(skb);
@@ -4147,11 +4147,11 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 
 static void hci_isodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_iso_hdr *hdr;
+	const struct hci_iso_hdr *hdr;
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_data_as(skb, struct hci_iso_hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ISO packet too small");
 		kfree_skb(skb);
diff --git a/net/bluetooth/hci_drv.c b/net/bluetooth/hci_drv.c
index 3dd2d8a00..30905dbda 100644
--- a/net/bluetooth/hci_drv.c
+++ b/net/bluetooth/hci_drv.c
@@ -64,11 +64,11 @@ EXPORT_SYMBOL(hci_drv_cmd_complete);
 
 int hci_drv_process_cmd(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_drv_cmd_hdr *hdr;
+	const struct hci_drv_cmd_hdr *hdr;
 	const struct hci_drv_handler *handler = NULL;
 	u16 opcode, len, ogf, ocf;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_data_as(skb, struct hci_drv_cmd_hdr);
 	if (!hdr)
 		return -EILSEQ;
 
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8..0a5034d0e 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -8837,14 +8837,15 @@ static void hci_event_func(struct hci_dev *hdev, u8 event, struct sk_buff *skb,
 
 void hci_event_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	struct hci_event_hdr *hdr = (void *) skb->data;
 	hci_req_complete_t req_complete = NULL;
 	hci_req_complete_skb_t req_complete_skb = NULL;
+	const struct hci_event_hdr *hdr;
 	struct sk_buff *orig_skb = NULL;
 	u8 status = 0, event, req_evt = 0;
 	u16 opcode = HCI_OP_NOP;
 
-	if (skb->len < sizeof(*hdr)) {
+	hdr = skb_peek_data_as(skb, struct hci_event_hdr);
+	if (!hdr) {
 		bt_dev_err(hdev, "Malformed HCI Event");
 		goto done;
 	}
@@ -8879,7 +8880,7 @@ void hci_event_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	    event == HCI_EV_CMD_COMPLETE)
 		orig_skb = skb_clone(skb, GFP_KERNEL);
 
-	skb_pull(skb, HCI_EVENT_HDR_SIZE);
+	skb_pull(skb, sizeof(*hdr));
 
 	bt_dev_dbg(hdev, "event 0x%2.2x", event);
 
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b3..ff2cd7b18 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2975,9 +2975,9 @@ int iso_recv(struct hci_dev *hdev, u16 handle, struct sk_buff *skb, u16 flags)
 		}
 
 		if (ts) {
-			struct hci_iso_ts_data_hdr *hdr;
+			const struct hci_iso_ts_data_hdr *hdr;
 
-			hdr = skb_pull_data(skb, HCI_ISO_TS_DATA_HDR_SIZE);
+			hdr = skb_pull_data_as(skb, struct hci_iso_ts_data_hdr);
 			if (!hdr) {
 				BT_ERR("Frame is too short (len %d)", skb->len);
 				goto drop;
@@ -2990,9 +2990,9 @@ int iso_recv(struct hci_dev *hdev, u16 handle, struct sk_buff *skb, u16 flags)
 			sn = __le16_to_cpu(hdr->sn);
 			len = __le16_to_cpu(hdr->slen);
 		} else {
-			struct hci_iso_data_hdr *hdr;
+			const struct hci_iso_data_hdr *hdr;
 
-			hdr = skb_pull_data(skb, HCI_ISO_DATA_HDR_SIZE);
+			hdr = skb_pull_data_as(skb, struct hci_iso_data_hdr);
 			if (!hdr) {
 				BT_ERR("Frame is too short (len %d)", skb->len);
 				goto drop;
-- 
2.43.0

