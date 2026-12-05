Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507233;
	b=01e49fRpkFUITbYE/Ye+/eUtGcM8IXmRudkr3acnXn+I9o6yQbMtbaibLmCQkr7GFF8O
	 KOJHKNZwce3EPNd2QHiOW58IGWmMuBNcifFKphOiUR6gF94V6dPs3CjvRDGUOfIeV/K5Q
	 6CUcUzh6CdannbgYONrJ31w7Z0XveXsmLLWe4+GdaPf7Jb0vqjtDrRi6w3cPoZofM2nBx
	 SsC4Nbl8OGJW4jLlJUjHM5kJcfCjsRa7F6zzEhGf2iqJsDGrcv2fPx/OngMSnSY7T1+/k
	 ZinebRpYTHYDj5Hp6lJ5AYA7n1goElP/LXv88uVj13NmaHHL4qm89OgOgXGWWGRh6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507233;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=fTcwQ5KuxlxyTz0I65xWSwi7fKZTz5EAWAomUCzvQU4=;
	b=fRPnNhpBL11ocE07S21XtLx+OWaiOwWMZkGRxT/kUhJt4q7gkv5MXs9dQ3aqVx5GO5S9
	 D2DyKbSblmUitAW3Ro4VgnJmAu/ygFhBsT8qNyO1mklHCs2ysVtBiocvsDDOlpUop5dpx
	 HR2N84QWDp3TjN0732cSRYAq3O+EhP44315WyL38DXrONfg0aKMnrK8/q++0UspKWwHfZ
	 EVk5V8zyxGBei18GsgRntijmuWq8PNqi40LZGfwiMGcTech0whpA8JTCD5Y+ozHLVYqPv
	 C2bOBMsfrD/GD8UgWMZal/eKPI+7hQzxc5wYvAhkQ7O061ouer4iPuBbL3vO5+uiBhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3jMsbUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAE4606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 21:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3jMsbUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C001F0092B;
	Sat,  5 Dec 2026 21:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507233;
	bh=fTcwQ5KuxlxyTz0I65xWSwi7fKZTz5EAWAomUCzvQU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W3jMsbUQXlu1W7ppyRoaL4P0vBWuZBYzVz4QS9EGIsFxhPdILdNzp7x0DsM8DAI2N
	 1J+O27JcfaksFUCdmxSlPg7dUICl/VhrbMKNF10yVETALNuhYl0PdWcIk80Er7ungd
	 rnE91AnGWk2oEAr4nokSsBMltNa/rDpzr6gvH3o+IxfLOG97gweuOc65tVO6SjSvxx
	 jUXHMS7a/Sn2hALe1pieJiQbVCVMNgG96RSh/JwHI5y/sRYMZyQV/Zb25MxuJy5kAY
	 kHRa6yk6VOP0miuWtmST3BZgg1st8CSuHEwz6bIXdkppbfxJEtrsTn233d9ls/7t40
	 xgNAl+Lp3FrCQ==
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 05 Dec 2026 22:46:51 +0100
Subject: [PATCH net-next v10 08/14] net: ethernet: cortina: Rotate free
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
Message-Id: <20261205-gemini-ethernet-fixes-3-v10-8-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org>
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
 drivers/net/ethernet/cortina/gemini.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index a9f4f2951e58..1778bc224eb5 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -175,6 +175,7 @@ struct gemini_ethernet {
 	struct xarray	freeq_mappings;
 	unsigned int	num_freeq_pages;
 	unsigned long	*freeq_page_bitmap;
+	unsigned int	freeq_page_cursor;
 	spinlock_t	freeq_lock; /* Locks queue from reentrance */
 };
 
@@ -779,12 +780,20 @@ static int geth_freeq_alloc_slot(struct gemini_ethernet *geth)
 
 	lockdep_assert_held(&geth->freeq_lock);
 
-	slot = find_first_zero_bit(geth->freeq_page_bitmap,
-				   geth->num_freeq_pages);
-	if (slot == geth->num_freeq_pages)
-		return -ENOSPC;
+	slot = find_next_zero_bit(geth->freeq_page_bitmap,
+				  geth->num_freeq_pages,
+				  geth->freeq_page_cursor);
+	if (slot == geth->num_freeq_pages) {
+		slot = find_first_zero_bit(geth->freeq_page_bitmap,
+					   geth->freeq_page_cursor);
+		if (slot == geth->freeq_page_cursor)
+			return -ENOSPC;
+	}
 
 	__set_bit(slot, geth->freeq_page_bitmap);
+	geth->freeq_page_cursor = slot + 1;
+	if (geth->freeq_page_cursor == geth->num_freeq_pages)
+		geth->freeq_page_cursor = 0;
 
 	return slot;
 }
@@ -1147,6 +1156,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	if (!geth->freeq_page_bitmap)
 		goto err_freeq_pages;
 	geth->num_freeq_pages = page_slots;
+	geth->freeq_page_cursor = 0;
 
 	/* Match the software pointer to the retained hardware pointer. */
 	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
@@ -1178,6 +1188,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	kfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
+	geth->freeq_page_cursor = 0;
 err_freeq:
 	dma_free_coherent(geth->dev,
 			  sizeof(*geth->freeq_ring) << geth->freeq_order,
@@ -1206,6 +1217,7 @@ static void geth_cleanup_freeq(struct gemini_ethernet *geth)
 	kfree(geth->freeq_pages);
 	geth->freeq_pages = NULL;
 	geth->num_freeq_pages = 0;
+	geth->freeq_page_cursor = 0;
 
 	dma_free_coherent(geth->dev,
 			  sizeof(*geth->freeq_ring) << geth->freeq_order,

-- 
2.56.1

