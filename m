Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122078;
	b=ocfTAsu5vO5IpI/1OkRaFyW9rXx1jOGRhzzI/mtxYRtjcgEZRFmYieLTzFYJp8s52vF5
	 M/DTR+O1WcjzihPbUpSjk1TP/Fm0EhPqowIN6ofMNkV45HRcudSqjhjqRkrGvSN8EI/wC
	 pulXV5Ff4b2jop7n4ah6mTzZQlFaOuXT3VlgvGIqKVhlpSbGjVTtIwlPv8igsk537uGFI
	 jXCPwArYnfzR24XmgOcu3Bnf/8enK81YR7KE/KhurTraWtPMjo/sB0AMiuJ2OZF8AM4l4
	 cvCtlkNRuygs7mylso5YZQKVi3ZbRcBAwexz6xWgeTARFEu6iw+htUL2iWmAFFt/0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122078;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=yv39DdxmMtk1KYpGM1ORuAOgBoQvx0U/hvc/7YBhOWU=;
	b=bg9b2ola6Wn357QebeacEF4W2trzLTwEQyMZwBVyn3cYIY9MV0vxoN9x9UQ7KbWg0D4X
	 d2j+PbA7smrl8jCRBRwuGl22cfgOZIGSp/LyeqDA31TBAu+WMz2QZfQROA1kDPgxE6+o/
	 Roo+zBfwsRXrsoCihTiMY5iru5X8lErQFgtP3Zsf7gH6THD31CNk8G4T3Z6L2CdIUWyDG
	 oc0HWOpwoYWmA57McxFAoaDYuZXgdYp8UAPBpfVIJ8/cZDjmsIneU/U0gzY8yspwsnM+Z
	 WESbfuYuNEkG+EAJ5LXIqDVr9YwvJF+0T40VDxoeVaLkp9oUlbQZjs4ydznTex92uFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kd4fVlCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A79606A325
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kd4fVlCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73CE1F00936;
	Sun, 13 Dec 2026 00:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122078;
	bh=yv39DdxmMtk1KYpGM1ORuAOgBoQvx0U/hvc/7YBhOWU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kd4fVlCWOU+VNZi8+vVV0h93koJI4hoVAWlB8ELxMZhCIb8UZG+Fat8jX4GmgEvdg
	 ltNZ1cmD8M2VGBS1Muo4yh1pSgCe5ylh843dAv7J3i7IQhntUacIDEmCkzdBUkC0Sf
	 5YZmtpIVfJiv0EJt8cNAWx5d8UWyfTVVmMkNhPzPd6fA/iJ7DOAUtr1UjwoO23sU9n
	 iqsIR762Zi6t9344JNHn35f9tUuKFbZ+TridoUk9IBQdkwjIUjIh3jQSJuQuzOG0UE
	 XvvnlX+/Byb8WpeXypoV6RWNh/HcHoPHX7VASD+xCbbAikrHxSdBeFcGgCG/fOHyh3
	 1mrcqhxioDZpQ==
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 01:34:23 +0100
Subject: [PATCH net-next v11 04/14] net: ethernet: cortina: Normalize free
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
Message-Id: <20261213-gemini-ethernet-fixes-3-v11-4-ecc01681f695@kernel.org>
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
index 895a1adb5d80..27fd7bceff8a 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -920,6 +920,7 @@ static unsigned int geth_fill_freeq(struct gemini_ethernet *geth, bool refill)
 
 	rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
 	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;
+	pn &= m_pn;
 	epn = (rw.bits.rptr >> fpp_order) - 1;
 	epn &= m_pn;
 
@@ -969,6 +970,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	union dma_skb_size skbsz;
 	unsigned int filled;
 	unsigned int pn;
+	u16 rptr;
 
 	geth->freeq_ring = dma_alloc_coherent(geth->dev,
 		sizeof(*geth->freeq_ring) << geth->freeq_order,
@@ -991,6 +993,10 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 		if (!geth_freeq_alloc_map_page(geth, pn))
 			goto err_freeq_alloc;
 
+	/* Match the software pointer to the retained hardware pointer. */
+	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
+	SET_WPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG, rptr & (len - 1));
+
 	filled = geth_fill_freeq(geth, false);
 	if (!filled)
 		goto err_freeq_alloc;
@@ -1101,6 +1107,7 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	struct net_device *other_netdev;
 	unsigned int new_size = 0;
 	unsigned int new_order;
+	u16 rptr;
 	int ret;
 
 	ASSERT_RTNL();
@@ -1132,6 +1139,13 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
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

