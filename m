Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992588;
	b=U5Uw6WGznnQ93+5c222tcBOZUEuri/F6snpc/bfGh0Uq2UeDATEo9c5Cf5RyLreRE6ex
	 3+MBBFEZV+RQsAkEHY6h7bS07WWIijEW2KzHoiL2oCGg+w7WOvs+xEUEdcCcUIryjJvA5
	 9ff2RU5y1AXayz9BDoeqqUdjxc62tYr2XkvY1594P7HUyYvYdPHUrVxiLf/fnAl+9Aj3t
	 Opt6VMiBUGVMYyjiwdMT2BPU/XsDUlL/ptVbI8oX110gRS1GHiR5w4BLoUb0MYHBP0fkI
	 lP8vA+imiNCqGW3cqbwDfcriyPI56+ET1UF/ggFFKl+3XRSs1HV9zggAoYqwX+a7rrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W75XDZz/3vfyXOLzCP3QWL9jf8wH/lHXHTWTOfHHrcQ=;
	b=aPR4apMnaA6qD02n1qHV1bRoAZcvoxZYYM+RRVhw/BqrLU4ihv1AzCZWnTgMbkCPlow+
	 kdei3v40xMWWhYT6CU7ZUZVnH2crV9JM6iZYv0P9vqG6JNcHawsEqTXeaeCy5ShvF6/Tb
	 hhUXgWhG1bh+XB5rUzYeXt+UP5TtlNsvqIKy8OafeVRUr07/cUYgjBGoCAQZLGux8ZJBj
	 1LvoITKnXcBNm6w2DYdLMpEJWXQeQscoGaFUJBqYTI2gR2jkQuwEaULddUJyhJeJLG0oi
	 vU2BDJYV/K4/BAO1ZL28oPzWIIFx7SAQUwlr5+CbENnL/MP3EzfmMkjwah1S25/HV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cuh4ZJD0;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08ED606B039
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08ED606B039
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cuh4ZJD0
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so190630a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796992587; x=1797597387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W75XDZz/3vfyXOLzCP3QWL9jf8wH/lHXHTWTOfHHrcQ=;
        b=cuh4ZJD0bCKDL9iJVjwUSvssudE4FgtRT54z0a20ke4T8Q02I+DbKE2UeEPONwkd7I
         BS1Ce2yjqHFOjDRHwjbOq3rCJVIapkMWnAS0LMx3l101HFtpBQdxcGPexDcDbaYDSiYQ
         ZwAQIWnKtDCXQsC+caBXbEGdusOwmjAHtkYeVR6BUmkgN0jPCOygT2dV0Z2Ebv8nRpXI
         ZutOhomjBmjQwbahAx2+annGxDXOyw55VPNVZw2Xbud68eLZM4qWSLiZfVNIe7s6FVVW
         rbIr+x8EwV2PzF9LpV6uDm2aY03vHBHnHhhHKbOVaHJFeizvBeU7YXGk6b+oz+e6LrOl
         uhdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992587; x=1797597387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W75XDZz/3vfyXOLzCP3QWL9jf8wH/lHXHTWTOfHHrcQ=;
        b=MI37nx/IwzBYmH13bPCGENv2QT/awssgDHBvuA0QSGUsiZfKt0jyuh8vECqqYmEdg5
         yAl53n2sF1HDxaWbHkCn2aBK9dO43X0XaqPN3SYVA2o7+xhWavLvdtSMf7F3L13z8TUt
         8dh/EaufAglvZlFYFNm0AebQFZG86EkLGSzs//ZmMRLuTrsbOHqIVPvA1HhsUwH/54LP
         pgji/Pcx9rMi2+j6ch+SJ4JdEO5O02wrxhX6XUzVKbnijihbYG9Fi6i9g949a7CfLmRD
         2Uzj4lfkV8ktPICPIXR1dUj3cKAPeNEF7LtfNK0zyN5JfW05KIA0uP2YM1B/Wkfg7Mra
         u+Gw==
X-Forwarded-Encrypted: i=1; AL+hErF5GphVHDqmCjPbZQ/qajQXV5pT1piLDNacm1RK4+ybc9AHNm5auVv8topzprrpqJvJDOConKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5U6yT3uUh/jdr7wWrWEFpFMWqr1cdNVCUC8zHt9Te0pav7NtN
	8neVJkipcOhtBCMdGFWrHYTTTOjG46wY7lFoZV14lwaPQkvz8BieBvbvacwfPdHzSw==
