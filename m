Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036674;
	b=aDW3OrDJG8dQlPDLTr4gZAphA7Ar2L2mHQ0ECAlIpC6duJqhKJ8IUgbkNViJymOp4+PE
	 y/44lgLWs6opAntSrXrrCucbVfO+r0XbVh+C3bqNy+7Ry6nxDmKX7EjoBwqE7GQbNlhGS
	 ELWB+R9sP3yhZve2Pw5hB/AbfE6cXCfTTFyuVFVdlKSWO4aLlxtO4XN1BcSteLWboc35R
	 vtsEQC9zYBh+gnJdJZZcnk+LlD8o/oLjT5WHKa/pNdhJLOpm2BOjc+E7MhdqcYW/vPPhH
	 HynUij0ZiSMtntjyPOMKPDAsN79VBPbw1q3Yi7ZknuKRrbkq/t3cxtwxdpfTDnDssjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pXZWG6L93v7LzAG+eL4QjSOSmiKFme3u8iGYn78Loj4=;
	b=altDulePkO6WEw9J+owuhZhV+OvJGEkBCLkAGQPtMeguvN/pcLt31hxG3yPUAJ4todry
	 cCqbpXleUkFS7aKpOP7rKyCVBjs/F3StPrKiB6/nsrDMrVLDzqHKK0RHNrQJVZtTNcwp0
	 H1K9Q2PSnQKYFe+ul6oPOHcLpZlRz7a1G8FQW9bmVC2cYa9xp6c/olLMPPr0t00bvmZ6u
	 i7isQm1CgmU2BVqJm6O16jfj7cWvKvb14nR/fq9IRTiJ/JVBzDMP60jtdDT2smRmotZT5
	 29lmfaY5x7ocFmjiIeGIajCJoHlNhtAPgdhRWXXXyi6XuG5Ib+n4NBppnoLllgvig2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgfaSwGB;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A54606A688
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A54606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgfaSwGB
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so2802710241.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036672; x=1796641472; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pXZWG6L93v7LzAG+eL4QjSOSmiKFme3u8iGYn78Loj4=;
        b=JgfaSwGBURJnNhQDIsXUFo+/UP9L005pMgGjwo2UocVmUbZFQNK1y4Lv2rgRgi9aPN
         8Uzt055psaq8yjvNkPgyL/BJMQkKZYwpFbj4NA/C+J9HcEN5yENfSxqwQZzb81Z9ALOH
         sjP1qQpln/fGGIuM294ejj+6KmUxTfxGrArCSbBcjMZs1AcSai4h0BApgDC+FTPXRX0A
         UlyJ/txmH2lVkmBshZdOSREQjoJVOW+iGESsy0uuFDVCT1f3SzxVwyfsLM6T26O8Rnnp
         oR8Gdt9PToi+0pCdhpEYSgW4A7iShEbLi2wKsnPTu3Pylxwjz/OMVOcT4iYaujtlIRXj
         xcsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036672; x=1796641472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXZWG6L93v7LzAG+eL4QjSOSmiKFme3u8iGYn78Loj4=;
        b=pETDArgoqAO8NA/zPj/vz3p/sAcivDbNG5t1L8oNo4qDZF9c6BHOYexyf7919/nFfW
         UHRCWvoTquVYQNAJaQNlHQ2OsbFDfKBi/CdqFtZLvA9m2dDccAVoElmUZNbptbWyN0bH
         2eIPa6UDSxqkwWfyI/KZWRY4eWD3JlSPTqhHHLheJP2PkA97bWWSZ60FJ0zTFQlYS9Sw
         G8dAPWVilht2/aBnxS7CCtjjWWTlFhSeFbpxVw3jmC4X1LseGRQns0sxES0yaC8LXgIf
         hlPct2ATz8HrfOFcO8tlnfDDievkXZAFR74OMcUXpdAHXCJJB9AOWFZXrf55MiEIau0A
         ZbyA==
X-Forwarded-Encrypted: i=1; AL+hErGh5bw8yoaHZuzu3EA/EzOQINxwN2KuSTYdARtKTp2Gx0HJNzkvCfuP/wsTvJQz60XdKv6XDcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O/trWhGIvrwmB0ECjTbyE6aA31L3eiRenlPsp5LwCywYQzwnU
	uprCm5IR914/ZMdCYgHOlu+qTiF2BdTiQ1lDIDj/cMBK1l87cneYsUE0
