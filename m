Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204054;
	b=OZ9RUr7SpRcDPRaI8tr8BqhojF+vwU2mWdDIOxk/fkrU8MP3QRUmbk2UkJFZyGXGpVd+
	 pYQD9VwX7r1+DDjOc98QMqQ0I3eG8f87/7YmqhlZpSMwf8EZdL1hBcCJ/IY6mvZ+xi3Fv
	 chPhIWTmqg0yhFUnJdQaxxkGJ7wtSuJVQ/Dw+VJwzv36eKJtFWdRVoxJJNA0U8V14bzV7
	 O++ia4bWpmsGX8m9j4hVxSXSk/syt3jZACY9QBiFl3qlUDD47bG8LNUmTHEPXvA77aBLz
	 BlIB+itkzwE5/CANcyT9tMpylZ9OEpg9lISuS8uVRccqN3FloMmruexSuEStUrc8SQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=muP2985+93ZYYI+bS287JDZMYJXZL+FBMiF9KcpYAVc=;
	b=1GkSQ+9BkY5a1fGAe7ukDVFmxcCXaYqgthUZOBDWd6GcmvzBXNbztUutAY6jkv+8p1uj
	 +LqV1L7H2B/B13pFPmdn2wbnuAUE8zh9OQImSJNDH7f5vST0tWWnuhT906AQMubXF+4Kb
	 GDN80ee/UngujkuTXpH3WSoQyNWrSygEul60XrkhJN8zigz4kogTH+0PQBMkh7Ww9E4T/
	 gGh99ZHQ6ZC2TTQTPiRDTElCFyDYjxugFgfqNuyjXtMI6jMenMzpsBonR/Hsq82LIXSWG
	 POyVJajPvNEwpqoEWvOyMS3z/LDU9bz/CytbWeCDcw6G6Ihl+SAz9C/5t/0ol7Vu5Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig0+ZK+s;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D37606A32E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D37606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig0+ZK+s
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11220941f8f.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204052; x=1796808852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muP2985+93ZYYI+bS287JDZMYJXZL+FBMiF9KcpYAVc=;
        b=ig0+ZK+sa5OEWylTfUlzhsdhRuEJ8/JatHGUMuEJao9ZHNksK2iIm/ePtK9cGPhAl1
         u8f1eGRdd6t3PLTEjDXZsFrqWXVUViCsIFVggaFsmMVTL8GbGFUmADTLXgjPjf3ZFATf
         3iFzQmbRbGNaEFkjJKzBWUJyJYGPdDvBodsbJDdqdlc6KS+cci8CxLF2J9/0VmxVr66f
         Kqjfk19xgry7a+AkH/fSw32RcJZzyTfQYvy/kC4T9YluIyMNqW8BoLEbLvhBUte8jCsn
         UZNxIen7fh/vhc+EL6EFEvH3CD6lWcOQ0kK0HZC4v7ya1lWiBNN8ufm4mRP849mp+cZH
         0z6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204052; x=1796808852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=muP2985+93ZYYI+bS287JDZMYJXZL+FBMiF9KcpYAVc=;
        b=TBChkeTJz0pnJ/qB733yI0ZGuZHn18/OuS0WnKvv0trsLc/HxzBPYrD21ip4NAuunj
         KHBp8nHR59NMcHLxkbd9+Y+vbr5w5ghqFJVacVcuzfZ80gD5IPuIe575j2XflcJabWvi
         od27B2+02Q8TjJSsEWZe3xQ6E5B1jzZVNYLiqUaArNDGpzpdTDORAG2LOte8KsXBa2iO
         /V3uua28T6GIVwgNcfcmAfo+W5pin7r7N+PSqbVYxE2JhfrNOKYikBtL2saTbl/80gqX
         L9Oq3anvwPejvRh+G0VLokVnrX7+A/A+uRTOYWmQpTnFMvYwbRrYTNTnNzP8SZMhm54I
         7UVw==
X-Forwarded-Encrypted: i=1; AL+hErGyPDPa6BnpIBZ1fvP1T6eoIj28fUcslKum7As78NaboKMwAPn1b6xlnOkmmobgNFaIWKEHTiw=@vger.kernel.org
X-Gm-Message-State: APuU4Z850YsD63+9Fs3gmC9aWrbhLFM9k6ve5UplJscgrodWRkEY7yo8
	fixxdRUHsJNy7KMIejBq20s9Ph+W8zRiR1i6fxCQ9pqbyNoWUov5Gopy
