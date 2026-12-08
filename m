Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744183;
	b=JcOvXOwBYk9Mf00VQcco1l1K89cLVeryOCndyp1//UhVLYBAK/SESCrkc6H3KuLBXpzF
	 zQe4cM7k+aI7PgUujjZaBLsWmC1ADrK6s/QKdrqiLJmWn6rfAGhYenxWJTI0MOY939Ycg
	 UuvTui1IvbO/QSdIyz6pnBrXkof5TnNCF361I9w1wnOMqR1WRihI9jvGn5bM4RqZRUoAp
	 XCO8rhGU6zjMipLEkInhEROz8iUHfMc4aHrv9aF8h6Wz13SC9ZS0M4ex6Z3Rep/Es04WS
	 eDyGTDs1oyDOV/NAV/r3/+BFGeAkVIdRGm0iDtGUvyvX7BVSes5SBFJWjDeSmzxgyJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Un/hpryocP8yIKma9AK5vXFZmpUlPOhhzgf6kCqmP+A=;
	b=fcdTS+vyU4Sr7ZIum04mFQHWc5podKSmDXvh2TL8eG5wQ9sCPntPp1GigEUMzY+6YAfK
	 X9PylXiHMidImZqXyQ87kQMloEO+03B+qNS+tkyI4zW+dbxtqMzMsbDCrlMYYJhiY+Cdv
	 sWBUqIbcwdGvgTOQ4mqm5CkvD8w/CbS+jETYXMkwVO3yg2d69YE7tMNJX1StsAPzoz5Uh
	 Vd9GY69W5DggyBjHbDsNEvqOY1Za2W/8hbnCwOeJFKIVgorJECrI+QCiMjhwZVRvZV/hR
	 lItpkmrsiRRVcXi/DIFDAwQc0vmrwGMF/Dj+1xUP7qYoRMj2QBN9EEn+NaD4q+yyQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="beBYrsq/";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78371606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78371606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=beBYrsq/
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso547429b3a.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796744183; x=1797348983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Un/hpryocP8yIKma9AK5vXFZmpUlPOhhzgf6kCqmP+A=;
        b=beBYrsq/UwiONtCTBuXJxHTinoJJ65F6oXRjGcEczY9ZS3QTMobl9SzuKnWbgaH3oc
         gmI7WNTp3aCpNtfIWkLsMkVnURJ+FFaT5yAdGvqK7MwJB94fbmZh9g2AKlCdUkqimxAz
         5Id4g0otHdkglJMkR2vGx54z1cICR9+iEwuXJ4873wPlZ3IXWOQh1GSs7kbmlIDZWLAK
         IE9SSz0CwIOj2CCzJSLdJFKwwnIiTSMq/QmpG5iz9a6WXYLkKNbE+uLnXevhkjfW6ZlE
         6O6ypTBFDq3i7ANMar48sj00IWh+Bk7d0QHD2sEKJaU8YmfBrk+3EF1VGqz66s2prPOC
         lLbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744183; x=1797348983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Un/hpryocP8yIKma9AK5vXFZmpUlPOhhzgf6kCqmP+A=;
        b=jrIomW/Dw7OsH2VidnnnOQkbgzLkwdEu4ZncpY9a5QCy884f0kQ0KjSKR21fCrLsdM
         4u9Xpl9bquKrjcRyr+4kLxpYn2K6allhJxmDzrRBZanIZlwUZQtAkq/DRnTCXAvMP1dO
         wn3v/rrREvTFDlOWnCz8gt6Juc64VVVfSmwxfADIBAMMvn8KKKQ5zF/EaN9Exg/JuPb8
         SZB9aH8zVgiZICpUjXvd6bCbyXKxeOMSRWHlT8WhMj7NRfuj9JsnO17APE247sNS46L6
         TfmkomOu563Po7T5I+0BedWFpeDmsiYA+28KchIvimsJo1UCs6UMXwgHBlpryxZ7QISS
         fi3w==
X-Forwarded-Encrypted: i=1; AL+hErGy7PunK4ci6KOkjmomZGshMRSRaPjmoSLYbgZvmLgJWK6Mj0H2AxNo9TboRmoHtBcZm1LsN+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pdrgcqaNfaY13Vf5Cxs56Yhx7xGRyaL5VOCB/tibF2663Tvel
	zsNJCs/xDk3/1j5c2HD0DjeDxtzR1Tuf7lmyFLKovJXO5Qa93Au8icscTbVKAavfXQ==
