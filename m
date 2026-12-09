Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789361;
	b=OEWi0mRDZkrNbOyBk01NqJLkMT4Nk/okDD3UkdRsJnd4Ow5hkjGx0J9dz9NH/KnXYNR8
	 buM7erOz6WIOaq3WJ1sV5kkibabyWcf/++R0bHHAerrWSI3Pt7rujAevL9VsQtDS9RU7z
	 b9tlJR8Rc/Athyn1uwxysZWIrNxD8m9mGecZVnwyw+LRVLJaO9EIW30X+64PhCjKvT2IY
	 LVY0LltPeVYCMevvfSb7L+2WrQ++TkJbnJKDxCIhHzfq6h7DAcsxNlm/xlXTjJcNwwQZx
	 YTaOcrzsJU6D2qjpr02wLqrp0abSbESO/yAvfZXGpmvOLxAkIjCX4JaTKotbEZVLxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789361;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=JsDrg0oVjoAUby1xyRpbhgj/DqJbwd2whUsw5hIx0iQ=;
	b=M3ebVmyUPAHtqK1tsMoSDEg/pXKaVBxqdE7Kuaod65iFb1mmPn7AlfQ52jiHpUCT6BBA
	 0AvCSOV24bTMMwyn+H2qkkpacN55SnoYTEwAcDja/phUlEEUQU1n0vMS9k3wRuVczY4in
	 tHXl893qw2ZbrQdiZBW2OLs84VGyYNKR/4PFbAHIxJvMLFN+aQ0ZsIqbLp2/CGuU0FLBy
	 D/a8wrZ97e0nJgkU4y4d3ulWkifJPArSQD5d2ZLP52WI/tB1oI83wDoNLGi5dX2EXX+xN
	 YyqHIULzPE+XRIDkTNqhQ6NcIGT5RvjvmSF0UTv137NjCaWOgJDkUapOGu032OVTIHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Du7emSVi;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37352606A689;
	Wed,  9 Dec 2026 04:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37352606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Du7emSVi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789359;
	bh=0Rbhf2FQBTvlU2gSWpPEiWVHwljK4IHDDkdVGAoGuN4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Du7emSVizG2iSrAbRbLUobZpeau0O/LNkmrXjEt1YcAnGBiIQ21xypxM86gKSKtA8
	 QUZRPxcX926J6rVZ7/JBbVFTLXEOr4R7LNQzOE/n0I4jVdSfEFEfj32NmugcD/Tz04
	 ev5POzSpyvdpi9RGCbRc9jlhuwP+fILPxoEVkmzxZNcaaCDFUtH4nljF2f7Ek+hlGp
	 fH8jKa/Vh796rRE/cRvdW5iGM8cb07jSyqbdcL9GRrk4j09rxH4/hIy71W3GoHjY0f
	 d5P33fYW5V/716qYuqOH2IlRt7SZHtiEBy7BQXn71Lv1XodSN3C5c5fEYmUuuSNlNl
	 OxPyprmgITSJQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6C14F17E0D65;
	Wed, 09 Dec 2026 05:09:19 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:04 +0200
Subject: [PATCH net-next 03/23] net: phy: as21xxx: Reject out-of-range LED
 index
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
Message-Id: <20261209-as21xxx-gen2-v1-3-f38c790f65bb@collabora.com>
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

The LED indexes are zero-based, so valid indexes are strictly less than
the number of LEDs, AEON_MAX_LEDS.  However, the LED ops only reject
indexes greater than AEON_MAX_LEDS, which wrongly accepts an index equal
to AEON_MAX_LEDS, one past the last valid LED.

Such an index makes VEND1_LED_REG() compute an address outside the LED
register block, and overruns the led_cfg shadow array.  A bogus LED node
in the device tree can then cause reads and writes of an unrelated
vendor register, as well as past the end of the driver private data.

Reject indexes greater than or equal to AEON_MAX_LEDS so that only valid
LED indexes are accepted.  Since this is a hardening change only,
backporting is not required.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 8f8fe3c63b35..0a64a9d6e1fa 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -1081,7 +1081,7 @@ static int as21xxx_led_brightness_set(struct phy_device *phydev,
 	u16 val = VEND1_LED_REG_A_EVENT_OFF;
 	int ret;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	if (value)
@@ -1102,7 +1102,7 @@ static int as21xxx_led_hw_is_supported(struct phy_device *phydev, u8 index,
 {
 	int i;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
@@ -1118,7 +1118,7 @@ static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
 	struct as21xxx_priv *priv = phydev->priv;
 	int i, val;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	/* Report the shadow copy, as the hardware may hold the events reset
@@ -1143,7 +1143,7 @@ static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
 	int i, ret;
 	u16 val;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
@@ -1172,7 +1172,7 @@ static int as21xxx_led_polarity_set(struct phy_device *phydev, int index,
 	u16 mask, val = 0;
 	u32 mode;
 
-	if (index > AEON_MAX_LEDS)
+	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	for_each_set_bit(mode, &modes, __PHY_LED_MODES_NUM) {

-- 
2.56.0

