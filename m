Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731853;
	b=f0dUmaO1o2Ko1OciYThRKrwMgBwftTmbJ+D08OSBC3jJS+eyBcacBQGXyp3sEQ9V2R/7
	 BCbJ4AW/tVijSj/1PEGpVFswkzd2ToiYNx/J20cVcl5RyexeV3XRRqBFYusnvvz0YkYyT
	 hYME+cYQi31hoVuKeS9Ov3sc8v37LCI9WEBUnWTqphNH8BNiOycE9+1Tl1UOOGmrksAE2
	 X+Te7A0+U+VIhqE953CmSqUCYbKMXcVIaSqUUi1H6aLKWHBxxpnR5YDyUktZP510mcwoq
	 zzdkT0K4zRl2vDXMXHzC2Becvq+qblibTV6u/jIvyR/d0Try2NOzwP16r3DnAFg+s5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731853;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ub0egPV8gV2TyV0nj/pSBzAwd1gkDZvl6b2OJIPv+y8=;
	b=4+akWgyHux9T2XPQsCu3feF/NTvE8K29uWk+rnxKmV0WHhtFhnNaK4gVRMo1ZG7s/7V4
	 1Eq6CsCP8j6wTrcBMO5wsuJsmeGYeCMh3VzSEvxfn71OSDk6W3qs+SJb7rz2l1npm46/m
	 00QEl9DeXzbz/a/e1zLkwXRxdxBEANSldXv1vXlIengW0oRKvPSer3wVJ//Mv+aDzLuUE
	 ZxmSk9qr7Gi3ijC/xKyAY+nukZmYuZDJFU6YELFKhJ2GI+Rs27DXUaKNE4zXVNebFgp4C
	 aQh6Qwq40i93B3mOn64S5mk3uhvcuNogQSSstWyC8fbB9VDCRdYEKfFgX2GuobTXNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ISZtRv0C;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B03606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B03606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ISZtRv0C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796731853; x=1828267853;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ub0egPV8gV2TyV0nj/pSBzAwd1gkDZvl6b2OJIPv+y8=;
  b=ISZtRv0CpLPGJ7EKXsY+/4GYCJGgldxo7U81D0AWRrYRob1G4XLjGBtB
   CTP/3wD/izlM51nOpNEF0tWpV8pIp6rfO6yBmmHXs/r0GuaLwh+W+Bdkg
   tAjzZwkJKX69hL22cbLbChYPSxVAjDyDGkMeqTJDllIY/4y1ZZmxnwOW5
   3dN6w1Bc5OfkA4pArJ5phHSLKzTSAxkztyisMY4/IG7jyVL9kSH21Tw56
   LXaa0xMhM7glsRFTidVQcImS98IQbA31o//srW555kSjwo0yjx4Rn4O8h
   ewalSH5kW5IhF9xYgIDZhwLtMadCO1+0BDtS0MDiBqXmpYdTrgrZvEEnd
   A==;
X-CSE-ConnectionGUID: KrDfEKlRTZyfaUrcg7zH8Q==
X-CSE-MsgGUID: UPF/o/SHSHmK0m37RBfmlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5693016"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5693016"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:10:53 -0800
X-CSE-ConnectionGUID: pHLx7oJ4RDWjusn0x3THng==
X-CSE-MsgGUID: NZzIwEzsQCuVWtkxfabh0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837542"
Received: from boxer.igk.intel.com ([10.102.20.173])
  by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:49 -0800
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
Subject: [PATCH net-next v2 08/11] selftests: xsk: check the headers of received packets
Date: Tue,  8 Dec 2026 13:09:56 +0100
Message-Id: <20261208120959.1194255-9-magnus.karlsson@intel.com>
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

The RX endpoint checks the length of a received packet and its payload
words, but not its headers, as they are the headers that the TX
endpoint generated. A packet that the device segments has headers that
the device has built, with the IP and UDP lengths and checksums of each
segment, which a test of the segmentation offload must check.

Add check_hdrs to struct pkt_stream, for which the RX endpoint checks
the IP and UDP lengths of each received packet, the IPv4 header
checksum, and the UDP checksum over the whole packet, which must be
set. These packets must have a single frag, which holds all the bytes
to check. csum_add() now also takes buffers of an odd length, as a UDP
packet can be one.

No packet stream sets check_hdrs yet.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 69 ++++++++++++++++++-
 .../testing/selftests/net/lib/xsk/test_xsk.h  |  4 ++
 2 files changed, 71 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index 75eb4ee929ce..62b99af7b6a7 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -141,13 +141,15 @@ void xsk_set_timeout(u32 timeout)
 	thread_tmout = timeout;
 }
 
