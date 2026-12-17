Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530981;
	b=HEDIuCdlOQoFVuAB24Nl+ryR5QoyrDvHEdJrWHfhdoIES/38XR9vwJ12Rm5IDXY3g92L
	 dp2R85JBTLUcNHv0VA4SGQfL8rEtpWiqQaGXWGqiZY42teyZTN289Hs6j9mVe3CuWVaVT
	 3+/OnXBejQIF2UhTmAKaqJEyF7IaiNlJBz/5NjNGhHwxlfmn1smG5D3YJWYvWLk+/oLZj
	 NeotUvSoPFcpi6Oy54xSwhVmwq7c8ey8KD2Q5C+4LqusApPYlzbpw3EN8nPdWM+cf0QVy
	 2p9dgASEWjBE+q55+HvPXnPiInxbmA2c/gLwsieVJEomjXDnfXVLmiMQpbSBfYKA1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EiA4654/UJq5Zj3rXhJS40BrVdDlZR1v1pvlb9s+2zA=;
	b=FDfmKonuRwqZwcycSOKXHF5W4ofs5obHjVvk4HKyQo4ExK0xsHNRleljrN1JYjUZ2W6I
	 xhZhRkMecuAtNb8YnC8rKb+vTQXS01F3/Pcru1aoIUHGQlMU5ftL7O1ISXr/2eSdWHHys
	 9EdWCg63VLiBnWN1Cs2Xcgj1BJ2QupKBZrd8h44JXS1PnBDOAhO4uBsFD0xveSI/TetqT
	 fB2ZSNtVcJNdyxrYDZVyExUCAK9oS3PFfmBXvrgSDXHe5emF22vjYxJ0InHO8EIcfeAtE
	 xTAmxvY/QHltfQ0SjzykiAvNUvNerXuu3gsRTztQnt1LoCJf7wtNKaZicdKCu3l1iCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4yR+g0L;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F430606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F430606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4yR+g0L
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so507700b3a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530980; x=1798135780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EiA4654/UJq5Zj3rXhJS40BrVdDlZR1v1pvlb9s+2zA=;
        b=a4yR+g0LZ2vDB4oevs+YoNwABj0PFnpYB29MGtaCt7eh1sY+vIFilDhhSdmGdCqQKb
         kgSyE/eCTZcZB4x0FtldLRXvNIZo6R/xpBOFBiMG9tF1tjrNcE54ZBN5zGBgtV3kO4LI
         RGnzF48uGiu/UTG6fDHW28+ekjyrxcrPSUJPd6lUJvwq+itF5bd1hFCtqMMKIpIRBdpZ
         8whQwYT4TIA/5iiNg+CFZ0zIc3ybXRGqhgDhOOh6xJ2ExDsPC1BigJVCew/D2ZmDRqX3
         YN7TzqQypoBYnAGClO3WF7BcZbMA/hjQg1okLBGlKxI3VdhK1VXd4nCgRh1zhrk4o3kV
         8PIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530980; x=1798135780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EiA4654/UJq5Zj3rXhJS40BrVdDlZR1v1pvlb9s+2zA=;
        b=mTQjy0YVLtD2pP5I0Z+6NNv/wzvRYO5XozSQ8hLcF9V2s49k7lOgTZlSIv8BSwsjKu
         9MwTEKe+M9U+g9YWZQAUiOFe5upkR63RES65qB0jklz956/MXUIYhZqeAwwe432G6PBf
         On29y2eyzdqzqAZobE1h1DvSasFLrjpuqjA1bEuUf/DUHk2jOkvAkGYT+he0qAlqt+yL
         Ak+hUm8KgDekVwA3bJRvkAugAzDhubSGY3HE+f2n8pbPeYyPna4WWvr7TvJ1jB9lILQ7
         DUP0OII9l0iIwq4BUGmsvWSjWyed1z9zaaq+DezZXwYWvToQJ5OFrIqzaXOijhTNYAz3
         F/AA==
X-Gm-Message-State: AB4q+uGveDSab1ufn3fM+Vi31MbAD6dUvYMqs32QJLYBX5xhoU0Vv79o
	XDUeVC7+ZKJe7J3h2dGudWVNnuDWbQ0c7pbMGWVcHULfiKKMQ1NJk/Ou3u//JQ==
