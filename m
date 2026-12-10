Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887841;
	b=lu1MsBRsCyDe3i0ZUoH29tl6M3fCz2gtZ6K243ZnnBHjsnqLYZ7flPQYA/FsCS2I0DzM
	 5AFZ01HGHDnX2Rs18IxDraVl0JbtJJH9H718/saf5XFggP1rzvj8ic37aIK2RzB6KgHj1
	 UsgHwpGhaFpjOAXy/jv+jO0X13iz5+otibNAxp7cK2FVIw2arlZ0KTq1sOL4clddxHflU
	 /xCkPn5w/6bodIqaLJhloA5+ylt480cbr4l5zbrTuwAmIM5M+PGQb4IRMpgaQoYn2+jMN
	 46DDMAKLLGDaep0PqF6yqPGJInDQ/LRNX1DTBAkTnRDPL9cZCBkXhsujGfB3I9DMdxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NJ0nDGuSQ56w5opG3tdS7hcUGy9C0z264BBebCydOQQ=;
	b=X8z/yYDmtTUzI+HYIJDseQpN64ZnkucJKx+52xMKz2uBLUwOgsqvEhrpEaTRGJRxSf2v
	 Dwli/LF1ljD8LB3zzJBu7eNYXNCO/yrwa1JaCwhAKIx3eBalqgNhlggqZptKnMvwyWd/a
	 rCiJ7lSPs0c0OwX/SCMrQ3BBLzibHEzCEK9dIrIQtn5poRuLUG5Vfa/EFFGEI4zQCTafb
	 aOkMfvE9zt6t1XZHL+GoSSb7t4ulj4QoFarSw8yuXHSywkkUXhM9wLduoYetw5dRQZrx9
	 ki+eBbi2g10F8bU7t2aTAnfQbkPdbBG/Wb+uHQbWZLVfIZ3LyMdgZqWXkQOUKoegurg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeqqvfD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D1D606A696
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeqqvfD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A21B1F00A04;
	Thu, 10 Dec 2026 07:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887840;
	bh=NJ0nDGuSQ56w5opG3tdS7hcUGy9C0z264BBebCydOQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KeqqvfD3HgbAuH28ue92KlEcJzMg9N89alxmRE+y/ReapOnhxDNkKNiuKsVDVpM0F
	 qFH7YGneksUXDxEI60kn4TZw9gsfNHcUysdqsy+4sHXOHKYyfDWFji/HKwitUmzWes
	 SAsjbi+pAbJEVSvURha1PG+YzT6/ZKpf2fj7f0ofs/ZEUlGbhpch01Ms79mL023oqG
	 YpLG3Ee8NAH6/uCY6g0GT7fpNoyBPfkFMhTv4UlW1IDhsrYStnfHgJDe50b6FevUmw
	 3MYGMpFTVFSHPdZSOmN4Xv6MfQJZKAeRUNcNwSIpGW86MuUQORk77GDgVOZBuKjWNq
	 4dZwfzQdx0z4Q==
From: Mika Westerberg <westeri@kernel.org>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sanath S <Sanath.S@amd.com>,
	Basavaraj.Natikar@amd.com,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v4 2/4] net: thunderbolt: Stop queueing Rx buffers if allocation fails
Date: Thu, 10 Dec 2026 09:30:27 +0200
Message-ID: <20261210073029.202930-3-westeri@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210073029.202930-1-westeri@kernel.org>
References: <20261210073029.202930-1-westeri@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: "Mika Westerberg (Intel)" <westeri@kernel.org>

Sashiko pointed out that there is a bug in the driver when Rx buffer
allocation fails, we silently release the memory but leave the
descriptor in the hardware ring. This could cause all kinds of memory
corruption to happen. Fix this by making tbnet_alloc_rx_buffers() not
release the buffers already queued and modify the call sites accordingly.

If tbnet_poll() runs out of Rx buffers and was not able to post new ones
it keeps the polling enabled to allow retrying the allocation in the
next pass. We prevent tbnet_poll() from being called when the connection
is torn down and buffers are released by disabling NAPI before the rings
are stopped (and enabling it only after the rings are started and Rx
buffers are filled in).

