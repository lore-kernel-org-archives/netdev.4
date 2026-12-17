Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509079;
	b=tSlie/UePXs3Ie/L518XBC6zArEebTWF7N4MXdox3Hh/4SwlFZGfsX0C+vYqnyzVTs9W
	 tzUwwwoTRB8/nymuZ3EU8s6jOH/LVzGB6HIT7lIERwL/XTbUgDZqxrOtH/KVcb54jUyVV
	 JTc8VpwHL1ke2yP4oAONLMQY0Dd4/MUbdOmT494kf0TfsfJvSaayvo/o6nXUKWgpNc1DT
	 5S/454jpbUysfMv0qiIJxvnrvsRU0PrQ2FYMM21h1lYFduU7gqDRoBqLb6bc4ZS+RsXBC
	 hcYltuLfsH1GsVEjfOC7vwW2wUhOBo6RdC3D+vgMMC8bMm/EVjpC537rmg9nnVKl0Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QpjwA5NHF8WkRTx+esSF3PMnMMUmHi0sacgdUwJ1Xfw=;
	b=puZdGDTtkR6BTh+6D/5FHBxpc3ln8jtzIdBS7wv4HXx6Mtf/09qZyBlIx/Wiv7P1nIj4
	 DHeugJcppNK5hr+N9uQCBl+SOEbw1VSR4TqcYH2sUjkGO2/+k9Iq0m7nJdgjeuL/L5yat
	 cyjSzpGmwP5HPewtp4i69SQqEFaYcjhWtzWGqgIptZ6viNoowMbfdm+L3Vsd3EEyA1ARC
	 JUlDjLSrdNMNZyq0jpiCq/upWPNVtVHjY4GiM8ElCrv82lSXoDJpiF/FuHK+RArCgbwIV
	 MDrZGjuzfHtq0QrosjOXgve7v732/E40q90BhvEbhKtvD308puWJgOoqeOUsRnQYsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nwiA+kE7;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE827606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE827606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nwiA+kE7
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso3574475ad.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797509078; x=1798113878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QpjwA5NHF8WkRTx+esSF3PMnMMUmHi0sacgdUwJ1Xfw=;
        b=nwiA+kE7/Q6v6SY0wdJxQelS1s0mhWXGKNdEbqjpSBUFO8YtRYX//jt8blbiKsmbIP
         eXNmvNPdKvKQ7+kB1NgEF6cOePB7cUSWoCZ3GzA51m3I8IT9WwY7fpy0BxUHoI6G/mZz
         DvoHwQOUzNMqe+/ay77pxYQSYJjxkQ2bBjxNjYm6bSEnRA9uDCybtb9FmN0O7DOzf1bx
         4e1iLEEiffiEi0mf+dgoN/fREpDULBZT+gQqvMEmf5Rn2g1Ejwu95mM6bV31ijc6kZOx
         Q6T0aYr2thTjMRMHsfY+Ke1wX3tQQwn2Pr+h3J6w04EQArJh8OqFHyvgx0ZYzKL0yj7r
         Xgxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509078; x=1798113878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QpjwA5NHF8WkRTx+esSF3PMnMMUmHi0sacgdUwJ1Xfw=;
        b=PNeNrSv3Z+adEe1m0DFawT2ctZTrZaTOkNugcEd4Krr+mg2Q/RkPc+Fdk2kw2sB2qI
         kpCuLBdcERGKkmv/B4sHdwwkAnRb/+j3/y+qLs/A28Yt6HEdLQpn5SWJLccb0bs9YpO4
         7Duy6k4KsRvUeITihdoHt4SswC3PDaO5/6yH7ntcbyOMz823j3I0fwm4EkomLniM8vPu
         2XQzr6mYRLFnVaz6QuD+sX22/Mv/xXzy74j1TX+cbovtsAgp2GYsu0JS88GpLZJ86erS
         6hmRO1GIKrB62i1Eo7HlKYlpuPGDsZC44Za6Kfjj1goYr5j8oOTq5dSEnLUGdV1vDHwJ
         bMPg==
X-Forwarded-Encrypted: i=1; AL+hErHy3FJsu4vXKepe6p69smkYpj0eArqo6OxV7pmxop3n2BeZK2y1YQiUoacYaj23IR+HP12aK4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFinB0R+klYaH4vph/gPdeAGPTLmDXDSKaJBLpaMV8YKXzpWDpd
	esBnSV/mujBjKHHFMWNUW86OszeiZ0xYOfw08m5e7SVuj6C4gAr0/85IM36qak9Syg==
