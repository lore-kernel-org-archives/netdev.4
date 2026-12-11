Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015596;
	b=eL02pLLjw4fvZzWfUU71pgmUaR8H7Oa073JlOG7cpRg3p4p/9ytmdKnpQ2RClsdvXLVv
	 4G7uLT0p3DIi4vLcVA5Mt6y2LNZ2OymBxvrLv8V9/bG5OJy5hCorzhR6/PLqqgKa/Ibd1
	 YScBXYGl1NgPpV1hB6Is1e35VABML5Clkuz8/Q0wayhMsWiksRPlKHKiz2UTe33ww5Fhy
	 wCAZ6O1fzcPTMhhZmZe67imV/0hE4FQko47I61sRG/YKdfXPxo2vOGZNIDWcMkBpZE4hz
	 Tk0SXTCCGNagUgqRJ10OMKZINQnxoVrb8usl9KpcaMzIT4Lu4FfCmGp+1CQHkdAnSiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qqWxGvPLrKs9eaSnoh/JTBBf3AdJqqYMBOW99LBs66Y=;
	b=wRCy6hkyo25Cer7UNoXvsqR3AgqS7Y1PEcpMkfcxZRfpqBxPf7+rMs0S/9rTxvxHJdyM
	 x18pCcYmDsQ01CZLebuDLNtZ+HiD8/kZo3hivzYmEoFl2dhLYZ5v2zSNCTcqBKsoBLAG0
	 tjMD2WoSerGN5LkMOScqmfQMwP2YqCSAbCXQAkmQjX0vGgy/j7ktqLhuQ3O1NEzz5iqQ9
	 p9PPAN9ZCPOETYB4cz/mkp3DoHh6u+Jf12MFScGwO2oPKzWvErH9fdVctr3HwKmLD7B1S
	 LI+T56VJ0Nx3hjQNYbhB6JB9FS+QekszyxBifxNPHGXkE5G732TBxYnzJg2W1Otnf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSZOwRgE;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22700606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22700606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSZOwRgE
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92110499585so8866146d6.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015595; x=1797620395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qqWxGvPLrKs9eaSnoh/JTBBf3AdJqqYMBOW99LBs66Y=;
        b=HSZOwRgESwsHr9SsJmB77p1DBvVPOE+ycjvBBYKC0F5nU67E1LBJJacvOhY//qS7JO
         P4SbTmgtfW28no7wu8GJGtO+nfCnMeKupBoAs3fSG3KAWa4/ISAIkybAMz60dw9g5idZ
         eIjLCtjwEGVBB1VnPouA9bec+FfNu0x1Rcfvy9harHWjZ1uJY4mAg8ZD5Ez28NwMnE/x
         Jab0g7TWGBFFpBQXFHNjmE3L4BVqD+SdAnjB0jZuvQs1x0AiIJtQZkOC2ubh954p/8ba
         POM3ea86lViznfddjAsuYqPF6o6/KT2LFgs9cNQn5wvNbAsfeuPCvHlqn7efkaUpXxA+
         MAcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015595; x=1797620395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qqWxGvPLrKs9eaSnoh/JTBBf3AdJqqYMBOW99LBs66Y=;
        b=I7CmUEs6rXqKRSBlPNC8D6y53j3LlEDGVHxZvJmfbZAVeyJ5B3VQ3oKNqkWFn+FwHa
         A0bIPcbp5bB95hJzQp092QPnWMmeObTKQaKRhPa8GxUVN0mnZL18u4gYD5E06lgNmYPN
         /q2tBr2J/VkfwGJHiCMhzZ66s5+/BBtKY6+IEo734kf+ITdUiceXaW8gvLjGo0fmXXZb
         1qyg2dvD8HKjtyocVxsWhAKW6xGanYMpG4hgOI2ww8hlQ5dS9iJHYyTFvI647fFvCT4B
         1uE0KAIEGf9q44ztDhtxIbi7Ad8oXj8IMtDoy0Gmfs4YLUFcIK5EAauABznBbgIE/vuP
         yS+A==
