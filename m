Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500387;
	b=JoI5aVTvxAIy/vO6vG1Unj54ubJTbCIiNUQp31GfcxOKpIfbxzgpfxT0i/2m1LObXA+7
	 0rPNo+lYrKOdJ7/dfuRYx2fWAg+4srVkWKviWkbDkOLWUXTp68aAXWiFWN6u/dUIZ+KwA
	 rw/H9ZctLlGAPxDEVnViibzMsyBzhZKlBi+Nq6swxO6ClnsrzH19J+tdRrEm70Gb2Ozir
	 U7KipLIUfmvtkJr+ICb2Neepg4b5emApo7gnf7c9lEOxyeI7WTSQ3qVOhdNB81KCAA7Zx
	 IwW3n163bFSkHVbWd/MQkdVXLCNwsDGE0f+d8/Xht1wLu+gmPItLJQ2mF2cJgyFyYHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500387;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=MSbjK1mngeUxjSNieqw6XV1RpE9AsrQr5XsI0lGEo68=;
	b=cSVa9S8kEuZoX6xQnOyrKS3ll0wlPLRqbUc5YCiRg43dOhHjYieiVeCArnC6ulbPkRlL
	 5eo57zEthEOA/DUj1+9MXz58FHCdaOhJFdxRjnYrO6EYO4rRClfedzsHDIoXagkREYtse
	 uS+OCx46BS6VwMbdVTi1Vw93raEZhT9nFHN6DJWEO7+jsMtsR8abmSKB5rRc3iyq0dlJH
	 rglr1kkNNSgai6Sg2xu53GpEoa0Fuy4LOMb/hzBuQNE3qL633epfTRrxGp4qNc2J3At2t
	 NcgswVaQXU30mR8LFzK00jkvu632mTR4u/kJxDHZNvya2R+fbob2ckyoaGJ81UPLaHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UuNapn0/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31196606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuNapn0/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56EA51F01565;
	Thu, 17 Dec 2026 09:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500386;
	bh=MSbjK1mngeUxjSNieqw6XV1RpE9AsrQr5XsI0lGEo68=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UuNapn0/Myl9YjgxS1UIX7l4gwDLEJaBoZTs9ZOO1AaqsR8axeMD6HpQvjRGjhhWi
	 VpF1JgInEL8nD5O0ndqsXhBmskUaMIOvKiK4KJkZLU+l8+G4xiSsKWrCFYg4EHAQBm
	 t7PiwSa12gdZQDZjf+voCXATiHW33TQobeEzxgZjpNdxrxGIpaGqoxn0wbRQf4DgEi
	 21fIwlq39ICAmI/UIndOVNtuETJo0ubZeM4UzznMhZTxJeCuIWdKEPEJIXOJv5UIvh
	 kGaC5O7xpra+EV1D83Ogh5EsGQWNpSEz579XCd4tgYdljtkxT0lCZEkXWGR+3+JNlU
	 ph1JYKBpqQTWw==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 10:39:24 +0100
Subject: [PATCH net-next v12 08/14] net: ethernet: cortina: Rotate free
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
Message-Id: <20261217-gemini-ethernet-fixes-3-v12-8-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org>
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
index b97e91566663..ac84c7b99b4f 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -179,6 +179,7 @@ struct gemini_ethernet {
 	struct xarray	freeq_mappings;
 	unsigned int	num_freeq_pages;
 	unsigned long	*freeq_page_bitmap;
+	unsigned int	freeq_page_cursor;
 	spinlock_t	freeq_lock; /* Locks queue from reentrance */
 };
 
@@ -782,15 +783,23 @@ static int geth_freeq_alloc_slot(struct gemini_ethernet *geth)
 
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
@@ -1154,6 +1163,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	if (!geth->freeq_page_bitmap)
 		goto err_freeq_pages;
 	geth->num_freeq_pages = page_slots;
+	geth->freeq_page_cursor = 0;
 
 	/* Match the software pointer to the retained hardware pointer. */
 	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
@@ -1185,6 +1195,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	kvfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
+	geth->freeq_page_cursor = 0;
 err_freeq:
 	dma_free_coherent(geth->dev,
 			  sizeof(*geth->freeq_ring) << geth->freeq_order,
@@ -1213,6 +1224,7 @@ static void geth_cleanup_freeq(struct gemini_ethernet *geth)
 	kvfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
+	geth->freeq_page_cursor = 0;
 
 	dma_free_coherent(geth->dev,
 			  sizeof(*geth->freeq_ring) << geth->freeq_order,

-- 
2.56.1

