Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704121;
	b=Qsfmd2Qn4Iu7DFganYcclAzs+KHhPHWZB0wY8dlEimEb5IcVN97xejlcuY+YUHNOgiIK
	 OYlJQQHv5SmouosfN82Sdw9W3m96Dkgltbrhl9xHQ7AcUvDYW/sSauUZXFkzLgD7eNgva
	 ZwgSn8ApKUTTPwNl7XAHCAIqUO9FuwxD3twAuo8STkvri8wOEvHsvgBaMcVuMQnBmGWyM
	 6Duz8Yu4tpyv6IX2RhrypD5kKEezhGkw/fDBzUW+fBGstY+2AAaNlJHsR+4+Cf8YzvdB0
	 1Zuebr4pxTeOO9oT/2D0BqVPxCXghXq+rq1LSFd5ZfeORTNBOvgY7OGGQv5pAbn8PSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ji70p9UiA4LbSrh4yU+Jphqs8whC5vfLZOlvmrYW+bI=;
	b=ViAwtmPJIaF1s5WL9RvYLX46CvE2waxVSTySZ7SClIhjbI75JEKE5rZ4mRiXhNUhxi41
	 Nja+SLoLRitKbn1eAShdbOpIUw3afb4YBOc4vRaLbx5ezjSpyPg7/os2WMXr2VbXOtwkf
	 t9uP81WEwXM8ATsb5V+tnHtYFm1VSU4koPTcnOFox7lFgZQN5MH0CvBNjzzRp2MreJHiO
	 0ft3fe+N5p6XSSk0BwRgeNvyKCRt9nOHHfsnCaUdzpoxUQocvUtQdayKybH4Ua6tI9Lt4
	 ATgSI1/MfN+vIJ2sKogwWuXQgXSwziCiEbUf+ppO5WJkWUW2oy0rdrpdaruz2pf8TEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEl6M2+g;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78F9606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78F9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEl6M2+g
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso4027640eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704120; x=1798308920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ji70p9UiA4LbSrh4yU+Jphqs8whC5vfLZOlvmrYW+bI=;
        b=sEl6M2+gGPxb1MRhDMNF0EWbL8jhtexgrcMNxhbaA3Qcojo8aM5b/8B692wsB6ET5h
         JQZqxXlKKl4A7zEsQzKkC9yQnwcPhWtoSVUY0aI7Dvwl5OVzny8kFtGfV3pnMyEfgz6E
         wm0l3Hnsobk3RSSXokcL2oFoo4BCxIc7Xg1xtqqDIDRYDgQqdNLDdBOoUR5KM3E+eXQW
         yjn5pO/XpmxV9he/hqBJuTf3QWrKa25Mwj0KfhM9KCQH8NEJFxQB5aKBpOXQGQiCTo1r
         ihVKFLVJ+tgY/GgytbtaNzACWQWqQNxxKpXjQCIWB8006iBsXSqCth8xB6GVWSBWStgb
         4JIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704120; x=1798308920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ji70p9UiA4LbSrh4yU+Jphqs8whC5vfLZOlvmrYW+bI=;
        b=rbQWsvxaNGXY1cwwBQnyxufYuV1c8GNJduBpp9CI1yiW/Wxx70mXAHVhdVc7wRIwQe
         ccRX739FlfJZnez7yoVinx9d3d4g8SvtSqQxOA85rNZq/RXGu9fpa5NXLmfJ62AlhiFU
         I83tD9xCeIJBsTj05CrCk7BE8obWbewKdQe6FLnQ95tWdpthK/dUP+eLIYlUEQdm3QV1
         5cmvp9G4rVuJv4b1xMeQoogEpvA42gykw1VTG7L84YngC5XUFRz7Y2fpjbdYThdwMRAA
         lkQigoEnvfSj+KOT6rjeHi56gDJBXPdm0CviPL/eVpVo5y7ctz8Z77bNbiZV3w5s5K2l
         yN4Q==
X-Gm-Message-State: AB4q+uGX93NJkMdOF+o5iRargLG3NQH9bcIs35jpyUb/7syUD0S7HFrA
	GpobrARTvMFHdd5a4WWwIf4hek/0oaV5IQBIgb4ny//a2D0cCHUjHd84JvqUY4F5FX4=
X-Gm-Gg: AZFdTZfd6+tcva+OkxqMm3JXmXklUQNs4umqvZigWbWvFNoHdKkM4pYa6UUa4FGy7gp
	SAypb3elYIf/kEolz1UoXQI68Ol6tI+oaIGD3E5vyB8Umj2MLDTurTo6rDCxXJZJlr5UT2kBzFe
	JgeznLBpYNyzhY8Mv6CEz09EBn5yx4SdavHoMEtx6FK5Anzfr5SiLU12CtC9jO5moZhABucgJyC
	dnuRo66rvY6nRrU2ySE323HwZz45fl1IRFmx5Wift/bU0q/xoeg2dj4iHG3eFIF4ljgH2B2Yoyj
	GRCQQCxCLSVRi7mpdyaQiqV7+eqOTU10AOhvxgkpKOzuhN8/E+SS+cPCujTft3QkOi2UQG+6g89
	ONT323AEoA4mvHZM4KQWaUyuUdlkIP/wRmONchZzlqf25UucZYfms9oZwZkoVRVQFS1eBZtOF3x
	bEt0mZ9jSAgG1drtsooZ3HOIlBi4bBnlMaux9t/yqQgU/GNxwpbg4v28tzrDWCSBQRcv7wYUFu4
	aKfqCDrpY6GvtmYwq5Vgd1CYv7YNnIpBwDaRxBbQzJAA8lsY1m3CMgZ923u4otBdOwxq0+SCXZ1
	FodVok7rKeTNBE3XHfBkOaz5zRxtf7mKndNpDVr5g8QIE4yjh8EUo3eFCGh4N1gawh0KH0NOPM9
	8TRDDAlbzQgKng1DsyPjC2uakmS84sRrQ
X-Received: by 2002:a05:7300:8b14:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a9a3624admr3328285eec.14.1797704119645;
        Sat, 19 Dec 2026 10:15:19 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:19 -0800 (PST)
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
Subject: [RFC net-next v2 4/7] Bluetooth: inspect device dump control records without pulling
Date: Sat, 19 Dec 2026 10:14:20 -0800
Message-ID: <20261219181423.3038-5-deepspace185@gmail.com>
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
index 71fc8dab4..31d626b7e 100644
--- a/net/bluetooth/coredump.c
+++ b/net/bluetooth/coredump.c
@@ -195,6 +195,7 @@ hdr_free:
 
 static void hci_devcd_handle_pkt_init(struct hci_dev *hdev, struct sk_buff *skb)
 {
+	const __le32 *size;
 	u32 dump_size;
 
 	if (hdev->dump.state != HCI_DEVCOREDUMP_IDLE) {
@@ -202,12 +203,13 @@ static void hci_devcd_handle_pkt_init(struct hci_dev *hdev, struct sk_buff *skb)
 		return;
 	}
 
-	if (skb->len != sizeof(dump_size)) {
+	size = skb_peek_obj(skb, __le32);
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
+	pattern = skb_peek_obj(skb, struct hci_devcoredump_skb_pattern);
+	if (!pattern || skb->len != sizeof(*pattern)) {
 		bt_dev_dbg(hdev, "Invalid pattern skb");
 		return;
 	}
 
-	pattern = skb_pull_data(skb, sizeof(*pattern));
-
 	if (!hci_devcd_memset(hdev, pattern->pattern, pattern->len))
 		bt_dev_dbg(hdev, "Failed to set pattern");
 }
