Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070836;
	b=pmoFNQxGwsmXUhAzSYO+owbl7QXFAs3LtVdKxj3csHsN6/HwHC5VpU4mfOmVK3xB332n
	 WZ4AZjJ89X6iMlkcPFV//+vKIn+CCpj7CffuKWDuPphEvGkpwUIQ8lYReJygTnoL/OntY
	 RVZCmFxiFsChbwHe8KHBnfmHZFfsl7Kf8NKqhfnAqMcdGWC57P0q+VNsYbooV67Mr1tBV
	 ZZeE2GjC7dUrmWJhBJAfswfreBugm7CUy+dYZF7uqCOq/fxt0vXHkP9iK/bPuqpyOBBYO
	 bQbSz7ADWT4lUs5ByUqHqS3xXWkIly7W6QLQFoD7r/WNo0dPAx9yK+Wmzwv56axSoSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=IFb8YsWoSYW60ZVBeo/1K7pf1unOR40fqs+nZKOvDbU=;
	b=OVSJVek1v5vGsmsCXT4K4SHDq5yxS1nJjhhVZH/FMFk14SohI9+lXPX5lM37JdgZm38w
	 Rj1PlHHko/lZSchjBSxUXZF7LSHUq0LDuZElK8LG8NnHvkQfjey6ccuQ6MwNJ4ToRjxWe
	 YDNLzyeX5jBhPHS15JHVZwah05IvcjOvYZN3IY3ROWbYpqCpFnMNdctMxsL/E0JWZEpT7
	 WJi9RnYJg600Xx8qrSLaJROTFRWNRwJQ4TwUDyTVX+1TJPlYxmbZmebIpmiPfWgpd4Zr/
	 ZREfZixEc0t21LBTgsdsrD46/rkU3E8+jFjNiQU/1Xh0DrapBtvWc4cE72TjpwdBSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ro+r27Yc;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD70606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ro+r27Yc
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c91069873so432527885a.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798070834; x=1798675634; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IFb8YsWoSYW60ZVBeo/1K7pf1unOR40fqs+nZKOvDbU=;
        b=Ro+r27YcSXnYLfZX6Ge4r1n/itRz8vjz9kAiEyBIyH4sG//VrYTrWa7j12tdwLX7xh
         nNbcqliWwyZ/iavnN20a5iJ1bmZQlIVDPwrPoxurzU1Mta3F6WlR4TnULsVzrejY+Cre
         yUcNOLiLucV+iNVhQvO0921xnvOHL23w3bvMWvcez0tlP74nkWKRhY18sN02exNPDJdY
         OLBqp1TVpQqGVIc+yPdqsWeqeT81nA1/2crC9dWy3lJCVzdC9j05gZKnGbw6dkHn7yx5
         SuV1n3DxvUtJDTtNW+uFu7g5fUt2BYqF7xs47sOJ88U6iDs6RyZz+pF6oJ3Cbek+e6SK
         l+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070834; x=1798675634;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFb8YsWoSYW60ZVBeo/1K7pf1unOR40fqs+nZKOvDbU=;
        b=TrjNiV5OF8JwmEm9Xew/9jAfbu4uESyzCZv08Nuohbg1/YAC1vKKFUJnfx1MABZcIP
         fWBkfxuLL8HwVPhFIGQ6LlkhX/TKWDer56Jfzm0szsna1BU7VxTwOousuhseav87oUwN
         cgcQ15zq9naQNz3yrhxGJfoCYLIJ3E6Nh4aM43VcVqUDo72EeSKlu7xCf5/YpgeuVBTX
         i/50gRLAlBtEXh/DPYy6YWVC9e8uWqk5cYYppPmjwxRe7GJirAc4iy2NSniFYAbMbq1K
         LA6vY5HJn+UkuWS2KJZd+J9CIfq9CWngCkiydI5fscLgIO9JFwuOd9+oO5lwFavpBYgE
         NcGw==
X-Forwarded-Encrypted: i=1; AL+hErH8VKXqHJhxaAd2SfyBpMwQ/oHRApO4zaARGhPGFYIB+yO3/LN1tP176fLTKqaQCpn7HdjSNt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwa/6wYYQueKKavOTeuZK6Nf951JKGi3GXbcez+876UaH7yVtC
	NRgGjUKo00N+zGdyktIx7uJ2YEkW9PQDafE/369ftgldmnms/mKak808EABoVsW/xIPEHAs3O1G
	BGt1q2wb+Uyo19p9Iht9HaA2cwA==
X-Received: from qkbbq43.prod.google.com ([2002:a05:620a:46ab:b0:952:8429:d395])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2a01:b0:94b:a2e:7d6f with SMTP id af79cd13be357-9562c2ecd14mr1301999685a.13.1798070834008;
 Wed, 23 Dec 2026 16:07:14 -0800 (PST)
Date: Thu, 24 Dec 2026 00:07:03 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224000703.2418126-1-namangulati@google.com>
Subject: [PATCH net v4] veth: check NETIF_F_GRO in dev->features instead of wanted_features
From: Naman Gulati <namangulati@google.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
	Naman Gulati <namangulati@google.com>, 
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com, 
	Tianyi Gao <tianyi@cloudflare.com>
Content-Type: text/plain; charset="UTF-8"

veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
of dev->features & NETIF_F_GRO. It originally inspected wanted_features
in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
because attaching an XDP program used to force NETIF_F_GRO into
dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
when using XDP") removed that manipulation, and per the documentation
dev->wanted_features should never be referenced in drivers.

