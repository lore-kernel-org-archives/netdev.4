Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617307;
	b=ymU+A0rQFMFS7mfAl5du5JHIHYekrK9KRoYVuqRkDzMG4jtUcAvblOFBGhBaPp8MNU03
	 2uuAxcTxKFbaEwyNjJAt3YM3z9MiPmwLGRHqjXG4sYHt8p+XFJXJyf7wpZ29ayCzcMCjv
	 r3FA6AMUbWobrtbWzWbGBo1cbKOtfT9j6Ccr579R9sSdIl9UspC1SCao2JBX05OTK8M39
	 hcgj3Dzup5S6LTgiUXT2viyHUEVhaTZ7vME6CTFZRpazeY67DytDPB2JeoCHHSnAMIK01
	 jXuS4EJpioS8pdtjZRyhv7FvJX1CxQWIgiZoVLyDOgMk2HVqaCP5Y12dLXPpAPkPUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8FxnX8GCEHhEv6jkiTWBRJkWURKVANZAZXwLc5MHt1Q=;
	b=RHnyrPs+6K5isEmwVB3xFL4sFRpJSKyzfyOI6AAAwdIofI+t5JUI1z8GoAz7xJsEf5mN
	 2qu6vRX7YB8w/f+Erlt58FrgJjg9PMIlDvWEDuZEgHVFH0POLORz49C0JRVqgQTUAOibO
	 fHsyJ5mLtNAZ7O7Yvc7NPjF3FnjC4vEkCYMvqjmTPkB+fP775p7XQwbeKzESnH7ifINeV
	 gQ5eC6SnH+qoj8u79bZ2pa2h18+TAtRT0V1mTttBy4s+SyCIb9PrxWtUCvrHh21AuBoNR
	 JSfSzhvQeksT/Y1wmIl3PwFGrRmWnr7ATD4a48ETEtv2jeHLNCuh9AdytsbcIAo0BWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzuqLKgG;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17292606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17292606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzuqLKgG
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1268517c88.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617306; x=1798222106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8FxnX8GCEHhEv6jkiTWBRJkWURKVANZAZXwLc5MHt1Q=;
        b=jzuqLKgGgUIA5IsXw9FrdIJTvsOwmuO0gcDU03ozRmk08qplSx5zL8jeBkGrQvZ/6v
         oPGuuk4HbtRXhip1QMNVXG8XK1ABA6JAbnM59Qho7U6Gd+BbYYQhXt9PMAAk2eDubTBP
         qyWPIBQdvQiCnVEr4CdXn78zBf49qwnPoM5zpE7aUPS04Bl//ZtMMCDCebmydlFs7dHl
         AkSVKEnYtdk9znEabppb7tei4elbGH5AEI1bZHZMbLml6RJQNH/Wqx+JLnQI6vo6t+Xv
         59lbAZt028YKgpjMMnYV79T3FFPGT1W3mb9X3E69aaTy1BWpD9YiU4JEX+DPn3f9Z4qG
         JBRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617306; x=1798222106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8FxnX8GCEHhEv6jkiTWBRJkWURKVANZAZXwLc5MHt1Q=;
        b=fQCowm/R20ilyffXI/wVl3HNAvxfr8OJmgLPRYyXmQJBO1QD6eDuxZ4oWH0i+x2AoP
         njkqZ/82P2BDgzpz1EAptv4bwj402wdkLm+oW0ZJXAhREWXjml6kWpnMOXfovnckyfo8
         gKk1qedO2ORbxizY/yMqf2lnaLV3XyWXIPmlhkheVRj9rE47dWO6gKHO/W0ArgjLGi92
         u7DOlyHKZGK+RU9Hpo2pKWpMN//KL+Xty0vflQqD3/yjSk9W9Z2h1yiBF5nsThLWFC2D
         Htww9lBAho+/GsKhoKxTGCjl15y/cOUATc+xzbn4N2nfjerJWY3sLafEsx5PqN1GgPc8
         rB2Q==
X-Gm-Message-State: AB4q+uEp7lsKrpApOPtESAjJNcOeMigvHG02xpuFXjSUi/0hiWxRC9Vs
	SjLgdWoP6upFrGtm+GIIgWmDuCaUJmhJStVq+Pw6n9g+RAqjugj2X9DwTCsYemrRKX4=
