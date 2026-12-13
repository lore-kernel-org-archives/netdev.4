Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155114;
	b=4cgD78Jtny9o3i1RR0GnghlbTu3DHPPGDFTrizvalgiKraOxJEAXHZQPYElelo2vyLOD
	 ZJuUXR9JLQdzzyetBIJXsqaQfRhPfsiBOC+74ySpPa4StifXhzJl/kksl3mk5qdDyDt8F
	 06UjUnyDe4MYh+m5Zam8cWV8Q7XvPJZPNvG8wEiPANLVhQYdzW++fZCciC7EVRxu8rAH+
	 lCYFdWYPXozquHPAbuMxxNSceQ2K7dXpVHMvXxAHdvgmFwNjTPIfmXat4C9Gvn0PSa2RV
	 FsezsQlMsD81YpqyiH5QMI3qmLgqcALsZCaVAOZyZ7KYaSUa0yJZotig/OOQ6amI2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
	b=KJCC3kiulR2YobMxRwfN8DcSJZlOxXe/XLLXclYm8LdNg5vlJJMRS7bxbgjU3GBzNiFm
	 3LUmVPzQxt1m9C/s28jzApvo9c0lZH6XJtF0GaGPxJ4am241prrwqx3HH28S7tNLrHbFA
	 /HC/3BEH44tqlsIBzKMoBBACw/7SoMKShvGTKZi0lO7rZdY7GjQZGQCkyJ1zNS2RWWtOo
	 XoY75cd/HJHNuqKxGk5QgpXlD38iHpcDhEVFXTZ35bPG82eTVTiVidBCR97kKLRAEq0MO
	 5483HakTWtALcX8vmc7K8MdsiaLTgUuQEbX/wXdxY2QvPVn4epsrZtasygd935MJRxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/kHwwrD";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00371606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00371606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/kHwwrD
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1110015a91.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155113; x=1797759913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=y/kHwwrDVZulgaDeKhRhdiOgEXNu69J+lkxVffvThQu82xFYPLsXZ93Ii/OKG9A8fX
         DIZ2km86qHKIY2COAoQgD0ORPtZRSxNwMyGZCnLGk1UuiHKlT2ErVs5hKBY1IvgcABrq
         mYFVNjJSQrKfyKoCE1QDCFmzMq9cZXJpI+YR2lfa3XhU4REufDCrP1DupSYsuuADb75v
         BP1jp/XRNMCzJZCVRD+6k+yKP61DSogqNTLVWKT9dX/6h1+Zq9tdatYG4UIs2xuj1H/D
         6da0Hltu8zKbm3EnvLgrhrX54ZLUCz9BVqRB5asbO5JAGXn+uxC9xWkotlNWUptCEthZ
         Q8nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155113; x=1797759913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=rxMA2P3mgeUJgk51cKRqwQ5zSJ1ZpgZ+DYhHdU5g2DezReJJVX1GcR+IWNj8vDQt1x
         b7W9AMa8o32kJuVQu+tb8EGS6WTdSq6QJMIEr1jIFhbMUOcLZCtw7mUS6ANgvIHezU4J
         Wo42KzxRpgV7qmYGA8XBVOI6C1d6vPGmufNb8ArVPOIZDneswW6yNawklvatUzqx3hhQ
         Fv0/8N1dNtM6Id+Z9qjk2qQiIxajHuvLvdtd1O6o3zaKaJmxXN8xAGWqHkl1LqVyW9lA
         uyL7xhvb1QqeUcjHx/P4PQxedAf/ffr8ODeTGJlcd5w8XCbhGnpYFe+/4AOVMQDAJpF1
         P9fw==
X-Gm-Message-State: AB4q+uEyEnlCsa5+ADPeWHj7aX8VGFqQESJDzEf1pBicn8YGiaP5LlJQ
	ws/zSag6lcDzyBhC5Tq6tbpNIDApstS7FdWd+rGlJVeA/AlUxkjLz52hOV4tLQ==
X-Gm-Gg: AZFdTZdzXAll89wwNPwhYWZ6S82SimQrSoEDZ3JztQ+EOkCwTimMwmtjMNU1ALEhxFG
	hmoJB1UKyh+0oOWNmFlgVuRMz4XGpIx54t4bSEPkJzZ3XBOSaeV5JL9A69rOjYWbQbzb+2S5Icd
	bpgtmKC6rFkwJYVhYmY/WhKT0UDRUls0Th1gojFBW+YjcYYBTFc5c7xnou72/gkAl9EQA7gRzTf
	REVoNd3jPhBGHFI68jogTsA1BsH7p/ApHNmkr+xGTkt18J2ipeq03Fi5+0qh9E/gtEXR1vHCcVC
	XqbTGcG7wukyB/2uO9xJ6Ulup1+TUE8DFkbZzJ+JPPuNBh1KLh9xJcANJGBwsIDvgh6+6UEB1ko
	qq+ExL8ZJuGKwsRc7HioOKnYYQK1NawD6m4fkRc31LADjj6gKNJjBO7SITbz4eQVVBces+rJ8J1
	V1439eYjMEnx5klcsvrJZOCU1ADG+UR9j3gRm+rS7JG43yO0RsfwamGBhmd6JM5oXm4jjOBH3EV
	B3sB9X1EVU04dEgNA7xYopM1sWiHWldzJrnPlUfc/MldlZiMzaVfZkGs3FReLCr8I3uG1jhlCQx
	xvcyzLX5eT1PccXqbOBTle1nP6BGuEXbipw7pJnjnQTu1OsA71sTLeB7
X-Received: by 2002:a17:90b:4c0f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b8e07213efmr3229645a91.55.1797155113180;
        Sun, 13 Dec 2026 01:45:13 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm11482150a91.6.2026.12.13.01.45.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:12 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 1/6] net: dsa: motorcomm: Remove local cpu_ports_mask
Date: Sun, 13 Dec 2026 17:44:34 +0800
Message-ID: <20261213094446.1963274-2-mmyangfl@gmail.com>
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

