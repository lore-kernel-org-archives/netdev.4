Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755914;
	b=E6JEiVEsz6etBImfF5pt90483dyNHouNQ+j6cLZTMe90H3Rvht4FG14xkN1pbgEzJpSr
	 u1AGrk4qVGR7gvsZItWDNN2qGVuxaWKUxqQp2eh1E42HudXsN4Li2paHysZ2ySJpbRBVu
	 W81EmgqmxuklQ1XYyY0CqBGuwrp0dOavhDQkWBSBdaLkoBbUfU3VISnp3NDFAi23ym326
	 6v3/D2SoCCf/5r7poZA1j8IBKhrvuUyh2XxBgwV5k8W2PH24bc9Zp4sgV73QYBK5Tnmne
	 I4R9ICcFbV19ydJSIWIOKKLUC2YzFEDuXgtL7Avri0R/lIzuGy/6vKIoZZrlT1LQnDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
	b=I2pdXEAk0CgjC+ryRbqvIss9I51nSr1+sOyAk9MOShFnyrdB01TEgWX2IsjUmugD5JVW
	 RNbAW7ogldv7FLrwlVNkb8LPFCo15qKrii4etjOxJPjVyH8IFOP+7BFF2oTv2CaE1/3MJ
	 V0ES73LaXutJXUsgpj4Nv9hko0CZD0cRVs97hkBPpg5qaTcLuclDVa86CM5AgdSgbwqq/
	 lXs4FrChKR+cKMRJHLDCLOU0CzW/qEbRTUXqP5zfIgUzEuR9DjL9Q62sAOwSUbJntj0Zf
	 Oy9/QSGwYZ/ATaRZ3FffGX8pCcPX+h6MZ2RxqaqiJoSPZlQT8GBem963y/Sav5GvoTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=pTIGggqN;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CD9606A680
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CD9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=pTIGggqN
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f715bcb8fcso2024445ad.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755914; x=1798360714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
        b=pTIGggqNbsFplt4gbGGS29oSv+77xap5GiY2oPalQKU7X+RoVifRfDw3+iLPRmy9ML
         6VUyfZjNBN9TFLbMWUNvGGQ3t0ksAIwh/rk9HoYRUOuPV01xk8pExYiov4xTO9xLoRMg
         PUj2ojo1qpxIxfzYofoeAZcOQw6Wd7lnRB9D55sS214ygwVq+0q5iC7rK09gKbbYLCAG
         HJ6AFMLBSHOppqMEpEHx8/ybs3QAALGNY0x6RDU05zoHMFP88Ks1UxbS7xT7XZiyFozK
         4dCZbR1UOQ9GpAf0VNhiSGdtg3LctOOS6zZxAReWw4E3otU/KdY74YQBY4XGDvas9/TV
         fkQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755914; x=1798360714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
        b=nj1dBGZ7LediTaXObYdpk+d7rAXNhiFKFEs+C6MhmvCi1BQUL9BDR84XQs+4cPNJWq
         g/WcOEbEvdlhavPyK5CxMmkukkpGLIA8uFC0fq/aBsAHcfQWKlq9AscBuEnpxKrbsDk3
         M0amBXsdW+eq4aHamQEzwedXcFiOYcQS3lo5vHk9bFT6UqCE8EK0bN3uEkac7qw1kroL
         lCNiiw+UtusEoFVHyz1+zU3D5v3W9zo6ogV4erRylMJZQZlEX5iM1BMfrkAXgvyWR7/C
         k4qcw0DGdKEN+UIGKoL8kHtMP3OTg2GYjofyT2Cs5RdJKXJSUqSluAtQX8T50YFVZFrK
         Ujyw==
X-Forwarded-Encrypted: i=1; AL+hErEf4lZAhrqylHl32+JekjYXqBxUdRQ2ickgPliocqDn36/bHZov1kuHaz0Ddo1YZDavzjpdR4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uENBPMPMijOTOP+B+3VLGHhSBkb6kSBthvIa47czJQAduM2NHIq
	deZzLSPjANqQdqeF+mIJCD52t0wvyKPJ30BLctzZkIWeWPsPGIHpmmJBd9J2TG5/J8w=
X-Gm-Gg: AZFdTZe/KfQ8uOL+9c1rKypDlMrsL+C4nOpYJIJRIJ14CGYcl7tXm/jITbvHcfYEVGX
	KEvbBFo3eC208zvldqjs4ObRG9p1og44p5HnxH7fRQ17D4rAHBnArCOV2uE8h0DOQVpofg9Ogzu
	Pe1BVF4Ma5q7TjquNJBtRPH6OizEBqzbbYztIn3LxO8WPm/GE/QCrifMAwEkL+LBNx5NAigtIwu
	y7hzHGvtZZFwmcsL8y90u6rWbvmqH6/Kx2NAgZreX/ZKn94m3TXkNYbZm2MCe/gI007DxRmHLNT
	VotyMdJMy9BWO5gGYFvS6oOmtC/qJ50v4HYGYr371HCsWdxvmccWd/plDQIP3cnacEcePPmZZnG
	dnJtKEZNMd0ykhmLkaTItSBjXcoPxy/3NaXXsasrN9G/GABo7Dhf3pzi2lMIUoKZvHR7rwGs2KW
	1XoC3NMnsrnNsZhDVWNbv+Ek10+4B45HrpDa6wc/tHUknTe/JKVYaoZ2KZ2Op4hi9YuSkQ+ayol
	GO9/qlgWktUzWY52GsIre83eQIDduxErjYX71FX8rW3rLUARYCfU3lp+4wmG3eaJZxo0/qy5JwW
	cRqxOGeSzQOgZW03od4OeWbTKxrF/bxb+jnvNVaCFyTRXf1mDU3h0BNysIwFQCpUGl/CbyqZmsg
	U0wg/wpkGSZ53d2HviNzFpfkWP31IHh6bKvY=
