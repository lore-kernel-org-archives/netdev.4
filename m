Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278307;
	b=xynHCTU0/BYnfZVS9ZvznYwDtalzMs8j1aELAzkvzCpCcitPXYgYSg+ie4ZM5qpMeWkp
	 BCtidJCkP0B+2bLvI0RucElnF4BHYnFhVD5djIrpRPxE8hhGXXiSxasEVhoD+HHzzJNfG
	 AQFDFBpVea1L8Xg0MefDJu25PDj2kjgk3PIn57HIxCU1AJRlHWfUfh0iqwBtDikeUsr6j
	 LZMz29tfJw/4Owg/K2VYw4mkIsKsGwMdZIFgUqUoRh3e/Z3quuMUyOL/ff1q6i+QyOtwZ
	 d1EeNVFQNp1zmTHoi4dRPDsdXXA31Nz0nJUfLBpjxY6vHgmUNvJ6q5Zqz/8f+e/jj6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RNaEmCsDP2dbwQ7n9w6HUCPahvHsQ/8p/2tu7oJM3o8=;
	b=qX5b0FEIKRH50WZflAIuyAwJadYH8t1xZuKaDuzaAMghR8x4R2l7ys9+F31pYBE3I8mf
	 MO+AElMQmQLGuReBeIB7IOMkh/F/Lw6/3BF9NMQj3mq3SRprLt0WqmjmEF3Esu9W20qoI
	 YSh+JZhLgJrtpUOwU4qkjyZf10D33h5NQDf+jXOiJKk4gPjLLK90r+zj3OOL/sPML7J/L
	 eyoMGHvHY03v273/B0G3IKXEya7WwDPcsRX6WoGMCM+roIe3a83IPfQY0l7nrJkgHygHB
	 5TWpF+WWSy1pp+vW2RXbI6KzNSIXTOPEt8n5GRg3XZj7vx3xWDma05YFXeyiLmaDjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s59Xsg9u;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04331606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04331606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s59Xsg9u
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so189625e9.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278305; x=1797883105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RNaEmCsDP2dbwQ7n9w6HUCPahvHsQ/8p/2tu7oJM3o8=;
        b=s59Xsg9uWFO0xIIpeWgptzEpN0mFM54+pKmLQBLxmKllGw/SMvV8uGZ4sDrhr7E8v/
         T0sXHchG9tmScMwE8266Pgq6PERXC5f2YUY1mNDcxQ+AaDe+W4OKeXaQ9GsetSZy5qrD
         6OHqvDHstoGS5qXfiXMA1UvEhlriSqljAQQZBGovV/1hztMqbQQ1gA4SERasymN3gxlW
         SHN4eh6uza0oarJ3Tk8S2vEay5PS1on+ZvC/D4mqDEc6XHsKCAdHjmV0g2vIDT1jHeFm
         tDhaktmDej8+/6bsYXThtoHhwM/7K9AoIOXSY+gZcSw7G4UBQG4GwqpNiR5XEQqVImTe
         GpAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278305; x=1797883105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNaEmCsDP2dbwQ7n9w6HUCPahvHsQ/8p/2tu7oJM3o8=;
        b=TDfVD4Ief8c5zBYDVLFCXgNumpBkv0EXCxKhejczvVI5WeJC2cJmFViG9C/iYg5Rct
         hUi7pHM4YsQcmNwJNWpvjhcQm6bQhl3BwKzK43cxpxzIgZS6n8PGlFcwbUKfGDFhF4Qh
         hZOjAZZHNf26GlOaCOhLCEZLj7WUyPRb6j4A6sYdLjK1QY7mz1buF00zPoIhC6rs87aY
         5KWnIxDk/+FBymeq4vCJfEqZkH1kL5r2QRV45ilbtKChqMfqAnZGm+BWvFFcSdoUvBbz
         QMwxzm5K+5A5l+gAVqYe4CLKhp6G/3yqSefRbfhjjqdt61rdttOwJw+jTuDtsqP87BZk
         ArMQ==
X-Gm-Message-State: APuU4Z8qGjorGzByHJDcRQhex6SqWRtAqVVxWtNZSLeMcJcbSQQOWGfU
	EteQprP8askvh1MCc86/ppvqyfHZaWPRaugQLPwXGkhQYOrTKS+ywQLC/3M6O7VAQSY=
