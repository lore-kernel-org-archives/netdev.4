Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125098;
	b=dadx8bY2Q7ZbUsfKUKNL/2fj79cf5BM3WtR77SCkkdE+CrRXq1fELy35emr/sdMmWIRp
	 SAYUWa5I5MVQf20NfU0MwUTEx198fTBy0hBdAd77MhRy3cgc0vz29gnWRp30HghjdyEpY
	 r3h2X+cukZSlP7b7gSzhV0p5pPNZ2dsyWpX54zI8Qc69fvdYYX4joTejqneEpuRpP8Grc
	 e/vt16eLtWhTW+N3dycTLCtyWpp+Nt0hQpJoHvJpvqN2q3hPx+taz4BiUUo/w+/VDLmbv
	 c4aIV06fkHQRRbDafVLAWWHtVqiJQEZ13JQQMTGaqPnwko4e2ju8ODUhm9xkX+/Hqrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BtlNzjd2eECPOHKw1T3xZXfj+xXd6wuHaImhMKIe4zY=;
	b=ado4Nmr8PLBpaCiF78GUdPweTkzecIFeu26SlNYf8gk6iH9tHkxxllS25LBiGQ5nfhvq
	 fGmLyME2g4MIXUoEvFn+dLnUWcjAFH0k4/usL/BOba6MKaxD107sStMU693q6juXpeYBu
	 rBH/gZK8l7rvVU1ieFu8smTNOHJGqOsTUm8LPsKm7XkG12SdpZgoKjMaeBq3D1u5DAyH0
	 7eJg9FWjjoz/H4HZ3lmtJ2gnYAv6Pr/B3pRpyhMewx2Bj1DiBvnIO2T5ToVWGCFO6g8cd
	 0zoeXIOJJhwuC0+akfrlANWxEhx2chImOsGgOD/g2zbK+le2fM2z0JAR8FUGDkaU8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTVk7fAk;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BA5606A690
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BA5606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTVk7fAk
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1296844f8f.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125096; x=1798729896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BtlNzjd2eECPOHKw1T3xZXfj+xXd6wuHaImhMKIe4zY=;
        b=MTVk7fAkcSOY+dW8NAoeRgz0JQDYMLKSXq/7wdR/sldTN5ddE/rJr1VMBBCiC0+ROk
         TQO69YeHpzY7tfLZsgle2wksJLic6EYxjBZawflxqCBSC5dT9tJ4CYikRjej5kyKE7TU
         Hd+tScniaY/8D0z5LMQZtqyE/PT2yGU4rcQpkhbZSCgP+OCrx6KrtViSSeLDHTfmMGNE
         hpigQvaD8LIhTqWv2y4vd3HI+NqEiR7VlsfhZ7HisxkUtRTuToDqy6MvpuIqc0PJdWBS
         0mM1PIt5hfbrkFgqJWVkgvK97hljAEbxrjuwtpBwI+F6G/zo4kzMUWsStuxSqbi3eTil
         HU0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125096; x=1798729896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BtlNzjd2eECPOHKw1T3xZXfj+xXd6wuHaImhMKIe4zY=;
        b=e40r3htK6/9Kjo2sL7zmev4LDJQ6Rw3ryXDTNDVMmgzotlB0EXtpfmYTdHmDcdSRt4
         IoVypwrVnBpI+Ms+41D782UBtbidWSo3r5MkB0gjQwoArVYDwfSTOaxpTtefOk10xmEj
         af73gGGoprb5fVNEjcaoKq66vbcFL33EpfrFswWdxEGgE1adVWaQOZSQZn/XFjQdp+Bo
         BGLF/4d26aKF0UboEUpsZ2DG3yyRiTF7b/i+2hXebXzjhlza5fwNCIi26/4ZeDsMelqE
         xa5g3EctOg6mbluZh5UJuNxOVhunb4kjte+cC5sB+1t01zAur7yczvmQPYVCzpP+6+SW
         ZYDQ==
X-Gm-Message-State: AB4q+uGrl+QNraOYAlhd9lMm104KeBwP7a8bad3w6PhwcEXIlzSXw0uP
	JCbeOChzIn3PQKsTU9/bM6m0Z1b1SxUAgqHKPSh/PEB7NXMrOmptQTck
X-Gm-Gg: AZFdTZce2Tk0dTl57zvNjzCcZW8wfhtUekNpmxw//6XbO3xE3xAYYZqLRMQJthuvEVX
	deW/7kFXgslbkm5reyPIc8wLiLB9sOuX+Jukcn5/Q4Gd/SaBIzPz0Iie+1lY/PuobHHIxe3V4qP
	wDlM5R1ihWj/chwGQAREmHuPRF6FGsJ4DdSs7wEE5NbwHxHKX5+KEzunr6Jx54fpqaxG3Yt/fzv
	i+393wqLixIaoalqZMM9zWmVgk63+jZK8vd+LUg8yHr4AwTCEc+Dn29gBc3yL23ibaDxw9/vfSr
	hn/2pySAAmQrOaos+gOH2CGOWpVqVJgYgaVg1JJ17VFNqq5XVOupXLwzUIBC9jljxndc87fPQgX
	JvWM8mPBAvhVNNOI2gZbeE2XsU3EHoKfuwS0Vj8xJaCCXUUen1DGLFUe610TmZ+gsanHISeVxIk
	6Br+33luQC/ospBRl7vKgLHynsVzyTiTn/2KYEoraMfjlfsmujZAzNqzV0UeF/t0HSl+Nsd5LP7
	JBFW5XO+sommTIn9GvL8EoiVGnFS9r+eU8FrGqb+oo8f2YjanARDyqZx1bDIlk6tqHKzokXfQKX
	UtGkEf0txJXmSMeMRveQxfQmmJzhtdboCtzf6kNLjY5FABU27n5aX2wTX455zaSWPPi3yW0kcf4
	NNm6SODJG7tJczdYZawSsdJpEiredN+lsmbnMQMoQ+JbJpUZdsJtaFrLq7I2r/8FsV7Sd39UYfd
	0syJ4=
X-Received: by 2002:a05:6000:2384:b0:4ef:fae8:75bd with SMTP id ffacd0b85a97d-4effbcc95e7mr15486668f8f.34.1798125095763;
        Thu, 24 Dec 2026 07:11:35 -0800 (PST)
Received: from kali ([95.86.77.223])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm11575550f8f.11.2026.12.24.07.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:35 -0800 (PST)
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
Subject: [PATCH net v5] nfc: nci: stop queuing work when unregistering device
Date: Thu, 24 Dec 2026 17:11:04 +0200
Message-ID: <20261224151104.21180-1-naveh.me123@gmail.com>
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
 net/nfc/nci/data.c         |  5 +++-
 net/nfc/nci/ntf.c          |  5 +++-
 net/nfc/nci/rsp.c          |  5 +++-
 5 files changed, 59 insertions(+), 12 deletions(-)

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
index 4253edea5..1527a3a72 100644
--- a/net/nfc/nci/data.c
+++ b/net/nfc/nci/data.c
@@ -197,7 +197,10 @@ int nci_send_data(struct nci_dev *ndev, __u8 conn_id, struct sk_buff *skb)
 	}
 
 	ndev->cur_conn_id = conn_id;
-	queue_work(ndev->tx_wq, &ndev->tx_work);
+	spin_lock_irq(&ndev->tx_q.lock);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags))
+		queue_work(ndev->tx_wq, &ndev->tx_work);
+	spin_unlock_irq(&ndev->tx_q.lock);
 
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

