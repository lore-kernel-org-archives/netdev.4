Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474097;
	b=ipCNGgBvCws2EySTIjVNBQavFtMotw6M19/3kC/8q5PqhWakYnp3TNzCuJjWaVcYUS6j
	 pINbLCqUwrv35QviiyLvO2h043bt5emm7nNP3gDpZ4S4rzuiJup2zmc+mm3DiHg0BiSmO
	 kXQh7ICUEi5KqVI/SXFQdQjlRvpAuZ4pVbhJgi+jZC1bMZGJXel4ey+jXuEYIxy4EW8KB
	 sIAclIxvL0piCQQKlMyQJbHeFY0OzwAemFusv1g8yXwH4oHlYH2puSki/ErzCPZJwtkQK
	 8oW1OUtfYDvQjXVPhHAeWBZTzpEkN/Ts+MdViId8FvBJ8fc6UEMZ1zET4RnftkyzwDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Zz3urrK50hYNrlw5Ruot5zfZqd9i8zxRRfC7e2JDr44=;
	b=tJA40SXZZO4ab5x+1D0kgCdzQ6cHWmEhPNhdfpVn1NW4wxBwGgYTEKYRCr/QAHBjUi7b
	 ws9KNsl4b8MQ8vt+KclcfWTHToZ80OVh81XCVeVRnBOLQCQD9/LJsVV4iwNFl9KkKuM3a
	 nCb4gPkkpGP0QAIjQvp5reIwMGc506/HsqQRsQzgkgrySYQjfehOYLajH2vglSC2iQ13o
	 cBMmNiji1TITFVicZxIFILppcrkAA/qIZCKczD8izlEAZ7ULXzenx5ujVyPkAVvYfRr/b
	 CS5KPu2N6LhLQxwZX6D7V8+zBTD/MduULXNEMyTV8av/vpbxbLsiD+Wl/WfUxVDXQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eI6Ya4u1;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18E4606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eI6Ya4u1
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3476220f8f.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474095; x=1799078895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zz3urrK50hYNrlw5Ruot5zfZqd9i8zxRRfC7e2JDr44=;
        b=eI6Ya4u1h2jev7ZncWmXNUtYzSJpGFV0qjHExvwEfsMBYddTF+M0LU+UQtbSZ8se/T
         0YzceT1qc4g3Ym0Vbkbt8W8eBZWdiTOcvTbJlD4/oJg4HtHj8BlSi6peatD/RlT1poIP
         zVgatlrQnBe/B9nwa5UPqdOGva1p/WttoS9qxxG64s9GLNutdCpBQLwISdRqwjFpI2cb
         u7dI08Kjc9GNdV57LvP70OPWESo43RWpUOhxZ2YRrWHtf78eud+e822BleVri5M7pSom
         MrAqDQs1wKUfrCtIdz+z6klhA39AUlSaoZgexPV5Pxrpt0TreNO7dXj7g6e7KWlIu0eI
         ZMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474095; x=1799078895;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zz3urrK50hYNrlw5Ruot5zfZqd9i8zxRRfC7e2JDr44=;
        b=dMXzsQzZzOry0b7qpt7qydCvqo88gqtaY51XNXxCBkdIZfbLeq3kxhK95YLVvqGaxZ
         RzhT0QddMVekafTvO/zu9/gZCOwspJTTjUABUgWxP62bZtCDZrCWQ64ufzetnxjHs+oM
         CycV0c7FzhKizDj5sNEm3FER89PD8n2zspu+jhSyg6pUkDumbhwpTn5Pym+aTQzu6Jv5
         rk6G2K8Q1SIk4ufv5Yrci/VdxXvPFSXhZhWVNWLeD3vVTGSYEJVWEE8hyIenmCB6UhdD
         +ONWm9UyYr6JMmXc2COgfjt68zdqaZt7nEu0a+Cr7vApY6Hxv/xg7G0ujfgrGjnjtZNs
         Cv6Q==
X-Gm-Message-State: AB4q+uGTnSaaPHYEg8UC2GpbsEcbrDpfwQLzz/N8TwvwmuiA/VJjyOp4
	RLpHK0DzoFvjMsNR7NK8xi1T2mQmz5b2KxhdQcGL33mm5JJP0sV4fp45
