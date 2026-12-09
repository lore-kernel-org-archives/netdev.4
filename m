Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786609;
	b=NBub075RXWLmG2PRzYEGnknFcMdguJlUnmlfV3mLj/DXs7jCN2OXADK18DvTV8pkWoBw
	 HNMKkCpcFg5cMOfwQ5iprvR6SmrhTqwfU3RerOYeuODfeMDySPXy4WlYgcfXgQwh/DUi5
	 X6viyeONgn9ziotWci4gw9QSxub/KWI4/R4oC/jdU/vrosd43d/QVA4rwNZA25ylwXoi5
	 tX5Zk0BhX94xi/N38R+xMNTGK+NaxmDfA17rmo6sQqUBroKANhTiHiiawan5AgDtOgp8g
	 zYpCpLqo1IfziNtgo9fEphpmySujeTF+NskehHu35DZjDkO93pkrhmwQdXcnhMWEyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786609;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Kao3PPKoD2HlCPMvoVjNnH5IMcUz6EiyrzbKkrUdxMQ=;
	b=4TL6c/Tl2Hk+ulGYwJPTnOrOz2prgAmqbMAF8648/pUM9OPVbck9S9uO7CjMVGQ/kWpX
	 zm+/Qpu14HHEQJfL40+msaTHdykFmxbsA+NqlVB2l9hcGRaLIN00g0C/h5ZBhc4wXgKDb
	 ilbJQL1SRmpmt8yscoMC82fPeSeyBIeaxd6U9ij5WYw2sa7hPHawgdaPD8HlPlRwGYGkl
	 R6SWyeaH8534OXYtUde63hruQobjKimYl4RGsasKZSipDvkYrbukRPRD18eiChkVv4DGs
	 h6690BRMb+C4EVhI8sPqrWHAcXG1vg7DNWzLwQwZpBOo42Q9SxOs5viPAlq44Wu/cBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SHlxtZrl;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9F4606A688
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9F4606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SHlxtZrl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786607;
	bh=ScJk0AQQnX/vaRGDaH56dVlOdEhb5Dt5KN8MYY75pZU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SHlxtZrlNVYi5oI6YWrRyujuaG51eLmSdwtsO8ZIAx5CBKpwXAI4XhhhmPXwH069n
	 G/i0vXWQaTyQI3k+ZNsaJVKeBSZrjwIDpbg0GtLdU8hh1/DwrDLD4AymdH3VhkXZZU
	 A5GGXJDfrarmLMkSl4+3F3Wta2SOhPUkxIc04ZyjKmBHI82RmToDuUyZ13l57ULy7T
	 o4DPM5BfCMd/7DS71JbBSx5HjS0SVNTjF+vwWz3EZB7C8dNRSKx9qjaF8RruI8cTjV
	 oeFA5hss4mfMPUktcXXJnvFjBnK0ZBVx5Av/Ik0qx1ZSnPFBsz9XhM7sOI67F3zcqf
	 ZzyL4SaJ96LBQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5C8AB17E3AD4;
	Wed, 09 Dec 2026 04:23:27 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:57 +0200
Subject: [PATCH net v2 11/11] net: phy: as21xxx: Fix speed and duplex
 reporting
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
Message-Id: <20261209-as21xxx-fixes-v2-11-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

With autoneg enabled, as21xxx_read_status() derives the result purely in
software via phy_resolve_aneg_linkmode().  This requires the link
partner abilities, which are not available when the link comes up
through parallel detection, so the speed is reported unknown even though
the link is up.

Use VEND1_SPEED_STATUS, the authoritative source, on the autoneg path
too.  Report full duplex, as the firmware never advertises half duplex
modes, and resolve pause from the link partner advertisement.

The link partner abilities are now read by as21xxx_read_lpa() alone,
rather than partly via genphy_c45_read_lpa(): the base page and the
1000BASE-T status from the Clause 22 registers mapped in the AN MMD, and
the 10GBASE-T status for 2.5G/5G/10G.  It is renamed from
as21xxx_read_c22_lpa() accordingly, as it no longer covers Clause 22
only.

Speed and link partner abilities are only read once the link is up and
are reported unknown until then.  An unrecognised speed status holds the
link down instead of failing read_status, which would move the PHY to
PHY_ERROR.  I/O errors are still propagated.

