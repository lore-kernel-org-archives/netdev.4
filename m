Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731864;
	b=JUcKROsW9PXFLO5v+HEBaw6tZl8s+gPI2P/eLXkVPj9i1kAWPemonSs2i2FVaCIKc54v
	 aW9/kjQi/PqOYNHOBAxUbMYh4uACHLQiVUyEJ/2PdF5JVJy6quRyhAs0kaaTTeiCUKDE/
	 QTXROM2mhb0YzEyvwr8fQzRmk3y+JdtSCXQUuNhLSL+0f0Ypnmacsh7TC7OOZI+6SbMRh
	 yLd0m2Lve2CNXdHHrA6G0FEBxMeZ+jzYbrq+pq5q1REbFSEsuGYDUVdzxlLEesYh5pJFb
	 G7HxeuoIeUPD5JoAww3Z3S2rD06PU4YEcxq+pFr835DuBCJlGgkVAPnQq4kSlbwAYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731864;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qSSxfX+FA0WCX6i9fkIiYMxBf2B6lrBfYglZ1tWwItk=;
	b=MaKQgc9Et2ibhnJSNaFN7Ao3M6ZlHQ4i7ojXt3ifw7nBLko7yArnLh8xynTDjixQO2sk
	 KnIV9QjIbEHPGJ++DmTYz5ZmUy7dkyZhqkzfC8fLDPjVqwrQrf6Y7wdipNR8xzMOyF3Ap
	 79mtSYBIj+zg2bcZ/HzsoTRgUJWyx++6E/QAwDfBL626GPr9B4FQw7aCDLtbVBSxPLurq
	 eLMm0P8/tB6+Kw24tUkuSETQKPKlniVpw01xQIKuxQAAygaHOiuFF1JttEAMCJ7rYq+GZ
	 1wLAb+LFTJwqZ/L2qiFhFs+ldKjYCn7Gno8Gle1jhEWD8gHOcB2Psu85V4Pbr3zdxMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KKIclOdl;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269C4606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KKIclOdl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796731865; x=1828267865;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qSSxfX+FA0WCX6i9fkIiYMxBf2B6lrBfYglZ1tWwItk=;
  b=KKIclOdlMcHqMwLxt6uT/Jrf3AtiTO9kQqGh/17Sb8RaOjIaci+JNyJc
   xshPsPS3fEiPWrtTodTjH8X8W6FnE3yPYGlLYnolxfS/IAaKGZC4BSykS
   Rk048lNEnlZqIPwXRUsmr+SP5mYLlbwu0qkLmTH/VBzpxDZInOF5nJ1sG
   /s7AD86urdeiKqbpWOShm/Dneum23Ax7HNLTWSo3Da6kDYYUhHwriclAD
   qwMiS1Ki7UL8nWN+Q5xVDc5dKxtznudNHScqSKAyQZlUued2cRLwzQJUA
   HjtfwYzKweM5mi03bp33JEbTihyHTKL+ZPCAvxdCO4l8NEb8KJyu6SVJh
   A==;
X-CSE-ConnectionGUID: rgxo5aKMRjuHVWvbARIpTA==
X-CSE-MsgGUID: clL3vJndQ1Wm+zoaLnH+jg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5693049"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5693049"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:11:04 -0800
X-CSE-ConnectionGUID: g/WpF79uSgm9krgw/qlqyA==
X-CSE-MsgGUID: N2ddG1kRSCyFs6tD34NumQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837574"
Received: from boxer.igk.intel.com ([10.102.20.173])
  by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:11:00 -0800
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
Subject: [PATCH net-next v2 11/11] selftests: xsk: add a case of invalid USO requests
Date: Tue,  8 Dec 2026 13:09:59 +0100
Message-Id: <20261208120959.1194255-12-magnus.karlsson@intel.com>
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

Add USO_INV_REQUESTS, which sends valid USO requests of two segments
alternating with invalid ones, which the kernel must drop and count in
tx_invalid_descs, in copy and zero-copy mode alike. The invalid
requests have:

- a segment size of 0 or GSO_BY_FRAGS, or one that makes too many
  segments;
