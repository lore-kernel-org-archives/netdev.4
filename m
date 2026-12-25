Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195236;
	b=csMS/382MHJmLdMKoGa30D4BtJJ3zqASmo89L+I2DxtdcSWbBeyPUJwVlAdKIs59xQEp
	 FQBGsJWeSFpJ98fSLQD2N3NxUaW49iF7jKnHmHRL0XIqQgi2nCf1nQrslmLMlZEUx6uf8
	 LqTrKNRrTMxOiAecImjmM83RN2UV/pH8mYfCKqLKaIrsmOIWSe5YzhJwQs/wN377UAukh
	 Sm9nAKdPBkbiYcO/JTcNurzGvndGpKvp8+RrhpDvUzg8EhjW93VmZAgIqdGD/1KtP4r+0
	 /zTUt8Gvl2tPHl4sKp6UAL9r8qKbkToOf5WIooCcVTn06yvbwDR2vTm77BEz4+9zYDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195236;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=erza+VkHznRNiBFVY+tZnl2ANZMrFPJsA4pHz9CEGJ8=;
	b=WhkvJVOJmrYqjXs8yVF2sgkjaOLtjwwKLLu+0PSjOkurGreYjIRXDLIJ+agRDFJfJ2Fn
	 lMSGJeoOWYN8JSjjKEk6akIPHLF2QhEiqBX3nqXVS4TCi8xo4cLBVSEFDHR9eDxEUKfwq
	 bvgV7+CBhvB+PpFJOo0qZvBsNgI/Nx0vfQUXexFpnXE0dv3vgSKmxk8Nb29UaoebDlREK
	 ndnWurkYnFfW9/okPCiYSWlMV7DNVFhvUxGoa/knlVJSIqc+E7zkDjJDV1GlvR99eDffm
	 VWfikTic6QrAm6PFmNiwBE9F97kLNZa7OF/rzOiqEmQ50khDHulU9d/tDLBKDtU3wHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="LZMi8/vv";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97371606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97371606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LZMi8/vv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=er
	za+VkHznRNiBFVY+tZnl2ANZMrFPJsA4pHz9CEGJ8=; b=LZMi8/vvDsE+qQUFXU
	40pCjpf6J/gF8c7FOLrRfzo7Ju1ob83OvY4/4Iemo7R7ozBkqGRyjzOuqckHs2GP
	tLn8AuBpZ83JdgeDBs9cIOYh/kybtx0ucCW09FU9vTs4QxN44CMOfcr//Nng4sxM
	WIR8ex2Jpxr2W7pmSHpZ3E50k=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3ny_bRy5rgXrCQw--.36260S2;
	Fri, 25 Dec 2026 18:39:24 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	xuanqiang.luo@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	xen-devel@lists.xenproject.org,
	daniel@iogearbox.net,
	idosch@nvidia.com,
	justin.iurman@gmail.com,
	almasrymina@google.com
Subject: [PATCH net v4 2/2] net: test IPv6 checksum extension-header limit
Date: Fri, 25 Dec 2026 10:39:23 +0000
Message-Id: <20261225103923.2552814-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD3ny_bRy5rgXrCQw--.36260S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JrWfCryUKFW8WFyftFy7Wrg_yoW7WFy3pF
	4UCFyjqrs8Gr4vvrW8JFs3ZF43tw4DGFsakayakwsYyFnxXrn5tF9FyrWjqa1rJ395u3y3
	uF98tF15Wr4kA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UX18PUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R1vfWsuR91S-gAA3N

Add KUnit coverage for skb_checksum_setup_ipv6() at the configured
12-header limit, one header beyond it, and a long nonlinear IPv6 chain.
Check that the long skb remains nonlinear and that skb_headlen() stays
bounded after the helper rejects the chain.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v4:
- Include the Ethernet header in the generated frame and check the exact
  65,534-byte frame size.
- Remove the CONFIG_IPV6 guards and assert that skb_headlen() stays bounded.

Tested: UML net_core KUnit passed all 33 tests.
diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6d7f8..47669cca7f1ac 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -4,8 +4,136 @@
 
 /* GSO */
 
+#include <linux/highmem.h>
+#include <linux/if_ether.h>
+#include <linux/ipv6.h>
 #include <linux/skbuff.h>
+#include <linux/slab.h>
+#include <linux/udp.h>
 #include <net/gso.h>
