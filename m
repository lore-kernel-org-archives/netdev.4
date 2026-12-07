Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610261;
	b=X3Y8P5ZkBCjXUeojcfa/LSC4Zr9YOjwJZhA/O3VJmClVeGtnDI5gCwGN53Xe37EEsTwB
	 KaiQlESd4C3NE5EsdJsqyqMEl0bwxzuL1Vxaoq72AmwkSz+dXhYV0syQt3qy2z893Vlxt
	 iI2/sW6efP2LMYyqZnw4LhS0LqXU+Z9DA1LTvR4b2WjB1vGC9zH5wvAlm9G4/jeOtNZkQ
	 jBpEiguOIx8RrC+p2x/OQBakgoacEDUyHNdpf+cG716/Dr/aUqUJ/KP2XfcsNyib8trsZ
	 Jb5mYRBbBJapux5h8oapoB7pkZHYNwJnVupRbg1u2vLY4M+0leCkdcpGn0WPXZ82K3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AR+3NqZrNNmxw7FW3VUHUxReS6bYldnKXkDoFzHK+w0=;
	b=tfmSoTekCmkzQUk0nAuMyZr4O1uYEHsDmeVEwvgGdSzyaPIckkpXdE44ynOY/gcYJLzN
	 XqqBaoJ00kOK2d9FeVhC8BDzfIT3yoMCdlIcS6mTo8jF/YhH7BeK0KiCqd82fLTQGSb59
	 4LrwXCrnYEqpdtGUZ/JkEqFKZZaxw/8oQkd3A0Ly6gLBleF5ZZpC86OraCAcUiU2FT1bc
	 89VchVEAAScEUTs+sb3+MN+BYjZ3bOfn5/6k7GwDsJ5ztREfj3DyOSVYNeR8+rkUMEFRE
	 MmhAs8Pq5qLpfnz0tbzZ68GXI1dgNUPA1Jo7ky1H3M/u02n7kauziZ7POeKOxhipc9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bN7dRrVT;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21708606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21708606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bN7dRrVT
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f046b0adc0so18508745ad.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610260; x=1797215060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR+3NqZrNNmxw7FW3VUHUxReS6bYldnKXkDoFzHK+w0=;
        b=bN7dRrVTRHZ8OP1KBsOb/92Eelgncl7MCrFPSGhfGbpBh8b+i8MAwr4lsVSZPkbVA/
         NCxdpeaMYA/IRjVxekUZqRFq27orRUscf7xp8vNZtbpT4fzmOaxcez9z8eewthJfDYls
         woye0duZpToBcKwo2cjN9KcZv+uuZPJYr0K6tfRdCHX9vjNH37jSNyHSz/9fhzAx9LmK
         nkEfAulyAHT6vG112HIrUvaX1x+bYw9fjN2dkMdHaeyKfervWFJItElQhA9KMZRu5JI8
         25zGTDw0oOrUo1KeqiVkJ9o5ZBfq2044TUGMFpysB6GnIUnYRy7J/O/nUGnY9M9id/RD
         jbXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610260; x=1797215060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR+3NqZrNNmxw7FW3VUHUxReS6bYldnKXkDoFzHK+w0=;
        b=M7DaGwwOWQI6TEnRp1ChYfrYROYiVzGmrdA6B/Qz36QyBnjJKrE2ZZIeRY/gl5mrr5
         fbLJypVLDrFQfhV0ucH1j+2qVYvsOk3zceWSU1ifvvqcK4vxwafKTFZSo2HOiEclErK+
         2YmcJZqtHCnt81rWkWtgRiMN566nR1dID9ddk/kFYHG4yH1NvtkEXk/euAo71KkAYmkk
         yNoj/fKrZDG6lQsVY6naPFoFm3YoEG9F2q+Yr70r0RP8hRSmXGmvoUF/cVjfJP1vznGa
         OD0nlQn7l7CgS4A2cVmpcP8vJFuA9DkJd52zrPkN/9cs8xHjEuVzhvR7e5a2dg0dmN8C
         6Zsw==
X-Gm-Message-State: AB4q+uHmGfV8ZWL0zDJw/GQBQBUCPzufF8doUiVCjjMIChAqVyQKwKYY
	HEEOdlb+e+rsGE0LdrgL9m9InJLF+uh8voNW+EmB8H7LcNCyQuL0hknxOsjx6wB7
X-Gm-Gg: AZFdTZcW+sxwtKD6CRAvkCjwxPqW9XBtoLb2GpgB6LrnDttq5fqxUCGVBIX4icS3TpN
	+ncquJGrHiWq83zVBPoMq6gh/Wl/zJr4B32iYqX7W+0FaYAPTJW9bQFZJAgl+O4jBPdJvfNWOQW
	DHjFo/pCVBfwb669BLo4RWH3iHDfZOcitCPwpIWcFTgY0qf6jHvfEsFmYfL32l/HCzIjvAvuVHY
	krw/BIGX82QDjQKu87g9cckYsgRZlGPplGDL6aFORd+XxFgUAY6R0phj5BOcdE9Er7hplDVaQ5r
	WY0qG5KBee2lRTCLlgbuJsp6T52vfdAt4ryDmRuDNkzXXlmQUdxeo+9Pfq4JPnKVL9GNazBATsy
	AOnxzJ8blnpLWqfCiMHjrISLxGin7wukB6xzBG9zL6LSJ8PMbGwGFVsfJLQXHyFHyyC7tWkb/k3
	UrZYU6hDbeRh37Xz8HpYbXugJ3kOBDXkzgIU20yZVWP9hSPu8zE104vAeYoIV2HDRG7aLjI/l/c
	w4RF5aaZbZCpSmPbPT+U8y32c60BGy74usQP2BH42IZWq4z8e71d28JqiK+jbsjnc9QDcWL8iB3
	WkKyRPE/lUW9xqZaAzvD4qjsR3AeqEq+W7kaEj0gmsWtqpRtPTSVU2I=
X-Received: by 2002:a17:903:2f04:b0:2f0:2aca:6795 with SMTP id d9443c01a7336-2f1ba16b9cdmr77489565ad.18.1796610260029;
        Sun, 06 Dec 2026 18:24:20 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0e3sm40003505ad.33.2026.12.06.18.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:19 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v6 3/7] net: dsa: motorcomm: Derive port isolation masks on the fly
Date: Mon,  7 Dec 2026 10:23:52 +0800
Message-ID: <20261207022358.37700-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207022358.37700-1-mmyangfl@gmail.com>
References: <20261207022358.37700-1-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/chip.c | 166 +++++++++++++++++++++----------
 drivers/net/dsa/motorcomm/chip.h |   4 -
 2 files changed, 113 insertions(+), 57 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 6e57c9262c68..b15c1b821087 100644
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
+	u32 ports_mask = *ports_maskp;
+	struct net_device *bdev;
+	struct dsa_port *dp;
+	u32 cpu_ports_mask;
+	u32 targets_mask;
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

