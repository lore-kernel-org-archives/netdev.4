Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813430;
	b=CYCdzgsVwJKAizBassDv/Y4h9hogn7+F4pEPZVROnJj+EUBwtZ5CKUS77cuYu6j3VWdc
	 NWOFiVUbNqPwI/+Yn+8YqBrIkXLAtXVxUpobtbVRpjGjxMGLtK9FYoA+ylOE0gXTgCLcg
	 AeH3dYniZLq7y3MdaCZ5EWA1O1phAoZHlM3coS86jDYLhcJxAob0efxxJ8EyzI2saXVjO
	 vNNkGZA+xQqw4eyHBdi3wvk0Ft17Jyrvlzi2yrl4XOMs7DLg3w5X6iJCDpPjezLPhf1FQ
	 /vcvYz90SLw3LDfzBpPh9O4UXqH0P1IoY60dyhkCkHaDplZIcYRFzO9HcKDkPHN44kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813430;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=V+OEd2jvL6rlGztJ+JAx3aeFhw0Y2ox3QEKqQToZ73U=;
	b=tjXyzjqfr4D60JPBEu9r2NpKoQBuqGzR5ysQ9qffYMXV5R9Ptp9vUb01qCp2BWi4pstK
	 EbSqh+EwgKZ4uGBVwLyXAOc6/asYbgoFH9p7ekhcXfvkkumztj7Cso+WTDS2kQPcXkaP2
	 VDR1HKn8XH7CcrzMhFaQPVKG/ok4UmWtVirkz0seox00kwenpshIY2qEXJVaSs/UXoH8x
	 2PJwTOLH+RJ3+c0a2B/tOhmbvx3GS+66rGqBf/mYQOoa3Prbhm818vOrDb4DSnihyxg10
	 xcBPgt2OG4KS4T1+9V2A6c6361hkK7OzJMEgdf8BBWLZSpNmwbd7+uK+6QxDHcrsMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=VCkeAi1B;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ED3606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ED3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=VCkeAi1B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=V+
	OEd2jvL6rlGztJ+JAx3aeFhw0Y2ox3QEKqQToZ73U=; b=VCkeAi1Byzf7+6e2Jq
	9wYH8VwugDBYu4/GWL+AeBHeRH36dQNR9rtRbMM5/tSehx4ebBTlE97Lz3jUCg6c
	lP2G6GK86Ak2bytlKkUqxXdU90mFPK0wdbgyky3769ROj+jzs3Axh7qyBH2YO5Ow
	bJ6/MW0IhkQN9syi5QXMftZD4=
Received: from pbo.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PikvCgD3_++ftjdrBOd5GQ--.63493S2;
	Fri, 01 Jan 2027 22:22:56 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net] udp: unshare skb head before modifying headers in ufo_fragment
Date: Fri,  1 Jan 2027 22:22:21 +0800
Message-Id: <20270101142221.3354869-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PikvCgD3_++ftjdrBOd5GQ--.63493S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZryfCryDXrWDuFykCryxuFg_yoW5tFW8pa
	1rKFy8tr1kJr1DW3y0va1UWr4agw4kWF4agrZxX343tFn8KFy8J3yrKa13uFWay3y2y34a
	qry2gF4fuws5X37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMyIUUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqwSHD2s3tsRQIwAA36

When segmenting software UFO (SKB_GSO_UDP) packets in
udp4_ufo_fragment() and udp6_ufo_fragment(), the linear skb head should
be private and writable before modifying headers in place.

Currently, __skb_gso_segment() skips skb_cow_head() when
skb->ip_summed == CHECKSUM_PARTIAL (e.g., VIRTIO_NET_HDR_GSO_UDP frames
cloned by bridge flooding, tc mirred, or AF_PACKET). Both
udp4_ufo_fragment() and udp6_ufo_fragment() then overwrite uh->check in
place, and udp6_ufo_fragment() also shifts headers and inserts struct
frag_hdr into the shared skb->head whenever headroom is already
sufficient, corrupting sibling clones.

Call skb_cow_head(skb, 0) in udp4_ufo_fragment(), and ensure
udp6_ufo_fragment() either expands headroom via gso_pskb_expand_head()
or unshares via skb_cow_head(skb, 0) before writing any headers,
propagating errors via ERR_PTR(err). SKB_GSO_UDP packets are not
produced with nohdr clones, so skb_header_cloned() matches skb_cloned()
here, as in commit 3f137feaad8e ("net: gso: cow head on tcp fraglist
fallback to skb_segment").

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research.

Fixes: 0c19f846d582 ("net: accept UFO datagrams from tuntap and packet")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 net/ipv4/udp_offload.c |  5 +++++
 net/ipv6/udp_offload.c | 16 +++++++++-------
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index f6d29e82370d..ba534fea0969 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -645,6 +645,7 @@ static struct sk_buff *udp4_ufo_fragment(struct sk_buff *skb,
 	__wsum csum;
 	struct udphdr *uh;
 	struct iphdr *iph;
+	int err;
 
 	if (skb->encapsulation &&
 	    (skb_shinfo(skb)->gso_type &
@@ -666,6 +667,10 @@ static struct sk_buff *udp4_ufo_fragment(struct sk_buff *skb,
 	if (unlikely(skb->len <= mss))
 		goto out;
 
+	err = skb_cow_head(skb, 0);
+	if (err < 0)
+		return ERR_PTR(err);
+
 	/* Do software UFO. Complete and fill in the UDP checksum as
 	 * HW cannot do checksum of UDP packets sent as multiple
 	 * IP fragments.
diff --git a/net/ipv6/udp_offload.c b/net/ipv6/udp_offload.c
index 79346fc17df5..b62fcd90a4f1 100644
--- a/net/ipv6/udp_offload.c
+++ b/net/ipv6/udp_offload.c
@@ -50,6 +50,15 @@ static struct sk_buff *udp6_ufo_fragment(struct sk_buff *skb,
 		if (unlikely(skb->len <= mss))
 			goto out;
 
+		/* Check headroom for fragment header and unshare cloned head. */
+		tnl_hlen = skb_tnl_header_len(skb);
+		if (skb->mac_header < (tnl_hlen + frag_hdr_sz))
+			err = gso_pskb_expand_head(skb, tnl_hlen + frag_hdr_sz);
+		else
+			err = skb_cow_head(skb, 0);
+		if (err < 0)
+			return ERR_PTR(err);
+
 		/* Do software UFO. Complete and fill in the UDP checksum as HW cannot
 		 * do checksum of UDP packets sent as multiple IP fragments.
 		 */
@@ -73,13 +82,6 @@ static struct sk_buff *udp6_ufo_fragment(struct sk_buff *skb,
 		if (!skb->encap_hdr_csum)
 			features |= NETIF_F_HW_CSUM;
 
-		/* Check if there is enough headroom to insert fragment header. */
-		tnl_hlen = skb_tnl_header_len(skb);
-		if (skb->mac_header < (tnl_hlen + frag_hdr_sz)) {
-			if (gso_pskb_expand_head(skb, tnl_hlen + frag_hdr_sz))
-				goto out;
-		}
-
 		/* Find the unfragmentable header and shift it left by frag_hdr_sz
 		 * bytes to insert fragment header.
 		 */
-- 
2.34.1

