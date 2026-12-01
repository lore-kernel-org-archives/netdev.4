Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112959;
	b=Xs6V3I0Jf3lBnJ7NZUfiZo4CeQG+Sn9TEcmFOloLV+jRlVW/+2mqKsTMyw/7NUBUvggy
	 ufMId1bRGMZ8vinoUK5frHlnkuDmNrBlXU5y5v5Eb38IUmHRhigm/b0KVrbHZ+OOJ/AC8
	 bq7XlB9kw9nme4rkM/yHP+PKh9ODcGVrRq/WVEYuQffr02wy6s9mPOzxxoEPWvIy0nnep
	 5u8AI2SIUMf/L1pnK6UVgl7rBAh4irZYQKhgRBNoYCp+7XtP8NaEfYzWxeAzH2LK6VUWL
	 hLMZxZXfg1ZoXy+u3jQ+HVGGe9jzwm7IVCRjUkSDrQZUmGVJwfeslJoFzd0NRL83Bug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=po6p6TpM+BdPvTNoFrw2dblcUTV7CFkvzG2tA0OgKpE=;
	b=MYo9tv0+mchUvvrxpD/fB8yhwO0QosNls7DJpSA/JgGkBXguiwcLgkx2OUK01gITYfem
	 UAfdi6VFXUypgnx8l+Z4y2syV9PvMM8+cJno/gTSZF+ksyMe/q6tDTY4RtfVGob5YKDId
	 ngAIgm14yqOPy64ejia0xMtTjMAe3T1X44huAYtimC9U4Zcc7yUZBNfsaU+7oDRB8lNzq
	 o43gmSjyeNGfDWT8lW9k46CRPodmstJ3/izjOphSlY+dg6+JIGKZVwc5PANEMil47hOJo
	 c1KRF/oJqeScjmq99GPbDXQ4woZpn6s7fMbMKOw4+D9oX61mTZSnvUMaElTRwwVEKqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1GyOPSU;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDD5606A334
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDD5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1GyOPSU
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so2803441a91.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112958; x=1796717758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=po6p6TpM+BdPvTNoFrw2dblcUTV7CFkvzG2tA0OgKpE=;
        b=O1GyOPSU+F2eVoFammV/oeXX+O0lUhNZq8CWV4tKzTSjCl/F9iR8VaZjznw/qUTEWY
         vx/LKWf1bsI3ld7TvRf+7CU8TmrWMBrnD3baAGrhLD+vub/UyJ/jtQ0yvUqylS0rrFX6
         2plMlPg7pzTYVMmFlI0o03OsL1x165DQFmNJ3BqhRckxrzw4iDs/hUdhSakX9LmcvYmc
         yaqBJIoWqxKKrKG72ueyFikmCyfW2kW8spmppKLoyM8gmw4J+tc8pg9in2szCyVZIpsP
         ett++uAUWcbxTEf61aHgeuExttmKGvejy5aRSE/QqFYtetthsQH6IHFnHDuMTlPpddJE
         WKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112958; x=1796717758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=po6p6TpM+BdPvTNoFrw2dblcUTV7CFkvzG2tA0OgKpE=;
        b=ddnQqn9839mT0wBkPoip267Z4T0lSXsCtFI5ciipg+eXxh74+p6daDGpDqiF4n+VU6
         lEKASCYdzbASXFpil2Cty1sb6/Yrb48e9maz57TlJ7O8SLEwId6cSUmcArRX+UM1YYI6
         qVHxJODmwjOyxhnY2R8K66QvoyCVlCIp9zp3h5yOuF3sW0is+i7tCBEpVe6RFKEQSTWn
         yEO40yZgYdyY228ynjG+JTP7vvnodtgHK0wVcWr+FDiSPhokWr6TtcWf0SoY2sHeQhMh
         G1AtUsjSdcAByKLEXP4yKO52WDdC289IlMrqkj1WNVc9V74b12mJeFbZFYGNPpVCJGv8
         GjZg==
X-Gm-Message-State: APuU4Z8g+5lNh9TqJeagUr7y86CuR2PfOB9vm4cd8r7lMwq7PUhCO0Vw
	kDuLUAFJDx6VCUUno2IgA+yONd5ZW8YIN/dsN9f0HPYr5iiQOsib33zjcHZTZpLc
X-Gm-Gg: AZFdTZee22BD6ZnOMrCAWFxjJttvRsvi+03TgsXP1jnWuVuSL9bPUL5oIGoevKydUQj
	JXb7CmKIbCM8jKxMEFRK3akzoK1j1CY7y2APwv4vYBFmuT+E0f4+KaJE1JAdbNt8H8hccH7l0Pv
	cUsCmUDwk7UU5yL351HoMWVpA4fSgKIK+Qvj+EV/InGgFOryo3zwugBrblblC9XbNob9Cx7+pDb
	MdFZBCdM5HUaFf9ik7gGf78SGgPbLjsxQLgI3KOz6E4HhbhoGAfBZ6co/S6emO3yG5zlJhN2S36
	KrCeafmr5K8wh+mNAt4LQ6Tmm7woahCyP5a3ovBGoyL8OtO7vCOZYyiBZUKI+k7rl+rkC/zwTGW
	yPoTsfeWhJMYtymPhaGj+oB7izcwhGidaGbD5S3UFMt+4kiw3W+2asjJGRaM3okNYkB83S8z3RD
	YHxnoUyyd82VPQVqW9sebBG389nJBCVmoo6qGqRiDJuIiZPWcc40BYC7cEJAu1dMtLNDfDHWBVt
	TcS+9gtzxRNMzad3OGJKXCaoF+OKdCobtn2PDyWmf6fPGsntoiaDRYW7gkVYujvFMdowiVKnu+j
	LG9coLyfbUI8tbkUULXkTV67uIE0DOIVfLuukCijbk7Ghmx9rkfRAHA=
X-Received: by 2002:a17:90b:2792:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b41cb0c476mr31945725a91.49.1796112957457;
        Tue, 01 Dec 2026 00:15:57 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58456434a91.3.2026.12.01.00.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:15:57 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v3 2/5] net: dsa: motorcomm: Cache port isolation masks
Date: Tue,  1 Dec 2026 16:14:53 +0800
Message-ID: <20261201081459.2104904-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201081459.2104904-1-mmyangfl@gmail.com>
References: <20261201081459.2104904-1-mmyangfl@gmail.com>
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
required. However, the bridge core invokes .port_pre_bridge_flags()
synchronously in an atomic context, and userspace already sees such
changes applied before .port_bridge_flags() is called, causing the stale
snapshot to be used before the deferred call.

Calculate first, so that part can be made atomic, then apply later.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 90 ++++++++++++++++++--------------
 drivers/net/dsa/motorcomm/chip.h |  4 ++
 2 files changed, 56 insertions(+), 38 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 49c9055c7512..6c6a87207bd5 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1256,12 +1256,14 @@ yt921x_dsa_port_vlan_add(struct dsa_switch *ds, int port,
 
 static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
 {
+	struct yt921x_port *pp = &priv->ports[port];
 	struct dsa_switch *ds = &priv->ds;
 	u32 mask;
 	u32 ctrl;
 	int res;
 
 	ctrl = ~dsa_cpu_ports(ds);
+	pp->isolation_mask = ctrl;
 	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
 	if (res)
 		return res;
@@ -1300,35 +1302,22 @@ static int yt921x_userport_bridge(struct yt921x_priv *priv, int port)
 	return 0;
 }
 
-static int yt921x_isolate(struct yt921x_priv *priv, int port)
+static void yt921x_isolation_calc_standalone(struct yt921x_priv *priv, int port)
 {
-	u32 mask;
-	int res;
-
-	mask = BIT(port);
-	for (int i = 0; i < YT921X_PORT_NUM; i++) {
-		if (dsa_is_cpu_port(&priv->ds, i) || i == port)
-			continue;
-
-		res = yt921x_reg_set_bits(priv, YT921X_PORTn_ISOLATION(i),
-					  mask);
-		if (res)
-			return res;
-	}
-
-	return 0;
+	for (int i = 0; i < YT921X_PORT_NUM; i++)
+		priv->ports[i].isolation_mask |= BIT(port);
 }
 
 /* Make sure to include the CPU port in ports_mask, or your bridge will
  * not have it.
  */
-static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
+static void
+yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask)
 {
 	unsigned long targets_mask = ports_mask & ~dsa_cpu_ports(&priv->ds);
 	u32 isolated_mask;
 	u32 ctrl;
 	int port;
-	int res;
 
 	isolated_mask = 0;
 	for_each_set_bit(port, &targets_mask, YT921X_PORT_NUM) {
@@ -1353,11 +1342,21 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 		else
 			ctrl &= ~BIT(port);
 
-		res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port),
-				       ctrl);
-		if (res)
-			return res;
+		pp->isolation_mask = ctrl;
 	}
+}
+
+static int yt921x_isolation_commit(struct yt921x_priv *priv, u16 ports_mask)
+{
+	int res;
+
+	for (int i = 0; i < YT921X_PORT_NUM; i++)
+		if (BIT(i) & ports_mask) {
+			res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(i),
+					       priv->ports[i].isolation_mask);
+			if (res)
+				return res;
+		}
 
 	return 0;
 }
@@ -1370,7 +1369,8 @@ static int yt921x_bridge_leave(struct yt921x_priv *priv, int port)
 	if (res)
 		return res;
 
-	res = yt921x_isolate(priv, port);
+	yt921x_isolation_calc_standalone(priv, port);
+	res = yt921x_isolation_commit(priv, ~0);
 	if (res)
 		return res;
 
@@ -1386,7 +1386,8 @@ yt921x_bridge_join(struct yt921x_priv *priv, int port, u16 ports_mask)
 	if (res)
 		return res;
 
-	res = yt921x_bridge(priv, ports_mask);
+	yt921x_isolation_calc_bridge(priv, ports_mask);
+	res = yt921x_isolation_commit(priv, ports_mask);
 	if (res)
 		return res;
 
@@ -1397,8 +1398,6 @@ static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 		    struct switchdev_brport_flags flags)
 {
-	struct yt921x_port *pp = &priv->ports[port];
-	bool do_flush;
 	u32 mask;
 	int res;
 
@@ -1418,16 +1417,7 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 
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
+	if ((flags.mask & BR_HAIRPIN_MODE) || (flags.mask & BR_ISOLATED)) {
 		struct dsa_switch *ds = &priv->ds;
 		struct dsa_port *dp = dsa_to_port(ds, port);
 		struct net_device *bdev;
@@ -1437,8 +1427,7 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 			u32 ports_mask;
 
 			ports_mask = dsa_bridge_ports(ds, bdev);
-			ports_mask |= dsa_cpu_ports(ds);
-			res = yt921x_bridge(priv, ports_mask);
+			res = yt921x_isolation_commit(priv, ports_mask);
 			if (res)
 				return res;
 		}
@@ -1452,9 +1441,32 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
 				 struct switchdev_brport_flags flags,
 				 struct netlink_ext_ack *extack)
 {
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct yt921x_port *pp = &priv->ports[port];
+
 	if (flags.mask & ~(BR_HAIRPIN_MODE | BR_LEARNING | BR_FLOOD |
 			   BR_MCAST_FLOOD | BR_ISOLATED))
 		return -EINVAL;
+
+	if ((flags.mask & BR_HAIRPIN_MODE) || (flags.mask & BR_ISOLATED)) {
+		struct dsa_port *dp = dsa_to_port(ds, port);
+		struct net_device *bdev;
+
+		if (flags.mask & BR_HAIRPIN_MODE)
+			pp->hairpin = flags.val & BR_HAIRPIN_MODE;
+		if (flags.mask & BR_ISOLATED)
+			pp->isolated = flags.val & BR_ISOLATED;
+
+		bdev = dsa_port_bridge_dev_get(dp);
+		if (bdev) {
+			u32 ports_mask;
+
+			ports_mask = dsa_bridge_ports(ds, bdev);
+			ports_mask |= dsa_cpu_ports(ds);
+			yt921x_isolation_calc_bridge(priv, ports_mask);
+		}
+	}
+
 	return 0;
 }
 
@@ -2046,6 +2058,7 @@ yt921x_dsa_phylink_get_caps(struct dsa_switch *ds, int port,
 
 static int yt921x_port_setup(struct yt921x_priv *priv, int port)
 {
+	struct yt921x_port *pp = &priv->ports[port];
 	struct dsa_switch *ds = &priv->ds;
 	u32 ctrl;
 	int res;
@@ -2067,6 +2080,7 @@ static int yt921x_port_setup(struct yt921x_priv *priv, int port)
 		 * without tag).
 		 */
 		ctrl = ~(u32)0;
+		pp->isolation_mask = ctrl;
 		res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port),
 				       ctrl);
 		if (res)
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index d5ed580f8a78..203371888c45 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -457,11 +457,15 @@ struct yt921x_port {
 	bool serdes:1;
 	/* Link from in-band status (PHYLINK_PCS_NEG_INBAND) */
 	bool inband:1;
+	bool:0;
+
 	/* BR_HAIRPIN_MODE */
 	bool hairpin:1;
 	/* BR_ISOLATED */
 	bool isolated:1;
 
+	u16 isolation_mask;
+
 	unsigned short acl_cnt;
 
 #if IS_ENABLED(CONFIG_NET_DSA_YT921X_LEDS)
-- 
2.53.0

