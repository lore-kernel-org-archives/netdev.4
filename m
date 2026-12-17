Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528962;
	b=2yJry3b6Q3vzXo5X07ef3enRSrLvymqQdD/8XohXYU6b6/HRiPqmSqkSKYq1fiFFufv9
	 +2iKQIXStumK/vewENUxK/gunbLt4OI9m3LZpaaucL1O+tQEb6eu3Lugl9yoDxS/usYkB
	 1PGIKSIuJ/qx+WqwieAT5PAtNm4DmUvSM6llpj6LAQEIHs39h2SkuUcUYKGImxqLMk3WF
	 YTdVOOcSXgFgqHk/DA9DgaWeItdYE02okuWetT4sboUtHZa3/JZ+9bPGX3z6nx0Ch+85t
	 zbUq4u0osdoszMClHtGPZUxlUUeZHPThpESnAyHtn7nihV9v5Gw+X2IdywLUB5LY1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528962;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7xjkTVYrCCscQaz3iW2s+Ksi9Rf8rZ7kAUaR8pXAGZg=;
	b=xvC0nQ8O3433eOdH/NewnkhiZEIscOY2BOVUO99SWyN+Rconcn/NaEzIk4OnN0YD0Ouj
	 xIcSpuN96/Au4exBifUOehMczT66EyVjh6Mvb1na0IYe1m44JiqwIkY4Kx6i1VvWlPWsT
	 y0LpSRyUi3FxAAijGi9YQc/WPfmjpVioZmg2+8zYNPQpLDRUXPq4TRF2IqhFyOWG/rTVC
	 UKa1AOMl7Qvsc/ELpLkuKl5LsXqoAgNvPpZkxF+a4I611ethgzf9Db/MD8CTyGff5u8qd
	 64PESmro34UBU9wC0MRfcSWj5Jx9iU7MV0TkJFUiJ8Zj2xaHsDBH3PdIB0RsppSEeuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SJ5AoFhW;
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62139606A333
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62139606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SJ5AoFhW
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-6804a308d57so940463d50.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:36:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528961; x=1798133761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7xjkTVYrCCscQaz3iW2s+Ksi9Rf8rZ7kAUaR8pXAGZg=;
        b=nEvaGzCZbVA1DJIYlue5kuDs8YrEXdh8xEIjRiu0S4HzfM5CsB8DUyhrztqHfQAq4u
         0pYm+e0Iml19ZznAx2bFSh4KdgGP4/+X8mwCprXzbNkKX8f67zfKNpsqO6baMeIPTmaB
         ehaZQUNIyc0jBYj8aHIwBuvu0De0HCtK2PPDwDs+t5+4ixut4K4DymohjsDBMGv5bLGG
         5Z41tLGo0ovxIinjYi0FQV9pymhlcz1dQyEHoJdnjdMpaUGgZw3Xc+wuwHCW4XP9n6lr
         S86C/8vky9jApHCFlUQlzhjKj9uj+RND5vPpyWnomMxzK0AUnmsT2UPA90qurIROV2N0
         E/MA==
X-Gm-Message-State: AB4q+uHIdF6dtIbnYruUK3Xn0AE/BvOy+0nhcVRYhiXqTR6noSYiIbUs
	YCoYER/6Ny+PfoT0nm2gzLtw3z1KOKD+DAhQZAGNKgv1yDm6HklWv1bHG4e2fNpALTI3SJNddtN
	dtHknntbTVhD3aiXxPKYhSI79Z4qu/At+/UYgaLACsnqrQOe7IlgGQCwuX/h5VkxFYVrdf1/FVn
	HanLaZXLREGZ0bBXprO4szk5qEgfcDZWGTDnTXRYKyUPUWNYlcNjSLswfy8KHtWe6TVy/9FH3VQ
	YySuc0ZAYM9phXj
