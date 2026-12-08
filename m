Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731845;
	b=SRDr8sFkE42QXa7pOb69B9Ug2osmpVRk6HQ0Rh1phcbck+DlE+uQ6WRYhCfEqktQqpMs
	 JYLTd6e+GtUmUwcroKiRUJ1uPQ7/qxmk1BSDkiGYXOWjnAl+CurJq1enahExJfMfKVsNo
	 CHWiqTTfCxUlz8IW0epVbLBSwtW90SR9UM6O+mrGH3yPJUFx2nPCnBVhz58NzcRQMIwJY
	 Vq4Ar/wHRFeDUfGZC1oTJDy6nPK5PilAEeRGrStkDVsFYEZgcHMuHAUVSZZuKviSOy6mq
	 fXTPFdX+JF7KUzS1mZbKX4P/CaFVYizdnI67McrOW/lgi2GsiFuapKCuvbfseuXQj1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731845;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J901AjPjUvVbHKH6smANxOt098O+z9XHkEDWEBHUtWw=;
	b=ImswElvhZUPZyNbVSD2yVe2jgpYziurVYtzF1PzQ3CPbEDndUzQHCcfYKjJa/vEbimvR
	 Zbn5UHT6J75H36hp0CIiRu4/wLQ9CDMu+fKi2nrZY3CI0ktHhzAxy+Fe2wiCmMw2U60VS
	 pi5p+PQialeZF6Hx8UAvcm1c8vZMqxAahoGhLLfQI2ZjBiDeMdCS7+Tp2BbR7SgEVEBkj
	 Ad1T7b4xnbzt3lcEoR7i6Yov8jk++6ugVTrq0vxV9tqxqf8tbB094oHw4jb7ynbnPM3yg
	 m4X+/W3BXJxjElKLiGCGvPte2jlP7LvkmLvsjZIg6DTltv6FshBc/rksQDjiF6/SFxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ECeRFma0;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D9B606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D9B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ECeRFma0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796731846; x=1828267846;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=J901AjPjUvVbHKH6smANxOt098O+z9XHkEDWEBHUtWw=;
  b=ECeRFma0cb21SskHVv4YnSu2guoJbzx86JMn1ZlhbSuFP8toI1JtI088
   xUrE3euPlyRx56JSk731B/olGJ880HVdbUy64r8yEbsZm2Q12ghda/L0d
   j/ECBUj/GR+8nhvUoCjt9jkg8ncAe59aX5A2kOhG9+7/xUgBFswopBAno
   ZzH38MCVMyv6iJMZAMsZdNX94FiaJORr0+f9Lfv/SLbJL4EMNjqMXU4J2
   h+3BKV0maLAa9NOXlXYSF8//8oJ+lHxfUbvEGY+OaI7jOQi2Y2cYpnMkj
   JkLMkYnNgP5NVo86yBQSy3DL2Jn6DRiUwYvbWrmA2acBsYkTQCMCHkkCR
   g==;
X-CSE-ConnectionGUID: VOP7HK9rRLqrcrurlVsAxg==
X-CSE-MsgGUID: uXfQgpKKTrqsFYlGTY/hnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692995"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692995"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:10:46 -0800
X-CSE-ConnectionGUID: 3Sa3LiMyT1y7Lpsg2vxDRw==
X-CSE-MsgGUID: Ug2iTFhVRM+mqWnoDLa27Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837506"
Received: from boxer.igk.intel.com ([10.102.20.173])
  by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:41 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org,
	magnus.karlsson@intel.com,
	magnus.karlsson@gmail.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	bjorn@kernel.org,
	kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com
Subject: [PATCH net-next v2 06/11] selftests: xsk: pace the TX endpoint by received packets
Date: Tue,  8 Dec 2026 13:09:54 +0100
Message-Id: <20261208120959.1194255-7-magnus.karlsson@intel.com>
X-Mailer: git-send-email 2.38.1
In-Reply-To: <20261208120959.1194255-1-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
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

The TX endpoint stops sending while too many packets are in flight. It
counts each valid packet that it sends as one in flight, and the RX
endpoint reports the packets that it has received, or skipped as
invalid. A USO request is one packet to the TX endpoint but arrives as
one packet per segment, so the count would go negative and no longer
limit what the RX endpoint must take in.