X-Gm-Gg: AZFdTZd1doOHLLJJZJjpzJVl1VqS80VEL4gXpXq1Ic2K9eeGLTYyB2u0Q6WoqjQJuTc
	3RtYOT2cJPjE4OGHtgbc+XR6usT6JkYAyXQyiu80n0iLz7WVIjch2u01N4mLjBFyiWMpNdjIwoB
	FoqIzPPL7tDOMwGvi04tEKCpPuVLPa7JfJ23VEvpguIFLikQ+Ah3hPJdmy0wYQpUm1VZCIDQokz
	/ctvmHqHHR1ao1ZYw9Y9fXdch7MjFwaIsWbTfE22XJpqwDhDC0jSQFUC5z2SMvVKitpf39RCWnb
	Cspev+v6OLgpJmop22ZTPpHAGRBE14QsfpcF7Ek9TTMaQKiqsHoDIqEcQbkkAhT2JU5H0i3bmOs
	OBh4dpiQAbcJXxKp2s5XekQnTL3EdKfBN1BqCiGb1S6q0l381aXrhSG+ldAI/t0y4dCiPTFImB6
	QkMdaZpZOvytckHIKrz2bi0s5Q6o1aFlSyfUtxxwIFyGBKuvKcIY+N5nOkCvxWHgus9zc+drFJ0
	wXZ6ObO2Z4OZDecZD6sRilIybxJId0Wt5zZfJkA4SRTe4f+YL0vjSg4pnIi6THET6jQ9PuYPjuM
	4Syf0EbtAEurwLyW+WWCAveYOiXPFhGmGI/y9f6PDG7oW1NlDtMm1fgL/LfqdEerr/xjHb0zqZ1
	95xSRy4bF6+a4+szeLGroEBvKbigyMmWW7dOfLMxv19kUGWyz3B+m53gLdUxjA4QG9LTveKztNi
	E=
X-Received: by 2002:a05:6000:26cb:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4ac0f596109mr86965061f8f.18.1796204051893;
        Wed, 02 Dec 2026 01:34:11 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:11 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 04/15] net: pcs: rzn1-miic: Select ETHSW port speed through SWCTRL
Date: Wed,  2 Dec 2026 09:33:45 +0000
Message-ID: <20261202093357.15693-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

On RZ/T2H and RZ/N2H, the ETHSW MAC speed is not fully controlled
through the switch registers. COMMAND_CONFIG_Pn.ENA_10 has no effect
on the actual MAC speed, and 10 Mbps and 1000 Mbps operation must
instead be selected through SWCTRL.SET10 and SWCTRL.SET1000,
respectively.

Without updating SWCTRL when the link speed changes, ETHSW ports
cannot operate correctly at 10 Mbps.

Select the ETHSW port speed through SWCTRL when bringing up the link
to ensure the MAC operates at the negotiated speed. Limit this
behaviour to the converters routed to ETHSW ports so that RZ/N1
remains unaffected.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Updated the comment to clarify the SWCTRL port speed selection mechanism
v5: https://lore.kernel.org/all/20261120002549.1908299-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/pcs/pcs-rzn1-miic.c | 46 ++++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pcs/pcs-rzn1-miic.c b/drivers/net/pcs/pcs-rzn1-miic.c
index 682a73cf5a87..47ca29084910 100644
--- a/drivers/net/pcs/pcs-rzn1-miic.c
+++ b/drivers/net/pcs/pcs-rzn1-miic.c
@@ -11,6 +11,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/device/devres.h>
+#include <linux/ethtool.h>
 #include <linux/mdio.h>
 #include <linux/of.h>
 #include <linux/of_platform.h>
@@ -52,6 +53,10 @@
 #define MIIC_CONVRST_PHYIF_RST_MASK	GENMASK(4, 0)
 
 #define MIIC_SWCTRL			0x304
+#define MIIC_SWCTRL_SET_SPEED_10(x)	(BIT(0) << (x))
+#define MIIC_SWCTRL_SET_SPEED_1000(x)	(BIT(4) << (x))
+#define MIIC_SWCTRL_SET_SPEED_MASK(x)	((BIT(0) | BIT(4)) << (x))
+
 #define MIIC_SWDUPC			0x308
 
 #define MIIC_MODCTRL_CONF_CONV_MAX	6
