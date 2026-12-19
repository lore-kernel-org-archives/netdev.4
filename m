Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696303;
	b=atD5r4oaQf3qAlApb13tF9QpRWKjMJOvXAo1vjXcsdaaDU2vOT0kQr4tK6LQ9o0FNKgD
	 Vu4vWM0sSI2Y7yvKRDtjAexxB88vdnukwkjdLWdlnXD4sUoe/x5hDT4rXO1cWreP8GPvV
	 S604ld6daesfuj4lxTkkDzp91am+EvqJBtzlwKYgm/fy+dNd/KclJVFTM4uDEeARnCkFY
	 FxCOZhrV3iZpzL4HC/yfhNbbeGtPdjvrgukbo9cLwtYsIqBBl5STlKEgaVocT5mAKXTJX
	 mK149jZ8qPoQtWwJlIsWBheQYLrpOTOcOiT0H4+ApUXTZsU4O6AamCcw8QJTOoAtPWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nfYl9tEPLEhQAwOWHrH3uIfbUz/J4if4UEi8cWqpouo=;
	b=Rog78E1PbI364eX50AUO8Bg08uLPaTl3U6Z61I4MSrV87vytkfELGhBLBhkAWKxJE7vQ
	 AHkbUMyZbUc2qcC+afuiPTmd2h4cX/lfby4Axasn7obbQh2VOl50Q4IQiRbyODW0IICai
	 FEjfqBqZKDmlN/r35tr7lRw7VEtwr+kpYUp+C8VBblPz+EXiKemfuDn2JSH73nODQ4JM7
	 nOkDvYucEK1tjzQFOvs6PdS23J6ZS7G98E56NhYrmWll39dL0VScVfi2BU5S5/F2Z8lcy
	 V0qLlwuXJ0ZGBACnEFDb89AMwVdjXnhKYZLFvj/gBZxu0mueILJKBcZzFYcHDdRpnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsCHde68;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC1B606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC1B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsCHde68
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so21391235e9.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696302; x=1798301102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfYl9tEPLEhQAwOWHrH3uIfbUz/J4if4UEi8cWqpouo=;
        b=gsCHde68Ed+nqLPzB3Iw26W7HDTLVGUhniLEaAc29weL+kUzQabhtYJNtwECU66IHK
         SzH9gla67gGKKfX/x5dLZGooqcgat97b7G/8vslOHRH6v35GxLYt4S7rlYzasfNsg8gY
         llXUz6HLxQqBhc/vw6bzsBowCvh+ygL01OON50VkJKCnHqr1wB+N4uCpWFbYJiMhIuUI
         8m4n2xqs9r+zuTCJmMQeL4Pi369n3oDZA4B4CdZahr/GEgQ3nN+SVRo1djba1ZK0dPOZ
         8DdEK5QGlStGK3Ebde8i3bbeE5RZCYnrhffDMtsJJw6vQzBa+FORQX+NvHYuxEKpmiJP
         B0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696302; x=1798301102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfYl9tEPLEhQAwOWHrH3uIfbUz/J4if4UEi8cWqpouo=;
        b=OSP5UFdwKNmcMWKpgwEcEck18HY3zj3kjYHZZHPimjdJp3oKuBwZ2ZW1Mikj4Dk4W0
         NtxF+p2XmU9jFRSFkkLTNYeyoSyeA9hEO3GyJ4ft6GQgMuHRkWhG2HYpGNsOCvBm/Tkv
         v1Dgm+h7mKd3TlQ6fOJs4lTkm3yCW3OIblkDt9uW+H/N0FiNBXAMWR9qsKb2p9/MbfvL
         XzTm3OgyzvfLzaJsRJlVIJ8NvmFzxbw6EyQyDTwesZEmJz7RxtSZYH2eFORBGofOwdgZ
         T7nI7kRTvakW+9MJxLkJ+dDc4D4HTQtjBGzekXMZZwqyYUVo284bFaIIfIhuWmZtUiFH
         tMMw==
X-Gm-Message-State: AB4q+uH3fsLltJzK4m8Z+QiBPbeCb4VEf06GQv5TiEMLcs0olt5KY6sZ
	V/XAEgI5pDj1tgaBikRolcZMTKJ319NCsNYBWXz7SLRsBai+9mHncMr7
X-Gm-Gg: AZFdTZcX6iRMDLvE3nAk7GCskg2hKL82raV5ppgy5vyOqqxPdCXm7bWfsxthtVK4LJq
	rxiTT49D2QR2dMmDkbcH62YqQ62gMvvu7nrC/vDWEk3VHik6fd81V2ZEcWnPUUGkASHSePYNDtl
	SXJKTS3KtzM6N+VZ7M2DiWXIgXGugpGZa0FV1LloFFUwXijS9xRQAv8rkzgr8qzuyieZRYZyV/a
	PdG1yvOvYx9QHuNe6+xzEvvFNCX+hUYyKb4N2kU4w8eq88+KHLKVP8lPK3ao2VM/T9BxE/HBLQH
	peWYq2g1AO4GfAeiRfW8jHvNuOaztm32j1hcb2uNZix9kYhXTbIjOehkgRfTpvN3HW3JjTukJF2
	4PL5kkLlG1Uz2DQ1eHYtM42GFixnY6aoVBQNZAKMKFs9qOOIBZ2VXveqBQcYrZMRMRWVYktFJzi
	ZJ8OJIrZXxCtaCfBC7X2YNB+Sp3wWO8g85pp+APT9nEzE78EKHrWuy111q5pcaaiFVsN/rvzKaT
	0H0AAXNT/6DT0w26Vvdt+O7WrlPFT6Y8LUc9bOYQU6b5Ey0MV6s3qk6Ne69Whj304l1Ds75Pqs3
	TWKizhYTmsWdKe2DR4Sh393DtAFFhyaPUi5l2MOIyBj/oRggJCwzKPFrSm0u9omI7mtOiOPgOb2
	39kBjQF+P30u5oFg/fwRVrdBlKrSn9EB+S3Mzgafr5JRa7o0oOmRvySAtuvQqDrQmJGhBmSy9Mk
	ZYTch1
X-Received: by 2002:a05:600c:1d02:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdb2569145mr33964135e9.35.1797696301478;
        Sat, 19 Dec 2026 08:05:01 -0800 (PST)
Received: from kali ([95.86.64.115])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm73820765e9.15.2026.12.19.08.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:05:01 -0800 (PST)
From: Nave <naveh.me123@gmail.com>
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
	Nave <naveh.me123@gmail.com>
Subject: [PATCH net v4] nfc: nci: stop queuing cmd_work when unregistering device
Date: Sat, 19 Dec 2026 18:04:39 +0200
Message-ID: <20261219160440.10945-1-naveh.me123@gmail.com>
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
Changes in v4:
- Fix indentation of nci_send_frame() in nci_cmd_work().

---
Changes in v4:
- Fix indentation of nci_send_frame() in nci_cmd_work().
---
 include/net/nfc/nci_core.h |  1 +
 net/nfc/nci/core.c         | 36 ++++++++++++++++++++++++++++++------
 net/nfc/nci/rsp.c          |  6 +++++-
 3 files changed, 36 insertions(+), 7 deletions(-)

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
index 73e3a9647..c1a9d393c 100644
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
 
+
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
diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c942..e0250bee7 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -455,7 +455,11 @@ void nci_rsp_packet(struct nci_dev *ndev, struct sk_buff *skb)
 	kfree_skb(skb);
 
 	/* trigger the next cmd */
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

