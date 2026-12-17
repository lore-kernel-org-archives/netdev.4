Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527242;
	b=SATIc1XH5tr9pargZfi7E84owbRjkoFQifre5B6Tf1LnfLakEiP49S+Esn01RRJXz8+c
	 9VuEQnodkCf7fVgx0fvWcucnVEH4KvZX8KnhZWd6DaYXQdmbi6F++vOHWEPu8RkdLS531
	 6NVpSR9+dWu0D0008a7uKUosZ+XB+ADiKKdtduY3K5iJVghpP9jVziQ9w4u+mFQiSzJv5
	 S3Hd+4zZ+AwHGSWZvZ0xNJKhZgkJrJXGBUmQge+D6aa43FBz3Cw0LG3C8O2Ec5TbFepfm
	 qLJix11GMrDf+bdIheSD+qppT9cJ9Ai/AaBbMwQP/jK4zeUQq3S+I4La+W9wFrZfQrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SPt3ECRezKd0UjrlLK+BwOILg+f45m9ca5s4M4qV+RQ=;
	b=CdUHMWYajkrpN+rBhwGniZrure0yVqZIVzkI94b1Brc/H0ZPuqsMajjAkfLT5xfaK9ch
	 H00Ztuftms3G9SiWZSkdXBO7+J7mREA76qLXCPNkROixji7QCBtQNa7Q16yKX4xQ6sCmG
	 WmkEe39L17jRbe5i9eyel17QGF6XgJTffstI2v9dAh5ndnSwFFTSuDHx65Mb1x/7FYiVx
	 CD4ZF4V5KFmPPpw/Qr//UMWIOn8K4zZPJg13lnQG9y8N50PZnkiNUXh2c4kJc0UC1Q9pC
	 ZIbC2/maCehRIO9768TXcRS6i8fw3k6BYJUNh/xqpGWiIHS1ZhwZXNEKW1bQ1IoCZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8l7Q36g;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC37606A68E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC37606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8l7Q36g
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e09aa5264so641380f8f.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527240; x=1798132040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPt3ECRezKd0UjrlLK+BwOILg+f45m9ca5s4M4qV+RQ=;
        b=a8l7Q36gEHVNuCnTEUF7fN4O1SdONKjwGjfuaKSNmYh2izKfijkxlE0+m0ftbPWDza
         NNc68Hp6g7iA48mhwVidUrDzr2Zw/Bmeqg21szkcvLZGYF3lM9l78PhDeX1IM3SttyeD
         MhrLYjXM/gODtQ9g5BbPn+cEUVFcX9bpiONS9xeobDa5eww3x2nccb1Pbv3Jn68dK9dN
         tJLW1d9iNMIDoX/Sa6r7x/Fku7WdXgrFn+HnyLY8RKtc9KOJ9SdiJss3x4MF6u38aFse
         fruM5LsxIM7rf/Mnhvm6+YYMzhWsFys+XCAKVIBcATxaotYYnwd964sadYrLGDMnDS0l
         RrDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527240; x=1798132040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPt3ECRezKd0UjrlLK+BwOILg+f45m9ca5s4M4qV+RQ=;
        b=g6sa7CafxoTlXfaT08vOnQVeL/oDWfwjg1bdK9POODMtS1meAR2Hmozj4iUR+Udk/x
         9AQgrvvjDB72NJVR41+HuAvkxM7fzrtAf3a4Qe2MUZgo44tpMnbAiUuSW8RoyfYPQpXf
         t09DbqIzLJorZkYF1pMR489hazfYuXQ+0rT7lPIN390JSR9hNbMIBKdkCiXOISaGsajH
         xwWRSkYQISIr7/UANl5CUyo7m/2IVI2FdWFZKwJ5aoSOI308+bNGf2WtFkO1D87YfmV2
         WeIpQlT6HkswYH2AmnkM7ldIgp1HFdl4oT5JoEXz9BFYCQSnR+9vIaqDs9ULsb9FLHd8
         tvCg==
X-Gm-Message-State: AB4q+uElGadhpKS8rdt/T8XwdL31kvN6omj6qWQUY1CLb7jJU+1GrBrk
	SqzQhoB6IQjfB1Pxa5m1jCCqA09a2YbXg0Y3L+YTEt7q644W3QtCoSa1