X-Gm-Gg: AZFdTZcHPfMZ8ga3H6qVfS3dSQohcV/1upKMISXa/cwyz+/3V1STre2kujtsNOS1sdk
	qogWUUppFCKaZHrrVjwB3CPXfKgHlMFj0kf9F1USP7LPSPvtgO9SQQx7I4vYuLRPNBB/6aNpknp
	WAtEbojM760qZr5XOK+u7R5cFKUJTf5SjcrS9uy0ruBsXZAdPHkqbwdkoSlDKEsCYO5Ez5YBjXS
	WingoqJtj4ZS65DXFT+xjw4IYbdsX0eBJYwlLnbG49dkdUCdbZQ/HrBLrgrkahTUweWY2ZuoY2l
	CPJOpVt9rwyN8qZq32mpL1Mq4ubYq8P/RRHqz/KAMaJstPcyHHZBuM7p71zrZUw/HGZx/XwFsYl
	I+ZOyj6dctgR9aWDP4GkjOAFnjcVaRqeRhzUdYjjtxSyzEAA8e8JpFpsCCKiTubWUVenyQBtusk
	ryNWOg39QHaZHjSkoLiyJkY9RsPIZwogAzdTuCoFpBhEk/cmensxU=
X-Received: by 2002:a05:690e:4395:b0:680:6897:456b with SMTP id 956f58d0204a3-680bd4a5aecmr749491d50.22.1797528961171;
        Thu, 17 Dec 2026 09:36:01 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680953a950dsm250328d50.38.2026.12.17.09.36.00
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:36:01 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso1569341eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797528960; x=1798133760; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xjkTVYrCCscQaz3iW2s+Ksi9Rf8rZ7kAUaR8pXAGZg=;
        b=SJ5AoFhWWTZrHUj83Y5CCeoDxEUZNynT1pVihZ4DzOzPEz0tjT0KSfVvjaGswg6BBN
         nNngPH5oZb1NS9t/n+kxjTMXe1/wP006eP5sCX3VAF1PYskiQDLmBn7pdAlfmhewh+R6
         poJSfhHlVM74GNgDnY4TwlUJIIGT4JqZyvNko=
X-Received: by 2002:a05:7300:cb82:b0:387:4867:8052 with SMTP id 5a478bee46e88-38a71e572b9mr3293929eec.0.1797528959660;
        Thu, 17 Dec 2026 09:35:59 -0800 (PST)
X-Received: by 2002:a05:7300:cb82:b0:387:4867:8052 with SMTP id 5a478bee46e88-38a71e572b9mr3293846eec.0.1797528958677;
        Thu, 17 Dec 2026 09:35:58 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm23691810eec.24.2026.12.17.09.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:57 -0800 (PST)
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
	Michael Walle <michael@walle.cc>,
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net-next v5 7/7] net: phy: broadcom: Recover BCM54210E from aborted cable tests
Date: Thu, 17 Dec 2026 09:35:25 -0800
Message-ID: <20261217173525.2300801-8-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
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

The datasheet states that a soft reset clears all registers in the
chip. Flush the clear-on-read statistics counters beforehand, and
preserve the LED routing, including the LED selector shadow registers
that bcm_phy_led_brightness_set() programs, as well as the enabled wake
filters and interrupt mask across the reset without changing the host
IRQ wake state. When a PTP clock is registered, stop the EXTTS/PEROUT
pins like suspend does, and save the PHC time and frequency to restore
them after the reset so that an aborted cable test does not silently
reset the clock. The time is advanced by the elapsed monotonic time, a
servo will correct the remaining error. The frequency is restored even if
the time could not be saved, in which case a warning is logged. The PTP
timestamping configuration is re-applied by config_init(). The normal
initialization sequence reapplies the driver's defaults.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Co-developed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/bcm-phy-lib.h |  15 ++++
 drivers/net/phy/bcm-phy-ptp.c | 102 ++++++++++++++++++++-----
 drivers/net/phy/broadcom.c    | 135 +++++++++++++++++++++++++++++++++-
 3 files changed, 230 insertions(+), 22 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-lib.h b/drivers/net/phy/bcm-phy-lib.h
index 829eac6e2901..2e403e926503 100644
--- a/drivers/net/phy/bcm-phy-lib.h
+++ b/drivers/net/phy/bcm-phy-lib.h
@@ -101,6 +101,9 @@ struct bcm_ptp_private *bcm_ptp_probe(struct phy_device *phydev);
 void bcm_ptp_config_init(struct phy_device *phydev);
 void bcm_ptp_stop(struct bcm_ptp_private *priv);
 void bcm_ptp_restore_hwtstamp(struct bcm_ptp_private *priv);
