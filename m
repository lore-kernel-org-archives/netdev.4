Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000144;
	b=NROGBdRGnPT5Voel3RNXt6v6MH05j3C6yF05SUTkLF0FtnJlhXDNojTvz1XpUEPWbbx6
	 M+g48SQzgzHeOo3rgKM++bs5Zi1QxPhNs3GG4LRNb3hWgzXUtIcJY32cqjQg35Riddr+T
	 8gmfB9qDDFOIxJW353wwEtUYd+ix6AU1mbkdjZ7zK98zidj2QkkoBGdFl9iqV0z1Uu2N9
	 OKeKFQYnI/3L7GoGbeXsAyv1NNcL56tLt7rCi/r/SIeZM8mfIIhWOneUFYdBx/pl+aZ7V
	 RkULsP/hH/C9W4n556jZNyZR2JGAI1jefzSIWLQfKXFsdOQ89qbFDZIVKLPnwvZ9r4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000144;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=uyqq3MlgO7t+dqZBlUMLMQbpQUOshZxVAncfVLqgmjY=;
	b=mBkOnvhFcj9MQtFYen/AxYCYszgZLoX6Fniub8u4bTkE1DZULKwOGGS30zDADYGFXNdF
	 Bu1ezBYM/s7MbF+Ig4PT1ijqZvuiu4/yIp6bbm6//kctHlgxCECax72Mwy6V3j6j27lqJ
	 NEC3gwZ9EBWAuxQVZQDZINqdEJKuya3gGGj7jNkCb7GkDH6uir4V+BvT6fQVzO/CCC0a3
	 cVu2WXHCInMZV9/XJZOQb0uLumw0v4Nry+qmpVdShgREnZM+m4F1YD0thcYsYCl0+fIpO
	 CqnEGPAjKidTI4PPybrQQnGoysOqZSHK+xSHfwD7pkQz0Czee8uh5JpUXq9MkY8MqYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JpaZKOr0;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C79606A687
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C79606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JpaZKOr0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000140;
	bh=hvoVEQvqeXnTRr2hQVhYG9QDJIot2X96edTfDNKI5mw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JpaZKOr0ZavvPgpz9arfnkRLEWt4o1TA01JTDr9Az0tJBpjQqFxjC3rhdpeyb6u3n
	 u72KIa+4cMTzZ9NTandDpMcIIoW7Lk/YUq6fGV/GGJxsTqlBTgZWnjzaRWJiEbkOgz
	 nFVkjugI2t7Vuh8uIOS6tlffMQJWk+8UZLam0HUFC19jvRZfQxM9j7PyDg3YIHKL1/
	 nhYZc26e0Y2GAaSPKm0oOSjEOFyO1K9WmukUcbOun0aI4p7I4eJ9EhatwY7HqIz6n0
	 uKZWjX9iHR6pKAlw2MnrA3hTKWJ88sQgpRnHtsE2BDuz64SOqDOdkLTZ/nFcZ35VLo
	 pCEF1SDoCMLlA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5344917E15B3;
	Mon, 30 Nov 2026 01:55:40 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:17 +0200
Subject: [PATCH net 10/14] net: phy: as21xxx: Fix LED hw control set for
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
Message-Id: <20261130-as21xxx-fixes-v1-10-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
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
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 90b6f528f76d..1c4a808bf01e 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -844,7 +844,7 @@ static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
 static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
 				      unsigned long rules)
 {
-	u16 val = 0;
+	u16 val;
 	int i;
 
 	if (index >= AEON_MAX_LEDS)
@@ -856,6 +856,9 @@ static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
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

