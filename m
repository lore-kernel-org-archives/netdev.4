Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672821;
	b=OeoBpI08qYHLeZEuRjb5BO3CJDaAombVvDuxrFvX4745yn4V5o54fb7Jdpu7wfDd4J5k
	 9bcLVMGvxDQYw0DAxRCClUDQqiIEYto1nCkAJhs74Cbl/erz6Gtc9RHhQO/cVegRzIY49
	 UsSU2KvPWn6YzaErDzWYIWTNYcMkZZJI05mVwg0ORIUzyqJmvdyk4LOKfJq1CN63qosHf
	 uv7Q/HqWcG9DAOUB5b+O6JECunG5dCJNHfCe6GdHFGih/J4PVoHqlrFkWYnjJaJwN3S40
	 q20m1Ruf4Dutzva6LlulYneuXw9OQETTXdyz5a9mRXog9yEQNeKt0koq7/lt7Bl9c0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672821;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1GArCCW1V0w3H7OTepTvfbcD1GB+oFDrHelcRPVK/Kk=;
	b=a7Kk9GJOyGWoxJJUCC04cv5mP0BoUMio0pwS1MPyB+QvjF2F48l0mFexZsSnRGgP1CwE
	 G0L12CLxFy83Nab1nV7pa0K2n63VuOBMZ/z8vqRvP0sMsSgvFL/dV5yC2W1HDR/vDQN5R
	 VYDsmN93oVp7CkpA66STXxU18T01Vhm57Hhs74vxCfEm5DZkte5n/BItn1JGd1NSq5Mi1
	 2bjKJyrFSj90FXASWLzd4BYBPioS+kn3Z+g9+lCiyeawoIzIdocrndANXktbjhgQUi4GY
	 JX4XHNWHQTiaLKYL+lNQZssrjOkSDm63LeutJHfT3RCuv+pyZzEd1trK0WOW7iwTISA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="cmo/iaV9";
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DEE606A6B1
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DEE606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cmo/iaV9
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-387609bc451so174903eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672819; x=1797277619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GArCCW1V0w3H7OTepTvfbcD1GB+oFDrHelcRPVK/Kk=;
        b=xIhn7eZlqrlsrVzCjOb9nNgNjD/FtZDIpdgWsbeNS/VNBd1SDs/DcxpbKpUyc1cHMD
         HCDEfQASzMX94FYXntBM68p0IW40Ey2Y+5DV85ijbwl9BtMBhTZjlqlkaJrzyFCnCKD3
         qRR3Pxqxjv5eYOfkYBzXRKAKhOj2eADjGnsWRUYpRjHapvdizqMhtnc5+ySC5PsP29Gs
         EeETpuzOnZvEzQqmz1ra9ri5IeE4j2gFDpYb+/SKxwO6UQoN7XI1VoqGjYXJTC7l9kD7
         hS1Xc8686FqtHciD8aPOPcMYlzyciZ97qaHGczVaVnYAUe/xENf1k9cS5KOxp5xpUOT5
         Y2yg==
X-Gm-Message-State: AB4q+uF0L52llApq14ioNJ69MsFYVOiZ8b2XxDZl5EqtvfeOG3d4lB9u
	udFbAXaB+cq+Ec5ScO6mIP8CMTRzV4+UZCL8bMs6+IzHOw37CHt+1UFMBcMsQ4bg/zyhuxEGYWG
	uMq4SGtzGIUG/px2T06W8tkgfc7de6Mc75PR/p22WORtL9i7ZbnPdc8HtGNzv2HWqmzkSVxNJy/
	gSx2GlJkZe/ey0c6dkHMkEQhC3uukw//lAHqykzTDkEURdlYD4pkn6HTqYqgyDdk0pcWxU+6ubK
	9w/w7QtlF192Op0
X-Gm-Gg: AZFdTZe1dEmIdVMF7jYuVsz8zK+W2+Z5OjQB/oKppahRf3tVyI7VyLEHuxusq9O5ajr
	e2Lm80O2LCsHxysxibkAA+yONq9bA/LazX6gcPffuNmCLv+lsOz1OPd0cZhMz5U0DnTzTdtHZV3
	z7hhLvdKWip4W7J6gHIhhBvMj9UStEyQuO/wPY7mFiz7brByxunKVnLtAlBPJgClBSfEAac0ZX5
	hJ5mUgDL4909Od0syH0CK433Rd8eQcPvW7B5CSCrb6oWUanYgDozdWZWqIzeOLXq6nP3vBPstUW
	Yw4+SlZT86JNpK6DFznpVwPYayw+c8A5VYmRLkAecMILFhPjeTHE/wTQnqG1h3Jq2E/3KpAI7nf
	yhGyrqnrf/2t8gNzHWyfuXGbA6EiMQvfxM9qLelmJlhD3F/ABuUcYUPvDhUp0sLgUTQ65Qluajp
	txDhikTxdMObFWjPojBTb2MDcaQ0x23W2DzJqr520XcXg=
