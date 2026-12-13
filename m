Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797167935;
	b=zpUXbp89UdirXsNu8ODkW0FSXpH0lhDBDlL2OeGBf+/5hcH5Nra4cyN5eun3QUSWffI3
	 B2z2gNjzeWZQ9IMneqOLXGpGoPJ4/+luGUbTsvBYaTIwsd/pMHJ6fqHSSW9MxPT465m9C
	 kqI4eon4GRKq8P++MDoEtPqpdnJY09I9K8XAFbexa+RFuKZZPnI6XZLXCIYuQ30faA0xV
	 q33KY83vIKQ1QGsLBzitFxKG/ETVUepFQMjnWUOEmWXxkDrF6NDBfk7mVSA4qI5q9u/Jz
	 L8i4K0IiF5mGjA+ecX7uZkxcadfdPjQO7xUHVO1ua9TTIsj1J7cafpiNzWZAX00pf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Fm20VPXIinaCg4eMfs3gWHbYAKS+a5n9Gqo6Nce9VEU=;
	b=0Il6z+YBgSKvOG1EYHY8upE1OtfV9FoTRvsyELt4iAvRGl++xFTiI+gwwj61xzQ+0N4+
	 rk5i1wm68dELq1h0b94xkvcEEx22bvMxopWGMQpAsaT0yJ01pswgPbwJrJusAjDBfTQwA
	 n8P5pqqasNd1LZVqkLLbwSHv/NT5JVEH51noLI3azU9ojwROlGVhDfN1XYgEljtcCzjg9
	 D9PJEi2b9YSxq5GQf+j7rLjTf5MhofAQZFF865EJjVE35EEeDaTXX0XjmKusDIDbadRAB
	 VaoqaDTOpVbRfQKDS5C04vR4VHqxS2054dkiyl+7AIuHC8VuRuns3NaxEh/PX7/Ff0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qIR4e9Tu;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D95C606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D95C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qIR4e9Tu
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1189521b3a.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797167934; x=1797772734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fm20VPXIinaCg4eMfs3gWHbYAKS+a5n9Gqo6Nce9VEU=;
        b=qIR4e9Tu8doXgXCwANvfxy8nABqXaj3WkfVyQ8ls8GnVi4ws9/vnxFniqIRhUiuS+w
         Natpfyxl8EfK1e2P/3PR7C3QgaW+5fDEmj4IyLRVt68YNNQ24IH2QVU108iWYpvnpRBB
         4tJVIX6Kj+0fosj4j5vHGdYtLC2UO1nHfsAsjTZbZBkaaZipPfAqiNoW2cuv5R/NXwPe
         HbkRB8O5Er4D4nPYRXURCUdfMkk21A3ImTbJ+ZD5gzw7XvShabWJs6ey6HG2hfYongWi
         R2SdhC2brPHhKiq63miCbusAZWLnxpFD4VXxho6gKjy5uJsO/pYI+gbkkGGZOxQrt9ef
         MoJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797167934; x=1797772734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fm20VPXIinaCg4eMfs3gWHbYAKS+a5n9Gqo6Nce9VEU=;
        b=eJeXGViiAH9slSw4oNb5ST8E/nWdHYZA19u37p/G/Ui3n7+Gt9thlWi9TLRTxaHe8d
         KCgd7Fi7zCeICIXhJTpmMO8LSR+12RFJ1Z9O+LSy4TR+I/3HVdPS4g+nwkgyc8CnEQ1q
         JDAP/JLUiKbrxgQhO0HZm0dQ7ZlpbDNzTzW7eIW9ixpkpBhWoRjPIEOCoJZfRC5Ftcxl
         x8qYGv7uTpDlTrXv9diVnu8wWrOE2ruxXR6WJoGV43uLbdZlNfInNyxOxw3V+QClwpHk
         6UENerQscvNhBBwhOKQIAPH9fO+iDC9AUw0lWgzY3DvNWGk4RV2S1ZmKBIe6ZvBASrOW
         FK9g==
