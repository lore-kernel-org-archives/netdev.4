Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204064;
	b=VDu1gowOdWRUSbcumttQ+a5BsFPCzxWeDz6JlZG8pHPWBh1jXFm0/5Nv7/AKFJDXTCGa
	 9ifRW0V0y5bOk/E0JNZbJvptbSjfF3iruslUtsIZmiV3kZvgBB8j3eLR6eh/WRMORmV5C
	 AjPFWNrZ56S4Lb8rCMXuXFnFN71LbT//4ImQHrb800OOmiBRr7O9KUIjwwuV9FKJSrHWy
	 1mhoHDbODs+Nhtg7sUSZFpR7QdYpDIuWYHQE+7BJyUom7hBPN+HsHfvGjvGFcBf3H7Fpx
	 geKA5bq5bD1gt5NgTLJ2167xKlf3widU5LdVJaERWhEjqLsLSXp0ksTE024cby8MoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0PGnyP/+jE2q9PopFSsnYebnEzoWs7jK3x/nqZCVizk=;
	b=Jb8XcFV6b2Uf04N66cynhGEzbMLKh/9ygOmpvRWHV9e9kU8kx0WHQlyLbb7gGeF0IoQU
	 4fndFsL61W5nDc4LMQDgz47EpI1l2g5Bbbh38rgtFQNAKQf5StpKuZ35OXFpLcmFEkGjY
	 XVm4Zpzh1FDx1+ZdJBewVgiVgGvTco4o+DMJjnsIYKNj8k9C+OSaDXjsdiXGqaCLc8iI5
	 xNp6l9yoSJ7lAIrS8kd64udmMbw0av4PkkHkV/eX4K8CDkGgt04sMivIUwQEucLyjBdTO
	 sJIFzPaXghLUcpirvm5hen4xqpYXyJ9jIkL16JQzPmjAnjClJXMjMDRrQobjH/UlqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV46WghT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349BB606A68B
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 349BB606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV46WghT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12233221f8f.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204062; x=1796808862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0PGnyP/+jE2q9PopFSsnYebnEzoWs7jK3x/nqZCVizk=;
        b=BV46WghTViLzrt6SYy+GYvdPs2E2W3SbIWv1Psc/fhK2Abtqc92T7vHn0o8IhmIVUv
         BLv+dxlGyG8djFdxh79KRAjxUshCwGGdj0saQ3ary7qMvfSqPapmDhIabhz4/2kvv+nx
         Wzb9KEVwbAddTqFgazbWKgwhVhdXFb1QXKOBdgecNeNOI89fWd4sQpaNGUdG9Fu9rhPr
         bAnBbuvCe5db3cRXW+wsuEx7ihwghmvwZRbZDb278om5G+PDlD3SdU21f9nc9DRJPkWN
         BJfuxGWMPcAoys3Fe33b1diYHxr1ndbDrYKw/8WrFBbx7YiDL6R0BG/qwWcXURhBDFzM
         v+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204062; x=1796808862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0PGnyP/+jE2q9PopFSsnYebnEzoWs7jK3x/nqZCVizk=;
        b=TVhGmMh8g33yA+8PWiNu+OcxYvp3Xy8Oqc+r3IaybBxAyLQaJwwAfFfdaomF/JPWED
         ToF1H4TkCGtV8UILAk0OYXIcyZQPyr+6q49ufEvxu9dqFk1l3vmohvSF/IOts3Ig+K8j
         vOwOOjyn6fASv+rOSvy4cODqkQFkqZAYF5716yDDO31+kGlYbJtoRTFC7IbcnIvQUQpU
         4ho0SPFe+4ELrP5gCBbopwRa1Dx25Qn4n87PmTIxR90Pzzs3AnVhgoXobSlexhw67tBH
         P72S0u1OLT/2Dfp6xMz4CnO+yGm/BOfnWdIjnuyqAyHX826sz19fFYXghvK326txPLhn
         JilQ==
