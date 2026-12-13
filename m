Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122091;
	b=JGl0P4kMfZrOux9pRlDdTQi2rTDPNpx7ihS8qDpRKXAHyEieFqDPmFDagobkLlR0f5Hi
	 xI2Q9DzlsYBTR2581vevWfLnX3gLFhp2M0FIFISE8wozbUgM+H07eXPOpLhjJx6ncAYLo
	 c7BhQeyScuFxmdjXRq9yfX8QT2d0PkFLSdHKxFg4E4iZOIg+pmOVeWpK+u7YECZ+quw7a
	 e4gMVd/UrrnvTTbXTLffkv6R2wVtO/Si3xU94az0jquUwmHWWbVM6hjguzrVyfZiF6KSZ
	 Tf6KOXPIKqfBlPkJuvA2KjQ9I/EGXjyK/mVi8agWYWMG0bNo6ZPqdHT/z87z12OnpEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122091;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ebbl0bLGyLMqUE4H+ioVFyOxtWTiRGeMk0uZu4tGXmM=;
	b=dgp/3WId9J4d0U/34DcC5UosySF4JGSHSPbda+1jN6C6j5LaNoPZxc6H0YnN9IbP15xu
	 xX5ttjIqyyzrHsbV1r5n5FodEj7D5wFeTRi8CT+TXX4ZFIdJYCuqeT1izYSYjXtC+DE7X
	 bvuRHRMzuWdCZAPq7RTFtc8OjIH9FfMOMMhvRuoYWpkVbGgciIi+coRPx21Lrb0oCdU6b
	 ToARuTsul7a8DZOIOxt31qUnKOM76/PRvZkR69jRyMgU8SHWi8riTYN7FBKAog6fRpnGR
	 G2yTMxl6R5EnlHxrY24UGkbJuRFZsT91HfrW+OcC9R749mdRMSIB22teFEqMg9Fw3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXdY01hW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11883606A325
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXdY01hW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461681F01563;
	Sun, 13 Dec 2026 00:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122090;
	bh=ebbl0bLGyLMqUE4H+ioVFyOxtWTiRGeMk0uZu4tGXmM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bXdY01hWSkWo2xVcjxqANjzsWzfvOrwdCMJJ74+VR9CYZY/N273GAS2CEw3lcaOn1
	 LQb+rNIZCS0awcm5NBsWJomkSpHN5WkgIun3bipoOlqPEbfjrLmRjCAlCJxlQxyjfB
	 nQ/Vo8LkKBMlggvXLn0OdBQLjyJigqJ24wPYbLH9Q2ITzguelLQ2Vf27qi02fcKK1l
	 Zy6WFBeYlfrjikSSUiiyhfIsRoc/NtoTki2uX2E1b9bZ8k8VtSavrHckTG8+H9rKPY
	 Xm2G0zHsQzMmzQ7HoW1bXLC6TBVMZ7vk9r0dNp9cTpUM4ayL0up66gnbzkdLUJ31pA
	 K3fdzG0wsPQfA==
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 01:34:27 +0100
Subject: [PATCH net-next v11 08/14] net: ethernet: cortina: Rotate free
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
Message-Id: <20261213-gemini-ethernet-fixes-3-v11-8-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695@kernel.org>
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
index b5d65799198f..0c669331f54b 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -176,6 +176,7 @@ struct gemini_ethernet {
 	struct xarray	freeq_mappings;
 	unsigned int	num_freeq_pages;
 	unsigned long	*freeq_page_bitmap;
+	unsigned int	freeq_page_cursor;
 	spinlock_t	freeq_lock; /* Locks queue from reentrance */
 };
 
@@ -779,15 +780,23 @@ static int geth_freeq_alloc_slot(struct gemini_ethernet *geth)
 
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
@@ -1151,6 +1160,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	if (!geth->freeq_page_bitmap)
 		goto err_freeq_pages;
 	geth->num_freeq_pages = page_slots;
+	geth->freeq_page_cursor = 0;
 
 	/* Match the software pointer to the retained hardware pointer. */
 	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
@@ -1182,6 +1192,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	kvfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
+	geth->freeq_page_cursor = 0;
 err_freeq:
 	dma_free_coherent(geth->dev,
 			  sizeof(*geth->freeq_ring) << geth->freeq_order,
@@ -1210,6 +1221,7 @@ static void geth_cleanup_freeq(struct gemini_ethernet *geth)
 	kvfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
+	geth->freeq_page_cursor = 0;
 
 	dma_free_coherent(geth->dev,
 			  sizeof(*geth->freeq_ring) << geth->freeq_order,

-- 
2.56.1

