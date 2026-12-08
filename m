Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691906;
	b=b7XpmrFJ/f2dgsCB6f2sOgeqy802CNRED0Wg31tstv7cfJrA2rfweWDzlob/qwGmU2Gt
	 butLoyDmV1J/vbdP4wjhU3WTPIDm4bl2d92KlMeGEeptaqhOq5HQvbgxHB0OxIHqHXfSy
	 NMJ2wvZ6SVKUv2TdHXTuddjM6XpSX+m6dK+5bH81vWcKGI/MfoU1+j+VGtLTAUCMD8YMH
	 Cu32G8zDiXgh/Z2cl2e7D4+QYGVO0JEjcd/SoZ2zAmQl4doKT5/jQH5kvlzgDwz+cD+SI
	 Q3bC5RCPfYpxDroyVSPBc4SNBynaV9qyKFjPOpUvb5nxuuCJasZigcrXaAOfBFjGlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
	b=WIbED7ON3BrRquzs+6sK0ohV0d8fd1U9RF8veKL9lQJYLYDTOb1DY/GdLW1duaLqQUvN
	 V08JRmXfYF9W7lJaf/0Ihb9w+t7eAd8Nz1k5YgUuT3yl9ZYEKxjorcjhOEZWS31UB4p01
	 lq/XQzvpIwR3TK48IFGhmFjv0nvu/Mahog0lPdrNrsF8RaqmDBzaWOEvIMJWgXcvOaBAi
	 RY2irzsXJfLPGH5mH9QMSK1z6zQJpf1JJAxnqBjJanehpEj7iVo1tX+JrADNjz1nDg315
	 6I5JzcTw1jkiZ9Ct09dATIYdEk7MB9vr7NSb9y3APhaXk72o7qE+DliuKmSlGUDm6KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHpzNSo3;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DF360A6F47
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DF360A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHpzNSo3
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so4639674eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691905; x=1797296705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
        b=HHpzNSo3ZmbXUGdbdai9NxGqK7zEGysxe+vxz67p7Hu4NrxBGY6U9GEQuehWfKrKyR
         5ivqALJwOSp/X3XBr6G1EULz1dzOuJurhpcIBwY+/gkFuAUBD8MlbbrFlgKDYaz6C85A
         Ivh+EiRfWDArL9hE3JpUtrbg9G41DXi/bdQ27b3TGDJnzXJFTU9UTWmdBemiweN100I/
         YJHMcyhvZTNfd7Vl1VHmIAR2v219H9poQEukd9tATnN0vLS7qh1fuT6MzPOG3Kis8Quh
         k1H8FFZbK1yPk11vlZbNIcIKrxEY1HPoEJTx7Y5PNr2jgTTy0ET8ayYxJq8HOrP/T5WH
         s9BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691905; x=1797296705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
        b=MlA/MUgOMVmZoZzKyJgpBDf923uGq68cfdKIpI7q+qtKI63LInVxuyXLH2nKpVL9jc
         OAPWAbEAS911vKHRUR5uqcZesyvSzpMI/ZGG4oZzgQwWx0r4Q1vUp2vS55ncl4EXBSpl
         Bwo74rHVmYwx0NXihrDXO/MEdqpn8p5EqJfad8SmOPWht7ycmDnaEj0QsZeqhEQJY2g4
         rfE+dwYQfgVeyxvSQEVYtXApY1qlhxhuEp9wrEsuZ1LKvqLy+qOQoffbZ8z1aYzp8RQI
         x4Yve3l++kF1lWRqsb7J2REW6Wmyv7qrm3nKtJudtiJyZ7+xtonLPUL5hhNQYI6jzF2R
         YAFw==
X-Gm-Message-State: APuU4Z+wnLEXbfRbWoKL+6uIGHuhc9q3BRjFeBNi5lq2CGRlc00Z45CI
	rP0AFH9a+WuI0qG84EZ7p4FxJNiDqLH7kjJ7HaevMscJND2QFtv2u247DoSWrg==
X-Gm-Gg: AZFdTZe218Qp9Flimf31ubRLSLDWPgJ9rYTYcGZLzF4DaC+QX4DQqy6FJ6NN6/KOX++
	D6h2/nayxlt4JddiwIxWl6MW7vnzOz6nEBea1Ol292PJJYYWeFZ4MnGGUMKLf/OAAm1JkDQZi4+
	Yj/sag/SEP7LWdijw2WGoeXYcPa68KrNuVk49W7Z17k+PmANY4konqqZU8klquakwRFAReF8lhW
	nKSL+FmQFVtoU1oaey+yvo7YtB8mHI/oq9CjAqAgh/480ImwPdH+YHuocPWY8XJnEb4fNQ2s1mQ
	cNuUBQIAWzeO/EY9HuvRuEwTlt8vZZugpGgHIJ5ip32kPJzi4Gmdqd/i3Ftu97o7kZU1jkjsUZE
	I/kmIAnmXKMJw2yA85BRyoSgHGxYpaNDmRo60BIhzmWgyH4kj6eWoZCTzolw2dCbbCQwsCMErO7
	TUg/USHEaW3D6aFMY57jn5beesVhK7+5RgUBnpi4sM4FZz4BFMav5gpByPEoY7M3w3GUlQIeoJG
	yEXUZbHa3NMGsAceN5jB+WKumMudPl+MC7w8WmrcBPoJOdR+kKNEMJNQNNfv2A8jdxz4QAysspf
	+BSG+Cuh
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id 5a478bee46e88-387520db8fcmr12123191eec.14.1796691905173;
        Mon, 07 Dec 2026 17:05:05 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:05:04 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 08/10] net: phy: smsc: wait for LAN83C183 power-down recovery
