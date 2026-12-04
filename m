Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382459;
	b=Ej3PsAXbhJeRPWTIRF5lg+yX01Xd3+VUR+3JMRi8oS9s7MJcSpT3kPixubWW4JP4TFxg
	 VwkluuezB/oR/QGWuImFXYnYVb9IOTJU3KemUhIgdIP6yIY5T75wmr4sPoKfRgl5TLyrP
	 mkgtuOeTCZPqidCIK2tGBtLBDO+ZrOHBUrJ031UaA10+pADX081k8gj+FELULJUWP8T6u
	 7HGbAFKWQEQU4ndfLq8Uhb3dfurFGOxK07xNRNFpBT3MwGFY4Lgrx9LNM2Y4gJdaXIuav
	 oSJvcRjuzEa344yuWx0OJqBBeOmqlFOmfNqGtHxn4SKMXDcbnleyfRW0M88x5fOV88w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382459;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=9ay772sD9IaexDkxaEL7kut+HSXbut9md5ttDEXyuKE=;
	b=esFguq4KTv1qPxThSNuzleFvfNF/gj3CU7N1NqFMB/KgjHVEVpc8YRhpECyrg5vCiA1y
	 GfDYg/hnsCTU9cc/++xXy1rBaQyijjWJWXkyfY2vtCSFqfB8ZLx07SVmkIa5UtScEo0Lt
	 73EyG9vTGkjVIddIGY+TZARUJfwXqHn2ep7e7oIMijCyivXZJVwS9UcCNyh4U58pA6FPq
	 gLD5ypUlKvpDu2mbUEsYyYUp1kCxfz+v5DT0syGbpP/bPfJaWc3WICCi6nqz1pxylOdQG
	 hEj5FY1SmFZF0Usic3L4wG9k3WvDyCGxdTzeG/aXQcUGiDEk8LfWhRewL9qDy4ggiKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vMiYb70D;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42033606A322;
	Fri,  4 Dec 2026 11:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42033606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vMiYb70D
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AB548C026D7;
	Fri,  4 Dec 2026 11:07:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D4564603C4;
	Fri,  4 Dec 2026 11:07:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1D9DB11EA191D;
	Fri, 04 Dec 2026 12:07:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796382454; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=9ay772sD9IaexDkxaEL7kut+HSXbut9md5ttDEXyuKE=;
	b=vMiYb70DGXvFt+6Be5YZP5cEWUjD0OuwA3av7J47wrKTdclzhwlBy/TDM0XDCluaKz52q6
	VhTvhEPn2e4yG95vWVMGNzbluNKqWW1avhDB885TD3vdYoRAHzku0dmkHFbV6heAekLXou
	1qo+k6za2h6xs0wWMJNRqAFNZefC9DQ2RwGMkOmqRzdYXV2MXsOAIot7BiuvgZjts7UzNf
	D/F0KYCdMzAsNVbq5nt6lH85yO2a92TzL1eaQpN2K6dqMYqV1XZR+tOcIgNTp7NvF7MLtV
	6YYWfTdXa4ZQ0oaSuufJxI3sFerIbwwoPop08QkEdJODbrwat9FxmgIppnlOTw==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: davem@davemloft.net,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Heiner Kallweit <hkallweit1@gmail.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	thomas.petazzoni@bootlin.com,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Christophe Leroy <christophe.leroy@csgroup.eu>,
	Herve Codina <herve.codina@bootlin.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	=?UTF-8?q?K=C3=B6ry=20Maincent?= <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	=?UTF-8?q?Nicol=C3=B2=20Veronese?= <nicveronese@gmail.com>,
	Simon Horman <horms@kernel.org>,
	marcin.s.wojtas@gmail.com,
	Daniel Golle <daniel@makrotopia.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Frank Wunderlich <frank.wunderlich@linux.dev>,
	Pietro Ameruoso <p.ameruoso@live.it>,
	Aleksei Sviridkin <f@lex.la>
Subject: [PATCH net-next 07/12] net: phylink: Factor out phylink_clear_phydev()
Date: Fri,  4 Dec 2026 12:06:16 +0100
Message-ID: <20261204110622.1106492-8-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

When disconnecting from a PHY, phylink first clears its internal
references to it, then calls phy_disconnect().

For PHYs that sit behind a mux, we'll only need the first part, as the
mux is the one that attaches and detaches the PHYs from the netdev.

Split that out in phylink_clear_phydev(), in preparation for the phy_mux
support. No functional change intended.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6f5af388210d..03e255f5ceb1 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2553,14 +2553,7 @@ int phylink_fwnode_phy_connect(struct phylink *pl,
 }
 EXPORT_SYMBOL_GPL(phylink_fwnode_phy_connect);
 
-/**
- * phylink_disconnect_phy() - disconnect any PHY attached to the phylink
- *   instance.
- * @pl: a pointer to a &struct phylink returned from phylink_create()
- *
- * Disconnect any current PHY from the phylink instance described by @pl.
- */
-void phylink_disconnect_phy(struct phylink *pl)
+static struct phy_device *phylink_clear_phydev(struct phylink *pl)
 {
 	struct phy_device *phy;
 
@@ -2579,10 +2572,25 @@ void phylink_disconnect_phy(struct phylink *pl)
 	}
 	mutex_unlock(&pl->phydev_mutex);
 
-	if (phy) {
+	if (phy)
 		flush_work(&pl->resolve);
+
+	return phy;
+}
+
+/**
+ * phylink_disconnect_phy() - disconnect any PHY attached to the phylink
+ *   instance.
+ * @pl: a pointer to a &struct phylink returned from phylink_create()
+ *
+ * Disconnect any current PHY from the phylink instance described by @pl.
+ */
+void phylink_disconnect_phy(struct phylink *pl)
+{
+	struct phy_device *phy = phylink_clear_phydev(pl);
+
+	if (phy)
 		phy_disconnect(phy);
-	}
 }
 EXPORT_SYMBOL_GPL(phylink_disconnect_phy);
 
-- 
2.56.1

