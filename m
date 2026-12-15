Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321870;
	b=qPLYQUmQJYpkM6CLZzBwb6k/Gb73r/wPAV5W3Ogth8PAfR5yFEd+abiWmnJQtYfJIRsu
	 pQUMW0OvtnAvwTIdLkiQqLHkERZr4V9Ylxcmscrk7CjV8kcxa+FYBQ5QivCSgrsrHZQNB
	 FGo99rg29juAXqqfkBPPnMpkBt9DrHjjv2QmANdY4cXJSDzUTJGVAfP3n2vNghQD6Tqhr
	 0c8RJ0woR29taAk2R9sE3tWRSDG4V9skM+xj6ws/WXBdqCXjkXnXSL0Pra86VJzqQ0FQ4
	 84vYEQ8r8XHCABWiTOX11+d0qQhHHjKHMa2eiGV7uU38BpaDxiDPkKIimGxE8ud/Acg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321870;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yn831bY9sPET2L+O6Uqr5wZJ8uHNVtyfA8KcpgJG5Y0=;
	b=aoDATlHev1WaN4hvYcbYSu9NrS5xkVoFCMpedJ4jcHXhkpQ/4AIrQ8+z1IENO7w+wPZr
	 X5hxagCP3ZS/kld+P27NCzm6B5C3JsBusQGMW1hMQmLRuPO4HZnVCpCpDJQwS6F6cdJ/Z
	 mNJXB/pOcLTD1mkTx29poqjygkUN2MwfTsOn1zybydGcFqrlqnNE+jGWDXzasF0Dntbe5
	 Uvchh6zsZZqZrjsEmbBpB9y/F3TxNoJkPc5cDAwp9bBdOEGEb0dQBigXNo812KukWgFvs
	 sV2XGWDUmZY/VphxZLXXnN1eZa9usOJqhz2JBQ6YLRq799ye/fyoFIwpCC3+4JSlSRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jip7fo24;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA10606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jip7fo24
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yn
	831bY9sPET2L+O6Uqr5wZJ8uHNVtyfA8KcpgJG5Y0=; b=jip7fo24JOzhsp77ce
	qDrJ/UAdJYLx4TkTur5GI5eo6u82Gj4cteH8mfTQVnKWyWuQH9qA3TaLEXvV5YiF
	tJGJgtcLXooK4/UCf+LrAAqAXiW+lwBJclRF28Lq0911dbiI3/aYIqOtXhLmmzYh
	9uoJQhi0A85sZRyTL+ZsC7Bds=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCXdBBO9CBrxONpOw--.23923S2;
	Tue, 15 Dec 2026 16:03:27 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: aconole@ovn.org,
	echaudro@ovn.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org
Cc: i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net] openvswitch: limit IPv6 extension-header parsing
Date: Tue, 15 Dec 2026 08:03:26 +0000
Message-Id: <20261215080326.1617342-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wCXdBBO9CBrxONpOw--.23923S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFy5Xry8Zr43XF1rWw18uFg_yoW8uFyDpa
	4UGrn3Kr4kKr13J34xGF48WryYkr4kCFW3uFykZw1ayryvgr1vgFyrKw4akF1Ska18G34a
	vryYqF1F9as7AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UX4SwUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BA0Qmsg9FAUZAAA3p

Review of the OVS flow-key path found that get_ipv6_ext_hdrs() walks an IPv6
extension-header chain to collect flow-key flags before parse_ipv6hdr() calls
ipv6_find_hdr(). The core parser rejects chains longer than
IP6_MAX_EXT_HDRS_CNT, but the OVS walk continues through the remaining packet
first.

Stop the OVS walk at the same limit. A KUnit test confirms that the
unmodified parser records a late Routing header before returning an error.
A live two-port OVS kernel-datapath test forwards a 12-header IPv6/UDP control
packet and drops an over-limit chain.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Link: https://gist.github.com/shaos26/4fefca955c73e9a143225e76600b3a12
Signed-off-by: Shawn Shao <shawnq1@163.com>

---

Tested: Baseline and fixed x86_64 QEMU/KVM builds; ovs-ipv6-exthdr KUnit
test. A TAP/e1000 test injected 200,000 181-header packets into a two-port
OVS kernel datapath on each kernel; OVS recorded the packets as missed/lost,
and the egress port did not transmit them. A 12-header control hit the flow
and was transmitted. A focused veth run measured median sender system CPU of
1.222363 seconds baseline and 0.903165 seconds fixed for 200,000 packets.
These tests show excess packet-processing work, not memory corruption or a
system-wide denial of service.

 net/openvswitch/flow.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
index 5fbeb0cca9dce..55e5c09941535 100644
--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -271,12 +271,17 @@ static void get_ipv6_ext_hdrs(struct sk_buff *skb, struct ipv6hdr *nh,
 	u8 next_type = nh->nexthdr;
 	unsigned int start = skb_network_offset(skb) + sizeof(struct ipv6hdr);
 	int dest_options_header_count = 0;
+	int exthdr_cnt = 0;
 
 	*ext_hdrs = 0;
 
 	while (ipv6_ext_hdr(next_type)) {
 		struct ipv6_opt_hdr _hdr, *hp;
 
+		if (next_type != IPPROTO_NONE &&
+		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			return;
+
 		switch (next_type) {
 		case IPPROTO_NONE:
 			*ext_hdrs |= OFPIEH12_NONEXT;

