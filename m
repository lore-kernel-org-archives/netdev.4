Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731842;
	b=0ImFAImpmnhWfyQh1+wo5ISKcUcmLjJo85gfTCSYm8OwnAsFnxVXvW8qAbGco594iYl3
	 /IozMI3v+aXNa0ESj7VIKDw09x2tVUqFGIYbItPa0/MLo4W/nxfUIfZgKYZv08LSMtGnq
	 64hdZev/s2IDqp6Ou7iZT3g32q9DAjXBynbyn6F6jLtezpOsdTZbmqs5nNVADhk4V6BDd
	 rdlrj2C32VBaD1rfLD559ynPW716MKBT1yYDEKCCclkk/LfJ8HsJo436twfEqgO4B/xcl
	 KMaNkPPIN2wKBkGgsU5JLWT4xncqGQL5xMlVr0KQ+T71uJn/qqgNnfTCs6iHDFV3dug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731842;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Ccz8Gcl44skZ3nLlohjQbhQ9L03Y7nkOfx+pIYpcyg=;
	b=U+mPgJvzdK5AbW3j0oY5MyK16HNbH3CAGg/ZjbKTlnEhqV0/QNyK8LzakUZrKfs3m0ia
	 a/Pg6rGqriSPuE6T8S141LQQo8mQVasIhe39b9/h2SkywLQYtyM+3OmlUDdX/t84J2zMg
	 d+DGQiTvub31pgODbSA0YGK9PIbuwTF/Bkr2OfJrWnfQAcB3Gy0rLLDZs7y9/BSqqSHau
	 EegMT1ZYiQ0d6B0QYXALFZpCjOUpMkd/ip3DIRQVjMI6qyIhLPYTRYZpkqDjK0u9RbHUd
	 WxJIqnM/tg/6n9Hw7gueoqvC6DQ4cLqwWYvzKXK+mlYztsVDNxizfwxkvqX5tVx/DWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHwH8zHv;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC624606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC624606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHwH8zHv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796731842; x=1828267842;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8Ccz8Gcl44skZ3nLlohjQbhQ9L03Y7nkOfx+pIYpcyg=;
  b=OHwH8zHvBmEdRk6kRK5cB8u2M4RM6OqvtuAGAPH4pWkrWjalf6WKDfjS
   uXwWiVS9ZtA5//Zz1STI2AIw2iJr0ueUqh8hVOlW2G4WEzbx0WXx9o8MZ
   cTA5B3/xhD4M6h5y+Koaya0NHfLxayBL45pNKg9rX9znnTgyKoLWLFlU9
   eoShZSWsu90K5nLMEKWrSBe/NNYJY6sZaqbZIwMuUwjeoVCJVhD4W+1R3
   dTB/9gmWYiMwkU56A1ARHLZveaze81FEkB2BNpNH7vVQNmiIamcQ/x7qq
   QEq0txsue45MziN3dFsLu+spANSQHqziJ++pUtsplgDNti4q60gczuWmA
   Q==;
X-CSE-ConnectionGUID: WPD43vpXTMaxZphYFZjhIw==
X-CSE-MsgGUID: g7kZVaqBRPCfgyXYCU36aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692987"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692987"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:10:42 -0800
X-CSE-ConnectionGUID: nD4ttD3BRCa+8VxIgqfEng==
X-CSE-MsgGUID: mIY5/ExLS8SUAtlvUkM/OA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837483"
Received: from boxer.igk.intel.com ([10.102.20.173])
  by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:38 -0800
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
Subject: [PATCH net-next v2 05/11] selftests: xsk: let a received packet start inside the sent payload
Date: Tue,  8 Dec 2026 13:09:53 +0100
Message-Id: <20261208120959.1194255-6-magnus.karlsson@intel.com>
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

The RX endpoint checks a received packet against the packet that was
sent, assuming that its UDP payload starts where the payload of the sent
packet does, and that the payload words of a frag are 4-byte aligned in
memory. A sent USO request arrives as several packets, each with the IP
and UDP headers of the request in front of a part of its UDP payload. A
segment after the first starts at a multiple of the segment size into
that payload, and its words are not aligned, as the PKT_HDR_PAD bytes
that align them only precede the first segment.

Add payload_off to struct pkt, the offset into the UDP payload of the
sent packet at which the UDP payload of the received packet starts.
is_frag_valid() keeps its checks of the packet number of the first
payload word of a frag and of the sequence numbers of its first and
last payload words, but now finds these words, and the sequence numbers
that they should have, from that offset rather than from the bytes
processed, and reads them with memcpy(). pkt_dump() takes the
payload words that it prints, as they need not follow the header.

All packet streams have a payload_off of 0, for which the checks are as
before.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 119 +++++++++++-------
 .../testing/selftests/net/lib/xsk/test_xsk.h  |   4 +
 2 files changed, 78 insertions(+), 45 deletions(-)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index 2aadb95c61fa..f13e1c88d346 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -876,25 +876,43 @@ static int pkt_stream_generate_custom(struct test_spec *test, struct pkt *pkts,
 	return 0;
 }
 
