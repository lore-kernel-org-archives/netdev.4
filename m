Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303047;
	b=d3LPKIiziGqyuQn/ZVxISQK+KlrtjzvQHdGmQuMUdI9GE8lY2FbGcXz67oGvhadfBbfl
	 09p17HzVjiLtuIQvB9yeuwAgHIAUllg4CFG2zGFyZA0i5ZMW2/jHRu19ZkruNLUUDcdEv
	 9Xbu5ZKzRZfpYLqf4z7LZcl1ZsNRtDMEtDYd3CecNzbyquLzmN1z024k7/rVMGxE4g4OX
	 +FKx8HT1olO9MQ4kAT/hX8Ll1B5O2a4FUEdgQIcBEZuCV+tWCJ+Z1M3xQD7wsSFuKKI/u
	 chjvPTidc8nQ45zqjNEJbM+UjGw5ooO4iNruqKrRn1aOU5xwiYxhNHaA8pv6q4Gw6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yEB5c/cXMlrc5jocp0nUoCZG9OosttbQ2YskWv02t4w=;
	b=JtAAJKLpFvL9XoHo66UtwBLjhCfEvZpjQLS3B7PDAojqkY6KGq7Re/c+D2FhXngoPMii
	 3+NxKu4NkSwSPO8KWk6h1oZg8ON4IoEPjgjanPh7ZzHQLzXXHkIiXJDqwtyZEx/d1nnZZ
	 wXQkUSkzs+tetF6xZXisTdLdslDT49Fr7Hylf+CSvHgAMlQ8HSFwZ7/IHQA9c8VVQTfHw
	 Nt6Ug0cJF/2Ac+zljd4Kqow55cx4GyuBE2LvEIcES77Z35RuQLEAOXT333G55sS0aRx6q
	 UgKSCYv5n4Hl8HBk2zDrua38hD1Iiws1dpno76rErUzPVVE4GBpooWuu2iKvL6l3r9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yv7u6VNi;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2409B606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 16:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2409B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yv7u6VNi
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1540b4945so710170f8f.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 08:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303045; x=1798907845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yEB5c/cXMlrc5jocp0nUoCZG9OosttbQ2YskWv02t4w=;
        b=Yv7u6VNiBOEBa1HNILLFT4KIQVs0C8oE5Gxze4q/Z/c4Yrn0in4+DL3TODDbko63b8
         dKMq23GWeHsjB/oQ6R1bSD3lPej1Dia1CmBZdJIih2A2KXg8Cgj255a5rHBaCxGeh0KV
         9RvpUboVkFP8JhjN9rJp3mnpXvcZaKoRJXcaK9FkJ0HwEaD78+EGL2jspnWJIbptf9h8
         m87b2B/T4uK1fa94pLKmOtdBia4ULpZ2hDumMiQHKEjgoidEOTgRqANruzk1E2kJiVNu
         00dIBaK5irckkVpI4GOtwvxcVestybxWm0mBKmHpoOZVbQ0b3U3nGDJwV5yqTneZ2+Hc
         60IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303045; x=1798907845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yEB5c/cXMlrc5jocp0nUoCZG9OosttbQ2YskWv02t4w=;
        b=aCQPuHZn6WLXrt5mW3RG0VXUU1UwOGZqQ2RNUlZj5kXzmRP6v638v2IPKIl1HSg/0k
         VEFwsy1g7tEawa7Ctkrt/z7OluAIkc4vS/T/vkCVhKYVGHdaTJvnZi+FnjbnCNlFylC/
         3Hz55c2AYnrlmgxMTWn/qQGjgfkjijjVE6M/1fr5WtXr7jYFpvTpKtczm+Gk2mQv7D4A
         cjrWlx2iUiijwvDWQHaFq2yKHOiAbsTvWv3semObUYptRFo/mD39OrzZ5mUmOCkiSDif
         vu3x/OJcqsOVPsu7j5pTiXT/5l+Y5txYKfj9badlBJ9BwDBjLo3sKyfn7ZHl2Fbi7kCD
         sktw==
X-Gm-Message-State: AB4q+uFy3uX89DAjV/8NcNWVEzUwoKqUGDCaqrwn8sfbwzKJ1FCQMhh4
	XtCY0FD7WCzaP4quI4f3gW9IGnmNnF7pT2DzDPZliIyv5Aop1m4B8+3f