X-Received: by 2002:a17:902:dac7:b0:2f1:6bb:55e4 with SMTP id d9443c01a7336-2f58cccdfbcmr31488645ad.44.1797755913763;
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 1/7] net: ftgmac100: Segment SoC quirks via match_data flags
Date: Sun, 20 Dec 2026 08:38:26 +0000
Message-ID: <20261220083900.1-2-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace scattered mac_id comparisons and priv->is_aspeed checks with
explicit per-compatible quirk flags in struct ftgmac100_match_data
describing each hardware difference verified against the Faraday
FTGMAC100 and Aspeed AST2400/AST2500/AST2600 datasheets:
- FTGMAC100_QUIRK_EDOR_BIT30: ring-end descriptor bit at bit 30
- FTGMAC100_QUIRK_ASPEED_CLK: Aspeed MACCLK/RCLK rate management
- FTGMAC100_QUIRK_EMBEDDED_MDIO: MAC-embedded MDIO bus (non-AST2600)
- FTGMAC100_QUIRK_LEGACY_MDIO: clear MAC40[31] legacy MDIO select
- FTGMAC100_QUIRK_NO_TX_CSUM: AST2400 broken HW TX checksum
- FTGMAC100_QUIRK_NO_NCSI_TX_CSUM: AST2600 broken NC-SI TX checksum
- FTGMAC100_QUIRK_TM_DEFAULT: AST2600 MAC58 (TM) 0x18000000 setting
- FTGMAC100_QUIRK_RMII_RESET: Aspeed RMII SCU reset control requirement
- FTGMAC100_QUIRK_RGMII_ONLY_WARN: warn on non-RGMII legacy MII probe

This keeps SoC-specific behavior declarative in the match table and
avoids adding further mac_id branches for future SoC variants.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 81 ++++++++++++++----------
 1 file changed, 48 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 0163d95de2074..570f746e98c3c 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -33,15 +33,19 @@
 
 #define DRV_NAME	"ftgmac100"
 
-enum ftgmac100_mac_id {
-	FTGMAC100_FARADAY = 1,
-	FTGMAC100_AST2400,
-	FTGMAC100_AST2500,
-	FTGMAC100_AST2600
-};
+/* SoC hardware quirk flags */
+#define FTGMAC100_QUIRK_EDOR_BIT30		BIT(0)
+#define FTGMAC100_QUIRK_ASPEED_CLK		BIT(1)
+#define FTGMAC100_QUIRK_EMBEDDED_MDIO		BIT(2)
+#define FTGMAC100_QUIRK_LEGACY_MDIO		BIT(3)
+#define FTGMAC100_QUIRK_NO_TX_CSUM		BIT(4)
+#define FTGMAC100_QUIRK_NO_NCSI_TX_CSUM		BIT(5)
+#define FTGMAC100_QUIRK_TM_DEFAULT		BIT(6)
+#define FTGMAC100_QUIRK_RMII_RESET		BIT(7)
+#define FTGMAC100_QUIRK_RGMII_ONLY_WARN		BIT(8)
 
 struct ftgmac100_match_data {
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 };
 
 /* Arbitrary values, I am not sure the HW has limits */
