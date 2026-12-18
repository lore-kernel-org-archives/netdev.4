Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606356;
	b=qZKPVrePrHcRoAebSZ4vMXPigIn9w2HOj3V4thQNFeLJhmnquQdxUhzWoeKA62+p8t8p
	 5sWGbXzIltjh2eS2p+pO2quKdvjZFF7eQ5nmmcmhZqvmkfQb1qjxuyhoYz3cEriA+tnBT
	 l8yRDvRuN+uteXKvIi+xG+SWRQe1dlDWpNAnCnWMob8YNXMyZf3ns1ydrBoRpUk5VCxuq
	 fUNEcMOKNibFaY71MYq3GMJfOH7cdiRS64ydr60ZFWnILRNE03zrG1/0gJE4hgn2tueCI
	 /mHDILMMqYDnzkyRiOeuXsaDQj0HwsDFtM3+hrP06F7luDsoS8xAOZxJrhnuUnMAUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606356;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uyHXETNqBAD++QhnVp87v6F+oZKCTI1RpLvcmmp/3kU=;
	b=SYoM/7kkaKb0xVLn+Ek5MnBTv1lwcfZoRUA9UIrwl9QdzB7/cIA4yDg5mqADySvOWAQf
	 ieX0xijOfX4Euq7oQ6HXC2RpSuZ+B50Ly8aKPwNpq1p9NVgcR43Rp4O80nt+/710lWX3/
	 etttie7AB6oq+pC/2Ib7Wh5zzVHnbwDGUCXKpotuKq/y/MZqNLsF3BibI7h5q3ty1JLxM
	 hQrWEp1KCK4zjdbia5U7rCuv15+HoNunemBUtBq45YqtcwwckVqwXlqxH3kSijECSuXT3
	 OVSEEMbZcz6dKLQZzYOKqZZHn1dia4e6xbNCuTn5dVGUKqT/wR/SO7MS4bWKHCYTZcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ISNm5jYa;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F6A606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F6A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ISNm5jYa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uy
	HXETNqBAD++QhnVp87v6F+oZKCTI1RpLvcmmp/3kU=; b=ISNm5jYaoRCKBeipxU
	NOMX4u3tttyfAkTlfItKpRLKYUzC6/ZgvrpH4ls8pII960DU2ixErODVVQ6v50yR
	T/rUB12EqIwFOf1Lob9GixpTlUE1UyslWouGaNyLDAxozYah3L9Z4bRM8+9etq0V
	xPbgZkd6VGmkHR/m3evaYItmw=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXn9+XSyVrIAJuPA--.20206S2;
	Fri, 18 Dec 2026 23:04:56 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: "David S. Miller" <davem@davemloft.net>
Cc: Forest Huang <foresthhys@163.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Tim Bird <tim.bird@sony.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH] ila: copy skbs before input locator translation
Date: Fri, 18 Dec 2026 23:04:55 +0800
Message-ID: <20261218150455.250657-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wDXn9+XSyVrIAJuPA--.20206S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xr4ftFy7CFWUtFyktF1kZrb_yoWfGFW3p3
	W5Wwn5GFZ2gr4jgrykJr4xZF1akw1kKay5GrW3KwnakrZ8tw4Fqa40gFyavayrtFs5Cay3
	ArWjyr4rCr47Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UbmiiUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8hkdJGslS5n0FgAA3s

ila: copy skbs before input locator translation

ILA input translation changes the IPv6 destination locator and may
also adjust transport checksum or identifier fields.  A receive
skb may already have a queued AF_PACKET clone sharing those bytes,
so translation can change the captured on-wire destination.

Make the data writable before input translation and propagate a
copy failure.  Keep the packet tap, route-input, and netfilter
front ends on the same private-copy contract.

Fixes: 65d7ab8de582 ("net: Identifier Locator Addressing module")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
- Kernel: Linux 7.4.0-rc7, x86-64, built out of tree.
- Compiler: GCC 14.2.0.

Testing (ILA_HOOK_ROUTE_INPUT with AF_PACKET capture, ILA_CSUM_NO_ACTION):
- Sent a 62-byte IPv6 frame whose destination was fd00:1024:0:1::1.
- Unpatched: the queued AF_PACKET capture changed that destination to
  the translated 2001:db8:0:2::1, proving that ILA input translation
  wrote through to the shared capture buffer.
- Patched: the same capture retained the original on-wire destination
  fd00:1024:0:1::1.

Reproducer and logs:
https://gist.github.com/ForestHYS/0976900e9d80eb65e8f24ddf6e0d37c8

The patch was prepared with assistance from DeepSeek.

diff --git a/net/ipv6/ila/ila.h b/net/ipv6/ila/ila.h
index 85b929178..e0b722688 100644
--- a/net/ipv6/ila/ila.h
+++ b/net/ipv6/ila/ila.h
@@ -90,8 +90,8 @@ static inline bool ila_csum_neutral_set(struct ila_identifier ident)
 	return !!(ident.csum_neutral);
 }
 