X-Gm-Gg: AZFdTZfcugPpkJ/c3U4hVxsRUAPVxkXmLYGKHEwUSYJ4EaWgDnpXWSOAk+6OoSq3KrL
	PrJ9ceqLRKqHNN9Cxe2jY3I1IWRa+sAuPvtGjxTvIm2uxJeXiR+laDtu27l5qqTN9wFHGpRpR6M
	Wl6aqcCs1D8YinEfUXBMS+ALJ8na/WHIKyq5zElJArGvek7O2PdZajjH6rqNfBxSIW8ZTfdCR/j
	rLXMKtErn9Zi2nmEtFFEnbq5aRzEMsveyZE7boT/wCdGKIynNGt6dQvJePb+Zc2e3Tpc1rPFX3w
	D5cso3CaYTfpt561GB5NQTia6u0lpgllhMFKfDaTH+us0XUBeXXjEkxoqA021pTlWJN5N8HuEUd
	wEWFyTwkgQibxegsoW5/w1w9Fek1iBqqJOzuZtUn4rASx9gAx8WwYXti5WvXq+jA45vt34pK9JU
	I7LKrmuLPWHFRnWoMi7mwS0oVJT+OZBoB+fCjj6co2579y0dVIM4cY7szjbwo5FBZjwDZUqCsaO
	EAjYbpmIodQOGq/9ADBQ0+9A42NxZOYEK/Xq5zRVln5qBT4eZUBHWhpqHAL3bljNCoPy3yl6d+r
	X0xJqmecSdFXrWQ+HlOCMazJKOAV3CJj/JvAlCKVAexOn/4Vv4gu7vxeZ7AOqlYWd+A1wGP4isQ
	gS2I+FLrW4Z8SRzszmET43WSRvYfEtm2N0ZhF4X0pTr8/m9liRaF5j4QJnvrRUbikmSYR
X-Received: by 2002:a05:6000:2b85:b0:4ef:e29:396e with SMTP id ffacd0b85a97d-4effb7a6a97mr19346386f8f.6.1798474095119;
        Mon, 28 Dec 2026 08:08:15 -0800 (PST)
Received: from kali ([188.64.207.55])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm53357140f8f.24.2026.12.28.08.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:08:14 -0800 (PST)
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
Subject: [PATCH net v7] nfc: nci: stop queuing work when unregistering device
Date: Mon, 28 Dec 2026 18:07:51 +0200
Message-ID: <20261228160751.17176-1-naveh.me123@gmail.com>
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
added to cmd_wq, tx_wq, rx_wq, or hci_dev->msg_rx_work during teardown.
Even after nci_unregister_device() sets NCI_UNREG and nci_close_device()
flushes the workqueues, concurrent callers in nci_send_cmd(),
nci_send_data(), nci_recv_frame(), nci_rsp_packet(),
nci_core_conn_credits_ntf_packet(), nci_hci_data_received_cb(), or
expiring cmd_timer/data_timer can still queue work before
destroy_workqueue() runs. Also, nci_cmd_work() and nci_tx_work() can
restart cmd_timer and data_timer after teardown has started.

Add an NCI_DESTROYING flag set in nci_unregister_device() after
nci_close_device() completes, followed by lock/unlock barriers on
cmd_q.lock, tx_q.lock, rx_q.lock, and hci_dev->msg_rx_queue.lock. Check
this flag under the respective lock before queuing cmd_work, tx_work, or
rx_work, before scheduling hci_dev->msg_rx_work, and before re-arming
cmd_timer or data_timer. Finally, synchronously cancel both timers, all
work items (including hci_dev->msg_rx_work), and purge any remaining skbs
before destroying the workqueues.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Naveh Medalion <naveh.me123@gmail.com>
---
Changes in v7:
- Avoid nesting tx_q.lock inside cmd_q.lock in nci_unregister_device() to
  prevent lockdep recursive locking warnings across sk_buff_head queues.
- Guard queuing rx_work in nci_recv_frame() and nci_data_timer() under
  ndev->rx_q.lock, and guard scheduling hci_dev->msg_rx_work under
  ndev->hci_dev->msg_rx_queue.lock in nci_hci_data_received_cb().
