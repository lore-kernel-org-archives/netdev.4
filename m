Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884726;
	b=vsiu46TNZ19OAtSNxHX2eTW+0kY/5cNQLAjKCnf9VUmAVIW+brtayenigT8FC6eC4P0a
	 PtAoaSeZldjkQD1LKNoeRnqy8EVbMMhW1xhct8y8ulEjPw0WU/0Aqr2+kMzCmi3aav219
	 wxFhfwVpm4AdIhkKHvPcPPDk5rwptGBZ0w+iRxi8/jtnv1femFOWyn0gFWo3sAgOx2FiV
	 5Beuy9lQDwpxPiSfhedZJvDuXTZsXnAJwF7mitjIgE1/DHhQW8upYDXch41JoaBNSCrXq
	 dHPscpWnj3otvyzJ+wZrQUzLUp44+8mz4xpRapTW8fKjpaVNzmHGUs8pz1fXYFRPVwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kyDFnq0CPRRfly838IKxORSianTXXRQU+qT3OdoTSLU=;
	b=EUO7jFAs/0RWXxvH8nedeKYWnYGrDAuUvC9gSiPgADFcknOr9EUqPaJ9RnoqHpii1szm
	 yABW4/s7SUDgkSxPUgCreGx76a2a5TnzQAdfKQLaITYq+SR+Y9NyrwCl7xRP0ZiQApd1y
	 M5SdrtzeuN7j5XCchUOsjdnUorab+Kl2QRFwzr4Jr3nOsjdGJUtBszfl3XP2zKxwpOUfz
	 EdHbKtHwPnKiEg/6p8agP65FCQXzkis4MiiPUM+cw1G+j+mM+Hzl457HuEhBOUakvafJT
	 i7WkwP9rg9R/q39nFMIQnNmbbHJg0LWKNSUDglo24XlBYJEbjo//I/386fzhtRX8Rfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MV9n+Mmm;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09133606A32E
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09133606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MV9n+Mmm
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50933bdf4bso1703912966b.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884724; x=1796489524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyDFnq0CPRRfly838IKxORSianTXXRQU+qT3OdoTSLU=;
        b=MV9n+MmmCXitFrfZXz/C1+4tKne2YusZW4CtjPNRsh8JXYC+cyzzBnNjIImoAUUyi2
         m2GP7qREGd8MgwiIN9hDJ0aYz/4tEqXR7W7uqwTBv5ScouAZW5ZX0kBaMkXtb6UoYf8m
         GVnFJwoEJD7RTNIKB2cb2uheFY2jjbHsOyA4gM/i0u8jE0PxWoMN7XpkZLDP8HGZn7tb
         Ltm5QzfmaJn2DDD3Hgty7Em4lzkwXEFzUiuC/0v1J4t/aE4l/FvyOrEfLkRNRcEn5Op6
         FVwQWW7ul6w2Fy6I1EWA959dFGqfnz0j80UaTLZjy3FE5RcZk23/4ZY5VI+BeHp9kDi5
         MsSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884724; x=1796489524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyDFnq0CPRRfly838IKxORSianTXXRQU+qT3OdoTSLU=;
        b=0C23IfHFe2c/B0849p+zpjQW4d5OSRF9D+hA5z2JhmEL59jBbjIydVZGc2HvhTEpHC
         O+YI/XkFlm6h0pwp5s/PQLh8I1TMd4Fn7L4UdXCL9Uy+e9z7bwckgoy7/YcvzsDdOy4D
         lUHeY6yXdR/sTzbxCN2A3gYe8sOJSAaRJxCRhd/AcPetTTh7PoQsIe6R0bDjqTXj6DD9
         2FlQ/+TRBDv3/szgJFhMjoAJv1pyfTCv35bfanyQ+rxN6/mR3eR9d0wUcq7sd2ti+Kik
         T+d4/rVf033Taq+UXpSCmvhibA1/Xli96FEN9Daz3SpmAUMfKub0C7tz5lUoxENs6WPa
         sysg==
X-Forwarded-Encrypted: i=1; AL+hErGWBQDli+GOWmyiXsPcdPowFl8eWGY7dxUQKo9NJZB4fyym6RsuCqQGaeQr7D4SqHAOK41nG/4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qkyDxgwbX8h45oKt78DQC/eTU8JS01a+gLWIbhIOsCc4Meqs/
	kQ09mPNc0Xs5QxhxYn3znrZ5goS9vqCbJTNvqUQKNG4XRJYGPEQH7XAeJcrqwaBCug==
