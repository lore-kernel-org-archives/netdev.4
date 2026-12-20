Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726237;
	b=vglHGPNZeQFKiv99iOPYPp3yXw3ytmS2GEFJ9K4nGEG1PQw28Kyqu2gx9TjPaGH4+auX
	 4zQ6hu6uj/ctYMj5m2KML3QTE0VYo6o3q3MEIn0wYUq4YG5w3LpVyThPnm9sgdCR2YvxU
	 bzZlg9P3T/H8zSDaeP9DYJa8rad0ZzarfgshyLb/fWXqgo47oXTMXA8+CzPO2YWTZhQ0L
	 iQaPmy82IQfxnILrYSXs0WphAWU3p3H+nYEle8671H6R/2NjUSDYst7VS3QPy7Htwc/Jg
	 B0ek3I7rHBNMUqZ8cDRPoOXUwB6+aykZYGlhTlB0TUwLwk3DE6DwasB9PunnxQvGT1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=q7vSGQu0gE247QDzJtdx2TsztfXYBrV6swn5Nkvg1SQ=;
	b=QhtxjrBQfghQPUIX/rlCxFR7cuGDHs5TVsxr0VTIyCan3uTtVHcIA6ZyxBFrNLIDKj9M
	 AH7KPEUJAYdOnl44wtRvEyi9B+HroxaukO0oAduIWpabzpfmV95udbG9pvKiS5BaWAmIe
	 EegK0X2zbu0HHP/mW2PugCHF2zUXIuFYz9jPeoF+iwGnIXWEkrdiGfD23X6tCe1a9kI4P
	 a6gE9ZYQDqzxKCuBXomf7KR3XC6y7JrRt98RW7R0yCX+eFjHzru/2/fua51NlbLcMerBt
	 JfhvZunHOHDM9t7z+x8y/6MeMWW0OIGjQMgkMyPr1HT290C/RJtK3ly1Izq3b6nxb7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gl19gWHw;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309F9606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gl19gWHw
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso516413185a.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797726236; x=1798331036; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7vSGQu0gE247QDzJtdx2TsztfXYBrV6swn5Nkvg1SQ=;
        b=Gl19gWHwb/AbjCW+Otmi6EGFgzazvc+INeDVtcIo4CvrjXMKCCHYlOhGssXwWVors5
         NyIDBZ7ohvJMwh1syTd671tMpK4DWrUAoa8ZsCbFZcGy0aBnjQOjz1lFktB+NsMKJdqo
         Y9FwVDqkWe7GDoDCnlz7FAOnTdGPoHmHAx/dTneJ42gYwQQRefyOIctBN89W2ZXA15vq
         U2D7BuoH/oEWOa9xhzsWdrD+GvAIPn/4LsrKQNcGGbiEluovrFsIyvEw0EeNHQxhrN1K
         AITkXjr0OPH1FEG+j1GCLM6M5/AEh1HnEKmAb74HMUNIK2CRx0RkgZI8a8yhUP0k6Ny2
         yt4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726236; x=1798331036;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7vSGQu0gE247QDzJtdx2TsztfXYBrV6swn5Nkvg1SQ=;
        b=Ejg804+Y7luyH842Saw/ldpoHzgPwvNLiooYy3/WEYJsjxhcGVwHShZ5mZWaQbLnX7
         WxIDWFYD3f+39XVlDb1DD7wrIgjxRMm0xzSnh15rDFbpuMPHiGwz/+En/jUEPK4c2zO8
         4TfuC0iprsYRHts973vZWEe3CuJ1zo/JJszfSGnpIy1CHh1SS1/M/o8fc16thIULqwwL
         HdiiO+Bl3tUUwy8mxKtwfblD7UWz04PbFIGMD6CBUJajn7BOYMC8oXs6MR3zaYD8R7r+
         t4qSMrfJwNO44C6LHyYNAPUxA/YVfwN5ZDw8LOIUwlytjI/3r9N+EgbVbfGoQv6RA232
         FWQQ==
X-Forwarded-Encrypted: i=1; AL+hErGWavpyGRkz0yThtMO1qeqIuY5Ha82rFz182pxYAg53pPBdesJvQ8ngORB80FeGuPaR3yL7FKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE93a/G/arThX1AJXn2DFt85peGI54V+lt5UnWLzhtECvlRBf25
	/h3FLWIl0+LKgefJHeLx4gjjyLRAhg8+5hJjQ/zgl5NS4KV3EaZ0MXVv8vjnuKEmpUuTep4xOT2
	nfle20WJI7TynKZeXwC6D4r3Nzg==