X-Gm-Gg: AZFdTZdJaUklbdXEp56Eh5ekDGApGStrF3lief19Psgof9BIuo3mmmztQwzgrpgxlPP
	IVMmRV2NeKHkn5wHd6X/EG2bKaDbdPPjQtFYTZOkwg8GcS2CORWxTsQA9PyNqf2yCTDc+kF2U3o
	N2Vds5SzAtuhlI4VYSM01SMmdZS8qdZopV5w4awiAM7tyNHhgR2dXGl2/KmQSe1P/XnM5Dr54Lx
	rMogEwIElfuhMPiSCXxA8qWwGbeFyj5l+cqv/tmgJJxQbSj60PsNnw1zYqLzEOTnF9TrGzgjmXc
	+AbP6IYcozI8nTAbtV3sLsxJdi+x0xLuK8Tm0L0ESqZ6Gj2gBmfN8y5fYSS7MjF1JMhFJBZvuSm
	vRP9R4B1IlunhJFhCX9YAVJw8VioC13rkjgqih+bFiFoBzLzhNYmuV9ZJipLnyVs6dcbM0LyJ7x
	Q3FapnMxosnt++UmpMPhCwogj5rXQfRTHrTfZXRzWkb2Q5vJJnSZ/iD2GUaeE25m8Vzc8EtyjdX
	DHlzYIXZd9X7ou6QRCPtpnjGn+t5r+sX50q4DWu0fgtpaj2Fev7Z8H1tYFa3ETi1sEDkaQJtnsR
	frFJ7couzGoylEchgMXwm1ZcpUUS2kpeoULYMwpil6SO9sDIX7PnN6ze7w9PgVMyxSFPCSLXdrX
	ct+pRyW6IwkZoW5brLaCEH+BQx92TpfKdeMDbPl4n4UwiwLSLd3Iov9aczFnxXqJtjaj0GQtDyj
	aIHd4=
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr225659145e9.32.1798303045341;
        Sat, 26 Dec 2026 08:37:25 -0800 (PST)
Received: from kali ([95.86.77.223])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm397203215e9.10.2026.12.26.08.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:37:25 -0800 (PST)
From: Naveh Medalion <naveh.me123@gmail.com>
To: krzk@kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Naveh Medalion <naveh.me123@gmail.com>
Subject: [PATCH net v6] nfc: nci: stop queuing work when unregistering device
Date: Sat, 26 Dec 2026 18:37:10 +0200
Message-ID: <20261226163710.12402-1-naveh.me123@gmail.com>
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
added to cmd_wq, tx_wq, or rx_wq during teardown. Even after
nci_unregister_device() sets NCI_UNREG and nci_close_device() flushes the
workqueues, concurrent callers in nci_send_cmd(), nci_send_data(),
nci_rsp_packet(), nci_core_conn_credits_ntf_packet(), or expiring
cmd_timer/data_timer can still queue work before destroy_workqueue()
runs. Also, nci_cmd_work() and nci_tx_work() can restart cmd_timer and
data_timer after teardown has started.

Add an NCI_DESTROYING flag set under ndev->cmd_q.lock and ndev->tx_q.lock
in nci_unregister_device() after nci_close_device() completes. Check this
flag under the respective lock before queuing cmd_work, tx_work, or
rx_work and before re-arming cmd_timer or data_timer. Finally,
synchronously cancel both timers and work items and purge any remaining
skbs from ndev->cmd_q and ndev->tx_q right before destroying the
workqueues.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Naveh Medalion <naveh.me123@gmail.com>
---
Changes in v6:
- Check NCI_DESTROYING under ndev->tx_q.lock before updating cur_conn_id
  and enqueuing skbs in nci_send_data() and nci_queue_tx_data_frags(),
  freeing the skb(s) and returning -ENODEV on teardown.

Changes in v5:
- Guard the data path (nci_send_data(), nci_core_conn_credits_ntf_packet(),
  nci_data_timer(), and nci_tx_work()) with NCI_DESTROYING under
  ndev->tx_q.lock, and cancel/purge data_timer, tx_work, and tx_q in
  nci_unregister_device().
- Fix whitespace and blank line formatting issues in core.c and rsp.c.
- Fix Closes: URL and sender name consistency.

Changes in v4:
- Fix indentation of nci_send_frame() in nci_cmd_work().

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
 net/nfc/nci/core.c         | 55 +++++++++++++++++++++++++++++++-------
 net/nfc/nci/data.c         | 26 +++++++++++++++---
 net/nfc/nci/ntf.c          |  5 +++-
 net/nfc/nci/rsp.c          |  5 +++-
 5 files changed, 77 insertions(+), 15 deletions(-)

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
index 73e3a9647..e4d9abd29 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -622,18 +622,28 @@ static int nci_close_device(struct nci_dev *ndev)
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
 
 /* NCI data exchange timer function */
 static void nci_data_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, data_timer);
+	unsigned long flags;
 
-	set_bit(NCI_DATA_EXCHANGE_TO, &ndev->flags);
-	queue_work(ndev->rx_wq, &ndev->rx_work);
+	spin_lock_irqsave(&ndev->tx_q.lock, flags);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags)) {
+		set_bit(NCI_DATA_EXCHANGE_TO, &ndev->flags);
+		queue_work(ndev->rx_wq, &ndev->rx_work);
+	}
+	spin_unlock_irqrestore(&ndev->tx_q.lock, flags);
 }
 
 static int nci_dev_up(struct nfc_dev *nfc_dev)