Date: Mon,  7 Dec 2026 17:04:46 -0800
Message-ID: <20261208010448.2916600-9-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

The LAN83C183 uses the generic PHY driver, which returns immediately
after clearing BMCR_PDOWN. Section 1.11 of the datasheet allows 500 ms
before normal operation is restored. Starting the Au1000 MAC before the
MII clocks recover can hang the MTX-1 when reopening its interface.

Add a LAN83C183 driver entry and resume callback. Wait for recovery only
when BMCR_PDOWN was actually cleared, and propagate MDIO errors without
waiting. Resuming an already awake PHY does not incur the delay.

This supplies the PHY recovery delay; it does not by itself fix the
Au1000 MAC/PHY ordering on reopen. The companion patch, "net: au1000:
keep the MAC stopped until the PHY link is ready", resumes the PHY
synchronously before MAC initialization and stops the MAC before PHY
suspend. Both changes are needed to address the MTX-1 reopen hang.
Keep this PHY change first so the recovery delay is available when the
MAC sequencing fix is applied.

The specific PHY driver must be bound before the MAC attaches the PHY.
For a built-in au1000 MAC used during early boot, enable CONFIG_SMSC_PHY=y.
Module configurations must arrange for smsc.ko to be loaded before PHY
attachment. If attachment falls back to genphy, loading smsc.ko later
does not replace that binding and the recovery delay will not run.
MTX-1 validation used CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=y;
the boot logs confirmed attachment to the SMSC LAN83C183 driver.

The LAN83C183 and LSI L80227 document the same LSI/SEEQ OUI and model 4,
so this ID match also binds the L80227 and applies the same conservative
500 ms delay when clearing power-down. The entry otherwise uses generic
PHY helpers and does not program SMSC-specific registers. Hardware
validation is limited to the LAN83C183; the L80227 was not tested.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/phy/Kconfig |  2 +-
 drivers/net/phy/smsc.c  | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 30e9d22c8d1a..10466b2574eb 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -421,7 +421,7 @@ config SMSC_PHY
 	tristate "SMSC PHYs"
 	select CRC16
 	help
-	  Currently supports the LAN83C185, LAN8187 and LAN8700 PHYs
+	  Currently supports the LAN83C183, LAN83C185, LAN8187 and LAN8700 PHYs
 
 config STE10XP
 	tristate "STMicroelectronics STe10Xp PHYs"
diff --git a/drivers/net/phy/smsc.c b/drivers/net/phy/smsc.c
index 48487149c225..c0713017e54b 100644
--- a/drivers/net/phy/smsc.c
+++ b/drivers/net/phy/smsc.c
@@ -13,6 +13,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mii.h>
@@ -684,8 +685,33 @@ int smsc_phy_probe(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(smsc_phy_probe);
 
+static int lan83c183_resume(struct phy_device *phydev)
+{
+	int ret;
+
+	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
+	if (ret < 0)
+		return ret;
+
+	/* The PHY needs up to 500 ms to restore operation after power-down. */
+	if (ret)
+		msleep(500);
+
+	return 0;
+}
+
 static struct phy_driver smsc_phy_driver[] = {
 {
+	/* LSI/SEEQ OUI 00:a0:7d, model 4; shared with L80227. */
+	.phy_id		= 0x0016f840,
+	.phy_id_mask	= 0xfffffff0,
+	.name		= "SMSC LAN83C183",
+
+	.get_features	= genphy_read_abilities,
+	.suspend	= genphy_suspend,
+	.resume		= lan83c183_resume,
+	.set_loopback	= genphy_loopback,
+}, {
 	.phy_id		= 0x0007c0a0, /* OUI=0x00800f, Model#=0x0a */
 	.phy_id_mask	= 0xfffffff0,
 	.name		= "SMSC LAN83C185",
@@ -887,6 +913,7 @@ MODULE_AUTHOR("Herbert Valerio Riedel");
 MODULE_LICENSE("GPL");
 
 static const struct mdio_device_id __maybe_unused smsc_tbl[] = {
+	{ 0x0016f840, 0xfffffff0 },
 	{ 0x0007c0a0, 0xfffffff0 },
 	{ 0x0007c0b0, 0xfffffff0 },
 	{ 0x0007c0c0, 0xfffffff0 },
-- 
2.53.0

