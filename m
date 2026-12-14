Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292680;
	b=ijEVfwH3Twncq4dOK3dVyWJWiz4QN4BxpfveXPspGZygXIU7WNYbh7k9DDm6i1wFvssm
	 HbXdYPlXKT3wAePFqHS7XuMaY/dW0+/K+Tiuut/m2+odfo3Xunw8f2vcA/ORn301vNtyz
	 IWykT0dnnjlVMdcgeZR8oF6E7yZqm0jVJTMbyFyP/v/TrMDb+kg6EmbaGLU39vEA4I/hd
	 3dzynAywwVF5WPr8HZHrkfDiXBHXdbo0l9q2F6jX49VPMTDR8R/LFpDPT4JWuoyk+P3OU
	 Pj2HpGuwp+/Kkhr3HQkiQeW968Ck9cUE0zUGxiLhsrfP/7ltsjfd9sOrh91EesuJuTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292680;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SLwqSuYYOnaoWM6lRWcrulFEmv4awJWvSvwGsBMf1kw=;
	b=ua6d6ilq2gPvVqkXYghryr2v1mJpyyF2eHWcr00oZ37VkAYu2jIc0z4sFQEiIpqOJs6K
	 ZyiCR/orC+6VVd60cxZd8vRaQcUtriIFqDkybvIL7SDcj8b9drYR1MfZYgEy2K/PgFb8p
	 9IvgBAhepmzdTCAGXEitZ9spYCAYiqJeJiMIkS0/xYZmC6gT/pTbT3TzNbu5Z99Pd7DbQ
	 DQGMTh3fj2QQCUoeB19Lgy5oLRqyZNXozbRBTAyIJnnnle1nHIa20zmep2FKCIHxfxp/P
	 fA6zAwMe5HxhmFiBU7g12O5n8/g3ivEL655sM9y5wgd8niduWCALSObWA6GwY+vwJww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S58yvEEh;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD790606A685
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD790606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S58yvEEh
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386ab9ab619so158759eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292679; x=1797897479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLwqSuYYOnaoWM6lRWcrulFEmv4awJWvSvwGsBMf1kw=;
        b=n9i/w63oAvriTweP6TX4YAxFFK1zzfLHKSI4bvL/Ep7Aj+Wj1+1AfSNqzc5KpQ6lsZ
         Yw42SDdbzwhx+YIbqdfk6o40m6ir/epg21+r3XtYt30hWvRVSCC5vRzdWKEDDjY7hod3
         U36r8d0ss8i7hSPrsFSO0l78cnxrA7PBg5Qp0ZfCZkKR5PhZcYsj5cGsBYB9e/ohRyBy
         E+OzMU4F3yRWoqRY/UAeYxiGrgkUzeAF5Uy2wyce9/CfPDLT7f2M99PAPWjf+JEHgYud
         rH23XE2Aa0Des0y/K4DagP9vpSMdDSQqNvnWiUiE1ClK2D0lFL4vhXpfavcPnXx6JjrD
         gibA==
X-Gm-Message-State: APuU4Z8OyJ/G1+au+JcIQf8KnNgI8X2XhI2gIrS3Bx90dhLrlW/5LJmm
	XiD142KfcS1wYYcnyy0a5bnDcWcOszcfhazkWQY6wPNP9wwb4rk2aD9SzYTsgwJGMLiypFpuFoo
	ke4Zfykd1v2TmI03SzCdi6cTsPCCVVn2JxbSQ7wZX/TO0fhdzlwDE4LCbwohn63R4dBY3f77q6o
	QFh2xLhUC0JIbUd/nAtxQ+oV49ic495mZekaUv1GUAVk99sABdRNHmb/bAGdVi306Sf/OFPBCDK
	0ucXSw9/QSXn+Kr
X-Gm-Gg: AZFdTZdkDfw5J4Du45YRvzmxVt8jJL4b56imBvWwtNAs6Pp9p56bY9bVpdd0yMe+KRJ
	3wSUUj22gKknHRwa86TV6F6ZbYXQDNdYQeQUhZd2L+drg6wUfRZZqxsB+SSAJ7VXKEb7Fysktft
	qHkvMgQ34xmA/o867V3/9kWNKtCSVmp7bEodl2c56aLaPA2VCb7MO7xyN/Z+e0kT33xqSqEha5A
	GNTfYL6qpIEBA7oRrQNe9wlRjVK0qX4FDbkbQnzTFywVmLROJHKiw42PoIoM0Up5elVXcAgzer1
	MfAdYV+lkWRfIhTvpQ/lVfwBl367GQ/xJjGAui/wrwQQqfSIGFpmu1Suq/em7qT0x/1PC9zRm3m
	/p1HZrQ3iCjuGjL/qDej1EoaGXynmHIe+rdZNov6pCJP1BVz5HZebnEAOzklBfIMuXxBc+FEVyX
	uXsT+7DIqcrfOOLikVB2j2nKhSmMQgxuyUilD8YeTK
X-Received: by 2002:a05:693c:3944:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a40aa12dcmr358327eec.10.1797292678688;
        Mon, 14 Dec 2026 15:57:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a41970a02sm16760eec.19.2026.12.14.15.57.58
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:57:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so185361eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797292677; x=1797897477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLwqSuYYOnaoWM6lRWcrulFEmv4awJWvSvwGsBMf1kw=;
        b=S58yvEEhNE5SKE4xQXdjCKb1npt9jd/YK8bRItkiMTe6e5ix8Vv7wlT/6zBUeaFE59
         3/7DfdViw+bdyk55vPPdxYjjG4R0H+sZJfz9g0i4Fe4DuYPrPCQueGxsSpBgSQjdgzk+
         8KQO66yDSNBc7zqp2nBlDBrWynh1G7mMMHf8w=
X-Received: by 2002:a05:7301:9c92:b0:36a:15ee:c20e with SMTP id 5a478bee46e88-38a40b606c9mr388580eec.33.1797292676741;
        Mon, 14 Dec 2026 15:57:56 -0800 (PST)
X-Received: by 2002:a05:7301:9c92:b0:36a:15ee:c20e with SMTP id 5a478bee46e88-38a40b606c9mr388537eec.33.1797292675891;
        Mon, 14 Dec 2026 15:57:55 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm365332eec.12.2026.12.14.15.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:57:55 -0800 (PST)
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
Subject: [PATCH net-next v4 7/7] net: phy: broadcom: Recover BCM54210E from aborted cable tests
Date: Mon, 14 Dec 2026 15:56:42 -0800
Message-ID: <20261214235642.3644989-8-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
References: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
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
index 5a5db425e43e..e20b2944c0d4 100644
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
@@ -895,6 +906,59 @@ void bcm_ptp_stop(struct bcm_ptp_private *priv)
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