X-Gm-Gg: AZFdTZcLbxcTWDZcWOQ4+x5AQv53Xrph4uqiOQqu8cQr/C3MY4WEft1gbOG86inX6nh
	VUSSjmWJxDKGk0cnkxgD2uLxhiV53/ADc6BUjQgtVNsgkvxbdByyGTb3VFjqHxPfekD3aTrkdsm
	HtKJolCcCLnlLyWW3MnXH9M2GwWa0opVPmaiJ5+l60+F+uv4McdUgfRViVEYy4vfKJxBzRBnZua
	Xqe2ZYy90xN9M5g5r/itFIbSDclrQq3IevVEoypSjToZBm9Z//TJMp61i1tx98JEW/UaLyJvqhH
	tElLDknUCIy4wOz6buHjrrrfTNrPaALdQTf3SrKT2RGR47LMQAt0aUx1XmB129IfChbTyMJSFeM
	00otK8VqmX83TOyAqGL2s9o359U8xFoqOAslqktesZ81fp1xx6Yp174I1/yxoF0aLdR9JIQ8h/v
	Pmxf36uaEvZvDQtzPdR8EZOkebuEsxSy04L9i144SprQocfO6is7zIUMSFqvArDwBC5Z2ZF6adc
	6Ttnr9cPQ9OFKcvoeBON3W5H3m2+E5Yw/puw81HesRyPRjnv2U1iu+6nWJ6LpxnFLmkPx75z8tJ
	tttIo3utgnM1bfFmmAgXiW+/1TnXlINgs+GwNWV9X+3H/8N1koWwQAuhvbJy+3A2rL8/Gvss2fJ
	Wg59fVokAj9DmV80KZtk4
X-Received: by 2002:a17:90b:2f46:b0:3b8:a43c:915a with SMTP id 98e67ed59e1d1-3b8ba6d6860mr2150050a91.23.1796992586930;
        Fri, 11 Dec 2026 04:36:26 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72732sm1498771a12.15.2026.12.11.04.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:26 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Fri, 11 Dec 2026 19:36:21 +0700
Message-ID: <20261211123621.939253-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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

On Agilex 5, PTP_SYS_OFFSET_PRECISE can time out if an external
timestamp channel is enabled or disabled while it runs, or while the MAC
is sending many packets with hardware timestamps. It can also report
success with a device time that is not from its own snapshot, if a
channel is enabled or disabled while it runs. This has been the case
since commit fd8c4f645496 ("net: stmmac: socfpga: Add hardware
supported cross-timestamp"). Found in a local Sashiko review of the
XGMAC external timestamp series.

The Agilex5 smtg_crosststamp() handler polls XGMAC_INT_STATUS for TSIS
to learn that the auxiliary snapshot is latched.  TSIS is a transient
status bit, cleared by any read of XGMAC_TIMESTAMP_STATUS, so the poll
is racy in two ways: a stale TSIS from an unrelated event satisfies it
before the snapshot is latched, leaving *device unwritten while the call
reports success, and a concurrent reader of XGMAC_TIMESTAMP_STATUS can
clear it and make the poll time out.

The FIFO level is also reported by the ATSNS count in
XGMAC_TIMESTAMP_STATUS, which reading the register does not disturb.
Poll ATSNS instead of TSIS, after waiting for the PTP_ACR_ATSFC FIFO
clear, so a stale ATSNS cannot satisfy the poll before the new snapshot
is latched.

Hold aux_ts_lock across the whole sequence, including the check that
refuses the request with -EBUSY while a channel is enabled, so the
PTP_ACR mask programming cannot disarm it and a concurrent request
cannot disarm the internal trigger before GPO0 is toggled, or flush the
FIFO between the poll and the drain loop.  The lock is held across the
SMTG register reads as well, so a concurrent PTP_SYS_OFFSET_PRECISE
cannot retrigger GPO0 while they run.  The internal snapshot trigger
is disarmed on the way out, including the error paths, so it does not
stay armed in PTP_ACR after the cross-timestamp.

On a Terasic DE25-Nano, PTP_SYS_OFFSET_PRECISE was called in a loop
while an external timestamp channel was enabled and disabled in a loop.
With this patch, no call timed out or returned a wrong device time:
39380 calls succeeded, and the 30522 made while the channel was enabled
failed with -EBUSY, as intended. Without the patch, 2181 calls timed
out, and 12454 of the 12456 calls that succeeded returned a device time
that was not from their snapshot.

Fixes: fd8c4f645496 ("net: stmmac: socfpga: Add hardware supported cross-timestamp")
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
[jjc: refactor to avoid code duplication; in commit message describe how to reproduce the problem on hardware and make small changes for clarity]
Tested-by: James Clark <jjc@jclark.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
Changes in v2:
- Refactor to avoid duplicated code (Maxime Chevallier)
- Add the Fixes tag (Sashiko)
- Say in the commit message how the problem was found
- v1: https://lore.kernel.org/netdev/20261209121054.695949-1-jjc@jclark.com/

This is patch 1/3 of Zxyan Zhu's v10 series
(https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.com/),
sent on its own with his agreement. Apart from the v2 change above, the
code is unchanged from v10. I added to the commit message a description
of how to reproduce the problem on hardware, and made a few small
changes for clarity.

Patch 2/3 of that series is left for Zxyan Zhu to send separately,
since it fixes a bug in the generic auxiliary snapshot handler, which
is not specific to XGMAC.

Patch 3/3 of that series is replaced by "net: stmmac: xgmac: deliver
external timestamp events"
(https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/),
which fixes bugs that prevent external timestamps being delivered on
XGMAC and was sent to net-next. Since enabling and disabling an external
timestamp channel only becomes a likely scenario once timestamps are
delivered, this patch is also sent to net-next.

I used an LLM coding assistant to help prepare this patch.

 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 55 ++++++++++++++-----
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 76922cbc4526..0380981e9e4d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -304,13 +304,15 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	int i, ret;
 	u32 v;
 
+	mutex_lock(&priv->aux_ts_lock);
 	/* Both internal crosstimestamping and external triggered event
-	 * timestamping cannot be run concurrently.
+	 * timestamping cannot be run concurrently: the PTP_ACR mask
+	 * programming below would disarm an external channel.
 	 */
-	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
+	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) {
+		mutex_unlock(&priv->aux_ts_lock);
 		return -EBUSY;
-
-	mutex_lock(&priv->aux_ts_lock);
+	}
 	/* Enable Internal snapshot trigger */
 	acr_value = readl(ptpaddr + PTP_ACR);
 	acr_value &= ~PTP_ACR_MASK;
