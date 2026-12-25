Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195229;
	b=EJkZPPaLjxVhjRoPsIyi+CuBvvjHfVrHtZaNSm7P8GhKpAPG/I9q/TS1sa45aFo6k89q
	 Pp9483wdsAtXCYkotnUuvTrNV2qSUbW/WUe68JRtC/S6r75a3ET9tppKmalYhUsV7wq0G
	 KrcxGXLFFlN9Corg8yhRBtn8aU9cbYE9s12qStfOuiobWFJizw2F6IJepPYEMC0uuN1qA
	 +HA4+mTp0yJhRcXDpcO6PwRdyC+j1mAxJ/MCvHqd4pnDn/kyCrXQKB8Bz9vg4Ni+d82gR
	 04rRsnV0nDAaBe6A+k62vYgfIznfG1hD4JT1CwuwZoUWRfbWNju6UxyIuxrdTmSLuDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195229;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=e8QBOiZjK4fq4SATrbRYwHjtRyCNsm9VZgwixsoajGc=;
	b=sipE+UxV82/IISEFKXB0PjGGuLB5P1X1BqIOW4p4n2Ofpih8dLcIbqMF9qYMBnygslrR
	 1IrFOowPIF422xf78KkZl+vPXkGXTMln8L157CfmjLGDi+AT3oB6t/gZxEjGCPhZBLdjC
	 tMdec+E+7URhtNhSmtlV3UzQbg3BnEjWzX6DaMji4OXL4Z0Bhu/TLCOGdsqmsjEqBM3zT
	 Kc0koSExflxDsj94pay2WpCwRhYJWybEOxquWnHdTliWI+4VSFr/6+zVg17FgMqg+mgll
	 QPh5sx/kLeQfvj0UaAHIdth7xCGi7PQX86ecnbRkVC9WfmAPzljPw6M5xoKbn3EfX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YsDjoSuE;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B821606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B821606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YsDjoSuE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=e8
	QBOiZjK4fq4SATrbRYwHjtRyCNsm9VZgwixsoajGc=; b=YsDjoSuEtRWMBYCKcA
	RQwn47xkc7vK40QOnrdpvFii9IqEA3Mdodb59QcKFxf/qPhLCA/3GUyRyRgumv1d
	hsjctV3aGmJ8VYZUX0jFffjHXyrK792SFE/RjOCsUdl8uNTU4Klqh0Xv1HewLtqk
	0pzAGo94SA5M1+zhgRtwIy9R4=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wB376LXRy5ruHfCQw--.5990S2;
	Fri, 25 Dec 2026 18:39:20 +0800 (CST)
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
	xen-devel@lists.xenproject.org
Subject: [PATCH net v4 1/2] net: bound IPv6 checksum extension-header walks
Date: Fri, 25 Dec 2026 10:39:19 +0000
Message-Id: <20261225103919.2552792-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wB376LXRy5ruHfCQw--.5990S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF15uF1DZrWxKFWxGryfJFb_yoW8Wr1rpa
	yUWr97Gr4DuF4fAFZ7Jr4kuw1Fkw4DJw13ZFs3K3WrKF9xKFnYgFW7tF4jyayaqrWrGryr
	WF1Yvr4F9FyDJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UX18PUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hhufGsuR9hi-gAA3+

A code review found that skb_checksum_setup_ipv6() did not bound its
extension-header walk. A nonlinear skb with a long chain can cause repeated
pull-tail work before the packet is rejected.

Keep the walk within IP6_MAX_EXT_HDRS_CNT. The existing -EPROTO path
rejects a chain that does not reach a transport header.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v4:
- Keep the done check in the bottom-of-loop guard and remove it from the
  while condition, as requested in review.

Tested: net/core/skbuff.o built; UML net_core KUnit passed all 33 tests.
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 31ed9d96c2683..3e54db30ffe2c 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6443,6 +6443,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	u8 nexthdr;
 	unsigned int off;
 	unsigned int len;
+	int exthdr_cnt = 0;
 	bool fragment;
 	bool done;
 	__sum16 *csum;
@@ -6459,7 +6460,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	nexthdr = ipv6_hdr(skb)->nexthdr;
 
 	len = sizeof(struct ipv6hdr) + ntohs(ipv6_hdr(skb)->payload_len);
-	while (off <= len && !done) {
+	while (off <= len) {
 		switch (nexthdr) {
 		case IPPROTO_DSTOPTS:
 		case IPPROTO_HOPOPTS:
@@ -6519,6 +6520,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 			done = true;
 			break;
 		}
+		if (done || unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			break;
 	}
 
 	err = -EPROTO;

