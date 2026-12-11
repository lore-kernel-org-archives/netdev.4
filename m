Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025075;
	b=3k8/JhPwnAAgmH01Kjs/QAjUy+yenCiE6596EZ/DaPKoiheT4NLuCD402kLEZANsinXS
	 DbRYo1OTODwnbGUsbhEubX+BleRZuolx8nXEEM9o3G3WGUYe6EGHzPpeH2VzS3/TPVj5l
	 aSVSrfwjT8J6gD1r9V5vyTQZPseSnr6ovpgZHmXBGaFUI8LTa0N3C19hNOQw4tOwi/rk0
	 1wsAntvogWWHpcvW+hUnQbX2ty4A1LJFEMRZEcfbKI59GBFi6ias/Ppyz6gok6JW0a5Xq
	 9V97y9pcVNxiy1z69lfifzTKg70RE4Ri06gimcX09AHbySBV30haQbFRH1xg8DdhOOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3vJQEjS74oRf4m64nCiRfBwc7uysi7yWzVKvM3Zmox4=;
	b=giLVdWOMA0hOFYocG/P2qfw9uNvJnR2x3OeLypdz9Z/Pw9zaGr+vLBD7b69CaXfGWWDz
	 wSJXodgWAnSM5kHn603jpwYdCwDbS5/w0Nn17W0M4RlhYuYWyjqlyAE5BQ9S1/XyFZy/g
	 XHg9h2MJdQ72dvxKyxbI3tsR7HTaqrpydebUG0RA7U5aU5Z1Y8ds+5SlVXUCeGy4bgPK2
	 ZB/8EPl6Ud2UkJInnxxIot9i88JmjZm/vpyP69tYmMfxG71UUdHC3Cs1cip2/zPf1kFLQ
	 UayHQon7oPQ2zWmF76JDUcHBEMTbqGOcpmD9+APs2mJA7XbDHpVB9Nwd/uzSQKv6BfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GbfbRcz/";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259FA606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbfbRcz/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so597474a91.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025074; x=1797629874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vJQEjS74oRf4m64nCiRfBwc7uysi7yWzVKvM3Zmox4=;
        b=GbfbRcz/wi8jDBZFtU5HsT6TONg1nzV3HJyFrtj5ZYy2fL6AxjtN3j/GftZiDAWlB+
         5G1iW34oufhHccO1N8YmvPh7oUDm59gmzwLNGQzCWXiUH94AjZIPJ2U2VH+RM4/gxr+H
         p4DPxm4C6DtMMnfGLNkFN0EH/Hizf8XZZAlNpIfSIKWUauIZFYf7CUmWtpBxLX2wONIb
         unMH6W9wMd14fm12Ci/bBembhAdO2r7jYdCpjjLxZrnXmpIvQ8G+mFuGbDxS9RaLbFQ+
         lQoZeRV0HUz46Z6U234Cj2bD6uv7fM2ejDEmPFY/KYKub9V4CqBbPK/izj16A34BUBTF
         yV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025074; x=1797629874;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3vJQEjS74oRf4m64nCiRfBwc7uysi7yWzVKvM3Zmox4=;
        b=NfchAStkkrJ8ei0c/Md7snqIZzWZN/QvQh0Hy5RS7hp0fdUA1NideX9t9QyYZynVc8
         FBZsC3kBFTUwc5cN7qsqmYGWW5e5beoOPIoZo2zpdQFA3cyJMEy073X2DpZS94ygSKQ6
         IAXzpKdyCQM3y1I3pxBrH3QXE2Pszopf6o0ZfZU05lxqprRos2HwdgME/LX0ZkAnZqq6
         5zxlCiALVRarQ3I0v0+SDuDxTV1afVOy6M8TuHB//b5LnbYK0UJALuNJFAZYk7cOEjPc
         FfKIA7kBHN6zzRajE75NbkW8+YFkO+02TImb9hGMugSH5Jt3jUCQ4ZH3NFb2lcpF6bKl
         74xw==
X-Gm-Message-State: AB4q+uG2mVkhGnPNscpcWKtwM7xSC+UpHHAxOjIWkDMLy0OM2N0QXjgU
	+vTymLCM8HO4EGSHvd3tI2c2Z3/2TpQl+UwXZXi7SRO4Cz5YpEt3WY/UfsbVKg==
X-Gm-Gg: AZFdTZc0rDihUZwREUhgKskfVO2/iieucde6A1IWMwkIX/O6RIuYrQ81y5s2w05bJ3m
	cElSDSHv3yaasbuecJ+djXCC91C927zOIDjT2wQ3ue4mctQKjtQgu5lciX62LWNbwS/AKO7VGC6
	xksVj2ZrLNEeYusW0WhGGcAWiGIMvltNBvkkPqwsS03ou3JSF42QwZlrSxSAFaGLcnSZW4myHE9
	4fuV2W3Azzj1HCOyJQQqm4jKFL1vtAWcJto7Iy3LRi6wLq3YZq06nVHcfNR2ol7KuGpB14QqHtM
	sIkHqWn7LY/wEe/0m5muk92gHnE3Cz/g00vsrpP444KzLShs92QhMnb2BQD5dYQnbrGDmv1qbL8
	VpByGsOL+gN9QYJPcrdkPvloZ5YtglxNCnpt8r6MkV8jXnBdbx3iruWMAOUMt5ajFtqjM/YWDW5
	mBfe//NbgmzlHyNqwnozLvruN8ZZYMi5x6l+1cExwxESfwfxW2lmRZxFzQnNeN41YL+DUOGQ+sY
	8Q44pYBK2EwFRr9sHVKWisV1RuQi1VNjNPZg5s4eB3FidSwfU0SqbtVuwoZv1+34ictp7casrNc
	7GWlW9+pPhK/d7b2LguKdRuj2Vy4Z3BgUpovdEFnB5t0iq1RSetK5i2OPYOUhhhMyXHRg/7o6iw
	57g==