X-Forwarded-Encrypted: i=1; AL+hErHMNRf2xpQrQWAAfjpnXOJazbHVBdBP+tRMoLiF5rGZvScuUr0fhmCD/oKjjegj8H6DGIZEafo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tOxaFrGVCpGCHvR5JLO28Ia/H+BZaPIgSZIs1nz5sHO6hhgdy
	U1DdD+srF2gKFQ7v4pNjPwplXFfoeX1XCV+q4nuD1mISYHUHLWPk4IPe
X-Gm-Gg: AZFdTZcH+h8A31QvwnM6Nv01wJIokeD8HxStfDBSkGOUddkdm8uqgiXog8wxHdw5TC1
	m0Qtt1AVzgk/YbjrfLTHwzjMbHPFHj3r2Z5BTS01fP3cXXQ3ufb7oHxupoSqW202vdezbe9P2SC
	CBKB6w0hYOadNf78f8YPwTRerGo80p6R9v5c5QMjHps/0fT8Qce5qNrYnFTeiwCdRsaHmyCcNEM
	RBpA2S3xZazFMv5vFCH4/rf33mDPjLNw3Jap0ZFmGVlEsb3H4AvSUP5kOpBr6keBrkSTCkfh9Bt
	bCwD9i8fTeGn1q+W+DR+UymtnOB/RJNJwvcfXdxtpXQOGp37eUZqsAYT526mY7a07Rf8zoVUKIH
	TfxfvX4h9GvO7DiTggYkajSIkJ5RkcCqDWZgjONepXTpJ+1rku88ljoxMN6Soxir07d3dw+PIJL
	BPyf7kz5JexckeXjXeAvtjXKQDrEN/qNFFlIL7yMCWeo68PsQ+zxpkdRz5jJE9wvndxjBY+zb8A
	q6QBh7yYLdbXurVw72xSXgfy/NdiTvgf6KddCA9v2DQ7zN5c+R/LctVj+QULXD+W/dsjGMoL9ai
	RZiV+JgF5PnhEIiv9398bbM5OG3f+I1sfcClf1nFDsb75ckvgsDankfwxBws2QLD/b8uHVDQcVO
	pLBcrKrwXB3o18IPhazcJHPXXFGI5naJu8M2ArcNQOr6CQPWTl/8e9LDOjxHry43DtiJf0OOsvQ
	ywhUym3SnTimUJxasuOWi0
X-Received: by 2002:a5d:5d0d:0:b0:4b7:66fb:b098 with SMTP id ffacd0b85a97d-4b766fbb5abmr59189117f8f.20.1796204061515;
        Wed, 02 Dec 2026 01:34:21 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:21 -0800 (PST)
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
Subject: [PATCH net-next v6 14/15] net: dsa: rzn1-a5psw: Keep MAC TX enabled on RZ/T2H
Date: Wed,  2 Dec 2026 09:33:55 +0000
Message-ID: <20261202093357.15693-15-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The RZ/T2H and RZ/N2H hardware manual requires
COMMAND_CONFIG_Pn.TX_ENA to remain set. Clearing this bit during
link-down handling or indirectly through CMD_CFG.SW_RESET during
setup violates this restriction.

Keep the MAC TX enable bit set and use PORT_ENA.TXENA to gate port
transmission instead. During setup, explicitly set TX_ENA while
disabling RX_ENA, so the invariant does not depend on the hardware
reset value. Account for both the administrative/STP state and link
state when updating PORT_ENA.TXENA, so that a link-up event does not
re-enable transmission on a port blocked by STP. Keep the CPU port
independent of link state.

Avoid CMD_CFG.SW_RESET during setup, as it also clears TX_ENA.
Since SW_RESET is also responsible for clearing the statistics
counters, pulse the switch reset line during probe to ensure the
hardware starts from a clean state.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Added comment about TX_ENA being kept set on RZ/T2H
    of patches
  - In a5psw_setup, explicitly set TX_ENA while disabling RX_ENA
v5: https://lore.kernel.org/all/20261120002549.1908299-23-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/dsa/rzn1_a5psw.c | 87 +++++++++++++++++++++++++++++++-----
 drivers/net/dsa/rzn1_a5psw.h |  8 ++++
 2 files changed, 83 insertions(+), 12 deletions(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 03d7f928e3e6..e4fd4425f52e 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -133,11 +133,20 @@ static void a5psw_set_learncount(struct a5psw *a5psw, u32 mode)
 			 FIELD_PREP(A5PSW_LK_LEARNCOUNT_MODE, mode));
 }
 
