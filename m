Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704113;
	b=vpX1uUuJup/pu4EMMJhopAaG8EIwvPdgESWANvW4RH60Wht4D+6LjZ0sjw7XS8j3WLoq
	 o+uHnVLpbFk96XydmDFCmzD9wj8Wx9RXlRdjtmGCkynaOdYP45xXEPhMZm/4n7cV4N5V+
	 fKBXgPrlNgWrPYBhqGNHwZMRmcimRsZEt18j1bfFxUo0yHLj4gdYTAYJ2wLCvw3JVuTHF
	 OvjznsQ4DtogcFDu070aOSpebODJVvDYn5p7AWpg+7Z20ZgbYQTdLdmK7xU2tuRcfMaIr
	 iatViCeTv1wrVG37CJevz6I+mLE1LDFCnX8LkHh4gCy2aFo9PKc5Jl7NudpeVFc8aVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kd6581Wn0sNrFttz+qv2QO8wWtEoN2a1v+o1sm6CHz0=;
	b=Xt4eq0LdnOj7D4y/XJ/0Ko84ETF+ejbQi9BKktp8Q5I6KSGWjdZ+c047Lyi6JPFAQcoP
	 7FFx6JbBXNFI9mbXLkGjVY2nyqN5S7ksRhc6JtVRP2R11NAuKiUeZR5BnXyRunPlWud8E
	 Vq3jO9eB51OpJeYsefNmEHAxQmX15IIXgWPCxcF6cVGT6rmsn5Y0zATQVV7/UNR4/D6q8
	 W6JeE58OgkKDDGjmM98lhuwq0GtDSTsT8t9CFfli+vIWY0bmiwCRrlDkiHHF5TNSMXwEY
	 mCIn2vw6vN/KbtoNZgF4TzU+vYMNrucaYJ/gNGel1/vqz6FrM+WCOGtGi96ed4tETng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUphLptU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BA2606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BA2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUphLptU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so3698019eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704111; x=1798308911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kd6581Wn0sNrFttz+qv2QO8wWtEoN2a1v+o1sm6CHz0=;
        b=oUphLptUUdOX9gQf/TZRY7qAAxyfHRJolowYz5hgVMH59juW4XMmxOTfeodNQl0NMo
         Rqi43vjzLPsdw0KPsKI/9/S0Z21q9dUQGw2Z9OFd5BKEoDS322B//uR/QNb+hdUpPs7m
         rfBfjuId4/57RiB3sQMb0wnP9KEPe61GiyKiKtPS20qEjUtlXWHfSMwYD2rw1BQw+xjM
         OcB1S3OGeEkMhowI5DTlcepNwgkmj0wF5hD1sZJ0/CvKe/F/yJQBsAzAfyq2MkNAzfCf
         ihUM7iU28XeE4ov35D2NJg1PdBd8Rj4KySMwQT984SLz2EoKIhbWnElD4xcr+Ggrohz+
         MwsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704111; x=1798308911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kd6581Wn0sNrFttz+qv2QO8wWtEoN2a1v+o1sm6CHz0=;
        b=HriAWdUP1ocr8hqAkmr57ZnK9YTZ9HhOguah1UrcbbE3rfCBoFti/AQp16E5MrcWe5
         /W+RclcKUR9umDzx9C3QssyFmh1x120vC8oPwsWbc0Aj/aEzUgdSz+FYWrIma9wz6NTP
         WEohdi/qHSKzWKTSEof/vML7Lsp/Jn8DCeWGc3HSpp1S7x1SSizawcuybqpVMVTWtYpd
         ltvQQkuAVDpf8aYy7eL8z0JkAWdV0AC9PL1upF3Ei6LpaJuj+X30r4+UTYT2iX+nhN5W
         RqetAkhdqhY+Ly1AFMJ56xfs9AyS548UypyqbGB5RnDSkZGl66rAyqTQI1l8TJAvvetA
         LKMQ==
X-Gm-Message-State: AB4q+uGfNzxCiyx/BcT0zIGaIFINNoIczUzHCUrRcvKbTB7UpbwXSJVK
	pHZ0BnSj3PiAnLM+eXPlzZLC6ECKJ5g7wJACiIRJML1cuoGHf6eQCOPnzAmrQCHcwJE=
