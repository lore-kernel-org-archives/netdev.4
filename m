Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901388;
	b=atzMG4aBSTPLSsSC8uatZIQqQOzrrp2pDa55UzG+XZbx+fn+WyZOwj3qelCD9CTasomv
	 SuolRMj6evI2Io8heyevx+Dz/ckwRAVxgE+YlwRK6HcHbo/flaNKyqyTLHlY5rOByhsHu
	 UZAkCgYUF+0hMEF/pyCMGUIcRbsYcNnOCke/tJdyk5TZXnDryvqr19IQhMb2Lj2yNetpB
	 3OG28SUXexoghGAoSGXAR9MnNFz81JcTPAkmIOh3So/4/7QUCM4WuTBfPB4GS28ZP/LbR
	 lPZEPgG85ydWjsSehu1mkzltOl1RKRDfO4yW0oP1hMLpQgc1/KQleNfyQq3GacMpLgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1pzPTv45Wux0Rxm5Y5YTHmIOc6umVyvF3K3vOXL361Q=;
	b=N+pwW8RHIHrb2fyX0Q0pIfNHLL+C35B3gpS0/+jMelfKOb1AZMHn0+GYU00zIV6puI49
	 vM4JcfjIv4r1ujgcZxb2ozdK4OXem30jNh5nna/Ms3tWeu/TguBmsj6n7x0enDJP1w6dT
	 a5rY74+AlMy9fno+14o9LYw/n5rF5WQoLP14nszqNJGNlBdTC/1VXxzwa3XPXnZncpX2V
	 oHoDFQDpiaD1wgQKQ3ctiUpUDfzNQWbk4mOXiCC1VcTiXCYl0vB0SikDl0woNDskMjxV5
	 Ny/nle0LX2RjcQ7PuXklKMlkyjkHLRZaWPmnqhP/S5AdIbMSXXA00hjjGSQ/3R0oXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oXblrKDE;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785A3606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oXblrKDE
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-cd664d00164so181927a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796901387; x=1797506187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pzPTv45Wux0Rxm5Y5YTHmIOc6umVyvF3K3vOXL361Q=;
        b=oXblrKDEASnEvr0GbgQ03zryElTmNeTz9lrzk9uQQ9FQevl26BaRI+JEaRl4m9I3f5
         Hbwd9qRHrYjWIiuMLxrBC4hMRRSiCFrfT/tYM9xzT1pbVtBR+yilPw2ObYmp/3KoRa5A
         cDpOFi2Ei4k0qJwwqhBH6fy1Og+YdfAlDyUo04Ki4VXAv7oyByZl7MW7Z2keY28i7nry
         yLr94dECK9dujopml/32OuLXDhy3dUZaJlN09LCe7wm+KSwGKkH8TYFeM3NxwayO7UP/
         RWDBbE4yBvmOGeQkyuO5Ft5N7XEZXpDWHJUSMt/mg/bntEpANxHU1yKqC6Ve663zerH+
         9t8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901387; x=1797506187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pzPTv45Wux0Rxm5Y5YTHmIOc6umVyvF3K3vOXL361Q=;
        b=olktvgctjzk34G6Xq2rSKmCK1mmxj1V1qXJ4/IfOB0xs1WvS/Fta3QUjelqNrEuGDI
         hENCj84JNfFYMVwIuhKxkyKXaF3tI8GUlsnOgvzh7yEwVQ20hQ82fb0kKWK8nI1ZpBO6
         Ez/hfa283agNHRkF/o4OBTLbZiDEZwkageIdXblfg6IjThXrMFVtotpc0ym+afgSmDc7
         NdaDrUG8awROse+IcteTrKZh1TpMp9tO2bafzQvaGJrzLxcN617yBhmSnM22iQohBcZR
         6EZxdZP2nmzL0Vp7LzePjJLKCYTsd2giEadFh1uJdJME4bpr08O3P9twDj0LAPJWy+vC
         NfuQ==
X-Forwarded-Encrypted: i=1; AL+hErEwGTVVvCZ/NJ+yskZvZ8u/jPFKYt/Ts0QZO53HIDwCJoVhE3VcuqL7EHvl0XnvW840W64Rgn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr0nakUydakNOpU6nMnrEbVJN3GUfanhMgmpYF0zQxXTxxwODg
	APc9zkByL2fPOzHBEOjmLWuxSe3+/8+zOH8aUpeoEGsnxtkW6W/YMc0vMkXnNxqrq2ZpJLCw/58
	Jco8a1MvVyJm7jg==
