Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442932;
	b=zmE7B+AEAekUgBY9OZ00wRNhTRSc6+QD1febbJYUPEZA0N6/Oj6G3Oq209L0DxiW5tcs
	 JgGdXE0YnC9kx59MqGXnyfi8NtA2+5vnlvfwtv8BDJAuxnxNBV+ma/6l2CtVBlrjmHbhO
	 MvVWk8gxuj9ccGS0DyDZ/TpcRF4nT+O5jZ+TqsLk4fF/emOfFeMk0eKCjP1oZZUHtp7Xd
	 TJi5/mYSnBGdGUk19cKuUqfXBls3DgQuNpVns9/ElCK0YzUKduFEkalrk7aU7JGqR1e0x
	 A3SAbXFGua8wsCR6eRy4L5+oZ56aIY+2lISeSHZWcoOZb8QHTeZ4aqm9KsrsOElB8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Z31b1caCmghSjVyEb/MtfXCUrCQGEsfoFTC631J778M=;
	b=2QZLDMJr6sr/S0p9F6P1m1+L5ybtEYSsJlknA9uqOTVM+VIsgL9QaCFb7nkP014ShfIe
	 Lw910eUX1Bh01kSxmneXNoCoeWrCkMqqM6b/1GnADiqAw0zjMf7sW/kAQe8o7kBN9zZbt
	 YU2N0ElaHl+PA8IK1FDaY51B85NhyGvCogg83kYRpqyxkNTwtm7b65XgrA7dGole0ineG
	 YL66M+HKjtRqx6KuJg7zpEVRp16nnGiDCF4cd4PccbXHwzQp7cSap8IB1Yi/wywoK849l
	 iOx4nXWBuJRvUvyBLB6Ly1MmPLAeGYM2rWx9nkK6jSGvXWYrA2GWO4d3fBCYV0qJ1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNjg37rU;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA652606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA652606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNjg37rU
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso46715885a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442931; x=1798047731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z31b1caCmghSjVyEb/MtfXCUrCQGEsfoFTC631J778M=;
        b=aNjg37rUmdPo/qWo8PkvD2I3TSpBNJtno9uRzz0WZB0XeAsCnyGZIvIFPBFIawRv7u
         RS2Q/StQ4WftzzKIko6SKPICGuCiuJ1G42oO7IfTnnEzyfT5SQO2sHdWcjNaEfYcazmb
         Ib92JxTlH6cw1h3wmMQzwWBkBmT+sg80zcq36EARNRDT/tLv7r9bwm6KGtPPgkbvOtEf
         RrlPUUJJrgCxXs1sCdpt9x7QZwu+n9w3TGCuyoTLr6Tp4hwVySa1+vEjrwgMVjKkjsRO
         IhePFVWY0WrdHyGB8vcAFGz4HxfAJmPB5lGwGCv+ERTXsRbMGIjoj6advJaJPDyiVAlS
         lxXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442931; x=1798047731;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z31b1caCmghSjVyEb/MtfXCUrCQGEsfoFTC631J778M=;
        b=RgZWK8DyQDkbbXEezERbatmuwv8kcBeoE86gVR/YvG72wCL+8BbTODa06/EYZcjHLO
         Nw3t49uD4+pBJbjsJ7nrXFMV/CbeBbw1u3zAWgRSKdDjd2U6j1UbEqS3tMH9WmCoBOvy
         TUhoGmHOWJlkmHzusyj7523vy1M8h4xW9M6mYFqPRJQcacWjk2X6rJZp7z7NwYRA7vQH
         N61lzNK8VWKXO7RQQtb1wKwHzX7IzGe0DnP+AqytoxyTodi5F4hsSI4octhq45qv9ctE
         D9PbkSEOqq7gjDBrLOZCXY+ck/q2B+NSvSf9senfjmRQLoMdmjaQHZPF1jqSn/LppV2D
         UFbw==
X-Forwarded-Encrypted: i=1; AL+hErHJu8/qqCAosc5q8iRHJ96IevVBtlIWBzSFZZ3N8KZZ2mii8Q4DVlcKgc5sQQKhJXzQnJhi42Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+UuWQcchYnIP8ZtR8sAOPFs77NPdaGmcnHf6ppizrMIxSasrT
	1ep/crKcNHvNL7f9b9VHOFc/25p0sIzZHvUoN+ysjVtSTOG86AA2E52i3pg1jnuIcB7NnUkW6Uq
	FYTIc1d4M74AzbqU6eajfG6Enpg==