X-Received: by 2002:a17:90b:134e:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b8ba032563mr3048234a91.0.1797025074442;
        Fri, 11 Dec 2026 13:37:54 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm5346969a91.16.2026.12.11.13.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:37:54 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v7 3/6] net: dsa: motorcomm: Derive port isolation masks on the fly
Date: Sat, 12 Dec 2026 05:37:21 +0800
Message-ID: <20261211213729.1433287-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211213729.1433287-1-mmyangfl@gmail.com>
References: <20261211213729.1433287-1-mmyangfl@gmail.com>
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

For a following commit, an accurate snapshot of port isolation masks is
required. However, .port_pre_bridge_flags() can only veto the changes,
and .port_bridge_flags() is deferred, thus the driver never knows the
exact time point when flags take effect.

Introduce a helper to derive such mask on the fly, and remove the local
cache for port flags.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 166 +++++++++++++++++++++----------
 drivers/net/dsa/motorcomm/chip.h |   4 -
 2 files changed, 113 insertions(+), 57 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 6e57c9262c68..f2de7ef85729 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1322,39 +1322,120 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
 /* Make sure to include the CPU port in ports_mask, or your bridge will
  * not have it.
  */
-static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
+static void
+yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,
+			     u16 *isolation_masks)
 {
-	unsigned long targets_mask = ports_mask & ~dsa_cpu_ports(&priv->ds);
+	struct dsa_switch *ds = &priv->ds;
+	struct dsa_port *dp;
 	u32 isolated_mask;
+	u32 hairpin_mask;
 	u32 ctrl;
-	int port;
-	int res;
 
 	isolated_mask = 0;
-	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
-		struct yt921x_port *pp = &priv->ports[port];
+	hairpin_mask = 0;
+	dsa_switch_for_each_user_port(dp, ds) {
+		struct net_device *brport;
+		int port = dp->index;
+
+		if (!(ports_mask & BIT(port)))
+			continue;
 
-		if (pp->isolated)
+		brport = dsa_port_to_bridge_port(dp);
+
+		if (br_port_flag_is_set(brport, BR_ISOLATED))
 			isolated_mask |= BIT(port);
+		if (br_port_flag_is_set(brport, BR_HAIRPIN_MODE))
+			hairpin_mask |= BIT(port);
 	}
 
 	/* Block from non-cpu bridge ports ... */
-	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
-		struct yt921x_port *pp = &priv->ports[port];
+	dsa_switch_for_each_user_port(dp, ds) {
+		int port = dp->index;
+
+		if (!(ports_mask & BIT(port)))
+			continue;
 
 		/* to non-bridge ports */
 		ctrl = ~ports_mask;
 		/* to isolated ports when isolated */
-		if (pp->isolated)
+		if (isolated_mask & BIT(port))
 			ctrl |= isolated_mask;
 		/* to itself when non-hairpin */
-		if (!pp->hairpin)
+		if (!(hairpin_mask & BIT(port)))
 			ctrl |= BIT(port);
 		else
 			ctrl &= ~BIT(port);
 
+		isolation_masks[port] = ctrl;
+	}
+}
+
+static void
+yt921x_isolation_calc(struct yt921x_priv *priv, u16 *ports_maskp,
+		      u16 *isolation_masks)
+{
+	struct dsa_switch *ds = &priv->ds;
+	struct net_device *bdev;
+	struct dsa_port *dp;
+	u32 cpu_ports_mask;
+	u32 targets_mask;
+	u32 ports_mask;
+
+	ports_mask = dsa_user_ports(ds);
+	if (ports_maskp)
+		ports_mask &= *ports_maskp;
+	if (!ports_mask)
+		goto end;
+
+	cpu_ports_mask = dsa_cpu_ports(ds);
+	targets_mask = ports_mask;
+	dsa_switch_for_each_user_port(dp, ds) {
+		int port = dp->index;
+
+		if (!(targets_mask & BIT(port)))
+			continue;
+
+		bdev = dsa_port_bridge_dev_get(dp);
+		if (!bdev) {
+			isolation_masks[port] = ~(BIT(port) | cpu_ports_mask);
+			targets_mask &= ~BIT(port);
+		} else {
+			u32 bridge_ports_mask = dsa_bridge_ports(ds, bdev);
+
+			yt921x_isolation_calc_bridge(priv,
+						     bridge_ports_mask |
+						     cpu_ports_mask,
+						     isolation_masks);
+			targets_mask &= ~bridge_ports_mask;
+			ports_mask |= bridge_ports_mask;
+		}
+
+		if (!targets_mask)
+			break;
+	}
+
+end:
+	if (ports_maskp)
+		*ports_maskp = ports_mask;
+}
+
+static int
+yt921x_isolation_commit(struct yt921x_priv *priv, u16 ports_mask,
+			const u16 *isolation_masks)
+{
+	struct dsa_switch *ds = &priv->ds;
+	struct dsa_port *dp;
+	int res;
+
+	dsa_switch_for_each_user_port(dp, ds) {
+		int port = dp->index;
+
+		if (!(ports_mask & BIT(port)))
+			continue;
+
 		res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port),
-				       ctrl);
+				       isolation_masks[port]);
 		if (res)
 			return res;
 	}
