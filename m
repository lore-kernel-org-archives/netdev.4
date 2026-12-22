Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961558;
	b=1C0voDtaZG6zqcdDDMXF2mFn6JHztT8ErwMfNhSBaKe9wbUWkRA+oBQFJYU0hjxH9HyP
	 Q3zIJ0NTMPohicLO/7HearHoMRe5M5m4II0BbBlApov6sfstpehEZRxznCfrZ5xxg3jax
	 3ZaE2eDT0pxhXGaW1hgf1D78EIVADqN6d7O4Mx5/nuw+I1RdUiHTxXLsQ9ovZqAPA8LUU
	 4yrmISgGeAIfjcsRctgk/KHf9J/5i+XHQhqU15xIq8N/tnUpIyp47Z759ETOc9tuI+2+z
	 zqgVYr96QI0ygwFr4D7+Dbn8U0JaVHR+xFEfGJ1lQTpQJpB9AkNpR1j52xVxWR/tQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
	b=CeeinT62tw5cKTA8XNtjc+saV8KM4q2eMbsUj9AgAjMZdk1wrA8JHqzDppz7OM/fq/+e
	 OJf01n8g4Ue+aU5hxDjDBKz5NdAxgRJy8a/u8KjncpDG5R4iUl7FN03Awzm63zXEFPuru
	 /EIeugIhl3jDqiCoMeFb1X7GMFyVK4jEdzAkd41/Me9awgk5Z9dohpRePP4xNleWIvGlk
	 l9E9bS+sWucrbRfaeX9VPA2sASVyV861qvN0OE/5ib/7Elzbo8DBKIe3HckMRJZvzUtFB
	 UaFUij6OH/UfcGC2xwJj0gWvQinCvgUhlR9wWMTeA4vH+z4bp79nyhVIeXEXEE20TnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paXgKaYA;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08189606A6A0
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08189606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paXgKaYA
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so889380c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961556; x=1798566356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
        b=paXgKaYAzhzPdxf4jEfEJDCMTPA8VftKyTHo/ZxYrrNxbCE9ronqUcLv2hVfyF+kqZ
         ymTRO0vahykU/y301jU1xFvK/Ppr9G5dN8ApJ5GObfX8Kouxyh3JzhAqJEWgHPdbhlLp
         BlGJNQWT+I7a8hxRQHU1XNexOi5pSIYNoE3gAMxX0YPeHfQ2i24TNnsatVEjoQ1JaeOk
         gBc4FphxCDEPKaZdNMXMRY6Tin9STuwKM27jDmE/fmZfqwE1EFfzbnqO34ewmVKihxaL
         V+cIpJeQktfmCwAAwqujR7TxFT+Uwcjdi24nPURMD/J5ZjyZG0oZ82yeNHCseXt2o9SJ
         B8ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961556; x=1798566356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
        b=KgR6/mQuLbwpSqih/h5CLCfdqBP13o6Okx35pfDqJ0QojZpLW+lQYEoxQlVTZyo6cs
         hDVcubwaFfk0ak0b8KjhiFTlLfSw41Lm1gaDqSmy9Z/ovDRnWO99IGz2xON3KRIUB5tD
         yp1tUM0gqx0cZ10wOd1BkmKwQYFSOTqNehMP001nD01O21/L7CHjDLEQHpizbRpC0cHS
         xBwcicC5jMzBCWR0DhgbUQw3gRfDoqpOmMSfUlhuZNyPKabuchIqtvLUw6z/Rx2pFkzZ
         Dx3eYPZQpzp4dxZIy3YVrqcbgP3eRtrX4YGPRuN/+ZwNcbTqD2bUbO86yyOy1PXHu6Ad
         +P4Q==
X-Gm-Message-State: AB4q+uEjvbtCHjk6mLca3HSNRofnyx/cJ/e7co5ea5UV+JHS2VSJdeBV
	/4AGDVD+RiT946dr6d4bP0f0i/p+UHL219wnw4Zu7GooWt04uS3br1TlurxQvw==
X-Gm-Gg: AZFdTZcId90kL+CaF7pYFYqxx/kIUbAi9oBiP8QQ7x+odmsYl2Q4Mb2by6i8MHb2eCj
	PsifNotblTjicrcit+VcbeglM8UWbqwcf0vl9al6bX7UHPsrk4tgXdAkEMwTmGlZIEyWWT/LJ7N
	zPog2ez/Eh4OKVLRGMe6S1W56xzoTlKpEGZ1/G5iG+5EFoQRgs7TGh2F8bLDIdF94NEtMPpc0+m
	hMe68mLhdpvY1YNJixLSxQiWhU5zzFGl6mrntk66BnV2My2HJlUeIsB0yRZO2fc5UEU3jl2nNBq
	CrFPzXgjieHhcylevzqyQp5kjF+1BTlQa7k0wp5hJO9toVdjBAztPE+VkAt0ag0O09P3dG6tlGK
	zSai0SVtA+vEij5yBcXI6rJABP6owzRlL2zZkavva9fldQLjcpQ8vZfIDKkb2nAu5caFZyebQXJ
	uF2tleO/pzmmY1DtxFZKp5VEwBEDstFuJJ5NClhzMERoEmwAyDSCIeNjz3I+NqiOlV82xDu+sjg
	+hMhxgP9VZTh2y5FXmAxpbdBp+0yilm4SJ/7tW5QXxdefy2WmsMjqrZcTARtH09a/TJoJzmiMn3
	j62/Ys0DHCVX6fe/29gwbUl0uUsBfkSjOQb6mIfPwO5aU13y2ba6
X-Received: by 2002:a05:701a:cbce:20b0:1c3:7255:fa4 with SMTP id a92af1059eb24-1c9b8372191mr2270382c88.28.1797961556091;
        Tue, 22 Dec 2026 09:45:56 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:54 -0800 (PST)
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
Subject: [PATCH net v8 08/12] net: phy: smsc: wait for LAN83C183 power-down recovery
Date: Tue, 22 Dec 2026 09:41:29 -0800
Message-ID: <20261222174133.2885567-9-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