+#include <net/ipv6.h>
+
+#define NET_TEST_IPV6_EXT_HDR_LEN 8
+
+static struct sk_buff *net_test_ipv6_checksum_skb(unsigned int nr_ext,
+						  unsigned int linear_len)
+{
+	struct ipv6_opt_hdr *exthdr;
+	struct ipv6hdr *ip6h;
+	struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct udphdr *uh;
+	unsigned int net_len, frame_len, off, frag_nr = 0;
+	u8 *packet;
+
+	net_len = sizeof(*ip6h) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
+		  sizeof(*uh);
+	frame_len = ETH_HLEN + net_len;
+	if (linear_len > frame_len || linear_len < ETH_HLEN + sizeof(*ip6h))
+		return NULL;
+
+	packet = kvzalloc(frame_len, GFP_KERNEL);
+	if (!packet)
+		return NULL;
+
+	eth = (struct ethhdr *)packet;
+	eth->h_proto = htons(ETH_P_IPV6);
+	ip6h = (struct ipv6hdr *)(packet + ETH_HLEN);
+	ip6h->version = 6;
+	ip6h->payload_len = htons(net_len - sizeof(*ip6h));
+	ip6h->nexthdr = nr_ext ? NEXTHDR_DEST : IPPROTO_UDP;
+	for (off = 0; off < nr_ext; off++) {
+		exthdr = (struct ipv6_opt_hdr *)(packet + ETH_HLEN +
+						 sizeof(*ip6h) +
+						 off * NET_TEST_IPV6_EXT_HDR_LEN);
+		exthdr->nexthdr = off + 1 == nr_ext ? IPPROTO_UDP : NEXTHDR_DEST;
+	}
+
+	uh = (struct udphdr *)(packet + frame_len - sizeof(*uh));
+	uh->len = htons(sizeof(*uh));
+
+	skb = alloc_skb(linear_len, GFP_KERNEL);
+	if (!skb)
+		goto out_free_packet;
+
+	skb_put_data(skb, packet, linear_len);
+	for (off = linear_len; off < frame_len; ) {
+		unsigned int frag_len = min_t(unsigned int, PAGE_SIZE,
+					      frame_len - off);
+		struct page *page = alloc_page(GFP_KERNEL);
+		void *addr;
+
+		if (!page)
+			goto out_free_skb;
+		addr = kmap_local_page(page);
+		memcpy(addr, packet + off, frag_len);
+		kunmap_local(addr);
+		skb_add_rx_frag(skb, frag_nr++, page, 0, frag_len, PAGE_SIZE);
+		off += frag_len;
+	}
+
+	skb_pull(skb, ETH_HLEN);
+	skb_reset_network_header(skb);
+	skb->protocol = htons(ETH_P_IPV6);
+	kvfree(packet);
+	return skb;
+
+out_free_skb:
+	kfree_skb(skb);
+out_free_packet:
+	kvfree(packet);
+	return NULL;
+}
+
+static void skb_checksum_setup_ipv6_ext_hdr_limit_test(struct kunit *test)
+{
+	struct sk_buff *skb;
+	unsigned int len;
+	int err;
+
+	len = sizeof(struct ipv6hdr) +
+	      IP6_MAX_EXT_HDRS_CNT * NET_TEST_IPV6_EXT_HDR_LEN +
+	      sizeof(struct udphdr);
+	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT,
+					 ETH_HLEN + len);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, skb_transport_offset(skb),
+			len - sizeof(struct udphdr));
+	kfree_skb(skb);
+
+	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT + 1,
+					 ETH_HLEN + len +
+					 NET_TEST_IPV6_EXT_HDR_LEN);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, -EPROTO);
+	kfree_skb(skb);
+}
+
+static void skb_checksum_setup_ipv6_long_nonlinear_test(struct kunit *test)
+{
+	const unsigned int nr_ext = 8184;
+	const unsigned int frame_len = ETH_HLEN + sizeof(struct ipv6hdr) +
+			nr_ext * NET_TEST_IPV6_EXT_HDR_LEN + sizeof(struct udphdr);
+	const unsigned int linear_len = ETH_HLEN + sizeof(struct ipv6hdr);
+	struct sk_buff *skb;
+	unsigned int linear_limit;
+
+	KUNIT_ASSERT_EQ(test, frame_len, 65534U);
+	skb = net_test_ipv6_checksum_skb(nr_ext, linear_len);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, skb->len, frame_len - ETH_HLEN);
+	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
+	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
+	linear_limit = sizeof(struct ipv6hdr) +
+		       (IP6_MAX_EXT_HDRS_CNT + 1) *
+		       NET_TEST_IPV6_EXT_HDR_LEN +
+		       sizeof(struct ipv6_opt_hdr);
+	KUNIT_EXPECT_LE(test, skb_headlen(skb), linear_limit);
+	kfree_skb(skb);
+}
 
 static const char hdr[] = "abcdefgh";
 #define GSO_TEST_SIZE 1000
@@ -1930,6 +2058,8 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 
 static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
+	KUNIT_CASE(skb_checksum_setup_ipv6_ext_hdr_limit_test),
+	KUNIT_CASE(skb_checksum_setup_ipv6_long_nonlinear_test),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
 			 ip_tunnel_flags_test_gen_params),

