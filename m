Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009492;
	b=jhBJM4NH3GIfKwq884dpEGrpbC3GD+je3Ll/v9DpzblIkVQAoKeRMhfBCjQ/zL22q9ua
	 jrHBhsSLCJdgvBfxnShv0kmas9qsSSQtiFPTj4yNW/0T/bNPH1iKVjJI+PZ5mNBBAn1Ul
	 5V9EQg6HQvpJvBmXCABQ9EId8chUz3LJdf20l2dBGwVk/bD6KadW0zgKs0i0ZfcwBToBe
	 /m1QRdEqPe4OVzPSlBMh9IFv2yLHgOZAAfy47jkv0mvo1ZgJZy7ycRg1TYbEFtB238ebC
	 DJyrihK9oxZf3p1bNYS6i23V8rB1QDfSTvM6Z3QRNWJgG/wByWH/2WUSLwVDgHIYfSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009492;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=C5cHYfGpp4QxVC5SFuFmRzC5ZxF7tI4h3lZnL1LWf58=;
	b=E+dRVK2/djRQPqNwTDMO3CRB8+FuauRmIBfIlkZbJQyxzDN2xh5JjJmsKVXOUsU0NEmL
	 ayV6n2Bm7XTcPCBE9DWcKjzCbmH3zlZDrRBIUS7oRx9aVZd4M3pnufknA4dFGQBN90Xus
	 47QHthUhYXALiRv6b3q7IxagIWHASko2JZbWCJ9KXDWQkw9aTkXK/VVsnptKl+bOC68WG
	 cS75CPS41aQcOkcVYfP49xanFU4eBVGA+z09+wAzH9tgMTsqMDAdkgLhvAQAluJa9USyT
	 4bweUsvZGKWWeMoaf7K4ogIT3mAgNeuYcwHIOTmNQpgVz+7NOQ5Cwi5JG+CsDYu6UTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=byyN4niy;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CE3606A33F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CE3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=byyN4niy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=C5
	cHYfGpp4QxVC5SFuFmRzC5ZxF7tI4h3lZnL1LWf58=; b=byyN4niyfzuJ9oTKWZ
	o5kd6pcEKFQmZlGK4dTJ08pyLtzRKdv1aZSA9BqGApNo8KHVkp87GId2nPfzXMZF
	yXzC0gcapjG8r2lQT0Z5eOW+KGpxFK9BsGVAz3V8xtvGfqVDLtF3loW4oFWrIV2/
	DxgVd2Cdyd1HcVvWYW027QY/Y=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD31CFrcitr2ofZQg--.49025S2;
	Wed, 23 Dec 2026 15:04:12 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	luoxuanqiang@kylinos.cn,
	xen-devel@lists.xenproject.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v3 2/2] net: test IPv6 checksum extension-header limit
Date: Wed, 23 Dec 2026 07:04:11 +0000
Message-Id: <20261223070411.728165-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223070348.728093-1-shawnq1@163.com>
References: <20261223070348.728093-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD31CFrcitr2ofZQg--.49025S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF4DZFy7tr1kXry7JF43Wrg_yoWrtw47pF
	4UCFyYgrs8JF4IvryfJFs5ZF43Kw4kGFsxu3y3WwsYy3Z3XFn5tF9FyrWUtan5t395u3ya
	9FZ5tF15Wr1kJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UNmRbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Qxda2srcmznWwAA3p

Add KUnit coverage for the IPv6 extension-header limit in
skb_checksum_setup(). Verify that a chain at the configured limit succeeds,
a chain one header over the limit returns -EPROTO, and a long nonlinear
chain is rejected without walking the entire packet.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---

Tested: UML net_core KUnit passed all 22 tests, including the two new cases.

 net/core/net_test.c | 119 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 47f5dc0fa5cf6..ee9bfc25ce78d 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -4,9 +4,124 @@
 
 /* GSO */
 
+#include <linux/ipv6.h>
 #include <linux/skbuff.h>
+#include <linux/udp.h>
+#include <linux/vmalloc.h>
+#include <net/ipv6.h>
 #include <net/gso.h>
 
+#if IS_ENABLED(CONFIG_IPV6)
+#define NET_TEST_IPV6_EXT_HDR_LEN 8
+
+static struct sk_buff *net_test_ipv6_checksum_skb(unsigned int nr_ext,
+						  unsigned int linear_len)
+{
+	struct ipv6_opt_hdr *exthdr;
+	struct ipv6hdr *ip6h;
+	struct sk_buff *skb;
+	struct udphdr *uh;
+	unsigned int len, off, frag_nr = 0;
+	u8 *packet;
+
+	len = sizeof(*ip6h) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN + sizeof(*uh);
+	if (linear_len > len)
+		return NULL;
+
+	packet = kvzalloc(len, GFP_KERNEL);
+	if (!packet)
+		return NULL;
+
+	ip6h = (struct ipv6hdr *)packet;
+	ip6h->version = 6;
+	ip6h->payload_len = htons(len - sizeof(*ip6h));
+	ip6h->nexthdr = nr_ext ? NEXTHDR_DEST : IPPROTO_UDP;
+	for (off = 0; off < nr_ext; off++) {
+		exthdr = (struct ipv6_opt_hdr *)(packet + sizeof(*ip6h) +
+						 off * NET_TEST_IPV6_EXT_HDR_LEN);
+		exthdr->nexthdr = off + 1 == nr_ext ? IPPROTO_UDP : NEXTHDR_DEST;
+	}
+
+	uh = (struct udphdr *)(packet + len - sizeof(*uh));
+	uh->len = htons(sizeof(*uh));
+
+	skb = alloc_skb(linear_len, GFP_KERNEL);
+	if (!skb)
+		goto out_free_packet;
+
+	skb_put_data(skb, packet, linear_len);
+	for (off = linear_len; off < len; ) {
+		unsigned int frag_len = min_t(unsigned int, PAGE_SIZE, len - off);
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
+	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT, len);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, skb_transport_offset(skb),
+			(unsigned int)(sizeof(struct ipv6hdr) +
+			IP6_MAX_EXT_HDRS_CNT * NET_TEST_IPV6_EXT_HDR_LEN));
+	kfree_skb(skb);
+
+	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT + 1,
+					 sizeof(struct ipv6hdr) +
+					 (IP6_MAX_EXT_HDRS_CNT + 1) *
+					 NET_TEST_IPV6_EXT_HDR_LEN +
+					 sizeof(struct udphdr));
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, -EPROTO);
+	kfree_skb(skb);
+}
+
+static void skb_checksum_setup_ipv6_long_nonlinear_test(struct kunit *test)
+{
+	const unsigned int nr_ext = 8184;
+	unsigned int len;
+	struct sk_buff *skb;
+
+	len = sizeof(struct ipv6hdr) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
+	      sizeof(struct udphdr);
+	skb = net_test_ipv6_checksum_skb(nr_ext, 128);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, skb->len, len);
+	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
+	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
+	kfree_skb(skb);
+}
+#endif
+
 static const char hdr[] = "abcdefgh";
 #define GSO_TEST_SIZE 1000
 
@@ -1775,6 +1890,10 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 
 static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
+#if IS_ENABLED(CONFIG_IPV6)
+	KUNIT_CASE(skb_checksum_setup_ipv6_ext_hdr_limit_test),
+	KUNIT_CASE(skb_checksum_setup_ipv6_long_nonlinear_test),
+#endif
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
 			 ip_tunnel_flags_test_gen_params),

