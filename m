Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427410;
	b=oMWZHyrRCgQUY+olknyhNhfCl+QxTz8KDUC8w6zesHqVfAy6Mo/BTYiCKzUXN9fGj7Yf
	 FZVwBdGxE7Juz182giZrh1+TJ9L9EuzGBiNwIik7UkYsZPbgcvIUZao45ok2QVOb40Cam
	 w9b1UoDzB7yAl4cKlSwpNenYlNakJtGTXazmvk4CsPenXmg8NOPWV/4nUElKPNMrl1kca
	 uKuTgRFok84DRwdJh7F3P5nHT+pCMIFbeWDMRPwlABIUm9nnX3xIvRJ9rmdwDS0n7wiOl
	 wVvYr3+z5pQILjSA+Ka1MWMy6nGWgdyscx+NMBrMRjibGaceynEdZtwQTpNgBnV4Ojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427410;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=BjrsUmev16mqX+g7/M+oAcAttRlJM05daDptYbeq+Es=;
	b=DByH6dhBYUOSxTgoFeWnd7UOZ3XgtMs/IWq/pd2rkie/FF7FEdhlhe1v3nupN3yK8XJ5
	 LUYTZNj9V8xxHpgZaWmMerb8453p1IXc173IokqAHFXKN5ceCc0sGeW+gaLJQn/JIPgFA
	 5g8MAEikLc5L0lHbF73pcHCi37xZxIy9tp6rrOURxrGgkztWY1DOEgOT25phOJPCGM6vR
	 PFnRrp0Ttg7ETo08BuV7kiWJXMoWvQ0Inz6VGiaC3Bc9g/IFfM8yltDYNQdzWROe1w5bJ
	 s5LFpbvwRSx7DXsw8fF33hdbwjifhjIgucBj2K0V8fJpIDCHiYgkxAOO4f5L8ek96Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EtgnXkrH;
	arc=none smtp.remote-ip=209.85.222.227
