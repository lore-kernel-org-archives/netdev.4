Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009429;
	b=M4dVRh2B9gRMc9UYDeI3d4NIRL4a4eB86C85A1u0yCjTzv9j3jCHZG894PoWVTvrbBF5
	 ShK68fkQRjnjUfzYPnYS4mdkbel9ar/7JkORZraGSaSAehG3zDPx7iWk5FjLcgm04IRls
	 X+wIQHHK94Sj57a3E2pks+up4FyYixynejSliBNjCmp5BZC3sU9FzunMAa7nQpoQFjRhT
	 NFIw/9F5iODUP1h70V8fpd14IdsZXBHJYdsSprfdslJnNm7QUkh5IN7PdIgiKD61ag1wg
	 rzsLERu8iGuncZaRJIzzeDkUX5cz77QjhexfvqWX+z0iZ8FBO1iBFb1gsH5f70THAYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009429;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CupCR8vFsCjaa/h9UeRTrDBpWn1ZpNqUd1VHzUn/UNg=;
	b=eZ69suwGLqGYgXSoMOr0rLiRK3fUL/0811gSjOTQAyRxmp8QXUe6186ulropWmyv5Dth
	 8bLML0gBcWWUFWZISMFm28InjjertDRGMR3dwWg0e/I2azDsl+ESRualDC9A020NulOjr
	 U+hrA0RN9iIlVj9+Xpvl+eIm6sKrcdcll20fK56deXRxV8uhyukcIvX/bxvtsmhZuf4he
	 NT4rbOP+ls4cK+09/ofvc+oZTQyHUbldFKQYUAc28Li9V3+yLGVryMfYeTF93mF+n6XRc
	 vyyyH0Itm+mRQ4zFfBneBXUlR57uAuIg40MWP+OuhJQr3kcxslfuGhA9gAR4g/0tj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=edse51hU;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B7D606A68C
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B7D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=edse51hU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Cu
	pCR8vFsCjaa/h9UeRTrDBpWn1ZpNqUd1VHzUn/UNg=; b=edse51hUWtcGqe1Lgm
	HwNfUrzXS9d9CiXuaEsLRcvIFIJbgkN0vlXviyluhLUZO/7al9P4+gJm2FUEc8RP
	xxWtGHmwNa0luVjK5ZPF2UYIQdChYaiuTRXz/BpsMUDwzWsh+So2KCPF4RG5aQTo
	dfcOgu35pU98yBOyBCBUDPMEY=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3X6cccitrnqmpNQ--.57970S2;
	Wed, 23 Dec 2026 15:02:53 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: aconole@ovn.org,
	echaudro@ovn.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org
Cc: pabeni@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v2 2/2] openvswitch: test IPv6 extension-header limit
Date: Wed, 23 Dec 2026 07:02:52 +0000
Message-Id: <20261223070252.727921-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223070217.727849-1-shawnq1@163.com>
References: <20261223070217.727849-1-shawnq1@163.com>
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
X-CM-TRANSID:QCgvCgD3X6cccitrnqmpNQ--.57970S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr4kuFykWw1rJr4kGryrXrb_yoWrXrWrpF
	WfCF1YgrW8ZF17W3yfJr48XFy5Kw1kGw13uF9xur4YyrZ8J3s0gF18KrW2kr48CrWxXa98
	ZryDXF1Yk3srZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UAHUkUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R1JV2srch3dZgAA3m

Add KUnit coverage for IPv6 flow-key extraction at the extension-header
limit. The test verifies that a chain at the limit is accepted and a chain
with one additional header returns -E2BIG instead of exposing a partial
flow key.

The test invokes ovs_flow_key_update() with manually constructed packets.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---

Tested: UML KUnit openvswitch-flow passed (1 test).

 net/openvswitch/Kconfig     | 10 ++++++
 net/openvswitch/Makefile    |  2 ++
 net/openvswitch/flow_test.c | 81 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 93 insertions(+)

diff --git a/net/openvswitch/Kconfig b/net/openvswitch/Kconfig
index 19ac9ae18f1e7..1af32e7f554cc 100644
--- a/net/openvswitch/Kconfig
+++ b/net/openvswitch/Kconfig
@@ -40,3 +40,13 @@ config OPENVSWITCH
 	  called openvswitch.
 
 	  If unsure, say N.
