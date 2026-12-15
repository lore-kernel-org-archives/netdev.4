Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307516;
	b=fRPt66bh9URJL3re3FcH5EJa5BXSBMnjRVouOzGTYTKUIMx9dmSRbIvdb8gUMjqgwIG6
	 IqNJgjUennpmxgdNYjx6PKggIH6UHKL/tMfmDq9PW1NAAn6VfR4N90YtM27d9eGytUfNQ
	 9vaDpQhGAvzK7XNdNp1o6BdSjt+jzkCn55u2CPHmPNVRF/mIOA2FVbfs/o0rakLddAzkM
	 C+zU2nM5llHOQVhf/36UMQ2uMS7S7Wpe3ibCH83+rYARlBUzB90pW69VuEbSVm47r6ID3
	 p2uE51zmnntjkpnyT8uZBLLOmoi31UrhnNUGr+cFpenRvj/CEabtIkeDVM0JhDJpcEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
	b=Qqyb9L3cWyYkiH3j3pVRF89f9BalLQxxZ/AtpcCDR+XhJYrx3BVEARCmHFiXM5q3vKAP
	 jN/oH7L/k34Exbn3swjZzj8uwSgsl/QFjGqZHkL3lID+0AyCuaGM8fcxpdjSLfz66LWQz
	 Ka/UDJUuj6/Dql5PP6vKtm0YgpA0QTBkJk5JYcjeQEgPtzRRsSGdV+PXow+TmyzV0xWlj
	 RJ5AEY+bFYkW9qtHDP+as9ZAPKK6EeICzYK7dh9G8la32We1bcUgCb1xFH7XAg+0CPr/Y
	 Q2J6y2wJ2hWs5ZxxTfUw2v3VRiDUNE4sCAENR7CwPkahVBDcw5oWHt3n1c3SoEjsFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMjabnju;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A10460A2626
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A10460A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMjabnju
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso392658eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307515; x=1797912315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
        b=bMjabnjupy9ckUsLVW4xPHG2yXv6MWHbjXvScevPBcL1m3M+4+uhYEDXU0mtZE66PM
         b9AzxB5izf0D4yEMbNmegTJaCL3bW+cWmqKYInCZ9q+z02A95/nsN64A4+O8SBgKyRk4
         oPV1EdMaS9bGL/Rr5NY9bBhc86TwFn9H9Ex7gyIe++e1l4UyOW8MfjQH1SufCkoGBPGT
         Ju6hfioIF5HwNER9IEhHv7HQyCDDZ7Li7+DuIfK/po3jWLGJaE0br6+OlVLhuQnVGQQc
         JhKB6250NT6HRrSJX5XFS3fmtRn5JCDQ2m1TU1kjijH7b0W5uVsi43u8etGt0DFP/tBn
         ICCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307515; x=1797912315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LjrguWNu6Tj9pJfh5jtn36l0bwkc0JbSmkGPsUYkfEs=;
        b=oagyQ5z3ZMB/0cNMWEJ9gBP6Ko91tkTBgyGb/NojUbQXaIZnQjfmd0nREYqHY+9f5x
         nCGyKFrP1WJLATmFZZejD0e2GirV4uZfnw5SNnP8YOJnqWFaU/4Eae6n3kK/MRN7iM8K
         kqA6JoiPsGaAgC8MaaA6PhYMhJyIt69zBJPuphr7MiVxu3adaM4yQ0rnGDTD/VC+pPpT
         JZ/tcRYcInyzT3sqFAA9gOmR5qLiGzPl5cgA88BW23Uqnc+rqBiIlQGJUQn6/WA562Ep
         sp+j4VqBR0+MwcKEvvz0zlDUAbtt72XteU6OFpdcjGcehweMELiAfymN4phze1HJXZFG
         ljGQ==
X-Gm-Message-State: AB4q+uH0KehD1+royCoFLgHf3JyboaNbWy1KSFCekLt8vA3QyQ7EiXM7
	256ppLYgekSZYVTTPdxsethj1M68JflJSL75mD2SewgmsQUyBxhbl6Un98kTWg==
X-Gm-Gg: AZFdTZcaEsEyPuIDncXD2eFP+rZaOhyUHWTGxre2L6P+pZjYoDrKeHeXI3jbF5bbA2T
	TqJw1IJL7C8IWUH3c6QE+5XOWXfgKIE34ODVzRLFg5uoGSJRSYaQ5ei0m/thr/RwKzHgIBcC1Gt
	W/M3Vqc27UquQLts5qurMhza2r6wVYdCXGowM8gXBmxUEcu8jBzLqeKwDgPshKIMalcaCdQKO6U
	ast0tNPwmYXNSWOUJ72LYIlU6gk3KqprScBNucADsgOu385tktU9clvKefzgHDvDGJSHirZWgpF
	dEgH0Pd4t6mkpxZmeTyMP/jnbeS2E1liXwvBLIy8zlQwCjTbWshowBI2IwHd4CvfHUzh56LMW6y
	c0O9t0cl3i+kVa06E4RidQx/RhOWNQZWNAslXIKvD7jfANYwv3FoHSFd9XvwPQ0W4cH/YXI68e0
	9QOQFCoy7UrvhhBhYdt+Uh1D6eF5zAWrkPt35HG03+DzbZaoW290lYaxLsyG2w74Cm0boP4Mxa6
	Gw1PQVE9Lhd2W7qeErH9vXusNDAnulz2F/27yW+IsK+RZY6ETgt8UtNy8sIItwwi0GJgSaEtZ4U
	v5jC79Ox
X-Received: by 2002:a05:693c:3b07:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389fc9305b5mr11574146eec.11.1797307514666;
        Mon, 14 Dec 2026 20:05:14 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:12 -0800 (PST)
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
Subject: [PATCH net v7 08/10] net: phy: smsc: wait for LAN83C183 power-down recovery
Date: Mon, 14 Dec 2026 20:04:53 -0800
Message-ID: <20261215040455.33732-9-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

