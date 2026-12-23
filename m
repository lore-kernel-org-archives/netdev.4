Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009412;
	b=caE3cnW/NTBj+TOtYiqiD2kBnbLZ7wBg5oVHcwE3boql0Rls88TjvLndWKGajlPDG7M6
	 FPuwVU3YqjCWXqXy/YmVvx+ErS1WIdvRkZ1b3oJs+BEztQJpPBDDnTyNCzzu7yEguWkpK
	 rma8gGvS3yPRgezdII3nZM1d1E8XuhcN82/h09pqsATXZ4KA4azm/6btEMPKipWwmiMyq
	 ZGPtJp3qsgz/IDELINrzH0JmMA+h0PuWazk48WGppISEpS4ZHJZ8VTUYf6cRWXM05puDy
	 Oz8oWzyDmfJagaU50/og7N5D/hdv9NxEXiquJ+tedcBv6D67kQk6f+IaQq6gpFcXFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009412;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=+If2z/NvH4XzmRkica/BTEidgsIL9kRA2WDdVDkYtzA=;
	b=PM+O99Vic7wBMx+MSHm8zsPjne82tp1rAFEPYgasabeRwuF1qMDWNrYPSy9s5tH+xa++
	 QKyA0o/9hfHzyQ59w7aaomCNr9tMRKvV9s07qmcO+J36qh1rROTuu0zrV27bF/lePQWu1
	 /B3cuYYJId7IKGikloZFhfO2XTBzr5KC+W/7gg6BmedseXGchR3uZhbuQbbPIpYXwadS2
	 ZYJ4IqK81KGEWaZYYSaBhpzJS1JdTuCJuMVq/pai2EFsVbKly8yr5zTvda7Q++sEENI6k
	 uv1iWcexHaMkmTizoxTm8QlIgctMcocIdBTZeByTvviFZeXQTB3w9pc+L4OZLIzy+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IzJ++Ni3;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671EA606A685
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671EA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IzJ++Ni3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+I
	f2z/NvH4XzmRkica/BTEidgsIL9kRA2WDdVDkYtzA=; b=IzJ++Ni3UsVJPoVISr
	6RdJJCe7P9jta5A9vv7+wW9oUkDNQCzQUBmXNxMPh/NqCey79Au8kt2PGVUMw3Sx
	FMAXkDpMTwy4VyDd9FEROrF/Nvg2yl5tB3R4cSi1OucjXADxuS3mN/+7BI8Yn8tH
	eQihoj0FZqBSreGAuNIuv+ctg=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3f+4Qcitrs915Rw--.51315S2;
	Wed, 23 Dec 2026 15:02:41 +0800 (CST)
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
Subject: [PATCH net v2 1/2] openvswitch: reject over-limit IPv6 header chains
Date: Wed, 23 Dec 2026 07:02:40 +0000
Message-Id: <20261223070240.727886-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD3f+4Qcitrs915Rw--.51315S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF4fGr4fKF43Ar18KF1UAwb_yoW5WFW3pF
	17GrnY9r4kCFna9w4xGr4kurWYkr48JFyfuFy8Gw1FyF1Igrn5KFy8Kw1akF13tr18Waya
	qryYqFs5ua4xArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UAHUkUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hFGVGsrchHziAAA3p

The OVS IPv6 extension-header walk can stop at the parser limit and leave
a partial ipv6.exthdrs flow-key field. Flow matching and upcalls can then
use a key that omits a later extension header.

Return an error when the OVS walk exceeds IP6_MAX_EXT_HDRS_CNT and propagate
it from IPv6 key extraction. This rejects the packet before a flow lookup or
upcall can use the incomplete key.

A code review found the OVS walk did not stop with the core IPv6 parser. The
KUnit regression in the next patch checks the exact limit and the first
excess header.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v2:
- Return an error instead of continuing with a partially populated IPv6 extension-header key.

Tested: UML KUnit openvswitch-flow passed: a 12-header chain succeeds and a 13-header chain returns -E2BIG.

 net/openvswitch/flow.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
index 5fbeb0cca9dce..e8d8c8d7cbf8f 100644
--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -264,24 +264,31 @@ static bool icmphdr_ok(struct sk_buff *skb)
  *      Encapsulating Security Payload header
  *      Destination Options header
  *      upper-layer header
+ *
+ * Return: true if the extension-header count exceeds the IPv6 parser limit.
  */
-static void get_ipv6_ext_hdrs(struct sk_buff *skb, struct ipv6hdr *nh,
+static bool get_ipv6_ext_hdrs(struct sk_buff *skb, struct ipv6hdr *nh,
 			      u16 *ext_hdrs)
 {
 	u8 next_type = nh->nexthdr;
 	unsigned int start = skb_network_offset(skb) + sizeof(struct ipv6hdr);
 	int dest_options_header_count = 0;
+	int exthdr_cnt = 0;
 
 	*ext_hdrs = 0;
 
 	while (ipv6_ext_hdr(next_type)) {
 		struct ipv6_opt_hdr _hdr, *hp;
 
+		if (next_type != IPPROTO_NONE &&
+		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			return true;
+
 		switch (next_type) {
 		case IPPROTO_NONE:
 			*ext_hdrs |= OFPIEH12_NONEXT;
 			/* stop parsing */
-			return;
+			return false;
 
 		case IPPROTO_ESP:
 			if (*ext_hdrs & OFPIEH12_ESP)
@@ -366,7 +373,7 @@ static void get_ipv6_ext_hdrs(struct sk_buff *skb, struct ipv6hdr *nh,
 			break;
 
 		default:
-			return;
+			return false;
 		}
 
 		if (next_type == IPPROTO_FRAGMENT) {
@@ -392,6 +399,8 @@ static void get_ipv6_ext_hdrs(struct sk_buff *skb, struct ipv6hdr *nh,
 			start += ipv6_optlen(hp);
 		next_type = hp->nexthdr;
 	}
+
+	return false;
 }
 
 static int parse_ipv6hdr(struct sk_buff *skb, struct sw_flow_key *key)
@@ -409,7 +418,8 @@ static int parse_ipv6hdr(struct sk_buff *skb, struct sw_flow_key *key)
 
 	nh = ipv6_hdr(skb);
 
-	get_ipv6_ext_hdrs(skb, nh, &key->ipv6.exthdrs);
+	if (get_ipv6_ext_hdrs(skb, nh, &key->ipv6.exthdrs))
+		return -E2BIG;
 
 	key->ip.proto = NEXTHDR_NONE;
 	key->ip.tos = ipv6_get_dsfield(nh);

