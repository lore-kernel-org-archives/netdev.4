Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204062;
	b=b9FD+iSP9FP55D03BoHF0HUjDjM65b5RFgAcxJCKZoBcLf2WbZRMAcR9sCy+YZAbdKlu
	 q+qunsRehLvlambPhxpSfJyIJtxLG88ewDI6VbF1SuHY2QQKuYoxp9lQ9Z2WEMIeA/vgW
	 b5k3LuL607JjxLJkMvpYjmafeoA9TxZ7Gazp8kmhatNRSHbbj3cJ786lj+a+StN1reP18
	 4b5vKDKlNPYJOvTnYsVASPZ44iN9AXMXAGTCZPbsWKkKl7ihXlRnlIrliWnGveQHa634t
	 1RzeDBkRNGtrSHtFuHWSTv5tDT/laLBgLqTTSMgq1hZuyIR2UgfYGtDR3Qy7ZfWgTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tIyF9p9Gh3L+RzGfx8g5TTxmjkcKTYDkdJkTsdJr3Sw=;
	b=E9xGdJuWhI7u5CKG/9TzYHvye7lupYMLbWOdwg6F37RCJfhDbCxCvvtQatY9mi2KynU2
	 r+e6ZN+yZco6lbILhgrJ97Fwll5DkX0eHFnBqawPOKydfce5cuwbtFRO8z8kyX8HWC0zC
	 6BET1lzjxz/u8w8UUg5+hRluK8xNDFTW3k0k6hiCP92/yJh6lcsm/hPLX1SoEKBBFaUvr
	 7BU3bdglwrfJt7UEiKlvYQ87Rgy3esKsPStwmt+J5zw1vxOFQuNNQAICRLxDgNl6lNYMR
	 1mAWh/a7XbjHcuTfjV89G/7+mWLhyF7O+GkunSgGii6NGj7bYoWPQ3iH2WkYVC74VYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEH9si98;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D12606A339
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D12606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEH9si98
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so8608087f8f.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204061; x=1796808861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tIyF9p9Gh3L+RzGfx8g5TTxmjkcKTYDkdJkTsdJr3Sw=;
        b=YEH9si98SiM9rnHIn8ycwT/IUpLXAfiEgHZerw4CgckGDfpgcZhO1Tvf3InPwsmxFe
         BJJYqCnxbZ3hXQCAdpA4pdUoTsgNCnCjGtJc3NTI6XlVekG+QlO2abkILtsA+MoXNeOW
         EreES+BUFarUHdHy+mDIX3k6V8is0+m+76+JCI1ZIeI9zuivAPKpeltsncYCzNdRstOB
         jnhF3cMUO76/Whp9Oj9/hO8+BFjBEm0hImKSpE5hc9fjrLqNgdjGHjBI6mInqjb6BuPq
         eZDw1ETApWIumb2ytaJT/mteWYYHr3ZfPXLyV/ipby2n45JcHRLK+le8n0DTCMMogamo
         CxTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204061; x=1796808861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIyF9p9Gh3L+RzGfx8g5TTxmjkcKTYDkdJkTsdJr3Sw=;
        b=gOItBIN7klPFmrWjPOZ3S2yQxmifEbq/Og4ayyMK8ackPLxKrZFJGmzgt6Ygbk2Da1
         YfNp2WsTpMV36+I7RtYF7s5h7Y2+85dZili0UBDhRCMPSN591jnT7TqWeOtfEISJaLie
         xQYS7ob504h3lKOt05s45OGwRrcXmFCjjg4Ej087664mlv1JLWvMzHSvud7LY6B4MKds
         Y+oKohhWKJiZsCkgqjV9QEzY/s8f3u2+IGbzvBZAmyRv1P0c6rgt9WxsCmkMNnAredY/
         kEmZy60AGkkpM8jK71I9fsPy3ACTWPNSPN1tNPU/9geaIPPXfAM4fJ7xI/tXDgQiioqz
         CThQ==
