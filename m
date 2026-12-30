Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673203;
	b=vMBpfKEiKoUxIpCrHRMdw12gQALw6Bll1WPwXYB5QLpVYidABeQ624W4i8JSnrDZ0oaI
	 TVJihJRl/Q3T/YxFEn/ENo+sxoUBcS+CREubn/RqlvmfW0ExBX3QJU53vUDxnqdW1R6Cg
	 7t/l2b2iAzIoomHE5Jnt58ryy6f5m7Ruvvh4pIgSdkzJAsrF57IVkoZHn2giwe/p8zgMD
	 2sYsuqkBIESWBodRT1pzNNb2tQ3s/7q0uui7Aq57SH76JReIzr24+xRymOZw1oR8YNey0
	 7THQ5OgcBFuxUWhSZND3GueHTJLmh8m7jAPPAjmuWszBw4nIZsaSkjVYGte6iKDKOtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673203;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=sp2fPuN5v9FI4jJI5zwokbffXhKRiJKqx8xbPcn9JJA=;
	b=Cnpn7UYsZnyu18uzcX/xLs2TZzLOHgh4qLrO7nW0jhaaa67HGUYFAylxpvLP5uqDYfIg
	 Pap+Gt2kjm1WpqmSB1omCVyBQRgSLpf0SjMQF+WfcPaIrf5VNhbNWKx29JCKnHZE3nWGd
	 KyBLIgPRdnOiyb+sapE0GvyVb7gLhgfJvWMZDfF1IAwzqWQcXrNMsohVHMVDgbt5hXpdI
	 vdHKpALOwtj/TAjCGJgegyRRmAo8TEjGoyyU7TPT72ou9Qq1MEvq2X3Y9VNd4I9TNOQqw
	 CZ1FKGLwxO0l/LF1cSX2/4kg+xeZcxBh0cjqLzw7ycZPfk4vJVrXr0WFvKUZigeDhzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDq54CEO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FC1606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDq54CEO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B32E1F000DB;
	Wed, 30 Dec 2026 23:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673202;
	bh=sp2fPuN5v9FI4jJI5zwokbffXhKRiJKqx8xbPcn9JJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FDq54CEOmazm6rtG/f6ACffNVmBtc9yQPhGhKOQzaGXEY4nAbwRV2jbrsF7YI7+3d
	 0k6D0sNXlJGgTWk81BASpMO7JjfBVJgHIQq4ZELiuMiGMmDwYzXFzeg/XDbfZw4JJn
	 OkqG36Gc7AdS8893QwV0JLctvCzjTamBQJ/LdbSyALCXbxwgCOsO+RUEp0o497HCjz
	 tlRo2pzzJqDwirRP+pQUcBu9cQbgFCNwDs2kb+qLODx+IJ/2PQTPHJX5zJCfpr5elj
	 mUhQXkX7fnpQfuZVf5CoEhHCeTixAH1tEe2jPUCJlO6jPfvtNP7kfz1BcxSklIneOK
	 eWu8Vsf9Ioexg==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:26:14 +0100
Subject: [PATCH net-next v13 11/14] net: ethernet: cortina: Validate RX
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
Message-Id: <20261231-gemini-ethernet-fixes-3-v13-11-b94cbc2739db@kernel.org>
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
index 54a4c1243bc3..3167dfe1f008 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -1814,6 +1814,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 	struct gemini_ethernet_port *port = netdev_priv(netdev);
 	unsigned short m = (1 << port->rxq_order) - 1;
 	struct gemini_ethernet *geth = port->geth;
+	unsigned int freeq_frag_len = 1 << geth->freeq_frag_order;
 	void __iomem *ptr_reg = port->rxq_rwptr;
 	unsigned int frag_nr = port->rx_frag_nr;
 	struct sk_buff *skb = port->rx_skb;
@@ -1890,6 +1891,9 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 			if (!skb)
 				goto err_drop;
 
+			if (frag_len < NET_IP_ALIGN)
+				goto err_drop;
+
 			page_offs += NET_IP_ALIGN;
 			frag_len -= NET_IP_ALIGN;
 			frag_nr = 0;
@@ -1898,15 +1902,33 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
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
@@ -1914,11 +1936,13 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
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
2.98.0

