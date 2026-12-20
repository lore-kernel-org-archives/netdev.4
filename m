Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744968;
	b=OeqVYXjL2RxN8yked6Htv3wy89cu+yrYRV0ZKodQydeRlho/vDtKxuMbU4womc+nM7sz
	 xiCDEx5YZo4Km7MeaCJSOBmx/M2b9et/nBlN3tjBQLIno8dia5bD7+6PObpNoRwKDAOF4
	 HHs7HbHoVyW0OKYIXMZ2mSa4GFr2NnqL0frnMFMYdmx7KXY0nCe/MM+J/iVLdjUCv0VIH
	 KZfyRcp5yTLCED5otZ9aQX2xENIrc5xjyBINcbXHpcg0pHXpQ5Omefw9Oo5YrNVGa6XNC
	 v4pj8L8tZBOaOITQFwlhakCjMgyiVfZa9DZ3BbTCBIk9gMs76a+6Msa8J8o5eaCgD/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744968;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=0hjShr1KnQ9P7AxgZ/ZBLXVlgiZSgP2kqlSMQbgd/D0=;
	b=Ne05Cv8b0RNY6brMk1HIK/gHiF8cfk9c8kx5/6zJB7yRRsmuJNmUvRi68N67lR+9gelV
	 ejmMSc5wGNX+EkufBNOb/BJ1zipFNf1H3V+2z2MJIYqdQ8q7URn9a9LrHIJjP6BKyoeDP
	 dBv6PSRhaDP8chneYQb33Fdnq/pn+mCpHGVk6P5+S++9RWQkovGLMX1Jbps6cLhe0+K1i
	 Sz49WYN3lcTU7HxuG6CTpSY2HwcZB9Hi+klJ+zvfNWtTLhDEtu0EewyZzBazwtZvvkmlf
	 /anj3D/8Td2LhSu52FDmSWB6A4PsuKjHuq/9TU5aTvbhVavxLwrAm3s8+qjrnMH8atg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=PsSFztuq;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0076B606A337
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0076B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=PsSFztuq
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jsVVX478wzKnlq;
	Sun, 20 Dec 2026 06:36:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797744964;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0hjShr1KnQ9P7AxgZ/ZBLXVlgiZSgP2kqlSMQbgd/D0=;
	b=PsSFztuqjivvnf46DjQXJhBn7AecrziHU8uw0pFgKIPDXktJcxGnMY7Ju0vKs+YCOQ6S9z
	ogbnh7DxM0DK/xyT0hZWLRDVhMWEWb3rP4BNU5rDM/QCDJxYOzsdovp/Ug+U4NTY/sKYeL
	2ZQzq6qRGT5UaiOVe4Ft2IrNTWM3oz/THaD4sg52CMo4i/vpQSu3smR8zNaiWQLKcZMTfB
	91bQXPeFNaxms66gV/MiQNtlfLGxWq32eKuOAtEd7PKgfJ14ThXYTamOQzkEcijsi5ge+L
	uDKFVvU6yhdqZ0W69MiMhc1FoNHTc8SKpmg4RkYoU9etnaFe3n5XMkIZfWXVdw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of enno@nerdworks.de designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=enno@nerdworks.de
From: Enno Richter <enno@nerdworks.de>
To: netdev@vger.kernel.org
Cc: ipsec@lists.linux.dev,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Antony Antony <antony.antony@secunet.com>,
	Mark Gray <mark.d.gray@redhat.com>,
	Qiuyu Xiao <qiuyu.xiao.qyx@gmail.com>,
	Beniamino Galvani <b.galvani@gmail.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Enno Richter <enno@nerdworks.de>
Subject: [PATCH net v2 2/2] geneve: avoid emitting outer source port equal to destination port
Date: Sun, 20 Dec 2026 06:35:59 +0100
Message-ID: <20261220053559.16002-3-enno@nerdworks.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220053559.16002-1-enno@nerdworks.de>
References: <20261220053559.16002-1-enno@nerdworks.de>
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
X-Rspamd-Queue-Id: 4jsVVX478wzKnlq

Unlike VXLAN (which defaults to ip_local_port_range), Geneve defaults to
port_min=1, port_max=USHRT_MAX and therefore hashes 1 in 65,534 flows to
an outer UDP source port equal to its destination port (6081).

