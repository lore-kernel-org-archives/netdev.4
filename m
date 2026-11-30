Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002264;
	b=bES6AGOHAd+vcduzAT4+ekPKGxZkm6iw+rszBVr+j1kLh6XSZk1j+7um4g6Cxow3CWWO
	 8tt1OLkwBooT5fpsdnJEKQskbZRtO9v3Ocwa+ehNSYBkZlWFyMqSXrop4eo7HYNKXZRBu
	 d2D4zcJ6soGKBzO/BXlO6b6jzRxpnCxOdJ8FNY35qmrKzh1hqFoOI+ODWWnA3Lt2PgCTl
	 jtm908GOKZtvwl9Y8Ow0bi1mGfpm2pru7PVIhFeQrZtp5aL3kYs3TGp7Q3DooNtLmYyZx
	 WNFTWs8C/56q3NCvcimhsNigQGQabXSrw1q94FJKS+O616efHGzPHJy+ucizwgcJcBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002264;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O7liJwjuiHxQMM1CbyDSVXpK2CEHOQhsn3wP3E9G5fc=;
	b=EiooP3oRx4UobfslLVfL6Nbfi6eOd8gxe3awWTa0uQ9XyGzqHHhjuVRtVIKeGnkAtCiZ
	 o3hST0oas9JdxgVMrEh0pnCaxWa9OGaWKTbq1SBQJ2eXAjd9PrUKnKdFTsD/vOpJcEfm1
	 xvHWvTjdCn6dlXNa/uagoPQVV5linJjCJf6he64yNcAzXkQnd4GL1SI1ITcG0PtA68OH2
	 rrtMkIk5zglqFsExOcffKYHJ6NGCztp6srvKA2FJkh2Wgn26HG7GluXNDezyBIRnf/stT
	 J7vsexfb2S+WF4yrgkrouEcXtIA9iun2mQNMttWjzu/u4atMmJs6KW9Wf4WUG4xo4Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=bdfXE9zm;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAC4606A31C;
	Mon, 30 Nov 2026 01:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CAC4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=bdfXE9zm
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 859E6411A9;
	Mon, 30 Nov 2026 12:30:56 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002256;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O7liJwjuiHxQMM1CbyDSVXpK2CEHOQhsn3wP3E9G5fc=;
	b=bdfXE9zmSrxUYQsTmya4omNY5UizV+kmvalOvrNkGFWuHtBkEX8Bh40LqZbW2VBGPlqZc6
	YxrdqncUhyJP+UiNJbcDurkmVaswBwgcBct/YVw915gajUx8q+hbsj/zIP66GeOHukbH/z
	C66ftFvtev4cMs86FOHJEwQT92CBNAZH2Ni0o1SXFaIHPlJ5YpA0jNlbdrA7x2H7fdXxtD
	pPWmXWZZiqynif3UKX+P3FqseVUwTkrQXHDubFzcXYKGxePsNRiOTsEe9yAOISCpYJxHTe
	RmZqGgquONaD6gSvSIJoKtSErwJL11I+J5sPiFd9j1WCL/lIhpTRnH5sPY2KzA==
X-GPT-Reason: legitimate; this email is a technical contribution
	to a software project (Linux kernel patch) which matches the personal
	mailbox of the sender (alastair@d-silva.org); the From domain matches
	the mailbox domain, and the content is highly specific technical
	documentation regarding hardware drivers for the Orange Pi 4 Pro;
	no phishing indicators, urgency, or unsolicited marketing are present.
From: Alastair D'Silva <alastair@d-silva.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 7/7] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable GMAC0 Ethernet
Date: Mon, 30 Nov 2026 12:30:02 +1100
Message-ID: <20261130013002.3513695-8-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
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

The Orange Pi 4 Pro connects A733 GMAC0 to a Motorcomm YT8531 Gigabit
PHY over RGMII without PCB trace delays, relies on the PHY 125 MHz
CLK_OUT for external GMII TX clocking (allwinner,rgmii-clk-ext), and
powers the PHY and PH bank at 3.3V via AXP318W swout1 and swout2.

Use phy-mode = "rgmii-id" with no tx/rx-internal-delay-ps overrides so
the MAC/PHY pair handles standard RGMII timing (MAC inverts RXC via
ERXIE and PHY adds the 2 ns TX delay).

Add the reg_swout1 and reg_swout2 switch regulator nodes and enable
GMAC0 with its reset GPIO and supplies.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 374287d962a8..59d3a699c9a7 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -15,6 +15,7 @@ / {
 	compatible = "xunlong,orangepi-4-pro", "allwinner,sun60i-a733";
 
 	aliases {
+		ethernet0 = &gmac0;
 		serial0 = &uart0;
 	};
 
@@ -23,10 +24,32 @@ chosen {
 	};
 };
 
+&gmac0 {
+	assigned-clocks = <&ccu CLK_GMAC0_PHY>;
+	assigned-clock-rates = <25000000>;
+	phy-mode = "rgmii-id";
+	phy-handle = <&ext_rgmii_phy>;
+	phy-supply = <&reg_swout1>;
+	allwinner,rgmii-clk-ext;
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
 
+&mdio0 {
+	ext_rgmii_phy: ethernet-phy@1 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <1>;
+		clocks = <&ccu CLK_GMAC0_PHY>;
+		motorcomm,clk-out-frequency-hz = <125000000>;
+		reset-gpios = <&pio 7 16 GPIO_ACTIVE_LOW>; /* PH16 */
+		reset-assert-us = <10000>;
+		reset-deassert-us = <150000>;
+	};
+};
+
 &mmc0 {
 	bus-width = <4>;
 	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PF6 */
@@ -36,6 +59,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&pio {
+	vcc-ph-supply = <&reg_swout2>;
+};
+
 &r_i2c0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&r_i2c0_pl_pins>;
@@ -64,6 +91,16 @@ reg_dldo1: dldo1 {
 				regulator-max-microvolt = <3300000>;
 				regulator-always-on;
 			};
+
+			reg_swout1: swout1 {
+				regulator-name = "vcc-ephy";
+				regulator-always-on;
+			};
+
+			reg_swout2: swout2 {
+				regulator-name = "vcc-gmac-io";
+				regulator-always-on;
+			};
 		};
 	};
 };
-- 
2.53.0