X-Gm-Gg: AZFdTZd4SWNb9Nsy1sZoUz/6XfgxLF/O35WxN8k/lpUPFaptnrfyr3NkfOHK3ByW5Pb
	etmhawvD1Dp9Qfj80Hxc/k69JCcKudVU5aXqadI3q9fU4k7zl3le2aucncLEco8x7t0xSU8UUn5
	CJ8QdwEmWe1JPlPkvOGhEfh66FfGAluUKJ7IvhKg6znPJKI4JcHsAySPJLAraw1lGNx4ENRqO/z
	36M07+JQ62eSaeR9Zl9mmnLSAigcYPS5+ypWhgAAiQcU3zNtjUfRk27VwVkDRkhrA5y7BukHfXb
	/vESndOb5xJN7Bzzg5IdQX/1dNwiIN/ib+lqhFTa+ras5X3yYGQ0tY4hO6/8eQ3EEx7Fm2iN4FG
	Qeu8Pi31EwpLe5kWW3XIX5ZN+u3SuaIcdCKRfjVbHrIY9k+QTuikpXtD6HyAb9OAsTk0exxgj4n
	GoTFGigkLv2/kIpGJeqd5JUgibsae2l2zIBTI/DKQkUhJkaUcrbyIBUzQSlGc9YPmPh24c7ze0/
	AdgexRyngusX4jyAtA8g9hTWYdT7Uc1PQZ170TvOuda2QmTdG/RX0SYSYTsx22qCTghnjs9y53E
	lkMDb100wLw9v0Kff2Ei+jXorY8Bq52XH60TtIgesPUoSF+Niqnys+q58V3AwKmOA2tWPvQb6QX
	Gs/8r1rM3m+lAE6V66IaT0OJ65tELCl9MHkiy9gG+
X-Received: by 2002:a17:902:dacb:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f548a2e043mr15724665ad.23.1797509078162;
        Thu, 17 Dec 2026 04:04:38 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm73194715ad.61.2026.12.17.04.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:04:37 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Furong Xu <0x1207@gmail.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 2/2] net: stmmac: xgmac: fix disabling flexible PPS outputs 1-3 before core 3.20
Date: Thu, 17 Dec 2026 19:04:21 +0700
Message-ID: <20261217120421.1533890-3-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217120421.1533890-1-jjc@jclark.com>
References: <20261217120421.1533890-1-jjc@jclark.com>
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

On XGMAC cores before 3.20, disabling PPS outputs 1-3 with
PTP_PEROUT_REQUEST after a MAC reset returns success, but the output
keeps generating 1 PPS. This was found in the netdev Sashiko review of
the enable-path fix and reproduced on a Terasic DE25-Nano (Agilex 5,
XGMAC core 3.10), where PPS output 1 is the periodic output on JP1
pin 6.

In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
While PPSEN0 is clear, every output carries the fixed mode signal set
by PPSCTRL0 (1 PPS after reset). PPSEN0 remains clear after a MAC reset
until an output is started. Since commit 95eaf3cd0a90 ("net: stmmac:
dwxgmac: Add Flexible PPS support"), the disable path has written the
stop command without setting PPSEN0 for outputs 1-3, so those outputs
stay in fixed mode.

Run the PPSEN0 check before the disable branch. On XGMAC cores before
3.20, disabling outputs 1-3 while PPSEN0 is clear then clears output
0's field and sets PPSEN0, stopping the fixed 1 PPS on all outputs.

Tested on the DE25-Nano: disabling output 1 after a MAC reset now stops
the 1 PPS instead of leaving it running.

Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
Signed-off-by: James Clark <jjc@jclark.com>
---
Changes in v2:
- New patch, fixing the disable path for outputs 1-3 (Sashiko)

 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 49c9cd44aaab..828abe001680 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1170,16 +1170,6 @@ static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	val &= ~XGMAC_PPSx_MASK(index);
 
-	if (!enable) {
-		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
-		val |= XGMAC_PPSENx(index);
-		writel(val, ioaddr + XGMAC_PPS_CONTROL);
-		return 0;
-	}
-
-	val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
-	val |= XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
-
 	/* XGMAC Core has 4 PPS outputs at most.
 	 *
 	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
@@ -1199,6 +1189,15 @@ static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 		val |= XGMAC_PPSENx(0);
 	}
 
+	if (!enable) {
+		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		writel(val, ioaddr + XGMAC_PPS_CONTROL);
+		return 0;
+	}
+
+	val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
+	val |= XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
+
 	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
 
 	if (!(systime_flags & PTP_TCR_TSCTRLSSR))
@@ -1237,7 +1236,7 @@ static int dwxgmac2_flex_pps_config(struct stmmac_priv *priv,
 }
 
 /* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so leave
- * it unchanged when starting outputs 1-3.
+ * it unchanged when starting or stopping outputs 1-3.
  */
 static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
 				     void __iomem *ioaddr, int index,
-- 
2.56.1