X-Gm-Gg: AZFdTZejBtu4K4jnqYBw1mt2isilXkGxOnaTQA60Ak7sX65LwJETJtmVwxccR8CJT5b
	9LobberYKpOXDlKwdHv0KQz/4srxNEN4uVUr2TQRUR45R+JrI6dx+zmOUUqZPyCenYPFwomoQAZ
	KTRyJG/Faf0+YxEYsxbzx+N01ntZuiYyUozhkVesLKhCZe+zaOBUET2dT59sIXxGF7YmxQsizNA
	lcsALc0HBUJR87+RgztrTukTJx4eLZpRIW7hF9Ykg5ZmbEoZFu/xjvQSMeBceI58kEuF98DtIm8
	F2EU4iv+vTUSBz8k/vuJb/RTXovveMVvsUkFAk3KZINwsy1B61NPjMCNuvOCjBUhcoO83tYego4
	uqZAnUq+G9U+HaqlqjmHd6V1D2vXRNdFnSqnLV0/FM7bwGHSItmpEgCYU162yYRMiHH4+ahw/s1
	lBSy0XMBAzh2Nion9aJySzzWlDdyZc/9f6KTHbZhpAJuc+ZzuACd5Awu63ShXPrC+y6V5g9CB7Y
	oMzdhYZB8h1vlJ0AbKywtvxoFT6CZzl0kcF+vNFrLGS1xZ6DUnJwfU6YM1ANGH/h8lM3lCfkzXD
	xXT63OSV+BybI7pEukI4NT8Fb8BmOfEqhHaQSqs+jLwCdtFG1DF/zDffNIev3uMp/eNIaUEGBkz
	xsw==
X-Received: by 2002:a17:90b:2683:b0:3b8:bc57:37b6 with SMTP id 98e67ed59e1d1-3b9703197f2mr2096411a91.65.1797530980100;
        Thu, 17 Dec 2026 10:09:40 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm16872041a91.0.2026.12.17.10.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:09:39 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 4/6] net: dsa: motorcomm: Derive port isolation masks on the fly
Date: Fri, 18 Dec 2026 02:09:11 +0800
Message-ID: <20261217180916.3472398-5-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217180916.3472398-1-mmyangfl@gmail.com>
References: <20261217180916.3472398-1-mmyangfl@gmail.com>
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
 2 files changed, 112 insertions(+), 58 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 357f6fe4de66..1d592137fd34 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1335,42 +1335,121 @@ dsa_lag_ports(struct dsa_switch *ds, const struct dsa_lag *lag)
 /* Make sure to include the CPU port in ports_mask, or your bridge will
  * not have it.
  */
-static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
+static void
+yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,
+			     u16 *isolation_masks)
 {
-	unsigned long targets_mask = ports_mask & ~dsa_cpu_ports(&priv->ds);
 	struct dsa_switch *ds = &priv->ds;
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
+
+		brport = dsa_port_to_bridge_port(dp);
 
-		if (pp->isolated)
+		if (br_port_flag_is_set(brport, BR_ISOLATED))
 			isolated_mask |= BIT(port);
+		if (br_port_flag_is_set(brport, BR_HAIRPIN_MODE))
+			hairpin_mask |= BIT(port);
 	}
 
 	/* Block from non-cpu bridge ports ... */
-	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
-		struct yt921x_port *pp = &priv->ports[port];
-		struct dsa_port *dp = dsa_to_port(ds, port);
+	dsa_switch_for_each_user_port(dp, ds) {
+		int port = dp->index;
 		u32 lag_mask;
 
+		if (!(ports_mask & BIT(port)))
+			continue;
+
 		lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);
 
 		/* to non-bridge ports */
 		ctrl = ~ports_mask;
 		/* to isolated ports when isolated */
-		if (pp->isolated)
+		if (isolated_mask & BIT(port))
 			ctrl |= isolated_mask;
 		/* to itself (or LAG members) when non-hairpin */
-		if (!pp->hairpin)
+		if (!(hairpin_mask & BIT(port)))
 			ctrl |= lag_mask;
 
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
@@ -1378,6 +1457,19 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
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
@@ -1394,7 +1486,7 @@ static int yt921x_bridge_leave(struct yt921x_priv *priv, int port)
 }
 
 static int
-yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
+yt921x_bridge_join(struct yt921x_priv *priv, int port)
 {
 	int res;
 
@@ -1402,7 +1494,7 @@ yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
 	if (res)
 		return res;
 
-	res = yt921x_bridge(priv, ports_mask);
+	res = yt921x_isolation_refresh(priv, BIT(port), true);
 	if (res)
 		return res;
 
@@ -1413,8 +1505,6 @@ static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 		    struct switchdev_brport_flags flags)
 {
-	struct yt921x_port *pp = &priv->ports[port];
-	bool do_flush;
 	u32 mask;
 	int res;
 
@@ -1434,30 +1524,10 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 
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
@@ -1518,25 +1588,13 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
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

