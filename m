Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000141;
	b=rPRbiUzINzpnY6K/cnNt67dn86t5Mqwp/49BqT0I+hnnonPzq/iwIMIYRM1HVMFSa2f3
	 xDqsfwWt+lPAltGhg1GG5GG3zVjcnEwhB5oQJ2fZ5Q0oZexgq36kHDLaI9Ch1EbA6jVdb
	 jMNLTg/sKJSbUQ+BgX6MseZjuVbHDzsvKuIhFswAfMPcCvdCwYhkLlxEvEVEZmyaaup+W
	 hqFZNFYi0ehxyLqU5/AknkV8X8g+JCP4zp7N8XbJxDFzo224wMBCgLkadAeLN/Hw4CExb
	 AiJBQr69yiCl2m+8x2ffz6pVPF+rF+wrkQWyLUyfdBeEWfwqlONJpRNPvQ4rwbo9aDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000141;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=sRjCIzFuRfILos/0/rxSQBG+uppiuNjs/GP1NDVvoRA=;
	b=SwP4IJwdXgt9Uk9ggIak6EsAM8IESbwhRpaxk/jVavjpyOC6yHKFIcDVyoxt2iCR0tC6
	 zxlbKdSt3aNYYGdgkYO0e/y0swB3ribADAvIeWUHq2lbJuVkrmoWSBh9vOXMFKoKya+pS
	 B8vBFZFM3jVVNV4yqmmSrv0FeaQpvGHE+wfiLA62OpcqtSfQgiCM/luDmqOiUEhX4u/JL
	 cdDN0yHerKKyPzQsDO2JrjI/U4EIEj8+H0VikLrW6JKOvN9GBUdbpi1rDwCV6oHGo4JOy
	 Y5beHXiP9V19sUYJimxH2bZ0fV0cJeyfuGpgQcZnYC6e3mnxS94Y4ueUNaS5I6oO/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ca2XMN9x;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98D2606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98D2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ca2XMN9x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000133;
	bh=92SWFnsLWiZmpT93zqoQ3iFc0zrvA/gYAir4UBuKJqo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ca2XMN9xAL+hjZ4cRxxopUb9dDmWWqG3xS8U20ue47CnlkHFF2jLe/nKwbKl6dTrR
	 L1zlTL/vgjRBHmPXSG2xzX0qBbt3PkouioJ0308uc1eIYd+n0bsDySwejTln+yL7Pl
	 dMijWhY+p0htRQPeo58zUwBLmrBLOY66EcajvfHvbgvzAk3U9n4460zPBz2WZtsoKE
	 Vp15ZQD2knAWHuXPeO9Ys5iwSvG3nYmDpTLC6KM+6mHrl3qH0+uE8UgwrRsKFsuklt
	 sn8ZQ5NNvI6S3VSuwc3wq+Wbl/qAZXG4l6BbG8+OG05bssXuG+Nyx/OmxK2t85tDwV
	 3jkZwHxGMPaBA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3863217E0883;
	Mon, 30 Nov 2026 01:55:33 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:08 +0200
Subject: [PATCH net 01/14] net: phy: as21xxx: handle stale link status
 during autoneg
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
Message-Id: <20261130-as21xxx-fixes-v1-1-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>
X-Mailer: b4 0.15.2

From: Christian Marangi <ansuelsmth@gmail.com>

When autonegotiation is restarted, MDIO_STAT1_ANEGCOMPLETE may be
cleared before MDIO_STAT1_LSTATUS. In this case, the link status bit
may still indicate link up even though autonegotiation has not
completed.

Force the link down when autonegotiation is enabled but has not
completed, preventing as21xxx_read_status() from reporting a link up
with an unknown or stale speed.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index dbe6be963389..3db455314b67 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -657,6 +657,13 @@ static int as21xxx_read_link(struct phy_device *phydev, int *bmcr)
 		return status;
 
 	phydev->link = !!(status & MDIO_STAT1_LSTATUS);
+	phydev->autoneg_complete = !!(status & MDIO_AN_STAT1_COMPLETE);
+
+	/* Consider the case that autoneg was started and "aneg complete"
+	 * bit has been reset, but "link up" bit not yet.
+	 */
+	if (phydev->autoneg == AUTONEG_ENABLE && !phydev->autoneg_complete)
+		phydev->link = 0;
 
 	return 0;
 }

-- 
2.56.0