Received: from mail-qk1-f227.google.com (mail-qk1-f227.google.com [209.85.222.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9B860A2629
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9B860A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EtgnXkrH
Received: by mail-qk1-f227.google.com with SMTP id af79cd13be357-945e6d9ceeaso140996885a.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427409; x=1797032209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BjrsUmev16mqX+g7/M+oAcAttRlJM05daDptYbeq+Es=;
        b=1xVacXvET/xlMI/hngK3HH5+M2cqfeSIihewnqBxGoRQtRjHAWZq5kvJ/ZtQEMg4fi
         +R4uyyK5Ad7qkR18ijHibQrf41wkg3KuFycK9EOhoMjQT8uUPMRHe6hGUUeu6mNiZapJ
         X60fmYUPYRsS1zguLJRLTPhRMZROUh6IKS2VTv8kZV/NCFU+0ppMKHf4QlFMq8xyHF3L
         Mdh5aHwiNDHD1riVcbn/d7/ekDdRnN1E6Bt9RW2ldBH7wi14JRsmNCl3mYd+JSgUgD81
         +DR6q/vA8iCfLLMJSsWcCoVaPBLBjFFuX0oq+BAWewT7BzyaVUpaynlg8i4KloqvkjyI
         kkvw==
X-Gm-Message-State: APuU4Z/tMnY8Zy4YlWb/RjUJgv2QBKcAVSfjFrZ/OlB4ALgA1aQSPWN/
	ACbFOGlVGmiWRyi99AevJR3mFjt4ZTrtFP6pFTiGhSbPTzuRHwH5mqHvgw4nrBCjve5W3a4qjsY
	CKgseTQOHqKqzlhFs6xf494pKbDj8OagHlDIoPrWQ1QiTJIDugA/Q1HbcqR6Etrt1bzDzElvZ8U
	TQfN3nm8lg0pQhgJmf2NRbR2ED5QvZXtaGkyxww8eQNTfkerfo+8q+d9LKzWQ5RKG0LpsJRnHnx
	dao8YbjX2wQhdHS
X-Gm-Gg: AZFdTZehCdVRYScrsg8FmEeozoru2z3yQ/Ue38X2dS0MSD3GR9AC4/8anpgsL3Ot8NY
	4SN69R6d4D8nFgN18wJOe7DGGPUYAL0scS/DNv/s0g0flrTURuhTQyBgydKmYj9SwW9TAbCL/+3
	ifP3oQYxjadz1YMmQgolhpHcMUD/A+hpAaCqVThpiEUBodc24izc5LSPh6yjJzza/Yi6nPPg01s
	0SDjCqH1YvbNy9RV7FGOiKHZsik3vy1dUzcqcznus3gqVg4bPusKIx+7ExB6B174ibsfQWKM67M
	S6b2gE/2JaCbbt+51uiYeTYANDcD5AQqIlp/dETsUYLNOQ2dWCnahuy2zUH8ClcVvWrLu/zVMDE
	IfVHJL2IF4zLZu3pZbsvAnzW/AVOmzl7gQn8PTKFbRzNCw/xWN5hFcOYVkjCdzqStMoudYfKsIt
	M9yt24w+KHgk8w5eIGLhATAToCs2YHyQ0oaWX7w+aD
X-Received: by 2002:a05:620a:260e:b0:946:c55c:dcfd with SMTP id af79cd13be357-94a8279af96mr580562485a.14.1796427408921;
        Fri, 04 Dec 2026 15:36:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e7afb2fsm30403085a.16.2026.12.04.15.36.48
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:36:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92179251e32so28587386d6.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796427407; x=1797032207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjrsUmev16mqX+g7/M+oAcAttRlJM05daDptYbeq+Es=;
        b=EtgnXkrHiTpQ+vCuh0vs8yEPH4vrKyJeH1+HYl1thuUvW3wzywuQs7kHBLGsOseK0V
         Y8/HuRq76YLBDQCRj/CbORVsxjjnOWeVTAKV4/RNKWaNZ8VunHfhJSyxboGooGgTQO+r
         otSeGT4hqWqd3A4ZyTfTJXv4s5Zkv7dievEjo=
X-Received: by 2002:a05:620a:4045:b0:93f:633b:ee13 with SMTP id af79cd13be357-94a8279acb3mr598085285a.28.1796427407437;
        Fri, 04 Dec 2026 15:36:47 -0800 (PST)
X-Received: by 2002:a05:620a:4045:b0:93f:633b:ee13 with SMTP id af79cd13be357-94a8279acb3mr598081985a.28.1796427407005;
        Fri, 04 Dec 2026 15:36:47 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm341803785a.31.2026.12.04.15.36.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:36:46 -0800 (PST)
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
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 4/4] net: phy: broadcom: Recover BCM54210E from aborted cable tests
Date: Fri,  4 Dec 2026 15:36:33 -0800
Message-ID: <20261204233633.3790143-5-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204233633.3790143-1-florian.fainelli@broadcom.com>
References: <20261204233633.3790143-1-florian.fainelli@broadcom.com>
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

Reset the PHY through phy_init_hw() while it is still in
PHY_CABLETEST. This covers timeout, status read errors and an
interface stop during the test. A reset stops the ECD engine
before config_init() can re-enable auto power-down. Propagate
reset errors to phylib.

A soft reset may clear register settings outside config_init().
Preserve the enabled wake filters, interrupt mask and LED routing
across the reset without changing the host IRQ wake state. The
normal initialization sequence reapplies the driver's defaults,
including its LED configuration.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Co-developed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/broadcom.c | 80 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 19b97beb8be8..3b32c15e4dd6 100644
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
@@ -1471,6 +1475,7 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
 
 static int bcm54xx_cable_test_start(struct phy_device *phydev)
 {
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	int val, ret;
 
 	/* The ECD run never finishes on a line without energy while auto
@@ -1486,21 +1491,89 @@ static int bcm54xx_cable_test_start(struct phy_device *phydev)
 		return ret;
 
 	ret = bcm_phy_cable_test_start(phydev);
-	if (ret < 0)
+	if (ret < 0) {
 		bcm54xx_adjust_rxrefclk(phydev);
+		return ret;
+	}
 
-	return ret;
+	priv->cable_test_timeout = jiffies +
+		msecs_to_jiffies(BCM54XX_CABLE_TEST_TIMEOUT_MS);
+
+	return 0;
+}
+
+static int bcm54210e_soft_reset(struct phy_device *phydev)
+{
+	static const u16 wol_regs[] = {
+		BCM54XX_WOL_MPD_DATA1(0), BCM54XX_WOL_MPD_DATA1(1),
+		BCM54XX_WOL_MPD_DATA1(2), BCM54XX_WOL_MPD_DATA2(0),
+		BCM54XX_WOL_MPD_DATA2(1), BCM54XX_WOL_MPD_DATA2(2),
+		BCM54XX_WOL_MASK(0), BCM54XX_WOL_MASK(1), BCM54XX_WOL_MASK(2),
+		BCM54XX_WOL_INT_MASK, BCM54XX_TOP_MISC_LED_CTL,
+	};
+	u16 wol_values[ARRAY_SIZE(wol_regs)];
+	int wol_ctl, ret;
+	unsigned int i;
+
+	/* phylib reinitializes the PHY before leaving PHY_CABLETEST
+	 * on an abort. Reset the ECD engine before config_init restores APD.
+	 */
+	if (phydev->state != PHY_CABLETEST)
+		return 0;
+
+	wol_ctl = bcm_phy_read_exp(phydev, BCM54XX_WOL_MAIN_CTL);
+	if (wol_ctl < 0)
+		return wol_ctl;
+
+	/* Preserve the programmed wake filters and interrupt routing. */
+	if (wol_ctl & BCM54XX_WOL_EN) {
+		for (i = 0; i < ARRAY_SIZE(wol_regs); i++) {
+			ret = bcm_phy_read_exp(phydev, wol_regs[i]);
+			if (ret < 0)
+				return ret;
+
+			wol_values[i] = ret;
+		}
+	}
+
+	ret = genphy_soft_reset(phydev);
+	if (ret < 0) {
+		phydev_err(phydev, "Failed to reset PHY after cable test: %d\n",
+			   ret);
+		return ret;
+	}
+
+	if (!(wol_ctl & BCM54XX_WOL_EN))
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(wol_regs); i++) {
+		ret = bcm_phy_write_exp(phydev, wol_regs[i], wol_values[i]);
+		if (ret < 0)
+			return ret;
+	}
+
+	return bcm_phy_write_exp(phydev, BCM54XX_WOL_MAIN_CTL,
+				 wol_ctl & ~BCM54XX_WOL_RST);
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
 	/* Put auto power-down back the way config_init() left it */
 	bcm54xx_adjust_rxrefclk(phydev);
 
@@ -1542,6 +1615,7 @@ static struct phy_driver broadcom_drivers[] = {
 	.get_strings	= bcm_phy_get_strings,
 	.get_stats	= bcm54xx_get_stats,
 	.probe		= bcm54xx_phy_probe,
+	.soft_reset	= bcm54210e_soft_reset,
 	.config_init	= bcm54xx_config_init,
 	.config_intr	= bcm_phy_config_intr,
 	.handle_interrupt = bcm_phy_handle_interrupt,
-- 
2.56.1