X-Forwarded-Encrypted: i=1; AL+hErF39hJjtOn0KfAB+kwKEDTJYMgoWXpShSqRmpriQNpTPtEa6AnjzdBP8HqiDZRQmwImLGCweUU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ABlCQ+tjCqdldJXiNebAjlsDr8NZjA2SEqichmfV+D8bjccRO
	9m8eY2nIcW0rgBEVep3cLNtvqHo6pmP4sqtBS3WuMTk/ijV4YsfaHmYS
X-Gm-Gg: AZFdTZexEf+3HFOyF9Cuh1A0EYGbXPItVt0wXjOeNV3deObyG4v+C2o/Sel31TF3F2v
	t9DKTdcAgW/GSYCr3xPueJ3wegLVrV2l23TEykNiK+TD+jDTocUdyuhZm3pHIP0BM9nwOU2ocUC
	zxshB4OCmn7nZF/8FMPQ++DeTnxpHybX+z0G5+Ij+yfii33y9jMb0yY0gYAmEtQBKiRponYQtP1
	C7s6oHrFjfEnIHCweK6ZXDeKib+IftALZyqKRDxVvQhg5FuYJ1VrRtdwIreZqlrcI+zdYtuCaIu
	nLGBIHSOfaLc620Cgn9cdHqcQuvjF7865KIWNXE/1cLONpza90TL5mKiUQLzWO2BzeV+fT6qQ6E
	SMBAlAT0IQdVg0uzjkWy+RN7otHtQfV9kXsVuudXRB0JC+joojXSc6bX1GA3mhF6xxwQ15MGliO
	rjwjmhIl1NENOc7tHKRVVc2e7uZ7K0DBOJ7kSFm5S5CXLbUxmfqgyM0pdh5raZGTi34tViDNIoc
	jyxLtSz6cE2FpiD69qs+Y1zWaDyHajbT/HTTvjS88j4Kj0IvfzXOUdhLPP/U5BSO/Oo6e7UFXHW
	1t0xwUFxmQr+rPjrUFeul8u0ntXSf7IGbRMGwByDh84fV7cM69IJxoofytofYP2OKLwqKEH+lc5
	+oYf+ZMDtZj4KthpHkxLr4MwKxFq4leReQ/dMGw2sFlHPk+o7H/IH6uD1whrJ7AUXfsgAsjLMYF
	o=
X-Received: by 2002:a5d:5846:0:b0:492:e1a6:90f9 with SMTP id ffacd0b85a97d-4abb3c37b61mr73950916f8f.18.1796204060713;
        Wed, 02 Dec 2026 01:34:20 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:20 -0800 (PST)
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
Subject: [PATCH net-next v6 13/15] net: dsa: rzn1-a5psw: Get register layout from OF data
Date: Wed,  2 Dec 2026 09:33:54 +0000
Message-ID: <20261202093357.15693-14-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

RZ/T2H and RZ/N2H differ from RZ/N1 in the RX pattern matcher register
offsets, VLAN_RES field layout and lookup table size. Move these
properties into per-SoC OF match data and use them when accessing the
pattern matcher, VLAN entries and lookup table.

Keep the existing RZ/N1 values in its match data.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Squashed patches #18, #19 and #20 from v5 to limit the number
    of patches
  - Updated the commit message
  - Dropped reviewed-by tag as patches were squashed and patch #20 wasnt
    reviewed