X-Gm-Gg: AZFdTZevGbQ+uphf8NgPMwTPf5JdtyxYl39mMgOjt8c9szywFd5JX8LXikerccoIKKa
	CTjPxyVA3l0SBK8xmA6ayvgZ4eVe3XVJyEAir6GZXBdQT9irR4IXx3BGUgRW8c1TBnonS/coZd/
	Xnb187vkWxyxFZ0M/1YHmHrauZFAa+QApPO1R59nNlwKNi3/73C7P4tPZblfQIYOJ2ONy/5BUtA
	Pf+viMlhNIwEAvCA2fTMjWPCzdapboAShVelgUa91OtB2SDy4OtUCQ1apIT3ZeKZkgo2ZxgT3CR
	Oq6OreN02TkLXCHUCpq20dqq+oETk81UP/MjDXsSWPy5HAn4pV6tsS96VU6+S+jtqczpO55KeAG
	WXQSjfds01PTJolRbyd/4dhTtWpBMhnkkreASp/R6rJwWJ44uSWePJo6OhkK6Abw+LPG1s0CtsB
	b33lkUXDCo5bSyELJaOTr4S6oUzFTBSXclgBpK1Jq4L/pK1gewC3QfN5F0qwc3cSqrc6sPROgDR
	DuPjFX9bz/RRS7qI5hjHz1QW5fMfUHtvDPIH/8OwnfwnPHOQQwxCyBFh5IlYnrzv2J8vWg6ym6/
	YvX2h3mC4YiZC2s1LeWSoVglaHI4ZL9zkLTVdtDkJi9m7rYBPZw9lxHsJ8KtB/c08ekMNTftoaO
	exDZZul/Zenm31X/Fcoo=
X-Received: by 2002:a05:6a00:e0c:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8de2def14e8mr12543911b3a.35.1796744182805;
        Tue, 08 Dec 2026 07:36:22 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm5393874b3a.56.2026.12.08.07.36.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:36:22 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
Date: Tue,  8 Dec 2026 22:36:10 +0700
Message-ID: <344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796744156.git.jjc@jclark.com>
References: <cover.1796744156.git.jjc@jclark.com>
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

From: Zxyan Zhu <zxyan0222@gmail.com>

On an XGMAC core, external timestamp events can never be reported, even
when the timestamp interrupt is enabled.

XGMAC uses the GMAC4 timestamp interrupt handler, which reads the
timestamp status register at the GMAC4 address, 0xb20. On XGMAC that
register is at 0xd20.

Give XGMAC its own timestamp operations, as dwmac1000 has, with an
interrupt handler that reads the XGMAC register.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
[jjc: TSIE not enabled by default; handle only when TSIS is set and TSIE
 is enabled; status read moved to a helper shared with the TX path]
Co-developed-by: James Clark <jjc@jclark.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 58 +++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  1 +
 .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c | 12 ++++
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |  2 +
 5 files changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf..08aead998941 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -8,6 +8,7 @@
 #include <linux/bitrev.h>
 #include <linux/crc32.h>
 #include <linux/iopoll.h>
+#include <linux/ptp_clock_kernel.h>
 #include "stmmac.h"
 #include "stmmac_fpe.h"
 #include "stmmac_ptp.h"
@@ -1158,6 +1159,63 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
 	return ret;
 }
 
