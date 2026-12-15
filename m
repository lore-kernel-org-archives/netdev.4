Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349666;
	b=Ffl3vloebXMw/bFeXrH0qEjiJRvG/cbIp3I0CLeJI3T2Zyu714EoNTnmzRpAQH4EDdvc
	 KLd99/QDMbbrYe0Ia7+99DuuWVxPmKNOSudFn2/Yke0Kb96W/FRe3SUklh8DoGUN/iX2n
	 /ngBftGB4SQjCa2rTs3ntfWtnHcjZj3AMhCBI+CsSOn9QHWcA+XQfbAnJW80Ev0KzjrdO
	 Sa3d5UPxZGjFlQMT4CWmMFP6EH2nIIKeoFWJj8SBLqnUi6u9xiBnoCsXTDsRaqR2eLljK
	 /j3MUyFy1KTigEKKjqHD+nv1OYbUDDXRszJHMboUasjkbd8QsSsowELr8pRPzFos9Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349666;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=0hjShr1KnQ9P7AxgZ/ZBLXVlgiZSgP2kqlSMQbgd/D0=;
	b=R2nbJrM7UiLVB2NxDfQGeErLOzUObkzwJ3vWVWBDFLsIC3EK8FNVoEM8ShKDhhAd76tS
	 Dk0hzwuxECflC90WnILjs0zC+vHvAeqFOAxClBoECNqOsg6YArflaILaC2IeAaadN0M05
	 Qumw3Fz45tBzmLIAKxx31NZd1Lvv3by21hywseNoHskX/TvS+DuwJwawwnYWDUY0psV0d
	 Uju5WL00UwIUic9mwppmhcBI+PRcnWHu+hfWk8ZajPYDzCu+sh5TEjxOWnG982gfg+QvB
	 rGY9voptfr6ljWs+EbqLCySJruKfDZrZNEDiBaMYNsSw7i+mOiprDdpwfeqtxdvxKbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=1ldt8gtk;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FF0606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=1ldt8gtk
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jphJY5pgMz8vjR;
	Tue, 15 Dec 2026 16:47:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797349661;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0hjShr1KnQ9P7AxgZ/ZBLXVlgiZSgP2kqlSMQbgd/D0=;
	b=1ldt8gtkwURbTqCMXLryyPSyEE7PSBXFXebJpFvYAxJ6Xa1BEyMKSu1N09MTfUNdOQDjwS
	frk/jRoUxvMEXscLGtT6xprxvrN/3d+i22nA2FQBCA2LEC2UVOLWuUYbKTsuQgDjrpw085
	3G40Jv2GaM4S+/pxZQRLv0Ir93Q9N0BIwBgI5kHawB18pEZQcrqquYZT+fnktUi7GdPyfK
	QUhAZOeys0ZnJq8OCG8w0ubTlRkTNJarIX2JFCPg74i7Ll3rERMvQXBSdRHrXYuxJf1pgd
	xrUAuhkUTO81NmAT/834c85l2FuqOgGCVl0E/5Gl4z7TgBxGmSnlQgJHjF/79Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of enno@nerdworks.de designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=enno@nerdworks.de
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
	Enno Richter <enno@nerdworks.de>
Subject: [PATCH net 2/2] geneve: avoid emitting outer source port equal to destination port
Date: Tue, 15 Dec 2026 16:47:33 +0100
Message-ID: <20261215154733.45018-3-enno@nerdworks.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215154733.45018-1-enno@nerdworks.de>
References: <20261215154733.45018-1-enno@nerdworks.de>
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
X-Rspamd-Queue-Id: 4jphJY5pgMz8vjR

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

