Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617302;
	b=2b9UGjKfLo93eGTIFnyeKSVc7HURNpAs7QPZ5GvkLx4/x1fnNyj8vLEqUZvC45JWRSxG
	 DC9XI6cCYvi8T1+ZHhlpVVBTZkNt08xTlvQvfcpc9zAa/hJtLJwJ3ISGIXMokGtkQgl2P
	 uS0+N+RuWdD+copm3Nl71CYOz1cYda6faFTG8BZ86aOjC/gfyeahkP94Iuq1B1VWNr184
	 6jMEq66UBW4YimChroXT/FOGK63OBjISVYyQJD7FOm1b+FwgoKIqQnkHh9BR9BfFDvI5+
	 tWBtHTVRG0DrI2lCMmJ78/vJcpiyCsdGKQOzFLXku8DwcSVzkAVQgguWPtXLGarrH8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lyD/iPLjH1uvxeczg+9RIG27AT8xVMKMfeGxQtyYxKg=;
	b=jySfHvjTQu3ofjauOcUcu5PXadGqn0jvA66lgBdL1baygSlafpZj+TGeqbnEjqES/wvy
	 RMf6vJCVAHZihexEWwpCvCW87ZMbfbSsf4Z0v2UIDMKhuXb2ZPC0I6KiTpA156C8lxHtW
	 Ph/J8AHW0/Vhb2FEdYJ4QFhErGaTa0lmhgfA3vCz0oxnXCvIojqoipFK/TZEXWfjTgjph
	 fd579XV4ZhReQt3rknEzgIZbFkA1+ENPPfoBOwvPpB5UoILmZQ9Vax7MESu4RODRzDUg1
	 UH2E+0qXJh2LzPA+yjBxB5Z5tpExAThTUqwi8Jnz5eIDLrH+AUo5VtPqTj5aneMG/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GexU47Yg;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D78606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D78606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GexU47Yg
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2030562c88.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617301; x=1798222101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyD/iPLjH1uvxeczg+9RIG27AT8xVMKMfeGxQtyYxKg=;
        b=GexU47Ygy8zybDCQO7hWK4acEFHzjA8j38pgJpZjOapkctoxZJAHZHc5mwuoxrTGse
         Dhsnc21pa7N/ZymDdjho43fwFfK4ySxOK8HSt7yA6PekPAh53nPuf5x1ZsXbpzr2YUyy
         +EXTgd2bHpNRewaHm45MJubUhtLG9k/ChkI+JkgmrPsz/gF/lHeOk/cKEibJucaxaQyf
         pukEdxEcajCk/JQWSVME6nlVUxDHjkpG/LOHNkKHjy2ynaeNPLcampoQHbuPSlvVLwyl
         LvQyYMSBXhJ6pmU8y0l97IYPY2HO+KIaeOlhWLHAQn8UiRVFXaNjnz4uC/cb4HRr9GfJ
         jRtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617301; x=1798222101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lyD/iPLjH1uvxeczg+9RIG27AT8xVMKMfeGxQtyYxKg=;
        b=yicN9HpYyyscj1aZabfe/W6W8sFK8sl/3Hpnwt/FWWivvy7bwoQtEL384/37LnQZa5
         e2ETSuV0UofXEE8WjCDvfbgiiA9cBmw5Cbfi1QWdfyLT1CnMl48ZaM2zs71vanr6kQJx
         qItGIorLeP+j/vJd8he0PndevHtzwp+lruCbncx9ANYmFYFrfb741eLBbtNrY6c8ucdB
         oqQJAmC4/FAdb47Mi+fjsfQvXaZ9Ephr8HGzJ4zwwjxxtbuep5lZOORf+ppuHGQR6QeM
         g/loTda6bIKJdF+YviU0tmsBujQ2XgdCxjojYGKNkekQpDDIU0PGliPNoK3oAGYI40rI
         UNKA==
X-Gm-Message-State: AB4q+uF4q15TyWCsUZGPgauitMoGfLRNfw/gmyzUK0Ff9Xj/aUp59kCp
	+FNndmL6KayLeVArM31UOPSI9+/CLZAR53pc0Xl627H2Vr+LtWF7nU+PtMrtAVyW/WM=
X-Gm-Gg: AZFdTZeVn8/NIYREGRqYeTB8A183UoWbnbDKgKS50HynBakGM46y+CiTqhPzpuMeG2+
	P+kootvFSBFp3Veb+xgCHHLv4Mwq11f9Er+tof/Phi4JcJGdgmpYA97+/oBDmPhaFVAN/ZMSxUb
	NaDNv4s4S2BWTpFuTbjINNzpJCngPcV5Za4p8ah8yHG9xZagHzE6GOE2pF9+6NDANgLRE6mqSVv
	m8C1yA8XN8uy9z+LoUqGkUBU1SyOT1FvhFWE64RkAFAwpJ9Jo8ec5//n4ovLPBuk2UXgddmZXvY
	n4lhmYeXusRGAvgibjVuD9oFEVw7VYkB/Vv90YCjah7DOb+JhWVQuJ5y69aEt8XYGgd4nrADe7D
	zQHjQ/4GxYGCJuIBK22g0pQebMpZF8iRFaniPcIaE7k02remj69e3w/WjjnyiR/csRpGk5voEov
	/0Zb50BuiNVSNW0uNN6cd0StNJxpUafCFXwD3F41TTchyck8Plr2msCy6ljUJeWGeIn75KJ/rpM
	vetmGq0U+G6q+EyrxkFzTW3ZtDxYwq1qzW5fx8h5h6SdK7hmXyFOZLuzqJgx/rHGjC0WoNt3aKa
	TaAeMBp2YRjSHflCQ6Z7hPstCDaiKS58yRygjj/xRjuXErgI29KhzgbmikuRKdinmB77kY5vd5m
	XECzSH0w1SHrV3kjawRmwQUKkFTw7
X-Received: by 2002:a05:7023:c9d2:20b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1bc0bc41ec5mr5690512c88.30.1797617300848;
        Fri, 18 Dec 2026 10:08:20 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:20 -0800 (PST)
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
Subject: [RFC net-next 3/7] Bluetooth: btusb: use typed accesses for Qualcomm vendor headers
Date: Fri, 18 Dec 2026 10:06:05 -0800
Message-ID: <20261218180609.52-4-deepspace185@gmail.com>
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
index cc4cfcde2..104aeb514 100644
--- a/drivers/bluetooth/btusb_qcom.c
+++ b/drivers/bluetooth/btusb_qcom.c
@@ -2537,15 +2537,15 @@ static bool btqcom_handle_ev_vendor(struct hci_dev *hdev, struct sk_buff *skb)
 	const struct qhci_vse_comm *vse_comm;
 	u16 vse_id;
 
-	if (skb->len < QHCI_VSE_COMM_SIZE)
+	vse_comm = skb_peek_data_as(skb, struct qhci_vse_comm);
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
@@ -2623,8 +2623,14 @@ static void qperi_handle_acl(struct hci_dev *hdev, struct sk_buff *skb)
 /* Implements hdev->recv_vendor_pkt(). */
 static void btqcom_recv_vendor_pkt(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	hci_skb_pkt_type(skb) = *(const u8 *)skb_pull_data(skb, 1);
+	const u8 *type = skb_pull_data_as(skb, u8);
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
+		const u8 *type = skb_pull_data_as(skb, u8);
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
 
-- 
2.43.0