X-Gm-Gg: AZFdTZdSTMEz6Ig7tgYr2chFwFdjX62v47i9Z6Kw/I1hrD6V3BChuXZa6D6MwTyxupn
	Z3VpROo/+Roe1MYyR098kJ+7c6w6HZiMW/af3k6SHO7Csgk5fI/nk2bvs/iG6fOJDz6s425Xjae
	eJodVR2F4VaH0XO5/73J/UVnV4R6QY5SGg+tYAdaZbOcHpyAPKOCl7+V7q20rEA3/Wy0wzF5iK+
	iSKZ3M0+wx9H+/qHqrzF/BZDH37prIBPnLqPdwzFuOz73ATLi/iKytYwSwltAcvFdamCfbhRVDY
	tsLtjv3Qwclkz2YJJyJU34M9R5h9JsHK8i9InVHYyz8U6p7VoFGYiDkXTjMXIxaKz7y8fyl80or
	p89fINf/BdkIrEMvSKfT3MNQvkLN3XbZRlTKG8TX7l9iZQ+AB+Q76PZPVsHsqXqtc3LDgfEcNdF
	waIDv3RT+YrwiqTQaRdG2U+O0PeLkeXbXOmAuITdC9NEJzI3jPpDs0VRaF25Ro4VCRg0qYQg3T9
	ohGu7TWmsywhZoGUeGrnNNs8B9SO3UKE217zMEMgFhQ2OicNyBwQj8N8r6W81o8Hi6Ij3R1W7ll
	n6ht2Rj0KQX1lp8vj0draKiSjPP/ecbElN0=
X-Received: by 2002:a05:6122:62b1:b0:5ea:b04a:cefd with SMTP id 71dfb90a1353d-5ee8aea71dcmr18754006e0c.7.1796036672409;
        Mon, 30 Nov 2026 03:04:32 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:32 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:46 -0300
Subject: [PATCH net-next 4/5] net: ethernet: ti: am65-cpsw: Add PCS for
 10GBASE-R ports
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-4-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=5726;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=sBTKx+zoPMH/xG/dB8umcxh7knGN17E8WRAQP+gC2mk=;
 b=Tf8c6cRJIDPiWhIjO2x0lmsY9ZOMeotusyWfIgDCoS7wVLwnXAXnsDYve6Rshi7QZEhlkPdNc
 MivJWor+sEUD2lwwfuVVGT2gldGHGFGeMdkzO/JUeItFIou6VfWcmap
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Leonardo Costa <leonardo.costa@toradex.com>

phylink manages SFP ports in in-band mode and takes the MAC side link
state from the PCS, so without one a 10GBASE-R port connected to an
SFP+ cage never comes up.

Add a phylink PCS for the 10GBASE-R PCS (PCSR) of the port, reporting
link up when the PCSR receive status has block lock and no high BER.
The PCSR has no interrupt, so the link state is polled.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---

Running sashiko locally, it pointed out that the
AM65_CPSW_XGMII_PCSR_RX_STATUS_REG register read in
am65_cpsw_pcsr_get_state() may need to be done twice if the
RX_BLOCK_LOCK and RX_HI_BER bits are latched.

Checking the CPSW PCSR registers on the J784S4 TRM register map, these
bits are not latched. They are marked with "R" in the "Access" column,
while a latched bit would be marked with "R/WC", such as TX_FAULT for
example, which requires a write to clear. A single readl is enough for
this case.
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 64 ++++++++++++++++++++++++++++++++
 drivers/net/ethernet/ti/am65-cpsw-nuss.h |  2 +
 2 files changed, 66 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index f04ed95ba2ca8..c49e3db7f5852 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -45,6 +45,7 @@
 #define AM65_CPSW_SS_BASE	0x0
 #define AM65_CPSW_SGMII_BASE	0x100
 #define AM65_CPSW_XGMII_BASE	0x2100
+#define AM65_CPSW_XGMII_PORT_OFFSET	0x100
 #define AM65_CPSW_CPSW_NU_BASE	0x20000
 #define AM65_CPSW_NU_PORTS_BASE	0x1000
 #define AM65_CPSW_NU_FRAM_BASE	0x12000
@@ -85,6 +86,10 @@
 #define AM65_CPSW_SGMII_MR_ADV_ABILITY_REG	0x018
 #define AM65_CPSW_SGMII_CONTROL_MR_AN_ENABLE	BIT(0)
 
+#define AM65_CPSW_XGMII_PCSR_RX_STATUS_REG	0x00c
+#define AM65_CPSW_XGMII_PCSR_RX_HI_BER		BIT(31)
+#define AM65_CPSW_XGMII_PCSR_RX_BLOCK_LOCK	BIT(30)
+
 #define AM65_CPSW_CTL_VLAN_AWARE		BIT(1)
 #define AM65_CPSW_CTL_P0_ENABLE			BIT(2)
 #define AM65_CPSW_CTL_P0_TX_CRC_REMOVE		BIT(13)
@@ -2160,7 +2165,57 @@ static void am65_cpsw_nuss_mac_link_up(struct phylink_config *config, struct phy
 	netif_tx_wake_all_queues(ndev);
 }
 
