Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763326;
	b=eOkpsNF+Gfry1ByerEuim3Eo2CzQrs8qVLXyb7+HB+wKznhcrkqiI0iNwoutC8SZ/Y9n
	 1lEhubOOcKr7W/mq0q8NteUJ6ib6scBB6cLDIsC5Yzwf7PYHu6swTWssnNAafHIlhUKbO
	 eb5i+fwMTq9BGz5fbl81A/xp07IPY0uUhoQhJQzGlXyud4/nDMnsIhjFMogOhetAZq2eT
	 jjCo8ZyP4LYzff943qhAnzyJv6UvWU/moTm+bBtpXzFID/XSEGD8QEJ21xU1/pEq6sGj2
	 wf/NZE7PU3XWxTpt8UGbXdcSlurrVzcuRJhijiKZ2o8zd5RTREBMrgLLup2VegEL3Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nN5xLl9wbfOycz11lPpOaSsBZZB9d9/NCcdEyvI2Iek=;
	b=JyUgvmtuE4oBFVHoHiX/ZjBeNg2feKgylQ8qMTvls1MjDVzgQwimiD6yTFaQwMtnB2g/
	 YcM7OxwxuAyOo4fROtamnhwezJcsES4/OYIK8SDTA0Y1Z+/Y94Sq+xW1Wu8Poa4voz1A/
	 /Pnqmj53wrr2KWS25D98xctBJOpzoxwWozhEhsZNjiSM7hTfBDaRgP6wt3kgt/WIKVVdc
	 fiMQn7x6ko6wsppqPUOhHEt2ocZ0grJrL7hqeDmcQ5ED3pBiGl/IynLv8IY6Ng14f3XEz
	 1SDUghr0DDX7XM46yKQusgPIFgEhOGjSzqqXg8U5vSM3T9I0lwqqVKOkxBWBTrImM9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1HHcPag;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8891606A33B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 20:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8891606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1HHcPag
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f1a4443407so324125ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 12:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763325; x=1797368125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nN5xLl9wbfOycz11lPpOaSsBZZB9d9/NCcdEyvI2Iek=;
        b=Y1HHcPagIVrqmL4ku727LAep/K9JUvY10bZDJAsPKjlvYvlg9QWhjrRvNZAnmvXExe
         zu8jFabtUU0cM7ygnzhC06cbsPgpJIe+0qQUnufNUAYiixe8Aa0a3NgP7Ua5EIwTcZ2k
         jB5mfCPJzjmVbaZhIAIgOcuv3ucSLwdRp27Ug3Ktf5thKAGYDgP/dUviNARYafhy5iVZ
         PrdCl62EVE6FaJs5iRgwPgBcccsIWFQZnUCbg042mTNYGUcIH3OOzgLy77duzEUTY9a/
         R41o49glbY302WdiZpQBnHQ1fiQIs5dfXUYSePRJIvinqWf/T81OZw0qrBcBlXCBG9/p
         dzkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763325; x=1797368125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nN5xLl9wbfOycz11lPpOaSsBZZB9d9/NCcdEyvI2Iek=;
        b=A9hRnAnTeKO9gQGVi/E4E4SK4aUQT86enizLuDxCMeYvm1Vbic1vAUUM4qX8fBs6d6
         xUDRUdFn1zxO6ya84ecyxrKTnvyxfHufWpy5/1+jfRHTncwBfNsmuOxgRt44yrpL+no2
         y7dk25241+z+/pN0aEXaQlMk3v3Sm9uI7CJMSatsMzCk+q9qYkmJfS8ZuDTQLM+JE61r
         341B/+jfRFIvSeiMLALBHY+pvHPSfspYnb8a9vpH8CGw7Ln79pKRJ35cJEY0GQFb7rFG
         ZQzKMkCeeRov6ieaQoaA66yRrMWgaCaEjbgLlBR3o2Q01RHKZ+Pqa3CrGCdIOfg7wAnL
         7CbQ==
X-Gm-Message-State: AB4q+uHS5m5bPOWEHXlD14pPeeYf8ifXKgWvCD9CFCDmmIKit0EsOh+E
	zcyX2iOUjKoR9n/c0YE1yDjo/6V6EKalKjUb1+vSoTzcBw2FI8KJ1iI3
