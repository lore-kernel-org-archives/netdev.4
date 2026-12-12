Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035362;
	b=QoTdfYM9CEwRQdysvgQd2FSxXfp0Qpu/BkzERzc8fgYecC5gH4PASX3grugAbroL0kya
	 Kz7IvmoeVCiA0yFmWEcRyC69/OFWlyQhvWqqwmNDgtmDMrg620YLkn+qdNScj9V8unP5L
	 6jo2j/3u897SA9elFfqwTdpKfRN0dMYycS8t1B3eTziQGgQPYFo7vtP9819rjIC1uyePL
	 zkNPl1a3Wi66zmyICiNuBG2PCOwIwshZMTe4Prb07RXBX+ypmKbnuzibXETnz3J1poJLD
	 /pwjzSu2BIxwnHe0JoqY1/g8DqkFuqH8KcMLRW4voy2KfsJJ3JDrh7Nw3fOZZJAiM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=;
	b=H72jTmYBzn/583i8e6zjuQ2Gg+xRTSfbi2USKW36cvU19Wmp1dpPtBG8vqN9NGq5CLZl
	 G0Id9IPvCwU7YSK+ED2ckidRlBPYBfPPxOzOJtqznnO+rEl9yXccrc8qgtyA5pnDqGT+f
	 JhgpoCH/DG+c77+fTvwOQsVN2edqoq0YtC0ASHt6ijJTiWLEr3SKNd7KiWVKvpF9YJCZ5
	 uPtrr8zKCQenCnI5Ub9VlZOgPnNklF6K9zwUMaVN2XydOgKQCHuJD21GPdZ89f/Jusfpl
	 gPic6oq8WP3aF3Y0w+JOIESNrO8jYtawV6WSJAFlBqtdgZoFna7eBLolVxWZuyFBMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nko6zzvF;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FA9606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nko6zzvF
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04e3bf46dso12605105ad.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035362; x=1797640162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=;
        b=nko6zzvFE4qTe//Ke24X9tBR71LIfUfk95oIaXBx1TOEAi5ankoUl2T8cDJsg+AXFU
         2iTjO0fJnYKZU2PdLg0fNofTDlD5kbDYYJbOVdc1vDR6/8diOEG9D2CoJHZILOdLnaog
         wBZOy4gcACls9Dg8HYx8Dd+hAruApGlUwbw8+VtuX2yJi638Kba9LlSPw4absFZcL4Te
         Ear50m4xT0/eIwmsPMeM92tww9bf6HJD25NhDECSziNkV0/UDSpbIUhog9/XJNfUHuoB
         ClxOMTQo5ijBwDL/99/UU3U7iOFBSsa9koQrFB/ssiaRbHfI+Kn33c63zkpg6ReEZFt1
         e6vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035362; x=1797640162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=;
        b=yzbbdXjJQqNe0M90ARNF8L8egIDwoHIF4vAOvqwNBQXfCD6OdmcObEXNmWRxC3K/3k
         aN5yP6K37MoOfyNRoM9rw4A1ZHi11xaC7eXF+5xs6xBagkineq1AYxEU+qcUDeBa35yn
         XhiozMGhKia+tbvUjIA3mf3vHoW7TgSOk3dxtAVQ3SDjf8hEoSawR4g/JCSAwpp7jYkW
         0K/1DrLSZYLNyrt4R8v05IvFGwf3djRT/Hy1ZnoGiy7tLTuR7o+pSAiSl/+oRZBR1n3f
         C4jqTGrIbmYkooBX+bN970HDjC86Wwn+/DqG4n+oDkwJWDRiQpkll0IR1lFialo7hBLU
         LbTw==
X-Gm-Message-State: AB4q+uHdLMhyI9Ivi5/CETV9gX5px7TNLdBZZaIeTfRwNKOY9V+ZWhL5
	7xScgSyfPPxuzTwbwBmh0y8VrxcGVFP1+3+k5fyvKycdk44mwmO/z7DuaHovzfYIxw==
