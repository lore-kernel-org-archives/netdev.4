Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506116;
	b=a8n5CYtiwt9bAM3MDMtat4yG/TVS7BnmSldDRBT6UftOzAiM93yX3e7LXf2WDsuMww1F
	 SZNJV+MH0MnjkQNz9wfpn5xyyoBa1PBlCb6c6TXqK4yxKH4NWZQuz9rT4jQ5bFIBxlQPo
	 y9Yes9eP2Lle2j3DGDvhgwVj53XNObQXZFMDUrgWufAa4w5lqE74NAMwwEtYTFEbhAzSm
	 AIHHWuWF5NT/pK7K5TRmklN693AAbHyZhYdlFZGzjWNCvyf8OOkZOJcHErYdmCcKpAXGP
	 Nv33v1orVaIu0VA1i8dk0W9CbC9oJxq7ZHsuVcfGfXD6RXSOEevSjS/3eGxwWchkHyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QCdv8U8W1i1yxg6zlKWPnWrWMvJ0DI6gGQOmNpWnMW8=;
	b=tlSeniMa8EfZ5dZKT/E/A/spn9PkWcX+MW15gtcncytjLy2EFRZugnT6NHkzAfm0JzGW
	 jN6rBemigFkTTCYba5ZLTKao5ltRl1+KE97vaOdcKzaXi1EfM8ztwS5DXAMYLz5NFCjQD
	 +VOzhv0QnsSDuR4HG/KPUZ+XdVdqvfyLJVnLkzSzH92ZiEf4iLcK/yoK8ktt/DvT9Yqrc
	 7jmdctamcug+qggbFs3J61sWitsTMJbmQkD79dccDg6e1uXnGeHblr0jWX4lW9freaZ+E
	 JP/H9qkS4Barj0Tv0dtkE24VnrAArWE3ceuTbPzz8/ttWPK7IOs4yU5XyTKhwEyU+Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RammUVcM;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE26606A32C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE26606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RammUVcM
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso4607925ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797506115; x=1798110915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCdv8U8W1i1yxg6zlKWPnWrWMvJ0DI6gGQOmNpWnMW8=;
        b=RammUVcMRQakAT8faHSopKLa1XekmyJG9QdJf6AFGbQP98PmoDxGGFH+cf8gSyqKMk
         fbjOUb0vO6X5V3I7HrsXKY/WY8+uW26VeRY0R0ZK3Aew5PdnJ5qq2eh3C4s4svw/rEnI
         WuOWv38CEcXqTaeWH33wuRHpcBqk6bYjMprCKooVBcKxiNkYjUjNW3Z34sCfouNH4krq
         i0YT6RyUXLT01V5nKyg48u7dfC/tlZIw8N2xhJVWd41/6ECIDAEcfvYkzrs36e1Hu8DD
         ptumzIv+Hvxf26pu4NeZMB2QX+z8fVsgaEWPb1yI4Ty2tt8ddWjEph/cMevkvlS0lMAV
         GiZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506115; x=1798110915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCdv8U8W1i1yxg6zlKWPnWrWMvJ0DI6gGQOmNpWnMW8=;
        b=xxCGtdfJ3EiAT9xStdr8gVaKH2nk1hMJUormx2hHDBCPDOI334gr92IMT7x/Mq4GX5
         A+t3KeIv1Y3L8RHGP5oK8MBq4ArlkRMtGyrGi03y9fb7Z+qB72yN2VGkbcVp8U53mnfs
         Hx8JbFzqE1Idtg8ZIXcRLfqYFqyglsGesCEyGco8ycEB5sSCvORbzwgqk8H97Vd1TmV1
         DE48zXs6GWmIhUlirX5B0/8aTvfmlVk8RmTBsLjIJ3MagS2QF09csIu3Yi1JdVkNjWna
         MEfcWkAGeBSlZRkyC8jj3rgbSEM2jzztH2b5Mlp4GJKH5QXCv7ubkzx7MtL57Z6VefaR
         QH1g==
X-Forwarded-Encrypted: i=1; AL+hErENGxEqbhb2X1jen0ui866TyYxFf7g1Q4lU/ra7peRDByNkX+8InCDA7Ct6ayrI6BOKqhkIgqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCEsi+sFTPqUI9VNRBAwJjeM4/sYS19U2m7VxyyoD0LzbYw96m
	vwwAYmToV+lRv9iY/RhqbuZ5uvytcIkL5DbbcjU9V8mgvIByXbQCW5UrOYWN7MPrxg==
