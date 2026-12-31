Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750560;
	b=p3QV1KkbDJwrHktlyxJC4+MrhNUky5Ixe76FJSXnKiWqi8MWRO/VziNq+nAb8AVjN7kM
	 a9k5ZHLD4QlbJHG9cmcidy6nzbbR0RqinXsmk8mZc4v7gZvO6BkWd/qvTaZa3jLqANBjN
	 LBOBlJtan5Q13fAR7VFf5P/8/c4Fe1EJFHPKDAhJO8hZf/fhKqCXhEkwnLvG04CtMXL76
	 +pjUqYHkekFHNgphdMnK30+e9L9nI8glQhekxPefljqKybJTkTi67+0szXvFNuHLHCAge
	 C1y7/vPAK5SlIay+vD43ON2cnum1CqTdcNwACN32n5sC4oI36QkHcVMPtgccxHAWTzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
	b=J19wA4aY5nwFtsbRUX2PlccQTmNuwcNy2huYDOIPeZbpJmPIpr0dZJGGLR6JTK/0PLWA
	 R9c3T+H4dHQjLmBdpS4VABJ9rp8EncZD7wfqyY+PqcrK7gPkEEENiYmDCn7DLnzdSwF7j
	 vPorctwbLgvDM3V1PfB/hEMf+9RdMU+inWA+jPf7lh9MTDinouPv1buTFDA3w1Zck0EZe
	 Jvx73lZ6tc6ais+eqIo72R8DuFcYgUHabO5/KF1/vaJK8SnmBmaIWSF3OfExZVYSFoU8U
	 N/g9uD8RDwJuN5GspbARjttQ1Fc1SsXkLJSR7sxOuVIsKize49fKkeazlaLFvdauC/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+nSkd7m;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B896F606A68E
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B896F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+nSkd7m
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adaf3b69aso9167256eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750559; x=1799355359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
        b=S+nSkd7mcnVzBmrqmU/eqD6+XrZ3Av8Wl08UT6sxa5g+xFHy2JMRGEs7vshUngAX/2
         BhQwAGy0C4VGIKNDnTM7ZU1WqtlkxHIftt61471SvVAtX77p1BVJRkmHvttZ9slTmDrc
         0WmFwU7APiO1Is2OwytOk8gkpKEod0yAm62His7hrTL27IsNAKv1co5SOuz71GK/mpz7
         6R1ZVWTdIqkotHdYo7KHPjCFpvtl+76gIPfajoPT8DT/H3HiIgqtA5t9SFZabcsvYd9W
         LLbxq17TE9PDAWYX767jDTzif2V3f4nUL0rZ195IYGlzY4hK0Uq14dLhaRZQYZzjqUhM
         CAFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750559; x=1799355359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIkiTLDzAhXYAnZP6FVbyvC+20qDqq8j6EyTqfElm5Q=;
        b=jkeWwGZ55eMYbYooe3zTLrBsQAd8qINXQnIBfuaYZdHfzJnFaQyMQknSZ5cxTwH5po
         5y6U4Yejk2AdrdeyeqS/ZbJCdhlOzOaRWA69cuK5GfPjP9CZLLd1zhCAJSp0IGDGTsOE
         G+WlKkcjwHmhogcVzwsORX5LTkE1WwTB62+O3DHQIVQzdfgqbg9QVzQ8wrSXCCMQ4u1a
         Bu56/6vfMh+4xijyBOZH2dtqvVEIBvBW6UEDRMFKKldra1uM30zuVKcEWGa6AbdJ4wXL
         trGo8eigyWcfr4O7xLstA9rsCWVXmH7yXCs7Cei4LosuhCqA1gEXrczho0dGh7mzyaez
         iSNA==
X-Gm-Message-State: AB4q+uGLfMryE8ZeLcbO4j7QVzz39wUgQatc30eVkpVFvMYRNa6Y3YsR
	eVz5Z+ps/O5AngBGzndc0SnOtKjwcafjOCwpyatu3c4MphPqfRVf66PxCF68AA==
X-Gm-Gg: AZFdTZfOfpnCGrwHXNyE9HNg+y9s1jFjGrFNAmBOiZSS0OBL4aGsHnJlWfw3RhHc3jO
	8NUmE8oIoe8gsvhFsH2InhR69iPun5YAKOdwvJmwYChjF6ZlxmFgfwxb8TqbCp06hJAS5K1CRkU
	xYnDIpOMkAzsW9Nt/eMu08gVYTl22bTMWdPE8F/z97qZM7AVLdCVGGV378c44iXrEjSgfhLCI/e
	tDn2CTEum4ex+gABfzxZWo6MYejQXaXXNuzLwtRE5KRns5GWCDKsy9I5qPdaT1flpHoiE3THbqj
	U8my91p7UZLPl6rYZ2dvN+8kEV7HuJSSmEA3DGqHADgx8yTWKYGEJ8g0MtuF5IIUT3F9LG37m2d
	9EYmYDLkpAsBVqnvF4oXn46oOW4FpxHcjp0tE+EpVxx/68hi+KufEUT+7H0x/kQ0eqfAsSknngV
	nXRLJKLqnhraV7tDqGxn/h/Fc+Cjy7i/H+Vzf0mNyRG4Wqg8BHzw1tY0SiNtcODScROpScVMZ4A
	ZQDzNpAVcaqqAC5KnOK3BKKmGYFFQI1JIvjsYi2Vf6/7CGHA0NKMPBgYa1XwypzoGgx3DAx0gZV
	OQqlFGmN3uWMxD6UeNMkdZAi0q3sXI5fePcvRlvuAmSVssTxFaU=
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr45718364eec.7.1798750558753;
        Thu, 31 Dec 2026 12:55:58 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:55 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 10/15] net: phy: smsc: wait for LAN83C183 power-down recovery