-static void pkt_print_data(u32 *data, u32 cnt)
+/* Read a payload word, which a received segment need not keep aligned. */
+static u32 payload_word(const void *data)
+{
+	u32 word;
+
+	memcpy(&word, data, sizeof(word));
+	return ntohl(word);
+}
+
+/* UDP payload offset of the first payload word at or after UDP payload
+ * offset off. The payload of a packet starts with PKT_HDR_PAD zero bytes.
+ */
+static u32 first_word_offset(u32 off)
+{
+	if (off <= PKT_HDR_PAD)
+		return PKT_HDR_PAD;
+	return PKT_HDR_PAD + ALIGN(off - PKT_HDR_PAD, sizeof(u32));
+}
+
+static void pkt_print_data(const void *data, u32 cnt)
 {
 	u32 i;
 
 	for (i = 0; i < cnt; i++) {
-		u32 seqnum, pkt_nb;
+		u32 word = payload_word(data + i * sizeof(u32));
 
-		seqnum = ntohl(*data) & 0xffff;
-		pkt_nb = ntohl(*data) >> 16;
-		ksft_print_msg("%u:%u ", pkt_nb, seqnum);
-		data++;
+		ksft_print_msg("%u:%u ", word >> 16, word & 0xffff);
 	}
 }
 