X-Received: from qkjs17.prod.google.com ([2002:a05:620a:1211:b0:94f:6cc:96c5])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2912:b0:949:7058:dbcb with SMTP id af79cd13be357-9515be6f198mr843855985a.14.1797726236067;
 Sat, 19 Dec 2026 16:23:56 -0800 (PST)
Date: Sun, 20 Dec 2026 00:23:49 +0000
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
Message-ID: <20261220002350.3441721-1-namangulati@google.com>
Subject: [PATCH net v3] veth: check NETIF_F_GRO in dev->features instead of wanted_features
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
Changes in v3:
- Rebase onto latest net/main

Changes in v2:
- Drop unnecessary double negation in veth_gro_enabled() (Willem)

Note: Will attempt a follow-up cleanup on net-next to check rq->napi
directly for runtime NAPI state instead of inferring it from
NETIF_F_GRO.

v2: https://lore.kernel.org/netdev/20261216174203.783953-1-namangulati@google.com/
v1: https://lore.kernel.org/netdev/20261210010619.2951903-1-namangulati@google.com/

 drivers/net/veth.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 4fc0bc3d9430b..2805d95047852 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1130,9 +1130,9 @@ static void veth_napi_del(struct net_device *dev)
 	veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
 }
 
-static bool veth_gro_requested(const struct net_device *dev)
+static bool veth_gro_enabled(const struct net_device *dev)
 {
-	return !!(dev->wanted_features & NETIF_F_GRO);
+	return dev->features & NETIF_F_GRO;
 }
 
 static int veth_enable_xdp_range(struct net_device *dev, int start, int end,
@@ -1196,7 +1196,7 @@ static void veth_disable_xdp_range(struct net_device *dev, int start, int end,
 
 static int veth_enable_xdp(struct net_device *dev)
 {
-	bool napi_already_on = veth_gro_requested(dev) && (dev->flags & IFF_UP);
+	bool napi_already_on = veth_gro_enabled(dev) && (dev->flags & IFF_UP);
 	struct veth_priv *priv = netdev_priv(dev);
 	int err, i;
 
@@ -1230,7 +1230,7 @@ static void veth_disable_xdp(struct net_device *dev)
 	for (i = 0; i < dev->real_num_rx_queues; i++)
 		rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
 
-	if (!netif_running(dev) || !veth_gro_requested(dev))
+	if (!netif_running(dev) || !veth_gro_enabled(dev))
 		veth_napi_del(dev);
 	else
 		synchronize_net();
@@ -1276,7 +1276,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
 	if (priv->_xdp_prog) {
 		veth_napi_del_range(dev, start, end);
 		veth_disable_xdp_range(dev, start, end, false);
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		veth_napi_del_range(dev, start, end);
 	}
 }
@@ -1303,7 +1303,7 @@ static int veth_enable_range_safe(struct net_device *dev, int start, int end)
 			veth_disable_xdp_range(dev, start, end, true);
 			return err;
 		}
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		return veth_napi_enable_range(dev, start, end);
 	}
 	return 0;
@@ -1321,7 +1321,7 @@ static void veth_set_xdp_features(struct net_device *dev)
 				     NETDEV_XDP_ACT_REDIRECT |
 				     NETDEV_XDP_ACT_RX_SG;
 
-		if (priv_peer->_xdp_prog || veth_gro_requested(peer))
+		if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
 			val |= NETDEV_XDP_ACT_NDO_XMIT |
 			       NETDEV_XDP_ACT_NDO_XMIT_SG;
 		xdp_set_features_flag(dev, val);
@@ -1424,7 +1424,7 @@ static int veth_open(struct net_device *dev)
 		err = veth_enable_xdp(dev);
 		if (err)
 			return err;
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		err = veth_napi_enable(dev);
 		if (err)
 			return err;
@@ -1452,7 +1452,7 @@ static int veth_close(struct net_device *dev)
 
 	if (priv->_xdp_prog)
 		veth_disable_xdp(dev);
-	else if (veth_gro_requested(dev))
+	else if (veth_gro_enabled(dev))
 		veth_napi_del(dev);
 
 	return 0;
@@ -1652,7 +1652,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 
 	if (old_prog) {
 		if (!prog) {
-			if (peer && !veth_gro_requested(dev))
+			if (peer && !veth_gro_enabled(dev))
 				xdp_features_clear_redirect_target(peer);
 
 			if (dev->flags & IFF_UP)

base-commit: d9df20783b2615ca00a01e33e3031395ee0eb49d
-- 
2.98.0.rc2.307.g244b56dba8-goog

