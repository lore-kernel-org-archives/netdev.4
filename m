Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379200;
	b=CMKDeIUog+jNGtVNgYgS8R6u44rPsHAML5dVX/2kQJqtA4TsW6VDIf4xWL0zXjl/Xqsi
	 EmYqZAPRwqvMqN0SSvrueDT2/JF2K9gTteqL0YLJRJZGZchZIPLS00vJgTMElBPwHk+jA
	 aoyyvAQG6S2iE3HWrlz4S7+GP8trJpAhluW/6ZmxDLVdgu0A5UeKdOUpFMI/OwyshewPq
	 zGlxqgiph2qO6cP7N2BUYhArKS55rcmH80M3B4XcYcuJNL2LKGNjFHMKqFCVyVgUK/Nu8
	 +62bEYAF6rIiq+x3UgpN5vnpi5ED3nF9+yYY7CQlp1MIzh6i2ImMTnyIhlhgmJjyyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zsk/jzcEZsmW2dfCMpJj2wp1VhaGd4n5zK19AEnkaFM=;
	b=dmKoS3JiooerQtYWMbrPGAfK/YN5rlkGkYFxvihIUwR+A3TH5SJ2RtqzFPySmRFAlNh6
	 sSiw4Sw0hGdd3tqOOAe+iFoRmXBQW2iHoa7oUooIYWYJv5RLS1pxZyWpXdjVtgV/Scjqu
	 tykGeikrsnzqAjnBTbMkIDb+a2ar46lQmDyy3OvliBfC6nVEmX5qb0W4ShEoyzpA0Mmpr
	 k9my24Y3hjc2AfZmKNFZwX4446/Z6JsNE2KLEJ9ek5V4JU9RxoRbzi0bgqgb3LLueed2m
	 JBvGdWQYukKx6ZSpVFD/g9Q7OwHgfECqeimiO/45RjhPKqy3sSGeflt4soG6b8c1AqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGOcMlGZ;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7817F606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7817F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGOcMlGZ
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so502728a91.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379200; x=1796984000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zsk/jzcEZsmW2dfCMpJj2wp1VhaGd4n5zK19AEnkaFM=;
        b=jGOcMlGZ7frTrTja0UWKTWKjSz0kOOQJCZhNffMXLijFgj1tLGsdXmXCl1iTNMsXrO
         vGYTbQ5SyrhqrxMWuT5hTim8yo47hRq/Z6LGwr60DW3sBjk6EmvMiWcSXHdsLlsZP9sD
         6zKu2H/g8uiUeM6o2o4kq6Cp97HwVy8G3ir56b+in7qujPs83IT2RKikn0w38F8f9FI4
         S/0pzgx/8jFo/FWydX2MZ9ZcKFBhfDJbvwJ70D4qQv1sxS5KHvmxMAv+HtxXL3jnfmjt
         dgKTuVjcPgs2bxTGgDqvbDX+j+xylhKeMaSQMJ2RIhG/T7eYj5GZ0utCEMhMbtjub9lG
         4eaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379200; x=1796984000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zsk/jzcEZsmW2dfCMpJj2wp1VhaGd4n5zK19AEnkaFM=;
        b=rvfRiV7WXDbm5y5sN/A9JZp08lc71Ccv3GqOFXxQo7TqyUP1Y8KxlaEc8BaZfwW4hJ
         klNlwu758oblYodRFfKxofXCxFvOl3ZUu7A5Z6FmmuXbF6A3/ggGP1pKNKrG8HT5ftzt
         D+py+4eug8G5xvFU3q+Pn7XHd2kzE1SGrupr9QDpmASE3SpJbo1dtOcMkjaJeUN0O0Df
         G/ZRqD1Brgh4aLRIxMq9MRnfErEcVis194NQp8EPC4Fj2wOf0KuVkHhiXJOyFFREPgjS
         U0nOKiXtrIjUbLC02Zx4cjIWK4ILe08L7+6cCUDBMQ9sxyZQjjv2cO7RhmVVCQkSfxxU
         oOHQ==
X-Gm-Message-State: APuU4Z9gly5/vCPF4UDqebqZhB1hO8FRvHOI6TEvfgmzHYgYZa0x7lkQ
	CRGg9ob6zoDiodYlSZc3XFb2wTo9iqzh2UaqmvbfW2rgusD9P3+XThggsD4qsA==
