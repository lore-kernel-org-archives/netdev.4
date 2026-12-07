Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625437;
	b=opIINaAX3SyjnCR4GLRjgR7+0pqeNSkQ5gaQdB/EBm5FnhJ9Bz7xl6HhZBhykE/Dyq3u
	 0AOB+xMOAmNOwhpucG5YJE8eq6EWLCe3aJIBwajDbX1oP1xWv8VlHsuri52+2jCZpHqKl
	 34CBbHYEUijsvrd9UTmPy40A/IH3r7BWmOjUj7eJdj4QxRGbNKP52xdWPh2N1TtlTZPEK
	 7hAt7KclFrqoL2JttCZUkOZayZCZas3TXyiUdAHbbiIGXJhmSX0NUKx6dzt9AGMJ6XGRW
	 TK9VU492MlAALpOX93A4jvurdMLmwD1lz7D/GGDILGxFb79jyg95BEq59XMHD5L6ZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625437;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=g1L9rkfzuy/GYL2Li79XcXXjzOmqWKvHREX7xW+I7zo=;
	b=NYmPBga3LbC+OGxPc1wfF5OWedUQNKDqFze4BiUaifcHPLgQI4TGCkHi6xNoz6dgYkTI
	 zq/ONTFnBNm4+7yKsP3kCf4RWge0dUb4qi9UtdghR4QlgbDvQRa2YWqhoCKRgf6pdAVmM
	 9CbfmY9E9FdGBi/oZwL8dHgzqwbOAZfT56wvN43st9G5xsGVnF8Me3VJuodbK8jgc5MAC
	 S1uZYDK91RYEwIHGRY/46hAobWXhAim7sm+7uE2lvJnU1tUKV0GMLvZUROuogzfAOTxR2
	 Co0rb7f1sH+ZKV7k3lGu8VlZaOIGDJ/DmKqoaa6vkZYzZum7A1nUio4KSiwwsF1mm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lz1v7PAt;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52E6606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lz1v7PAt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=g1
	L9rkfzuy/GYL2Li79XcXXjzOmqWKvHREX7xW+I7zo=; b=lz1v7PAtFx9bncz3hO
	+XWLbgXZTtK+r3mzSaKswgn/8i2/iAr+AqdxAiyCs2qLR2R5WaQpBmONumUsylO7
	zw9lx/yf9RLk5NE4+EOmV0pDvub+5TzUSXk97NGFcXT8dzKm4Z3u+8+zYJh+zcOb
	7AsvilTH+Okytsk1MyZkLZvNY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H9nyUxZr2MLMNw--.11943S4;
	Mon, 07 Dec 2026 14:36:43 +0800 (CST)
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
Subject: [PATCH net 2/3] rtase: Unlink rings when restarting or failing initialization
Date: Mon,  7 Dec 2026 14:36:31 +0800
Message-Id: <20261207063632.4093196-3-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3H9nyUxZr2MLMNw--.11943S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFy3Gw4DWw4UZFy7tF1fWFg_yoW5Kr1kpa
	yYyay2yr48Za17Wan8Jr4DXr15A3s2y3yfWr9ak3W5Grn7ArW0yFykJF9FvryfCrWDuF13
	tr4YvF4UCw48GrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UgqXLUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RtzE2sWU-vauwAA3i

rtase_init_ring() can add rings that are still on the interrupt
vectors' lists on resume. Entries also stay on those lists when
rtase_rx_ring_fill() fails.

Add rtase_unlink_rings() to clear queue bindings and remove the
rings from the lists. Use it before rebuilding the rings, when
rtase_rx_ring_fill() fails, and in rtase_down().

Fixes: ea244d7d8dce ("rtase: Implement the .ndo_open function")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 .../net/ethernet/realtek/rtase/rtase_main.c   | 48 +++++++++----------
 1 file changed, 22 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/realtek/rtase/rtase_main.c b/drivers/net/ethernet/realtek/rtase/rtase_main.c