X-Gm-Gg: AZFdTZeWmAvwpb4oQDqeYUbZqggWiqWuTce9v9WpNCzpbwhTRCkT5MP3xGAhYy0PUtC
	2yV1gnNI1/nnVnj3MlJFX+4zU6X9X022W1XCk+NZByyyofLK4I+qpptcNqoVqFugq/znKl6pwu3
	GOwCWUP1PSEHORHP7KzGnHluUKpvbufWMs1Ign6bJ1bPdD6el0Rrc8mGbQ3CbPTvlG0703fgosL
	+684pfSDcBZFFganKV58Byh/S7y0RnI/CDqchWuBxD8BspIcdqmLFKzgZLQOQv4t80Ej6Cw6LpG
	rM5gsqtgRExir9sd5ZufgA8n3dzu6QwQ7foNarTjA5h6uJeDFLZAHJWZFz0In6CqY+qZdN/vpNJ
	BT+gRyycvv9NJZRMxK1vvVAM6xoPN04zBa2UcKwWjx6F0duJ62+BPpDbBxVERscFld4EdZP2QY2
	8Ne0kpm2oJyZTf9f8ZKRyid7fUhNkEC5MGUpSvY63xexJs5XChSYH3bwcsecNOYdqPiotx2ZeoP
	i88t0MM5be7hvmGWRHiH7lHcb7Kemd65G1Z2FRN7n9E4WvcmR4NQCQlxyuC/LmrLEvyWh7g7nQ3
	o4vByzYS4p84A7Qxc9N6Cj/cFwdFsHPG773GSG64veB9cR8ZseFtOqKHcXjbHFrSdTjvitJE8/0
	/6/lDyIq/tpNZNAqug44H0zafVgJkQ+GvWKpvCrsTHhzVYZaDs7uBkLuTxPo/fnujZTeX+lajIY
	N+hwJ/m3pgagYoD2DqWHqdmxbCbUKwU6C9jGJzt21i7zPQ92e4vhscuZh5aVJVjiH89ocbDLt7D
	yNXobGQ+qLeljClAcqmKbp464+P2vaFlaTp27wAl95YHzDepqnWXtbv2lnvgxpqYgdWEgDTX+/Y
	aCrmD3ZZNUG+AK4ei7NQe0HZEshxUQJuRiA=
X-Received: by 2002:a17:907:3dac:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c519b3f096bmr1145916466b.18.1795884723862;
        Sat, 28 Nov 2026 08:52:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954627766b.36.2026.11.28.08.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:52:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/6] net: dsa: free struct dsa_bridge after an RCU grace period
Date: Sat, 28 Nov 2026 17:52:00 +0100
Message-ID: <20261128165206.3248835-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128165206.3248835-1-julius@bairaktaris.de>
References: <20261128165206.3248835-1-julius@bairaktaris.de>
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

A tagger that offloads TX forwarding reads dp->bridge from its xmit
function, in an RCU read-side critical section with BH disabled, to find
the bridge number of a frame that the bridge marked with
offload_fwd_mark; the receive path reads it as well
(dsa_tag_8021q_find_port_by_vbid()). dsa_port_bridge_destroy() clears
dp->bridge under rtnl_lock and frees the structure with kfree() once the
last port has left. A frame that was marked before the leave can still
be on its way through the tagger at that point, and the tagger then
dereferences freed memory. dsa_port_bridge_dev_get() and
dsa_port_bridge_num_get() read the pointer twice, so a concurrent leave
also turns their NULL test into a NULL dereference.

Free the structure with kfree_rcu(), publish dp->bridge with
smp_store_release() and clear it with WRITE_ONCE(), and read it with
READ_ONCE() in the datapath: in both helpers, once each, and in
dsa_find_designated_bridge_port_by_vid(), dsa_default_offload_fwd_mark()
and dsa_tag_8021q_find_port_by_vbid(), which uses the bridge it read for
the number as well.

Found by an LLM review (Claude).

Fixes: d3eed0e57d5d ("net: dsa: keep the bridge_dev and bridge_num as part of the same structure")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/dsa.h   | 14 ++++++++++++--
 net/dsa/port.c      | 11 +++++++----
 net/dsa/tag.h       |  4 ++--
 net/dsa/tag_8021q.c |  6 ++++--
 4 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/include/net/dsa.h b/include/net/dsa.h
