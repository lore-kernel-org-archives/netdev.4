Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731849;
	b=XkuDuEzVwLd8rZL6Jnk5c9oVJXXgFPr+2VgLy3+J5RcvNpGoYIBVEZkOC/65XU7sAXsB
	 FQA4aR8pSZcYOr8V3qIIJDcoYWM/hD2cOr4sKTH0/cSt2C4Zf/MjneM+zfTfD87IkfS3C
	 31oO95YQscGJ/bR9Btgms1J4Cusow6SyVYrO09TmcveTpZEX/xaFF79oG8XsqDI2hBzeE
	 vBxF9HI/bKMvGEjPXrpbe23S2tGZY9xJxJV4DJqd2EQyAKMH2zH0ginNZbed5YYkvEK1E
	 kGLDH0BCERuJ9pz89wADComv+pC0b+ZKcoC0VXFWMR0hjeJLninZKqbfV59nky8Uhtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sKYMvLE6LuS2A/RffLMQYY/tfSaItVNDnykq4Iwt8CE=;
	b=298JuZy7nea6UckMovpb8Aa2cHUO4AA9TRFLduz6HYMUzmo5q6BtBWWW1lhHY/8tyWO8
	 sNlB6qhsc2oRq5L+Qv4goVu9iYtdYu3KExNajbEchhFOJhPVaLTiNe/W3eMjWDfmSRpFS
	 9Qy2X4ceZmbzfCp76wnczg2TGWG5RTB3tcbRANOxkpK2Nv+pM0KwWQVjBNMUzobRr+avz
	 hDzoIW7PXUaMU2M4HKb8KKrXheKAO6ydjZ39JTT4oDO0pyEQmlidRVm8CRU2CrD3XlnwR
	 rKuOiOMtVPqWGb6qVKHZYBC9opn4+oBcjVWzczldK8f47Y1HjWVpUcbgW8U8JlADZug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZjY46HV;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172F9606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZjY46HV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796731849; x=1828267849;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=sKYMvLE6LuS2A/RffLMQYY/tfSaItVNDnykq4Iwt8CE=;
  b=NZjY46HV970hCvW/u2pHxXGVXLTwK85OEl62i/PL+YnYmLxgbG/pQxwP
   Edj1LWwfsVeVOdXfo+Z5qrjQUKDAmgwBZuNeF+AZ06wgsf1UE4MnrjcWF
   7jQlLUQiDotU5AiMsyVlovnD/VqwZleVXrmS1ma35j6etGXHtKQa2TWUJ
   CV2osi+iWyi0YpPePDpjBookVjY+jGSfhMtIpOqZytNwQ3r4zu1Vku/vQ
   pqT6FZxCl4tJHN5cskA/X29vdo6dala6CwDB6U09h7LkSECZO+5zVSYtD
   x4MLwkcUyKDOijM+21TwDE4cEnh1BaD2Ox86opvyIB1ddlxOQo8bEvgpL
   w==;
X-CSE-ConnectionGUID: 53E6jkRHRpWNFXHtPsDeog==
X-CSE-MsgGUID: UweR8tqISaqAOyHSOw12Bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5693004"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5693004"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:10:49 -0800
X-CSE-ConnectionGUID: WRgtWY5eRa2tUPocBq+30w==
X-CSE-MsgGUID: B9+iH88bTaKR+yrhHBUTQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837529"
Received: from boxer.igk.intel.com ([10.102.20.173])
  by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:45 -0800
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
Subject: [PATCH net-next v2 07/11] selftests: xsk: send packets with Tx metadata
Date: Tue,  8 Dec 2026 13:09:55 +0100
Message-Id: <20261208120959.1194255-8-magnus.karlsson@intel.com>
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

The TX endpoint cannot send packets with Tx metadata, which offloads
such as checksum offload and USO are requested through.

Add tx_metadata_len to struct xsk_umem_info, which creates the UMEM
with room for that much Tx metadata in front of each descriptor, and
tx_meta to struct pkt_stream, a function that writes the Tx metadata of
each valid packet of the stream. __send_pkts() calls it once the
headers of the packet have been generated, so that it can also change
them, and sets XDP_TX_METADATA on the first descriptor of the packet.

No packet stream sets tx_meta yet.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 tools/testing/selftests/net/lib/xsk/test_xsk.c | 13 +++++++++++++
 tools/testing/selftests/net/lib/xsk/test_xsk.h | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index b1b6a248e333..75eb4ee929ce 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -263,6 +263,11 @@ int xsk_configure_umem(struct ifobject *ifobj, struct xsk_umem_info *umem, void
 	if (umem->unaligned_mode)
 		cfg.flags |= XDP_UMEM_UNALIGNED_CHUNK_FLAG;
 
+	if (umem->tx_metadata_len) {
+		cfg.flags |= XDP_UMEM_TX_METADATA_LEN;
+		cfg.tx_metadata_len = umem->tx_metadata_len;
+	}
+
 	ret = xsk_umem__create(&umem->umem, buffer, size,
 			       &umem->fq, &umem->cq, &cfg);
 	if (ret)
@@ -1464,6 +1469,14 @@ static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
 			if (pkt->valid)
 				pkt_generate(xsk, umem, tx_desc->addr, tx_desc->len, total_len,
 					     pkt->pkt_nb, bytes_written);
+			if (!bytes_written && pkt->valid && pkt_stream->tx_meta) {
+				void *data = xsk_umem__get_data(umem->buffer, tx_desc->addr);
+				struct xsk_tx_metadata *meta = data - umem->tx_metadata_len;
+
+				memset(meta, 0, umem->tx_metadata_len);
+				pkt_stream->tx_meta(meta, data, pkt, total_len);
+				tx_desc->options |= XDP_TX_METADATA;
+			}
 			bytes_written += tx_desc->len;
 
 			print_verbose("Tx addr: %llx len: %u options: %u pkt_nb: %u\n",
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 025a7c1c9275..67bf15c43925 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -118,6 +118,8 @@ struct xsk_umem_info {
 	u32 frame_size;
 	u32 fill_size;
 	u32 comp_size;
+	/* Room for Tx metadata in front of each Tx descriptor, 0 for none */
+	u32 tx_metadata_len;
 	bool unaligned_mode;
 };
 
@@ -212,6 +214,13 @@ struct pkt {
 	u32 extra_rx_pkts;
 };
 
+/* Write the Tx metadata of a packet, which is in front of data, the first
+ * frag with the generated headers. It can also change the headers. len is
+ * the length of the packet.
+ */
+typedef void (*tx_meta_func_t)(struct xsk_tx_metadata *meta, void *data,
+			       const struct pkt *pkt, u32 len);
+
 struct pkt_stream {
 	u32 nb_pkts;
 	u32 current_pkt_nb;
@@ -219,6 +228,10 @@ struct pkt_stream {
 	u32 max_pkt_len;
 	u32 nb_rx_pkts;
 	u32 nb_valid_entries;
+	/* Sends each valid packet with Tx metadata. The UMEM must then have
+	 * room for struct xsk_tx_metadata in front of every descriptor.
+	 */
+	tx_meta_func_t tx_meta;
 	bool verbatim;
 };
 
-- 
2.38.1

