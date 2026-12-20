Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744973;
	b=qvveJGLguqJ/65bAqKE+pgSYwQUtGXq/LyJ43NMOTVZeZowc7LeSq7IjRkBChxQgjdKJ
	 IebgmBqqgB3OR5m6Dn0JAdjwcPxoO9UOIUh2qHarKxV1ZeHx0H6y6z/T9MJKo5VFsNbZX
	 023CESQsQK2CQaCLGqI5pz0TorYeejbDvzS+VS2cO5fMLBQu9Eiw8jAJxE/UF5VelAGq+
	 22+KxpOVhAOCmpkkQnixactzyUMcZWS1AdszPQXRIByPVCrILYxYyazGXbsPvol9fSQ0S
	 oRKioI0Y4zSDRC+6SaC0Xq7qsnsNChgQxWvAWqOM+++uG0bdkrSHxQmBz5P1bplO7HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744973;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=8MOkefek6PXvcjAoYMGco6C20uBAmihNvcZ1KIJgpeg=;
	b=pBKvcAouWNrSN4dr0537Anjd7Z4TkAA4kOogmL5KEapzjlqyOWu30OmK53kDAn7f7/jQ
	 RxbyZpa2W15Ai27DYKIAk6Q7OZnlkNt6w7UYshxRdAbPi3JcaTQipxnxiYtny2I7VSaVF
	 N3LtKlnFNbmUFfJ9+xdIC1sfi8CXUzWE2uXlQ8Mmpban4VV3Zvxr0+BCN3mSK9F38v6Id
	 4PU8orXukdJMlnbaDzctx3sEvBIAXoFd6yUYvrf/d3NJMmiIylXd5AvTAQ7J5QMeJB09U
	 /qvKFWfqKVqvhbNhptojF1ymKlKB2SFYFtr9mxQQHrUTKatVzjz4x9WlWg1z39BY0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=i43A4ISg;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC9D606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC9D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=i43A4ISg
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jsVVW2kd2z8vbY;
	Sun, 20 Dec 2026 06:36:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797744963;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8MOkefek6PXvcjAoYMGco6C20uBAmihNvcZ1KIJgpeg=;
	b=i43A4ISguhROhQAyTsaa53WgWFCI52Gt43ycyN6b1Dxi7QxOFNbuIqmbqLTk+0qqMlFzWi
	tazKK6S2xzR/lMtZVvw0N42TOoFjbeThA4nT3ERdSZZXpEFjTLta4NOlmYLi450Zzhl661
	ol/lilzqP1tkoVIIjRTBb6wpZNYiljtv0RvRBZcc31Gz1NkBZwtKiOqU9kWAs91Yq1aMmu
	KQ2Q0VHNSLxfAXHYhDPmnx94SNcq625iUPAKOM/xgBBCWaaI5Hcbg+ioBWX+Tg2Gy4TCVY
	9NIm2KfBYDZwCJG8VF6y7FuRsuxLszx/wRQM+8yXk6cUKU1KNvEBInfsm86O1A==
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
Subject: [PATCH net v2 1/2] udp_tunnel: bypass dst_cache when outbound XFRM policies match sport
Date: Sun, 20 Dec 2026 06:35:58 +0100
Message-ID: <20261220053559.16002-2-enno@nerdworks.de>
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
X-Rspamd-Queue-Id: 4jsVVW2kd2z8vbY

udp_tunnel_dst_lookup() and udp_tunnel6_dst_lookup() pass the per-flow
outer UDP source port in fl4.fl4_sport / fl6.fl6_sport to route/XFRM
lookup, then cache the returned dst_entry in the port-agnostic per-CPU
dst_cache.

Because dst_cache is not keyed by source port, caching lookup results in
the presence of outbound sport-selective XFRM policies breaks policy
enforcement in multiple ways:

1. Equal-priority bidirectional policies (as configured by OVS
   ovs-monitor-ipsec + Libreswan for Geneve UDP/6081, with 'sport 6081'
   and 'dport 6081' policies): a single colliding packet on a cold
   dst_cache caches the wrong directional xfrm_dst, causing subsequent
   normal packets to be dropped on the receiver with XfrmInStateMismatch
   and UDP_MIB_INERRORS.