Date: Thu, 31 Dec 2026 12:55:14 -0800
Message-ID: <20261231205519.1376908-11-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

Add a LAN83C183 driver entry and resume callback. Wait for recovery
when clearing BMCR_PDOWN or resuming a suspended PHY. A timed-out
MDIO write can reach the PHY. Try to restore power-down on a failed
resume and return the original error. If that also fails, a retry
must still wait even if BMCR_PDOWN already reads as clear.

A failed suspend write can likewise leave BMCR_PDOWN set without
phylib recording a successful suspend. Check for that case during
initialization when phylib considers the PHY awake. Leave suspended
PHYs alone until resume.

The companion patch, "net: au1000: keep the MAC stopped until the PHY
link is ready", resumes the PHY synchronously before MAC initialization
and stops the MAC before PHY suspend. Both changes are needed to
address the MTX-1 reopen hang.

The specific PHY driver must be bound before the MAC attaches the PHY.
For a built-in au1000 MAC used during early boot, enable CONFIG_SMSC_PHY=y.
Module configurations must arrange for smsc.ko to be loaded before PHY
attachment. If attachment falls back to genphy, loading smsc.ko later
does not replace that binding and the recovery delay will not run.
MTX-1 validation used CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=y.
The boot logs confirmed attachment to the SMSC LAN83C183 driver.

The LAN83C183 and LSI L80227 document the same LSI/SEEQ OUI and model 4,
so this ID match also binds the L80227 and applies the same conservative
500 ms delay when clearing power-down. The entry otherwise uses generic
PHY helpers and does not program SMSC-specific registers. Hardware
validation is limited to the LAN83C183.

Sashiko AI review identified the dependency, binding prerequisite and
shared PHY ID. A host test simulated late writes and an immediate
retry. OpenAI Codex assisted with the review, changes and testing.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/Kconfig |  2 +-
 drivers/net/phy/smsc.c  | 47 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)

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
index 48487149c225..06ae2ea022c7 100644
--- a/drivers/net/phy/smsc.c
+++ b/drivers/net/phy/smsc.c
@@ -13,6 +13,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mii.h>
@@ -684,8 +685,53 @@ int smsc_phy_probe(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(smsc_phy_probe);
 
+static int lan83c183_resume(struct phy_device *phydev)
+{
+	int ret, err;
+
+	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
+	if (ret < 0) {
+		/* A timed-out write may still have cleared BMCR_PDOWN. */
+		if (phydev->suspended) {
+			err = genphy_suspend(phydev);
+			if (err)
+				phydev_warn(phydev, "failed to restore power-down: %d\n",
+					    err);
+		}
+		return ret;
+	}
+
+	/* Recovery takes up to 500 ms, even after a timed-out write. */
+	if (ret || phydev->suspended)
+		msleep(500);
+
+	return 0;
+}
+
+static int lan83c183_config_init(struct phy_device *phydev)
+{
+	/* Leave suspended PHYs to the resume callback. Otherwise, check
+	 * for a late power-down write after a suspend timeout.
+	 */
+	if (phydev->suspended)
+		return 0;
+
+	return lan83c183_resume(phydev);
+}
+
 static struct phy_driver smsc_phy_driver[] = {
 {
+	/* LSI/SEEQ OUI 00:a0:7d, model 4; shared with L80227. */
+	.phy_id		= 0x0016f840,
+	.phy_id_mask	= 0xfffffff0,
+	.name		= "SMSC LAN83C183",
+
+	.config_init	= lan83c183_config_init,
+	.get_features	= genphy_read_abilities,
+	.suspend	= genphy_suspend,
+	.resume		= lan83c183_resume,
+	.set_loopback	= genphy_loopback,
+}, {
 	.phy_id		= 0x0007c0a0, /* OUI=0x00800f, Model#=0x0a */
 	.phy_id_mask	= 0xfffffff0,
 	.name		= "SMSC LAN83C185",
@@ -887,6 +933,7 @@ MODULE_AUTHOR("Herbert Valerio Riedel");
 MODULE_LICENSE("GPL");
 
 static const struct mdio_device_id __maybe_unused smsc_tbl[] = {
+	{ 0x0016f840, 0xfffffff0 },
 	{ 0x0007c0a0, 0xfffffff0 },
 	{ 0x0007c0b0, 0xfffffff0 },
 	{ 0x0007c0c0, 0xfffffff0 },
-- 
2.53.0