X-Forwarded-Encrypted: i=1; AL+hErEsZ8gP7cAZltkVoafXJJwItUuSf6yt68+5vDR9hdnb37AgrZYy5usLR8JibE6001NxRRW1jgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uERBQ3awMgLsvuRFjOdejvvz7gJJV05FAY97AeOHX5jUHo/Lscs
	2ymTgiYkMVLKhedL5QQl/7y1DeACajKgSssntyGp8qOSzrdqSa6fkolh
X-Gm-Gg: AZFdTZd5Ou4I/p2iXnKI2Jlsta3+4ZlIrifb/HdgL0tOvJeeUR332NQFtB+Rr6Y/lw3
	Mc/UI8CXIZUFg4OhSN49sp65xeMXl5CRgdy0ggqyfBxR+e3G49Gz54KmExic8r2J9Fal7+11g8L
	XZ4udp6IxWUIgI7hmWVVc7i5MRk4QeUJo6oWGzYBAf3gJPMdIcjQUZWFLoyIhwSUcJa2uQ4U0rS
	/dFhZgG6RQ3kE11xvX7JGTDLeKZMScj5Ok63l89aJVu2jXrNCc3uoKlY7qO4GbxunmcTSDfUFhq
	f0HmDKgkDxN0WOJIattEL+B5RmkfJFMpBpKAWnd6/ZGm6m00BiXh1ds0OMpubp6Yw01MmStbCgf
	ASFqzgv1fS48EUp3pvBz/zpKVATsb/szMQguzEL+BRzasNcj0JzFZFHKTy+w823WXT/D4CdXh07
	1Z2mS/MmHky5Pc6hHGs9cejyf3Bu2jDgTDSqR4X2K9obr6iYD1i0H/Yrjxk1wrjRBNgmhv1XWRD
	ypZua3P5UZP4QCIaDhGrrtPxBVp7wh7bAg5mh+9YQk89FmbAQ3kivLcRpfvigkaJa94lEKgNkRX
	USWeMdRbx1y1twCqGk4X1z8XYM9+AemtJKd7lm3tRSOX8L3QPHza2zk=
X-Received: by 2002:a05:6214:2408:b0:921:20c5:e3f9 with SMTP id 6a1803df08f44-923e529e878mr52282186d6.15.1797015594896;
        Fri, 11 Dec 2026 10:59:54 -0800 (PST)
Received: from i4-l-hqh5357-03.ad.psu.edu ([130.203.139.71])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3db147esm27582706d6.4.2026.12.11.10.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:59:54 -0800 (PST)
From: Ruibo Lu <dingiso.kernel@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Ruibo Lu <dingiso.kernel@gmail.com>
Subject: [PATCH net-next v2] net: bridge: hand the untagged skb back from br_allowed_ingress()
Date: Fri, 11 Dec 2026 13:59:48 -0500
Message-ID: <20261211185948.931503-1-dingiso.kernel@gmail.com>
X-Mailer: git-send-email 2.43.0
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

__allowed_ingress() calls skb_vlan_untag() for frames that carry an
in-band VLAN tag. skb_vlan_untag() goes through skb_share_check(), which
clones a shared skb and consumes the original. However, the caller keeps
using the original skb, whose reference has already been dropped.

Pass the skb by reference through br_allowed_ingress() and
__allowed_ingress().

Tested on net-next with the reproducer from the report linked below.

Fixes: 12464bb8de02 ("bridge: Fix inabillity to retrieve vlan tags when tx offload is disabled")
Closes: https://lore.kernel.org/all/20261208004820.3727920-1-dingiso.kernel@gmail.com/
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>
Signed-off-by: Ruibo Lu <dingiso.kernel@gmail.com>
---
v2:
- Drop the trace from the commit message
- Use full name in From and Signed-off-by
- Add Nikolay's Acked-by

v1: https://lore.kernel.org/all/20261208205432.4092884-1-dingiso.kernel@gmail.com/

 net/bridge/br_device.c  |  2 +-
 net/bridge/br_input.c   |  2 +-
 net/bridge/br_private.h |  4 ++--
 net/bridge/br_vlan.c    | 10 ++++++----
 4 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