+static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
+{
+	struct mac_device_info *hw = priv->hw;
+	void __iomem *ioaddr = hw->pcsr;
+	u32 status, num_snapshot, acr, i;
+	struct ptp_clock_event event;
+	unsigned long flags;
+	u64 ts;
+
+	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
+
+	/* Without an external timestamp channel, the snapshots in the FIFO
+	 * belong to a cross-timestamp.
+	 */
+	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) ||
+	    !priv->ptp_clock)
+		return;
+
+	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, status);
+	if (!num_snapshot)
+		return;
+
+	acr = readl(priv->ptpaddr + PTP_ACR);
+	/* stmmac_enable() sets the flag before it writes the channel to
+	 * PTP_ACR, so it is possible that no channel is selected.
+	 */
+	if (!FIELD_GET(PTP_ACR_MASK, acr))
+		return;
+
+	event.type = PTP_CLOCK_EXTTS;
+	event.index = ilog2(FIELD_GET(PTP_ACR_MASK, acr));
+
+	for (i = 0; i < num_snapshot; i++) {
+		read_lock_irqsave(&priv->ptp_lock, flags);
+		stmmac_get_ptptime(priv, priv->ptpaddr, &ts);
+		read_unlock_irqrestore(&priv->ptp_lock, flags);
+
+		event.timestamp = ts;
+		ptp_clock_event(priv->ptp_clock, &event);
+	}
+}
+
+void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
+{
+	void __iomem *ioaddr = priv->hw->pcsr;
+
+	if (!(readl(ioaddr + XGMAC_INT_STATUS) & XGMAC_INT_TSIS))
+		return;
+
+	/* Read the status only while the timestamp interrupt is enabled. The
+	 * read clears the interrupt status, which the dwmac-socfpga
+	 * cross-timestamp polls.
+	 */
+	if (readl(ioaddr + XGMAC_INT_EN) & XGMAC_TSIE)
+		dwxgmac2_timestamp_status(priv);
+}
+
 static int dwxgmac2_get_mac_tx_timestamp(struct mac_device_info *hw, u64 *ts)
 {
 	void __iomem *ioaddr = hw->pcsr;
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..5f62f9645bea 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -258,7 +258,7 @@ static const struct stmmac_hwif_entry {
 		.dma = &dwxgmac210_dma_ops,
 		.mac = &dwxgmac210_ops,
 		.vlan = &dwxgmac210_vlan_ops,
-		.hwtimestamp = &stmmac_ptp,
+		.hwtimestamp = &dwxgmac2_ptp,
 		.ptp = &stmmac_ptp_clock_ops,
 		.mode = NULL,
 		.tc = &dwmac510_tc_ops,
@@ -280,7 +280,7 @@ static const struct stmmac_hwif_entry {
 		.dma = &dwxgmac210_dma_ops,
 		.mac = &dwxlgmac2_ops,
 		.vlan = &dwxlgmac2_vlan_ops,
-		.hwtimestamp = &stmmac_ptp,
+		.hwtimestamp = &dwxgmac2_ptp,
 		.ptp = &stmmac_ptp_clock_ops,
 		.mode = NULL,
 		.tc = &dwmac510_tc_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6895ae21f918..febf03bae18a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -678,6 +678,7 @@ extern const struct stmmac_desc_ops ndesc_ops;
 
 extern const struct stmmac_hwtimestamp stmmac_ptp;
 extern const struct stmmac_hwtimestamp dwmac1000_ptp;
+extern const struct stmmac_hwtimestamp dwxgmac2_ptp;
 
 extern const struct stmmac_mode_ops ring_mode_ops;
 extern const struct stmmac_mode_ops chain_mode_ops;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c
index 870c740b4a50..ea9ee27d363a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c
@@ -270,6 +270,18 @@ const struct stmmac_hwtimestamp stmmac_ptp = {
 	.hwtstamp_correct_latency = hwtstamp_correct_latency,
 };
 
+const struct stmmac_hwtimestamp dwxgmac2_ptp = {
+	.config_hw_tstamping = config_hw_tstamping,
+	.init_systime = init_systime,
+	.config_sub_second_increment = config_sub_second_increment,
+	.config_addend = config_addend,
+	.adjust_systime = adjust_systime,
+	.get_systime = get_systime,
+	.get_ptptime = get_ptptime,
+	.timestamp_interrupt = dwxgmac2_timestamp_interrupt,
+	.hwtstamp_correct_latency = hwtstamp_correct_latency,
+};
+
 const struct stmmac_hwtimestamp dwmac1000_ptp = {
 	.config_hw_tstamping = config_hw_tstamping,
 	.init_systime = init_systime,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h
index 3fe0e3a80e80..f33b142f1682 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h
@@ -104,6 +104,8 @@ int dwmac1000_ptp_enable(struct ptp_clock_info *ptp,
 void dwmac1000_get_ptptime(void __iomem *ptpaddr, u64 *ptp_time);
 void dwmac1000_timestamp_interrupt(struct stmmac_priv *priv);
 
+void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv);
+
 extern const struct ptp_clock_info stmmac_ptp_clock_ops;
 extern const struct ptp_clock_info dwmac1000_ptp_clock_ops;
 
-- 
2.56.1

