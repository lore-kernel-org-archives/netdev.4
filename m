Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282641;
	b=ewxJp2FU8gKxb47LI7xFzrHmkGarRtXAu8BRg63gKi8t6MyJgzqQyqi/+j1k9VxSDPE7
	 WZCQIoYA5mNX1NhxsXRMMY0qvzLTiXSL2CmPHgbaG4cAKRMpE6HhLZ1fSxuONjKKEDO8h
	 mw6H1D+VdJXKz5Rv+GQicFQ6gN0ej3SvWHfM59qZigR9MKuGNDYEXD4QWcH0x5zg3jTcb
	 AojqT6vIfgxL2O/Oy/bdz8MDEG/5iHQZ5+jZBK2BE3VOgD3xZohE5XPJsBgjXCeMd8mzL
	 N2sKut7SuTEjvsueRR/m1rWM8OD98iorTdR1xe+4T8vlhphfXtu2sq3QsUqCROw93xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
	b=pGFhUj2TTjq5FoZgo8vV4uev3WuHJ33xCm57Ht1tsjJeW80TfGSKHZBLztwSE+Ng479g
	 vU8cPrR8G6NlUdl/jvIiGcSzcM0eb5XATtuatnXUBHBqmWZ1+Wf6hqHGCcLAkd23eNflz
	 Lza9VeYpIAnBcVNx6WpYNNQ8aL+u1RD/g3/YQni0m0kDfkFa4I3S0zkLip0Cd4Uv4pc9U
	 h4VARF4skrvKSLshQfV2W31DkDutX9KHzTA2L4V9jnHnOV/EVsyZdKvg+0LohcKmNp/jK
	 0ASdavQZs1USg7rsnS0IKr1RaXC0mEqgGloykJpsU755lEXGRVuWUXudImbHxxZGL5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmz+1AI0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D149606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D149606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmz+1AI0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso713715e9.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282639; x=1797887439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
        b=vmz+1AI0zgmHAKa5f9tdB2ccp/28/4Nk8v3bofmlazABXLvrVOVW4G2iyxRxfB/Qin
         rrXgX6omV4UuAsQ6oSrxUIDUSanC2w8n0/AtORKzNNMidQ2J181Jx2ZTUKMtbLgYO0jD
         069oC5gaVALaLfh3M/yf0LadDOCM2dFH01cyuw1zPDds+DGRFo3WTN8dBetmUkfFU4v8
         5H7es0mNZe8W03J/jm9RjJaTSeOwD/mbiBnLNoqP+iYdw/fwEfPyIvl8TnyP2K6eP39w
         wL214e32hfJaW3dyOnHScpEscmtirgj9sPRjo/Bov3zKusop82nkfHji6cDxvKz0JDUX
         XYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282639; x=1797887439;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
        b=r93abCAcpja32ovTcOXUqAzjLG133tcUiBTVqYwiTtifc73NEVe1bRfljC1vlj+zs6
         7WTHjiDO8lpC95SFzcgXJp84mToVblbMjrHV3aLNPYZJH75b6kInLpOkmyoaZmLMUjEd
         dqvQjfjVuqSQ0Okxwu2HnmQ2r9AX9SSeE7l0eABgjmTHv5Gs3+yLbW9k2mMOvdbfLwni
         97rsAJ76SPZqPXwUAiveK5KTjjtEMq8AlyfiJfMmI73THpBGR+OSqont4jxK4DvmGJXO
         usVFhNGTFo+Y/62G1BrWmWkI3foFwGfdx5FP6jhEYGOxicEAA35fyDKYgybipZl+SiF/
         qyvg==
X-Gm-Message-State: APuU4Z8fH2MvXi1NS/2yfBRkNZTwPF41hLoPtm3zLpIFGcIRuljvgqLg
	JjoGzC/dPG6ie0Q0rI9FxI4pBcbSvziClhT4Ynt196ZrCsab9HOKBvwR