-/* With eth_header, len counts the bytes after the test header. */
-static void pkt_dump(void *pkt, u32 len, bool eth_header)
+/* Dump the MAC addresses of pkt with eth_header, and the payload words in
+ * the len bytes at data.
+ */
+static void pkt_dump(void *pkt, bool eth_header, const void *data, u32 len)
 {
 	struct ethhdr *ethhdr = pkt;
-	u32 i, words, *data;
+	u32 i, words;
 
 	if (eth_header) {
 		/*extract L2 frame */
@@ -905,10 +923,6 @@ static void pkt_dump(void *pkt, u32 len, bool eth_header)
 		ksft_print_msg("\nDEBUG>> L2: src mac: ");
 		for (i = 0; i < ETH_ALEN; i++)
 			ksft_print_msg("%02X", ethhdr->h_source[i]);
-
-		data = pkt + PKT_HDR_SIZE;
-	} else {
-		data = pkt;
 	}
 
 	/*extract L5 frame */
@@ -918,7 +932,7 @@ static void pkt_dump(void *pkt, u32 len, bool eth_header)
 	ksft_print_msg("....");
 	if (words > PKT_DUMP_NB_TO_PRINT) {
 		ksft_print_msg("\n.... ");
-		pkt_print_data(data + words - PKT_DUMP_NB_TO_PRINT,
+		pkt_print_data(data + (words - PKT_DUMP_NB_TO_PRINT) * sizeof(u32),
 			       PKT_DUMP_NB_TO_PRINT);
 	}
 	ksft_print_msg("\n---------------------------------------\n");
@@ -965,12 +979,18 @@ static bool is_adjust_tail_supported(struct xsk_xdp_progs *skel_rx)
 	return skel_rx->bss->adjust_value != -EOPNOTSUPP;
 }
 
-static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len, u32 expected_pkt_nb,
-			  u32 bytes_processed)
+/* Check the first and last payload word of a frag of pkt. The UDP payload of
+ * a received packet starts at UDP payload offset pkt->payload_off of the sent
+ * packet, which is not 0 for a segment of a USO request.
+ */
+static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len,
+			  const struct pkt *pkt, u32 bytes_processed)
 {
-	u32 seqnum, pkt_nb, *pkt_data, words_to_end, expected_seqnum;
+	u32 udp_hdr_end = PKT_HDR_SIZE - PKT_HDR_PAD, off, first, last, word;
+	u32 plen = len;
 	void *data = xsk_umem__get_data(umem->buffer, addr);
 	u64 umem_sz = umem_size(umem);
+	void *udp_data = data;
 
 	if (addr >= umem_sz || addr + len > umem_sz) {
 		ksft_print_msg("Frag invalid addr: %llx len: %u\n",
@@ -982,59 +1002,68 @@ static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len, u32 exp
 			       (unsigned long long)addr, len);
 		return false;
 	}
-	if (len < (bytes_processed ? 0 : PKT_HDR_SIZE) + sizeof(*pkt_data)) {
-		ksft_print_msg("Frag too short addr: %llx len: %u\n",
-			       (unsigned long long)addr, len);
-		return false;
-	}
 
-	pkt_data = data;
+	/* Offsets from here on are into the UDP payload of the sent packet. */
 	if (!bytes_processed) {
-		pkt_data += PKT_HDR_SIZE / sizeof(*pkt_data);
-		len -= PKT_HDR_SIZE;
+		if (len < udp_hdr_end)
+			goto too_short;
+		udp_data += udp_hdr_end;
+		plen -= udp_hdr_end;
+		off = pkt->payload_off;
 	} else {
-		bytes_processed -= PKT_HDR_SIZE;
+		off = pkt->payload_off + bytes_processed - udp_hdr_end;
 	}
+	first = first_word_offset(off);
+	if (first + sizeof(word) > off + plen)
+		goto too_short;
+	last = PKT_HDR_PAD + ALIGN_DOWN(off + plen - PKT_HDR_PAD, sizeof(word)) -
+	       sizeof(word);
 
-	expected_seqnum = bytes_processed / sizeof(*pkt_data);
-	seqnum = ntohl(*pkt_data) & 0xffff;
-	pkt_nb = ntohl(*pkt_data) >> 16;
-
-	if (expected_pkt_nb != pkt_nb) {
+	word = payload_word(udp_data + first - off);
+	if (word >> 16 != pkt->pkt_nb) {
 		ksft_print_msg("[%s] expected pkt_nb [%u], got pkt_nb [%u]\n",
-			       __func__, expected_pkt_nb, pkt_nb);
+			       __func__, pkt->pkt_nb, word >> 16);
 		goto error;
 	}
-	if (expected_seqnum != seqnum) {
-		ksft_print_msg("[%s] expected seqnum at start [%u], got seqnum [%u]\n",
-			       __func__, expected_seqnum, seqnum);
+	if ((word & 0xffff) != (first - PKT_HDR_PAD) / sizeof(word)) {
+		ksft_print_msg("[%s] expected seqnum at start [%zu], got seqnum [%u]\n",
+			       __func__, (first - PKT_HDR_PAD) / sizeof(word),
+			       word & 0xffff);
 		goto error;
 	}
 
-	words_to_end = len / sizeof(*pkt_data) - 1;
-	pkt_data += words_to_end;
-	seqnum = ntohl(*pkt_data) & 0xffff;
-	expected_seqnum += words_to_end;
-	if (expected_seqnum != seqnum) {
-		ksft_print_msg("[%s] expected seqnum at end [%u], got seqnum [%u]\n",
-			       __func__, expected_seqnum, seqnum);
+	word = payload_word(udp_data + last - off);
+	if ((word & 0xffff) != (last - PKT_HDR_PAD) / sizeof(word)) {
+		ksft_print_msg("[%s] expected seqnum at end [%zu], got seqnum [%u]\n",
+			       __func__, (last - PKT_HDR_PAD) / sizeof(word),
+			       word & 0xffff);
 		goto error;
 	}
 
 	return true;
 
+too_short:
+	ksft_print_msg("Frag too short addr: %llx len: %u\n",
+		       (unsigned long long)addr, len);
+	return false;
 error:
-	pkt_dump(data, len, !bytes_processed);
+	pkt_dump(data, !bytes_processed, udp_data + first - off, off + plen - first);
 	return false;
 }
 
 static bool is_pkt_valid(struct pkt *pkt, void *buffer, u64 addr, u32 frag_len, u32 len)
 {
 	if (pkt->len != len) {
+		void *data = xsk_umem__get_data(buffer, addr);
+		u32 udp_hdr_end = PKT_HDR_SIZE - PKT_HDR_PAD;
+		u32 first = first_word_offset(pkt->payload_off);
+
 		ksft_print_msg("[%s] expected packet length [%d], got length [%d]\n",
 			       __func__, pkt->len, len);
 		/* Only the first fragment, which holds the header, is at addr. */
-		pkt_dump(xsk_umem__get_data(buffer, addr), frag_len - PKT_HDR_SIZE, true);
+		if (frag_len >= udp_hdr_end + first - pkt->payload_off)
+			pkt_dump(data, true, data + udp_hdr_end + first - pkt->payload_off,
+				 frag_len - udp_hdr_end - (first - pkt->payload_off));
 		return false;
 	}
 
@@ -1204,7 +1233,7 @@ static int __receive_pkts(struct test_spec *test, struct xsk_socket_info *xsk)
 		print_verbose("Rx: addr: %lx len: %u options: %u pkt_nb: %u valid: %u\n",
 			      addr, desc->len, desc->options, pkt->pkt_nb, pkt->valid);
 
-		if (!is_frag_valid(umem, addr, desc->len, pkt->pkt_nb, pkt_len) ||
+		if (!is_frag_valid(umem, addr, desc->len, pkt, pkt_len) ||
 		    !is_offset_correct(umem, pkt, addr) || (ifobj->use_metadata &&
 		    !is_metadata_correct(pkt, umem->buffer, addr)))
 			return TEST_FAILURE;
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 872e15206b48..f899d9ba3079 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -201,6 +201,10 @@ struct pkt {
 	u32 pkt_nb;
 	bool valid;
 	u16 options;
+	/* Offset into the UDP payload of the sent packet at which the UDP
+	 * payload of a received packet starts, 0 but for USO segments.
+	 */
+	u32 payload_off;
 };
 
 struct pkt_stream {
-- 
2.38.1