index 0a1ce9e59..07e188333 100644
--- a/net/bridge/br_device.c
+++ b/net/bridge/br_device.c
@@ -65,7 +65,7 @@ netdev_tx_t br_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 	skb_reset_mac_header(skb);
 	skb_pull(skb, ETH_HLEN);
 
-	if (!br_allowed_ingress(br, br_vlan_group_rcu(br), skb, &state,
+	if (!br_allowed_ingress(br, br_vlan_group_rcu(br), &skb, &state,
 				&vlan))
 		goto out;
 	vid = vlan ? vlan->vid : 0;
diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index b5bd9d680..74f8436dd 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -107,7 +107,7 @@ int br_handle_frame_finish(struct net *net, struct sock *sk, struct sk_buff *skb
 
 	brmctx = &p->br->multicast_ctx;
 	pmctx = &p->multicast_ctx;
-	if (!br_allowed_ingress(p->br, nbp_vlan_group_rcu(p), skb, &state,
+	if (!br_allowed_ingress(p->br, nbp_vlan_group_rcu(p), &skb, &state,
 				&vlan))
 		goto out;
 	vid = vlan ? vlan->vid : 0;
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 7b12ba946..f6b8e5799 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1724,7 +1724,7 @@ br_multicast_ctx_options_equal(const struct net_bridge_mcast *brmctx1,
 /* br_vlan.c */
 #ifdef CONFIG_BRIDGE_VLAN_FILTERING
 bool br_allowed_ingress(const struct net_bridge *br,
-			struct net_bridge_vlan_group *vg, struct sk_buff *skb,
+			struct net_bridge_vlan_group *vg, struct sk_buff **pskb,
 			u8 *state, struct net_bridge_vlan **vlan);
 bool br_allowed_egress(struct net_bridge_vlan_group *vg,
 		       const struct sk_buff *skb);
@@ -1849,7 +1849,7 @@ static inline u16 br_vlan_flags(const struct net_bridge_vlan *v, u16 pvid)
 #else
 static inline bool br_allowed_ingress(const struct net_bridge *br,
 				      struct net_bridge_vlan_group *vg,
-				      struct sk_buff *skb,
+				      struct sk_buff **pskb,
 				      u8 *state,
 				      struct net_bridge_vlan **vlan)
 
diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index 43ca46a5b..f88b8c0d4 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -577,10 +577,11 @@ struct sk_buff *br_handle_vlan(struct net_bridge *br,
 /* Called under RCU */
 static bool __allowed_ingress(const struct net_bridge *br,
 			      struct net_bridge_vlan_group *vg,
-			      struct sk_buff *skb, u8 *state,
+			      struct sk_buff **pskb, u8 *state,
 			      struct net_bridge_vlan **vlan)
 {
 	struct pcpu_sw_netstats *stats;
+	struct sk_buff *skb = *pskb;
 	struct net_bridge_vlan *v;
 	bool tagged;
 	u16 vid;
@@ -663,6 +664,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 	}
 
 	*vlan = v;
+	*pskb = skb;
 
 	return true;
 
@@ -672,7 +674,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 }
 
 bool br_allowed_ingress(const struct net_bridge *br,
-			struct net_bridge_vlan_group *vg, struct sk_buff *skb,
+			struct net_bridge_vlan_group *vg, struct sk_buff **pskb,
 			u8 *state, struct net_bridge_vlan **vlan)
 {
 	/* If VLAN filtering is disabled on the bridge, all packets are
@@ -680,11 +682,11 @@ bool br_allowed_ingress(const struct net_bridge *br,
 	 */
 	*vlan = NULL;
 	if (!br_opt_get(br, BROPT_VLAN_ENABLED)) {
-		BR_INPUT_SKB_CB(skb)->vlan_filtered = false;
+		BR_INPUT_SKB_CB(*pskb)->vlan_filtered = false;
 		return true;
 	}
 
-	return __allowed_ingress(br, vg, skb, state, vlan);
+	return __allowed_ingress(br, vg, pskb, state, vlan);
 }
 
 /* Called under RCU. */
-- 
2.43.0