X-Gm-Message-State: AB4q+uHdWv8Rpq74aRh3MnBQVZ5UF93IC6uHeIwDjvgcel8VuoHPl04a
	AQ3Zm3mvG4iPOVCRP2AwW4y7zrtdjhl/Xe2Oa0jJRgIIPdM3iIyANEAPI1gchDcfEg==
X-Gm-Gg: AZFdTZfP55iu53xc3djiTqZwoQ3UToXDfi5npx29LmvpLDsF//Q8OKfq6A3B+nFeqBb
	xUeCxHXCMG0MtrAlCK1wQhh/mfg3SrgR9IG7PFgh9DuaddmN4c7u4nslNC0kh7ouscYtFgD1S1+
	CksQjuLjuh4e9+WL0yXqTGXTZgLRu1eN38h0mJXLReeSGwbbrLr0iTtlToZMsJiKXg3a+I02rb0
	nblDMqGw54UGIQhuIJ8V188tgwgeCVcgchrSmiCwXzblYBkA/BEFS6uC0/jHM12AUFYyWWOxXlK
	EvmT7gs5eiDKunTeTU7b1uy9wsUTo4lhcAzniYlTf4xVsDITGpCIO0ljG8l4asKliSREcaOhRvI
	BChLalDMXfmA8Ug9bXvdP0/0DiU6AthAfLgquLqULNbkFalEcDQZYhNf3EgauLR7OvzTS4CHh0C
	ImHyRuYRMS9QBF3db0CY8DBImK+9/CnYI6GZHfAfSvUlTBF/jKldmkeX16yD/rJ84hR+aEZ7HZA
	namiZyhBiIc9xcDFXnQI76G0/tYbVJNHAxiVfL0WmnHeIbpQ3r4TUqfHE8NVKf7r7mINtKfaCdt
	xwzrSjAcbsRo18AlTYO0H7BSNZh4C4jQicwMbLazar5YfssXolc+BoYZLHuVp8EPq41+L0znDf5
	9BiW2xCcqqQoJ1y7bRfusXMlhQt8gruPntGMiYmZY
X-Received: by 2002:a17:90b:4406:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b8e067f01amr3201074a91.30.1797167934402;
        Sun, 13 Dec 2026 05:18:54 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm10984125a91.13.2026.12.13.05.18.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:18:53 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Dinh Nguyen <dinguyen@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Matthew Gerlach <matthew.gerlach@altera.com>
Subject: [PATCH net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later
Date: Sun, 13 Dec 2026 20:18:47 +0700
Message-ID: <20261213131847.1084001-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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

On Arria 10, Stratix 10, Agilex 7 and Agilex 5, setting
altr,f2h_ptp_ref_clk on an EMAC node does not switch its PTP reference
clock to the FPGA: the PHC keeps counting the Clock Manager's clock.

This was found while developing an FPGA PTP clock design for a Terasic
DE25-Nano (Agilex 5) using altr,f2h_ptp_ref_clk on gmac0: checking the
driver against the HPS documentation and reading the System Manager
registers on the board showed tsn_global (0x40) stayed 0 while bit 8 of
tsn0 (0x44) was set instead.

On Arria 10 and later SoCs, all three EMACs share one PTP clock select:
ptp_clk_sel (bit 0) of emac_global at 0x40 (tsn_global on Agilex 5),
rather than Cyclone V's per-EMAC bits. Since commit 40ae25505fe8 ("net:
stmmac: socfpga: fix phy and ptp_ref setup for Arria10/Stratix10"), the
driver never writes emac_global, and instead sets bit 8 of the per-EMAC
register, which on these SoCs is ptp_ref_sel (timestamps from EMAC0).

Set ptp_clk_sel in emac_global for the property while the EMAC is in
reset, rename the bit 8 mask to
SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_SEL_MASK, and stop setting bit 8 for
it. Never clear ptp_clk_sel, as it switches all EMACs (the property
belongs on every enabled EMAC); the clock rate still comes from ptp_ref.
On Stratix 10, Agilex 7 and Agilex 5, System Manager writes go through
TF-A, and upstream TF-A refuses access to emac_global/tsn_global (a fix
for tsn_global on Agilex 5 has been submitted [1]); if the write is
refused, report an error and continue.

Verified on a DE25-Nano with TF-A patched to allow tsn_global [1]. With
a 50 MHz FPGA clock and a 400 MHz ptp_ref, tsn_global became 1, tsn0
bit 8 stayed clear, and eth0's PHC ran at 1/8 rate (versus 1x without
this patch). With an FPGA PLL supplying 400 MHz from the board's 50 MHz
oscillator, eth0's PHC stayed within 1 ppb of an FPGA counter on that
oscillator, about 4.2 ppm from the HPS clock.