-void ila_update_ipv6_locator(struct sk_buff *skb, struct ila_params *p,
-			     bool set_csum_neutral);
+int ila_update_ipv6_locator(struct sk_buff *skb, struct ila_params *p,
+			    bool sir2ila);
 
 void ila_init_saved_csum(struct ila_params *p);
 
diff --git a/net/ipv6/ila/ila_common.c b/net/ipv6/ila/ila_common.c
index b78179bfc..4668c191e 100644
--- a/net/ipv6/ila/ila_common.c
+++ b/net/ipv6/ila/ila_common.c
@@ -72,19 +72,27 @@ static void ila_csum_do_neutral_nofmt(struct ila_addr *iaddr,
 	*adjust = ~csum_fold(csum_add(diff, csum_unfold(*adjust)));
 }
 
-static void ila_csum_adjust_transport(struct sk_buff *skb,
-				      struct ila_params *p)
+static int ila_csum_adjust_transport(struct sk_buff *skb,
+				     struct ila_params *p)
 {
 	size_t nhoff = sizeof(struct ipv6hdr);
 	struct ipv6hdr *ip6h = ipv6_hdr(skb);
+	unsigned int len;
 	__wsum diff;
+	int err;
 
 	switch (ip6h->nexthdr) {
 	case NEXTHDR_TCP:
-		if (likely(pskb_may_pull(skb, nhoff + sizeof(struct tcphdr)))) {
-			struct tcphdr *th = (struct tcphdr *)
-					(skb_network_header(skb) + nhoff);
+		len = skb_network_offset(skb) + nhoff + sizeof(struct tcphdr);
+		if (likely(pskb_may_pull(skb, len))) {
+			struct tcphdr *th;
 
+			err = skb_ensure_writable(skb, len);
+			if (unlikely(err))
+				return err;
+
+			th = (struct tcphdr *)
+				(skb_network_header(skb) + nhoff);
 			ip6h = ipv6_hdr(skb);
 			diff = get_csum_diff(ip6h, p);
 			inet_proto_csum_replace_by_diff(&th->check, skb,
@@ -92,11 +100,18 @@ static void ila_csum_adjust_transport(struct sk_buff *skb,
 		}
 		break;
 	case NEXTHDR_UDP:
-		if (likely(pskb_may_pull(skb, nhoff + sizeof(struct udphdr)))) {
+		len = skb_network_offset(skb) + nhoff + sizeof(struct udphdr);
+		if (likely(pskb_may_pull(skb, len))) {
 			struct udphdr *uh = (struct udphdr *)
 					(skb_network_header(skb) + nhoff);
 
 			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+				err = skb_ensure_writable(skb, len);
+				if (unlikely(err))
+					return err;
+
+				uh = (struct udphdr *)
+					(skb_network_header(skb) + nhoff);
 				ip6h = ipv6_hdr(skb);
 				diff = get_csum_diff(ip6h, p);
 				inet_proto_csum_replace_by_diff(&uh->check, skb,
@@ -107,11 +122,16 @@ static void ila_csum_adjust_transport(struct sk_buff *skb,
 		}
 		break;
 	case NEXTHDR_ICMP:
-		if (likely(pskb_may_pull(skb,
-					 nhoff + sizeof(struct icmp6hdr)))) {
-			struct icmp6hdr *ih = (struct icmp6hdr *)
-					(skb_network_header(skb) + nhoff);
+		len = skb_network_offset(skb) + nhoff + sizeof(struct icmp6hdr);
+		if (likely(pskb_may_pull(skb, len))) {
+			struct icmp6hdr *ih;
+
+			err = skb_ensure_writable(skb, len);
+			if (unlikely(err))
+				return err;
 
+			ih = (struct icmp6hdr *)
+				(skb_network_header(skb) + nhoff);
 			ip6h = ipv6_hdr(skb);
 			diff = get_csum_diff(ip6h, p);
 			inet_proto_csum_replace_by_diff(&ih->icmp6_cksum, skb,
@@ -119,23 +139,38 @@ static void ila_csum_adjust_transport(struct sk_buff *skb,
 		}
 		break;
 	}
+
+	return 0;
 }
 
-void ila_update_ipv6_locator(struct sk_buff *skb, struct ila_params *p,
-			     bool sir2ila)
+int ila_update_ipv6_locator(struct sk_buff *skb, struct ila_params *p,
+			    bool sir2ila)
 {
-	struct ipv6hdr *ip6h = ipv6_hdr(skb);
-	struct ila_addr *iaddr = ila_a2i(&ip6h->daddr);
+	struct ipv6hdr *ip6h;
+	struct ila_addr *iaddr;
+	int offset = skb_network_offset(skb);
+	int err;
+
+	if (unlikely(offset < 0))
+		return -EINVAL;
+
+	err = skb_ensure_writable(skb,
+				  (unsigned int)offset + sizeof(struct ipv6hdr));
+	if (unlikely(err))
+		return err;
+
+	ip6h = ipv6_hdr(skb);
+	iaddr = ila_a2i(&ip6h->daddr);
 
 	switch (p->csum_mode) {
 	case ILA_CSUM_ADJUST_TRANSPORT:
-		ila_csum_adjust_transport(skb, p);
+		err = ila_csum_adjust_transport(skb, p);
+		if (unlikely(err))
+			return err;
 		/*
-		 * ila_csum_adjust_transport() calls pskb_may_pull(), which can
-		 * reallocate the skb head and leave ip6h (and the iaddr derived
-		 * from it) dangling; reload both before the write below.  The
-		 * other csum modes do not pull, so their cached pointers stay
-		 * valid.
+		 * ila_csum_adjust_transport() can reallocate the skb head and
+		 * leave ip6h (and the iaddr derived from it) dangling; reload
+		 * both before the write below.
 		 */
 		ip6h = ipv6_hdr(skb);
 		iaddr = ila_a2i(&ip6h->daddr);
@@ -165,4 +200,6 @@ void ila_update_ipv6_locator(struct sk_buff *skb, struct ila_params *p,
 
 	/* Now change destination address */
 	iaddr->loc = p->locator;
+
+	return 0;
 }
diff --git a/net/ipv6/ila/ila_lwt.c b/net/ipv6/ila/ila_lwt.c
index 7bb9edc5c..9aacfa9d3 100644
--- a/net/ipv6/ila/ila_lwt.c
+++ b/net/ipv6/ila/ila_lwt.c
@@ -46,10 +46,13 @@ static int ila_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 	if (skb->protocol != htons(ETH_P_IPV6))
 		goto drop;
 
-	if (ilwt->lwt_output)
-		ila_update_ipv6_locator(skb,
-					ila_params_lwtunnel(orig_dst->lwtstate),
-					true);
+	if (ilwt->lwt_output) {
+		err = ila_update_ipv6_locator(skb,
+					      ila_params_lwtunnel(orig_dst->lwtstate),
+					      true);
+		if (unlikely(err))
+			goto drop;
+	}
 
 	if (rt->rt6i_flags & (RTF_GATEWAY | RTF_CACHE)) {
 		/* Already have a next hop address in route, no need for
@@ -109,20 +112,24 @@ static int ila_input(struct sk_buff *skb)
 {
 	struct dst_entry *dst = skb_dst(skb);
 	struct ila_lwt *ilwt = ila_lwt_lwtunnel(dst->lwtstate);
+	int err = -EINVAL;
 
 	if (skb->protocol != htons(ETH_P_IPV6))
 		goto drop;
 
-	if (!ilwt->lwt_output)
-		ila_update_ipv6_locator(skb,
-					ila_params_lwtunnel(dst->lwtstate),
-					false);
+	if (!ilwt->lwt_output) {
+		err = ila_update_ipv6_locator(skb,
+					      ila_params_lwtunnel(dst->lwtstate),
+					      false);
+		if (unlikely(err))
+			goto drop;
+	}
 
 	return dst->lwtstate->orig_input(skb);
 
 drop:
 	kfree_skb(skb);
-	return -EINVAL;
+	return err;
 }
 
 static const struct nla_policy ila_nl_policy[ILA_ATTR_MAX + 1] = {
diff --git a/net/ipv6/ila/ila_xlat.c b/net/ipv6/ila/ila_xlat.c
index 8991805fc..0cd6d45db 100644
--- a/net/ipv6/ila/ila_xlat.c
+++ b/net/ipv6/ila/ila_xlat.c
@@ -182,7 +182,14 @@ ila_nf_input(void *priv,
 	     struct sk_buff *skb,
 	     const struct nf_hook_state *state)
 {
-	ila_xlat_addr(skb, false);
+	int err;
+
+	err = ila_xlat_addr(skb, false);
+	if (err == -ENOMEM)
+		return NF_DROP_REASON(skb, SKB_DROP_REASON_NOMEM, ENOMEM);
+	if (unlikely(err))
+		return NF_DROP_REASON(skb, SKB_DROP_REASON_NOT_SPECIFIED,
+				      EINVAL);
 	return NF_ACCEPT;
 }
 
@@ -645,6 +652,7 @@ static int ila_xlat_addr(struct sk_buff *skb, bool sir2ila)
 	struct net *net = dev_net(skb->dev);
 	struct ila_net *ilan = net_generic(net, ila_net_id);
 	struct ila_addr *iaddr = ila_a2i(&ip6h->daddr);
+	int err = 0;
 
 	/* Assumes skb contains a valid IPv6 header that is pulled */
 
@@ -657,9 +665,9 @@ static int ila_xlat_addr(struct sk_buff *skb, bool sir2ila)
 
 	ila = ila_lookup_wildcards(iaddr, skb->dev->ifindex, ilan);
 	if (ila)
-		ila_update_ipv6_locator(skb, &ila->xp.ip, sir2ila);
+		err = ila_update_ipv6_locator(skb, &ila->xp.ip, sir2ila);
 
 	rcu_read_unlock();
 
-	return 0;
+	return err;
 }

