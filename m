Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673181;
	b=INCvGj7WHQxb97GpZMI83YV4897J0/U0DCPybQ+YXAPPxHKDcW7GNrMVPuZQ+P4RIutS
	 +TJ3/2VL1VKsBNhbyAtnBltjVm8+PAweOtrl/I97nX7c39bdxyGr1JOQ1oHuvATlXUzm7
	 D1GGwEU3qoVK7PmUkdCQ1zLDGeIoJZTO+RcPZxrAcQ2tend6Bc0/a5NX218Rd8VwiCTzz
	 ywnlWAMGyiV8MwXcZXzVWs2/kgbjuUsWNTGl9fPaK9ctHmMTKsA4vWUOVMEVHsz/MRswe
	 Rna+QfSdnGW9EVZJp6g0+PKw8fyEjOEXuQAlLDzwHAMypCI2VrBXrSYePeHBM5FjQmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673181;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=2hLevQzfH29taKnGsgCxW45YUWLxGw/LnolTlzx8ZSM=;
	b=0V+bE8/rjLZp/ye+CWMU/dAMq9dJtsOPj6iDHrUIkhxyMyxx1rxjh6NJPvSHMA2wtUTQ
	 AkgeygFgIflzhflCZaxvlOvCWpRMT2oflIwGZgIijudyp3zKXwvV35nWn6NdMxB5hCDb8
	 HLe6LkBaEXLGixDSSEKDrV55agEVY66y7F3vAINP0CUG6OPwIhfb6jtMuyJDVCG2LaMT0
	 d8U6rDiU3P3h4dvSpgdR226HiTFNY/9+UXhZYpFpCuUxb1lYOdxlVLRyXgdupLx/+aiZ5
	 9C8JMYm4ylLcAItfwKHCmYx9FuOUdgM43v20fzLXWe5X+CB+N9nhu+85C2M46CRF8yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H06aZzaW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63AC606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H06aZzaW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FB21F000DA;
	Wed, 30 Dec 2026 23:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673181;
	bh=2hLevQzfH29taKnGsgCxW45YUWLxGw/LnolTlzx8ZSM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=H06aZzaWnyLdBCLnGDfy2h51AjGyEVj2/afIz3ff/Ur5HeE8VvHGdUPZGWgqGcRN4
	 nAkNliP+7o8fRUAt6lDW5p023mTpeSwotuqGc487plegN/+aAXqdvBSRyZ9Okh1Mqh
	 HhOoukGu8JVEn/g2TBX2JEss4ouMk83e7hBfJGjBS4RWXuONepcfL+iq05eSu0eXg3
	 QLaChzSYd3NKay/Ks8T4fm7Ht7XINdf5bK9dLtYoU9STT+fybWpd7fMSVssFFZSeRE
	 A4xRyHKuroDa+nEEVI5zFzfINefVvFtgjxy2x9ZZ/d2L6KAs7rHsjLNqJOyGwVh2E1
	 iuLSCvftEd7cg==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:26:07 +0100
Subject: [PATCH net-next v13 04/14] net: ethernet: cortina: Normalize free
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
Message-Id: <20261231-gemini-ethernet-fixes-3-v13-4-b94cbc2739db@kernel.org>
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
order 15 this is a 512 KiB ring. If allocation fails, retries see the
same floor while DMA is stopped. Keep the queue disabled rather than use
a descriptor ring that cannot contain the retained pointer. Removing
this restriction requires verified pointer-reset or truncation behaviour.

Known intermediate limitations: an odd retained pointer still causes the
whole-page refill to reference a fragment behind the hardware pointer.
"Preserve in-flight free queue pages" later posts each fragment at the
exact descriptor position and fixes that lifetime issue.

The retained-pointer floor can temporarily require 64 MiB of RX pages
allocated with GFP_ATOMIC. "Preserve in-flight free queue pages"
switches initial page allocation to GFP_KERNEL. "Separate RX buffer
capacity from free queue size" then bounds buffer allocations
independently of descriptor geometry.
These are required companions when backporting this series.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index bc7f955e78e5..949ed719f17f 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -926,6 +926,7 @@ static unsigned int geth_fill_freeq(struct gemini_ethernet *geth, bool refill)
 
 	rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
 	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;
+	pn &= m_pn;
 	epn = (rw.bits.rptr >> fpp_order) - 1;
 	epn &= m_pn;
 
@@ -975,6 +976,7 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 	union dma_skb_size skbsz;
 	unsigned int filled;
 	unsigned int pn;
+	u16 rptr;
 
 	geth->freeq_ring = dma_alloc_coherent(geth->dev,
 		sizeof(*geth->freeq_ring) << geth->freeq_order,
@@ -997,6 +999,10 @@ static int geth_setup_freeq(struct gemini_ethernet *geth)
 		if (!geth_freeq_alloc_map_page(geth, pn))
 			goto err_freeq_alloc;
 
+	/* Match the software pointer to the retained hardware pointer. */
+	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
+	SET_WPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG, rptr & (len - 1));
+
 	filled = geth_fill_freeq(geth, false);
 	if (!filled)
 		goto err_freeq_alloc;
@@ -1107,6 +1113,7 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	struct net_device *other_netdev;
 	unsigned int new_size = 0;
 	unsigned int new_order;
+	u16 rptr;
 	int ret;
 
 	ASSERT_RTNL();
@@ -1138,6 +1145,13 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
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
2.98.0