With autoneg disabled, report the settings programmed by
genphy_c45_pma_setup_forced() via genphy_c45_read_pma(), regardless of
link state.  Otherwise phy_sanitize_settings() sees unknown values on
the next autoneg restart with the link down and falls back to the
slowest mode.  As a result, the BMCR_FULLDPLX check goes away, as it was
never set in Clause 45 forced mode, which is full duplex only.  With the
link up, the speed is still taken from VEND1_SPEED_STATUS, unless it is
not recognised, in which case the programmed one is kept.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 156 ++++++++++++++++++++++++++++------------------
 1 file changed, 96 insertions(+), 60 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 772218503003..413d8a4971ed 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -706,22 +706,22 @@ static int as21xxx_get_features(struct phy_device *phydev)
 	return 0;
 }
 
-static int as21xxx_read_link(struct phy_device *phydev, int *bmcr)
+static int as21xxx_read_link(struct phy_device *phydev)
 {
-	int status;
+	int bmcr, status;
 
 	/* Normal C22 BMCR report inconsistent data, use
 	 * the mapped C22 in C45 to have more consistent link info.
 	 */
-	*bmcr = phy_read_mmd(phydev, MDIO_MMD_AN,
-			     AS21XXX_MDIO_AN_C22 + MII_BMCR);
-	if (*bmcr < 0)
-		return *bmcr;
+	bmcr = phy_read_mmd(phydev, MDIO_MMD_AN,
+			    AS21XXX_MDIO_AN_C22 + MII_BMCR);
+	if (bmcr < 0)
+		return bmcr;
 
 	/* Autoneg is being started, therefore disregard current
 	 * link status and report link as down.
 	 */
-	if (*bmcr & BMCR_ANRESTART) {
+	if (bmcr & BMCR_ANRESTART) {
 		phydev->link = 0;
 		return 0;
 	}
@@ -742,9 +742,9 @@ static int as21xxx_read_link(struct phy_device *phydev, int *bmcr)
 	return 0;
 }
 
-static int as21xxx_read_c22_lpa(struct phy_device *phydev)
+static int as21xxx_read_lpa(struct phy_device *phydev)
 {
-	int lpagb;
+	int lpa, lpagb;
 
 	/* MII_STAT1000 are only filled in the mapped C22
 	 * in C45, use that to fill lpagb values and check.
@@ -771,6 +771,20 @@ static int as21xxx_read_c22_lpa(struct phy_device *phydev)
 	mii_stat1000_mod_linkmode_lpa_t(phydev->lp_advertising,
 					lpagb);
 
+	/* Same goes for the base page of the link partner */
+	lpa = phy_read_mmd(phydev, MDIO_MMD_AN,
+			   AS21XXX_MDIO_AN_C22 + MII_LPA);
+	if (lpa < 0)
+		return lpa;
+
+	mii_lpa_mod_linkmode_lpa_t(phydev->lp_advertising, lpa);
+
+	lpa = phy_read_mmd(phydev, MDIO_MMD_AN, MDIO_AN_10GBT_STAT);
+	if (lpa < 0)
+		return lpa;
+
+	mii_10gbt_stat_mod_linkmode_lpa_t(phydev->lp_advertising, lpa);
+
 	return 0;
 }
 
@@ -800,12 +814,52 @@ static int as21xxx_led_restore(struct phy_device *phydev)
 	return 0;
 }
 