X-Received: by 2002:a05:7301:6198:b0:386:1901:d994 with SMTP id 5a478bee46e88-389abcff861mr537598eec.5.1796672818474;
        Mon, 07 Dec 2026 11:46:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521f8766sm1799688eec.22.2026.12.07.11.46.57
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:46:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso162188eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796672817; x=1797277617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GArCCW1V0w3H7OTepTvfbcD1GB+oFDrHelcRPVK/Kk=;
        b=cmo/iaV9pSn2kkNRvzpPlKGjlL8JRD2D28WZk1P+jDTDkKO5veqGgRPhb1cWsgR+im
         GbbWsRzlaXGmEL0eM7tRW4wPAn14mubtMLqfojihUIbm6NY0if39yE6yPdWDpO4HLobg
         KMcVc+aSjiA6oXGABWIfXIpFPguWpG4U0CuTE=
X-Received: by 2002:a05:7023:e5f:20b0:1b5:c3a2:fce with SMTP id a92af1059eb24-1b5f3756a8amr470520c88.5.1796672816724;
        Mon, 07 Dec 2026 11:46:56 -0800 (PST)
X-Received: by 2002:a05:7023:e5f:20b0:1b5:c3a2:fce with SMTP id a92af1059eb24-1b5f3756a8amr470475c88.5.1796672815927;
        Mon, 07 Dec 2026 11:46:55 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38046662c88.1.2026.12.07.11.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:46:55 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Michael Walle <michael@walle.cc>
Subject: [PATCH net-next v3 5/5] net: phy: broadcom: Recover BCM54210E from aborted cable tests
Date: Mon,  7 Dec 2026 11:46:40 -0800
Message-ID: <20261207194640.1454021-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207194640.1454021-1-florian.fainelli@broadcom.com>
References: <20261207194640.1454021-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Nicolai Buchwitz <nb@tipi-net.de>

A stuck ECD run can leave the PHY in PHY_CABLETEST indefinitely.
Time out after five seconds. phylib reports completion without
pair results, so log the timeout to distinguish it from a
successful test.

Reset the PHY from bcm54xx_config_init() while it is still in
PHY_CABLETEST, which phylib reaches through phy_init_hw() when a
cable test is aborted. This covers timeout, status read errors and an
interface stop during the test. A reset stops the ECD engine
before the defaults, including auto power-down, are re-applied.

The reset is done there rather than in a .soft_reset callback, since
phy_init_hw() would otherwise clear phydev->suspended after every call,
including when no reset took place. It is best effort: a failure is
logged and config_init() still runs to completion.

A soft reset may clear register settings outside config_init().
Flush the clear-on-read statistics counters beforehand, and preserve
the LED routing as well as the enabled wake filters and interrupt mask
across the reset without changing the host IRQ wake state. The
PTP timestamping configuration is re-applied by config_init(). The
normal initialization sequence reapplies the driver's defaults,
including its LED configuration.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Co-developed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/broadcom.c | 95 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 93 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index ea581fc4dbce..6e6aebffee5c 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -30,12 +30,16 @@ MODULE_DESCRIPTION("Broadcom PHY driver");
 MODULE_AUTHOR("Maciej W. Rozycki");
 MODULE_LICENSE("GPL");
 
+/* An ECD run takes less than a second */
+#define BCM54XX_CABLE_TEST_TIMEOUT_MS	5000
+
 struct bcm54xx_phy_priv {
 	u64	*stats;
 	struct bcm_ptp_private *ptp;
 	int	wake_irq;
 	bool	wake_irq_enabled;
 	bool	brr_mode;
+	unsigned long cable_test_timeout;
 };
 
 /* Link modes for BCM58411 PHY */
@@ -465,10 +469,83 @@ static int bcm54811_config_init(struct phy_device *phydev)
 	return bcm5481x_set_brrmode(phydev, priv->brr_mode);
 }
 