X-Gm-Gg: AZFdTZfzLZhje9NJ22Dn1PbchapAFUpxynoykaS9G+O6A60+HvIZcIw4YAy867RJR/B
	TPmYUPXC24aS5FC28E+ZeEXN7bMAunLrd5dQlT79cnylHIcRqn7oOxPTnBTjIJT0jtH5Urgd+AM
	rYODkUKVC/qv/ysX0BHT829FQvUPJclTEh3xcdlOZvD7WWtGr5qvqbBLL7R1DekOH1YI2FpbS/X
	ueqFnTf7ASXq4YB8tZ9Lw1ntaHiwZvvpkmlJoo2yIfLeqXuthxs8Q2Cg0x2zc8MuTQxZc8plqpL
	s9ScmFY2GNpzphXzLvNLOIsnuXAQ2ikklB4QZ5YXAD+6xni3To5LVe744auCFU58fngVgnLkUzs
	SCcdlf6lOpMXeZ9ZVX+4kOn0ThL+cT+O6h8uAoSkPCfuDx/k+e6HBhTAy3JQiXmrDTt2QSITL2e
	u8N1JWfbt+K/QQVqk0LhGp5HD9xeHf0FgBskkLM4h4vjwMKO/GZ7y34G8r6CXrGi4QzhRwn2s1v
	TLj7sbjvJwOtD2Lw6AyTlyJhQpuIkkTGJDK73o5KpfMqGo2QPTLlA5guWjLXQUiVsv68T/dfWyT
	UfF2d8aqQQSjbO0oL3v4QvqQwKsUQuWRmk5AH2/4O52tC3owyrl4rGG8VMTxlZLQ6LHm6wFicgL
	SZNx+ws1eelGb8S+yxo2TPi2iQM/QVQPg
X-Received: by 2002:a05:7300:8bac:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38a9a3ad930mr3186665eec.20.1797704111394;
        Sat, 19 Dec 2026 10:15:11 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:11 -0800 (PST)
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
Subject: [RFC net-next v2 3/7] Bluetooth: btusb: use typed accesses for Qualcomm vendor headers
Date: Sat, 19 Dec 2026 10:14:19 -0800
Message-ID: <20261219181423.3038-4-deepspace185@gmail.com>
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

Inspect the common vendor event header without moving the cursor.
Consume it only when the handler takes the event, so unrelated events
remain available to the caller.

Read the packet type as a single byte before changing the skb control
block. On failure free a received packet or return the send error to
the owner of the outgoing skb, before taking the transmit lock.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 drivers/bluetooth/btusb_qcom.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btusb_qcom.c b/drivers/bluetooth/btusb_qcom.c
index cc4cfcde2..25a5f4125 100644
--- a/drivers/bluetooth/btusb_qcom.c
+++ b/drivers/bluetooth/btusb_qcom.c
@@ -2537,15 +2537,15 @@ static bool btqcom_handle_ev_vendor(struct hci_dev *hdev, struct sk_buff *skb)
 	const struct qhci_vse_comm *vse_comm;
 	u16 vse_id;
 
-	if (skb->len < QHCI_VSE_COMM_SIZE)
+	vse_comm = skb_peek_obj(skb, struct qhci_vse_comm);
+	if (!vse_comm)
 		return false;
 
-	vse_comm = (const void *)skb->data;
 	vse_id = vse_comm->ev_class << 8 | vse_comm->ev_type;
 
 	switch (vse_id) {
 	case (QBT_EV_CLASS_DATALOG << 8) | QBT_EV_TYPE_MEMDUMP:
-		skb_pull_data(skb, QHCI_VSE_COMM_SIZE);
+		skb_pull(skb, sizeof(*vse_comm));
 		btqcom_handle_memdump(hdev, skb_get(skb));
 		return true;
 	default:
@@ -2623,8 +2623,14 @@ out_free_skb:
 /* Implements hdev->recv_vendor_pkt(). */
 static void btqcom_recv_vendor_pkt(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	hci_skb_pkt_type(skb) = *(const u8 *)skb_pull_data(skb, 1);
+	const u8 *type = skb_pull_obj(skb, u8);
+
+	if (!type) {
+		kfree_skb(skb);
+		return;
+	}
 
+	hci_skb_pkt_type(skb) = *type;
 	switch (hci_skb_pkt_type(skb)) {
 	case QPERI_EVENT_PKT:
 		qperi_handle_evt(hdev, skb);
@@ -4256,11 +4262,16 @@ int btusb_qcom_send_frame(struct hci_dev *hdev, struct sk_buff *skb)
 
 	pkt_type = hci_skb_pkt_type(skb);
 	is_vendor = pkt_type == HCI_VENDOR_PKT;
-	/* an empty vendor packet has no path to reach here */
-	if (is_vendor)
-		hci_skb_pkt_type(skb) = *(const u8 *)skb_pull_data(skb, 1);
+	if (is_vendor) {
+		const u8 *type = skb_pull_obj(skb, u8);
+
+		if (!type)
+			return -EINVAL;
+
+		pkt_type = *type;
+		hci_skb_pkt_type(skb) = pkt_type;
+	}
 
-	pkt_type = hci_skb_pkt_type(skb);
 	need_lock = pkt_type == HCI_COMMAND_PKT ||
 		    pkt_type == QPERI_COMMAND_PKT;
 