X-Gm-Gg: AZFdTZf1cAQG/qSMLnypSvSXU6YL6i3Cwu2amPIY4pJ5VvqJ1RX7z2TpBnMKgSGUy6m
	Ds9NCxe9xHgJr0wUbGAtcJeOxMDNRXv3D/Yfxfy9/LcJFrCSViIqKIZC2RDW2i68wAnlzXjIBH0
	vJii1gsg0kc7EjNx8fi9qAIh/DMaFWuDcJHfin5VYpq/BhiMfx9YH2AEg7ziukX0YQAMX6RcE6q
	0nL2mtuc1cYmaJtPkj4WaeXFWXlF53nb49mQZeg93/txYra6rfLNB2GrH64Ik/vxft69kb8ky9I
	YPeSWqSgPTGqaOITtgh97jBRbYmW7Cbd6fy+Fhj7/tWu4IVyvBgZ3xX5UshGvakgDbMqEJ4qTh+
	2GGrTOeG86GtwpQ4WExzBnTi+/C8Az0gG6UPK/2Zf+LLqgw4GZ5Een8J2T9trC9LjLpdWwfT0sH
	HYg846fllBwB2R5MeBaID9wDQUPKRgktqNSozl0w6VkMavIqWMoRkDNGU2Ai4OFXe+Nm/TJqfYS
	oOzXqEKfTMzCB7rszH3N6XIqfT9slcAIieMuUZ/ZjwUqzjsKiYLD4I45IGCJ43QFjUK5w5nd87p
	NmaeKF+3dtoPl/8YOHQRY/h8R/m0/VxUQCohaPucAokNAu/kqBETib6S8bFAZVSKuW3/+5EXTcS
	k+y45t0JJLWZpyGrJk9W1civh4f3KEbeq2QXKrUfcMvDQbKj6Op7gyvt0
X-Received: by 2002:a05:600c:83c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc368cadf5mr119375915e9.33.1797278305261;
        Mon, 14 Dec 2026 11:58:25 -0800 (PST)
Received: from kali ([95.86.84.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043ac881sm65762f8f.36.2026.12.14.11.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:58:24 -0800 (PST)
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
Subject: [PATCH] nfc: nci: stop queuing cmd_work when unregistering device
Date: Mon, 14 Dec 2026 21:57:37 +0200
Message-ID: <20261214195737.105090-1-naveh.me123@gmail.com>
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
NCI_UNREG and nci_close_device() flushes cmd_wq, another thread calling
nci_send_cmd() or an expiring nci_cmd_timer can still queue cmd_work
before destroy_workqueue(ndev->cmd_wq) runs. Also, nci_cmd_work() can
restart cmd_timer after the device is already closing.

To fix this, check that NCI_UNREG is not set and the device is active
(NCI_UP or NCI_INIT) in nci_send_cmd(), nci_cmd_timer(), and before
restarting cmd_timer in nci_cmd_work(). Finally, cancel cmd_timer and
cmd_work in nci_unregister_device() right before destroying cmd_wq.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Nave <naveh.me123@gmail.com>
---
 net/nfc/nci/core.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..a0a404e34 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -623,6 +623,10 @@ static void nci_cmd_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, cmd_timer);
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) && !test_bit(NCI_INIT, &ndev->flags)))
+		return;
+
 	atomic_set(&ndev->cmd_cnt, 1);
 	queue_work(ndev->cmd_wq, &ndev->cmd_work);
 }
@@ -1329,6 +1333,9 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	timer_delete_sync(&ndev->cmd_timer);
+	cancel_work_sync(&ndev->cmd_work);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1392,6 +1399,10 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
 	struct nci_ctrl_hdr *hdr;
 	struct sk_buff *skb;
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) && !test_bit(NCI_INIT, &ndev->flags)))
+		return -ENODEV;
+
 	pr_debug("opcode 0x%x, plen %d\n", opcode, plen);
 
 	skb = nci_skb_alloc(ndev, (NCI_CTRL_HDR_SIZE + plen), GFP_KERNEL);
@@ -1632,8 +1643,9 @@ static void nci_cmd_work(struct work_struct *work)
 
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		if (!test_bit(NCI_UNREG, &ndev->flags) &&
+		    (test_bit(NCI_UP, &ndev->flags) || test_bit(NCI_INIT, &ndev->flags)))
+			mod_timer(&ndev->cmd_timer, jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
 		kcov_remote_stop();
 	}
 }
-- 
2.53.0

