Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500395;
	b=GPZK6K/gm6lbBjTiP4YLTgGDbUjckzF3/A4BvY4RAfEbpkQfwmUyge+RgVDHVNY0uLN1
	 CAaxoRdIgT8jPVZDHIyFE8+BpW9cVxdmE0HljIg8X5JGU8JRme+i04lsYiMA0zsI5Py7Q
	 7wi45iXkE5HZA3HO+VaA0dJrxE23hKKT5zMWIBzr/Gh5N8dOxrajIOQTu5YGTndOyGAgT
	 Co2viYSSPwRcvepzq+kBr3jE/+HLqJIMmN7rlqeMYS0lpF6uEICGE1AdzpZ7vPQfQ1kIV
	 Y3vC4OXIWk9UHrH0Drtq3yTxTGXS9LAC5m3IuBjJVDBRj31PosEJIjlJ78X6coiFExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500395;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=icddH+XEjw1bQPnBxVYDx3N6QwOmB3m3pU6Q5Qdr25g=;
	b=qDtlaAMD79VGW6290XM4EZrsfpA34vwgiHSqcpCTpSZiDAtEMglSpNPkUJ0nRCfNP6tu
	 XimhGkOWHO/lSvGSyKIK6cpcdpRNZG82WYm3W3+bn/xc96WyZnPf/GO8M/cV29ujmFnv6
	 yg8Z69s+FMplvnseLjHzEB3oX+FkCHuBi4a6DTOn4ZElxqW2nCFGz9bBjPj0n6f9G+v9E
	 0R/zbgl3K2eJAxM0FemOkd0dzvqQd5kTsSYUUbGOgC3FG1y5J+MK65jelgg6bwDwQfwgE
	 SRAqvhDoXCoXpZfKJwqvOMalVFl5YqD7WEX/sRvJuLKRJv2elHnh1b9+1De1ABKrQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I44iibsB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A5F606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I44iibsB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410DA1F01569;
	Thu, 17 Dec 2026 09:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500395;
	bh=icddH+XEjw1bQPnBxVYDx3N6QwOmB3m3pU6Q5Qdr25g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=I44iibsB+fNoOv5+5+qGNJ490SvFU3vMGace6CcYAMSEvT8WRiJ5BmAHMNNpETpi4
	 M1OF70ohGEw7i5Awlgf43gWK+kw1iaIiyPNchV2ClQ/5oNX1YiGGBTfe1lBCb0w+yf
	 xF2Mca90jJCstpk5G2KflAWiE5VlvPbReyv397athA8erAuFwB8Icjp7WNnNi+IC2N
	 FCpt6G5HObi6P92nv0HRwygkEq7NjmcUu7B2tpbuVCpZ47RaMU9vKfmhBax44/qkfY
	 1SbCSGm8Y/dFSmy0+v4Prp0kZ2L3MrA54MbsMS6MkX8yQrj/hrfSA638jycnP9RbvR
	 5lH7nAkxDWDGQ==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 10:39:27 +0100
Subject: [PATCH net-next v12 11/14] net: ethernet: cortina: Validate RX
 fragment lengths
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
Message-Id: <20261217-gemini-ethernet-fixes-3-v12-11-5734fa072481@kernel.org>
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

RX descriptor lengths are used to adjust the page offset and populate skb
fragments without checking that the resulting range remains inside the
posted free queue fragment. A zero-length descriptor is logged but is still
appended.

The backing page is larger than the default 2 KiB DMA fragment, so checking
only the page boundary would allow a malformed descriptor for the first
half of a page to consume data from the sibling fragment. That fragment may
still be owned by the device.

Reject a short initial fragment before applying NET_IP_ALIGN. Validate the
final fragment length derived from the total frame byte count, rejecting
underflow and ranges extending beyond either the DMA fragment or the page.

Drop zero-length non-final descriptors. If an EOF descriptor carries no new
data after earlier descriptors completed the frame, release its unused page
reference and pass the assembled skb to GRO. Check this case before the
fragment limit so an empty EOF can terminate a full fragment array.