+/* Reset the PHY to stop an ECD run that did not complete, the engine cannot be
+ * stopped otherwise. This is best effort: the caller goes on to re-initialize
+ * the PHY regardless, so failures are only logged and never skip config_init().
+ *
+ * Called from the cable test abort path with phydev->lock held.
+ */
+static void bcm54210e_cable_test_reset(struct phy_device *phydev)
+{
+	static const u16 wol_regs[] = {
+		BCM54XX_WOL_MPD_DATA1(0), BCM54XX_WOL_MPD_DATA1(1),
+		BCM54XX_WOL_MPD_DATA1(2), BCM54XX_WOL_MPD_DATA2(0),
+		BCM54XX_WOL_MPD_DATA2(1), BCM54XX_WOL_MPD_DATA2(2),
+		BCM54XX_WOL_MASK(0), BCM54XX_WOL_MASK(1), BCM54XX_WOL_MASK(2),
+		BCM54XX_WOL_INT_MASK,
+	};
+	struct bcm54xx_phy_priv *priv = phydev->priv;
+	u16 wol_values[ARRAY_SIZE(wol_regs)];
+	bool restore_wol = false;
+	int wol_ctl, led_ctl, ret;
+	unsigned int i;
+
+	/* The statistics are clear-on-read, do not lose what was counted
+	 * since the last read.
+	 */
+	bcm_phy_update_stats_shadow(phydev, priv->stats);
+
+	/* Preserve the programmed wake filters and interrupt routing. The LED
+	 * routing is preserved regardless of Wake-on-LAN being enabled.
+	 */
+	led_ctl = bcm_phy_read_exp(phydev, BCM54XX_TOP_MISC_LED_CTL);
+
+	wol_ctl = bcm_phy_read_exp(phydev, BCM54XX_WOL_MAIN_CTL);
+	if (wol_ctl >= 0 && (wol_ctl & BCM54XX_WOL_EN)) {
+		restore_wol = true;
+		for (i = 0; i < ARRAY_SIZE(wol_regs); i++) {
+			ret = bcm_phy_read_exp(phydev, wol_regs[i]);
+			if (ret < 0) {
+				restore_wol = false;
+				break;
+			}
+
+			wol_values[i] = ret;
+		}
+	}
+
+	ret = genphy_soft_reset(phydev);
+	if (ret < 0) {
+		phydev_err(phydev, "Failed to reset PHY after cable test: %d\n",
+			   ret);
+		return;
+	}
+
+	if (led_ctl >= 0)
+		bcm_phy_write_exp(phydev, BCM54XX_TOP_MISC_LED_CTL, led_ctl);
+
+	if (!restore_wol)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(wol_regs); i++)
+		bcm_phy_write_exp(phydev, wol_regs[i], wol_values[i]);
+
+	bcm_phy_write_exp(phydev, BCM54XX_WOL_MAIN_CTL,
+			  wol_ctl & ~BCM54XX_WOL_RST);
+}
+
 static int bcm54xx_config_init(struct phy_device *phydev)
 {
 	int reg, err, val;
 
+	/* phylib reinitializes the PHY before leaving PHY_CABLETEST on an
+	 * abort. Reset the ECD engine before the defaults, including auto
+	 * power-down, are applied below.
+	 */
+	if (phy_id_compare_model(phydev->drv->phy_id, PHY_ID_BCM54210E) &&
+	    phydev->state == PHY_CABLETEST)
+		bcm54210e_cable_test_reset(phydev);
+
 	reg = phy_read(phydev, MII_BCM54XX_ECR);
 	if (reg < 0)
 		return reg;
@@ -1481,6 +1558,7 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
 
 static int bcm54xx_cable_test_start(struct phy_device *phydev)
 {
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	int val, ret;
 
 	/* The ECD run never finishes on a line without energy while auto
@@ -1499,20 +1577,33 @@ static int bcm54xx_cable_test_start(struct phy_device *phydev)
 	if (ret < 0) {
 		bcm54xx_adjust_rxrefclk(phydev);
 		bcm54210e_apply_master_mode(phydev);
+		return ret;
 	}
 
-	return ret;
+	priv->cable_test_timeout = jiffies +
+		msecs_to_jiffies(BCM54XX_CABLE_TEST_TIMEOUT_MS);
+
+	return 0;
 }
 
 static int bcm54xx_cable_test_get_status(struct phy_device *phydev,
 					 bool *finished)
 {
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	int ret;
 
 	ret = bcm_phy_cable_test_get_status(phydev, finished);
-	if (ret < 0 || !*finished)
+	if (ret < 0)
 		return ret;
 
+	if (!*finished) {
+		if (time_before(jiffies, priv->cable_test_timeout))
+			return 0;
+
+		phydev_warn(phydev, "Cable test timed out\n");
+		return -ETIMEDOUT;
+	}
+
 	/* Put auto power-down and the forced master mode back the way
 	 * config_init() left them, the cable test cleared MII_CTRL1000.
 	 */
-- 
2.56.1

