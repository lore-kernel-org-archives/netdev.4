Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938232;
	b=ajz+g0h6Q+YQVki9uoiguBXaemKthdoxcNFmguuMeYMzE04fait23o/PA/VEUJjOsFH4
	 frRi+3tyYUKjYNACvdJqKAexpvm/ZEfyJzQN26NiZtf6AxRXbRh/7Jb3ng8ZuQXlEzjn1
	 sGb7P8hWF3Wi5k/wongm1Z5SpW3EpXToZ3xJwds8+/MJfm9LqN+UwJ9621jHsEbVGOFwt
	 7wgUrkpiCcM+jFOTNzxVmLsJPN31UfetvcdMHeE1Rms0+t6JWmR5YUcgt3HvJWGzQumSR
	 8Wh4nhwhjIb3PpMoWiAzwLssfmgJjzKGzOU8uTyyM+3mjQniOMydkK/R448Xo2LVNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938232;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=4oLjHfXM1n0kXA3OTkGx2JS2PDOB3u5fUmptzZuv/Ak=;
	b=3xLZz5QcZYNkA0Gqeg/633wFzvMnR+g1zOxKeUvyQiSewe8oxksnPMmv+1pJCv4UeUKi
	 IG8gvaB9y78fcwFaHVIr0lVpmXBfGmbjHxIJHTS1cPdD+y3FhtMd/qCScFH/u3ecFKsJp
	 8OTOU5IxHwR5gqHxEf8l2D1rYxG9yvX2/jZrK2VKSupv9T6bWyIiJc3Q45vl5wpj1hiv3
	 m1x9p9rfG2YtPt46PYDJcR7WWzuxs1B0jsu2GwqNPdqc2SqzfN23EI9A8oIHzzVX27fri
	 K3Rx+JzDlT/Y5JI5+0zaLGIRjsR0UXDlSN9NE+VqLDidGrVU6pyRhRI1G+bTJinFltQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bO+d57bI;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1461C606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1461C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bO+d57bI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=4o
	LjHfXM1n0kXA3OTkGx2JS2PDOB3u5fUmptzZuv/Ak=; b=bO+d57bIrOKXYh5ec0
	ixYHFFjkTupG6utT3vCPZZMSK6Xbwb3R6Fzj1h9NfVTCIq2KqujeAU64YFA4NvEO
	w+OpEfXXvEjGY/Iw67mq2C9kR9hzCyVMGVLJHoGNgApDnl7Phh14DWYFYh+9C/bC
	zRkrugQR9DvtNAe/UZkrGavvU=
Received: from shaos.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD391L4WyprG_jPNQ--.180S2;
	Tue, 22 Dec 2026 19:16:09 +0800 (CST)
From: shaos <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	xen-devel@lists.xenproject.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net v2 2/2] net: add KUnit tests for IPv6 checksum header limit
Date: Tue, 22 Dec 2026 11:16:08 +0000
Message-Id: <20261222111608.216721-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222111553.216693-1-shawnq1@163.com>
References: <20261222111553.216693-1-shawnq1@163.com>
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
X-CM-TRANSID:PigvCgD391L4WyprG_jPNQ--.180S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryxWFW7CrWkJF4DZF47urg_yoWrKw4DpF
	4UCFyYgr45JFs2vryfJFs5AF43Kw4kGFs3u3yagwsYy3Z3Xrn5tF9FyrWUtan5t395u3ya
	9F95tF15Wr1kA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU0ii-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Rl6iGsqW-lWiwAA3k

From: Shawn Shao <shawnq1@163.com>

Add KUnit coverage for skb_checksum_setup() with IPv6 extension-header
chains. Cover the configured limit, a chain one header over the limit,
and a long nonlinear skb with 8,184 Destination Options headers.

The longest IPv6 packet is 65,520 bytes before its Ethernet header and
65,534 bytes as an Ethernet frame, within Xen's 65,535-byte TX limit.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: UML net_core KUnit passed all 22 cases, including both new tests.

 net/core/net_test.c |  119 +++++++++++++++++++++++++++++++++++++++++++++++++++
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

