Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000145;
	b=Q7kU9lCrvU8diqAESTTgF+glXQnvfvxwHvrNpNJ4+gq5bJAb2ZaKMaYubG1K/RyfCpIG
	 ss2ckaZymAq7ZugVewEGn3wAl2e58sil8ceivSpF3yqxZIhhA2/8OBKV4veIn4s6J/Z6p
	 +HAPprHrnZsR56Pfd4fH0+BQrQvdIBA7Ig/gQMYTgYYrva01u0aACuP8/mtbsBi5BSxzJ
	 kXgzIg/vGPXMwMykzeA8aQ66HWXMqs8PouypxbCvDNNdmer+9FLIbxOlXDgMmjGJ+g3Z7
	 xDcUZQ4YhDiOXlTF3iQEiLwS8B0Yx/ewNuy+phqRR59gRB0ChkN+xOOxgZ5osSfyjUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000145;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=c/uo2fBLKNu3tgoXeBxUDOO5FBhD422pjDylgIecemE=;
	b=ZJoJm3dyi4RUfIkIZ4T0l/osmo5eNFkaytza/9fjan4luBuxjkhvxQjP0QYU4Im52q8+
	 c9mOW5J8t+sssQVLPGj42lPTegKrOwY7FGSQibV1i8vGe/FvrLxiNMBrVHPiZc6hJen7x
	 2xs0Q5CRIy1Z2+PY1RMv1O1B9Mqs1snxrb9w9FV5bQpwX/G0mXu6XZBYZqtP6h1Q+wFfP
	 kBAXYdXi1QCYVE0XTgTx/jQyRLAr6JHdbMeqBIlLCLLfP5H0BvL6H+nDdzGb5XkdVq28o
	 4P7+fqQKozv5tLl+9UotAMeKYYPiaJ6IBIbBzhZJS7SQRsNylosALBb6wvwnz7U85bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=idCXnHOs;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1C6606A6B8
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C1C6606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=idCXnHOs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000143;
	bh=vBmvz7Hi6DU7yhvbJ1tWx3NhmTGYWLUIRxSr4Hwd3kE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=idCXnHOsE4wobhc/ouIKeCAZyvzGT/Hf316XUjNgsnzhI/Lz36TLFwIb1OulqX0u8
	 HfmJ6mgmZhAYUpMWo0gKI5XV8lCMWOWGFQnHlSBg/uEGE25jeFORV11Z6NPGOA+Waz
	 tAbhyEZ+7cCUHOrflZPd4lRU9lMGuOt8oZRpeVLnelaxZjbQ/MaRlr6fSzWdULiVB9
	 9j0woamuLz3EaUEut5nr2/ViHN52PjM7Bv3gJVBtIxbJCdStNlgOq8RHrddJ8q/z+/
	 sLc/CY3NVG+L9oajVaWOOzzzaJYmy4YGbZqJ667RbfdHCj40OZQOg/oG+BTOHGOPaV
	 w35R5YQi0K90g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5EEDB17E393C;
	Mon, 30 Nov 2026 01:55:43 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:21 +0200
Subject: [PATCH net 14/14] net: phy: as21xxx: Release reset before reading
 ID in match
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
Message-Id: <20261130-as21xxx-fixes-v1-14-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The Aeonsemi PHYs report a generic PHY ID until their firmware is
loaded, so the driver reads the ID from the hardware while matching
instead of relying on the ID cached at bus scan time.

The PHY only reports a valid ID while out of reset, which is not
guaranteed.  phy_remove() asserts the reset and phy_probe() deasserts
it, but probing only happens once a driver has matched.  Rebinding the
driver, for instance by reloading the module, therefore reads the ID of
a PHY held in reset.  This fails to match, leaving the PHY in reset with
no driver bound, which cannot be recovered without a power cycle.

Deassert the reset before reading the ID.  mdio_device_reset() keeps
track of the reset state, so this does nothing when the PHY has no reset
described or is already out of reset.  Since the PHY comes out of reset
with its firmware unloaded, it reports the generic PHY ID again and the
existing firmware loading path handles it.  If no driver matches, the
PHY is left out of reset, just as after phy_device_register().

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 5eea6baa75bf..761458c606a2 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -1196,6 +1196,12 @@ static int as21xxx_match_phy_device(struct phy_device *phydev,
 				   PHY_VENDOR_AEONSEMI))
 		return genphy_match_phy_device(phydev, phydrv);
 
+	/* phy_remove() leaves the PHY in reset and only phy_probe() releases
+	 * it, so release it here to be able to read the ID on rebind. No-op
+	 * if there is no reset or it is already released.
+	 */
+	phy_device_reset(phydev, 0);
+
 	/* Read PHY ID to handle firmware loaded or HW reset */
 	ret = phy_read_mmd(phydev, MDIO_MMD_PCS, MII_PHYSID1);
 	if (ret < 0)

-- 
2.56.0