@@ -77,7 +81,7 @@ struct ftgmac100 {
 	struct resource *res;
 	void __iomem *base;
 
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 
 	/* Rx ring */
 	unsigned int rx_q_entries;
@@ -134,7 +138,6 @@ struct ftgmac100 {
 
 	/* Misc */
 	bool need_mac_restart;
-	bool is_aspeed;
 };
 
 static int ftgmac100_reset_mac(struct ftgmac100 *priv, u32 maccr)
@@ -168,7 +171,8 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 	 * line exists or when this MAC hosts an embedded MDIO bus sharing
 	 * the MAC reset domain.
 	 */
-	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&
+	if ((priv->quirks & FTGMAC100_QUIRK_RMII_RESET) &&
+	    priv->rst && !priv->mii_bus &&
 	    priv->netdev->phydev &&
 	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
 		int err;
@@ -353,7 +357,7 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
 
 	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
+	if (priv->quirks & FTGMAC100_QUIRK_TM_DEFAULT)
 		iowrite32(FTGMAC100_TM_DEFAULT,
 			  priv->base + FTGMAC100_OFFSET_TM);
 }
@@ -1558,7 +1562,8 @@ static int ftgmac100_mii_probe(struct net_device *netdev)
 	 * right and the SCU has been configured properly by pinmux
 	 * or the firmware.
 	 */
-	if (priv->is_aspeed && !(phy_interface_mode_is_rgmii(phy_intf))) {
+	if ((priv->quirks & FTGMAC100_QUIRK_RGMII_ONLY_WARN) &&
+	    !phy_interface_mode_is_rgmii(phy_intf)) {
 		netdev_warn(netdev,
 			    "Unsupported PHY mode %s !\n",
 			    phy_modes(phy_intf));
@@ -1762,8 +1767,7 @@ static int ftgmac100_setup_mdio(struct net_device *netdev)
 	if (!priv->mii_bus)
 		return -EIO;
 
-	if (priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500) {
+	if (priv->quirks & FTGMAC100_QUIRK_LEGACY_MDIO) {
 		/* The AST2600 has a separate MDIO controller */
 
 		/* For the AST2400 and AST2500 this driver only supports the
@@ -1965,7 +1969,7 @@ static int ftgmac100_probe_dt(struct net_device *netdev,
 static int ftgmac100_probe(struct platform_device *pdev)
 {
 	const struct ftgmac100_match_data *match_data;
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 	struct resource *res;
 	int irq;
 	struct net_device *netdev;
@@ -1978,9 +1982,9 @@ static int ftgmac100_probe(struct platform_device *pdev)
 		match_data = of_device_get_match_data(&pdev->dev);
 		if (!match_data)
 			return -EINVAL;
-		mac_id = match_data->mac_id;
+		quirks = match_data->quirks;
 	} else {
-		mac_id = FTGMAC100_FARADAY;
+		quirks = FTGMAC100_QUIRK_EMBEDDED_MDIO;
 	}
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -2008,7 +2012,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	priv = netdev_priv(netdev);
 	priv->netdev = netdev;
 	priv->dev = &pdev->dev;
-	priv->mac_id = mac_id;
+	priv->quirks = quirks;
 	INIT_WORK(&priv->reset_task, ftgmac100_reset_task);
 
 	/* map io memory */
@@ -2038,20 +2042,15 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
-	if (priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500 ||
-	    priv->mac_id == FTGMAC100_AST2600) {
+	if (priv->quirks & FTGMAC100_QUIRK_EDOR_BIT30) {
 		priv->rxdes0_edorr_mask = BIT(30);
 		priv->txdes0_edotr_mask = BIT(30);
-		priv->is_aspeed = true;
 	} else {
 		priv->rxdes0_edorr_mask = BIT(15);
 		priv->txdes0_edotr_mask = BIT(15);
 	}
 
-	if (priv->mac_id == FTGMAC100_FARADAY ||
-	    priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500) {
+	if (priv->quirks & FTGMAC100_QUIRK_EMBEDDED_MDIO) {
 		err = ftgmac100_setup_mdio(netdev);
 		if (err)
 			return err;
@@ -2069,7 +2068,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	if (priv->is_aspeed) {
+	if (priv->quirks & FTGMAC100_QUIRK_ASPEED_CLK) {
 		err = ftgmac100_setup_clk(priv);
 		if (err)
 			goto err;
@@ -2087,12 +2086,12 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (priv->use_ncsi)
 		netdev->hw_features |= NETIF_F_HW_VLAN_CTAG_FILTER;
 
-	/* AST2400  doesn't have working HW checksum generation */
-	if (priv->mac_id == FTGMAC100_AST2400)
+	/* AST2400 doesn't have working HW checksum generation */
+	if (priv->quirks & FTGMAC100_QUIRK_NO_TX_CSUM)
 		netdev->hw_features &= ~NETIF_F_HW_CSUM;
 
 	/* AST2600 tx checksum with NCSI is broken */
-	if (priv->use_ncsi && priv->mac_id == FTGMAC100_AST2600)
+	if (priv->use_ncsi && (priv->quirks & FTGMAC100_QUIRK_NO_NCSI_TX_CSUM))
 		netdev->hw_features &= ~NETIF_F_HW_CSUM;
 
 	if (np && of_get_property(np, "no-hw-checksum", NULL))
@@ -2138,19 +2137,35 @@ static void ftgmac100_remove(struct platform_device *pdev)
 }
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2400 = {
-	.mac_id = FTGMAC100_AST2400
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_EMBEDDED_MDIO |
+		  FTGMAC100_QUIRK_LEGACY_MDIO |
+		  FTGMAC100_QUIRK_NO_TX_CSUM |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2500 = {
-	.mac_id = FTGMAC100_AST2500
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_EMBEDDED_MDIO |
+		  FTGMAC100_QUIRK_LEGACY_MDIO |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2600 = {
-	.mac_id = FTGMAC100_AST2600
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_NO_NCSI_TX_CSUM |
+		  FTGMAC100_QUIRK_TM_DEFAULT |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_faraday = {
-	.mac_id = FTGMAC100_FARADAY
+	.quirks = FTGMAC100_QUIRK_EMBEDDED_MDIO,
 };
 
 static const struct of_device_id ftgmac100_of_match[] = {
-- 
2.98.0.rc2.307.g244b56dba8-goog