+void bcm_ptp_save_clock(struct bcm_ptp_private *priv);
+void bcm_ptp_restore_clock(struct bcm_ptp_private *priv);
+void bcm_ptp_discard_clock(struct bcm_ptp_private *priv);
 #else
 static inline struct bcm_ptp_private *bcm_ptp_probe(struct phy_device *phydev)
 {
@@ -118,6 +121,18 @@ static inline void bcm_ptp_stop(struct bcm_ptp_private *priv)
 static inline void bcm_ptp_restore_hwtstamp(struct bcm_ptp_private *priv)
 {
 }
+
+static inline void bcm_ptp_save_clock(struct bcm_ptp_private *priv)
+{
+}
+
+static inline void bcm_ptp_restore_clock(struct bcm_ptp_private *priv)
+{
+}
+
+static inline void bcm_ptp_discard_clock(struct bcm_ptp_private *priv)
+{
+}
 #endif
 
 int bcm_phy_set_wol(struct phy_device *phydev, struct ethtool_wolinfo *wol);
diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
index cee52519a877..526bc7eff68b 100644
--- a/drivers/net/phy/bcm-phy-ptp.c
+++ b/drivers/net/phy/bcm-phy-ptp.c
@@ -139,6 +139,11 @@ struct bcm_ptp_private {
 	u16 nse_ctrl;
 	bool pin_active;
 	struct delayed_work pin_work;
+	u32 freq;			/* last NCO frequency, 0 if never set */
+	bool saved_pending;		/* bcm_ptp_save_clock() was called */
+	bool saved_valid;		/* saved_ts and saved_raw are valid */
+	struct timespec64 saved_ts;	/* PHC time saved by bcm_ptp_save_clock() */
+	ktime_t saved_raw;
 };
 
 struct bcm_ptp_skb_cb {
@@ -333,6 +338,30 @@ static int bcm_ptp_adjtime(struct ptp_clock_info *info, s64 delta_ns)
 	return err;
 }
 
+static void bcm_ptp_set_freq_locked(struct bcm_ptp_private *priv, u32 freq)
+{
+	u16 ctrl;
+
+	ctrl = bcm_ptp_framesync_disable(priv->phydev, priv->nse_ctrl);
+
+	bcm_phy_write_exp(priv->phydev, NCO_FREQ_LSB, freq);
+	bcm_phy_write_exp(priv->phydev, NCO_FREQ_MSB, freq >> 16);
+
+	bcm_phy_write_exp(priv->phydev, NCO_TIME_2_CTRL, FREQ_MDIO_SEL);
+
+	/* load on next framesync */
+	bcm_phy_write_exp(priv->phydev, SHADOW_LOAD, FREQ_LOAD);
+
+	bcm_ptp_framesync(priv->phydev, ctrl);
+
+	/* clear load */
+	bcm_phy_write_exp(priv->phydev, SHADOW_LOAD, 0);
+
+	bcm_ptp_framesync_restore(priv->phydev, priv->nse_ctrl);
+
+	priv->freq = freq;
+}
+
 /* A 125Mhz clock should adjust 8ns per pulse.
  * The frequency adjustment base is 0x8000 0000, or 8*2^28.
  *
@@ -346,7 +375,6 @@ static int bcm_ptp_adjfine(struct ptp_clock_info *info, long scaled_ppm)
 	struct bcm_ptp_private *priv = ptp2priv(info);
 	int neg_adj = 0;
 	u32 diff, freq;
-	u16 ctrl;
 	u64 adj;
 
 	if (scaled_ppm < 0) {
@@ -359,24 +387,7 @@ static int bcm_ptp_adjfine(struct ptp_clock_info *info, long scaled_ppm)
 	freq = (8 << 28) + (neg_adj ? -diff : diff);
 
 	mutex_lock(&priv->mutex);
-
-	ctrl = bcm_ptp_framesync_disable(priv->phydev, priv->nse_ctrl);
-
-	bcm_phy_write_exp(priv->phydev, NCO_FREQ_LSB, freq);
-	bcm_phy_write_exp(priv->phydev, NCO_FREQ_MSB, freq >> 16);
-
-	bcm_phy_write_exp(priv->phydev, NCO_TIME_2_CTRL, FREQ_MDIO_SEL);
-
-	/* load on next framesync */
-	bcm_phy_write_exp(priv->phydev, SHADOW_LOAD, FREQ_LOAD);
-
-	bcm_ptp_framesync(priv->phydev, ctrl);
-
-	/* clear load */
-	bcm_phy_write_exp(priv->phydev, SHADOW_LOAD, 0);
-
-	bcm_ptp_framesync_restore(priv->phydev, priv->nse_ctrl);
-
+	bcm_ptp_set_freq_locked(priv, freq);
 	mutex_unlock(&priv->mutex);
 
 	return 0;
@@ -908,6 +919,59 @@ void bcm_ptp_stop(struct bcm_ptp_private *priv)
 }
 EXPORT_SYMBOL_GPL(bcm_ptp_stop);
 