+static unsigned int am65_cpsw_pcsr_inband_caps(struct phylink_pcs *pcs,
+					       phy_interface_t interface)
+{
+	return LINK_INBAND_DISABLE;
+}
+
+static void am65_cpsw_pcsr_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
+				     struct phylink_link_state *state)
+{
+	struct am65_cpsw_port *port = container_of(pcs, struct am65_cpsw_port, slave.pcsr);
+	u32 val;
+
+	val = readl(port->xgmii_base + AM65_CPSW_XGMII_PCSR_RX_STATUS_REG);
+
+	state->link = (val & AM65_CPSW_XGMII_PCSR_RX_BLOCK_LOCK) &&
+		      !(val & AM65_CPSW_XGMII_PCSR_RX_HI_BER);
+	if (!state->link)
+		return;
+
+	state->speed = SPEED_10000;
+	state->duplex = DUPLEX_FULL;
+}
+
+static int am65_cpsw_pcsr_config(struct phylink_pcs *pcs, unsigned int neg_mode,
+				 phy_interface_t interface,
+				 const unsigned long *advertising,
+				 bool permit_pause_to_mac)
+{
+	return 0;
+}
+
+static const struct phylink_pcs_ops am65_cpsw_pcsr_ops = {
+	.pcs_inband_caps = am65_cpsw_pcsr_inband_caps,
+	.pcs_get_state = am65_cpsw_pcsr_get_state,
+	.pcs_config = am65_cpsw_pcsr_config,
+};
+
+static struct phylink_pcs *am65_cpsw_nuss_mac_select_pcs(struct phylink_config *config,
+							 phy_interface_t interface)
+{
+	struct am65_cpsw_slave_data *slave = container_of(config, struct am65_cpsw_slave_data,
+							  phylink_config);
+
+	if (interface == PHY_INTERFACE_MODE_10GBASER)
+		return &slave->pcsr;
+
+	return NULL;
+}
+
 static const struct phylink_mac_ops am65_cpsw_phylink_mac_ops = {
+	.mac_select_pcs = am65_cpsw_nuss_mac_select_pcs,
 	.mac_config = am65_cpsw_nuss_mac_config,
 	.mac_link_down = am65_cpsw_nuss_mac_link_down,
 	.mac_link_up = am65_cpsw_nuss_mac_link_up,
@@ -2633,6 +2688,9 @@ static int am65_cpsw_nuss_init_slave_ports(struct am65_cpsw_common *common)
 				  AM65_CPSW_NU_PORTS_OFFSET * (port_id);
 		if (common->pdata.extra_modes)
 			port->sgmii_base = common->ss_base + AM65_CPSW_SGMII_BASE * (port_id);
+		if (common->pdata.extra_modes & BIT(PHY_INTERFACE_MODE_10GBASER))
+			port->xgmii_base = common->ss_base + AM65_CPSW_XGMII_BASE +
+					   AM65_CPSW_XGMII_PORT_OFFSET * (port_id - 1);
 		port->stat_base = common->cpsw_base + AM65_CPSW_NU_STATS_BASE +
 				  (AM65_CPSW_NU_STATS_PORT_OFFSET * port_id);
 		port->name = of_get_property(port_np, "label", NULL);
@@ -2848,6 +2906,12 @@ am65_cpsw_nuss_init_port_ndev(struct am65_cpsw_common *common, u32 port_idx)
 		return -EOPNOTSUPP;
 	}
 
+	if (port->xgmii_base) {
+		port->slave.pcsr.ops = &am65_cpsw_pcsr_ops;
+		port->slave.pcsr.poll = true;
+		__set_bit(PHY_INTERFACE_MODE_10GBASER, port->slave.pcsr.supported_interfaces);
+	}
+
 	phylink = phylink_create(&port->slave.phylink_config,
 				 of_fwnode_handle(port->slave.port_np),
 				 port->slave.phy_if,
diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.h b/drivers/net/ethernet/ti/am65-cpsw-nuss.h
index 7750448e47468..df2a6ef866ee4 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.h
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.h
@@ -38,6 +38,7 @@ struct am65_cpsw_slave_data {
 	int				port_vlan;
 	struct phylink			*phylink;
 	struct phylink_config		phylink_config;
+	struct phylink_pcs		pcsr;
 };
 
 struct am65_cpsw_port {
@@ -47,6 +48,7 @@ struct am65_cpsw_port {
 	u32				port_id;
 	void __iomem			*port_base;
 	void __iomem			*sgmii_base;
+	void __iomem			*xgmii_base;
 	void __iomem			*stat_base;
 	void __iomem			*fetch_ram_base;
 	bool				disabled;

-- 
2.43.0

