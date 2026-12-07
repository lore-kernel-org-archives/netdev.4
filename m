Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625436;
	b=H2UBxEudTiBpMw/ZmVKWl/SBf2a+7jaUlRhn6hgXVVz2nZEWJWCb20VhBEV1WQsJs0f7
	 RGnaEik+IQhq63doopNRDnWdjbATULDR+HmpFjKu5sGrV3nxS1zFjbO+jeQlFiNRTtM54
	 zUoj/bkscRZBSjw67LMTUU+Ntn/qa6ouCAMMCNOgsSs/7PtjuiJAOSQvZA0LjSfgs6shz
	 d/PW06tNNS480YVZtSB4H+oE7UXTd2LvhGhrebww57GAuxdR2UZY15pM7d+baVwV6oBbm
	 UUgdKuvfjYMzpeHsWSVxNVCpwZy1MOm/gGKwgGYl1gT91m8qyiQq79mNYDc5oSg69hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625436;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=eaB7SxKLhBzfMiJxq5IvP/15MK5jDglNsL575T4l/Cc=;
	b=VetqPHggx03C8yVS+lAgFUuA/D3P96at8sxuoI34xY84hBvhpDvXRGFjwdtfvE3NiX7P
	 li3hYATrh+iIIsjxuLBl3haJ21Ktl9OW2w/CNXAFsjH4OuR2qNRvFNknK2qGW0drOhGUo
	 XuJha4JrbPM+A9HozXkmpe0J1HyI8v27BQwmqKchO9oRbCHTqWMBeEXAwbcGJdNbr8yLc
	 yKQocATPadSCUyU1GdoQe/4M+Dk2TaaUG66lZWYwhx6oIWwS2aw0137Kvl1sP5zmFjqpt
	 jQK8n6giUskMipQcFLp2KD1S9Ls0d2kkUZfrbPHCPWGX4qCewW6Xh2al4m+dPutjhuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lNeIdw0q;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6523606A333
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6523606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lNeIdw0q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ea
	B7SxKLhBzfMiJxq5IvP/15MK5jDglNsL575T4l/Cc=; b=lNeIdw0qJHt3vH93qE
	3WaUbfIOFDdDH0Wk8bMCivPv1Yl1XIFaUu+gkm2A8zogdE2L9I4ilF5ARR8L50/B
	AzRevvrOUIwMeAEi3j739ZMP38IphJz8j8tvQq8NlLulRF4ewNmlnMUx/I2PjmUa
	o8BQQhJlGSY1CdmNaHzYvn9OI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H9nyUxZr2MLMNw--.11943S3;
	Mon, 07 Dec 2026 14:36:42 +0800 (CST)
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
Subject: [PATCH net 1/3] rtase: Make RX ring cleanup safe to retry
Date: Mon,  7 Dec 2026 14:36:30 +0800
Message-Id: <20261207063632.4093196-2-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3H9nyUxZr2MLMNw--.11943S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw18uFW3Zw13Gw4UtFW8JFb_yoW8Ww4xpF
	W5K3ykAan5X3WUXa17WFnrZw4rJ3Z2y3yDWrWIk3WrZwn7JrWI9FyDGF9Fgry7KrWqkF4a
	yr4YvwsxuFn5KwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDl19UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7htzE2sWU-vnyQAA3u

rtase_rx_ring_clear() calls virt_to_head_page() even when a buffer
slot is empty. It also leaves the old address in the slot after
giving the page back with page_pool_put_full_page().

Check the slot before calling virt_to_head_page() and clear it
after returning the page. Return early from rtase_rx_clear() if
there is no page pool.

Fixes: ea244d7d8dce ("rtase: Implement the .ndo_open function")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/realtek/rtase/rtase_main.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/realtek/rtase/rtase_main.c b/drivers/net/ethernet/realtek/rtase/rtase_main.c
index e3cd4f7c1380..a4525d6219ad 100644
--- a/drivers/net/ethernet/realtek/rtase/rtase_main.c
+++ b/drivers/net/ethernet/realtek/rtase/rtase_main.c
@@ -429,15 +429,17 @@ static void rtase_rx_ring_clear(struct page_pool *page_pool,
 				struct rtase_ring *ring)
 {
 	union rtase_rx_desc *desc;
-	struct page *page;
 	u32 i;
 
 	for (i = 0; i < RTASE_NUM_DESC; i++) {
 		desc = ring->desc + sizeof(union rtase_rx_desc) * i;
-		page = virt_to_head_page(ring->data_buf[i]);
 
-		if (ring->data_buf[i])
+		if (ring->data_buf[i]) {
+			struct page *page = virt_to_head_page(ring->data_buf[i]);
+
 			page_pool_put_full_page(page_pool, page, true);
+			ring->data_buf[i] = NULL;
+		}
 
 		rtase_make_unusable_by_asic(desc);
 	}
@@ -614,6 +616,9 @@ static void rtase_rx_clear(struct rtase_private *tp)
 {
 	u32 i;
 
+	if (!tp->page_pool)
+		return;
+
 	for (i = 0; i < tp->func_rx_queue_num; i++)
 		rtase_rx_ring_clear(tp->page_pool, &tp->rx_ring[i]);
 
-- 
2.25.1