When userspace enables NETIF_F_GRO via ethtool on an IFF_UP veth device,
ethtool sets NETIF_F_GRO in dev->wanted_features before calling
__netdev_update_features() and leaves it set even if ndo_set_features
fails and the napi was never enabled, yet still causing
veth_gro_requested() to return true.

Subsequent paths that use veth_gro_requested() to infer whether GRO NAPI
is active then operate on uninitialized or deleted NAPI state:

- veth_close() calls veth_napi_del() -> napi_disable(&rq->xdp_napi) on
  a NAPI instance that was never added, so rq->xdp_napi.dev is NULL and
  napi_disable() dereferences NULL in netdev_lock().

- veth_enable_xdp() sees napi_already_on == true, skips NAPI setup, and
  publishes an uninitialized rq->napi pointer.

- veth_disable_xdp(), veth_enable_range_safe(),
  veth_disable_range_safe(), and veth_set_xdp_features() similarly
  become inconsistent with the active NAPI state.

Check dev->features & NETIF_F_GRO instead and rename
veth_gro_requested() to veth_gro_enabled() for clarity.

Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/
Signed-off-by: Naman Gulati <namangulati@google.com>
Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
---
Changes in v4:
- Rebase onto latest net/main

Changes in v3:
- Rebase onto latest net/main

Changes in v2:
- Drop unnecessary double negation in veth_gro_enabled() (Willem)

Note: Will attempt a follow-up cleanup on net-next to check rq->napi
directly for runtime NAPI state instead of inferring it from
NETIF_F_GRO.

v3: https://lore.kernel.org/netdev/20261220002350.3441721-1-namangulati@google.com/
v2: https://lore.kernel.org/netdev/20261216174203.783953-1-namangulati@google.com/
v1: https://lore.kernel.org/netdev/20261210010619.2951903-1-namangulati@google.com/

 drivers/net/veth.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 482100bce2374..1e6120bded715 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1179,9 +1179,9 @@ static void veth_napi_del(struct net_device *dev)
 	veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
 }
 
-static bool veth_gro_requested(const struct net_device *dev)
+static bool veth_gro_enabled(const struct net_device *dev)
 {
-	return !!(dev->wanted_features & NETIF_F_GRO);
+	return dev->features & NETIF_F_GRO;
 }
 
 static int veth_enable_xdp_range(struct net_device *dev, int start, int end)
@@ -1231,7 +1231,7 @@ static void veth_disable_xdp_range(struct net_device *dev, int start, int end)
 
 static int veth_enable_xdp(struct net_device *dev)
 {
-	bool napi_already_on = veth_gro_requested(dev) && (dev->flags & IFF_UP);
+	bool napi_already_on = veth_gro_enabled(dev) && (dev->flags & IFF_UP);
 	struct veth_priv *priv = netdev_priv(dev);
 	int err, i;
 
@@ -1266,7 +1266,7 @@ static void veth_disable_xdp(struct net_device *dev)
 	for (i = 0; i < dev->real_num_rx_queues; i++)
 		rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
 
-	if (!netif_running(dev) || !veth_gro_requested(dev))
+	if (!netif_running(dev) || !veth_gro_enabled(dev))
 		veth_napi_del(dev);
 	else
 		synchronize_net();
@@ -1284,7 +1284,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
 	if (priv->_xdp_prog) {
 		veth_napi_del_range(dev, start, end);
 		veth_disable_xdp_range(dev, start, end);
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		veth_napi_del_range(dev, start, end);
 	}
 }
@@ -1307,7 +1307,7 @@ static int veth_enable_range_safe(struct net_device *dev, int start, int end)
 			veth_disable_xdp_range(dev, start, end);
 			return err;
 		}
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		return veth_napi_enable_range(dev, start, end);
 	}
 	return 0;
@@ -1325,7 +1325,7 @@ static void veth_set_xdp_features(struct net_device *dev)
 				     NETDEV_XDP_ACT_REDIRECT |
 				     NETDEV_XDP_ACT_RX_SG;
 
-		if (priv_peer->_xdp_prog || veth_gro_requested(peer))
+		if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
 			val |= NETDEV_XDP_ACT_NDO_XMIT |
 			       NETDEV_XDP_ACT_NDO_XMIT_SG;
 		xdp_set_features_flag(dev, val);
@@ -1428,7 +1428,7 @@ static int veth_open(struct net_device *dev)
 		err = veth_enable_xdp(dev);
 		if (err)
 			return err;
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		err = veth_napi_enable(dev);
 		if (err)
 			return err;
@@ -1456,7 +1456,7 @@ static int veth_close(struct net_device *dev)
 
 	if (priv->_xdp_prog)
 		veth_disable_xdp(dev);
-	else if (veth_gro_requested(dev))
+	else if (veth_gro_enabled(dev))
 		veth_napi_del(dev);
 
 	return 0;
@@ -1656,7 +1656,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 
 	if (old_prog) {
 		if (!prog) {
-			if (peer && !veth_gro_requested(dev))
+			if (peer && !veth_gro_enabled(dev))
 				xdp_features_clear_redirect_target(peer);
 
 			if (dev->flags & IFF_UP)

base-commit: 3c6ab409dff7480e596f2d1e1e5e29bd583e2d26
-- 
2.98.0.rc2.307.g244b56dba8-goog