Fixes: e69b6c02b4c3 ("net: Add support for networking over Thunderbolt cable")
Closes: https://sashiko.dev/#/patchset/20260902082128.1148463-1-mika.westerberg%40linux.intel.com
Cc: stable@vger.kernel.org
Signed-off-by: Mika Westerberg (Intel) <westeri@kernel.org>
---
 drivers/net/thunderbolt/main.c | 73 ++++++++++++++++++++++++----------
 1 file changed, 51 insertions(+), 22 deletions(-)

diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
index 7cda0f70a1f8..3cec554c4155 100644
--- a/drivers/net/thunderbolt/main.c
+++ b/drivers/net/thunderbolt/main.c
@@ -413,6 +413,8 @@ static void tbnet_tear_down(struct tbnet *net, bool send_logout)
 		if (ret)
 			netdev_warn(net->dev, "failed to disable DMA paths\n");
 
+		napi_disable(&net->napi);
+
 		tb_ring_stop(net->rx_ring.ring);
 		tb_ring_stop(net->tx_ring.ring);
 		tbnet_free_buffers(&net->rx_ring);
@@ -519,7 +521,7 @@ static unsigned int tbnet_available_buffers(const struct tbnet_ring *ring)
 static int tbnet_alloc_rx_buffers(struct tbnet *net, unsigned int nbuffers)
 {
 	struct tbnet_ring *ring = &net->rx_ring;
-	int ret;
+	int ret = 0;
 
 	while (nbuffers--) {
 		struct device *dma_dev = tb_ring_dma_device(ring->ring);
@@ -537,14 +539,16 @@ static int tbnet_alloc_rx_buffers(struct tbnet *net, unsigned int nbuffers)
 		tf->page = dev_alloc_pages(TBNET_RX_PAGE_ORDER);
 		if (!tf->page) {
 			ret = -ENOMEM;
-			goto err_free;
+			break;
 		}
 
 		dma_addr = dma_map_page(dma_dev, tf->page, 0,
 					TBNET_RX_PAGE_SIZE, DMA_FROM_DEVICE);
 		if (dma_mapping_error(dma_dev, dma_addr)) {
+			__free_pages(tf->page, TBNET_RX_PAGE_ORDER);
+			tf->page = NULL;
 			ret = -ENOMEM;
-			goto err_free;
+			break;
 		}
 
 		tf->frame.buffer_phy = dma_addr;
@@ -553,16 +557,19 @@ static int tbnet_alloc_rx_buffers(struct tbnet *net, unsigned int nbuffers)
 		trace_tbnet_alloc_rx_frame(index, tf->page, dma_addr,
 					   DMA_FROM_DEVICE);
 
-		tb_ring_rx_more(ring->ring, &tf->frame);
+		ret = tb_ring_rx_more(ring->ring, &tf->frame);
+		if (ret) {
+			dma_unmap_page(dma_dev, dma_addr, TBNET_RX_PAGE_SIZE,
+				       DMA_FROM_DEVICE);
+			__free_pages(tf->page, TBNET_RX_PAGE_ORDER);
+			tf->page = NULL;
+			break;
+		}
 
 		ring->prod++;
 	}
 
 	tb_ring_notify(ring->ring);
-	return 0;
-
-err_free:
-	tbnet_free_buffers(ring);
 	return ret;
 }
 
@@ -691,7 +698,15 @@ static void tbnet_connected_work(struct work_struct *work)
 
 	ret = tbnet_alloc_tx_buffers(net);
 	if (ret)
-		goto err_free_rx_buffers;
+		goto err_stop_rings;
+
+	napi_enable(&net->napi);
+	/* Unmasks the ring interrupt if it was masked. The
+	 * local_bh_enable() triggers tbnet_poll() to run immediately.
+	 */
+	local_bh_disable();
+	napi_schedule(&net->napi);
+	local_bh_enable();
 
 	ret = tb_xdomain_enable_paths(net->xd, net->local_transmit_path,
 				      net->tx_ring.ring->hop,
@@ -699,7 +714,7 @@ static void tbnet_connected_work(struct work_struct *work)
 				      net->rx_ring.ring->hop);
 	if (ret) {
 		netdev_err(net->dev, "failed to enable DMA paths\n");
-		goto err_free_tx_buffers;
+		goto err_napi;
 	}
 
 	netif_carrier_on(net->dev);
