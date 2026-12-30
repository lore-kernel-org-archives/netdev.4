Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673194;
	b=QimNQkoFp6Jo84RYEQgjBFw8rXgI++Z4cJU9gAKYxRMqvnreS3wc+WOm6b6VR0lv2dA3
	 jStp2g9p3/QHCiwmfZgcpRzVgZ+9S6lPsvRzjMcTjGIn4AMMUB3wBUAUAvuHncR8YuXrq
	 riQsdxsE6cG5vGu9KP3Zs1J8Yq028guvrzjfIxRqV+c+fhzA6uI3EmfnTww9QsBQRUBn0
	 7D4KmckWpNkSW8G45FrLWgksCMwB9VNXo7ifEnrUIkziqmzogkpYJ6vPEAP7G7M3qm+7T
	 07Un4H7hMr/t5LyPqcd79CMdUkxFZ9MUYsbqCh+kOz4JrA4o16hrnNQjPnkMyWSXRTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673194;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=cBAOR42QQer86MnyRxhp9FEmE+o93g253mtKXI3QOrA=;
	b=Bl8dbVnnWrjR6i3H2PBQrFjnJdgg8f783EBoFoq6Q2jNXmyChhX7PUpGITIcDECMIM+h
	 +rGpNDS5zVbRg+52EYfO+CEGQPAiMhJ1xMuq2wIcnNCpygtcQBSSxNPPgQkmaI83nJwNA
	 LPvhQ594q1tYzTaWPUw3KFph36UzBXEosX474Gev5WdDYRcSJAgPipR3YxxChrWPJpbCB
	 WOCQs+J8/kwZliQLyvCryKU6gTmxwxdu28LWKVy0gFjSZfbSa4FT7i0t+zyj9LjyJSq3k
	 VemSS93sJn7efTqZGAIj7ESH2dxkjRHLzTaIpdEM8wP1f1gZmpHVK7raeQZ+4V8/IZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8O7Bolv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAA6606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8O7Bolv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 716451F000DA;
	Wed, 30 Dec 2026 23:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673193;
	bh=cBAOR42QQer86MnyRxhp9FEmE+o93g253mtKXI3QOrA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Z8O7BolvcraMAW8cH4/TcnJnpT8Mt2pInBDbcIU5mZuLFlTnKmp4YTVPBSB68jOGz
	 IxYV+Vn/B9M6ne4RYJz+8SfL20mMKOQfYZKuep/eNSeUk/FskE4goOONOLATCi/Chh
	 VlmbQe5bsJVHeZXcn5Xzuc/xQh7FqyBjhYyqrTp/eg5u0cXV6Je7sFhoVZlO8sEHnI
	 JsER3vziCVuz/Uf45iVn35vkcf5aOjyH/2de3o4eRnbiMcFYAqBNhI5xpSRulc3pR1
	 0CyO5c/n3heNB+LYwKLQklipfL+9/1IYjb7/tk4bC4A5v8LEYg7wf5UDCUStlhd7Gb
	 /jdLY6IvQ32JA==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:26:11 +0100
Subject: [PATCH net-next v13 08/14] net: ethernet: cortina: Rotate free
 queue page allocation
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-gemini-ethernet-fixes-3-v13-8-b94cbc2739db@kernel.org>
References: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
In-Reply-To: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
To: Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

The free queue metadata bitmap currently searches for a free slot from
zero for every page allocation. Under sustained traffic this repeatedly
scans occupied low-numbered slots.

Remember the position after the most recently allocated slot and wrap the
bitmap search at its end. Reset the cursor when the bitmap is released so
the two remain consistent across failed setup and teardown. This keeps
allocation cost distributed across the metadata table.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 7cc8ab5c4e2c..42e77b4f59e9 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -179,6 +179,7 @@ struct gemini_ethernet {
 	struct xarray	freeq_mappings;
 	unsigned int	num_freeq_pages;
 	unsigned long	*freeq_page_bitmap;
+	unsigned int	freeq_page_cursor;
 	spinlock_t	freeq_lock; /* Locks queue from reentrance */
 };
 
@@ -787,15 +788,23 @@ static int geth_freeq_alloc_slot(struct gemini_ethernet *geth)
 
 	lockdep_assert_held(&geth->freeq_lock);
 
-	slot = find_first_zero_bit(geth->freeq_page_bitmap,
-				   geth->num_freeq_pages);
+	slot = find_next_zero_bit(geth->freeq_page_bitmap,
+				  geth->num_freeq_pages,
+				  geth->freeq_page_cursor);
 	if (slot == geth->num_freeq_pages) {
-		dev_warn_ratelimited(geth->dev,
-				     "RX page metadata slots exhausted\n");
-		return -ENOSPC;
+		slot = find_first_zero_bit(geth->freeq_page_bitmap,
+					   geth->freeq_page_cursor);
+		if (slot == geth->freeq_page_cursor) {
+			dev_warn_ratelimited(geth->dev,
+					     "RX page metadata slots exhausted\n");
+			return -ENOSPC;
+		}
 	}
 
 	__set_bit(slot, geth->freeq_page_bitmap);
+	geth->freeq_page_cursor = slot + 1;
+	if (geth->freeq_page_cursor == geth->num_freeq_pages)
+		geth->freeq_page_cursor = 0;
 
 	return slot;
 }
@@ -1159,6 +1168,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	if (!geth->freeq_page_bitmap)
 		goto err_freeq_pages;
 	geth->num_freeq_pages = page_slots;
+	geth->freeq_page_cursor = 0;
 
 	/* Match the software pointer to the retained hardware pointer. */
 	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
@@ -1190,6 +1200,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	kvfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
+	geth->freeq_page_cursor = 0;
 err_freeq:
 	dma_free_coherent(geth->dev,
 			  sizeof(*geth->freeq_ring) << geth->freeq_order,
@@ -1218,6 +1229,7 @@ static void geth_cleanup_freeq(struct gemini_ethernet *geth)
 	kvfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
+	geth->freeq_page_cursor = 0;
 
 	dma_free_coherent(geth->dev,
 			  sizeof(*geth->freeq_ring) << geth->freeq_order,

-- 
2.98.0