+/* A PHY reset clears the NCO, remember the PHC time and frequency so that
+ * bcm_ptp_restore_clock() can put them back. The time is advanced by the
+ * time that elapsed in between, which is good enough for a servo to pick up.
+ */
+void bcm_ptp_save_clock(struct bcm_ptp_private *priv)
+{
+	mutex_lock(&priv->mutex);
+	priv->saved_pending = true;
+	priv->saved_valid = !bcm_ptp_framesync_ts(priv->phydev, NULL,
+						  &priv->saved_ts,
+						  priv->nse_ctrl);
+	priv->saved_raw = ktime_get_raw();
+	mutex_unlock(&priv->mutex);
+
+	if (!priv->saved_valid)
+		phydev_warn(priv->phydev,
+			    "Failed to save PHC time, it will restart from 0\n");
+}
+EXPORT_SYMBOL_GPL(bcm_ptp_save_clock);
+
+/* Must be called after bcm_ptp_config_init() */
+void bcm_ptp_restore_clock(struct bcm_ptp_private *priv)
+{
+	struct timespec64 ts;
+
+	mutex_lock(&priv->mutex);
+	if (priv->saved_pending) {
+		if (priv->freq)
+			bcm_ptp_set_freq_locked(priv, priv->freq);
+
+		if (priv->saved_valid) {
+			ts = ns_to_timespec64(timespec64_to_ns(&priv->saved_ts) +
+					ktime_to_ns(ktime_sub(ktime_get_raw(),
+							      priv->saved_raw)));
+			bcm_ptp_settime_locked(priv, &ts);
+		}
+	}
+	priv->saved_pending = false;
+	priv->saved_valid = false;
+	mutex_unlock(&priv->mutex);
+}
+EXPORT_SYMBOL_GPL(bcm_ptp_restore_clock);
+
+/* Drop the state saved by bcm_ptp_save_clock() without restoring it */
+void bcm_ptp_discard_clock(struct bcm_ptp_private *priv)
+{
+	mutex_lock(&priv->mutex);
+	priv->saved_pending = false;
+	priv->saved_valid = false;
+	mutex_unlock(&priv->mutex);
+}
+EXPORT_SYMBOL_GPL(bcm_ptp_discard_clock);
+
 /* Re-apply the timestamping configuration after the PHY was reset, the
  * cached state in @priv is otherwise out of sync with the hardware.
  */
diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 022041fe4f92..0d53ab5da8b0 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -30,6 +30,9 @@ MODULE_DESCRIPTION("Broadcom PHY driver");
 MODULE_AUTHOR("Maciej W. Rozycki");
 MODULE_LICENSE("GPL");
 
+/* An ECD run takes less than a second */
+#define BCM54XX_CABLE_TEST_TIMEOUT_MS	5000
+
 struct bcm54xx_phy_priv {
 	u64	*stats;
 	struct bcm_ptp_private *ptp;
@@ -37,6 +40,7 @@ struct bcm54xx_phy_priv {
 	bool	wake_irq_enabled;
 	bool	brr_mode;
 	bool	mode_1000bx_en;
+	unsigned long cable_test_timeout;
 };
 
 /* Link modes for BCM58411 PHY */
@@ -377,6 +381,7 @@ static void bcm54xx_ptp_config_init(struct phy_device *phydev)
 
 	if (priv->ptp) {
 		bcm_ptp_config_init(phydev);
+		bcm_ptp_restore_clock(priv->ptp);
 		bcm_ptp_restore_hwtstamp(priv->ptp);
 	}
 }