X-Gm-Gg: AZFdTZfiy9SubA1jUc4bu3xL1fA8FYU50EfD/eTV+fZ1+mAcd/khIO+hNHm74ZsAyhe
	EWO6S2AR58ikI7KqKdtgFuYjbOz1rrtqnL4gkcow7LKQTOqEHkDfaNV79sQX+Igj/3behww3uyv
	1k+aGGxhL7ZX+zTCMxbiU5VRkTpd0kBFjC4LSrhlVK2hauQWCLHWItIVhb8bnU0oG2C8i/4gcsJ
	Y+vM8AzBlBJm1HSP01fNV/ol4vuh05gVqdV0MuYuB/Kkq3NmWeSdwZ+3qyszr17VGNvqyQNI5qe
	3TmvIyaaPSl28u9RRsmgA1gTn5RgrRyTwaMqRg2jI01n0QcaPkkTtBFKtgu8zXqTCKe6hdIBlIb
	e/peuTzkROU2zurO75scv63E7ulMSzJc66cKA/Yz98cXCkhMQsf8mXNSnjseKMB5lJ9pJ4Kyney
	I3+zFV0uqUrG4bJCgcRutW56vZK6RsQyUPxhYkaMQCTHtGVxGmVq9gJWUzRUxrbbwizcpV7k0cV
	93yHEGU3GpE8siBSU3e6gkKRn9leCNcOF1wxHWZiIcICzVWZw7OUBGKgyfmdPM/OH0EaOS3FHc2
	+Etrr9IXQiftGkZKvLwcfBTYYBAgGde7cZI=
X-Received: by 2002:a17:903:4590:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f42c55eb59mr4128345ad.20.1796763325234;
        Tue, 08 Dec 2026 12:55:25 -0800 (PST)
Received: from localhost ([2a03:2880:7ff:58::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde68sm2011935ad.52.2026.12.08.12.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:55:23 -0800 (PST)
From: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
Cc: netdev@vger.kernel.org,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	kernel-team@meta.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mina Almasry <almasrymina@google.com>,
	Dimitri Daskalakis <daskald@meta.com>,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Subject: [PATCH net RESEND 2/4] net: add netif_disable_subqueue()
Date: Tue,  8 Dec 2026 12:55:18 -0800
Message-ID: <20261208205520.309882-3-dimitri.daskalakis1@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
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

From: Dimitri Daskalakis <daskald@meta.com>

netif_tx_stop_queue() does not wait for xmit to finish, and with
queue API disabling a single queue is becoming more common.
Add a helper like netif_tx_disable() (which drivers commonly use
when stopping the interface) but for one queue.

Suggested-by: Jakub Kicinski <kuba@kernel.org>
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
---
 include/linux/netdevice.h | 36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 6c0c38d8884a..18f5eab61b38 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4994,23 +4994,33 @@ static inline void netif_tx_unlock_bh(struct net_device *dev)
 	}						\
 }
 
+/**
+ * netif_disable_subqueue() - stop subqueue and wait for xmit to finish
+ * @dev: network device
+ * @queue_index: sub queue index
+ *
+ * Stop the subqueue like netif_stop_subqueue(), but also make sure that
+ * ndo_start_xmit() is not running on it once this function returns.
+ * Does not synchronize with xmit of lltx devices.
+ */
+static inline void
+netif_disable_subqueue(struct net_device *dev, u16 queue_index)
+{
+	struct netdev_queue *txq = netdev_get_tx_queue(dev, queue_index);
+
+	__netif_tx_lock_bh(txq);
+	netif_tx_stop_queue(txq);
+	__netif_tx_unlock_bh(txq);
+}
+
 static inline void netif_tx_disable(struct net_device *dev)
 {
 	unsigned int i;
-	int cpu;
 
-	local_bh_disable();
-	cpu = smp_processor_id();
-	spin_lock(&dev->tx_global_lock);
-	for (i = 0; i < dev->num_tx_queues; i++) {
-		struct netdev_queue *txq = netdev_get_tx_queue(dev, i);
-
-		__netif_tx_lock(txq, cpu);
-		netif_tx_stop_queue(txq);
-		__netif_tx_unlock(txq);
-	}
-	spin_unlock(&dev->tx_global_lock);
-	local_bh_enable();
+	spin_lock_bh(&dev->tx_global_lock);
+	for (i = 0; i < dev->num_tx_queues; i++)
+		netif_disable_subqueue(dev, i);
+	spin_unlock_bh(&dev->tx_global_lock);
 }
 
 #ifndef CONFIG_PREEMPT_RT
-- 
2.52.1

