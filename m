Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897931;
	b=2uZzeVa4PF3zBuwHWrzg0/TiulvrgmJB1fQKHBcAb7maJcBXPN75+dqhTyGkbSWzLKYm
	 dVcva+Id5ZuLraMhLD0Bb4mgEK9ykXQ1osTdGaERbTOXEmWE31K+5mRKHbaL4OA8DkYdz
	 wy8lN7iIuwiA/8/oNe9nbyysCudrB1b2tN3yE5mv6oX+1GC+7Yll7QP65bU7qaobbGkgw
	 Dc/s0Gp93AaaNEGCdXOF5tG1YGDZYVc1lBw4WZzGt91ZubcF0p4CS+nxFKz2sUDPZTDaT
	 NwgW0TCE55O/Jiw5iS6HtQVqMzPipWkeRUZDjowCEJHF/V1qVuZ/2Qv7biJ9ElY80EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897931;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=0t1QMSlc10PE95330Y/4mh0Y9GoXDksH7uIhCURnD/I=;
	b=Bfo90L0B6i4o/U5acVA2WKeTkGYinT3tl4/gLKT4YCLF4l+5RJbHXkhSA5neAc4JpxwT
	 Ibzaqx/nBhDQIbYay77hgQbJaoXrzutRVsL+H7TDF1A51osZ5b9DJOonWX+tePQKgoyex
	 CSJOWs8aaW7Uaq3FJUX8KOuIQlCj6Om2QXA6F/WdAvwmMKYYUeD7AMQFcfyThHjcsfmJt
	 GOLwb79eYDM0hhiPFvW1Sm35wuXOuLc0AiUJX7vwLuEPZ45eb6cJkHdbRr3SNeG8IAj8A
	 dsj07/+qFwR57Lo0swXA1TFKNR1SQXO0sxNIODPAwv98Gsd+K+3JpOGQV1nErN9Sgrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=kbcWHYqr;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30836606A31F;
	Sat,  2 Jan 2027 13:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30836606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=kbcWHYqr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=0t1QMSlc10PE95330Y/4mh0Y9GoXDksH7uIhCURnD/I=; b=kbcWHYqrjGenYne769oCU/ihRM
	CHmTaRKhAkn/YgCsZDNFg3eFBmJxOoNofQ0iijjZJrfcUMzNHoKseSY5EdPhrIPkPU/1rqDFvskKK
	zqLrNVMY1TdicATOq2tX7YaH79nzyBFETBQZt6lfb+uUszoditWXpMPZoKFjDYMtP+Qdc0p4ASWrN
	7qrLdISzh7pX9JWDkbwucYwm+kkrjg/5dVL3ioAGTB/uSlV+pnUQYtSeV35wXAztQZTP1kPt1wWVk
	s+dqNhxfo48ULY5lzdKiPmH99wbr7VBN5T5zRFzgIME/sc5D72nZhOuWVJUnMGIHsFLURHKpSJwpz
	vjHqc4RQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <bage@debian.org>)
	id 1xjzWQ-000lJy-0Y;
	Sat, 02 Jan 2027 13:51:50 +0000
From: Bastian Germann <bage@debian.org>
To: andrew@lunn.ch
Cc: "Signed-off-by: Bastian Germann" <bage@debian.org>,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux@armlinux.org.uk,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] net: mdio: handle broken-turn-around for non-PHY MDIO devices
Date: Sat,  2 Jan 2027 14:51:32 +0100
Message-ID: <20270102135136.6104-1-bage@debian.org>
X-Mailer: git-send-email 2.47.3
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
X-Debian-User: bage

From: "Signed-off-by: Bastian Germann" <bage@debian.org>

The "broken-turn-around" property is documented in mdio.yaml for any
MDIO device, but the MDIO core currently parses it only for PHY devices
in fwnode_mdiobus_phy_device_register(). Non-PHY devices, such as DSA
switches, are registered through of_mdiobus_register_device(), where the
property is ignored, so MDIO bus drivers that rely on phy_ignore_ta_mask
still treat the turn-around/read failure as an error.

Parse the property once in __of_mdiobus_parse_phys(), before the PHY and
non-PHY registration paths diverge, and drop it from
fwnode_mdiobus_phy_device_register().

The old code path can be called directly by out-of-tree PHYs, which do not
register the property now. The only in-tree PHY affected by this is
nxp-tja11xx -- and only for port 1 which is a child port of port 0. Port 1
is not directly connected to the bus, so the broken-turn-around is not of
interest for this usage, which is confirmed by the only in-tree
imx6qp-prtwd3.dts referencing that PHY.

Signed-off-by: Bastian Germann <bage@debian.org>
---
 drivers/net/mdio/fwnode_mdio.c | 3 ---
 drivers/net/mdio/of_mdio.c     | 4 ++++
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/mdio/fwnode_mdio.c b/drivers/net/mdio/fwnode_mdio.c
index ba7091518265..129481e8a910 100644
--- a/drivers/net/mdio/fwnode_mdio.c
+++ b/drivers/net/mdio/fwnode_mdio.c
@@ -89,9 +89,6 @@ int fwnode_mdiobus_phy_device_register(struct mii_bus *mdio,
 		phy->irq = mdio->irq[addr];
 	}
 
-	if (fwnode_property_read_bool(child, "broken-turn-around"))
-		mdio->phy_ignore_ta_mask |= 1 << addr;
-
 	/* Associate the fwnode with the device structure so it
 	 * can be looked up later
 	 */
diff --git a/drivers/net/mdio/of_mdio.c b/drivers/net/mdio/of_mdio.c
index b8d298c04d3f..fe321fa16188 100644
--- a/drivers/net/mdio/of_mdio.c
+++ b/drivers/net/mdio/of_mdio.c
@@ -164,6 +164,10 @@ static int __of_mdiobus_parse_phys(struct mii_bus *mdio, struct device_node *np,
 			continue;
 		}
 
+		/* Common to PHYs and other MDIO devices */
+		if (of_property_read_bool(child, "broken-turn-around"))
+			mdio->phy_ignore_ta_mask |= BIT(addr);
+
 		if (of_mdiobus_child_is_phy(child))
 			rc = of_mdiobus_register_phy(mdio, child, addr);
 		else
-- 
2.47.3