index a4525d6219ad..d56ada2dcc91 100644
--- a/drivers/net/ethernet/realtek/rtase/rtase_main.c
+++ b/drivers/net/ethernet/realtek/rtase/rtase_main.c
@@ -626,6 +626,21 @@ static void rtase_rx_clear(struct rtase_private *tp)
 	tp->page_pool = NULL;
 }
 
+static void rtase_unlink_rings(struct rtase_private *tp)
+{
+	struct rtase_ring *ring, *tmp;
+	u32 i;
+
+	for (i = 0; i < tp->int_nums; i++) {
+		struct rtase_int_vector *ivec = &tp->int_vector[i];
+
+		list_for_each_entry_safe(ring, tmp, &ivec->ring_list, ring_entry) {
+			netif_queue_set_napi(tp->dev, ring->index, ring->type, NULL);
+			list_del(&ring->ring_entry);
+		}
+	}
+}
+
 static int rtase_init_ring(const struct net_device *dev)
 {
 	struct rtase_private *tp = netdev_priv(dev);
@@ -634,6 +649,9 @@ static int rtase_init_ring(const struct net_device *dev)
 	u32 num;
 	u16 i;
 
+	/* Remove old queue associations before rebuilding the rings. */
+	rtase_unlink_rings(tp);
+
 	pp_params.flags = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV;
 	pp_params.order = 0;
 	pp_params.pool_size = RTASE_NUM_DESC * tp->func_rx_queue_num;
@@ -669,6 +687,7 @@ static int rtase_init_ring(const struct net_device *dev)
 	return 0;
 
 err_out:
+	rtase_unlink_rings(tp);
 	rtase_rx_clear(tp);
 	return -ENOMEM;
 }
@@ -1171,21 +1190,12 @@ static int rtase_open(struct net_device *dev)
 static void rtase_down(struct net_device *dev)
 {
 	struct rtase_private *tp = netdev_priv(dev);
-	struct rtase_int_vector *ivec;
-	struct rtase_ring *ring, *tmp;
 	u32 i;
 
-	for (i = 0; i < tp->int_nums; i++) {
-		ivec = &tp->int_vector[i];
-		napi_disable(&ivec->napi);
-		list_for_each_entry_safe(ring, tmp, &ivec->ring_list,
-					 ring_entry) {
-			netif_queue_set_napi(tp->dev, ring->index,
-					     ring->type, NULL);
+	for (i = 0; i < tp->int_nums; i++)
+		napi_disable(&tp->int_vector[i].napi);
 
-			list_del(&ring->ring_entry);
-		}
-	}
+	rtase_unlink_rings(tp);
 
 	netif_tx_disable(dev);
 
@@ -1722,10 +1732,7 @@ static void rtase_wait_for_quiescence(const struct net_device *dev)
 static void rtase_sw_reset(struct net_device *dev)
 {
 	struct rtase_private *tp = netdev_priv(dev);
-	struct rtase_ring *ring, *tmp;
-	struct rtase_int_vector *ivec;
 	int ret;
-	u32 i;
 
 	netif_stop_queue(dev);
 	netif_carrier_off(dev);
@@ -1736,17 +1743,6 @@ static void rtase_sw_reset(struct net_device *dev)
 	rtase_tx_clear(tp);
 	rtase_rx_clear(tp);
 
-	for (i = 0; i < tp->int_nums; i++) {
-		ivec = &tp->int_vector[i];
-		list_for_each_entry_safe(ring, tmp, &ivec->ring_list,
-					 ring_entry) {
-			netif_queue_set_napi(tp->dev, ring->index,
-					     ring->type, NULL);
-
-			list_del(&ring->ring_entry);
-		}
-	}
-
 	ret = rtase_init_ring(dev);
 	if (ret) {
 		netdev_err(dev, "unable to init ring\n");
-- 
2.25.1

