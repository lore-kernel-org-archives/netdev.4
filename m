Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507221;
	b=OCoDJK3Eb1wkq2ki/ZYMfm6gMf7PEmiEPNR3TZ+eIp95mY12A72TtKYneix1f6dMhv3N
	 pziDtCj54DYQFZD7v5caEKhxdM3peXjc5GumW0QcmNZpnMrgl9K3mZ4t0R0Bje9axY8Xw
	 c/TANZ1BlCEnD9Kou2Ng7kgnYDt2nMSwsnzg7tUV7WvYS4TFa2j/a3HFXrwc5fbjE/7DM
	 QMI7RUonCJa2BnQIm6xAcWHLmEsIvAArVuD2Gl0yp+Zho+sj7lMg5gItkMk2J1dL124R5
	 n5ukVSkBvMs3mcYbOx6mEAlieRwxLEncG+eLRSQX7iu31Ol9EBxh5z4xxCA2dQIzFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507221;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=HGk3vpxPeyE8XnWKq64Hs3uyZ3LIjFQigU7HMV+DvfU=;
	b=uCqIGeuBcwyWdaKOpCf/BWQ96Mt9UVIQdG/lAb+Mhh6krYQgIOYihfnjpwApaX4aRNz4
	 ueCrpC0s11Ur1JzbOPV1wYJa43/mjk+J7gC8aC8CaUZHkFRu+fgP7hHUIqTEtUQRJ1lh3
	 AE9I17vQ2qU6zK7Fk5qGgPcPP+/DG6xgd1NNTYbKC6wdnna6JjzZrFeboTsGyjHJh3mgS
	 MC4XEuKBbfiuHX2zi/WEU43CqjJ3S74LTIM3tZxVJpc8zvx1FhdWYWxMLA8IHgqD7n4zh
	 GEiw0pfB4ookzyyYzw73ZyYmbJeTrTQpvTY6h8/8INdtZajUXNEjeRJ3N/W7qIjW+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNL+5Fk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB626606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 21:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNL+5Fk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FC31F0092B;
	Sat,  5 Dec 2026 21:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507221;
	bh=HGk3vpxPeyE8XnWKq64Hs3uyZ3LIjFQigU7HMV+DvfU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FNL+5Fk4wVHg5KZAxyqz+y5PPPq+mZAC/+NAuV78zzgJO+NVdDAxDE8Jd61FLOan8
	 ScsKFnYPQ2b6gVyicWokC1Hpdm3WFIaolB8cgK+yyLNcBf9H+oOrCeMpCev6vrPjNW
	 NFSXgNcFyrlU85LRG9PowjVDntW8vkRmtOBtNgOiFMjHsu+ljn0WbZkb7AYVn4RLPc
	 2QJvA/5ZZZekQ2KOPD+L8a+rAu4OiH0HeLMvg0fWPPGNMmpRuneoYt2WJxrbviImcJ
	 z0bMlgiwMvPhfmixUUth93a9UTh+Gs97hjhGKqv9o9TKisjApREQtxv/VKJNgSKliB
	 +6ZFHPaH8PovA==
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 05 Dec 2026 22:46:47 +0100
Subject: [PATCH net-next v10 04/14] net: ethernet: cortina: Normalize free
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
Message-Id: <20261205-gemini-ethernet-fixes-3-v10-4-9edd2057429c@kernel.org>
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

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 6b9496fc3acd..bd3afb1082a0 100644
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
@@ -1132,6 +1139,10 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	}
 
 	new_order = min(15, ilog2(new_size - 1) + 1);
+	rptr = GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
+	if (rptr >= BIT(15))
+		return -EIO;
+	new_order = max_t(unsigned int, new_order, fls(rptr));
 	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
 		new_size, new_order);
 	if (geth->freeq_ring && geth->freeq_order == new_order)

-- 
2.56.1

