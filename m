Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113780;
	b=wM6eOWqhocxWo04nQzHGBiMmG9keiJFvdL5MVhLeykYq1oO4mSvJApyXzmrF3IZOGNly
	 coS2PvvdyJCdz4nMUmIsFqJSohSb8PObR2cmqD/m3m8I3JEjdxOijcN8pPO9kQ9E1D4ty
	 rLH9PAEhY5C3elsQhR16qaPn5gM5fphNWeKIJqX86VHI+PAgO9DTENxs0p2g6cbqbbo7r
	 d5oWF05ei7yH9NjCtuSWkWFRQeNbQ8/zKEcAa1QumvrH20mT5sc6R1bzZZAi7VtVXQ5tW
	 m9mfFa4omBgVUUrZmDTbWE0ucAcsKG248PBvOYEozhRbm7q1uuvz/xpDWCe21lFvyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=;
	b=SjZNmQ50rcNIurfC1JVT6NTk8zY1mgavCWsHq8FiqTawcb4i2aUjzVIbsk2Daeqd0tSZ
	 pCJn/40e34/d292Cmiz6bzxzuIr6tEINUGIH2cl49AdxZPMrZT0+EzG5gbr9iYyl/8tWK
	 7DFf3eKf5X3i8D7MzaR1WLhMpdwsLaLbmaen1PjrBREaksevUpo5mA5SW1hijBIFht151
	 Nk0RMjRwJn1Rd6Z7aoA/EO4WzctBJhqNfBZ4qiF86h4GHtpNmHzJy0A4YOYwD2fLKDMfm
	 AvxoojFO+P873bqCNgQ1ZwNqnZryke6VNLDQ0GftGmjDPIJnu16MZsnNA3REFHae4Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gcWMPfFv;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35402606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35402606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gcWMPfFv
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso8055840a91.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796113779; x=1796718579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=;
        b=gcWMPfFvdERuMvwwfdo/nZV243GkzHwuBOGpiG51e2eab9+Z1/NI6ffwZeBfE6JxA2
         XIkwhSJ6tjpfaj5vCoGzdDoY7n4KUV6EG3ChsRNow2+oje1qxoCNLmwPLgvxmhGieWHD
         0lKxvkKaZR7UHFdRXnJ6jdGF/wHxE3Lc2dqvI5amuKxuQyaIqyJPis1RjEKsv9NmmK9c
         zgYCNo8nODGXO1ZNBy9HlOrm/BNu5Zm1QkO4UMyFBk+jzj7Ove8D4S/GUDNKV5Epsekp
         FyRwnpgv/kEFIuY2TK2LorBXhIRqlOHF3tO7odT1QenWH5KAjQ9cRe2dM9oqh98bqC+j
         pPlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113779; x=1796718579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=;
        b=lhko0K2ff7HKezEp4CxFt1lSTQU8qasM26lUPUSaSE+MlILTFLspwfToI1NusVqFS4
         FnLpxeRWSmdyr/0Oi5h/7Pwo4v0UaQK9B5yQ252VWWyz4gdlpeNus1Kgzgl5YQnafx/E
         rZht4qtutXGdYxTZw7BnO/22ksOmWpYaAeoHK+/ZJ2bt71yGMecXhAgykgazUzkHBToH
         6VAKuSN+UTKRbC3BRDnLFAHkqrVvPOLxDZZKul0XHbOlfyrZXqOndfEJ9MO80GoXqEX6
         EhyJW7GjWrgGLcZYLGYXt807GOQIofTtHivgzEAyh+LwyPWw8S0AwsL5sEqWtTGrJTd3
         4q3g==
X-Gm-Message-State: APuU4Z/vsqntMvvZ/wfvUXiSYYySRVcMMXlCRpsq4i7U7cu+c47Ei5It
	wb4Z3P2Vb7iJeDZ1thHeLTECGWz3Nu4mAjwEf0vuHr2v4grzl3QWuu36wKB6vDkqhA==