@@ -708,13 +723,13 @@ static void tbnet_connected_work(struct work_struct *work)
 	netdev_dbg(net->dev, "network traffic started\n");
 	return;
 
-err_free_tx_buffers:
-	tbnet_free_buffers(&net->tx_ring);
-err_free_rx_buffers:
-	tbnet_free_buffers(&net->rx_ring);
+err_napi:
+	napi_disable(&net->napi);
 err_stop_rings:
 	tb_ring_stop(net->rx_ring.ring);
 	tb_ring_stop(net->tx_ring.ring);
+	tbnet_free_buffers(&net->rx_ring);
+	tbnet_free_buffers(&net->tx_ring);
 	tb_xdomain_release_in_hopid(net->xd, net->remote_transmit_path);
 	tbnet_connect_failed(net);
 }
@@ -843,9 +858,16 @@ static bool tbnet_check_frame(struct tbnet *net, const struct tbnet_frame *tf,
 static int tbnet_poll(struct napi_struct *napi, int budget)
 {
 	struct tbnet *net = container_of(napi, struct tbnet, napi);
-	unsigned int cleaned_count = tbnet_available_buffers(&net->rx_ring);
 	struct device *dma_dev = tb_ring_dma_device(net->rx_ring.ring);
-	unsigned int rx_packets = 0;
+	unsigned int cleaned_count, rx_packets = 0;
+	bool no_buffers = false;
+
+	if (!budget)
+		return 0;
+
+	/* Buffers a previous run was not able to return to the ring */
+	cleaned_count = tb_ring_size(net->rx_ring.ring) -
+			tbnet_available_buffers(&net->rx_ring);
 
 	while (rx_packets < budget) {
 		const struct thunderbolt_ip_frame_header *hdr;
@@ -862,7 +884,9 @@ static int tbnet_poll(struct napi_struct *napi, int budget)
 		 * time.
 		 */
 		if (cleaned_count >= MAX_SKB_FRAGS) {
-			tbnet_alloc_rx_buffers(net, cleaned_count);
+			if (tbnet_alloc_rx_buffers(net, cleaned_count) ==
+			    -ENOMEM)
+				no_buffers = true;
 			cleaned_count = 0;
 		}
 
@@ -934,12 +958,20 @@ static int tbnet_poll(struct napi_struct *napi, int budget)
 		}
 	}
 
-	if (cleaned_count)
-		tbnet_alloc_rx_buffers(net, cleaned_count);
+	if (cleaned_count &&
+	    tbnet_alloc_rx_buffers(net, cleaned_count) == -ENOMEM)
+		no_buffers = true;
 
 	if (rx_packets >= budget)
 		return budget;
 
+	/*
+	 * We were not able to fill the RX ring for more buffers on this
+	 * run. Keep the polling enabled to retry the allocation.
+	 */
+	if (no_buffers && !tbnet_available_buffers(&net->rx_ring))
+		return budget;
+
 	napi_complete_done(napi, rx_packets);
 	/* Re-enable the ring interrupt */
 	tb_ring_poll_complete(net->rx_ring.ring);
@@ -1005,7 +1037,6 @@ static int tbnet_open(struct net_device *dev)
 	tb_ring_throttling(net->tx_ring.ring, TBNET_THROTTLING);
 	tb_ring_throttling(net->rx_ring.ring, TBNET_THROTTLING);
 
-	napi_enable(&net->napi);
 	start_login(net);
 
 	return 0;
@@ -1015,8 +1046,6 @@ static int tbnet_stop(struct net_device *dev)
 {
 	struct tbnet *net = netdev_priv(dev);
 
-	napi_disable(&net->napi);
-
 	disable_work_sync(&net->disconnect_work);
 	tbnet_tear_down(net, true);
 
-- 
2.53.0