X-Gm-Gg: AZFdTZdTz1RNuwwFAGuX8Rcr+ZLajBaDN/s7AiRN2/V2HhJjacBMOygRUj4SQQEeFMR
	SjmR6p5gQVfIl0MufEeO1kaaFxz2d91nhILAaUr4bEj85TjR7jxyjlHBTDk/ZZvkIb8R+65teHx
	YiH5lRRsBBUpKSER03OhXofmjutBVohHY4HIiuCoHVFcm0SooA23mcb/60e8Ebkho/5N36OUiKE
	l3rbBqvDRQXIY8BKePFAdR9DOEYHUTOg1S/7a9FtD7FVfqjImDsWY/QtMV7mwHcyL1UekJgG4XR
	cbKOrw+t/AKCR/BSfjoRQtRr5gDx4wu0YpKErh6zvJKY6e92i3SbGZc5vqL7jwyz1Ac3j5oElXK
	zAaacnH3Y7KbKZZJCKNt2zlHlMpOEbsZlQ37Y6wUlrmr//Q1FLQGXpj8+Q4g5wh5QNVRKiz7/Vh
	CGC7bEynYfi4L8AgVgaslqPtx5sOO9W/QUh4zppvoffBYc9wBos6mHVu7wsXxzULvusCbWLXavx
	PAEaNlWmj54WcJkfspNPKeUfULJ87eGSUT3fiZaxLEXeltU+O2qpmnTFRKpBH6Hdb+KHH+x8j/k
	L/fdKG4Rog/+ro4ey69bkptwUE7NP/w3PCT84ISog2dBxid0mzsmqG0gB8zF82fGWE4w7Q+7Gop
	fwDTu+Jc95TjkEhXJMos=
X-Received: by 2002:a17:903:22c8:b0:2ef:ddd6:716a with SMTP id d9443c01a7336-2f47ba0b837mr45608405ad.50.1797035361713;
        Fri, 11 Dec 2026 16:29:21 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:21 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat, 12 Dec 2026 07:29:04 +0700
Message-ID: <d92d24a3bb46b3534e693fd1042194f899eb8fa2.1797033254.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797033254.git.jjc@jclark.com>
References: <cover.1797033254.git.jjc@jclark.com>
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

Add a set_phy_mode() for Agilex 5 that sets ppstrig_sel when the device
tree has altr,f2h-ptp-aux-trig, clears it otherwise, and then calls the
gen10 set_phy_mode().

Tested on a Terasic DE25-Nano, with a separate series that makes
external timestamps work on XGMAC: with the property, external
timestamp channel 1 reports one event per pulse from a header pin.
The EMAC's FPGA interface (fpgaintf_en_3) was disabled during the test.

Signed-off-by: James Clark <jjc@jclark.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index bd0886058fc1..f2f60d6a51a0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -28,6 +28,7 @@
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
 #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
 #define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
+#define SYSMGR_AGILEX5_TSN_PPSTRIG_SEL BIT(4)
 
 #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
 #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
@@ -69,6 +70,7 @@ struct socfpga_dwmac {
 	void __iomem *tse_pcs_base;
 	void __iomem *sgmii_adapter_base;
 	bool f2h_ptp_ref_clk;
+	bool f2h_ptp_aux_trig;
 	phy_interface_t mac_interface;
 	const struct socfpga_dwmac_ops *ops;
 };
@@ -155,6 +157,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -494,6 +498,21 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 	return 0;
 }
 
+static int socfpga_agilex5_set_phy_mode(struct socfpga_dwmac *dwmac,
+					struct device *dev)
+{
+	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
+	 * from the HPS I/O pin multiplexer. This must be set before the EMAC
+	 * leaves reset, which socfpga_gen10_set_phy_mode() does last.
+	 */
+	regmap_update_bits(dwmac->sys_mgr_base_addr, dwmac->reg_offset,
+			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL,
+			   dwmac->f2h_ptp_aux_trig ?
+			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL : 0);
+
+	return socfpga_gen10_set_phy_mode(dwmac, dev);
+}
+
 static int socfpga_dwmac_pcs_init(struct stmmac_priv *priv)
 {
 	struct socfpga_dwmac *dwmac = priv->plat->bsp_priv;
@@ -706,7 +725,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 };
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
 };
 
@@ -729,7 +748,7 @@ static void socfpga_agilex5_tsn_gmac_setup_plat_dat(struct socfpga_dwmac *dwmac)
 }
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_tsn_gmac_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_tsn_gmac_setup_plat_dat,
 };
 
-- 
2.56.1

