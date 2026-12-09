Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786605;
	b=JDqjLQOhXGIGOcUmlrUaDfFrAuT4FjJUiI5P7VKW5XLXGjqDRdqmC8DMQkCnr5jKOpBS
	 BMKorqz5YLigxfeYTVxn92gTDo44bal/IO1usUPr0CLvJJmLbOo9RCtsQoOcNnzKzYIap
	 bU7TiVHnwurvZexGdBc8Kb2JURMdk/aL+JuVGQa1alKI6ueEPKqNGT3Lpgq/zli2VnYpk
	 25uTLr7IS2Oak7nzc87zy8pJk1kbz6kjguoZsqKfLtfp/9Gz/J2Vjpm5r0SHGKw1y1Lf5
	 m3jGsMf/s8pEgqaSFb7k88yRi3pNSXgHQYcamGQ1NaMz52w4QBWs5V+Iy0xTSLUkHyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786605;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=fnzowfzMd8n3+tQWfPGX72lijYhb7aqFRU8YEZAU3lY=;
	b=M6GNHM5+rXDmDRSZbn+XxYuRCJacUsBqbYmDIEXOLH9qlOSCrwEjH6fy5lZasZ62c7pe
	 d/IAXbwpzELicnLNeLxxH+aVcRDA88Y/R/TMAioz+OM1Y20w8c1/tldo9DSjY+E7ERNrU
	 688ucUMq3tqifz6Fpx7XP0n7mLCgz7bxOBPSA2IokK1B8ItoTm3P576LGkfjQSmm2/TAe
	 UoXFdj9CFTmMwkOYsaCGGdja2bZau2dOqxvGW+bVznswWz+filXHZwMPMEexZAqDM1ugN
	 fjeuCkt28raaw3pCaxg47qpEmYYwJ0FQoA6E+KhHCHE88v3tvDKh5adtYI6S457B/aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JQdhSEzG;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFAB606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFAB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JQdhSEzG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786603;
	bh=aE+bADLuc22qf/MdaKroJ73gaHuOrP+K4Sh8C010osE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JQdhSEzGW/AgIc6y+EQFg3CMttWXRNvoZAAho9H3zjmY2yjOCp3jjKIFfAHK8Re/4
	 QcTk8ncD/gTi3XeL+zFw/v7AA697Lc/7QFT54IwzmQPuiLg4v6N6bxnzdm10WIhUHi
	 y97G6sLBgGZHDvkc2v9n+l8X/QoYLg3b2ACTm0rgMDMOnkthMTLwoKUpT05XXGZUBP
	 9YwY9sIoV5i/wCV+S6+/7sHOb1coweOjZ29tJAn7LPfQp/XPUewEbFKKCWX6wiEXaT
	 maern81o/cqPM0oMSyCz/HPxFPcDOJZSB+qpWwtlxj2UkLp75RoZchQYzDxfUJNZeX
	 HL92BVR63/77g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7090E17E3B0B;
	Wed, 09 Dec 2026 04:23:23 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:52 +0200
Subject: [PATCH net v2 06/11] net: phy: as21xxx: Report the twisted-pair
 port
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
Message-Id: <20261209-as21xxx-fixes-v2-6-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The supported link modes are read by genphy_c45_pma_read_abilities(),
which doesn't set any port type, so ethtool shows an empty list of
supported ports.

Add a .get_features callback that sets the TP port before reading the
abilities from the Clause 45 registers.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 7a42d361dd9d..9edd0e932565 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -634,6 +634,13 @@ static int as21xxx_probe(struct phy_device *phydev)
 	return aeon_dpc_ra_enable(phydev);
 }
 
+static int as21xxx_get_features(struct phy_device *phydev)
+{
+	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
+
+	return genphy_c45_pma_read_abilities(phydev);
+}
+
 static int as21xxx_read_link(struct phy_device *phydev, int *bmcr)
 {
 	int status;
@@ -971,6 +978,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -983,6 +991,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -995,6 +1004,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1007,6 +1017,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1019,6 +1030,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1031,6 +1043,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1043,6 +1056,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1055,6 +1069,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1067,6 +1082,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1079,6 +1095,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,

-- 
2.56.0