v5: https://lore.kernel.org/all/20261120002549.1908299-16-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-20-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-21-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/dsa/rzn1_a5psw.c | 29 ++++++++++++++++++++---------
 drivers/net/dsa/rzn1_a5psw.h | 18 ++++++++++++------
 2 files changed, 32 insertions(+), 15 deletions(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 05753538c5ed..03d7f928e3e6 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -112,7 +112,9 @@ static void a5psw_port_pattern_set(struct a5psw *a5psw, int port, int pattern,
 	if (enable)
 		rx_match |= A5PSW_RXMATCH_CONFIG_PATTERN(pattern);
 
-	a5psw_reg_rmw(a5psw, A5PSW_RXMATCH_CONFIG(port),
+	a5psw_reg_rmw(a5psw,
+		      A5PSW_RXMATCH_CONFIG(a5psw->of_data->rxmatch_config_base,
+					   port),
 		      A5PSW_RXMATCH_CONFIG_PATTERN(pattern), rx_match);
 }
 
@@ -315,18 +317,19 @@ static void a5psw_phylink_mac_link_up(struct phylink_config *config,
 static int a5psw_set_ageing_time(struct dsa_switch *ds, unsigned int msecs)
 {
 	struct a5psw *a5psw = ds->priv;
+	unsigned int entries = a5psw->of_data->lk_table_entries;
 	unsigned long rate;
 	u64 max, tmp;
 	u32 agetime;
 
 	rate = clk_get_rate(a5psw->clk);
-	max = div64_ul(((u64)A5PSW_LK_AGETIME_MASK * A5PSW_TABLE_ENTRIES * 1024),
+	max = div64_ul(((u64)A5PSW_LK_AGETIME_MASK * entries * 1024),
 		       rate) * 1000;
 	if (msecs > max)
 		return -EINVAL;
 
 	tmp = div_u64(rate, MSEC_PER_SEC);
-	agetime = div_u64(msecs * tmp, 1024 * A5PSW_TABLE_ENTRIES);
+	agetime = div_u64(msecs * tmp, 1024 * entries);
 
 	a5psw_reg_writel(a5psw, A5PSW_LK_AGETIME, agetime);
 
@@ -515,7 +518,7 @@ static int a5psw_lk_execute_lookup(struct a5psw *a5psw, union lk_data *lk_data,
 	if (ret)
 		return ret;
 
-	*entry = ctrl & A5PSW_LK_ADDR_CTRL_ADDRESS;
+	*entry = ctrl & (a5psw->of_data->lk_table_entries - 1);
 
 	return 0;
 }
@@ -636,7 +639,7 @@ static int a5psw_port_fdb_dump(struct dsa_switch *ds, int port,
 
 	mutex_lock(&a5psw->lk_lock);
 
-	for (i = 0; i < A5PSW_TABLE_ENTRIES; i++) {
+	for (i = 0; i < a5psw->of_data->lk_table_entries; i++) {
 		reg = A5PSW_LK_ADDR_CTRL_READ | A5PSW_LK_ADDR_CTRL_WAIT | i;
 
 		ret = a5psw_lk_execute_ctrl(a5psw, &reg);
@@ -689,7 +692,7 @@ static int a5psw_find_vlan_entry(struct a5psw *a5psw, u16 vid)
 	/* Find vlan for this port */
 	for (i = 0; i < A5PSW_VLAN_COUNT; i++) {
 		vlan_res = a5psw_reg_readl(a5psw, A5PSW_VLAN_RES(i));
-		if (FIELD_GET(A5PSW_VLAN_RES_VLANID, vlan_res) == vid)
+		if (field_get(a5psw->of_data->vlan_res_vlanid, vlan_res) == vid)
 			return i;
 	}
 
@@ -704,8 +707,9 @@ static int a5psw_new_vlan_res_entry(struct a5psw *a5psw, u16 newvid)
 	/* Find a free VLAN entry */
 	for (i = 0; i < A5PSW_VLAN_COUNT; i++) {
 		vlan_res = a5psw_reg_readl(a5psw, A5PSW_VLAN_RES(i));
-		if (!(FIELD_GET(A5PSW_VLAN_RES_PORTMASK, vlan_res))) {
-			vlan_res = FIELD_PREP(A5PSW_VLAN_RES_VLANID, newvid);
+		if (!field_get(a5psw->of_data->vlan_res_portmask, vlan_res)) {
+			vlan_res = field_prep(a5psw->of_data->vlan_res_vlanid,
+					      newvid);
 			a5psw_reg_writel(a5psw, A5PSW_VLAN_RES(i), vlan_res);
 			return i;
 		}
@@ -953,7 +957,9 @@ static int a5psw_setup(struct dsa_switch *ds)
 	a5psw_reg_writel(a5psw, A5PSW_MGMT_CFG, reg);
 
 	/* Set pattern 0 to forward all frame to mgmt port */
-	a5psw_reg_writel(a5psw, A5PSW_PATTERN_CTRL(A5PSW_PATTERN_MGMTFWD),
+	a5psw_reg_writel(a5psw,
+			 A5PSW_PATTERN_CTRL(a5psw->of_data->pattern_ctrl_base,
+					    A5PSW_PATTERN_MGMTFWD),
 			 A5PSW_PATTERN_CTRL_MGMTFWD);
 
 	/* Enable port tagging */
@@ -1346,6 +1352,11 @@ static const struct a5psw_of_data rzn1_of_data = {
 	.npcs = 4,
 	.cpu_port = 4,
 	.tag_proto = DSA_TAG_PROTO_RZN1_A5PSW,
+	.rxmatch_config_base = 0x3e80,
+	.pattern_ctrl_base = 0x3eb0,
+	.vlan_res_vlanid = GENMASK(16, 5),
+	.vlan_res_portmask = GENMASK(4, 0),
+	.lk_table_entries = 8192,
 };
 
 static const struct of_device_id a5psw_of_mtable[] = {
diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
index 942931cbc402..fd523fe7bf47 100644
--- a/drivers/net/dsa/rzn1_a5psw.h
+++ b/drivers/net/dsa/rzn1_a5psw.h
@@ -71,13 +71,11 @@
 #define A5PSW_VLAN_RES_WR_PORTMASK	BIT(30)
 #define A5PSW_VLAN_RES_WR_TAGMASK	BIT(29)
 #define A5PSW_VLAN_RES_RD_TAGMASK	BIT(28)
-#define A5PSW_VLAN_RES_VLANID		GENMASK(16, 5)
-#define A5PSW_VLAN_RES_PORTMASK		GENMASK(4, 0)
 
-#define A5PSW_RXMATCH_CONFIG(port)	(0x3e80 + 4 * (port))
+#define A5PSW_RXMATCH_CONFIG(base, port)	((base) + 4 * (port))
 #define A5PSW_RXMATCH_CONFIG_PATTERN(p)	BIT(p)
 
-#define A5PSW_PATTERN_CTRL(p)		(0x3eb0 + 4  * (p))
+#define A5PSW_PATTERN_CTRL(base, p)	((base) + 4 * (p))
 #define A5PSW_PATTERN_CTRL_MGMTFWD	BIT(1)
 
 #define A5PSW_LK_CTRL		0x400
@@ -95,7 +93,6 @@
 #define A5PSW_LK_ADDR_CTRL_WAIT		BIT(27)
 #define A5PSW_LK_ADDR_CTRL_READ		BIT(26)
 #define A5PSW_LK_ADDR_CTRL_WRITE	BIT(25)
-#define A5PSW_LK_ADDR_CTRL_ADDRESS	GENMASK(12, 0)
 
 #define A5PSW_LK_DATA_LO		0x40C
 #define A5PSW_LK_DATA_HI		0x410
@@ -212,7 +209,6 @@
 
 #define A5PSW_LK_BUSY_USEC_POLL		10
 #define A5PSW_CTRL_TIMEOUT		1000
-#define A5PSW_TABLE_ENTRIES		8192
 
 struct fdb_entry {
 	u8 mac[ETH_ALEN];
@@ -239,6 +235,11 @@ union lk_data {
  * @tag_proto: DSA tag protocol used by the switch
  * @management_port_fixed_frame_len: Fixed frame length for the management
  *   port to account for the HW issue.
+ * @rxmatch_config_base: Offset of the RXMATCH_CONFIG register of port 0
+ * @pattern_ctrl_base: Offset of the PATTERN_CTRL register of pattern 0
+ * @vlan_res_vlanid: VLANID field mask of the VLAN_RES registers
+ * @vlan_res_portmask: PORTMASK field mask of the VLAN_RES registers
+ * @lk_table_entries: Number of entries in the lookup table (power of 2)
  */
 struct a5psw_of_data {
 	unsigned int nports;
@@ -246,6 +247,11 @@ struct a5psw_of_data {
 	unsigned int cpu_port;
 	enum dsa_tag_protocol tag_proto;
 	unsigned int management_port_fixed_frame_len;
+	u16 rxmatch_config_base;
+	u16 pattern_ctrl_base;
+	u32 vlan_res_vlanid;
+	u32 vlan_res_portmask;
+	unsigned int lk_table_entries;
 };
 
 /**
-- 
2.56.1