X-Gm-Gg: AZFdTZdHSRUqIsWVjC+r0Yblg7U+cX117Gk3+/ARzz4huVDXGP27I2beLzO8nJwH1jT
	mkxOR5u9616NKIvMSLJ6M6CNa5MXrQaSb/N2vAmt2hK+xjkEy/6/TCFbL/Awmt1Xh4+3fq63d6y
	W43E+UKs5QtgwrIyELiBBYQDLGfWSOxMyC7C25cStsHW3R97cBnZIShVfW+7W+tiFJDAL1dlzR8
	+HZD6imuaFghJroJh4lJ38jEM1i10EcohnpAcgzBu6e+kVxWHvZZeuQziFhFMVguTWxkJsiQH2i
	RirS4oIVeLCI4317H3v47ELM6cxd0N6Hjct3TDzrefiTxy9XmZMEuJJV8V9fFODS1h+LgPGRL66
	VFQZ3XptX/wV+cTU9JMJ0rACrmkiGOBMID8ttUeNCTXtwtOVdUrV8n7kvYAIQUWFOkkpWiS/zju
	2pnsMd4wYc04/eiwKxbKsC7Y4IULZS0/6iqu+wlVvq5jxEcrkb+O3hcV6fTheTXDd50gI5YVmy4
	kccjfK3oHotAOi5vGR3lcOzzSpZV1qcrliyoFV8DgB4Qy2vV06lTPIbsCafeRQCr/1SlaT3AIvx
	iQfGXU4MybGnnYP2jeRmDRdTM47MU9xb0+k0VoPxTKIdFuRSBiTRfLerSHg6e2u+h++l799+giV
	tQEFfen1e6YMUdBQ3Lp7PLpaGiluVDiYoiyQtj4M7
X-Received: by 2002:a17:903:1b06:b0:2f1:83a2:7276 with SMTP id d9443c01a7336-2f53b48fe2fmr19911185ad.34.1797506115139;
        Thu, 17 Dec 2026 03:15:15 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm13898865ad.54.2026.12.17.03.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:15:14 -0800 (PST)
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
Subject: [PATCH net-next v2 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Thu, 17 Dec 2026 18:14:55 +0700
Message-ID: <4a155a3ff6cbffc68709c086c96db8f2e6f5993f.1797505982.git.jjc@jclark.com>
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

On an XGMAC core, external timestamp events are not delivered after
being enabled with the PTP_EXTTS_REQUEST ioctl. This was found while
testing external timestamps on a Terasic DE25-Nano (Agilex 5), and
independently by Zxyan Zhu on another DWXGMAC2 board.

This is because the timestamp interrupt is never enabled:
XGMAC_INT_DEFAULT_EN does not include XGMAC_TSIE.

Enable the timestamp interrupt while an external timestamp channel is
enabled.

Tested on a Terasic DE25-Nano: one event per second from a GNSS PPS,
with and without ptp4l transmitting.

Fixes: 76c16d3e1944 ("net: stmmac: switch to use interrupt for hw crosstimestamping")
Cc: <stable+noautosel@kernel.org> # XGMAC external timestamps never worked; fix too large for stable
Tested-by: Zxyan Zhu <zxyan0222@gmail.com>
Co-developed-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
XGMAC had no external timestamp channels, so could not hit this bug,
until commit 669a55560e4b ("net: stmmac: Check more MAC HW features
for XGMAC Core 3.20").

Changes in v2:
- Added Fixes, Cc stable+noautosel and Zxyan Zhu's Tested-by.
- The message says how the bug was found.
- Dropped a blank line unrelated to the fix.
- Rebased onto net-next.
- Link to v1: https://lore.kernel.org/netdev/48d549481bd38de9be4cf9f5f05ede6274ba8d2b.1796744156.git.jjc@jclark.com/
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 062fd26eded5..1881149c1243 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -7,6 +7,7 @@
 
   Author: Rayagond Kokatanur <rayagond@vayavyalabs.com>
 *******************************************************************************/
+#include "dwxgmac2.h"
 #include "stmmac.h"
 #include "stmmac_est.h"
 #include "stmmac_ptp.h"
@@ -232,11 +233,18 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 		netdev_dbg(priv->dev, "Auxiliary Snapshot %d %s.\n",
 			   rq->extts.index, on ? "enabled" : "disabled");
 		writel(acr_value, ptpaddr + PTP_ACR);
-		mutex_unlock(&priv->aux_ts_lock);
 		/* wait for auxts fifo clear to finish */
 		ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
 					 !(acr_value & PTP_ACR_ATSFC),
 					 10, 10000);
+		/* On XGMAC a TX timestamp also asserts the timestamp interrupt,
+		 * so enable it only while an external timestamp channel is
+		 * enabled.
+		 */
+		if (priv->plat->core_type == DWMAC_CORE_XGMAC)
+			stmmac_mac_irq_modify(priv, on ? 0 : XGMAC_TSIE,
+					      on ? XGMAC_TSIE : 0);
+		mutex_unlock(&priv->aux_ts_lock);
 		break;
 	}
 
-- 
2.56.1