2. A sport-selective encrypt policy (e.g. 'udp sport P -> ESP') is
   bypassed in cleartext if a non-matching flow caches a plain route first.
3. A higher-priority sport-selective allow/bypass policy returns plain
   dst_orig (releasing the matched bundle), caching an unencrypted route
   that causes subsequent dport-matched flows to skip ESP.
4. A cached dport-only bundle hides higher-priority sport-selective block
   or alternate-SA policies.

Track the number of active outbound XFRM policies (both SPD and socket
policies) with a non-zero selector sport_mask in
net->xfrm.policy_out_sport_count, and bypass dst_cache lookup and
population in udp_tunnel_dst_lookup() and udp_tunnel6_dst_lookup() while
any such policy is installed. Also skip caching if any xfrm_state in the
returned bundle constrains sel.sport_mask.

Normal deployments without sport-selective outbound XFRM policies stay on
the cached fast path with a single READ_ONCE() check.

Fixes: 34beb2159451 ("geneve: add transport ports in route lookup for geneve")
Signed-off-by: Enno Richter <enno@nerdworks.de>
---
 include/net/netns/xfrm.h   |  1 +
 include/net/xfrm.h         | 22 ++++++++++++++++++++++
 net/ipv4/udp_tunnel_core.c |  6 +++++-
 net/ipv6/ip6_udp_tunnel.c  |  6 +++++-
 net/xfrm/xfrm_policy.c     | 11 +++++++++++
 5 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/include/net/netns/xfrm.h b/include/net/netns/xfrm.h
index b73983a17..d2b2600df 100644
--- a/include/net/netns/xfrm.h
+++ b/include/net/netns/xfrm.h
@@ -54,6 +54,7 @@ struct netns_xfrm {
 	unsigned int		idx_generator;
 	struct xfrm_policy_hash	policy_bydst[XFRM_POLICY_MAX];
 	unsigned int		policy_count[XFRM_POLICY_MAX * 2];
+	unsigned int		policy_out_sport_count;
 	struct work_struct	policy_hash_work;
 	struct xfrm_policy_hthresh policy_hthresh;
 	struct list_head	inexact_bins;
diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea..2cbbc77f1 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1120,6 +1120,28 @@ static inline struct dst_entry *xfrm_dst_child(const struct dst_entry *dst)
 	return NULL;
 }
 