X-Received: from qkbbn38.prod.google.com ([2002:a05:620a:2ae6:b0:949:b6e4:de0e])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:179e:b0:94a:ac6:8f1b with SMTP id af79cd13be357-94e6aa52311mr149174385a.16.1797442930365;
 Wed, 16 Dec 2026 09:42:10 -0800 (PST)
Date: Wed, 16 Dec 2026 17:42:03 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216174203.783953-1-namangulati@google.com>
Subject: [PATCH net v2] veth: check NETIF_F_GRO in dev->features instead of wanted_features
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
  a NAPI instance that was never enabled. On error rollback,
  netif_napi_del() leaves NAPI_STATE_SCHED | NAPI_STATE_NPSVC set, so
  napi_disable_locked() loops forever in usleep_range() while holding
  rtnl_lock() and netdev_lock().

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
Changes in v2:
- Drop unnecessary double negation in veth_gro_enabled() (Willem)

Note: Will attempt a follow-up cleanup on net-next to check rq->napi
directly for runtime NAPI state instead of inferring it from
NETIF_F_GRO.

v1: https://lore.kernel.org/netdev/20261210010619.2951903-1-namangulati@google.com/

 drivers/net/veth.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index faa837acea7b7..a6108ae8d54c2 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1124,9 +1124,9 @@ static void veth_napi_del(struct net_device *dev)
 	veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
 }
 
-static bool veth_gro_requested(const struct net_device *dev)
+static bool veth_gro_enabled(const struct net_device *dev)
 {
-	return !!(dev->wanted_features & NETIF_F_GRO);
+	return dev->features & NETIF_F_GRO;
 }
 
 static int veth_enable_xdp_range(struct net_device *dev, int start, int end,
@@ -1190,7 +1190,7 @@ static void veth_disable_xdp_range(struct net_device *dev, int start, int end,
 
 static int veth_enable_xdp(struct net_device *dev)
 {
-	bool napi_already_on = veth_gro_requested(dev) && (dev->flags & IFF_UP);
+	bool napi_already_on = veth_gro_enabled(dev) && (dev->flags & IFF_UP);
 	struct veth_priv *priv = netdev_priv(dev);
 	int err, i;
 
@@ -1224,7 +1224,7 @@ static void veth_disable_xdp(struct net_device *dev)
 	for (i = 0; i < dev->real_num_rx_queues; i++)
 		rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
 
-	if (!netif_running(dev) || !veth_gro_requested(dev))
+	if (!netif_running(dev) || !veth_gro_enabled(dev))
 		veth_napi_del(dev);
 
 	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
@@ -1268,7 +1268,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
 	if (priv->_xdp_prog) {
 		veth_napi_del_range(dev, start, end);
 		veth_disable_xdp_range(dev, start, end, false);
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		veth_napi_del_range(dev, start, end);
 	}
 }
@@ -1295,7 +1295,7 @@ static int veth_enable_range_safe(struct net_device *dev, int start, int end)
 			veth_disable_xdp_range(dev, start, end, true);
 			return err;
 		}
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		return veth_napi_enable_range(dev, start, end);
 	}
 	return 0;
@@ -1313,7 +1313,7 @@ static void veth_set_xdp_features(struct net_device *dev)
 				     NETDEV_XDP_ACT_REDIRECT |
 				     NETDEV_XDP_ACT_RX_SG;
 
-		if (priv_peer->_xdp_prog || veth_gro_requested(peer))
+		if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
 			val |= NETDEV_XDP_ACT_NDO_XMIT |
 			       NETDEV_XDP_ACT_NDO_XMIT_SG;
 		xdp_set_features_flag(dev, val);
@@ -1416,7 +1416,7 @@ static int veth_open(struct net_device *dev)
 		err = veth_enable_xdp(dev);
 		if (err)
 			return err;
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		err = veth_napi_enable(dev);
 		if (err)
 			return err;
@@ -1444,7 +1444,7 @@ static int veth_close(struct net_device *dev)
 
 	if (priv->_xdp_prog)
 		veth_disable_xdp(dev);
-	else if (veth_gro_requested(dev))
+	else if (veth_gro_enabled(dev))
 		veth_napi_del(dev);
 
 	return 0;
@@ -1644,7 +1644,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 
 	if (old_prog) {
 		if (!prog) {
-			if (peer && !veth_gro_requested(dev))
+			if (peer && !veth_gro_enabled(dev))
 				xdp_features_clear_redirect_target(peer);
 
 			if (dev->flags & IFF_UP)

base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
-- 
2.56.1.987.g2ec0ab4260-goog