Fixes: 40ae25505fe8 ("net: stmmac: socfpga: fix phy and ptp_ref setup for Arria10/Stratix10")
Link: https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/57900 [1]
Signed-off-by: James Clark <jjc@jclark.com>
---
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index bd0886058fc1..29092b8ca824 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -27,7 +27,9 @@
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_WIDTH 2
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
 #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
-#define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
+#define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_SEL_MASK 0x00000100
+#define SYSMGR_GEN10_EMAC_GLOBAL_REG	0x00000040
+#define SYSMGR_GEN10_EMAC_GLOBAL_PTP_CLK_SEL	0x00000001
 
 #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
 #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
@@ -449,6 +451,7 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 	u32 reg_offset = dwmac->reg_offset;
 	u32 reg_shift = dwmac->reg_shift;
 	u32 ctrl, val, module;
+	bool fpga_intf;
 
 	if (socfpga_set_phy_mode_common(phymode, &val))
 		return -EINVAL;
@@ -464,22 +467,31 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 	reset_control_assert(dwmac->stmmac_ocp_rst);
 	reset_control_assert(dwmac->stmmac_rst);
 
+	if (dwmac->f2h_ptp_ref_clk &&
+	    regmap_set_bits(sys_mgr_base_addr, SYSMGR_GEN10_EMAC_GLOBAL_REG,
+			    SYSMGR_GEN10_EMAC_GLOBAL_PTP_CLK_SEL))
+		dev_err(dev, "cannot select the FPGA PTP reference clock\n");
+
 	regmap_read(sys_mgr_base_addr, reg_offset, &ctrl);
 	ctrl &= ~(SYSMGR_EMACGRP_CTRL_PHYSEL_MASK);
 	ctrl |= val;
 
-	if (dwmac->f2h_ptp_ref_clk ||
-	    phymode == PHY_INTERFACE_MODE_MII ||
+	if (phymode == PHY_INTERFACE_MODE_MII ||
 	    phymode == PHY_INTERFACE_MODE_GMII ||
 	    phymode == PHY_INTERFACE_MODE_SGMII) {
-		ctrl |= SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK;
+		ctrl |= SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_SEL_MASK;
+		fpga_intf = true;
+	} else {
+		ctrl &= ~SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_SEL_MASK;
+		fpga_intf = dwmac->f2h_ptp_ref_clk;
+	}
+
+	if (fpga_intf) {
 		regmap_read(sys_mgr_base_addr, SYSMGR_FPGAINTF_EMAC_REG,
 			    &module);
 		module |= (SYSMGR_FPGAINTF_EMAC_BIT << reg_shift);
 		regmap_write(sys_mgr_base_addr, SYSMGR_FPGAINTF_EMAC_REG,
 			     module);
-	} else {
-		ctrl &= ~SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK;
 	}
 
 	regmap_write(sys_mgr_base_addr, reg_offset, ctrl);

base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1