- no checksum offload flag, or a wrong checksum offset or IP header
  offset;
- a wrong UDP or IP length;
- a wrong or unknown IP version, or an IPv4 header length below 20
  bytes;
- a protocol other than UDP, an IPv4 fragment, or an IPv6 extension
  header, malformed or well-formed;
- an IP header offset at the UDP header, or a UDP header further from
  the IP header than the IP header says;
- headers longer than the kernel copies, a UDP header past the end of
  the packet, or a first descriptor shorter than the headers;
- UDP_MAX_SEGMENTS + 1 segments;
- a segment size one byte above what the MTU allows, or a single
  datagram larger than the MTU allows;
- a Tx timestamp request, or an unknown metadata flag.

In their place, requests at the limits are valid: UDP_MAX_SEGMENTS
segments, segments of the size that the MTU allows, an IPv4 header
length below 20 bytes over IPv6, and a well-formed extension header over
IPv4, where it does not apply. The RX endpoint checks that the valid
requests arrive in order between the invalid ones, and the TX endpoint
that tx_invalid_descs counts each descriptor of an invalid request.

The longest requests take three descriptors, so the case binds with
XDP_USE_SG and is skipped in zero-copy mode if the driver takes fewer
frags per packet. The MTU limits of the invalid requests are those of
the TX endpoint, which keeps a larger MTU in SKB mode. xsk.py skips the
case if NETIF has a gso_max_segs below UDP_MAX_SEGMENTS, as the request
of UDP_MAX_SEGMENTS segments is then dropped.

A USO request now carries its segment size and whether it is invalid,
and pkt_stream_uso() takes the Tx metadata function.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 tools/testing/selftests/drivers/net/xsk.py    |   7 +
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 358 +++++++++++++++++-
 .../testing/selftests/net/lib/xsk/test_xsk.h  |   2 +
 3 files changed, 355 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/xsk.py b/tools/testing/selftests/drivers/net/xsk.py
index 3e0c78182ccd..f8370596c8ae 100755
--- a/tools/testing/selftests/drivers/net/xsk.py
+++ b/tools/testing/selftests/drivers/net/xsk.py
@@ -112,6 +112,8 @@ TX_SKB = "tx-skb"
 # whole to its peer, and offers no segmentation once the peer has a native
 # XDP program.
 USO_PREFIX = "USO"
+# UDP_MAX_SEGMENTS, the segments of a valid request in USO_INV_REQUESTS
+USO_MAX_SEGS = 128
 # Remote features that can merge the segments of a USO request again
 UDP_GRO_FEATURES = ("rx-udp-gro-forwarding", "rx-gro-list")
 
@@ -304,6 +306,11 @@ def _setup_uso(cfg, case):
         dev = cfg.netnl.dev_get({"ifindex": cfg.ifindex})
         if "tx-uso-zc" not in dev.get("xsk-features", []):
             raise KsftSkipEx(f"{cfg.ifname} does not report tx-uso-zc")
