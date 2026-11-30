Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000143;
	b=GyWzlpNqPJAoiD3UI+nJyR9SSATObD0AslFgVYPOXOwLG0loBQLSjVW58U2DplNgKfaf
	 FBl4VCTzQL5Nky6itH0mrIpcHhGP2IAJzP+qHnHbm3kIRD7df2Ki8W/PGkxBNX7PGxvmE
	 xgGBCTVES+ZKYK7blbkfCmrB6x2cd1Cz/cnp4wIVrCBDBomCZ3O1o8xNZ+lRMr6Lwt4/O
	 dgxadlWVEiuw2Nn+qRhZME28+aLLwqvPzOW4g9Q/LOGikpZUq7jQDu7yGLbf7dzVLP7mZ
	 kK2LzcRg33ZPvd180yfBgQJW3bCsqMsxhm5sW7DmbMNTiXdw2AHsWBbrmvGKthLGk8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000143;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=hF1uvPxozpvMxJUJ7aHhtteWMzPOzIgp4Q4Ef5DVr04=;
	b=YIT4Vi90bg0TVxA4z6TyNYycTFfJgSXDS9qhWlyjkL+A9+YmHskQ28iV6VnHEPEFRqa+
	 /xjzvzX+HW4djHlrFXW/Mav85WBENdOUiqcmivifon/T7WRS8JIKlwolE88GXd+qa8frc
	 I8HXc8OGLOyIb47P66EHqAHT3PKVx6mvk1SFFMG5QYxiRrkCee6b5rmP9US0uLsycbavO
	 xbPsO5uufHuv9H63rgLjhCxgJ1KWoiy3qhJzmWbdYqbhelkJ05I1WXtlC+kCXQRxbZ84j
	 LxHQ9lbA7+gqxM3dwVp7hwT1a3fhGTeNsE9rGQALEU+kvCBP7XnrKDpLUtoRqur8rrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YvI0ypa3;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB57606A33C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB57606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YvI0ypa3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000135;
	bh=ZxNvEvjkJP7d+uNjKsK7horWKHPwQFvNRbnRIUbe+TQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=YvI0ypa3ckAm6LwlGl/wCY8tWoTON9J6dC/vJMPnLdUPUOcDOJryZBQB5StJVyU4p
	 vJQbAP1hlR1ODFUBq8mJwMnYJar9RgvkudWQBVKLsyrRboAD1Rh4d5iU7V6RVYW4h0
	 f/vikPVGZMhhX3tkYZw2wAUyd2FtQLqXE4p7tTv/lb0O5nfg7ofBxFT0Zfj60CZxeA
	 BX1FRVJwV7rEa5UuM5Cc5WOpy7Isi6TPvSdtdRdbti6Ex0k1jBnB+WdQuJCCYIQWQE
	 1GggWfIju6h5+8t4e6HhiB5leKTvPCndrdCcpJEa1mbOIZakVZNjxzLj8aoqi4xZfG
	 iONOTEhSeyD1Q==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CDC6617E0A61;
	Mon, 30 Nov 2026 01:55:34 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:10 +0200
Subject: [PATCH net 03/14] net: phy: as21xxx: Fix LED index bounds check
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
Message-Id: <20261130-as21xxx-fixes-v1-3-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The LED indexes are zero-based, so valid indexes are strictly less than
the number of LEDs, AEON_MAX_LEDS.  However, the LED ops only reject
indexes greater than AEON_MAX_LEDS, which wrongly accepts an index equal
to AEON_MAX_LEDS, one past the last valid LED.

Such an index makes VEND1_LED_REG() compute an address outside the LED
register block.  A bogus LED node in the device tree can then cause
reads and writes of an unrelated vendor register.

Reject indexes greater than or equal to AEON_MAX_LEDS so that only valid
LED indexes are accepted.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 5fb06cd765cf..5b38c641329a 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -781,7 +781,7 @@ static int as21xxx_led_brightness_set(struct phy_device *phydev,
 {
 	u16 val = VEND1_LED_REG_A_EVENT_OFF;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	if (value)
@@ -798,7 +798,7 @@ static int as21xxx_led_hw_is_supported(struct phy_device *phydev, u8 index,
 {
 	int i;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
@@ -813,7 +813,7 @@ static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
 {
 	int i, val;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	val = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(index));
@@ -837,7 +837,7 @@ static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
 	u16 val = 0;
 	int i;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
@@ -859,7 +859,7 @@ static int as21xxx_led_polarity_set(struct phy_device *phydev, int index,
 	u16 mask, val = 0;
 	u32 mode;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	for_each_set_bit(mode, &modes, __PHY_LED_MODES_NUM) {

-- 
2.56.0

