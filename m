Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625436;
	b=h/b9vdnvpddUFR7KrMRXtPXUL0kfnJAlhaJ1ctBi22tDMr/M0OsvI3cIou4VVqlhzY4Y
	 p3v2NxtB4sVUj4hhrbrA5KOy4r+3scDj9AzFMKIL1DrzBrnxVbtqL7B2njDfuH1Gv2yKT
	 Wp53EaHfydRbj7SDjbu1KluEcxWTRBHPxhwdgQ3koflffteSFeQLcIJpy9PKpbcDRdXTq
	 cFTFijazqvwjOMSK7VbLtfKw30gYey2AL5o8d2xszVt4aYRUHKaH6ayPKp5hm7mxtLFOX
	 Fc+Bn1vLCRxrFnNo2mVYfoSnuGWEzZuzim9xLsGKGjXA7zmUYkuqBvoGRYbUHUwfGHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625436;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=ZbqXqLJQHxXsKcviwNGBS/VbZQrkEFS5rvh6I7qLrt8=;
	b=0jBLGAEvJePdwPLEPttryBSQRYrS0ZPJeVh2BErFCYMJA+3NigXlRq+XqnucE5pRtp13
	 JlKp4kBTtTtpLAsN8auMth42WrXgY5gFLRb84vaadghs07mnZ360OtJnHn7FGy/VEE/rz
	 RZiTCz9AivKqSquDgrVivz6QHH/IUddW2QhS7PqG3EFVBwAdVuUPc7GVR/VQjq+xA7Kcv
	 XtSvAVwzNnfJugrMVMbbjH4PvP1z7tKBD+mw2pbn05VEFlt7zGNwExYWuhuW40Wnf7Gwq
	 Q9kexx96QwqciRyGYXZqoACGDVP78G7YDWpcXCEQM9K1jXpM4k8qYje69tYz4B3uO8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ouHiAyUO;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2F8606A337
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2F8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ouHiAyUO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Zb
	qXqLJQHxXsKcviwNGBS/VbZQrkEFS5rvh6I7qLrt8=; b=ouHiAyUOnuk8ltc8cQ
	ww9uZYo/5kyE6YLmsg9TtiOPhLzaJ8TtzPl4BaiL8G/kQEZUUtoJMuGxMHPbnvqi
	KPbFhjouzCpfUBPVUIA5yb6ogdDqTRIVqpNSIETiIdzwQ0tsEIg5BBimSNxv98JC
	Mu3Zvso4VpaD2zwHYIZssMmYA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H9nyUxZr2MLMNw--.11943S5;
	Mon, 07 Dec 2026 14:36:44 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: justinlai0215@realtek.com,
	larry.chiu@realtek.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net 3/3] rtase: Release RX rings and page pool on IRQ setup failure
Date: Mon,  7 Dec 2026 14:36:32 +0800
Message-Id: <20261207063632.4093196-4-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207063632.4093196-1-fuwh1120@163.com>
References: <20261207063632.4093196-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3H9nyUxZr2MLMNw--.11943S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr43CFWkXr1UXryrAFWfuFg_yoW8GF4xpr
	WUJayUCF4xXw47WanxGw4kXrn8JayIya4xGrZYk3W5Zr9xAr9aqFyDJF9Iqr1fCrWkuF13
	trn09w48uwn5Ca7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbYFAUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Rx0FGsWU-zazwAA3W

If request_irq() fails after rtase_init_ring() succeeds,
rtase_open() calls rtase_free_desc() while the rings are still
linked and the receive pages and page pool are still allocated.

Call rtase_unlink_rings() and rtase_rx_clear() before
rtase_free_desc() on this error path.

Fixes: ea244d7d8dce ("rtase: Implement the .ndo_open function")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/realtek/rtase/rtase_main.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/realtek/rtase/rtase_main.c b/drivers/net/ethernet/realtek/rtase/rtase_main.c
index d56ada2dcc91..c85b1c284d10 100644
--- a/drivers/net/ethernet/realtek/rtase/rtase_main.c
+++ b/drivers/net/ethernet/realtek/rtase/rtase_main.c
@@ -1162,7 +1162,7 @@ static int rtase_open(struct net_device *dev)
 		ret = request_irq(pdev->irq, rtase_interrupt, 0, dev->name,
 				  ivec);
 		if (ret)
-			goto err_free_all_allocated_mem;
+			goto err_clear_rings;
 	}
 
 	rtase_hw_start(dev);
@@ -1180,7 +1180,9 @@ static int rtase_open(struct net_device *dev)
 err_free_all_allocated_irq:
 	for (j = 0; j < i; j++)
 		free_irq(tp->int_vector[j].irq, &tp->int_vector[j]);
-
+err_clear_rings:
+	rtase_unlink_rings(tp);
+	rtase_rx_clear(tp);
 err_free_all_allocated_mem:
 	rtase_free_desc(tp);
 
-- 
2.25.1

