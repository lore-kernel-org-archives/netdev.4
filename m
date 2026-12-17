Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506107;
	b=UUfzFOVlznL8TGLEHFQnvQDhvlFhgrc7I6d9LgNgBlnJqFPuu+XddzOlD355ohY5AL6P
	 ZlzIQLPFX6gsCQvaC4QS4aMzmrKLY40xL23ly8okIFw4xue3P5qDy2vKsvT3Ga58TQyO4
	 zv4QzpcZej5DnqdBY1YqhEBuwWSFcUr1lI/3YdhGRIs3uN1Yh7VUsY68OPwlxRV+H5rC9
	 0nB15NQXY5iR0XWh/7HGKVMVRofIjBiiMXPt4vw4oZ4d0thz902Hl6F4dnfjUQ3P6v7U0
	 VobndjTejvm78+vlM0D4FsfDfANulO0ythq37DGF8AeYtMu0T16Mf5v+R2/ovr5HtuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+UrKpNcMR8+A9XXfnJ+Al+zmiHFfd8Po9coQPWsvB0=;
	b=mXL4QybjsgevkxXsrkuxWUYYlJXrngX9RkbX41SCs9D6WqNxXDCfI9SgQO7440k2xayU
	 UD492o5FOPQi6TUzTuodf30qzeNhhfAJYip5tQ0+bAhFcqut1CmOR2fJb6w3VIujxQu9P
	 K2bnbNi8jC98U/8gCstcwVFA9AAc/fDaajBsGm88iM7DKPq7T7G5WH9+4mlPf6pVwZ/Ij
	 r4mY+kGTZ6cN62jvFTQzBEoMbLdXc2cpuq9KUrO/Z1o4yREpaw3iHFFAq6bd0wkhTz0YK
	 fHQuR+xxUIBLnCgHtCI90h8Mm5NoQaqRn+6MZVHAYUKkslHpB/1YLyukajX0lxRN4xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OEwKWCRR;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2A2606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OEwKWCRR
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso4606805ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797506106; x=1798110906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+UrKpNcMR8+A9XXfnJ+Al+zmiHFfd8Po9coQPWsvB0=;
        b=OEwKWCRR9XQnzu89ErOZBAzT4BC54eroswg/QJmMSsIgchE6dO1dlNheujDh8xa7wo
         6Iob6TV0c1QPE9B+px+HrNyPiHOeDfEDb1v03gSVx3VPK9xBhPpyrsyOV2IHc5A5xnRn
         MWSiMLB87fIU2+KBGaybxdU12lN518EVNhxLFxSsur4pVyRH34yt7USbhfLMiq/2D51C
         WZh4u584qMAI3jJc4gt2ruCZOy6n2QwDiPlVuceLME+EJWhWGkyAjF/rXe6mCC4dOz7j
         gV8tQrq4mhSR4t09fU07HXe55epqy9Wg3Yo8NN2zwRZ+IJ+U405tv2LnySsro+duwW3Z
         +4WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506106; x=1798110906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+UrKpNcMR8+A9XXfnJ+Al+zmiHFfd8Po9coQPWsvB0=;
        b=vLJa0cMIviC1XwBO1v4VOfC5b9AaBMTkBxzuM7F/h9J1QYVPO1z27p1e443H1MTtDD
         IFYVuWCQV4CNIltRJuTvjtxqB/g+mi0NoADFQwWrAeO9hwfIFwDUA7dUShjO5/RpD4tp
         i2YdGhLX1+QyJDcgC5MA8mR7AryPHlKpuGbcun1DGgvS+kbHwm3c9VnO5/peZa9FZgNh
         QcosXC4lE2ibO97Pk8WOSem7iSkAru3o+g5DeiIXqAWasyyS5KQLb6v/xFmQRAVXuhp1
         aIcoDyzP5kOybO7jghu2vWI8BM2sb/H4BtWBmbS0d+OeUVRy5h72hqV8Llb/+aO07G7V
         Nlnw==
X-Forwarded-Encrypted: i=1; AL+hErFbQlgwDLnx7nvMK3svjKoK496NuStQZF3bQvcz+1G3iaQYGFBnce3Pmkd084CsP13thDqB4/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2RcvVx0yY7yRWjRYX7Wl48MTiELvfuLk243N1c21igYCKpAwp
	VeUa3FWzM4lzGOyZF6V5g4s0O0S9Rw0mbRqanbM2pgkFjgW1K+uLn6cownxxIrpstw==