+/* An unrecognised speed status leaves phydev->speed untouched and holds the
+ * link down until the status settles.
+ */
+static int as21xxx_read_speed(struct phy_device *phydev)
+{
+	int val;
+
+	val = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_SPEED_STATUS);
+	if (val < 0)
+		return val;
+
+	switch (val & VEND1_SPEED_MASK) {
+	case VEND1_SPEED_10000:
+		phydev->speed = SPEED_10000;
+		break;
+	case VEND1_SPEED_5000:
+		phydev->speed = SPEED_5000;
+		break;
+	case VEND1_SPEED_2500:
+		phydev->speed = SPEED_2500;
+		break;
+	case VEND1_SPEED_1000:
+		phydev->speed = SPEED_1000;
+		break;
+	case VEND1_SPEED_100:
+		phydev->speed = SPEED_100;
+		break;
+	case VEND1_SPEED_10:
+		phydev->speed = SPEED_10;
+		break;
+	default:
+		dev_warn_once(&phydev->mdio.dev,
+			      "Unknown speed status 0x%04x\n", val);
+		phydev->link = 0;
+		break;
+	}
+
+	return 0;
+}
+
 static int as21xxx_read_status(struct phy_device *phydev)
 {
-	int bmcr, old_link = phydev->link;
+	int old_link = phydev->link;
 	int ret;
 
-	ret = as21xxx_read_link(phydev, &bmcr);
+	ret = as21xxx_read_link(phydev);
 	if (ret)
 		return ret;
 
@@ -822,64 +876,46 @@ static int as21xxx_read_status(struct phy_device *phydev)
 	if (phydev->autoneg == AUTONEG_ENABLE && old_link && phydev->link)
 		return 0;
 
-	phydev->speed = SPEED_UNKNOWN;
-	phydev->duplex = DUPLEX_UNKNOWN;
 	phydev->pause = 0;
 	phydev->asym_pause = 0;
 
-	if (phydev->autoneg == AUTONEG_ENABLE) {
-		ret = genphy_c45_read_lpa(phydev);
+	if (phydev->autoneg == AUTONEG_DISABLE) {
+		ret = genphy_c45_read_pma(phydev);
 		if (ret)
 			return ret;
 
-		ret = as21xxx_read_c22_lpa(phydev);
-		if (ret)
-			return ret;
+		if (!phydev->link)
+			return 0;
 
-		phy_resolve_aneg_linkmode(phydev);
-	} else {
-		int speed;
-
-		linkmode_zero(phydev->lp_advertising);
-
-		speed = phy_read_mmd(phydev, MDIO_MMD_VEND1,
-				     VEND1_SPEED_STATUS);
-		if (speed < 0)
-			return speed;
-
-		switch (speed & VEND1_SPEED_MASK) {
-		case VEND1_SPEED_10000:
-			phydev->speed = SPEED_10000;
-			phydev->duplex = DUPLEX_FULL;
-			break;
-		case VEND1_SPEED_5000:
-			phydev->speed = SPEED_5000;
-			phydev->duplex = DUPLEX_FULL;
-			break;
-		case VEND1_SPEED_2500:
-			phydev->speed = SPEED_2500;
-			phydev->duplex = DUPLEX_FULL;
-			break;
-		case VEND1_SPEED_1000:
-			phydev->speed = SPEED_1000;
-			if (bmcr & BMCR_FULLDPLX)
-				phydev->duplex = DUPLEX_FULL;
-			else
-				phydev->duplex = DUPLEX_HALF;
-			break;
-		case VEND1_SPEED_100:
-			phydev->speed = SPEED_100;
-			phydev->duplex = DUPLEX_FULL;
-			break;
-		case VEND1_SPEED_10:
-			phydev->speed = SPEED_10;
-			phydev->duplex = DUPLEX_FULL;
-			break;
-		default:
-			return -EINVAL;
-		}
+		return as21xxx_read_speed(phydev);
 	}
 
+	phydev->speed = SPEED_UNKNOWN;
+	phydev->duplex = DUPLEX_UNKNOWN;
+	linkmode_zero(phydev->lp_advertising);
+
+	/* as21xxx_read_link() reports link up only once autoneg completed */
+	if (!phydev->link)
+		return 0;
+
+	/* The link partner abilities are missing after parallel detection,
+	 * so the speed cannot always be resolved from the advertisements.
+	 * Take it from VEND1_SPEED_STATUS, which the firmware keeps up to
+	 * date in all cases.
+	 */
+	ret = as21xxx_read_speed(phydev);
+	if (ret || !phydev->link)
+		return ret;
+
+	ret = as21xxx_read_lpa(phydev);
+	if (ret)
+		return ret;
+
+	/* Half duplex is never negotiated */
+	phydev->duplex = DUPLEX_FULL;
+
+	phy_resolve_aneg_pause(phydev);
+
 	return 0;
 }
 

-- 
2.56.0