-static void a5psw_port_tx_enable(struct a5psw *a5psw, int port, bool enable)
+/* Must be called with reg_lock held */
+static void a5psw_port_tx_update(struct a5psw *a5psw, int port)
 {
 	u32 mask = A5PSW_PORT_ENA_TX(port);
-	u32 reg = enable ? mask : 0;
+	u32 reg;
 
+	reg = a5psw_reg_readl(a5psw, A5PSW_PORT_ENA) & ~mask;
+	if (a5psw->tx_allowed & a5psw->link_up & BIT(port))
+		reg |= mask;
+	a5psw_reg_writel(a5psw, A5PSW_PORT_ENA, reg);
+}
+
+static void a5psw_port_tx_enable(struct a5psw *a5psw, int port, bool enable)
+{
 	/* Even though the port TX is disabled through TXENA bit in the
 	 * PORT_ENA register, it can still send BPDUs. This depends on the tag
 	 * configuration added when sending packets from the CPU port to the
@@ -146,18 +155,38 @@ static void a5psw_port_tx_enable(struct a5psw *a5psw, int port, bool enable)
 	 * This allows to implement STP support when ports are in a state where
 	 * forwarding traffic should be stopped but BPDUs should still be sent.
 	 */
-	a5psw_reg_rmw(a5psw, A5PSW_PORT_ENA, mask, reg);
+	spin_lock(&a5psw->reg_lock);
+
+	if (enable)
+		a5psw->tx_allowed |= BIT(port);
+	else
+		a5psw->tx_allowed &= ~BIT(port);
+
+	a5psw_port_tx_update(a5psw, port);
+
+	spin_unlock(&a5psw->reg_lock);
 }
 
-static void a5psw_port_enable_set(struct a5psw *a5psw, int port, bool enable)
+static void a5psw_port_link_set(struct a5psw *a5psw, int port, bool up)
 {
-	u32 port_ena = 0;
+	spin_lock(&a5psw->reg_lock);
 
-	if (enable)
-		port_ena |= A5PSW_PORT_ENA_TX_RX(port);
+	if (up)
+		a5psw->link_up |= BIT(port);
+	else
+		a5psw->link_up &= ~BIT(port);
+
+	a5psw_port_tx_update(a5psw, port);
 
-	a5psw_reg_rmw(a5psw, A5PSW_PORT_ENA, A5PSW_PORT_ENA_TX_RX(port),
-		      port_ena);
+	spin_unlock(&a5psw->reg_lock);
+}
+
+static void a5psw_port_enable_set(struct a5psw *a5psw, int port, bool enable)
+{
+	u32 rx_mask = BIT(port + A5PSW_PORT_ENA_RX_SHIFT);
+
+	a5psw_reg_rmw(a5psw, A5PSW_PORT_ENA, rx_mask, enable ? rx_mask : 0);
+	a5psw_port_tx_enable(a5psw, port, enable);
 }
 
 static int a5psw_lk_execute_ctrl(struct a5psw *a5psw, u32 *ctrl)
@@ -283,6 +312,15 @@ static void a5psw_phylink_mac_link_down(struct phylink_config *config,
 	int port = dp->index;
 	u32 cmd_cfg;
 
+	if (a5psw->of_data->keep_mac_tx_enabled) {
+		if (dsa_port_is_user(dp))
+			a5psw_port_link_set(a5psw, port, false);
+
+		a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
+			      A5PSW_CMD_CFG_RX_ENA, 0);
+		return;
+	}
+
 	cmd_cfg = a5psw_reg_readl(a5psw, A5PSW_CMD_CFG(port));
 	cmd_cfg &= ~(A5PSW_CMD_CFG_RX_ENA | A5PSW_CMD_CFG_TX_ENA);
 	a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port), cmd_cfg);
@@ -312,6 +350,9 @@ static void a5psw_phylink_mac_link_up(struct phylink_config *config,
 		cmd_cfg &= ~A5PSW_CMD_CFG_PAUSE_IGNORE;
 
 	a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(dp->index), cmd_cfg);
