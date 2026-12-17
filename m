Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500374;
	b=Y9yAlMgDszS84ud5FLsuf1Y9ETM2Rc/6EJQKY/ulscJpHbh/W3Ek5WKMg3w/pRVZG4Wl
	 Q+tRTlDbWlTOZcqvJYmbvm8xYUJnCSJtZHbo2TRjh7nKr7tcODwz4RC7EUAMaQHJSFmJc
	 /giC36ZKDl4NWDvQ4th0pCATdRmmGBD0/Fn0ep1jwHmYf6Z/zq0e1ETsp6n18OmwLmiGy
	 C+CuhW6Wxua43no8viYbtzmLoG7b3xRCuIqc/nuvQfoOQtvIzPnMEIpTaLg4GA59RzcfZ
	 F8DSVj+yN0w/o2d5AjlBFy/B3fq4qF/G7m0msMtg155dr3zKbup8U1zDxjtH0WLJabw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500374;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=fwlmXV+EQTEu5hnfTR/aavdxJGwWU0QcoktyRBD4nMw=;
	b=mSP7dwdoOgZrnuZY8aPvKeSfqmWxZ6aA19sTQhyMmCA+c+VEd8q8PYzqyX1G4/U6fQ2F
	 j4GTF6VSVwlXUkrPIktjZzipz0VZhzHbnOTie/OiYiv8XbMIVcEBTGvG28MMJoyZGxSjl
	 ySCtuO/rVq0Pjv2sc8UcDBWjvjb+xPNCZIc6e+QVmMxCJqb4qvw2Ta1o10WBBFoMz8LMe
	 GfUE9omdK/h7mjLe2Y833MXPv8Klv1gVw6gmUzS50BeU/IGR6Z5ZcOM9pDl8pF8dZl1DO
	 rKVe2VPaAQJYmvcej8g2PphpgdOx7m0w4dy+gQTmsG1SwX2D3HjO1+Gcbe/GJicWBrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duI63qw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DA5606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duI63qw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10AB01F01564;
	Thu, 17 Dec 2026 09:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500374;
	bh=fwlmXV+EQTEu5hnfTR/aavdxJGwWU0QcoktyRBD4nMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=duI63qw0/QVvlapu3hAGfcljE5YfA9HOEf7iuYkou0tyr4dIwyvxs19PT08EyStuJ
	 C9d8r/avocJV+jrYDwS60hGyvo5jLJDmnRomMmJ9ttNpMaZV/K6ZhoEu34S/+RI8jM
	 Yj2qq1hMKgqymw11udYe0EGh27oZbJyNB1CdjBz/Uvleh+watLMK9Ra1zXyj9QEqmC
	 atWIPiRk1yoJN6YrXRdhg0gj7LVDjICcQgwvvVHwpAs6yTxXVq1Kcs7VWbqblbGAFo
	 +W52CwGWLDINwMoe4XhY7FZAlKaRov5eX1mI08LyGVdee/HJ0SPkMMJ6JNmI13UceU
	 oh1D/rrpoQ3Aw==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 10:39:20 +0100
Subject: [PATCH net-next v12 04/14] net: ethernet: cortina: Normalize free
 queue pointers on rebuild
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
Message-Id: <20261217-gemini-ethernet-fixes-3-v12-4-5734fa072481@kernel.org>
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

The free queue read pointer is owned by hardware and can retain a
position from the previous ring when the queue is rebuilt at a smaller
order. Using an unmasked pointer to index the replacement page table can
then access it out of bounds. A replacement ring which does not contain
the raw retained pointer can also let hardware address past the new
allocation.

Mask software page indices to the active queue order. Keep the
replacement ring large enough for the retained hardware pointer and
initialize the software-owned write pointer from it before filling the
ring. This represents an empty queue without relying on a read-pointer
reset.

Testing on a D-Link DIR-685 with both ports stopped and the free queue
disabled showed that neither a 16-bit zero write to rptr nor a 32-bit
zero write to the pointer register resets rptr. The latter clears only
wptr. Clearing the queue base also leaves rptr unchanged. Networking
recovered after each rebuild, with all ten ping replies received.

A retained pointer can prevent shrinking the descriptor allocation. At
order 15 this is a 512 KiB ring. Buffer allocation initially follows that
order too, approaching 64 MiB; a following patch decouples the RX buffer
budget from descriptor geometry. If allocation fails, retries see the
same floor while DMA is stopped. Keep the queue disabled rather than use
a descriptor ring that cannot contain the retained pointer. Removing
this restriction requires verified pointer-reset or truncation behaviour.

Known intermediate limitations: an odd retained pointer still causes the
whole-page refill to reference a fragment behind the hardware pointer.
"Preserve in-flight free queue pages" later posts each fragment at the
exact descriptor position and fixes that lifetime issue.

The retained-pointer floor can also temporarily require about 64 MiB of
RX pages. "Separate RX buffer capacity from free queue size" later keeps
that descriptor geometry but bounds buffer allocations independently.
These are required companions when backporting this series.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 2bd2bf64b0ec..b09217de3020 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -921,6 +921,7 @@ static unsigned int geth_fill_freeq(struct gemini_ethernet *geth, bool refill)
 
 	rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
 	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;
+	pn &= m_pn;
 	epn = (rw.bits.rptr >> fpp_order) - 1;
 	epn &= m_pn;
 
@@ -970,6 +971,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	union dma_skb_size skbsz;
 	unsigned int filled;
 	unsigned int pn;
+	u16 rptr;
 
 	geth->freeq_ring = dma_alloc_coherent(geth->dev,
 		sizeof(*geth->freeq_ring) << geth->freeq_order,
@@ -992,6 +994,10 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 		if (!geth_freeq_alloc_map_page(geth, pn))
 			goto err_freeq_alloc;
 
+	/* Match the software pointer to the retained hardware pointer. */
+	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
+	SET_WPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG, rptr & (len - 1));
+
 	filled = geth_fill_freeq(geth, false);
 	if (!filled)
 		goto err_freeq_alloc;
@@ -1102,6 +1108,7 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	struct net_device *other_netdev;
 	unsigned int new_size = 0;
 	unsigned int new_order;
+	u16 rptr;
 	int ret;
 
 	ASSERT_RTNL();
@@ -1133,6 +1140,13 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	}
 
 	new_order = min(15, ilog2(new_size - 1) + 1);
+	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
+	if (rptr >= BIT(15)) {
+		dev_err_ratelimited(geth->dev, "invalid free queue read pointer %#x\n",
+				    rptr);
+		return -EIO;
+	}
+	new_order = max_t(unsigned int, new_order, fls(rptr));
 	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
 		new_size, new_order);
 	if (geth->freeq_ring && geth->freeq_order == new_order)

-- 
2.56.1