- Synchronously cancel rx_work and hci_dev->msg_rx_work and purge all
  remaining skb queues in nci_unregister_device().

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
 net/nfc/nci/core.c         | 78 +++++++++++++++++++++++++++++++++-----
 net/nfc/nci/data.c         | 26 +++++++++++--
 net/nfc/nci/hci.c          |  9 ++++-
 net/nfc/nci/ntf.c          |  5 ++-
 net/nfc/nci/rsp.c          |  5 ++-
 6 files changed, 107 insertions(+), 17 deletions(-)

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
index 73e3a9647..8c5e3a860 100644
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
+	spin_lock_irqsave(&ndev->rx_q.lock, flags);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags)) {
+		set_bit(NCI_DATA_EXCHANGE_TO, &ndev->flags);
+		queue_work(ndev->rx_wq, &ndev->rx_work);
+	}
+	spin_unlock_irqrestore(&ndev->rx_q.lock, flags);
 }
 
 static int nci_dev_up(struct nfc_dev *nfc_dev)
@@ -1329,6 +1339,33 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	set_bit(NCI_DESTROYING, &ndev->flags);
+
+	spin_lock_irq(&ndev->cmd_q.lock);
+	spin_unlock_irq(&ndev->cmd_q.lock);
+
+	spin_lock_irq(&ndev->tx_q.lock);
+	spin_unlock_irq(&ndev->tx_q.lock);
+
+	spin_lock_irq(&ndev->rx_q.lock);
+	spin_unlock_irq(&ndev->rx_q.lock);
+
+	timer_delete_sync(&ndev->cmd_timer);
+	timer_delete_sync(&ndev->data_timer);
+	cancel_work_sync(&ndev->cmd_work);
+	cancel_work_sync(&ndev->tx_work);
+	cancel_work_sync(&ndev->rx_work);
+	if (ndev->hci_dev) {
+		spin_lock_irq(&ndev->hci_dev->msg_rx_queue.lock);
+		spin_unlock_irq(&ndev->hci_dev->msg_rx_queue.lock);
+		cancel_work_sync(&ndev->hci_dev->msg_rx_work);
+		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
+	}
+	skb_queue_purge(&ndev->cmd_q);
+	skb_queue_purge(&ndev->tx_q);
+	skb_queue_purge(&ndev->rx_q);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1359,8 +1396,15 @@ int nci_recv_frame(struct nci_dev *ndev, struct sk_buff *skb)
 	}
 
 	/* Queue frame for rx worker thread */
-	skb_queue_tail(&ndev->rx_q, skb);
+	spin_lock_irq(&ndev->rx_q.lock);
+	if (test_bit(NCI_DESTROYING, &ndev->flags)) {
+		spin_unlock_irq(&ndev->rx_q.lock);
+		kfree_skb(skb);
+		return -ENODEV;
+	}
+	__skb_queue_tail(&ndev->rx_q, skb);
 	queue_work(ndev->rx_wq, &ndev->rx_work);
+	spin_unlock_irq(&ndev->rx_q.lock);
 
 	return 0;
 }
@@ -1411,8 +1455,15 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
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
@@ -1548,8 +1599,11 @@ static void nci_tx_work(struct work_struct *work)
 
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
@@ -1632,8 +1686,12 @@ static void nci_cmd_work(struct work_struct *work)
 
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
 
diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index c03e8a0bd..2a6471a6a 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -500,8 +500,15 @@ void nci_hci_data_received_cb(void *context,
 		nci_hci_hcp_message_rx(ndev, pipe, type,
 				       NCI_STATUS_OK, hcp_skb);
 	} else {
-		skb_queue_tail(&ndev->hci_dev->msg_rx_queue, hcp_skb);
+		spin_lock_irq(&ndev->hci_dev->msg_rx_queue.lock);
+		if (test_bit(NCI_DESTROYING, &ndev->flags)) {
+			spin_unlock_irq(&ndev->hci_dev->msg_rx_queue.lock);
+			kfree_skb(hcp_skb);
+			return;
+		}
+		__skb_queue_tail(&ndev->hci_dev->msg_rx_queue, hcp_skb);
 		schedule_work(&ndev->hci_dev->msg_rx_work);
+		spin_unlock_irq(&ndev->hci_dev->msg_rx_queue.lock);
 	}
 }
 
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