+
+	if (a5psw->of_data->keep_mac_tx_enabled && dsa_port_is_user(dp))
+		a5psw_port_link_set(a5psw, dp->index, true);
 }
 
 static int a5psw_set_ageing_time(struct dsa_switch *ds, unsigned int msecs)
@@ -993,9 +1034,24 @@ static int a5psw_setup(struct dsa_switch *ds)
 	dsa_switch_for_each_port(dp, ds) {
 		port = dp->index;
 
-		/* Reset the port */
-		a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
-				 A5PSW_CMD_CFG_SW_RESET);
+		/* Gate TX on link state only for user ports */
+		if (!a5psw->of_data->keep_mac_tx_enabled || !dsa_port_is_user(dp))
+			a5psw->link_up |= BIT(port);
+
+		/*
+		 * Writing CMD_CFG = SW_RESET also writes TX_ENA as 0, which
+		 * must never happen on some SoCs. Their switch is reset through
+		 * its reset line in probe, so the statistics are already
+		 * cleared; only disable the MAC receive path and make sure
+		 * TX_ENA is set.
+		 */
+		if (a5psw->of_data->keep_mac_tx_enabled)
+			a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
+				      A5PSW_CMD_CFG_RX_ENA | A5PSW_CMD_CFG_TX_ENA,
+				      A5PSW_CMD_CFG_TX_ENA);
+		else
+			a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
+					 A5PSW_CMD_CFG_SW_RESET);
 
 		/* Enable only CPU port */
 		a5psw_port_enable_set(a5psw, port, dsa_port_is_cpu(dp));
@@ -1293,6 +1349,13 @@ static int a5psw_probe(struct platform_device *pdev)
 		goto free_pcs;
 	}
 
+	/* The bootloader may have used the switch, start from reset state */
+	ret = reset_control_reset(reset);
+	if (ret) {
+		dev_err(dev, "Failed to reset switch: %d\n", ret);
+		goto free_pcs;
+	}
+
 	mdio = of_get_available_child_by_name(dev->of_node, "mdio");
 	if (mdio) {
 		ret = a5psw_probe_mdio(a5psw, mdio);
diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
index fd523fe7bf47..3ff76c32e5a4 100644
--- a/drivers/net/dsa/rzn1_a5psw.h
+++ b/drivers/net/dsa/rzn1_a5psw.h
@@ -240,6 +240,9 @@ union lk_data {
  * @vlan_res_vlanid: VLANID field mask of the VLAN_RES registers
  * @vlan_res_portmask: PORTMASK field mask of the VLAN_RES registers
  * @lk_table_entries: Number of entries in the lookup table (power of 2)
+ * @keep_mac_tx_enabled: The MAC transmit path (CMD_CFG.TX_ENA) must never be
+ *   disabled, so ports are not reset with CMD_CFG.SW_RESET. Port transmission
+ *   is instead gated through PORT_ENA on link down.
  */
 struct a5psw_of_data {
 	unsigned int nports;
@@ -252,6 +255,7 @@ struct a5psw_of_data {
 	u32 vlan_res_vlanid;
 	u32 vlan_res_portmask;
 	unsigned int lk_table_entries;
+	bool keep_mac_tx_enabled;
 };
 
 /**
@@ -268,6 +272,8 @@ struct a5psw_of_data {
  * @stats_lock: lock to access statistics (shared HI counter)
  * @lk_lock: Lock for the lookup table
  * @reg_lock: Lock for register read-modify-write operation
+ * @tx_allowed: Mask of ports with TX allowed by the port and STP state
+ * @link_up: Mask of ports whose link is up, or which are not link gated
  * @bridged_ports: Mask of ports that are bridged and should be flooded
  * @br_dev: Bridge net device
  */
@@ -282,6 +288,8 @@ struct a5psw {
 	struct dsa_switch ds;
 	struct mutex lk_lock;
 	spinlock_t reg_lock;
+	u32 tx_allowed;
+	u32 link_up;
 	u32 bridged_ports;
 	struct net_device *br_dev;
 };
-- 
2.56.1