+static inline bool xfrm_has_out_sport_policy(const struct net *net)
+{
+#ifdef CONFIG_XFRM
+	return READ_ONCE(net->xfrm.policy_out_sport_count) > 0;
+#else
+	return false;
+#endif
+}
+
+static inline bool xfrm_dst_has_sport_selector(const struct dst_entry *dst)
+{
+#ifdef CONFIG_XFRM
+	const struct dst_entry *iter;
+
+	for (iter = dst; iter && iter->xfrm; iter = xfrm_dst_child(iter)) {
+		if (iter->xfrm->sel.sport_mask)
+			return true;
+	}
+#endif
+	return false;
+}
+
 #ifdef CONFIG_XFRM
 static inline void xfrm_dst_set_child(struct xfrm_dst *xdst, struct dst_entry *child)
 {
diff --git a/net/ipv4/udp_tunnel_core.c b/net/ipv4/udp_tunnel_core.c
index 29581c94f..56f100226 100644
--- a/net/ipv4/udp_tunnel_core.c
+++ b/net/ipv4/udp_tunnel_core.c
@@ -8,6 +8,7 @@
 #include <net/udp.h>
 #include <net/udp_tunnel.h>
 #include <net/inet_dscp.h>
+#include <net/xfrm.h>
 
 int udp_sock_create4(struct net *net, struct udp_port_cfg *cfg,
 		     struct socket **sockp)
@@ -234,6 +235,8 @@ struct rtable *udp_tunnel_dst_lookup(struct sk_buff *skb,
 	struct flowi4 fl4;
 
 #ifdef CONFIG_DST_CACHE
+	if (dst_cache && xfrm_has_out_sport_policy(net))
+		dst_cache = NULL;
 	if (dst_cache) {
 		rt = dst_cache_get_ip4(dst_cache, saddr);
 		if (rt)
@@ -263,7 +266,8 @@ struct rtable *udp_tunnel_dst_lookup(struct sk_buff *skb,
 		return ERR_PTR(-ELOOP);
 	}
 #ifdef CONFIG_DST_CACHE
-	if (dst_cache)
+	if (dst_cache && !xfrm_has_out_sport_policy(net) &&
+	    !xfrm_dst_has_sport_selector(&rt->dst))
 		dst_cache_set_ip4(dst_cache, &rt->dst, fl4.saddr);
 #endif
 	*saddr = fl4.saddr;
diff --git a/net/ipv6/ip6_udp_tunnel.c b/net/ipv6/ip6_udp_tunnel.c
index 32525a051..d0b551f58 100644
--- a/net/ipv6/ip6_udp_tunnel.c
+++ b/net/ipv6/ip6_udp_tunnel.c
@@ -13,6 +13,7 @@
 #include <net/netns/generic.h>
 #include <net/ip6_tunnel.h>
 #include <net/ip6_checksum.h>
+#include <net/xfrm.h>
 
 int udp_sock_create6(struct net *net, struct udp_port_cfg *cfg,
 		     struct socket **sockp)
@@ -146,6 +147,8 @@ struct dst_entry *udp_tunnel6_dst_lookup(struct sk_buff *skb,
 	struct flowi6 fl6;
 
 #ifdef CONFIG_DST_CACHE
+	if (dst_cache && xfrm_has_out_sport_policy(net))
+		dst_cache = NULL;
 	if (dst_cache) {
 		dst = dst_cache_get_ip6(dst_cache, saddr);
 		if (dst)
@@ -173,7 +176,8 @@ struct dst_entry *udp_tunnel6_dst_lookup(struct sk_buff *skb,
 		return ERR_PTR(-ELOOP);
 	}
 #ifdef CONFIG_DST_CACHE
-	if (dst_cache)
+	if (dst_cache && !xfrm_has_out_sport_policy(net) &&
+	    !xfrm_dst_has_sport_selector(dst))
 		dst_cache_set_ip6(dst_cache, dst, &fl6.saddr);
 #endif
 	*saddr = fl6.saddr;
diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d4d..06d706189 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -2326,6 +2326,11 @@ static void __xfrm_policy_link(struct xfrm_policy *pol, int dir)
 
 	list_add(&pol->walk.all, &net->xfrm.policy_all);
 	WRITE_ONCE(net->xfrm.policy_count[dir], net->xfrm.policy_count[dir] + 1);
+	if ((dir == XFRM_POLICY_OUT ||
+	     dir == XFRM_POLICY_MAX + XFRM_POLICY_OUT) &&
+	    pol->selector.sport_mask)
+		WRITE_ONCE(net->xfrm.policy_out_sport_count,
+			   net->xfrm.policy_out_sport_count + 1);
 	xfrm_pol_hold(pol);
 }
 
@@ -2345,6 +2350,11 @@ static struct xfrm_policy *__xfrm_policy_unlink(struct xfrm_policy *pol,
 
 	list_del_init(&pol->walk.all);
 	WRITE_ONCE(net->xfrm.policy_count[dir], net->xfrm.policy_count[dir] - 1);
+	if ((dir == XFRM_POLICY_OUT ||
+	     dir == XFRM_POLICY_MAX + XFRM_POLICY_OUT) &&
+	    pol->selector.sport_mask)
+		WRITE_ONCE(net->xfrm.policy_out_sport_count,
+			   net->xfrm.policy_out_sport_count - 1);
 
 	return pol;
 }
@@ -4285,6 +4295,7 @@ static int __net_init xfrm_policy_init(struct net *net)
 		htab->dbits6 = 128;
 		htab->sbits6 = 128;
 	}
+	net->xfrm.policy_out_sport_count = 0;
 	net->xfrm.policy_hthresh.lbits4 = 32;
 	net->xfrm.policy_hthresh.rbits4 = 32;
 	net->xfrm.policy_hthresh.lbits6 = 128;
-- 
2.56.1