@@ -1329,6 +1339,19 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	spin_lock_irq(&ndev->cmd_q.lock);
+	spin_lock(&ndev->tx_q.lock);
+	set_bit(NCI_DESTROYING, &ndev->flags);
+	spin_unlock(&ndev->tx_q.lock);
+	spin_unlock_irq(&ndev->cmd_q.lock);
+
+	timer_delete_sync(&ndev->cmd_timer);
+	timer_delete_sync(&ndev->data_timer);
+	cancel_work_sync(&ndev->cmd_work);
+	cancel_work_sync(&ndev->tx_work);
+	skb_queue_purge(&ndev->cmd_q);
+	skb_queue_purge(&ndev->tx_q);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1411,8 +1434,15 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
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
@@ -1548,8 +1578,11 @@ static void nci_tx_work(struct work_struct *work)
 
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->data_timer,
-			  jiffies + msecs_to_jiffies(NCI_DATA_TIMEOUT));
+		spin_lock_irq(&ndev->tx_q.lock);
+		if (!test_bit(NCI_DESTROYING, &ndev->flags))
+			mod_timer(&ndev->data_timer,
+				  jiffies + msecs_to_jiffies(NCI_DATA_TIMEOUT));
+		spin_unlock_irq(&ndev->tx_q.lock);
 		kcov_remote_stop();
 	}
 }
@@ -1632,8 +1665,12 @@ static void nci_cmd_work(struct work_struct *work)
 
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		spin_lock_irq(&ndev->cmd_q.lock);
+		if (!test_bit(NCI_DESTROYING, &ndev->flags))
+			mod_timer(&ndev->cmd_timer,
+				  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		spin_unlock_irq(&ndev->cmd_q.lock);
+
 		kcov_remote_stop();
 	}
 }
diff --git a/net/nfc/nci/data.c b/net/nfc/nci/data.c
index 4253edea5..28ae39128 100644
--- a/net/nfc/nci/data.c
+++ b/net/nfc/nci/data.c
@@ -148,6 +148,11 @@ static int nci_queue_tx_data_frags(struct nci_dev *ndev,
 
 	/* queue all fragments atomically */
 	spin_lock_irqsave(&ndev->tx_q.lock, flags);
+	if (test_bit(NCI_DESTROYING, &ndev->flags)) {
+		spin_unlock_irqrestore(&ndev->tx_q.lock, flags);
+		rc = -ENODEV;
+		goto free_exit;
+	}
 
 	while ((skb_frag = __skb_dequeue(&frags_q)) != NULL)
 		__skb_queue_tail(&ndev->tx_q, skb_frag);
@@ -186,7 +191,16 @@ int nci_send_data(struct nci_dev *ndev, __u8 conn_id, struct sk_buff *skb)
 		/* no need to fragment packet */
 		nci_push_data_hdr(ndev, conn_id, skb, NCI_PBF_LAST);
 
-		skb_queue_tail(&ndev->tx_q, skb);
+		spin_lock_irq(&ndev->tx_q.lock);
+		if (test_bit(NCI_DESTROYING, &ndev->flags)) {
+			spin_unlock_irq(&ndev->tx_q.lock);
+			rc = -ENODEV;
+			goto free_exit;
+		}
+		ndev->cur_conn_id = conn_id;
+		__skb_queue_tail(&ndev->tx_q, skb);
+		queue_work(ndev->tx_wq, &ndev->tx_work);
+		spin_unlock_irq(&ndev->tx_q.lock);
 	} else {
 		/* fragment packet and queue the fragments */
 		rc = nci_queue_tx_data_frags(ndev, conn_id, skb);
@@ -194,10 +208,14 @@ int nci_send_data(struct nci_dev *ndev, __u8 conn_id, struct sk_buff *skb)
 			pr_err("failed to fragment tx data packet\n");
 			goto free_exit;
 		}
-	}
 
-	ndev->cur_conn_id = conn_id;
-	queue_work(ndev->tx_wq, &ndev->tx_work);
+		spin_lock_irq(&ndev->tx_q.lock);
+		if (!test_bit(NCI_DESTROYING, &ndev->flags)) {
+			ndev->cur_conn_id = conn_id;
+			queue_work(ndev->tx_wq, &ndev->tx_work);
+		}
+		spin_unlock_irq(&ndev->tx_q.lock);
+	}
 
 	goto exit;
 
diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..39b19a08d 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -91,8 +91,11 @@ static int nci_core_conn_credits_ntf_packet(struct nci_dev *ndev,
 	}
 
 	/* trigger the next tx */
-	if (!skb_queue_empty(&ndev->tx_q))
+	spin_lock_irq(&ndev->tx_q.lock);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags) &&
+	    !skb_queue_empty(&ndev->tx_q))
 		queue_work(ndev->tx_wq, &ndev->tx_work);
+	spin_unlock_irq(&ndev->tx_q.lock);
 
 	return 0;
 }
diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c942..d24646290 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -455,7 +455,10 @@ void nci_rsp_packet(struct nci_dev *ndev, struct sk_buff *skb)
 	kfree_skb(skb);
 
 	/* trigger the next cmd */
+	spin_lock_irq(&ndev->cmd_q.lock);
 	atomic_set(&ndev->cmd_cnt, 1);
-	if (!skb_queue_empty(&ndev->cmd_q))
+	if (!test_bit(NCI_DESTROYING, &ndev->flags) &&
+	    !skb_queue_empty(&ndev->cmd_q))
 		queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	spin_unlock_irq(&ndev->cmd_q.lock);
 }
-- 
2.53.0

