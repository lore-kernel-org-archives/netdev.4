Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763281;
	b=WY0LZYsC/lj8d5fPalRWwKouIrn2+XmJDGgDXPlVh3eptbFr62lPUyjk5hr9F6qykDAH
	 apvbnsl1y3r3X4se8o5luHwC/DB9LeHvSec7fpq/RSnEWmeBBvtQlKYKP7BmELqmawITL
	 oV7lr/3VtIjcljF3PQZBOa0DUiBg3BpHRcRlA5TUWt/vxmSUdJruBEEI0FuI9cDRV0bkG
	 lnOvm+P1oMX2ngJulisxAxTDEeNxJ7GtqTW2vq85rZgxufDS61+wWaDlKhvO2UwQbkExy
	 20SaZLk/K0SQHyEeX8KJ9SFq6MChLjFaPrhZAXZAQKuavStLatwkPT779KfYSWSQQmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VXzg2dNm2WJDn1qKFcaBop2s+KZ0rvIbQ5fBQj/1Pac=;
	b=QwfHs2FLTXB8DHbt7xCzLxHHnX8EYuLynsCR0ZR2MeSpjEoWxiSwAVW8VvD/hpPfhyRw
	 ZhL3lujvIR7C1/CsCvp9zRCJRUhylR6JqE6Qo5VVtDu6Dd1JpfFu5y6M3XdkpD4nF3aOm
	 +uBOEs6qDcj5bJ/tbt4oPKm/KIhSAKhbVhlpuYAmIejxgOgec9UITuO8ubf4ZU/XPSolC
	 sTYlKOSQsBQv27uvjbNl07auXKwAoJQJgGDSk2EqkLwB6bmxkD3VBBhTmS1VP3R/30opi
	 Yb69AKBsdOfqBdsSK7kFZehYUENakEWgiv+qKKU3/bYDh6I8V5dcFEKd0sx4yrs7Rog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6vQyoWw;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2025606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 20:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2025606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6vQyoWw
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55d03bfd477so1816181cf.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 12:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763279; x=1797368079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXzg2dNm2WJDn1qKFcaBop2s+KZ0rvIbQ5fBQj/1Pac=;
        b=g6vQyoWw8Y9QQQi4DbvONRKMa4kj4twmfnjRUCoybiMNKOZf0kZO2f2I7nKKsCZ4uW
         3LJ2QPCYIDLJojdsBgdUX+dAEqn2jbowjUgTS3EKypfrhXg38JpLhW0Vawv2jWz27STC
         6e2scGLKCh8cdLwoixDKkOe16Q0cNDbFZ5Mxg3wqfB7LUhfnicS4mjBVsuKGzWkyMyWa
         U+BR4IMjrpkWIkFqV8lfcmpMb3h8Jr/k/9MrUfmS5OYu6LyYn2D10r6nIN4Q+d0+pszn
         WjL2IkLIDlCGEvh4u8j8abBTf7WwbO3cOjGX2M4OCPfYvWP6LIJAG6RZbOAVljJsmnK+
         kKTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763280; x=1797368080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VXzg2dNm2WJDn1qKFcaBop2s+KZ0rvIbQ5fBQj/1Pac=;
        b=MngcZ+IIQQ4iRF1T6w3qMdc2WBdeCWu0s3svrKtAd02sIe89e3zHgglQ7HDEJCitje
         M2Il8j8PdSlVGlYctch6uIV1bHH92iwW54nURJl+VuNJuzhuUpjhAiq/3n0bMsoPYYL6
         TP6NRO63BZ+cS/C1CzNFlvtQl758IrZtVSSMnExdf4+1b949hq8TktY7smNQhPwmB0RE
         bo/vqcQ108YKo/Si6NfKLKSZ50Etres6VDWB9PhPjKWHIUS92X5gwTBmz++gRvAMmzIy
         TPm/LxgQ5s1Frz45s2aIxFrdWTe+vlLnQgD0LKlns3p3/ALDFTDQeJhD1+QxtKR8Af7B
         oA2A==