X-Gm-Gg: AZFdTZfQoU9I0DerIxD4V4UU7oMebvNPH3rdkNSvsajtANKwJJ9aIL1j8XGbrvi52HN
	U+c1/37sahI0BpLIYoAJV58//3u/J9PQfCY6R1L28+fsw89znyTN31eJOr2tYDYr0AjvheYgk3z
	NmczEL1BkGW1X4qmGMgNcNToRVKlX9TD1IrtNStmPi3N1uPjvWylFLjxX+jVU55CEg9RDxixYJK
	wL+/iyJL2Kv+Ev0PtAdl3BDHlvpNZE08XFUmwtFhlfzaFpJqSdziZsOpte8EkecYkXNyNMNrdad
	O3subKvWJ5S7fpu+TIwbtwQ3Ittj8rjnt3quXTniVDux/P0hPjpzN3YxreoPLp0WMARMiuoBZMx
	sNh8Oo0ZLKd21z2bD6C6n/OSodosyV7Osp2HvyFmPB4L8AHFBX1bViUgWrmThX9rPONFHuoG4dm
	idBBw2nYf8Q+jahnxA0s+oqgUt0E9gGpnYS7UC52QIEWnhgLt8FeVDx3eqhhZ1fx0HVX2uCUAeD
	kCA4XIcG1LtYeoWoR1VhMbY0wTVTTPMQtvnH1U3rX/byG34FWPeel4tWzHJ1cjRvVgkuH0ROcHh
	SVoDCohEZNVNCCvoLkxHEaI46ZGjPN5YblcJMV+i9R32TvsvB4Dkm//UZ8no6ViIC3chBOM3Hsl
	PyrQQ+W5J6meGqYVqN0Q=
X-Received: by 2002:a17:903:b10:b0:2ef:da1e:46fe with SMTP id d9443c01a7336-2f45737aed6mr18185555ad.39.1796901386588;
        Thu, 10 Dec 2026 03:16:26 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm38179495ad.29.2026.12.10.03.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:16:26 -0800 (PST)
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
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Thu, 10 Dec 2026 18:16:19 +0700
Message-ID: <20261210111619.874604-1-jjc@jclark.com>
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

On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), enabling PPS
output 1 with PTP_PEROUT_REQUEST leaves it outputting 1 PPS instead of
the requested pulse train. This was observed by looping PPS output 1
back to an external timestamp input.

In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
While PPSEN0 is clear, every output carries the fixed mode signal set
by PPSCTRL0 (1 PPS after reset). Since commit db456d90a4c1 ("net:
stmmac: xgmac: Enable support for multiple Flexible PPS outputs"),
dwxgmac2_flex_pps_config() sets only the requested output's PPSEN bit,
so outputs 1-3 stay in fixed mode.

On XGMAC cores before 3.20, if PPSEN0 is clear when enabling outputs
1-3, clear output 0's field in MAC_PPS_CONTROL, so PPSCTRL0 is not
taken as a command, and set PPSEN0.

Tested on the DE25-Nano: a 0.5 s request on output 1 gives pulses
0.5 s apart instead of 1 PPS.

Fixes: db456d90a4c1 ("net: stmmac: xgmac: Enable support for multiple Flexible PPS outputs")
Signed-off-by: James Clark <jjc@jclark.com>
---
I used an LLM coding assistant to help prepare this patch.

This can be tested on the DE25-Nano with the FPGA design at
https://github.com/jclark/de25-nano-debian, which connects PPS output 1
(periodic output channel 1) to pin 6 of JP1. My notes on commit
5b9348168b13 ("net: stmmac: xgmac: fix disabling flexible PPS output")
mistakenly said channel 0 was connected to pin 6: disabling output 0
left about 15 pulses a second on pin 6 because clearing PPSEN0 puts all
outputs in fixed mode.

 drivers/net/ethernet/stmicro/stmmac/common.h  |  1 +
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 ++++++++++++++-----
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index a972bee66504..53f70dc76490 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -40,6 +40,7 @@
 #define DWMAC_CORE_5_20		0x52
 #define DWXGMAC_CORE_2_10	0x21
 #define DWXGMAC_CORE_2_20	0x22
+#define DWXGMAC_CORE_3_20	0x32
 #define DWXLGMAC_CORE_2_00	0x20
 
 /* Device ID */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index c43e8c597a09..aff2db4139ba 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1181,16 +1181,27 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	/* XGMAC Core has 4 PPS outputs at most.
 	 *
-	 * Prior XGMAC Core 3.20, Fixed mode or Flexible mode are selectable for
-	 * PPS0 only via PPSEN0. PPS{1,2,3} are in Flexible mode by default,
-	 * and can not be switched to Fixed mode, since PPSEN{1,2,3} are
-	 * read-only reserved to 0.
-	 * But we always set PPSEN{1,2,3} do not make things worse ;-)
+	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
+	 * read-only reserved to 0. PPSEN0 selects Fixed mode or Flexible mode
+	 * for every output: while it is clear, PPS{1,2,3} carry the Fixed mode
+	 * signal of PPS0 rather than their own pulse train. So set PPSEN0 for
+	 * any output, clearing the rest of the PPS0 field first so that
+	 * PPSCTRL0 is not taken as a command: PPS0 is then stopped.
+	 * Setting PPSEN{1,2,3} does not make things worse ;-)
 	 *
 	 * From XGMAC Core 3.20 and later, PPSEN{0,1,2,3} are writable and must
 	 * be set, or the PPS outputs stay in Fixed PPS mode by default.
 	 */
 	val |= XGMAC_PPSENx(index);
+	if (index && !(val & XGMAC_PPSENx(0))) {
+		u32 version = readl(ioaddr + GMAC4_VERSION);
+
+		if (FIELD_GET(DWMAC_USERVER, version) == DWXGMAC_ID &&
+		    FIELD_GET(DWMAC_SNPSVER, version) < DWXGMAC_CORE_3_20) {
+			val &= ~XGMAC_PPSx_MASK(0);
+			val |= XGMAC_PPSENx(0);
+		}
+	}
 
 	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
 
-- 
2.56.1

