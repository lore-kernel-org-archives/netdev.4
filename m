Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786604;
	b=AeQILQo2Fu3OikXfpnL07Fz5O50THT0/00ULPN8Y4uThqRcJ3c2UgBguLbQLwEKtjd/k
	 GgXndv7u4gx3cWoOCa3cWGQY6BndSkPz4/7fjWxM2Or9/alLsnCI4q/lrFIIUDaKCBhxL
	 okzTtjjT+CkUba2UpCoV+D0IO3pHy8+xy0D1pOWy3UmPrCiuSrdffh+DlRXy4Ii/wlbEt
	 TmLVic2FPxnnq4moXuSQNqimt6V7XJr6l2V9/OpeFJazIzrYLhdK/ymsJJb3Fzsj+tnof
	 facX2TykqTZ8RIXjy6Tg5zAFeebhasGFnZR9xipYe30/Q9quLQsPi0J1kERda01b/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786604;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=77jFwsS48WcQmsWVo9MoGsI8FgHL/CXQP0039iCpmVQ=;
	b=znuOIigNE/j+RE5WMcu5vblEx3GJ7hBe9Kq/i6668fEKacpkj4ovaHvW2DbOPSxPQ4cG
	 7c+DUxBybQtUrpyo4dRZGWEtme0oSdzrCzLFoZxeW0LGHboG1aC8t6urcmU8gOk1Lyshx
	 a5ceEfJkSjQ4vs2u0gw2ZitFT79sXxCJ0rbSCSEiTeuJ78FScK8gLrakuJq95Eak3X6eu
	 w0z+ZFpy1xqtqqEkUs/vJZ0/XLel/i8BgNu08WKzvAQFqEjpMbBFcSKL9vDY5QgQNRJnb
	 tShfa8BBY3ze4l4xC//hMEXnSl+vXnq5b6neFPKukilmecSDjWiSiDHqKUBpN39EfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OGmWwNW0;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2D1606A33C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2D1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OGmWwNW0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786602;
	bh=sfKFTbrAhbQ2x84VWYCFmn5ve0a8xpC8EGznrm+8vi4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=OGmWwNW0LIH9DtLktDJzlS4NaIPKiu86CvZ6UFGkFxVoqMbNqxkT2vazSZAhRBDFX
	 DQcFbAk6KCogOXim8+c17hmkRrIybwT2f392ggJkXBC8PAQx7dFMgL1cSCnM4Smi6F
	 da5j9UPbLO3s3p1J8CCVM1cpluQpyLceo7MzfPucNhhcYTN9wHC9oQSCwglAKPbgW0
	 R8LoZwDcsgK/S88b7eQZORSGUdAHqh6ugKtzdtw9aPIIl2zot0q1KzekgFMvUwX2It
	 WkMo75Is6o+/XQhhfexerQoibN1staFFpd6Ya12HMTSjO2b0AZ9SA07etpVtmXB3TO
	 BLcxuMJoTFwMQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A5C3017E3B07;
	Wed, 09 Dec 2026 04:23:22 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:51 +0200
Subject: [PATCH net v2 05/11] net: phy: as21xxx: Fix LED hw control set for
 unsupported rules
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
Message-Id: <20261209-as21xxx-fixes-v2-5-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

as21xxx_led_hw_control_set() looks up the requested rules in
as21xxx_led_supported_pattern, but does not check whether a match was
found.  If the rules are not in the table, val keeps its initial value
of 0, so phy_modify_mmd() still gets called, overwriting the current LED
configuration with event 0, and the function returns success.

Return -EOPNOTSUPP when no matching pattern exists, before touching the
hardware, consistent with as21xxx_led_hw_is_supported().  As val is now
only used after a successful lookup, drop its redundant zero
initialization.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 80557bfc0001..7a42d361dd9d 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -834,7 +834,7 @@ static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
 static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
 				      unsigned long rules)
 {
-	u16 val = 0;
+	u16 val;
 	int i;
 
 	if (index > AEON_MAX_LEDS)
@@ -846,6 +846,9 @@ static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
 			break;
 		}
 
+	if (i == ARRAY_SIZE(as21xxx_led_supported_pattern))
+		return -EOPNOTSUPP;
+
 	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
 			      VEND1_LED_REG(index),
 			      VEND1_LED_REG_A_EVENT,

-- 
2.56.0

