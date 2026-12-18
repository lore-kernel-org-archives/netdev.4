Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579798;
	b=QD1H37/2BNvkUEeBDqwhqwLAKprnu6aBG6/4V511RzVIHPVVEBV4iYFxctWKepfrNq5D
	 MUK68I9nIJtl7QyMVyGbVz4NqljanBN3OXTnVA/IhwK2qOY7YWzMAbhF+TUQ0mGiUFrvt
	 z7k8KHSKFkSt9PuPoBqN0Dk8o+ALmUW5Kg6s9PKhFYRzDtL2IXhsmleU3rwl/WhypnMTc
	 Syjw2KNTozTtI77t3DeNCOFB9PxMtnzksIPtdT7+34M7vKvsvLyn5k0xQcH1wmoQOlFn2
	 URQ6UXmzCQ28uNn4CjHgYMC8077R66GNCuO/HHbtahu5GzhYzmLMT9p05XTr5YfI9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579798;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CakRLORMUDM1v0Frjey6BbvkNyARi20j0A3/xJHJv1w=;
	b=oMXzj/ajnTPLqqui3vjAuSfq9DnrH0yL+uw+/gG9s73Zdl1VirAHVOECstnPEbt0NdBk
	 fpSsprjYbeyGwdXr2NXzSLAtcg3JUTHuKSS6S9q3/KBD6vv9pTAWGnUQnSoNOAmYWcnz2
	 0VszsvXgT8CbBMq/ybsnxtEuTiKcj3BtiDqY7PsrKWB5EhDVDmmuZCTOixRHbUdQpkZme
	 3q01Y/fCyeKkuJPjw//ncWMhHxjoJPMRP8h6+f/CjUb+lAFPtoxTOPLtSLp9yR97zA+vv
	 9+/WWTMFQ1STRIphwD2ylLOfc4BtI5YWGFqIVzDXIRhxAt3Ksj248DWtw2ZgZLqaowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LB5SxaCL;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8DE606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LB5SxaCL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ca
	kRLORMUDM1v0Frjey6BbvkNyARi20j0A3/xJHJv1w=; b=LB5SxaCL0JOZ2FKKGW
	1VEmBJFZqnWW4RELVCbzlk7RIUJFPxiSGZNV47qg0snCXJP9ATvxzGXq3d5sGV8s
	MIRr4lwwg4OsGxUkS9BDaobT07gh5SUORCwRSYyUTgLKNCEQlPWJCujMGhZS2VQb
	Xlben3JR3EZ92aS12TveUh0Qk=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXcX7z4yRrJ6g1Mg--.18224S2;
	Fri, 18 Dec 2026 15:42:43 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: wei.liu@kernel.org,
	paul@xen.org,
	xen-devel@lists.xenproject.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net] net: bound IPv6 extension-header parsing in checksum setup
Date: Fri, 18 Dec 2026 07:42:42 +0000
Message-Id: <20261218074242.141103-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgBXcX7z4yRrJ6g1Mg--.18224S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1DKFWxZFy8Zr4xuF43trb_yoW8tF18pa
	yDAFWfKr4DCF1ayF1kKr1v9F93Kws3GasxWF4xKa4Fyr98Kr15KFWfKr4UAa1xKrWku345
	Wr43Jr1Y9FWDZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrVyxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxQaKGsk4-T7vQAA33

Code review found that Xen netback calls skb_checksum_setup() for a guest
TX request marked XEN_NETTXF_csum_blank before passing it to
netif_receive_skb(). The IPv6 helper walks the complete extension-header
chain, unlike the receive-side IPv6 parser, which stops after
IP6_MAX_EXT_HDRS_CNT headers.
This lets a guest force unnecessary parsing work in netback for each packet.

A guest can submit a 65,514-byte Ethernet frame containing 8,184 eight-byte
Destination Options headers. A KUnit test confirmed that the unmodified
helper reaches the UDP header after scanning the whole chain.

Bound the walk to IP6_MAX_EXT_HDRS_CNT and return -EPROTO before processing
an over-limit header. The 12-header control and long-chain KUnit tests pass
with the fix. The KUnit test calls the helper directly; no live Xen
guest/backend test or separate networking selftest was run.

KUnit reproducer, kernel config, and baseline/fixed logs:
https://gist.github.com/shaos26/1515a6843dc587c0e96d9ce00574e3c5

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---

 net/core/skbuff.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..f01c4b31daaea 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -75,6 +75,7 @@
 #include <net/gso.h>
 #include <net/hotdata.h>
 #include <net/ip6_checksum.h>
+#include <net/ipv6.h>
 #include <net/xfrm.h>
 #include <net/mpls.h>
 #include <net/mptcp.h>
@@ -6085,6 +6086,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	u8 nexthdr;
 	unsigned int off;
 	unsigned int len;
+	int exthdr_cnt = 0;
 	bool fragment;
 	bool done;
 	__sum16 *csum;
@@ -6102,6 +6104,12 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 
 	len = sizeof(struct ipv6hdr) + ntohs(ipv6_hdr(skb)->payload_len);
 	while (off <= len && !done) {
+		if (nexthdr != NEXTHDR_NONE && ipv6_ext_hdr(nexthdr) &&
+		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT)) {
+			err = -EPROTO;
+			goto out;
+		}
+
 		switch (nexthdr) {
 		case IPPROTO_DSTOPTS:
 		case IPPROTO_HOPOPTS:

