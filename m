Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379195;
	b=4Ngoiuj9//UguWF6c6r2y46aP7wsfQqPwbd3YFTS1BwfWA3/9s9jOMo/jW+uXMhc+qHw
	 Nin8tYrIuJEoT/NoFd8eVKyloffDDiba+8PYSS/NcSHIKOhccMoQZ4H+bkP8h6uzrUCIC
	 7YcRjm9kvRKghbNIxq4B97gjKsZfEJsSBXIxpk+T8MZjHHTy1ij7W2hHVl608ZEeK42ly
	 BsE59apYiRVmlRk0q2d2Gk5AX7XzMmXo2VDZbUwhUlwpJQUyLzeI/18f0u3qSIMfBcNXy
	 ZPt8xYfZVldPiJSPrAd+panJDj2VA7G6zMK2YEWqoLZC/uDbNMoC9l+l1xr/NOZLFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
	b=kVOGKRrtevS5RownI5imWniUTEQPTwwjdyRjn54L9rv3bFTtnLWt60Ex8c6tcxRj2z7L
	 97W/LHM1nK39MlpUrQUPXwBWHPv8ijbmgKwMAy8STejZOsckDreZwzug/dyk7mhpzwttM
	 w2ZIq+0fIGgQIFuQUyeEPYGNrqbFzyci11TEUbAMHbSLtcNOtc7Xq1DLduGdD6lP7Ds4p
	 azzPQi1y3H/SvRg7dCzVTEwHNuHYVcED8hx7DnT1qHM5T1wvtUorLr60E/pgXE+OIh+nU
	 8NCWfG0HrgtQVhSyqZyNIty9W5gkeMZGtomIIOI3dcUgdfki0sxj362wLXR1Wqshyag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PV6G0rq0;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4C0606A339
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4C0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PV6G0rq0
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a05b210703so426814b3a.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379194; x=1796983994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=PV6G0rq0XZcknLV1t6SYujz+wEY2pXMoMMkJ76lZMgb+frDPdt6/plg4J2X0bjt0Ht
         O1nNn6V/zRM9vhk7wWqGelVGoAYZeh8XoTxfO2uUV7OBzI4RgXq/s/QW6pOiZdicjDjA
         8MHDD2PpkTMeksH7Sp/FBeM8iapdCFKMs+ZOQ14K8eg4vacrfFsd1/2RI/0x002MfjNI
         w7R6ADlZvtnotCwl7BCNF7LQBsqWdQX8qr32TcZJiAZKDaDeRroJ9/ygqgvOOfyu0uwv
         GRCHMbymbZe3X2rIKbMcdrMP7czzxI2X5C101X10j6lRDRmewBMbKK0eOCs1yroGVKo3
         zlew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379194; x=1796983994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=CgSoErHb6bI1dQtQIn5WSjmD+1xsQ+71bxowP1SCAp2ip+al8/L+7Eshvq+VAiC5x1
         LJoD02Ar1siFqyCMZY78XFubfSDRw7/w+KxPVl0qLGnOtJY8iPClX8zR7qrWDKek2QOB
         5jpdyCDFpA3omypapmdYLHnsiLRRWJrhkEWxfOfUfbQ/uh4ZxLNCHiyClVj+DxeI5H8U
         vmZdvzwzm7p6+A71TccK9/bdBzv9E125/w/xnZke2aJRSb19+mGkxPl89p8fRUVtONLv
         oGZ0PE3JBvTtHFaKgRteq5gKWFoJAS7RF4ACzo7Fwqp/Y215NRQc7tXhJmNq2Z099L85
         oxvA==
X-Gm-Message-State: APuU4Z+R7y8rzIFCAbWezCbqIvSOYZFmMy/gr9ux6mEREzz0aAaSYjbU
	wLwtg2/opRvaVa6fSHY+3B4tgay399xm6dNo3ltZj7maehxYKueHGOs8g+32DA==
X-Gm-Gg: AZFdTZcZFAZWbd0V5azSj7y1os++SK9cl1cZ3+ey4pKiEPBjR2S/JgyoC4miTxp2grS
	ITHhUS+IWZWQAGyhHm94+lm8vDBWdyuGpysc6nHUBIUqsQAzvh0mpevGn/eIAjnDgBjlA8PJSqw
	jrfrdU66ywTQx/VL3P3Wy/9uDM63jMDO+pj8LaY5jSy2JLeTOLXWT+Bo33bWlSfq6qoQ7aRkT59
	PeneBCyMm0obGpQ88phY4F8m5lNrDW9TBWhwNUOEsiTPlh/37xB0gsavxPlA0YxFjz6MK2cJBks
	MBUFigPVlfhTN1uuHKVmq3kFwqXtZVvalvdwarcbYNW+uINulM8xjldYIGmeJCzUCV0a6PM1Asb
	ZpYESND5j8YDYZZm+lr4GliAokcv1MKiDmufIaw9cFa/7vquhpBOPS6I0MOFiJedb/yvihnFQrp
	dKl1BOKFHChpw2UPyOq+WDJfm7uOHrxwKTChKJBMVItauvjyLhWVm0wijJVCnVg4SIeUD5q57V1
	sJAAbnuwprLptH4HSnQZP9TvN0IkKVluRTjFI6t0GHlvvF+2ljfA7PJqW+84lQKBY/8ct41xFe6
	FG2xmkbSXf/aA8WBUFPgLELZfMICIuvvmeTWfDAW4pww8xY+AJ1Tg7U=
X-Received: by 2002:a17:90b:56cf:b0:3b1:7329:a121 with SMTP id 98e67ed59e1d1-3b5e061a0d4mr1237092a91.12.1796379194264;
        Fri, 04 Dec 2026 02:13:14 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76c0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm3155195a91.14.2026.12.04.02.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:13:14 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 1/6] net: dsa: motorcomm: Remove local cpu_ports_mask
Date: Fri,  4 Dec 2026 18:12:52 +0800
Message-ID: <20261204101300.3680838-2-mmyangfl@gmail.com>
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

Use dsa_cpu_ports() and dsa_is_cpu_port() instead for a clearer view of
code.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 18 +++++++++---------
 drivers/net/dsa/motorcomm/chip.h |  2 --
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 82f364986aeb..c96512faeca2 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1101,7 +1101,7 @@ yt921x_vlan_add(struct yt921x_priv *priv, int port, u16 vid, bool untagged)
 	u32 ctrls[2];
 
 	masks[0] = YT921X_VLAN_CTRLa_PORTn(port) |
-		   YT921X_VLAN_CTRLa_PORTS(priv->cpu_ports_mask);
+		   YT921X_VLAN_CTRLa_PORTS(dsa_cpu_ports(&priv->ds));
 	ctrls[0] = masks[0];
 
 	masks[1] = YT921X_VLAN_CTRLb_UNTAG_PORTn(port);
@@ -1256,11 +1256,12 @@ yt921x_dsa_port_vlan_add(struct dsa_switch *ds, int port,
 
 static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
 {
+	struct dsa_switch *ds = &priv->ds;
 	u32 mask;
 	u32 ctrl;
 	int res;
 
-	ctrl = ~priv->cpu_ports_mask;
+	ctrl = ~dsa_cpu_ports(ds);
 	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
 	if (res)
 		return res;
@@ -1306,7 +1307,7 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
 
 	mask = BIT(port);
 	for (int i = 0; i < YT921X_PORT_NUM; i++) {
-		if ((BIT(i) & priv->cpu_ports_mask) || i == port)
+		if (dsa_is_cpu_port(&priv->ds, i) || i == port)
 			continue;
 
 		res = yt921x_reg_set_bits(priv, YT921X_PORTn_ISOLATION(i),
@@ -1323,7 +1324,7 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
  */
 static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 {
-	unsigned long targets_mask = ports_mask & ~priv->cpu_ports_mask;
+	unsigned long targets_mask = ports_mask & ~dsa_cpu_ports(&priv->ds);
 	u32 isolated_mask;
 	u32 ctrl;
 	int port;
@@ -1436,7 +1437,7 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 			u32 ports_mask;
 
 			ports_mask = dsa_bridge_ports(ds, bdev);
-			ports_mask |= priv->cpu_ports_mask;
+			ports_mask |= dsa_cpu_ports(ds);
 			res = yt921x_bridge(priv, ports_mask);
 			if (res)
 				return res;
@@ -1511,7 +1512,7 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 		return 0;
 
 	ports_mask = dsa_bridge_ports(ds, bridge.dev);
-	ports_mask |= priv->cpu_ports_mask;
+	ports_mask |= dsa_cpu_ports(ds);
 
 	dp = dsa_to_port(ds, port);
 	brport_dev = dsa_port_to_bridge_port(dp);
@@ -2382,10 +2383,10 @@ static int yt921x_chip_setup_dsa(struct yt921x_priv *priv)
 	int res;
 
 	/* Enable DSA */
-	priv->cpu_ports_mask = dsa_cpu_ports(ds);
+	cpu_ports_mask = dsa_cpu_ports(ds);
 
 	ctrl = YT921X_EXT_CPU_PORT_TAG_EN | YT921X_EXT_CPU_PORT_PORT_EN |
-	       YT921X_EXT_CPU_PORT_PORT(__ffs(priv->cpu_ports_mask));
+	       YT921X_EXT_CPU_PORT_PORT(__ffs(cpu_ports_mask));
 	res = yt921x_reg_write(priv, YT921X_EXT_CPU_PORT, ctrl);
 	if (res)
 		return res;
@@ -2422,7 +2423,6 @@ static int yt921x_chip_setup_dsa(struct yt921x_priv *priv)
 	/* Except for CPU ports, if any packets are sent via CPU ports without
 	 * tag, they should be dropped.
 	 */
-	cpu_ports_mask = priv->cpu_ports_mask;
 	for_each_set_bit(port, &cpu_ports_mask, YT921X_PORT_NUM) {
 		ctrl &= ~YT921X_ACT_UNK_ACTn_M(port);
 		ctrl |= YT921X_ACT_UNK_ACTn_DROP(port);
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index fc315f1d8f87..d5ed580f8a78 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -509,8 +509,6 @@ struct yt921x_priv {
 	const struct yt921x_info *info;
 	unsigned int meter_slot_ns;
 	unsigned int port_shape_slot_ns;
-	/* cache of dsa_cpu_ports(ds) */
-	u16 cpu_ports_mask;
 	unsigned char cycle_ns;
 
 	/* protect the access to the switch registers */
-- 
2.53.0

