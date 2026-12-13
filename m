Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155125;
	b=dsoFdFfKmAcb97UO2kCgtOrk90+l8NmJOg0t6HiUlX9TdLdIY2AqaIEE+HGl9Z47iQj1
	 LNXqLPrIuxTt8Xevqfx3eAqnXwczAfpHtlmBSy49AQhhQAZJv0gJxmHaVOjY/f7T/KCcm
	 LySRC91d0TniOGPPGnIRbO5brwzwviYQyC7VeMCY3LEuT1TkBpZCpiN2H89NoJx7YLayz
	 n7X9+DXuFY3+aTtPZY4S+1OG0GhabdvEI0gz2QU7hpOM4VJnyhZUNQggnIWa2a3UxaN4I
	 2FCCvTS9S0BFlY4w3bMqIiJhn5i7Mzv4Lujdxfr/HzAF0LsoaTPWR88dXDw8KWKBkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u4aFyw4NXblc/W4HeUUxTyBSotm+4B8I3EWwmPrhlpE=;
	b=ydQJDI1i1uNirYmuGAxigbuGdeilF/061r9mjPRKA/7dwu2jrEWwEv194lOtSvON4ukx
	 42n5XrRgpudwiNTQEtqdzAUTruQs+r+oyS+gYcQcN6I05dIobN9tlpc4XDUh8TZo2k93O
	 oNY782xSYGCiYGGImkGR61gCYD3y/bbG63wdwIYazVctB/gQFhgQf52JyRFkMvjdqvgwL
	 6gGRERF4oaNHN2TTyIxrZAip4AHjlLbKDtgsVZInK8UMT+B3DRQkirIn14rC9rrPd6u5F
	 v9N0I8/sW75UipTcMmR1gP6NLMgpwaNUClJRY8d/XZb/P81neZJZjX7JDYdhFmbB+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qwGs6NHt;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFAB606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qwGs6NHt
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so4057a91.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155124; x=1797759924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4aFyw4NXblc/W4HeUUxTyBSotm+4B8I3EWwmPrhlpE=;
        b=qwGs6NHtAdXkI14Sw861tnhDDpIA51OBUvxIwDogKCkt+5hV7KC6yOJCcGdMO2/QGs
         N1l5NOH7Uva8+HGVJpnSVSAUIhIHFW4jsCrV5pJM6bQV/cz0Mgxd67JFMrJ2oI39wxLV
         yg8qTITko0CPT5flDTowJsCMPxR9C2bSa4aYjGfdE3cx1JusHy2fWk354iKO7pK1j6Yy
         e9kzECgUE2ZJJKqvZMhne4ms8dn1dI4mm22dg0050C5ovHwvTydYvtF7YABqQpRMUPhr
         Ru325XkShhX5lb6S0k3BUk/UCqMLXqzveNLAPfXDMss8ltYUndbwMk/9S8O2gLCnybdw
         zF0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155124; x=1797759924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4aFyw4NXblc/W4HeUUxTyBSotm+4B8I3EWwmPrhlpE=;
        b=QVYCmqqnZ249R1yLFvTTN+mGyaFpa8iCWQ5pd74SozPmLXXaAjttv7nust4ry2Bjkw
         ZV83PJzGvc6srgRNXZuKBsjctyO+thtUAE8z/Rx96FXSN3R6RZIHKrStFxgO+JfW3Q5l
         MX4CAqVPrwVp1hm/15MgAJX17x2R72UrNB1ENJ9b9ecakr+4Zlelaw+v10ptCaJZvrC7
         lXcvKZhiycvIFLn+hB2VMe974WhP7X7cFC2eUqrYowxqPMCa1MB7RJL3Sbk1bkEKLPze
         /41r/geo6heY6uQ/ZpvAMsHjnOyavyCs9LSE5WPmioexZo7N/Jt5+SIfhMJWmHc9SmC2
         7eTw==
X-Gm-Message-State: AB4q+uELP00CrH/ruCp6+sDY3kF5WQPdZY15h/cWMM0OunubrLYc1vwo
	XvUIdaxJ80LFqmLyNhL/saSVibTb+zukHRFWsKyvXVwUS0hLMsLWuBg63bsjow==