@@ -197,6 +202,7 @@ struct miic_phy_link_cfg {
  * @rsts: Reset controls for the MII converter
  * @of_data: Pointer to OF data
  * @link_cfg: MIIC PHY_LINK configuration
+ * @conv_conf: Matched MODCTRL configuration of the ethernet port muxes
  */
 struct miic {
 	void __iomem *base;
@@ -205,6 +211,7 @@ struct miic {
 	struct reset_control_bulk_data rsts[MIIC_MAX_NUM_RSTS];
 	const struct miic_of_data *of_data;
 	struct miic_phy_link_cfg link_cfg;
+	const u8 *conv_conf;
 };
 
 enum miic_type {
@@ -230,6 +237,10 @@ enum miic_type {
  *  before access.
  * @miic_write: Function pointer to write a value to a MIIC register
  * @type: Type of MIIC
+ * @swctrl_conf_start: First configuration value of the switch ports whose
+ *  speed has to be selected through SWCTRL
+ * @swctrl_conf_count: Number of switch ports whose speed has to be selected
+ *  through SWCTRL, 0 if not needed
  */
 struct miic_of_data {
 	struct modctrl_match *match_table;
@@ -247,6 +258,8 @@ struct miic_of_data {
 	bool init_unlock_lock_regs;
 	void (*miic_write)(struct miic *miic, int offset, u32 value);
 	enum miic_type type;
+	u8 swctrl_conf_start;
+	u8 swctrl_conf_count;
 };
 
 /**
@@ -383,6 +396,27 @@ static int miic_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	return 0;
 }
 
+static void miic_swctrl_set_speed(struct miic *miic, int port, int speed)
+{
+	const struct miic_of_data *of_data = miic->of_data;
+	u8 conf = miic->conv_conf[port + 1];
+	u32 val = 0;
+	int sw_port;
+
+	if (conf < of_data->swctrl_conf_start ||
+	    conf >= of_data->swctrl_conf_start + of_data->swctrl_conf_count)
+		return;
+
+	sw_port = conf - of_data->swctrl_conf_start;
+
+	if (speed == SPEED_1000)
+		val = MIIC_SWCTRL_SET_SPEED_1000(sw_port);
+	else if (speed == SPEED_10)
+		val = MIIC_SWCTRL_SET_SPEED_10(sw_port);
+
+	miic_reg_rmw(miic, MIIC_SWCTRL, MIIC_SWCTRL_SET_SPEED_MASK(sw_port), val);
+}
+
 static void miic_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 			 phy_interface_t interface, int speed, int duplex)
 {
@@ -415,6 +449,8 @@ static void miic_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 
 	miic_reg_rmw(miic, MIIC_CONVCTRL(port),
 		     (MIIC_CONVCTRL_CONV_SPEED | MIIC_CONVCTRL_FULLD), val);
+
+	miic_swctrl_set_speed(miic, port, speed);
 }
 
 static int miic_pre_init(struct phylink_pcs *pcs)
@@ -544,9 +580,10 @@ static int miic_init_hw(struct miic *miic, u32 cfg_mode)
 
 	for (port = 0; port < num_ports; port++) {
 		miic_converter_enable(miic, port, 0);
-		/* Disable speed/duplex control from these registers, datasheet
-		 * says switch registers should be used to setup switch port
-		 * speed and duplex.
+		/* RZ/N1 port speed and duplex are configured through the
+		 * switch registers. On RZ/T2H, SWCTRL selects port speed and
+		 * is updated at link-up. Keep SWDUPC at 0 so duplex is
+		 * controlled through COMMAND_CONFIG_Pn.HD_ENA.
 		 */
 		miic_reg_writel(miic, MIIC_SWCTRL, 0x0);
 		miic_reg_writel(miic, MIIC_SWDUPC, 0x0);
@@ -599,6 +636,7 @@ static int miic_match_dt_conf(struct miic *miic, s8 *dt_val, u32 *mode_cfg)
 		if (miic_modctrl_match(table_entry->conv, dt_val,
 				       miic->of_data->conf_conv_count)) {
 			*mode_cfg = table_entry->mode_cfg;
+			miic->conv_conf = table_entry->conv;
 			return 0;
 		}
 	}
@@ -875,6 +913,8 @@ static struct miic_of_data rzt2h_miic_of_data = {
 	.reset_count = ARRAY_SIZE(rzt2h_reset_ids),
 	.miic_write = miic_reg_writel_locked,
 	.type = MIIC_TYPE_RZT2H,
+	.swctrl_conf_start = ETHSS_ETHSW_PORT0,
+	.swctrl_conf_count = 3,
 };
 
 static const struct of_device_id miic_of_mtable[] = {
-- 
2.56.1