-/* Add up buf as big-endian 16-bit words, len being even. */
+/* Add up buf as big-endian 16-bit words, padding an odd byte with zero. */
 static u32 csum_add(u32 sum, const void *buf, size_t len)
 {
 	const u8 *pos = buf;
 
 	for (; len > 1; len -= 2, pos += 2)
 		sum += pos[0] << 8 | pos[1];
+	if (len)
+		sum += pos[0] << 8;
 	return sum;
 }
 
@@ -1056,6 +1058,67 @@ static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len,
 	return false;
 }
 
+/* Check the IP and UDP lengths and checksums of a received packet of len
+ * bytes at data. The UDP checksum must be set, also over IPv4, where the
+ * sent packets have none, so that only a device that fills it in passes.
+ */
+static bool is_hdr_valid(const void *data, u32 len, u32 nb_frags)
+{
+	const struct udphdr *udp;
+	u32 ip_len, udp_len, sum;
+
+	if (nb_frags != 1) {
+		ksft_print_msg("[%s] header checks need packets of one frag, got %u\n",
+			       __func__, nb_frags);
+		return false;
+	}
+
+	if (flow_family == AF_INET6) {
+		const struct ipv6hdr *ip6 = data + sizeof(struct ethhdr);
+
+		ip_len = sizeof(*ip6);
+		if (ntohs(ip6->payload_len) != len - sizeof(struct ethhdr) - ip_len) {
+			ksft_print_msg("[%s] IPv6 payload length %u, expected %zu\n",
+				       __func__, ntohs(ip6->payload_len),
+				       len - sizeof(struct ethhdr) - ip_len);
+			return false;
+		}
+		sum = csum_add(0, &ip6->saddr, 2 * sizeof(ip6->saddr));
+	} else {
+		const struct iphdr *ip = data + sizeof(struct ethhdr);
+
+		ip_len = sizeof(*ip);
+		if (ntohs(ip->tot_len) != len - sizeof(struct ethhdr)) {
+			ksft_print_msg("[%s] IPv4 total length %u, expected %zu\n",
+				       __func__, ntohs(ip->tot_len),
+				       len - sizeof(struct ethhdr));
+			return false;
+		}
+		if (csum_fold(csum_add(0, ip, sizeof(*ip)))) {
+			ksft_print_msg("[%s] bad IPv4 header checksum 0x%04x\n",
+				       __func__, ntohs(ip->check));
+			return false;
+		}
+		sum = csum_add(0, &ip->saddr, 2 * sizeof(ip->saddr));
+	}
+
+	udp = data + sizeof(struct ethhdr) + ip_len;
+	udp_len = len - sizeof(struct ethhdr) - ip_len;
+	if (ntohs(udp->len) != udp_len) {
+		ksft_print_msg("[%s] UDP length %u, expected %u\n", __func__,
+			       ntohs(udp->len), udp_len);
+		return false;
+	}
+	sum += udp_len + IPPROTO_UDP;
+	if (!udp->check || csum_fold(csum_add(sum, udp, udp_len))) {
+		ksft_print_msg("[%s] bad UDP checksum 0x%04x\n", __func__,
+			       ntohs(udp->check));
+		return false;
+	}
+
+	return true;
+}
+
 static bool is_pkt_valid(struct pkt *pkt, void *buffer, u64 addr, u32 frag_len, u32 len)
 {
 	if (pkt->len != len) {
@@ -1257,7 +1320,9 @@ static int __receive_pkts(struct test_spec *test, struct xsk_socket_info *xsk)
 
 		/* The complete packet has been received */
 		if (!is_pkt_valid(pkt, umem->buffer, first_addr, first_len, pkt_len) ||
-		    !is_offset_correct(umem, pkt, addr))
+		    !is_offset_correct(umem, pkt, addr) || (pkt_stream->check_hdrs &&
+		    !is_hdr_valid(xsk_umem__get_data(umem->buffer, first_addr), pkt_len,
+				  nb_frags)))
 			return TEST_FAILURE;
 
 		pkt_stream->nb_rx_pkts++;
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 67bf15c43925..dabd2abab31b 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -232,6 +232,10 @@ struct pkt_stream {
 	 * room for struct xsk_tx_metadata in front of every descriptor.
 	 */
 	tx_meta_func_t tx_meta;
+	/* Check the IP and UDP headers of each received packet, which must
+	 * have one frag and a UDP checksum.
+	 */
+	bool check_hdrs;
 	bool verbatim;
 };
 
-- 
2.38.1