X-Gm-Gg: AZFdTZfmp3drIjSk5EjhdJUH5n3y5A//vpVe/XQx+UV/3mz9oG0OSIzrZf4aMkTcB1a
	6E4bYEAP2qwwX5bgx6VhVZl21JAYvYrZ8qtpKkVtUhrQZP0BT6E+TNuK3wLZqS2Fopi9Gv4ZmSD
	TmNWuq69h5ey0XcRMUAM8eavd3mjTyBollqBxUfbAzHcrZMdkMNBRu/7ZgsQl1V1lab381GOWI/
	phWfxRJGKuqT1wd4rmHyc1V4USrJ2Yux37ad75rNZwR+4wgvCqK5jj2O1pJKC8I5/PmcJNqtMDf
	s0hTeVbIYdurDZG1wulN8Ib+JEC3zr7vO272kInqq3gZofYr+ytfcfFNW65eoWKJQGG90NQwLf8
	m2Xvc/hqilnKpsvGdrZfAXMvTsQ8xUSJrbWuJ98CFusFd8kjHv6auZqwanEfs5qPpRG+Odz0gBS
	FDZCYh8REifBsnh4KXecu7bUeb8a30gnH+3gfwHUv+ft3sjw2UwzlEtpdoxqQMwMmEq8G47+D3G
	c/fJzZswxwAUItpji3v9coUH0jmn4mNPhEpOEnQ2nlpSCQXzu7OtZPvPRHCcygznLqF54ZpCask
	fxJ+mfPiLj3oM28h+KI7PESgCcVke/lM9RI6lyIpN0962WU0TnH49L4NhQXX0K+FTgZOhe47wEw
	NCCno0zBtLMrh1wFfRvLGBIdgg32NPbl1Ww0xgLwHyhlMF0E9Q+txnbxc
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bc368dfe08mr144418575e9.32.1797282638873;
        Mon, 14 Dec 2026 13:10:38 -0800 (PST)
Received: from kali ([95.86.84.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm25819595e9.11.2026.12.14.13.10.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:10:37 -0800 (PST)
From: Nave <naveh.me123@gmail.com>
To: krzk@kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ian.ray@gehealthcare.com,
	david@ixit.cz,
	willemb@google.com,
	oe-linux-nfc@lists.linux.dev,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Nave <naveh.me123@gmail.com>
Subject: [PATCH net v2] nfc: nci: stop queuing cmd_work when unregistering device
Date: Mon, 14 Dec 2026 23:09:55 +0200
Message-ID: <20261214210955.141285-1-naveh.me123@gmail.com>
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
v2: add missing CCs, specify net tree in subject, and wrap lines under 80 chars
v2: add missing CCs, specify net tree in subject, and wrap lines under 80 chars
 net/nfc/nci/core.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..b4661aea1 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -623,6 +623,11 @@ static void nci_cmd_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, cmd_timer);
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) &&
+	     !test_bit(NCI_INIT, &ndev->flags)))
+		return;
+
 	atomic_set(&ndev->cmd_cnt, 1);
 	queue_work(ndev->cmd_wq, &ndev->cmd_work);
 }
@@ -1329,6 +1334,9 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	timer_delete_sync(&ndev->cmd_timer);
+	cancel_work_sync(&ndev->cmd_work);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1392,6 +1400,11 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
 	struct nci_ctrl_hdr *hdr;
 	struct sk_buff *skb;
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) &&
+	     !test_bit(NCI_INIT, &ndev->flags)))
+		return -ENODEV;
+
 	pr_debug("opcode 0x%x, plen %d\n", opcode, plen);
 
 	skb = nci_skb_alloc(ndev, (NCI_CTRL_HDR_SIZE + plen), GFP_KERNEL);
@@ -1632,8 +1645,11 @@ static void nci_cmd_work(struct work_struct *work)
 
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		if (!test_bit(NCI_UNREG, &ndev->flags) &&
+		    (test_bit(NCI_UP, &ndev->flags) ||
+		     test_bit(NCI_INIT, &ndev->flags)))
+			mod_timer(&ndev->cmd_timer,
+				  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
 		kcov_remote_stop();
 	}
 }
-- 
2.53.0