X-Gm-Gg: AZFdTZcls2QZqmGmJdC09yl7YI9Q4q47Msm8M5ql8ri7+Yw9YJo00XW0YN297tHivaL
	XjVNm8lBNppRdfvuetI6lDiz647cyS13Qv+g4IEe14ej5PzsZLt0x8g5AKjqDX7O3Y/n25seVFT
	zUR4eCkMne2EEflQyGV04VKvoyQXL1Wy4bY7gyxct+Tkpz6FiRAMfoqOZ22XIhpC94cbRL7rqKb
	FVyWhUPaEsObvAx62HpL7N4NTnUtRpHk+9LemloPvyIYP+HvKYkyhIU63803to3oCJTgMsIrjdV
	X3HnLYq5MjVMCUorlRtFIYRKokYkCNKErwKAcNmUfPMBrjxZcfUDwb2p4R4o+0QpoYWlDhMn3gx
	a1VZhYdxQpoCAuoa340HBiOV1VMxHOpIGUMKlzT8yDxmpHT+GEkKi/It/B8UOoFDwTSEBiJpAb1
	0/j4o24Oos3czX/VOFqUL8qqBYPA/w0TL93mCcaKCQOPXNMTEePFQqVhicZUmxGAB1J/vJKaF0s
	Komjz4Z58DLNEx/Ltsb5CL/1BrWZWvu9lBpIpUNwlFTMWMgKCtscTfx9YXFKypH9k42wMpKlaMQ
	zcapiWAJKto7Fc29jixNnaa9y0C+v2RyUGaQAmgSnl/eg4uigL50+GuIsTo0OWwIzZIDaxbZfSd
	95ASs9vlrqAGDO38nP5BjlUgo/xK5bA==
X-Received: by 2002:a05:7023:d212:20b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1be982dae67mr2622750c88.18.1797617305885;
        Fri, 18 Dec 2026 10:08:25 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:25 -0800 (PST)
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
Subject: [RFC net-next 4/7] Bluetooth: inspect device dump control records without pulling
Date: Fri, 18 Dec 2026 10:06:06 -0800
Message-ID: <20261218180609.52-5-deepspace185@gmail.com>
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

The handlers for the size and pattern records only need to read them.
Use typed views of the linear head and retain the exact length checks.
Keep the unaligned little-endian load for the size. The worker still
owns the skb and releases it after handling the record.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 net/bluetooth/coredump.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/coredump.c b/net/bluetooth/coredump.c
index 71fc8dab4..11ad76d30 100644
--- a/net/bluetooth/coredump.c
+++ b/net/bluetooth/coredump.c
@@ -195,6 +195,7 @@ static int hci_devcd_prepare(struct hci_dev *hdev, u32 dump_size)
 
 static void hci_devcd_handle_pkt_init(struct hci_dev *hdev, struct sk_buff *skb)
 {
+	const __le32 *size;
 	u32 dump_size;
 
 	if (hdev->dump.state != HCI_DEVCOREDUMP_IDLE) {
@@ -202,12 +203,13 @@ static void hci_devcd_handle_pkt_init(struct hci_dev *hdev, struct sk_buff *skb)
 		return;
 	}
 
-	if (skb->len != sizeof(dump_size)) {
+	size = skb_peek_data_as(skb, __le32);
+	if (!size || skb->len != sizeof(*size)) {
 		bt_dev_dbg(hdev, "Invalid dump init pkt");
 		return;
 	}
 
-	dump_size = get_unaligned_le32(skb_pull_data(skb, 4));
+	dump_size = get_unaligned_le32(size);
 	if (!dump_size) {
 		bt_dev_err(hdev, "Zero size dump init pkt");
 		return;
@@ -237,20 +239,19 @@ static void hci_devcd_handle_pkt_skb(struct hci_dev *hdev, struct sk_buff *skb)
 static void hci_devcd_handle_pkt_pattern(struct hci_dev *hdev,
 					 struct sk_buff *skb)
 {
-	struct hci_devcoredump_skb_pattern *pattern;
+	const struct hci_devcoredump_skb_pattern *pattern;
 
 	if (hdev->dump.state != HCI_DEVCOREDUMP_ACTIVE) {
 		DBG_UNEXPECTED_STATE();
 		return;
 	}
 
-	if (skb->len != sizeof(*pattern)) {
+	pattern = skb_peek_data_as(skb, struct hci_devcoredump_skb_pattern);
+	if (!pattern || skb->len != sizeof(*pattern)) {
 		bt_dev_dbg(hdev, "Invalid pattern skb");
 		return;
 	}
 
-	pattern = skb_pull_data(skb, sizeof(*pattern));
-
 	if (!hci_devcd_memset(hdev, pattern->pattern, pattern->len))
 		bt_dev_dbg(hdev, "Failed to set pattern");
 }
-- 
2.43.0