X-Gm-Gg: AZFdTZdVjAW6fWgUC8mS6okomKAlq4c86zobZtFBVdm63zYIO6FRsx++xZeXJRZoxfW
	gxrgs3he5Z4BiGIIhNlMuB4wttFUplneJqfvPDihH8LqNlhjkkX81MsEUjIRkjoszvd7SxXTz2i
	OJcyiFfEFF5+u5B/vGWnEjGr0XNSi/JsW7HOOxQX8i5khc3A/HOlvZDCIqSkZ56nr9itXd3rX+M
	Tn9Ti2dC+SzuB8gH37MNxAk9CY7L/68YITFInP2EfWoQk7tWSYj6XpePFX0HPpbvgt1aYu5Ad2G
	TQ9uFT7aSBSWLiHjTY9ktGGt7i72ZBhBTJi5T5tdnsL2AG11mD/ErinhAtO1LZ6jCUBtW7Xn7c6
	u+XwrVcn3X+ENsVieAaERYagyh9sPQOn2OyuFsguociDbbdgyTCaD0o4m+sPO4cqrs6kZ9LkWVz
	3WqncC4c+pXQDqlYxmOXqvszxJnAa6abSXvfzl9IFelfVVQo/HFWgEtVTSXXbDQbDLOMHoDMd2d
	b+tUIKRwiKUvtPyx2K30hm/6Fybl9f9HyyYeC4tZrORh+aj6lv0kVzCily3lDr2/f674UDeys9j
	lk8jG+5rg/i96Sn3ZXO7JfQ0HjV8S4rJwz87bD6Lot/d0wh4UQCk2zwmKQ12q7Dng/k5Tv6zl6j
	Fqdw6WBLA2ptm/BVaqMnKxXDJDqFKVQMLXzlcEZPuZl8gU7fsN+A4Y8xBhu16hWr6pZEyb3/lwQ
	o9Uw==
X-Received: by 2002:a05:6000:1445:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4ec1e7ff0c8mr4543427f8f.19.1797527239938;
        Thu, 17 Dec 2026 09:07:19 -0800 (PST)
Received: from kali ([95.86.84.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm13232013f8f.43.2026.12.17.09.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:19 -0800 (PST)
From: Nave <naveh.me123@gmail.com>
To: krzk@kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Nave <naveh.me123@gmail.com>
Subject: [PATCH net v3] nfc: nci: stop queuing cmd_work when unregistering device
Date: Thu, 17 Dec 2026 19:02:38 +0200
Message-ID: <20261217170238.19271-1-naveh.me123@gmail.com>
X-Mailer: git-send-email 2.53.0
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

syzbot hit a "pwq busy" warning in destroy_workqueue() when removing an
NCI device in nci_unregister_device().

After commit 4527025d440c ("nfc: nci: fix circular locking dependency in
nci_close_device"), there is a small window where new work can still get
added to cmd_wq during teardown. Even after nci_unregister_device() sets
NCI_UNREG and nci_close_device() flushes cmd_wq, concurrent callers in
nci_send_cmd(), an expiring nci_cmd_timer, or incoming responses in
nci_rsp_packet() can still queue cmd_work before
destroy_workqueue(ndev->cmd_wq) runs. Also, nci_cmd_work() can restart
cmd_timer after teardown has started.

Add an NCI_DESTROYING flag set under ndev->cmd_q.lock in
nci_unregister_device() after nci_close_device() completes. Check this
flag under the same lock before queuing cmd_work in nci_send_cmd(),
nci_cmd_timer(), and nci_rsp_packet(), and before re-arming cmd_timer in
nci_cmd_work(). Finally, synchronously cancel cmd_timer and cmd_work and
purge any remaining skbs from ndev->cmd_q right before destroying cmd_wq.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://appspot.com
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Naveh Medalion <naveh.me123@gmail.com>
---
Changes in v3:
- Replace early NCI_UNREG/NCI_UP checks with a dedicated NCI_DESTROYING
  flag serialized under ndev->cmd_q.lock after nci_close_device(), so
  nfcmrvl firmware downloads and device reset during close are not blocked.
- Also guard queuing cmd_work in nci_rsp_packet() and re-arming cmd_timer
  in nci_cmd_work() under ndev->cmd_q.lock.
- Purge ndev->cmd_q after cancel_work_sync() in nci_unregister_device() to
  avoid leaking queued command skbs.
---
 include/net/nfc/nci_core.h |  1 +
 net/nfc/nci/core.c         | 38 +++++++++++++++++++++++++++++++-------
 net/nfc/nci/rsp.c          |  8 ++++++--
 3 files changed, 38 insertions(+), 9 deletions(-)

diff --git a/include/net/nfc/nci_core.h b/include/net/nfc/nci_core.h
index 664d5058e..6d560dcb3 100644
--- a/include/net/nfc/nci_core.h
+++ b/include/net/nfc/nci_core.h
@@ -31,6 +31,7 @@ enum nci_flag {
 	NCI_DATA_EXCHANGE,
 	NCI_DATA_EXCHANGE_TO,
 	NCI_UNREG,
+	NCI_DESTROYING,
 };
 
 /* NCI device states */
diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..54e7b1559 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -622,11 +622,15 @@ static int nci_close_device(struct nci_dev *ndev)
 static void nci_cmd_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, cmd_timer);
+	unsigned long flags;
 
-	atomic_set(&ndev->cmd_cnt, 1);
-	queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	spin_lock_irqsave(&ndev->cmd_q.lock, flags);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags)) {
+		atomic_set(&ndev->cmd_cnt, 1);
+		queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	}
+	spin_unlock_irqrestore(&ndev->cmd_q.lock, flags);
 }