When Geneve is protected by transport-mode IPsec with bidirectional port
selectors (e.g. OVS ovs-monitor-ipsec + Libreswan with equal-priority
leftprotoport=udp/6081 and rightprotoport=udp/6081 connections), packets
with sport == dport == 6081 match both directional XFRM policies. Across
all four possible equal-priority policy orderings on a peer pair, at least
one direction drops every packet of that flow on the receiver with
XfrmInTmplMismatch and UDP_MIB_INERRORS.

Avoid emitting sport == tp_dst whenever the effective port range contains
more than one port by deterministically advancing to the next port in
range, preserving per-flow hashing and packet ordering.

Fixes: e305ac6cf5a1 ("geneve: Add support to collect tunnel metadata.")
Fixes: 8ed66f0e8235 ("geneve: implement support for IPv6-based tunnels")
Signed-off-by: Enno Richter <enno@nerdworks.de>
---
 drivers/net/geneve.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 0ab729f05..a381886a5 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -1379,6 +1379,26 @@ static u8 geneve_get_dsfield(struct sk_buff *skb, struct net_device *dev,
 	return dsfield;
 }
 
+static __be16 geneve_flow_src_port(struct net *net, struct sk_buff *skb,
+				   const struct geneve_config *cfg)
+{
+	int min = cfg->port_min;
+	int max = cfg->port_max;
+	__be16 sport;
+
+	if (min >= max)
+		inet_get_local_port_range(net, &min, &max);
+
+	sport = udp_flow_src_port(net, skb, min, max, true);
+	if (unlikely(sport == cfg->info.key.tp_dst && min < max)) {
+		u16 port = ntohs(sport);
+
+		sport = htons(port == max ? min : port + 1);
+	}
+
+	return sport;
+}
+
 static int geneve_xmit_skb(struct sk_buff *skb, struct net_device *dev,
 			   struct geneve_dev *geneve,
 			   const struct geneve_config *cfg,
@@ -1402,9 +1422,7 @@ static int geneve_xmit_skb(struct sk_buff *skb, struct net_device *dev,
 
 	use_cache = ip_tunnel_dst_cache_usable(skb, info);
 	tos = geneve_get_dsfield(skb, dev, cfg, info, &use_cache);
-	sport = udp_flow_src_port(geneve->net, skb,
-				  cfg->port_min,
-				  cfg->port_max, true);
+	sport = geneve_flow_src_port(geneve->net, skb, cfg);
 
 	rt = udp_tunnel_dst_lookup(skb, dev, geneve->net, 0, &saddr,
 				   &info->key,
@@ -1520,9 +1538,7 @@ static int geneve6_xmit_skb(struct sk_buff *skb, struct net_device *dev,
 
 	use_cache = ip_tunnel_dst_cache_usable(skb, info);
 	prio = geneve_get_dsfield(skb, dev, cfg, info, &use_cache);
-	sport = udp_flow_src_port(geneve->net, skb,
-				  cfg->port_min,
-				  cfg->port_max, true);
+	sport = geneve_flow_src_port(geneve->net, skb, cfg);
 
 	dst = udp_tunnel6_dst_lookup(skb, dev, geneve->net, gs6->sk, 0,
 				     &saddr, key, sport,
@@ -1675,9 +1691,7 @@ static int geneve_fill_metadata_dst(struct net_device *dev, struct sk_buff *skb)
 
 		use_cache = ip_tunnel_dst_cache_usable(skb, info);
 		tos = geneve_get_dsfield(skb, dev, cfg, info, &use_cache);
-		sport = udp_flow_src_port(geneve->net, skb,
-					  cfg->port_min,
-					  cfg->port_max, true);
+		sport = geneve_flow_src_port(geneve->net, skb, cfg);
 
 		rt = udp_tunnel_dst_lookup(skb, dev, geneve->net, 0, &saddr,
 					   &info->key,
@@ -1702,9 +1716,7 @@ static int geneve_fill_metadata_dst(struct net_device *dev, struct sk_buff *skb)
 
 		use_cache = ip_tunnel_dst_cache_usable(skb, info);
 		prio = geneve_get_dsfield(skb, dev, cfg, info, &use_cache);
-		sport = udp_flow_src_port(geneve->net, skb,
-					  cfg->port_min,
-					  cfg->port_max, true);
+		sport = geneve_flow_src_port(geneve->net, skb, cfg);
 
 		dst = udp_tunnel6_dst_lookup(skb, dev, geneve->net, gs6->sk, 0,
 					     &saddr, &info->key, sport,
-- 
2.56.1

