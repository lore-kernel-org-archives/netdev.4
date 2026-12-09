Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789360;
	b=NQTNuKDDpYmghgPIj07EfMkYUnO9OgIi4rJyWfqPkIu1i+xFH4BQcG2fA72EC18y4R5D
	 1RG0AQS7W9WSD+8vCYyfQ2WofRiLEoIK8tuMhpgO6lTtCzOV6HM+e1cBAxGuQbGOA8aiG
	 pUicFqG0z4Kka2SGCtlpxepv1nYYjqlkR2UKlD4dF+iAn0/tut2rrCTTie1t3YQEkVMUt
	 CHiu8eIi3JZtH11waDNN6FINOaCKDDTv7dHs/lcNpLMgj7Dii3nDxR3JEtWjFpjAOCqzK
	 DO+dZPjLZ6CwpyTnR/deFa6LedEz7uF6vaJJFj+gdCpPztKRoTiVJWncHhnMgwzhcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789360;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=bB8QnSAkkVoSqL9m0djEEQGh3DSMOe7ac6qQWAsdP1o=;
	b=NKp8IrWDHft7eBC3k4nlBinftnGUay7VhpmDu5kc0V7I3ztI12e1Dhui2OfaXYMnqzMX
	 dcblGDcFKrVAuL8OYu8IPxkmf8FAGkbyAZQUFmIurxTAbzeIJOADd1baD/RzlS314RWCg
	 QoTzeL9onvqlT+bbdnsUGzlo0p851xrO31fs8WixnPahfBF9wKNoR5J2j7fFn046T4bxa
	 2SW5pluvn83KVwdZghdZiZcIigJTTjPpzkIiiL7lSn89e2u5EOoTc+7SdetOWC39UXBWx
	 ZOnb+Xi9LguuYZvN2ZD0jbTBFrg1tCMo/msEYE5Mt2ZOLTCo9/wOrJW+kYa99ljYk2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=C4I3FiY0;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82805606A333;
	Wed,  9 Dec 2026 04:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82805606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=C4I3FiY0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789358;
	bh=D0CQht+h72RRC8DHMQ0uuBgZ/0ggVQpVd5UDJTxH6C8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=C4I3FiY0q4MmTCXL9G9DOVOANBXQFCBXrM5ZHacNTActkSYaF/1sjxk18tZ6LYREI
	 4S/IcXXNlzcZB/bvTlLr0T9vMieuqecZvWz1a64QBcxP3JZ5p2UPHLjUc8VRIe0xuC
	 G9MtRMZqqvUNyUgNncTJHcHQRlKQYPWpEGxgqVXirY9de97dXzyW+jIXCF5cS2N+m3
	 0rnQRQ8R/RBXqK9HOm1qHyvp6SOsbRMlyw6SA6QE8DDI6TFtPlaAaI9zWPozOsvNQc
	 d8UU2gfd+q0HwbaxnosqxMuXP8B0LhCdpY7vSBs6Ih9lI79gCGCDS2XotuX3+0iJZt
	 ZFZYWpA6Shnbg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E0BBE17E3955;
	Wed, 09 Dec 2026 05:09:17 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:02 +0200
Subject: [PATCH net-next 01/23] net: phy: Add .validate_aneg driver
 callback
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
Message-Id: <20261209-as21xxx-gen2-v1-1-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Some PHYs cannot advertise an arbitrary combination of their supported
link modes.  For example, the firmware of the Aeonsemi AS21xxx PHYs can
only be told the highest speed to advertise, while every slower speed
the PHY supports is implicitly advertised along with it.

phy_ethtool_ksettings_set() accepts any non-empty subset of the
supported link modes, so a driver has no way to report such a limitation
to userspace.  .config_aneg() only runs afterwards, and failing there
may put the PHY into the PHY_ERROR state.

Add a .validate_aneg() callback, which phy_ethtool_ksettings_set() calls
when autoneg is enabled, before applying any setting, so the driver can
reject unsupported advertisements.  Note that only the requests made
through phy_ethtool_ksettings_set() are validated, so .config_aneg()
must still cope with arbitrary advertisements, e.g. the one set by
phy_speed_down().

Suggested-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/phy.c | 11 +++++++++++
 include/linux/phy.h   | 20 ++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 079c53516f42..278879acf577 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1166,6 +1166,7 @@ int phy_ethtool_ksettings_set(struct phy_device *phydev,
 	u8 autoneg = cmd->base.autoneg;
 	u8 duplex = cmd->base.duplex;
 	u32 speed = cmd->base.speed;
+	int ret;
 
 	if (cmd->base.phy_address != phydev->mdio.addr)
 		return -EINVAL;
@@ -1198,6 +1199,16 @@ int phy_ethtool_ksettings_set(struct phy_device *phydev,
 		return -EOPNOTSUPP;
 
 	mutex_lock(&phydev->lock);
+
+	if (autoneg == AUTONEG_ENABLE && phydev->drv &&
+	    phydev->drv->validate_aneg) {
+		ret = phydev->drv->validate_aneg(phydev, advertising);
+		if (ret) {
+			mutex_unlock(&phydev->lock);
+			return ret;
+		}
+	}
+
 	phydev->autoneg = autoneg;
 
 	if (autoneg == AUTONEG_DISABLE) {
diff --git a/include/linux/phy.h b/include/linux/phy.h
index f1b1ad1dd82f..1e68f7db8e90 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -1227,6 +1227,26 @@ struct phy_driver {
 	 */
 	int (*config_aneg)(struct phy_device *phydev);
 
+	/**
+	 * @validate_aneg: Check if the given link modes can be advertised.
+	 * @phydev: The PHY device the advertisement should be checked for.
+	 * @advertising: The set of link modes to be validated.
+	 *
+	 * Called with phydev->lock held from phy_ethtool_ksettings_set(), only
+	 * when autoneg is enabled, before the new advertisement is applied and
+	 * .config_aneg() is run.  @advertising is already restricted to
+	 * phydev->supported and is non-empty.
+	 *
+	 * Note that other paths may change the advertisement without invoking
+	 * this callback, so .config_aneg() must still cope with any
+	 * advertisement.
+	 *
+	 * Return: 0 if the advertisement can be honoured, or a negative
+	 * errno (e.g. -EINVAL) otherwise.
+	 */
+	int (*validate_aneg)(struct phy_device *phydev,
+			     const unsigned long *advertising);
+
 	/** @aneg_done: Determines the auto negotiation result */
 	int (*aneg_done)(struct phy_device *phydev);
 

-- 
2.56.0