index 5d12191b6f6..1076439e838 100644
--- a/include/net/dsa.h
+++ b/include/net/dsa.h
@@ -242,6 +242,7 @@ struct dsa_bridge {
 	unsigned int num;
 	bool tx_fwd_offload;
 	refcount_t refcount;
+	struct rcu_head rcu;
 };
 
 struct dsa_port {
@@ -302,6 +303,11 @@ struct dsa_port {
 	struct device_node	*dn;
 	unsigned int		ageing_time;
 
+	/* Written under rtnl_lock. The datapath reads it once, with
+	 * READ_ONCE(), in an RCU read-side critical section: the port can
+	 * leave its bridge while a frame is on its way through the tagger,
+	 * and the structure is freed only after a grace period.
+	 */
 	struct dsa_bridge	*bridge;
 	struct devlink_port	devlink_port;
 	struct phylink		*pl;
@@ -772,12 +778,16 @@ struct net_device *dsa_port_to_bridge_port(const struct dsa_port *dp)
 static inline struct net_device *
 dsa_port_bridge_dev_get(const struct dsa_port *dp)
 {
-	return dp->bridge ? dp->bridge->dev : NULL;
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
+
+	return bridge ? bridge->dev : NULL;
 }
 
 static inline unsigned int dsa_port_bridge_num_get(struct dsa_port *dp)
 {
-	return dp->bridge ? dp->bridge->num : 0;
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
+
+	return bridge ? bridge->num : 0;
 }
 
 static inline bool dsa_port_bridge_same(const struct dsa_port *a,
diff --git a/net/dsa/port.c b/net/dsa/port.c
index 1f5536c0dff..997e68cd215 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -427,7 +427,8 @@ static int dsa_port_bridge_create(struct dsa_port *dp,
 	bridge = dsa_tree_bridge_find(ds->dst, br);
 	if (bridge) {
 		refcount_inc(&bridge->refcount);
-		dp->bridge = bridge;
+		/* Pairs with the READ_ONCE() of the datapath */
+		smp_store_release(&dp->bridge, bridge);
 		return 0;
 	}
 
@@ -447,7 +448,8 @@ static int dsa_port_bridge_create(struct dsa_port *dp,
 		return -EOPNOTSUPP;
 	}
 
-	dp->bridge = bridge;
+	/* Pairs with the READ_ONCE() of the datapath */
+	smp_store_release(&dp->bridge, bridge);
 
 	return 0;
 }
@@ -457,7 +459,7 @@ static void dsa_port_bridge_destroy(struct dsa_port *dp,
 {
 	struct dsa_bridge *bridge = dp->bridge;
 
-	dp->bridge = NULL;
+	WRITE_ONCE(dp->bridge, NULL);
 
 	if (!refcount_dec_and_test(&bridge->refcount))
 		return;
@@ -465,7 +467,8 @@ static void dsa_port_bridge_destroy(struct dsa_port *dp,
 	if (bridge->num)
 		dsa_bridge_num_put(br, bridge->num);
 
-	kfree(bridge);
+	/* The datapath may still hold the pointer it read from dp->bridge */
+	kfree_rcu(bridge, rcu);
 }
 
 static bool dsa_port_supports_mst(struct dsa_port *dp)
diff --git a/net/dsa/tag.h b/net/dsa/tag.h
index cf52283fe9d..0e1be1da453 100644
--- a/net/dsa/tag.h
+++ b/net/dsa/tag.h
@@ -201,7 +201,7 @@ dsa_find_designated_bridge_port_by_vid(struct net_device *conduit, u16 vid)
 		if (dp->type != DSA_PORT_TYPE_USER)
 			continue;
 
-		if (!dp->bridge)
+		if (!READ_ONCE(dp->bridge))
 			continue;
 
 		if (dp->stp_state != BR_STATE_LEARNING &&
@@ -238,7 +238,7 @@ static inline void dsa_default_offload_fwd_mark(struct sk_buff *skb)
 {
 	struct dsa_port *dp = dsa_user_to_port(skb->dev);
 
-	skb->offload_fwd_mark = !!(dp->bridge);
+	skb->offload_fwd_mark = !!READ_ONCE(dp->bridge);
 }
 
 /* Helper for removing DSA header tags from packets in the RX path.
diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e6024..ac9ba1ee04f 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -482,7 +482,9 @@ dsa_tag_8021q_find_port_by_vbid(struct net_device *conduit, int vbid)
 		return NULL;
 
 	dsa_tree_for_each_user_port(dp, dst) {
-		if (!dp->bridge)
+		const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
+
+		if (!bridge)
 			continue;
 
 		if (dp->stp_state != BR_STATE_LEARNING &&
@@ -492,7 +494,7 @@ dsa_tag_8021q_find_port_by_vbid(struct net_device *conduit, int vbid)
 		if (dp->cpu_dp != cpu_dp)
 			continue;
 
-		if (dsa_port_bridge_num_get(dp) == vbid)
+		if (bridge->num == vbid)
 			return dp->user;
 	}
 
-- 
2.53.0