X-Gm-Gg: AZFdTZeeke+jz1/ZxYdkrrkBcEImA2tLcguJ/mt/7SyTP7LGxhqjOlKr7v1T40iL0DW
	W5Gm5SeESU3JuoLmb5pBahoWmD/x1aaayXd8s1tQVlu6ENBX9RhFbkybaRCuROeYj+8gDTkOMOQ
	IwLdeQvPim+a5RfvFbAEKgIILK0+fIvD21jdQFoL+5H9KXh+1Bv6E6yT+e7OetOwLhkmf2ZgVVr
	zRd6tQRQo08eyYKHKR3wiu0RzjeplToJ4RU3h1nT36p/xLwynSsOJGNaWEd7aUA2PK+xQctgCEi
	aMX7V4zYMCuJjRk0mjB98NJsuUq1cZj+3f+pTKsLR0RUCdb5Nu2ksr+hWEDxiAOaTnjPbn0EMpS
	jvtLSeOwcAF0oKtmid5f7lmgfPFldolNfDdz8fYPizxW5NfGwZO7SbiLSIQTzcHokmorJhpg9dn
	I4wyYkoxUfQjW/7f9Ut8oUBJ1Br6RYcWGoj397ub8AsC7DNuWNbwFPSEeZdcZnpRwSKjMz4XSZh
	UsvRx2JC2LbP5RRVLaoA+0uzkFHbF4f7FXHlDfcF2oKK8A1kugPS4XlLvzNDS/XHOuU2KO7Jcug
	+iekk9IdDERlMigzjAYxWdpwk9vULqscp4dcdDu5AgxxLAw5PdE9v/m6ui/u/vVxyvc8F+aiT80
	I8YhKyWyScrf0uYOJMA==
X-Received: by 2002:a17:90b:4d0a:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b41c8fe203mr38606915a91.11.1796113779354;
        Tue, 01 Dec 2026 00:29:39 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm41081844a91.5.2026.12.01.00.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:29:39 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Tue,  1 Dec 2026 15:29:23 +0700
Message-ID: <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796106489.git.jjc@jclark.com>
References: <cover.1796106489.git.jjc@jclark.com>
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

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC.

The EMAC's trigger input takes its signal from an HPS pin unless the
ppstrig_sel bit (bit 4) of the EMAC's tsn register in the System
Manager selects the FPGA fabric. Nothing in the kernel sets that bit.

Set the bit when the device tree has altr,f2h-ptp-aux-trig, and clear
it otherwise. It has to be written while the EMAC is in reset, which is
where the PHY mode is written to the same register.

Tested on a Terasic DE25-Nano, with a separate series that makes
external timestamps work on XGMAC: with the property, external
timestamp channel 1 reports one event per pulse from a header pin.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 4e0187ffe0d3..0a706624d285 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -28,6 +28,7 @@
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
 #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
 #define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
+#define SYSMGR_AGILEX5_TSN_PPSTRIG_SEL BIT(4)
 
 #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
 #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
@@ -56,6 +57,8 @@ struct socfpga_dwmac_ops {
 	int (*set_phy_mode)(struct socfpga_dwmac *dwmac_priv,
 			    struct device *dev);
 	void (*setup_plat_dat)(struct socfpga_dwmac *dwmac_priv);
+	/* The control register has the ppstrig_sel bit */
+	bool has_ppstrig_sel;
 };
 
 struct socfpga_dwmac {
@@ -69,6 +72,7 @@ struct socfpga_dwmac {
 	void __iomem *tse_pcs_base;
 	void __iomem *sgmii_adapter_base;
 	bool f2h_ptp_ref_clk;
+	bool f2h_ptp_aux_trig;
 	const struct socfpga_dwmac_ops *ops;
 };
 
@@ -154,6 +158,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -481,6 +487,16 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 		ctrl &= ~SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK;
 	}
 
+	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
+	 * from the HPS I/O pin multiplexer
+	 */
+	if (dwmac->ops->has_ppstrig_sel) {
+		if (dwmac->f2h_ptp_aux_trig)
+			ctrl |= SYSMGR_AGILEX5_TSN_PPSTRIG_SEL;
+		else
+			ctrl &= ~SYSMGR_AGILEX5_TSN_PPSTRIG_SEL;
+	}
+
 	regmap_write(sys_mgr_base_addr, reg_offset, ctrl);
 
 	/* Deassert reset for the phy configuration to be sampled by
@@ -702,6 +718,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
 	.set_phy_mode = socfpga_gen10_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
+	.has_ppstrig_sel = true,
 };
 
 static const struct of_device_id socfpga_dwmac_match[] = {
-- 
2.56.1

