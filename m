Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818262;
	b=fNpCDI3qfb2zHeMvBmS10x59fCC4PBAUYrGsMBNAww8S7lBkbHFLP5f6d7uYrHjuNs3Q
	 4LaC99AoAc8pFbku8BhHk4pFobQ7CPo21Xtjbo5zCKT4HTmi0qjMCZPqGQrrdyoysbBqR
	 rtyoOEXAKDE1ZZp2Gq/xd9lctQApL20TYJkuAc1K/G0ysvQ1n8fOndjvSj233+V/Qcpul
	 dy60d7d8R4UCGa3zFgho9B62mCQwuDo088+xCw6GXwOqeSN/phGOs8LtFYH+pvVg1nwxK
	 cYQSRgL6T+Np+01dtQYi2hrfO4lFoEdPGpwvKxkIE5fLT7y8A7kp4XhqE/qwGtTC8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ek5d1CxJ4eGItB8zh9ePxjXZ+FJFc/6kvCz1S9rKtmU=;
	b=A7Sdy5bNHyQVUh4QwI+uOcOFcuAq/I+gl0G8oZGXLvuV7dJW+WlMls2LUm5GNtkQQznH
	 ebcCffIOE+p+CsBbQkUD3OfNrs5n4aysnw8Kq/5//A5ajShB/+usMDiBC1Wnes2N/lGh9
	 EwrCHMhKk8U2DRJkLeIUV+7/9hxuG3DBCylQChz87+btEZW+NDzEHURP1gMnPJBCw+6/D
	 aeXl3ssYzdvjif0its6kZxJbUr1uAgGBULJBr/lBefswN8D+Y9U2Ea6Mveb8aNFwt/GFg
	 SrEzbBL9+z7hPW3YsgGfX2Y9Oy6veUa/Pd6XEKw4Kq3R9lbcotZhCl2Q+7BbICjovzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=an+wzCWP;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44DD606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=an+wzCWP
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so3099195ad.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796818261; x=1797423061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ek5d1CxJ4eGItB8zh9ePxjXZ+FJFc/6kvCz1S9rKtmU=;
        b=an+wzCWPDcLHOxR7yecmmqvE0bFQWQPuAwYVY+MWwnP2Z6QUUV/me7Eyt47KGdACQd
         YmX9fgO9koRdgiCsQVajFszjGuChmhqvjYl1XTLRY0/nIHvel14QX04XHvtOx2d+6FY2
         2/+oTQLz6IUOwI2CGFO9kFOFBsULVs4darzwLxdDYcDvIUBckh9pB6htMyCQuwBh6T1C
         Mt1eFxFI8UJhtbUY+Nr1UvmnZmUMLnvoNWSt9irUmv9kErUZz//4srbJu/pEs4KOVOnw
         gYU1A7v8ukTdcmEs13KcpUrlTZBtwuSMv6sEwrRR1vkvjGWn+xrSbBKyFzT3NsSr12KK
         6uig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818261; x=1797423061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ek5d1CxJ4eGItB8zh9ePxjXZ+FJFc/6kvCz1S9rKtmU=;
        b=jEjpGC3S4fgEKf+w0D9Ib17z7HBZF8xkmSijWKObDfWefvjnv3t5j/6b55/zVzCM9v
         8/TNCaa13h3FQbJH2kKYstp540r0eV2bwtWvOnUSVDwLCRkJhfjUyAQ+3xTRsE05LEXy
         TTyG+b+LVCBJEbFgxGFXlQg1qA2ACgQVYeFpeXPhD03upD5jTNRb3JrKkr5CI/L+G6jz
         c7KjAomjNrz9e8H93tiIWhfrbptQm0OPQkb6a9qTSTcwXp5gUu6+Am7w9OPZ8hecjHl2
         KoD721sU/sxLuRRA3DH8eRfM/J2pZQeZuCp+D+YOBPONaNktnx+lFBwBlQtRqRNeXcaq
         i2fA==
X-Forwarded-Encrypted: i=1; AL+hErGNrE4sZHeND/fBdFlnOY5auEFaIVxwRUgoU4KAqzPRGt4i5D6QC5dppOztoud0RS9ciL2dins=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKVOp+WiRvcWKfx/XEZD0L5SOgiOAsDuPjAjxRKOp7CHkE54yS
	TMcmA9C5CitaQHyycM+RgsTtYLJ+DDnGpexntuwf7LvLJQLAgk+QnFAk5hS7YK4n3aXZJHZC25W
	Sf+hQZ+hQR/YvrQ==