X-Forwarded-Encrypted: i=1; AL+hErGWbn/6Tgb1CmUfyDDacKFddSlu33OhsDUgiq1fxIlS+b6HEewc67SwfhBOISs6TNndLvgq5G8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aml7U83Zlf7LPOpfTeulHOP2i2Ytf/uXIjkqV5jFmhiGUNc2c
	nevwxLSCHGDGCfOCOazaNXOpiaFNjjpqrgPZytgL89mpIup82bsxOBVp
X-Gm-Gg: AZFdTZeKbU86mfDdEQ60SuWHMZ3e1JqDamxpXQ82bHjWBeoPbCC1g/uJJzFD4sNBQyE
	xTWb378YMNlXkDKyrxeK/WSVOrTko4+onSCNbKPjjDVP7PNGn0ktSHUov8BAalNrOgsPU4clehX
	7Pgm5G51iobLjpqttTtoURkUhDedkHq3UOcSYTI89RRyVhQiSW8sMsaZ82f3tT8iKvjtPiQNdcS
	8raeoNN9UFf694tm7rKC7mdmH+FkAHtRkAPOrisP4zxQYfxreEAQEEA19IvgFNpWzIgcbcC1fsR
	U2peeBllXBAovORIXy7GrhRRGifRZ6IVyWqr62Dt9pTeINV5O48kyygZ0vIZIJqK9tqgO2PHQW1
	fZBFvYLAr0YU2CcarAFM3l4/1K48TqlZIUipr0N9GVR3XtnzK0dU4ADKWc7AMJex0TsKAhRr2Rz
	Egr2vIUZP2FcTl4latyA/1qd7AD2uHw8pk3Uit2cGpoXqDW+0VLrZI7cg8kRokfE/bSWj+ofmjp
	L3USDmfqozf3VF0PUD2ZfImGOBb0W9G4YC7LBZ4L44zX3CVkcNXk5/1mXwL7af4R2gWn2/HLjSr
	Dw4fBMX3P6NNj7F/KQOicYzMjmbOM4vImcq1W0N3JOwJAc+C3+7Kz84=
X-Received: by 2002:ac8:5d04:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-55e7da7cc9amr3778101cf.71.1796763279503;
        Tue, 08 Dec 2026 12:54:39 -0800 (PST)
Received: from i4-l-hqh5357-03.ad.psu.edu ([130.203.139.71])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c315f6ebsm3493086d6.27.2026.12.08.12.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:54:38 -0800 (PST)
From: Dingisoul <dingiso.kernel@gmail.com>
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
	Dingisoul <dingiso.kernel@gmail.com>
Subject: [PATCH net-next] net: bridge: hand the untagged skb back from br_allowed_ingress()
Date: Tue,  8 Dec 2026 15:54:32 -0500
Message-ID: <20261208205432.4092884-1-dingiso.kernel@gmail.com>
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

  BUG: KASAN: slab-use-after-free in sk_skb_reason_drop
  Write of size 4 at addr ffff888023b21edc by task kpktgend_0/8176
  Call Trace:
   sk_skb_reason_drop
   pktgen_thread_worker
   kthread
  Freed by task 8176:
   kmem_cache_free
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   br_dev_queue_push_xmit
   br_forward_finish
   __br_forward
   br_flood
   br_dev_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   pktgen_thread_worker

Pass the skb by reference through br_allowed_ingress() and
__allowed_ingress().

Tested on net-next with the reproducer from the report linked below.

Fixes: 12464bb8de02 ("bridge: Fix inabillity to retrieve vlan tags when tx offload is disabled")
Link: https://lore.kernel.org/all/20261208004820.3727920-1-dingiso.kernel@gmail.com/
Signed-off-by: Dingisoul <dingiso.kernel@gmail.com>
---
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

