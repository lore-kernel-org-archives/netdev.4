Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002235;
	b=FNczOZU5R5zfdj9N95xCV+Ev2MdsLwzqO9X6AcC+B8/lfA2n4w28N2rKWzqbMvVPd8RR
	 hp5gQwhP8jrgA7LASqO2bIDI+Idpe+2A80mBcTw82NB/ivY8daO80vODPEzI0BoHkKToI
	 sCuiMnYVeouQbVGIuwT9w/xr1lD8jrExjoUlpMr8PTHNij+qT3lvj87fPiW3tW3MYn2lQ
	 eB+07LTvRE+CUXx4NVoc9i0AEJTRF2qetKwOL2GynbtQhv2n0otL62jMHg6hibA6dVqEk
	 vlO1dV/wsBlCsdf5efQXzXkKB7Y1SFtSDaL9VhaoHEQE0O011fM658u2PQ0RHhkzbJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002235;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9m25Xgdr6LPPLapZY+oEIfCUerDp2RrKHN/r9OCN4nA=;
	b=qfwwidSivOgB8SBtyVMCnkl897yjgXJi4oD+BRWq2GCFCG8xhRCm5D8QyTIEKgdx1nv8
	 wYC0kBu25X1kg/uP8YqHX0tlxuyHCoQaRg1kgmDHeCd2SIYebpH+NCTWH0TaNYjiETJs+
	 wE4Qiu0JLY4XVh8vIrZ1MEJ/Op5B+BDudkIHJc6XHfBCMgPbCJ7QbHtiY59lHa5d3W7AN
	 bA7hA55ULGi9IHnyci8CrL7/YJx+9tFKIpPH0g06tcxRDI5wQG3Csl8PX4dEtSrCksYs6
	 PHtrYvxYw3zHr7O45SASc9WMzbbP4IfxoB8EXn61ae4nKjuyrGnGS7DamxS2z8sqJQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KfX+gaOF;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC8A606A31C;
	Mon, 30 Nov 2026 01:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC8A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KfX+gaOF
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 442C8411A9;
	Mon, 30 Nov 2026 12:30:26 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9m25Xgdr6LPPLapZY+oEIfCUerDp2RrKHN/r9OCN4nA=;
	b=KfX+gaOF7Gnzk/X8qTsyQNSafEaWkYVdqiaQ9Rqxarj69mrPtQEHbJt7XqSouqmspQ2Rmw
	a4Od2cdOnIoiAtSZ/q83uuy8hdsq7ISD3uOEty46p0qOehfXnYkV7R0zAb4yacKQT7uzHV
	WUSpiGmyLgtY/nOmuY7FFEAub3KPRPG7UU1Tb/G5eAHINyPhmCfh8SuE8V01fIMUBHalWP
	nxMWXwSSYjjgNaSRQlyy7Tkr/SLOpS+TwS0MC06GERW7tPlp9MRDODOmKpoxKcoV9CZoHT
	FvFj5bXkj/8LfXiCgpL+NkcGou0OxRrSuwCR+i5NFDGGRofQpb0Ii1pnc4KvrA==
X-GPT-Reason: legitimate_personal_business_communication; the email
	is a technical software patch notification which perfectly aligns
	with the sender's identity (alastair@d-silva.org) and the recipient's
	mailbox (alastair@d-silva.org); there are no signs of phishing,
	marketing, or urgency, and the content is highly specific to Linux
	kernel development; the From domain matches the recipient domain,
	and there are no suspicious external URLs or calls to action.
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
Subject: [PATCH v2 3/7] net: stmmac: dwmac-sun55i: Support external RGMII TX clock
Date: Mon, 30 Nov 2026 12:29:58 +1100
Message-ID: <20261130013002.3513695-4-alastair@d-silva.org>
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

Select SYSCON_ETCS_EXT_GMII when the "allwinner,rgmii-clk-ext" property
is present in RGMII mode, keeping SYSCON_ETCS_INT_GMII as the default.

Boards that wire the external PHY's 125 MHz CLK_OUT to the MAC (such as
the Orange Pi 4 Pro) stall on 1 Gbps TX with SYSCON_ETCS_INT_GMII,
while boards without that clock wired (such as the Cubie A7A) require
internal GMII TX clocking.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
index 675b83cd52c8..7a3ce92be821 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
@@ -158,7 +158,11 @@ static int sun55i_gmac200_setup(struct device *dev,
 	case PHY_INTERFACE_MODE_RGMII_ID:
 	case PHY_INTERFACE_MODE_RGMII_RXID:
 	case PHY_INTERFACE_MODE_RGMII_TXID:
-		reg |= SYSCON_EPIT | SYSCON_ETCS_INT_GMII;
+		reg |= SYSCON_EPIT;
+		if (device_property_read_bool(dev, "allwinner,rgmii-clk-ext"))
+			reg |= SYSCON_ETCS_EXT_GMII;
+		else
+			reg |= SYSCON_ETCS_INT_GMII;
 		break;
 	case PHY_INTERFACE_MODE_RMII:
 		reg |= SYSCON_RMII_EN;
-- 
2.53.0