Correct the copied buffer_size comment to match the Gemini manual, which
defines it as the transfer buffer size associated with the descriptor.
Require the final frame length to cover an Ethernet frame so a malformed
chain cannot pass a short skb to GRO. Account descriptor inconsistencies as
drops rather than wire length errors.

The issue was found by inspecting the descriptor arithmetic and validated
against the Gemini receive descriptor definitions. The series was tested on
a D-Link DIR-685 with media playback and ksmbd transfers under ping load.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 42 +++++++++++++++++++++++++++--------
 drivers/net/ethernet/cortina/gemini.h |  2 +-
 2 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 1a353d10a07e..984f412a2985 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -1803,6 +1803,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 	struct gemini_ethernet_port *port = netdev_priv(netdev);
 	unsigned short m = (1 << port->rxq_order) - 1;
 	struct gemini_ethernet *geth = port->geth;
+	unsigned int freeq_frag_len = 1 << geth->freeq_frag_order;
 	void __iomem *ptr_reg = port->rxq_rwptr;
 	unsigned int frag_nr = port->rx_frag_nr;
 	struct sk_buff *skb = port->rx_skb;
@@ -1877,6 +1878,9 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 			if (!skb)
 				goto err_drop;
 
+			if (frag_len < NET_IP_ALIGN)
+				goto err_drop;
+
 			page_offs += NET_IP_ALIGN;
 			frag_len -= NET_IP_ALIGN;
 			frag_nr = 0;
@@ -1885,15 +1889,33 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 			goto err_drop;
 		}
 
-		if (word3.bits32 & EOF_BIT)
+		if (word3.bits32 & EOF_BIT) {
+			if (frame_len < ETH_ZLEN ||
+			    frame_len < skb->len)
+				goto err_drop;
 			frag_len = frame_len - skb->len;
+		}
+
+		if (!frag_len) {
+			if (word3.bits32 & EOF_BIT) {
+				put_page(page);
+				page = NULL;
+				goto complete_frame;
+			}
+
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "Received fragment with len = 0\n");
+			goto err_drop;
+		}
 
 		/* append page frag to skb */
 		if (frag_nr == MAX_SKB_FRAGS)
 			goto err_drop;
-
-		if (frag_len == 0 && net_ratelimit())
-			netdev_err(netdev, "Received fragment with len = 0\n");
+		if (frag_len > freeq_frag_len -
+			       (page_offs & (freeq_frag_len - 1)) ||
+		    frag_len > PAGE_SIZE - page_offs)
+			goto err_drop;
 
 		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);
 		skb->len += frag_len;
@@ -1901,11 +1923,13 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 		skb->truesize += frag_len;
 		frag_nr++;
 
-		if (word3.bits32 & EOF_BIT) {
-			napi_gro_frags(&port->napi);
-			skb = NULL;
-			frag_nr = 0;
-		}
+		if (!(word3.bits32 & EOF_BIT))
+			goto next_desc;
+
+complete_frame:
+		napi_gro_frags(&port->napi);
+		skb = NULL;
+		frag_nr = 0;
 		goto next_desc;
 
 err_drop:
diff --git a/drivers/net/ethernet/cortina/gemini.h b/drivers/net/ethernet/cortina/gemini.h
index 76fbccfb82d0..e5f39f00056c 100644
--- a/drivers/net/ethernet/cortina/gemini.h
+++ b/drivers/net/ethernet/cortina/gemini.h
@@ -520,7 +520,7 @@ struct gmac_txdesc {
 union gmac_rxdesc_0 {
 	unsigned int bits32;
 	struct bit_8060 {
-		/* bit 15:0 number of descriptors used for the current frame */
+		/* bit 15:0 transfer buffer size for this descriptor */
 		unsigned int buffer_size:16;
 		/* bit 21:16 number of descriptors used for the current frame */
 		unsigned int desc_count:6;

-- 
2.56.1