-
 /* NCI data exchange timer function */
 static void nci_data_timer(struct timer_list *t)
 {
@@ -1329,6 +1333,14 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	spin_lock_irq(&ndev->cmd_q.lock);
+	set_bit(NCI_DESTROYING, &ndev->flags);
+	spin_unlock_irq(&ndev->cmd_q.lock);
+
+	timer_delete_sync(&ndev->cmd_timer);
+	cancel_work_sync(&ndev->cmd_work);
+	skb_queue_purge(&ndev->cmd_q);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1411,8 +1423,15 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
 	if (plen)
 		skb_put_data(skb, payload, plen);
 
-	skb_queue_tail(&ndev->cmd_q, skb);
+	spin_lock_irq(&ndev->cmd_q.lock);
+	if (test_bit(NCI_DESTROYING, &ndev->flags)) {
+		spin_unlock_irq(&ndev->cmd_q.lock);
+		kfree_skb(skb);
+		return -ENODEV;
+	}
+	__skb_queue_tail(&ndev->cmd_q, skb);
 	queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	spin_unlock_irq(&ndev->cmd_q.lock);
 
 	return 0;
 }
@@ -1630,10 +1649,15 @@ static void nci_cmd_work(struct work_struct *work)
 			 nci_opcode_oid(nci_opcode(skb->data)),
 			 nci_plen(skb->data));
 
-		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+				nci_send_frame(ndev, skb);
+
+		spin_lock_irq(&ndev->cmd_q.lock);
+		if (!test_bit(NCI_DESTROYING, &ndev->flags))
+			mod_timer(&ndev->cmd_timer,
+				  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		spin_unlock_irq(&ndev->cmd_q.lock);
+
 		kcov_remote_stop();
 	}
 }
diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c942..f356e26ef 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -454,8 +454,12 @@ void nci_rsp_packet(struct nci_dev *ndev, struct sk_buff *skb)
 end:
 	kfree_skb(skb);
 
-	/* trigger the next cmd */
+		/* trigger the next cmd */
+	spin_lock_irq(&ndev->cmd_q.lock);
 	atomic_set(&ndev->cmd_cnt, 1);
-	if (!skb_queue_empty(&ndev->cmd_q))
+	if (!test_bit(NCI_DESTROYING, &ndev->flags) &&
+	    !skb_queue_empty(&ndev->cmd_q))
 		queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	spin_unlock_irq(&ndev->cmd_q.lock);
+
 }
-- 
2.53.0