@@ -1362,6 +1443,19 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 	return 0;
 }
 
+static int
+yt921x_isolation_refresh(struct yt921x_priv *priv, u16 ports_mask,
+			 bool also_bridge)
+{
+	u16 isolation_masks[YT921X_PORT_NUM];
+	u16 targets_mask = ports_mask;
+
+	yt921x_isolation_calc(priv, &targets_mask, isolation_masks);
+	return yt921x_isolation_commit(priv,
+				       also_bridge ? targets_mask : ports_mask,
+				       isolation_masks);
+}
+
 static int yt921x_bridge_leave(struct yt921x_priv *priv, int port)
 {
 	int res;
@@ -1378,7 +1472,7 @@ static int yt921x_bridge_leave(struct yt921x_priv *priv, int port)
 }
 
 static int
-yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
+yt921x_bridge_join(struct yt921x_priv *priv, int port)
 {
 	int res;
 
@@ -1386,7 +1480,7 @@ yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
 	if (res)
 		return res;
 
-	res = yt921x_bridge(priv, ports_mask);
+	res = yt921x_isolation_refresh(priv, BIT(port), true);
 	if (res)
 		return res;
 
@@ -1397,8 +1491,6 @@ static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 		    struct switchdev_brport_flags flags)
 {
-	struct yt921x_port *pp = &priv->ports[port];
-	bool do_flush;
 	u32 mask;
 	int res;
 
@@ -1418,30 +1510,10 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 
 	/* BR_BCAST_FLOOD: we can filter bcast, but cannot trap them */
 
-	do_flush = false;
-	if (flags.mask & BR_HAIRPIN_MODE) {
-		pp->hairpin = flags.val & BR_HAIRPIN_MODE;
-		do_flush = true;
-	}
-	if (flags.mask & BR_ISOLATED) {
-		pp->isolated = flags.val & BR_ISOLATED;
-		do_flush = true;
-	}
-	if (do_flush) {
-		struct dsa_switch *ds = &priv->ds;
-		struct dsa_port *dp = dsa_to_port(ds, port);
-		struct net_device *bdev;
-
-		bdev = dsa_port_bridge_dev_get(dp);
-		if (bdev) {
-			u32 ports_mask;
-
-			ports_mask = dsa_bridge_ports(ds, bdev);
-			ports_mask |= dsa_cpu_ports(ds);
-			res = yt921x_bridge(priv, ports_mask);
-			if (res)
-				return res;
-		}
+	if ((flags.mask & BR_HAIRPIN_MODE) || (flags.mask & BR_ISOLATED)) {
+		res = yt921x_isolation_refresh(priv, BIT(port), true);
+		if (res)
+			return res;
 	}
 
 	return 0;
@@ -1502,25 +1574,13 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 			    struct netlink_ext_ack *extack)
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
-	struct yt921x_port *pp = &priv->ports[port];
-	struct net_device *brport_dev;
-	struct dsa_port *dp;
-	u16 ports_mask;
 	int res;
 
 	if (dsa_is_cpu_port(ds, port))
 		return 0;
 
-	ports_mask = dsa_bridge_ports(ds, bridge.dev);
-	ports_mask |= dsa_cpu_ports(ds);
-
-	dp = dsa_to_port(ds, port);
-	brport_dev = dsa_port_to_bridge_port(dp);
-
 	mutex_lock(&priv->reg_lock);
-	pp->isolated = br_port_flag_is_set(brport_dev, BR_ISOLATED);
-	pp->hairpin = br_port_flag_is_set(brport_dev, BR_HAIRPIN_MODE);
-	res = yt921x_bridge_join(priv, port, ports_mask);
+	res = yt921x_bridge_join(priv, port);
 	mutex_unlock(&priv->reg_lock);
 
 	return res;
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index d5ed580f8a78..22381009db51 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -457,10 +457,6 @@ struct yt921x_port {
 	bool serdes:1;
 	/* Link from in-band status (PHYLINK_PCS_NEG_INBAND) */
 	bool inband:1;
-	/* BR_HAIRPIN_MODE */
-	bool hairpin:1;
-	/* BR_ISOLATED */
-	bool isolated:1;
 
 	unsigned short acl_cnt;
 
-- 
2.53.0

