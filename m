Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460649;
	b=JuJdh6BB09+mMD8SRnQgyIcNGo95/FzHed4fwseWXlk1OXAjXLLXqDTwTNzcsPXziYJ+
	 2TH96eYNy1q6FDfRXesXDSoKXCiuTIxMCMvEwMD7+huFf1vLsoIyhNL2gj8FSInbu7Up8
	 kT0EGih2jOYSEMmX7jk/1mX6fjo6wKIhvhF2/Vz7TE/MFSlI00gqUIdd7T156uMgCFa2Z
	 puum1vTf3UgnhwMJ9in0vBdqWwL/dayS8SC8p235qAx7zGpvFrAh5B72UZhceVmOIIOET
	 rvgqot1ZH8lIm0ELbsU6v6X76kekOsqCRkyJ4KQnF8oHS6e6WoSzRFYDwTbPJYlXYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=;
	b=y+E0NCsve4TDW5A8lPX7mWtj5TvlTOlB/yh1lYJ8XKRE8xBQ/G8Qmx30m1CWcX3wJ6C1
	 j6iKqibNJZPeGLjU1Glhlqq1wnQr9POYU6kdmzSB3R5gu1BVH/+PwXc7W/SzSF5VmWiOO
	 f8X1iwILe7gnEGu48a8HW7wpye1kkHGIfzdBGY9idIo9xNNqKIGmHIqeUnxT0DxZ5nMQa
	 ZLMq/uHPrI6SRJi44P7KsihidNu7gQcm2DRy+epvM9OMyu8XPItuEhJ+LswQJOE5NtYdJ
	 MzV4qrktspiTrW50BN145BcDHEGAKQgRUMAqd3f6C3nG7Rem7bSDhzwok9E1fTH0xSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qJNtgqvS;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC80606A337
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 08:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC80606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qJNtgqvS
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f052ae3c86so11423245ad.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 00:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796460649; x=1797065449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=;
        b=qJNtgqvSK/XFUXZ/vZXVRX1fU9GeeEvRoC+kAG52LZ+o2ycSKkzoUNaCJMG1Ql9Jcd
         EMAWzqedDn5xmgh/SV1MaOGyjuUnn0URYtdN75giSXcxqZr4psJh5bC1Ez6Srpzfw0Lf
         v8oOt+P/sMqF4FPdKMYaJos+vj7p/ZfkIZ5uO/ksen2WIpyxzlT5i0aFwDkm1glZw5F/
         y6FYMG0XXUt4BoRrMCyAHIcgzWJUaN9s36jI1/N2sCCM+dBOcW2ieQJbI8gwO7nwBWoL
         IwVjkcmr1MWkZJBzSj16XZjkrtfXXpwCzn46C80b3nRIBPA2WHt7ZvvaiYTELc9wefVZ
         GwUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460649; x=1797065449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=;
        b=O1q6b+nWlNLLQVeMSkWtnbLu0JRuhOtUQZkABkHcdUvbfEWr5MFftAoOD8qb9xKvHZ
         SfubzR0k38XQdB3tplPW4q58UjtmxPVoU/N2vLLiS5iOLQXrDISwdMGtoIqg8bI5nuIC
         QtbkCtKRDyOnG9q7ptnonesQTKUDVCNulRJIHw/+clRoEp7MdEypUZPkm/NHng7Dghco
         L5/BXDcswYwvEDXzhLHn9sahegM/4JbB8UAbEjc0zbGISnTi52gjIUA3sd0/IHC3ja9r
         oozaT5Hx0IBIUDLrjyiJBV3pWlrDiBk+rmQFgOuClDljRyE1STS1ic7eWfy/hiBqDtja
         jNeQ==
X-Gm-Message-State: AB4q+uHU7i2ZHLNK73wXI2RPkr8+IXn80QWAdAjvYJQKmhWU0t1aHBiu
	O27n8kYh/b8O6sl+1rhnxwL+0XFddUQq6h6OwbXD8JepJzCB3o3Tl1QI3of+NCBl3Q==
X-Gm-Gg: AZFdTZevmpMHsAHS4XLWbuiLwpH+UGCLHEHzXJg5UYRZThOk64kUIAdjxMx/L/qZEfX
	KIT0PmdaBMvM1qpOQGkM3EkyLfjFzy1VC/qRBHeN4bO6ENaHkOCgp71HG9rS2XFc4rETaNk2i+/
	pceGwPCa4QjRs9XBhAm5NbCGz++Em5/++UHchSigGaUcgl0xYtjeQMk8W+uOAzCp2gj7OctOm+5
	n8Fn1KStMsXeLDB1sGYB/iv0bO3XJOCvIo7l/c2EPdNGsxQvu2SUyoAHuQNbKc5JZClNzPC4oHu
	gBiwpZ2XPPEbaJEIfUsBAb/MymvpByKNpcyGOq6MalKQCY8O20CHjNPUUtlpyNQszUwDz8S+5i2
	cKOJmsmTpH1xOH0Io2r/i9pD2do985LKvQU+8piVmnU5Qvd3kUO85322PlsjSEbmNr775rB63iB
	RPZ5rTm/DBGHFbuzxeRZdUJGR1pLs5CWF4RI11pNSdn7BXN2rsFWCxW2jWVLOTEHQyiUeV0EJk4
	x/Q+l61efX4mJv6NFiRO75yt9E5792kqnLqODVKg/1/kmAg0QYxCx6PgKpM0edUiW/8aItVurMB
	dGmRGSmf81Slx1bSIuz/ZOESMjh/v4DkVWwBZz3vhj0WClCO98JYLClYCBvX8uctDK1BHcbgepN
	u0k9W9j8aJO8JrD+poJb8ZX3N1ZL9kkfRbk8azj0K
X-Received: by 2002:a17:903:3788:b0:2f1:6bb:55e0 with SMTP id d9443c01a7336-2f1ba2255femr39130305ad.47.1796460648714;
        Sat, 05 Dec 2026 00:50:48 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm24884125ad.39.2026.12.05.00.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:50:48 -0800 (PST)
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
Subject: [PATCH net-next v2 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat,  5 Dec 2026 15:50:32 +0700
Message-ID: <367360b84b5f2ab80a55da37c9f59428e680a019.1796460469.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796460469.git.jjc@jclark.com>
References: <cover.1796460469.git.jjc@jclark.com>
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
---
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 76922cbc4526..921ba831edfd 100644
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
 	const struct socfpga_dwmac_ops *ops;
 };
 
@@ -154,6 +156,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -493,6 +497,21 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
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
@@ -703,7 +722,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 };
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
 };
 
-- 
2.56.1