X-Gm-Gg: AZFdTZdrSyAXNYeHJvtV5AobUZxntJvW7PNRbIJVVzaCaSS2VrDPrZxZx3xNDNY9Suw
	RJtkB2uKpQM3uThEKrgIr7kYuovTnzQ07pMnSXJZYJlya6Jsfv6Quj9QyfC7gQMdo65mxZ9id6k
	YtDrI5gLfPN3IbWzmoXJsYWxrUHKfPLY4w9yCfGOD4l4IgBA2oblnE10TzcKYTjH5Y546RS88Dp
	ayh/cQKF8ACw+mqeNCs4t5elSZttLNGw4hjBHUQuPMRB/0oifLNPF6SsTvk5XXgUE3Wq0D8lvQg
	UWz/Nl9EEFu0XPsOSFfXAnafuXbpcGHrHPCGD+e6IHzpo0l8tUJ0Mh62Zgxs2EUJgdo0LcbKLos
	d0tLyIuJPb66cpAiEOSEHPgeuzdRQg1KJPSchF3CZbC0+rNngfW6hU5sWW/jnKD6fOLwmaCeUz8
	DWSI6nSPEOQQaHAJWFyHZ74NZLO8T44WHepjves+C1NMIsYUUyOaz1lofH+XVvyiQ/VuDG9gmst
	GC9w8E/Tm0XrjK/L7jjWpv9J9Qv/KFm5XrYbBWhGy1CQYbEL/9pdTaw/L1IobvHl0Hv67Nnn0TY
	M7YLsCipFb4T7v1zdPIdGhyvWQ5ZolYOsoCTeqqFTh1+kxwiZZsHufo=
X-Received: by 2002:a17:90b:4fd1:b0:3b5:dd3e:91cd with SMTP id 98e67ed59e1d1-3b5e064f5fdmr1341073a91.41.1796379199737;
        Fri, 04 Dec 2026 02:13:19 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76c0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm3155195a91.14.2026.12.04.02.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:13:19 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 3/6] net: dsa: motorcomm: Derive port isolation masks on the fly
Date: Fri,  4 Dec 2026 18:12:54 +0800
Message-ID: <20261204101300.3680838-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204101300.3680838-1-mmyangfl@gmail.com>
References: <20261204101300.3680838-1-mmyangfl@gmail.com>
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

Introduce a helper to derive such mask on the fly, and remove local
cache for port flags.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 158 ++++++++++++++++++++-----------
 drivers/net/dsa/motorcomm/chip.h |   4 -
 2 files changed, 105 insertions(+), 57 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 6e57c9262c68..567ce8716acd 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1322,39 +1322,112 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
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
+	struct net_device *brport;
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
+yt921x_isolation_calc_ports(struct yt921x_priv *priv, u16 *ports_maskp,
+			    u16 *isolation_masks)
+{
+	struct dsa_switch *ds = &priv->ds;
+	struct net_device *bdev;
+	struct dsa_port *dp;
+	u32 cpu_ports_mask;
+	u32 targets_mask;
+
+	cpu_ports_mask = dsa_cpu_ports(ds);
+	targets_mask = *ports_maskp & ~cpu_ports_mask;
+	if (!targets_mask)
+		return;
+
+	dsa_switch_for_each_user_port(dp, ds) {
+		u32 bridge_ports_mask;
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
+			bridge_ports_mask = dsa_bridge_ports(ds, bdev);
+			yt921x_isolation_calc_bridge(priv,
+						     bridge_ports_mask |
+						     cpu_ports_mask,
+						     isolation_masks);
+			targets_mask &= ~bridge_ports_mask;
+			*ports_maskp |= bridge_ports_mask;
+		}
+
+		if (!targets_mask)
+			break;
+	}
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
@@ -1362,6 +1435,19 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 	return 0;
 }
 
+static int
+yt921x_isolation_refresh(struct yt921x_priv *priv, u16 ports_mask,
+			 bool also_bridge)
+{
+	u16 isolation_masks[YT921X_PORT_NUM];
+	u16 targets_mask = ports_mask;
+
+	yt921x_isolation_calc_ports(priv, &targets_mask, isolation_masks);
+	return yt921x_isolation_commit(priv,
+				       also_bridge ? targets_mask : ports_mask,
+				       isolation_masks);
+}
+
 static int yt921x_bridge_leave(struct yt921x_priv *priv, int port)
 {
 	int res;
@@ -1378,7 +1464,7 @@ static int yt921x_bridge_leave(struct yt921x_priv *priv, int port)
 }
 
 static int
-yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
+yt921x_bridge_join(struct yt921x_priv *priv, int port)
 {
 	int res;
 
@@ -1386,7 +1472,7 @@ yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
 	if (res)
 		return res;
 
-	res = yt921x_bridge(priv, ports_mask);
+	res = yt921x_isolation_refresh(priv, BIT(port), true);
 	if (res)
 		return res;
 
@@ -1397,8 +1483,6 @@ static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 		    struct switchdev_brport_flags flags)
 {
-	struct yt921x_port *pp = &priv->ports[port];
-	bool do_flush;
 	u32 mask;
 	int res;
 
@@ -1418,30 +1502,10 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 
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
@@ -1502,25 +1566,13 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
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