+    if case.name == "USO_INV_REQUESTS":
+        link = ip(f"-d link show dev {cfg.ifname}", json=True)[0]
+        if link.get("gso_max_segs", USO_MAX_SEGS) < USO_MAX_SEGS:
+            raise KsftSkipEx(f"{cfg.ifname} has a gso_max_segs below "
+                             f"{USO_MAX_SEGS}")
 
     feat = ethtool(f"-k {cfg.remote_ifname}", json=True, host=cfg.remote)[0]
     set_ethtool_feat(cfg.remote_ifname, feat,
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index 00d04663b28f..6193381820df 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -2684,6 +2684,10 @@ struct uso_req {
 	u32 words;
 	u32 nb_frags;
 	u32 desc_len[USO_MAX_DESCS - 1];
+	/* Segment size, 0 for USO_SEGMENT_SIZE, and a multiple of 4 */
+	u32 seg_size;
+	/* Dropped by the kernel, so not received */
+	bool invalid;
 };
 
 /* The UDP payload of a request starts with PKT_HDR_PAD bytes. These leave
@@ -2727,13 +2731,19 @@ static void uso_tx_meta(struct xsk_tx_metadata *meta, void *data,
 	udp->check = uso_csum_seed(len - thoff);
 }
 
+static u32 uso_seg_size(const struct uso_req *req)
+{
+	return req->seg_size ?: USO_SEGMENT_SIZE;
+}
+
 /* Replace the streams with nb_pkts USO requests, request i taking the form
  * of reqs[i % nb_reqs]. The TX stream has an entry per descriptor, and the
  * RX stream one per segment, each with the headers of the request in front
- * of its part of the UDP payload.
+ * of its part of the UDP payload. An invalid request is dropped, so it has a
+ * single invalid entry in the RX stream instead.
  */
 static int pkt_stream_uso(struct test_spec *test, const struct uso_req *reqs,
-			  u32 nb_reqs, u32 nb_pkts)
+			  u32 nb_reqs, u32 nb_pkts, tx_meta_func_t tx_meta)
 {
 	u32 hdr_len = PKT_HDR_SIZE - PKT_HDR_PAD, nb_tx = 0, nb_rx = 0;
 	struct pkt_stream *tx, *rx;
@@ -2744,8 +2754,11 @@ static int pkt_stream_uso(struct test_spec *test, const struct uso_req *reqs,
 		const struct uso_req *req = &reqs[i % nb_reqs];
 
 		nb_tx += req->nb_frags;
-		nb_rx += ceil_u32(PKT_HDR_PAD + req->words * sizeof(u32),
-				  USO_SEGMENT_SIZE);
+		if (req->invalid)
+			nb_rx++;
+		else
+			nb_rx += ceil_u32(PKT_HDR_PAD + req->words * sizeof(u32),
+					  uso_seg_size(req));
 	}
 
 	tx = __pkt_stream_alloc(nb_tx);
@@ -2761,8 +2774,10 @@ static int pkt_stream_uso(struct test_spec *test, const struct uso_req *reqs,
 	for (i = 0; i < nb_pkts; i++) {
 		const struct uso_req *req = &reqs[i % nb_reqs];
 		u32 payload = PKT_HDR_PAD + req->words * sizeof(u32);
-		u32 segs = ceil_u32(payload, USO_SEGMENT_SIZE);
+		u32 seg_size = uso_seg_size(req);
+		u32 segs = req->invalid ? 1 : ceil_u32(payload, seg_size);
 		u32 left = hdr_len + payload;
+		bool valid = !req->invalid;
 
 		for (j = 0; j < req->nb_frags; j++, tx_pkt++) {
 			tx_pkt->len = j < req->nb_frags - 1 ? req->desc_len[j] : left;
@@ -2777,19 +2792,19 @@ static int pkt_stream_uso(struct test_spec *test, const struct uso_req *reqs,
 		}
 
 		for (j = 0; j < segs; j++, rx_pkt++) {
-			rx_pkt->payload_off = j * USO_SEGMENT_SIZE;
-			rx_pkt->len = hdr_len + min_t(u32, USO_SEGMENT_SIZE,
+			rx_pkt->payload_off = j * seg_size;
+			rx_pkt->len = hdr_len + min_t(u32, seg_size,
 						      payload - rx_pkt->payload_off);
 			rx_pkt->pkt_nb = i;
-			rx_pkt->valid = true;
+			rx_pkt->valid = valid;
 			rx->max_pkt_len = max(rx->max_pkt_len, rx_pkt->len);
+			rx->nb_valid_entries += valid;
 		}
 	}
 
 	tx->nb_valid_entries = nb_tx;
 	tx->verbatim = true;
-	tx->tx_meta = uso_tx_meta;
-	rx->nb_valid_entries = nb_rx;
+	tx->tx_meta = tx_meta;
 	rx->check_hdrs = true;
 
 	test->ifobj_tx->xsk->pkt_stream = tx;
@@ -2817,7 +2832,8 @@ static int validate_tx_no_invalid_descs(struct ifobject *ifobject)
 
 int testapp_uso(struct test_spec *test)
 {
-	if (pkt_stream_uso(test, uso_reqs, ARRAY_SIZE(uso_reqs), USO_NB_PKTS))
+	if (pkt_stream_uso(test, uso_reqs, ARRAY_SIZE(uso_reqs), USO_NB_PKTS,
+			   uso_tx_meta))
 		return TEST_FAILURE;
 	test->ifobj_tx->validation_func = validate_tx_no_invalid_descs;
 	return testapp_validate_traffic(test);
@@ -2838,12 +2854,330 @@ int testapp_uso_mb(struct test_spec *test)
 
 	test->ifobj_tx->bind_flags |= XDP_USE_SG;
 	if (pkt_stream_uso(test, uso_mb_reqs, ARRAY_SIZE(uso_mb_reqs),
-			   USO_NB_PKTS_MB))
+			   USO_NB_PKTS_MB, uso_tx_meta))
 		return TEST_FAILURE;
 	test->ifobj_tx->validation_func = validate_tx_no_invalid_descs;
 	return testapp_validate_traffic(test);
 }
 
+/* USO requests that the kernel must drop and count in tx_invalid_descs, in
+ * copy and zero-copy mode alike, and valid requests at the limits.
+ */
+enum uso_inv {
+	USO_INV_ZERO_SIZE,
+	USO_INV_GSO_BY_FRAGS,
+	USO_INV_NO_CHECKSUM,
+	USO_INV_CSUM_OFFSET,
+	USO_INV_NETWORK_OFFSET,
+	USO_INV_UDP_LENGTH,
+	USO_INV_IP_LENGTH,
+	USO_INV_IP_VERSION,
+	/* An IP version other than 4 and 6 */
+	USO_INV_UNKNOWN_IP_VERSION,
+	/* An IPv4 header length below 20 bytes, valid over IPv6 */
+	USO_INV_IHL,
+	USO_INV_PROTOCOL,
+	/* An IPv4 fragment, or an IPv6 next header other than UDP */
+	USO_INV_FRAGMENT,
+	/* A well-formed IPv6 extension header, valid over IPv4 */
+	USO_INV_EXT_HEADER,
+	/* The IP header offset at the UDP header */
+	USO_INV_NO_IP_HEADER,
+	/* The UDP header further from the IP header than the IP header says */
+	USO_INV_UDP_OFFSET,
+	/* Headers longer than the kernel copies */
+	USO_INV_HDR_TOO_LONG,
+	/* A UDP header past the end of the packet */
+	USO_INV_HDR_PAST_END,
+	/* A first descriptor shorter than the headers */
+	USO_INV_SPLIT_HEADER,
+	USO_INV_TOO_MANY_SEGS,
+	/* UDP_MAX_SEGMENTS segments, which is valid, and one more */
+	USO_INV_MAX_SEGS,
+	USO_INV_MAX_SEGS_PLUS_ONE,
+	/* Segments of the size that the MTU allows, which is valid, and of
+	 * one byte more, and a single datagram larger than the MTU allows
+	 */
+	USO_INV_MAX_SEG_SIZE,
+	USO_INV_SEG_SIZE_ABOVE_MTU,
+	USO_INV_DATAGRAM_ABOVE_MTU,
+	USO_INV_TIMESTAMP,
+	USO_INV_UNKNOWN_FLAG,
+	USO_INV_MAX,
+};
+
+#define USO_INV_ROUNDS		4
+/* The More Fragments flag of IPv4, which linux/ip.h lacks */
+#define USO_IP_MF		0x2000
+/* The longest headers that the kernel copies, XSK_TX_USO_MAX_HEADER */
+#define USO_MAX_HEADER		256
+/* UDP_MAX_SEGMENTS, the most segments of a request */
+#define USO_MAX_SEGS		128
+#define USO_MIN_SEG_SIZE	64
+
+/* Request 2 * k is valid, and request 2 * k + 1 is of kind k. */
+static struct uso_req uso_inv_reqs[2 * USO_INV_MAX];
+/* The MTU of the TX endpoint */
+static u32 uso_tx_mtu;
+
+static const struct uso_req *uso_inv_req(u32 pkt_nb)
+{
+	return &uso_inv_reqs[pkt_nb % ARRAY_SIZE(uso_inv_reqs)];
+}
+
+static enum uso_inv uso_inv_kind(u32 pkt_nb)
+{
+	return pkt_nb % ARRAY_SIZE(uso_inv_reqs) / 2;
+}
+
+/* A request that carries words payload words in descriptors of
+ * USO_MAX_DESC_LEN bytes
+ */
+static void uso_inv_set_len(struct uso_req *req, u32 words)
+{
+	u32 len = PKT_HDR_SIZE + words * sizeof(u32);
+
+	req->words = words;
+	req->nb_frags = ceil_u32(len, USO_MAX_DESC_LEN);
+	req->desc_len[0] = USO_MAX_DESC_LEN;
+	req->desc_len[1] = USO_MAX_DESC_LEN;
+}
+
+static int uso_inv_init(struct test_spec *test)
+{
+	u32 ip_hdr_len = flow_family == AF_INET6 ? sizeof(struct ipv6hdr) :
+						   sizeof(struct iphdr);
+	u32 hdr_len = PKT_HDR_SIZE - PKT_HDR_PAD, max_payload, k;
+	struct ifobject *ifobj_tx = test->ifobj_tx;
+	bool ipv6 = flow_family == AF_INET6;
+
+	/* An SKB-mode endpoint keeps a larger MTU, see mtu_change_needed().
+	 * Only the TX endpoint uses it, and only for invalid requests, as the
+	 * RX endpoint does not know it.
+	 */
+	uso_tx_mtu = test->mtu;
+	if (test->mode == TEST_MODE_SKB && ifobj_is_local(ifobj_tx))
+		uso_tx_mtu = max_t(u32, uso_tx_mtu, ifobj_tx->dev_mtu);
+	max_payload = uso_tx_mtu - ip_hdr_len - sizeof(struct udphdr);
+
+	for (k = 0; k < USO_INV_MAX; k++) {
+		struct uso_req *req = &uso_inv_reqs[2 * k + 1];
+
+		/* Two segments, and three for the invalid one */
+		uso_inv_reqs[2 * k] = (struct uso_req){699, 1};
+		*req = (struct uso_req){1000, 1};
+		req->invalid = true;
+
+		switch (k) {
+		case USO_INV_IHL:
+			req->invalid = !ipv6;
+			break;
+		case USO_INV_EXT_HEADER:
+			req->invalid = ipv6;
+			break;
+		case USO_INV_HDR_PAST_END:
+			/* Short enough for its headers to be copied */
+			req->words = 10;
+			break;
+		case USO_INV_SPLIT_HEADER:
+			req->nb_frags = 2;
+			req->desc_len[0] = hdr_len - 1;
+			break;
+		case USO_INV_MAX_SEGS:
+		case USO_INV_MAX_SEGS_PLUS_ONE:
+			/* The pad takes the payload to 2 bytes below a multiple
+			 * of the segment size, or 2 bytes above it.
+			 */
+			uso_inv_set_len(req, USO_MAX_SEGS * USO_MIN_SEG_SIZE / 4 -
+					(k == USO_INV_MAX_SEGS));
+			req->seg_size = USO_MIN_SEG_SIZE;
+			req->invalid = k == USO_INV_MAX_SEGS_PLUS_ONE;
+			break;
+		case USO_INV_MAX_SEG_SIZE:
+			/* At the limit with the MTU of the case, which the TX
+			 * endpoint has unless SKB mode keeps a larger one.
+			 */
+			req->seg_size = test->mtu - ip_hdr_len - sizeof(struct udphdr);
+			req->invalid = false;
+			break;
+		case USO_INV_SEG_SIZE_ABOVE_MTU:
+			/* A payload longer than the segment, as the kernel
+			 * checks the shorter of the two against the MTU
+			 */
+			uso_inv_set_len(req, max_t(u32, req->words,
+						   (max_payload + 1) / 4 + 1));
+			req->seg_size = max_payload + 1;
+			break;
+		case USO_INV_DATAGRAM_ABOVE_MTU:
+			uso_inv_set_len(req, (max_payload - PKT_HDR_PAD) / 4 + 1);
+			req->seg_size = PKT_HDR_PAD + req->words * sizeof(u32);
+			break;
+		}
+		if (req->nb_frags > USO_MAX_DESCS)
+			return -EMSGSIZE;
+	}
+
+	return 0;
+}
+
+static void uso_inv_tx_meta(struct xsk_tx_metadata *meta, void *data,
+			    const struct pkt *pkt, u32 len)
+{
+	u32 thoff = PKT_HDR_SIZE - PKT_HDR_PAD - sizeof(struct udphdr);
+	const struct uso_req *req = uso_inv_req(pkt->pkt_nb);
+	struct ipv6hdr *ip6 = data + sizeof(struct ethhdr);
+	struct iphdr *ip = data + sizeof(struct ethhdr);
+	struct udphdr *udp = data + thoff;
+	bool ipv6 = flow_family == AF_INET6;
+
+	uso_tx_meta(meta, data, pkt, len);
+	meta->request.segment_size = uso_seg_size(req);
+	if (!(pkt->pkt_nb % 2))
+		return;
+
+	switch (uso_inv_kind(pkt->pkt_nb)) {
+	case USO_INV_ZERO_SIZE:
+		meta->request.segment_size = 0;
+		break;
+	case USO_INV_GSO_BY_FRAGS:
+		meta->request.segment_size = 0xffff;
+		break;
+	case USO_INV_NO_CHECKSUM:
+		meta->flags &= ~XDP_TXMD_FLAGS_CHECKSUM;
+		break;
+	case USO_INV_CSUM_OFFSET:
+		meta->request.csum_offset = 0;
+		break;
+	case USO_INV_NETWORK_OFFSET:
+		meta->request.network_offset++;
+		break;
+	case USO_INV_UDP_LENGTH:
+		udp->len = htons(ntohs(udp->len) - 1);
+		break;
+	case USO_INV_IP_LENGTH:
+		if (ipv6)
+			ip6->payload_len = htons(ntohs(ip6->payload_len) - 1);
+		else
+			ip->tot_len = htons(ntohs(ip->tot_len) - 1);
+		break;
+	case USO_INV_IP_VERSION:
+		if (ipv6)
+			ip6->version = 4;
+		else
+			ip->version = 6;
+		break;
+	case USO_INV_UNKNOWN_IP_VERSION:
+		if (ipv6)
+			ip6->version = 5;
+		else
+			ip->version = 5;
+		break;
+	case USO_INV_IHL:
+		if (!ipv6)
+			ip->ihl = 4;
+		break;
+	case USO_INV_PROTOCOL:
+		if (ipv6)
+			ip6->nexthdr = IPPROTO_TCP;
+		else
+			ip->protocol = IPPROTO_TCP;
+		break;
+	case USO_INV_FRAGMENT:
+		if (ipv6)
+			ip6->nexthdr = IPPROTO_DSTOPTS;
+		else
+			ip->frag_off = htons(USO_IP_MF);
+		break;
+	case USO_INV_EXT_HEADER:
+		if (ipv6) {
+			/* Destination options of 8 bytes, which are padding,
+			 * in front of the UDP header, which moves into the
+			 * payload as the packet keeps its length.
+			 */
+			static const u8 opts[8] = {IPPROTO_UDP, 0, 1, 4};
+			struct udphdr *moved = data + thoff + sizeof(opts);
+
+			memcpy(moved, udp, sizeof(*udp));
+			memcpy(udp, opts, sizeof(opts));
+			ip6->nexthdr = IPPROTO_DSTOPTS;
+			moved->len = htons(ntohs(moved->len) - sizeof(opts));
+			moved->check = uso_csum_seed(ntohs(moved->len));
+			meta->request.csum_start += sizeof(opts);
+		}
+		break;
+	case USO_INV_NO_IP_HEADER:
+		meta->request.network_offset = meta->request.csum_start;
+		break;
+	case USO_INV_UDP_OFFSET:
+		meta->request.csum_start += 8;
+		break;
+	case USO_INV_HDR_TOO_LONG:
+		meta->request.csum_start = USO_MAX_HEADER;
+		break;
+	case USO_INV_HDR_PAST_END:
+		meta->request.csum_start = len - sizeof(*udp) + 1;
+		break;
+	case USO_INV_TOO_MANY_SEGS:
+		meta->request.segment_size = 1;
+		break;
+	case USO_INV_TIMESTAMP:
+		meta->flags |= XDP_TXMD_FLAGS_TIMESTAMP;
+		break;
+	case USO_INV_UNKNOWN_FLAG:
+		meta->flags |= 1ULL << 63;
+		break;
+	default:
+		break;
+	}
+}
+
+static int validate_uso_tx_invalid_descs(struct ifobject *ifobject)
+{
+	struct pkt_stream *pkt_stream = ifobject->xsk->pkt_stream;
+	struct xdp_statistics stats;
+	u32 i, expected = 0;
+	int err;
+
+	err = get_xsk_stats(ifobject->xsk->xsk, &stats);
+	if (err)
+		return TEST_FAILURE;
+
+	/* Each descriptor of a dropped request counts. */
+	for (i = 0; i < pkt_stream->nb_pkts; i++)
+		expected += uso_inv_req(pkt_stream->pkts[i].pkt_nb)->invalid;
+	if (stats.tx_invalid_descs != expected) {
+		ksft_print_msg("[%s] tx_invalid_descs incorrect. Got [%llu] expected [%u]\n",
+			       __func__, (unsigned long long)stats.tx_invalid_descs,
+			       expected);
+		return TEST_FAILURE;
+	}
+
+	return TEST_PASS;
+}
+
+int testapp_uso_inv(struct test_spec *test)
+{
+	if (test->mode == TEST_MODE_ZC &&
+	    xsk_get_cap(test, xdp_zc_max_segs) < USO_MAX_DESCS) {
+		ksft_print_msg("Zero-copy takes fewer than %u frags per packet.\n",
+			       USO_MAX_DESCS);
+		return TEST_SKIP;
+	}
+
+	if (uso_inv_init(test)) {
+		ksft_print_msg("A request above an MTU of %u takes more than %u frags.\n",
+			       uso_tx_mtu, USO_MAX_DESCS);
+		return TEST_SKIP;
+	}
+	test->ifobj_tx->bind_flags |= XDP_USE_SG;
+	if (pkt_stream_uso(test, uso_inv_reqs, ARRAY_SIZE(uso_inv_reqs),
+			   ARRAY_SIZE(uso_inv_reqs) * USO_INV_ROUNDS,
+			   uso_inv_tx_meta))
+		return TEST_FAILURE;
+	test->ifobj_tx->validation_func = validate_uso_tx_invalid_descs;
+	return testapp_validate_traffic(test);
+}
+
 int xsk_load_xdp_programs(struct ifobject *ifobj)
 {
 	ifobj->xdp_progs = xsk_xdp_progs__open_and_load();
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 837ec186ac8a..fedfa2d0f8db 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -322,6 +322,7 @@ int testapp_unaligned_inv_desc_4001_frame(struct test_spec *test);
 int testapp_unaligned_inv_desc_mb(struct test_spec *test);
 int testapp_uso(struct test_spec *test);
 int testapp_uso_mb(struct test_spec *test);
+int testapp_uso_inv(struct test_spec *test);
 int testapp_xdp_drop(struct test_spec *test);
 int testapp_xdp_metadata(struct test_spec *test);
 int testapp_xdp_metadata_mb(struct test_spec *test);
@@ -393,6 +394,7 @@ static const struct test_spec generic_tests[] = {
 static const struct test_spec hw_uso_tests[] = {
 	{.name = "USO", .test_func = testapp_uso},
 	{.name = "USO_MULTI_BUFF", .test_func = testapp_uso_mb},
+	{.name = "USO_INV_REQUESTS", .test_func = testapp_uso_inv},
 };
 
 /* A test ID is the index of the test in these arrays taken in order. */
-- 
2.38.1