X-Gm-Gg: AZFdTZdpuokPMMBIfVpWU+c3vk/E25/iVW7N01ip+k7drHKwyiccJFln4/BceQ0vpVl
	dstAVav/5F8mN0dBTAwv+AgD0W74yKvw7HB7HcbE8DHDMZTvb3ewWQ6H7rm7FbTxvYEdblrWmDj
	XPw3g7t8HtkuUlvD+5IC9kZ4QNQu2MjoHDdhx4n24W+9gbyj6vSwP//PUtTK5H1Xdc2VN57sAPk
	tuWsAvu2HInMVVfk0ZQpU+wkDxhCqJH5e611FYKp9KUJMcRvh1wYx6l2eDTIJyGCxg3BcVeaTGM
	AKNeZ7+w+6X1yC/940RA817B26p/CKmm1L5jXawuCECK+u1yaDi6v1pDZYWLupi4mRiN6+VYYhT
	rtiIIq6pmyEn8KfK5Cah1pnOHsAo0tLT2Bshm7qGOncUOIKnDSAEMC+LB2Zapy1G/gflzS5wAiw
	NAwo9j0AZwR2A1iNaXO5TByI7Kxzzv4foPJkPMO6iG+KxVPaaEtReWNEjx80KlMdRfE7YIG41ge
	ScF/K8Za9IB8txypMuJWIJuP5d7zrep89abYzd3IViarGQvRxYumcffPtKVgDE/NvgmiOy/5vHM
	5J3YEvZmZKJkoRF/g4f7o3iZ11P6Unf4tf47aVHYi2Tc3e8fnTXg86CkGqX8+KPY9hCxjMKsQTN
	9zZXCasEuR0ryjsWKd/A=
X-Received: by 2002:a17:902:e891:b0:2e5:c563:c0dc with SMTP id d9443c01a7336-2f42c54d72dmr27745935ad.42.1796818260903;
        Wed, 09 Dec 2026 04:11:00 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm15436875ad.28.2026.12.09.04.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:10:59 -0800 (PST)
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
Subject: [PATCH net-next] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Wed,  9 Dec 2026 19:10:54 +0700
Message-ID: <20261209121054.695949-1-jjc@jclark.com>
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
supported cross-timestamp").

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

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
[jjc: commit message: described how to reproduce the problem on hardware; a few small changes for clarity]
Tested-by: James Clark <jjc@jclark.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
This is patch 1/3 of Zxyan Zhu's v10 series
(https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.com/),
sent on its own with his agreement. The code is unchanged from v10. I
added to the commit message a description of how to reproduce the
problem on hardware, and made a few small changes for clarity.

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

 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 52 +++++++++++++++----
 1 file changed, 41 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 76922cbc4526..ccdaa117ff8d 100644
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
@@ -337,8 +339,21 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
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
+		acr_value = readl(ptpaddr + PTP_ACR);
+		acr_value &= ~PTP_ACR_MASK;
+		writel(acr_value, ptpaddr + PTP_ACR);
+		mutex_unlock(&priv->aux_ts_lock);
+		netdev_err(priv->dev, "%s: Failed to clear snapshot FIFO\n",
+			   __func__);
+		return ret;
+	}
 
 	/* Trigger Internal snapshot signal. Create a rising edge by just toggle
 	 * the GPO0 to low and back to high.
@@ -349,10 +364,17 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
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
+		acr_value = readl(ptpaddr + PTP_ACR);
+		acr_value &= ~PTP_ACR_MASK;
+		writel(acr_value, ptpaddr + PTP_ACR);
+		mutex_unlock(&priv->aux_ts_lock);
 		netdev_err(priv->dev, "%s: Wait for time sync operation timeout\n",
 			   __func__);
 		return ret;
@@ -364,8 +386,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 		.use_nsecs = false,
 	};
 
-	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK,
-				 readl(ioaddr + XGMAC_TIMESTAMP_STATUS));
+	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v);
 
 	/* Repeat until the timestamps are from the FIFO last segment */
 	for (i = 0; i < num_snapshot; i++) {
@@ -375,9 +396,18 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 		read_unlock_irqrestore(&priv->ptp_lock, flags);
 	}
 
+	/* Disarm the internal snapshot trigger, so the PTP_ACR mask does
+	 * not stay armed behind the software state.
+	 */
+	acr_value = readl(ptpaddr + PTP_ACR);
+	acr_value &= ~PTP_ACR_MASK;
+	writel(acr_value, ptpaddr + PTP_ACR);
+
 	get_smtgtime(priv->mii, SMTG_MDIO_ADDR, &smtg_time);
 	system->cycles = smtg_time;
 
+	mutex_unlock(&priv->aux_ts_lock);
+
 	return 0;
 }
 

base-commit: 05827910a89999b962ed9ac21026b881b3f11c24
-- 
2.56.1