@@ -466,7 +471,93 @@ static int bcm54811_config_init(struct phy_device *phydev)
 	return bcm5481x_set_brrmode(phydev, priv->brr_mode);
 }
 
-static int bcm54xx_config_init(struct phy_device *phydev)
+/* Reset the PHY to stop an ECD run that did not complete, the engine cannot be
+ * stopped otherwise. This is best effort: the caller goes on to re-initialize
+ * the PHY regardless, so failures are only logged and never skip config_init().
+ *
+ * Called from the cable test abort path with phydev->lock held. A raw
+ * BMCR_RESET write through phy_mii_ioctl() while a cable test is running can
+ * get here without it, phylib does not serialize that.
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
+	int wol_ctl, led_ctl, leds1, leds2, ret;
+	u16 wol_values[ARRAY_SIZE(wol_regs)];
+	bool restore_wol = false;
+	unsigned int i;
+
+	/* The reset takes the network sync engine back to its defaults, stop the
+	 * EXTTS/PEROUT pins and the aux worker so that the cached PTP state
+	 * matches the hardware afterwards, like bcm54xx_suspend() does.
+	 */
+	bcm54xx_ptp_stop(phydev);
+	if (priv->ptp)
+		bcm_ptp_save_clock(priv->ptp);
+
+	/* The statistics are clear-on-read, do not lose what was counted
+	 * since the last read.
+	 */
+	bcm_phy_update_stats_shadow(phydev, priv->stats);
+
+	/* The reset clears all registers in the chip, preserve the programmed
+	 * wake filters and interrupt routing. The LED routing is preserved
+	 * regardless of Wake-on-LAN being enabled.
+	 */
+	led_ctl = bcm_phy_read_exp(phydev, BCM54XX_TOP_MISC_LED_CTL);
+	leds1 = bcm_phy_read_shadow(phydev, BCM54XX_SHD_LEDS1);
+	leds2 = bcm_phy_read_shadow(phydev, BCM54XX_SHD_LEDS2);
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
+	/* The LED source selectors may have been set through the LED class
+	 * with bcm_phy_led_brightness_set().
+	 */
+	if (leds1 >= 0)
+		bcm_phy_write_shadow(phydev, BCM54XX_SHD_LEDS1, leds1);
+	if (leds2 >= 0)
+		bcm_phy_write_shadow(phydev, BCM54XX_SHD_LEDS2, leds2);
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
+static int __bcm54xx_config_init(struct phy_device *phydev)
 {
 	int reg, err, val;
 
@@ -568,6 +659,30 @@ static int bcm54xx_config_init(struct phy_device *phydev)
 	return 0;
 }
 
+static int bcm54xx_config_init(struct phy_device *phydev)
+{
+	struct bcm54xx_phy_priv *priv = phydev->priv;
+	int ret;
+
+	/* phylib reinitializes the PHY before leaving PHY_CABLETEST on an
+	 * abort. Reset the ECD engine before the defaults, including auto
+	 * power-down, are applied below.
+	 */
+	if (phy_id_compare_model(phydev->drv->phy_id, PHY_ID_BCM54210E) &&
+	    phydev->state == PHY_CABLETEST)
+		bcm54210e_cable_test_reset(phydev);
+
+	ret = __bcm54xx_config_init(phydev);
+
+	/* Do not act on the PHC state saved by the reset if the PTP
+	 * initialization was not reached.
+	 */
+	if (priv->ptp)
+		bcm_ptp_discard_clock(priv->ptp);
+
+	return ret;
+}
+
 static int bcm54xx_iddq_set(struct phy_device *phydev, bool enable)
 {
 	int ret = 0;
@@ -1481,6 +1596,7 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
 
 static int bcm54xx_cable_test_start(struct phy_device *phydev)
 {
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	int val, ret;
 
 	/* The ECD run never finishes on a line without energy while auto
@@ -1505,20 +1621,33 @@ static int bcm54xx_cable_test_start(struct phy_device *phydev)
 		genphy_config_aneg(phydev);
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