+
+config OPENVSWITCH_KUNIT_TEST
+	bool "KUnit tests for Open vSwitch"
+	depends on KUNIT && OPENVSWITCH=y
+	default KUNIT_ALL_TESTS
+	help
+	  This builds KUnit tests for Open vSwitch flow-key extraction.
+	  The tests cover IPv6 extension-header parsing and flow-key updates.
+	  They are available only when Open vSwitch is built into the kernel.
+	  Say N unless you are enabling KUnit tests.
diff --git a/net/openvswitch/Makefile b/net/openvswitch/Makefile
index 46a27ab369f90..739ecbd591228 100644
--- a/net/openvswitch/Makefile
+++ b/net/openvswitch/Makefile
@@ -18,6 +18,8 @@ openvswitch-y := \
 	vport-internal_dev.o \
 	vport-netdev.o
 
+openvswitch-$(CONFIG_OPENVSWITCH_KUNIT_TEST) += flow_test.o
+
 ifneq ($(CONFIG_NF_CONNTRACK),)
 openvswitch-y += conntrack.o
 endif
diff --git a/net/openvswitch/flow_test.c b/net/openvswitch/flow_test.c
new file mode 100644
index 0000000000000..1e6e05d40ba51
--- /dev/null
+++ b/net/openvswitch/flow_test.c
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: GPL-2.0
+/* KUnit tests for Open vSwitch flow-key extraction. */
+
+#include <kunit/test.h>
+#include <linux/if_ether.h>
+#include <linux/ipv6.h>
+#include <linux/skbuff.h>
+#include <net/ipv6.h>
+
+#include "flow.h"
+
+static struct sk_buff *ovs_test_ipv6_ext_hdrs(bool over_limit)
+{
+	struct ipv6hdr *nh;
+	struct sk_buff *skb;
+	unsigned int payload_len;
+	unsigned int i;
+	u8 *hdr;
+
+	payload_len = IP6_MAX_EXT_HDRS_CNT * 8;
+	if (over_limit)
+		payload_len += 8;
+
+	skb = alloc_skb(sizeof(*nh) + payload_len, GFP_KERNEL);
+	if (!skb)
+		return NULL;
+
+	nh = skb_put_zero(skb, sizeof(*nh));
+	nh->version = 6;
+	nh->nexthdr = IPPROTO_DSTOPTS;
+	nh->payload_len = htons(payload_len);
+
+	for (i = 0; i < IP6_MAX_EXT_HDRS_CNT; i++) {
+		hdr = skb_put_zero(skb, 8);
+		hdr[0] = i == IP6_MAX_EXT_HDRS_CNT - 1 ?
+			(over_limit ? IPPROTO_ROUTING : IPPROTO_NONE) :
+			IPPROTO_DSTOPTS;
+	}
+
+	if (over_limit) {
+		hdr = skb_put_zero(skb, 8);
+		hdr[0] = IPPROTO_NONE;
+	}
+
+	skb->protocol = htons(ETH_P_IPV6);
+	skb_reset_network_header(skb);
+	return skb;
+}
+
+static void ovs_ipv6_ext_hdr_limit_test(struct kunit *test)
+{
+	struct sw_flow_key key = { .mac_proto = MAC_PROTO_NONE };
+	struct sk_buff *skb;
+	int err;
+
+	skb = ovs_test_ipv6_ext_hdrs(false);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = ovs_flow_key_update(skb, &key);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	kfree_skb(skb);
+
+	memset(&key, 0, sizeof(key));
+	key.mac_proto = MAC_PROTO_NONE;
+	skb = ovs_test_ipv6_ext_hdrs(true);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = ovs_flow_key_update(skb, &key);
+	KUNIT_EXPECT_EQ(test, err, -E2BIG);
+	kfree_skb(skb);
+}
+
+static struct kunit_case ovs_flow_test_cases[] = {
+	KUNIT_CASE(ovs_ipv6_ext_hdr_limit_test),
+	{}
+};
+
+static struct kunit_suite ovs_flow_test_suite = {
+	.name = "openvswitch-flow",
+	.test_cases = ovs_flow_test_cases,
+};
+
+kunit_test_suite(ovs_flow_test_suite);