@@ -337,8 +339,17 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	acr_value = readl(ptpaddr + PTP_ACR);
 	acr_value |= PTP_ACR_ATSFC;
 	writel(acr_value, ptpaddr + PTP_ACR);
-	/* Release the mutex */
-	mutex_unlock(&priv->aux_ts_lock);
+
+	/* Wait for the FIFO clear, so the poll only sees snapshots from
+	 * this trigger.
+	 */
+	ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
+				 !(acr_value & PTP_ACR_ATSFC), 10, 10000);
+	if (ret) {
+		netdev_err(priv->dev, "%s: Failed to clear snapshot FIFO\n",
+			   __func__);
+		goto disarm;
+	}
 
 	/* Trigger Internal snapshot signal. Create a rising edge by just toggle
 	 * the GPO0 to low and back to high.
@@ -349,13 +360,16 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	gpio_value |= XGMAC_GPIO_GPO0;
 	writel(gpio_value, ioaddr + XGMAC_GPIO_STATUS);
 
-	/* Poll for time sync operation done */
-	ret = readl_poll_timeout(priv->ioaddr + XGMAC_INT_STATUS, v,
-				 (v & XGMAC_INT_TSIS), 100, 10000);
+	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
+	 * the FIFO level and is not cleared by reading the register.
+	 */
+	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
+				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
+				 100, 10000);
 	if (ret) {
 		netdev_err(priv->dev, "%s: Wait for time sync operation timeout\n",
 			   __func__);
-		return ret;
+		goto disarm;
 	}
 
 	*system = (struct system_counterval_t) {
@@ -364,8 +378,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 		.use_nsecs = false,
 	};
 
-	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK,
-				 readl(ioaddr + XGMAC_TIMESTAMP_STATUS));
+	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v);
 
 	/* Repeat until the timestamps are from the FIFO last segment */
 	for (i = 0; i < num_snapshot; i++) {
@@ -375,10 +388,22 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 		read_unlock_irqrestore(&priv->ptp_lock, flags);
 	}
 
-	get_smtgtime(priv->mii, SMTG_MDIO_ADDR, &smtg_time);
-	system->cycles = smtg_time;
+disarm:
+	/* Disarm the internal snapshot trigger, so the PTP_ACR mask does
+	 * not stay armed behind the software state.
+	 */
+	acr_value = readl(ptpaddr + PTP_ACR);
+	acr_value &= ~PTP_ACR_MASK;
+	writel(acr_value, ptpaddr + PTP_ACR);
 
-	return 0;
+	if (!ret) {
+		get_smtgtime(priv->mii, SMTG_MDIO_ADDR, &smtg_time);
+		system->cycles = smtg_time;
+	}
+
+	mutex_unlock(&priv->aux_ts_lock);
+
+	return ret;
 }
 
 static int socfpga_gen5_set_phy_mode(struct socfpga_dwmac *dwmac,

base-commit: 05827910a89999b962ed9ac21026b881b3f11c24
-- 
2.56.1