Add extra_rx_pkts to struct pkt, the number of packets beyond the first
that a sent packet arrives as, and count one more than that in flight.
All packet streams so far leave it at 0. The room left for a batch
assumes a packet per descriptor, so also stop a batch before its packets
would arrive as more packets than the UMEM has frames, and hold back the
next packet until there is room for all the packets that it arrives as.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 39 ++++++++++++++++---
 .../testing/selftests/net/lib/xsk/test_xsk.h  |  5 +++
 2 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index f13e1c88d346..b1b6a248e333 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -1344,23 +1344,41 @@ static int receive_pkts(struct test_spec *test)
 	return TEST_PASS;
 }
 
+/* The number of packets that a sent packet arrives as at the RX endpoint */
+static u32 pkt_rx_pkts(const struct pkt *pkt)
+{
+	if (!pkt || !pkt->valid)
+		return 0;
+	return 1 + pkt->extra_rx_pkts;
+}
+
 static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
 		       bool test_timeout)
 {
-	u32 i, idx = 0, valid_pkts = 0, valid_frags = 0, buffer_len;
+	u32 i, idx = 0, valid_pkts = 0, valid_frags = 0, buffer_len, max_in_flight;
 	struct xsk_umem_info *umem = ifobject->xsk_arr[0].umem;
 	struct pkt_stream *pkt_stream = xsk->pkt_stream;
 	bool use_poll = ifobject->use_poll;
 	struct pollfd fds = { };
+	struct pkt *next;
 	int ret;
 
 	buffer_len = pkt_get_buffer_len(umem, pkt_stream->max_pkt_len);
+	max_in_flight = umem_size(umem) / buffer_len;
 	if (pacing_tx_sync())
 		return TEST_FAILURE;
 
-	/* pkts_in_flight might be negative if many invalid packets are sent */
-	if (pkts_in_flight >= (int)((umem_size(umem) - xsk->batch_size * buffer_len) /
-	    buffer_len) && !test_timeout) {
+	next = pkt_stream_get_next_tx_pkt(pkt_stream);
+	if (next)
+		pkt_stream_cancel(pkt_stream);
+
+	/* pkts_in_flight might be negative if many invalid packets are sent.
+	 * A packet may arrive as more packets than a batch leaves room for.
+	 */
+	if ((pkts_in_flight >= (int)((umem_size(umem) - xsk->batch_size * buffer_len) /
+	     buffer_len) ||
+	     pkts_in_flight + (int)pkt_rx_pkts(next) > (int)max_in_flight) &&
+	    !test_timeout) {
 		/* Only RX progress reports can lower pkts_in_flight. */
 		if (xsk_peer_skipped(ctrl_peer)) {
 			ksft_print_msg("RX skipped the case with %d packets in flight\n",
@@ -1411,6 +1429,15 @@ static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
 		if (!pkt)
 			break;
 
+		/* Leave the rest of the batch if it would overflow the RX UMEM. */
+		if (i && !test_timeout &&
+		    pkts_in_flight + (int)(valid_pkts + pkt_rx_pkts(pkt)) >
+		    (int)max_in_flight) {
+			pkt_stream_cancel(pkt_stream);
+			xsk_ring_prod__cancel(&xsk->tx, xsk->batch_size - i);
+			break;
+		}
+
 		nb_frags = pkt_nb_frags(umem->frame_size, pkt_stream, pkt);
 		if (nb_frags > xsk->batch_size - i) {
 			pkt_stream_cancel(pkt_stream);
@@ -1449,8 +1476,8 @@ static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
 			}
 		}
 
-		if (pkt && pkt->valid)
-			valid_pkts++;
+		/* The RX endpoint reports progress in received packets. */
+		valid_pkts += pkt_rx_pkts(pkt);
 		valid_frags += nb_frags;
 	}
 
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index f899d9ba3079..025a7c1c9275 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -205,6 +205,11 @@ struct pkt {
 	 * payload of a received packet starts, 0 but for USO segments.
 	 */
 	u32 payload_off;
+	/* Packets beyond the first that a sent packet arrives as. In a
+	 * stream with an entry per descriptor, set it in every entry of the
+	 * packet.
+	 */
+	u32 extra_rx_pkts;
 };
 
 struct pkt_stream {
-- 
2.38.1