X-Gm-Gg: AZFdTZekJcHZc2J8hkylKZoIiKX+fjUf+mYpiWbcgfRcFq8HIfLbpJMxQwSFbhZctxz
	O/XpOK+k2cEWo/VbRnzOSl6kLjD5N2nkCY8Dz3kta0okjJ1V0gTzTRN1swzvkMwMQClUqNcMwpz
	Uo6UiURcU/7TDDgCyl+4LgT7peC9ZPpTSR9M0lxFIj+d8K8KAWMf8s6E6Gy/gw7n/ljwx/prVQA
	wxWlNbOWGz1YptNRDdGt2B7LkLjqC3xJBgMAi+Yo3Q7bKBhCtuBOYkCti3s3EiG9AbSleBaA/lL
	DiG/70+UZ7C8Alof5lUCDbWEEiYKX26msm6HRbS1P/Cab3UQmynBVhL+BG9UFy9MhE/JzY48zx/
	wovcvf/f2Z7EtQjwoZ+nuhMhtwA206FoTYWfZIUnOHWQyJS0m61Fjej/o/+vv7bKgsXHjcBCvzO
	ZV5bb874PzMMMngJO18lFN3x5T/kOnCqv0QaMG78ieoVhgpi6MCCJsT0rld6bZYBNe04WHD6pKB
	Cr8cNF7WCwWqoisSo7TCvNQC0cgHynlC0XwbjKXnbK90wBAceX443gsdmLP/ag96YejsT9D+kc6
	Rtuz41L+rmdiHICbve7QWivgqMx08gIbz9R9aIS/A3s/peeX5CNaLtX62ElUU9D4jZ1WpAjvTaU
	EJnLvftZx+wFr/rLmEPA9lDPgyCFD81aKp2ER7lQKYjwrKYVBWEPgpUUP1kw1Xg==
X-Received: by 2002:a17:902:da8c:b0:2e5:1069:fc11 with SMTP id d9443c01a7336-2f53b35737emr21014625ad.1.1797506105928;
        Thu, 17 Dec 2026 03:15:05 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm13898865ad.54.2026.12.17.03.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:15:05 -0800 (PST)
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
Subject: [PATCH net-next v2 1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
Date: Thu, 17 Dec 2026 18:14:53 +0700
Message-ID: <4bde13cf59e3b53c828cc86871b6f78cc0f8d1be.1797505982.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797505982.git.jjc@jclark.com>
References: <cover.1797505982.git.jjc@jclark.com>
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
when the timestamp interrupt is enabled. This was found while testing
external timestamps (PTP_EXTTS_REQUEST) on a Terasic DE25-Nano
(Agilex 5), and independently by Zxyan Zhu on another DWXGMAC2 board.

XGMAC uses the GMAC4 timestamp interrupt handler, which reads the
timestamp status register at the GMAC4 address, 0xb20. On XGMAC that
register is at 0xd20.

Give XGMAC its own timestamp operations, as dwmac1000 has, with an
interrupt handler that reads the XGMAC register.

Tested with the rest of this series on the DE25-Nano: a GNSS PPS on the
auxiliary snapshot input gives one event per second, with and without
ptp4l transmitting.

Fixes: f4da56529da6 ("net: stmmac: Add support for external trigger timestamping")
Cc: <stable+noautosel@kernel.org> # XGMAC external timestamps never worked; fix too large for stable
Tested-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
[jjc: TSIE not enabled by default; handle only when TSIS is set and TSIE
 is enabled; status read moved to a helper]
Co-developed-by: James Clark <jjc@jclark.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
XGMAC had no external timestamp channels, so could not hit this bug,
until commit 669a55560e4b ("net: stmmac: Check more MAC HW features
for XGMAC Core 3.20").

Changes in v2:
- Added Fixes, Cc stable+noautosel and Zxyan Zhu's Tested-by.
- The message says how the bug was found and how the fix was tested.
- Reworded the comment in the interrupt handler: the dwmac-socfpga
  cross-timestamp now polls ATSNS (commit ae7f8a02ab65) instead of
  TSIS.
- Local variables in reverse xmas tree order.
- Rebased onto net-next.
- Link to v1: https://lore.kernel.org/netdev/344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com/
---
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 58 +++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  1 +
 .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c | 12 ++++
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |  2 +
 5 files changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d458bb177bba..d24878edb3c3 100644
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
@@ -1163,6 +1164,63 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
 	return ret;
 }
 
+static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
+{
+	struct mac_device_info *hw = priv->hw;
+	u32 status, num_snapshot, acr, i;
+	void __iomem *ioaddr = hw->pcsr;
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
+	/* Read the status only while the timestamp interrupt is enabled. TSIS
+	 * is also set while it is disabled, for example by a TX timestamp,
+	 * which the TX path then reads.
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