X-Gm-Gg: AZFdTZfihQyx37nOAuOsd3akobj9HQH+0yzhFGaMpVUbZm2KlQRpEvyA6lEd/9X+0d0
	JxFbuupn9v3+C8A/FMuleZdLF2SIkaFlm+0fogxYL5RndEuAdrKXOWAFVH/oZX5vabkJp/dWybX
	glVWRWr+4yOqBQe3vCQo6VGbym8FaBPdr5BCh2I5ZPA+EY6gvp8Y7rFOhoyfyfGQRjli+bKSu5N
	ehXpCZtSdUJMq1qPPJ/gT/E+dtuMiEfCmAU+C/kyR/5PGaUGctta95HSHfs3m3RteT9OpFox8pU
	yY0bJbRpgCdzKMYRb8rzrxWWwfYp7C0XHP8Fmyr8UWWApp1NYH9y7rh/nqmR5UfCkZ61lHr2p2e
	cTs3ZqeG4uCiASv+lYQ7Rfkr+sxbNQ4SrczaulqL9vfHaSPiuMewQseK8CVnzQ7USPoeWIm2/QK
	MPHsXKHhs4DDrO2Ep6X7ZfTzIKzleW/V3BMvBILpC3iAliyjkNAtVFLDy1j3YdnzO1mKDkF/7gf
	5npnEGQyn+WTwmx4kgWU/ecoMeEDWxr0Zmj9xFQIo+DEbBofoc8jVwppBOCxHYZyAvSjVq6j3Ob
	nurN3qsUUd4IF8wR0I5Abrm145BY4sPYNW2PD6YAMo5j6HKdiqReCvHc1IIqO/+sZnU1/LyJm97
	Gwg==
X-Received: by 2002:a17:90b:58f0:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b8e9fed799mr1950763a91.26.1797155123933;
        Sun, 13 Dec 2026 01:45:23 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm11482150a91.6.2026.12.13.01.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:23 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 4/6] net: dsa: motorcomm: Derive port isolation masks on the fly
Date: Sun, 13 Dec 2026 17:44:37 +0800
Message-ID: <20261213094446.1963274-5-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213094446.1963274-1-mmyangfl@gmail.com>
References: <20261213094446.1963274-1-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/chip.c | 163 ++++++++++++++++++++-----------
 drivers/net/dsa/motorcomm/chip.h |   4 -
 2 files changed, 108 insertions(+), 59 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index a8b85005a430..ccd364f4f883 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1335,29 +1335,36 @@ dsa_lag_ports(struct dsa_switch *ds, const struct dsa_lag *lag)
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
 	struct dsa_port *dp;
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
 
-		if (pp->isolated)
+		if (!(ports_mask & BIT(port)))
+			continue;
+
+		brport = dsa_port_to_bridge_port(dp);
+
+		if (br_port_flag_is_set(brport, BR_ISOLATED))
 			isolated_mask |= BIT(port);
+		if (br_port_flag_is_set(brport, BR_HAIRPIN_MODE))
+			hairpin_mask |= BIT(port);
 	}
 
-	dp = dsa_to_port(ds, port);
-
 	/* Block from non-cpu bridge ports ... */
-	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
-		struct yt921x_port *pp = &priv->ports[port];
+	dsa_switch_for_each_user_port(dp, ds) {
+		int port = dp->index;
 		u32 lag_mask;
 
 		lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);
@@ -1365,14 +1372,81 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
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
@@ -1380,6 +1454,19 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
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
@@ -1396,7 +1483,7 @@ static int yt921x_bridge_leave(struct yt921x_priv *priv, int port)
 }
 
 static int
-yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
+yt921x_bridge_join(struct yt921x_priv *priv, int port)
 {
 	int res;
 
@@ -1404,7 +1491,7 @@ yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
 	if (res)
 		return res;
 
-	res = yt921x_bridge(priv, ports_mask);
+	res = yt921x_isolation_refresh(priv, BIT(port), true);
 	if (res)
 		return res;
 
@@ -1415,8 +1502,6 @@ static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 		    struct switchdev_brport_flags flags)
 {
-	struct yt921x_port *pp = &priv->ports[port];
-	bool do_flush;
 	u32 mask;
 	int res;
 
@@ -1436,30 +1521,10 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 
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
@@ -1520,25 +1585,13 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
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

