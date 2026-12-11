Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004669;
	b=jdTwma4x4Y5yIlZHfp5B7wWev/VOL3P9dLMeEiljVafYlXjcvKWDamQ5zZHqrb2vIaKd
	 +WP1051+SCWrUSJB8lG2I2DlA+BArj0+YYW6PEpXbdn/dYzsVUPOFmS45kq2eSquDUXci
	 tGP7m8Io/J6gwR8DgiUAzrbY2p3FbCLDbhgdDzOkZVtPmro55I0x8bUdfuifH4UaRwLrp
	 IEL6x2MqYXWDId32JgwMb6giJvbQ7eA4pH+h2JgglLwQthqYBRD31OANx+0ptBWdBFZuT
	 zYa4JSEs2rSCN7Oxgcg3riFeimHWbQMoo4s0i6f2EHLIVBqxjicpQEdXjXp/kIgYDMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004669;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=/hjqbONs702e+OFj8a+ji9MxS/jW6F8y21eDTg2BWe4=;
	b=x2KsyyIAJonwJdHk4tbwCvwmAQwkJ+gNc1V8RssuaQDSpdA2Mpcp52Swts4dLgLNJqv2
	 D3fTypvEq0Cdb85/+MzXfnCD2cq8yCFw0tnJbhjOMetZTSKG9CBX67yCL1xA8OKh1+B49
	 DrJWa6DELO0H3e+wYwityGEeVcUNLI7qfMNF1cB3agM50RUm2GRJlGkfwE8bBH6ECyX+G
	 G+Z1EO6iJlEYpEk2Ms7/NovKfVuHqGI1eDNmwA1zd31jN95BbDjxB3aLj93F/lcUvb4RF
	 cM2meRrzvw9eHh17NalAii1mL6W3pAVuVaYbf+zG+sdprFeCuQFL1bh3LrKc9Ps5fdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fW0GDV3u;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D266606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D266606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fW0GDV3u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=/h
	jqbONs702e+OFj8a+ji9MxS/jW6F8y21eDTg2BWe4=; b=fW0GDV3uXWZZOhMR7v
	hRULIc3RRKJnDlGxFdppby2C95s2IgF8T2QKAdFoIztjRZ/vvihXAF3Br49/tLit
	2/xG49R2L+hhzPl0WMR/oBo3rlKo67EmnBI89/ksoMW08jmM4kQok0vzw+qSKWyS
	l45oXO1XW5RMNfQZ5baHtiTsg=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnT_lHHRxr8n3_Eg--.43859S2;
	Fri, 11 Dec 2026 23:56:55 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jonathan Lemon <jonathan.lemon@gmail.com>,
	xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] xen-netback: set SKBFL_SHARED_FRAG in xenvif_skb_zerocopy_prepare()
Date: Fri, 11 Dec 2026 23:56:52 +0800
Message-Id: <20261211155652.4156412-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wDnT_lHHRxr8n3_Eg--.43859S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr48WFy5JrWxtF4xCw1ftFb_yoW8KFy8pr
	WUKas0vr4DJF1Ik3WUAF4Y9F4fXFZ8KrW3ur9av3WfZrsFqrn29ry8KryYyFs3ArZ5CrWI
	q34Yqa42vFn8uaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pisa97UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqwc6wWscHUdS2gAA3y

xenvif_skb_zerocopy_prepare() currently sets only SKBFL_ZEROCOPY_ENABLE
in skb_shinfo(skb)->flags, omitting SKBFL_SHARED_FRAG (unlike every
other zerocopy producer in the kernel which sets SKBFL_ZEROCOPY_FRAG).

Netback TX fragments are grant-mapped DomU pages that remain writable by
the guest while in flight in Dom0. Because skb_has_shared_frag(skb)
returns false, software checksum paths such as skb_checksum_help() and
skb_crc32c_csum_help() skip linearizing the skb before computing the L4
checksum over guest-mutable pages, allowing concurrent guest mutations
to produce frames with mismatched checksums on egress.

Set SKBFL_ZEROCOPY_FRAG (SKBFL_ZEROCOPY_ENABLE | SKBFL_SHARED_FRAG) so
software checksum helpers linearize the skb first, while hardware
checksum offload and skb_orphan_frags_rx() behavior remain unchanged.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified on v7.3-rc7
(8,839/10,000 checksum mismatches under concurrent DomU mutation before
the fix vs 0/10,000 after).

Fixes: 06b4feb37e64 ("net: group skb_shinfo zerocopy related bits together.")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 drivers/net/xen-netback/interface.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/xen-netback/interface.c b/drivers/net/xen-netback/interface.c
index b233834ec6cc..a7b6e39d8c0f 100644
--- a/drivers/net/xen-netback/interface.c
+++ b/drivers/net/xen-netback/interface.c
@@ -44,15 +44,15 @@
 /* Number of bytes allowed on the internal guest Rx queue. */
 #define XENVIF_RX_QUEUE_BYTES (XEN_NETIF_RX_RING_SIZE/2 * PAGE_SIZE)
 
-/* This function is used to set SKBFL_ZEROCOPY_ENABLE as well as
+/* This function is used to set SKBFL_ZEROCOPY_FRAG as well as
  * increasing the inflight counter. We need to increase the inflight
  * counter because core driver calls into xenvif_zerocopy_callback
  * which calls xenvif_skb_zerocopy_complete.
  */
 void xenvif_skb_zerocopy_prepare(struct xenvif_queue *queue,
 				 struct sk_buff *skb)
 {
-	skb_shinfo(skb)->flags |= SKBFL_ZEROCOPY_ENABLE;
+	skb_shinfo(skb)->flags |= SKBFL_ZEROCOPY_FRAG;
 	atomic_inc(&queue->inflight_packets);
 }
 
-- 
2.43.0

