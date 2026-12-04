Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361128;
	b=iPR7QiSngSvDldtxR07NyiL0QB9L3Q+tH9ftqZgrOO6r3+idsByu0/ojufW92HFE+Gt/
	 aj525CFeg8PtoRQDl9VVdak35EVospD8othqA5TZMBHPUQO2fqaemr3Ipaox1eytQNbMt
	 uLlPKOacZ/OVdDyogFsfKlRE3bcBSOuzqervzmYU3Q/bzMy1JfR2lJzAP5OwRI0doLjm9
	 CMNCC5gVYAl0rFA4C8zaY0ex/h3IMJ7fxXpy5jIMaE6Q1E4mMfN6OFgisHPc7YFEkFwuS
	 YiMXZTbuC2CvSYWLMnwengCO9gRPo3KwgU9YxvTX7mvGabk7slafjPWYnMEK8Zd4U5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361128;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rf9ECdqzt/QzRNLO7Fq58UxrDRfXHWPobN3Tp63K10A=;
	b=HY9YIKpAHcpGxt7gTJpx+Y6+RLxQterdAH3zjy3hPnVx1z6mx7g19bQUCkKQcaZzntos
	 nnO5GKgjFWao9vj/RH2tMxjZnHUuglzWmn1lFp6SPGjMzLxGe06tN5UIBiKd9Y42X1f+b
	 52HGF2ax/OcRsKYwJSNAI3Ppz9BOix2Elk3neIGxFT6EgigXmDXt1C96pwkztIXrNUww+
	 gm/bNQVkwc11+pu6bUzjcaGGPA0ldmaAjQsj07cnAnsVGt0u23ilK/iEFX2LWWv5/vORF
	 e6TeUW44XjAmaIf/5oqjn7pThKnsi3OJsiGqyJYGIhp4GDRW/5Y2GQLIvZQZuNl7G4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yWPGVvg3;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=LPj2ooJS;
	arc=none smtp.remote-ip=125.209.209.17
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAEA606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAEA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yWPGVvg3;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=LPj2ooJS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796361126;
	bh=n+nMiRAKCLCe/lBKX926DLIIWOrjg7iBrgAVdI1wNUI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=yWPGVvg3A6/F5m6FAChDWP0d5AdhNb8cvxX+Su8ytpwTwWamioJNAmkHvYJbtTO27
	 nKRdYwfW7o9f66+0hFjWrugvPZyiWI32cVc7HMjYta8u6OyAv2heLfxJ+il93Vi1/8
	 U2+At2pseq5ROvJ5N0E7rl3hs/oilGjyOsYmuECUyLR3OkMDEgkfHrhRUD5Ljl37B3
	 BdekixStyOUePf/jPNxj7ecuxrGEBz1UyXsk53/WuEyGgmp5kOazQBEZHC1gHbg0ao
	 1eNgSP2VzPd+INJw8gxTudq98h6flZOJj1Fw/6nGAtx7gDdUmuV/TP9H62gP2rxATA
	 UTQvg4IQ9i6kA==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id U2MXCKMdTDC+1Kyo3fbdlg
  for <netdev@vger.kernel.org>;
  Fri, 04 Dec 2026 05:12:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796361126; bh=n+nMiRAKCLCe/lBKX926DLIIWOrjg7iBrgAVdI1wNUI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=LPj2ooJS4p4i+2LE135VT0Jv3EWISY3Ij8bdRyFp8pQ/b/mVF+sdLdR2oRTcx/qai
	 nUik7FI8Jw4jV/NWGtCfM5P4voBcve+1Tmq9dusPTGWZj/qqwDTMDH4pMh37ubm5XB
	 tdIvsHz4P3J8y8XnI+NGD9VXkN+VasFU5p0vvlaG/wr27gOuvyGMMyUFzKE4bdyR+Z
	 sT4+4hgjf06xo8G19+4+850bl0TpdOwoNe8quf3XYO2vVsa2JOJOvlbLNUc7JuJliB
	 u/JfEEcDcAV6Z/Lwosv+BpZgU6qTsjGePPX6DHvcCrAZYTfNIyC1X6BvJW/Uy9IcJT
	 DQVk0yAFWpHDg==
X-Session-ID: kMVYfMoBQxuuPrBFQ902-g
X-Works-Send-Opt: wqYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuwjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: YdnZKqMlFqJZ+Hm9Kob/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id kMVYfMoBQxuuPrBFQ902-g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:12:05 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: iptfs: initialize unset MAC headers on inner skbs
Date: Fri,  4 Dec 2026 14:12:04 +0900
Message-ID: <179633878834.538813.3134233076431912228@skku.edu>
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

iptfs_alloc_skb() leaves the MAC header unset.  When reassembly completes,
iptfs_complete_inner_skb() sends the inner skb through gro_cells_receive()
without initializing it.  An AF_PACKET listener then derives a large push
length from the unset header and trips skb_under_panic():

  kernel BUG at net/core/skbuff.c:215!
  RIP: 0010:skb_panic (net/core/skbuff.c:215)
  Call Trace:
   <IRQ>
   skb_push.cold (net/core/skbuff.c:225 net/core/skbuff.c:2680)
   packet_rcv (net/packet/af_packet.c:2195)
   __netif_receive_skb_core.constprop.0
     (net/core/dev.c:2581 net/core/dev.c:6397)
   gro_cell_poll (net/core/gro_cells.c:79)

Reset the MAC header to the start of the inner packet when it is unset.
Preserve a valid L2 header when the receive path rebuilt one from the outer
skb.

Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egress) handling")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This issue was found by an LLM-guided test generator used in our research prototype.
A reproducer is available on request.

 net/xfrm/xfrm_iptfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a1829..22f83e25a86e 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -665,6 +665,8 @@ static u32 __iptfs_iplen(u8 *data)
  */
 static void iptfs_complete_inner_skb(struct xfrm_state *x, struct sk_buff *skb)
 {
+	if (!skb_mac_header_was_set(skb))
+		skb_reset_mac_header(skb);
 	skb_reset_network_header(skb);
 
 	/* The packet is going back through gro_cells_receive no need to
-- 
2.43.0

