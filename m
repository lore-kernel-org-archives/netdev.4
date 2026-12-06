Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596775;
	b=fyN/swKdZvzrW9MQL9C9p/rVazIONFn7NDeQq84c1VytLYRzf83UgSP7MQwRnhPlRAD3
	 10khvYc/HO/+joOALN6HQBjZI2TcpXGTLFBvX4qTbAmTo94pl4uOUK9iiqW19veyMR/GB
	 QVxEoiOun/QLFcKeWWDDdWy7rVTi9qE16TkCUrt5Fy8+ymLg+85rmrPUWHLTAmRPU6xxi
	 zpM0tIiWUGRJ1NVzKqUhh02qpMVYbBI7Ii1Q9gKU7tW79aGcHRW/nVUbjlZ83tjNvCxjD
	 5C7BKWXRlDV8BLDHqRMUkgOZ2eXmtb5hCTJ990Dp3RuMtujJEaYAWzvy837eKn13drg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PIh+L0LmzbWb5IaW5PzLq8elNqJILCRG2TJeaMOdDJI=;
	b=HIfwHqwUTNjtQZMApvfKNSCKRtrgJj5V51gLx5DwheaJhh5RRtOgnLFuVwkIHMwPRA+a
	 g4M4+NA4crukXufFh4n0twalr8zSkTjGr0V/cD0DiHLCs8Ijh3WK4F+76iMNnOOMuugxD
	 leeoy8OyOiXgSlGqY8IOJP1qizNIrBlKX5SG63b3YfQPJhNpiEIPDP4ZS47EkFQaOJZWb
	 A696ga3L8F0LT/TzpjAQXgfmWf1Q3nEF+9rqi1rcWdO8A0FAR6pAXb+SUWJCeI32wfU9C
	 12LH3Mo5JsdGvT3AZz/+qSoNWHJmQp1RO+rQh/ojD77XGBlKQcmdyZx8PMoOnNu2Afg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jP0ndv7a;
	arc=none smtp.remote-ip=74.125.82.67
Received: from mail-dl1-f67.google.com (mail-dl1-f67.google.com [74.125.82.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76112606A68A
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76112606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jP0ndv7a
Received: by mail-dl1-f67.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1787029c88.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596775; x=1797201575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PIh+L0LmzbWb5IaW5PzLq8elNqJILCRG2TJeaMOdDJI=;
        b=jP0ndv7aqybkQpZzASssqGEGoif2+fE+2ERP1kAFPvOOhErurJmF0qQTt15RQF0gvf
         ItsZStQ2SmCxW84qyYmn1xJ7c4rb0X76BFeaji3GDFgXaAMEw7HqflXOYm4K/UNTjGiI
         n+OnZnSzo7HJ6j7vbG/bwmGUB1+zLeV8kjpwJ6QmdziL2cp+XJGxKwmuyLOqrnk7e4QT
         djgxrK6/5EzonatsEV/+goU0f6WuDW4DbMjMGGo57W2A5GdGS/NBzMDHGDHv6Mu+NUo3
         3hF/ki0LrMvMjqMW8IA10S2XiaBnIc2b61MbV+cjBhxR7ISbqfrD/694PeZE8jk44sBi
         ureg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596775; x=1797201575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIh+L0LmzbWb5IaW5PzLq8elNqJILCRG2TJeaMOdDJI=;
        b=kqLBtnuUDWFilvPRTwPrt4uYDWbb0bVGiFPYLbyNIFNNJLgrDUGlkekCEhmVnxPLEq
         E7e+MkE9kRbvBsUS8RJVX/kDlHWxk9k/UBPDP65SzwUmEKPbLt34gf0/dirR5LCmuPW9
         /H9qhTH3OQR2bzto9WV7Pw1ziUKQaScNX9h2y3s5ZwEDTb5jcAR31f8c2BYY6RLwbPed
         3h7Qh3q6MekGIw9Uqdd/paQ7ilmanvEEAck16jk1o4eS5lp+r0NU34gcM62FdnlM4Dta
         cKoyF1fjhQhcFiy3AR/zHUYGQyToNhX8zCG5Q32/OR987YO/FyClmThZyBo+UsOkYbvx
         9CJw==
X-Forwarded-Encrypted: i=1; AL+hErEYSktonjwEQ9QokJX3ziL3wV/I8UbIjTCs/OkTvApzONX04zNpAoeimMRItEggNOZMtmU0GaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4CKkMOYwGAN4dPXRuLPLId1KTi6rF9MR1c+ENRRjY6Tqei8XS
	19AUb4ZZeGpvxTFG1H9iK6I+Q7+Vqr2nw2TwMKW7KQKzIYlslc0VJOnO
X-Gm-Gg: AZFdTZf2Shr85WLbiFL47leBfo5kUHI3lnnbQVY/Gfhji3HHumsfNpfkuzNF/NJ/IPs
	NQNy0dtu7/TzBWt1Sha6QI8XLDd32a4JIjEGG9s7nSVvn72bkRXh/XmRRbgOKyOaSUcKY+GvlxF
	G70HXJtVbrfikHHVQO1foMejr98IfssQjLaeKiEChKvkt1Pk8rQHfrfaPCf7bHlPI1sZ2zNQCC4
	oFcOGNncAL8eBTn41x7a56zXkt0QpHUcuRY/R1CnZTgMKI8c9+ihWKa67krU/ULMGvyX54z6BIp
	9W3qAZd4HOemeL3VYfsILFtgvZC2JXIZcreO8ikADirrsIKJxc0Wbjfkg12GpBiPvr4096kB1b4
	JtU7JWdCEtLnSQx+Ouyr9lRQ6xwnImoRrQLkqIMgkrGt7nUGAUJjsvOqUHH6IRNUCUHUJZECD+a
	QmQdfDIOYXf896yhPZkJiAukwqN7UCpFgiHpnCjrrq5ZaB966C14+OoKWmGdmxpUq9NJfyAHRY0
	HKpvOpwgVP/wzkkZN39vC9bcVY5YejkThPNPZlpjls66mQKxw4iTZVOVrdk/PyWSq/iP8LcJZQ0
	6ziGyMWl9w4CVawORSOEs5NRnVckXY/PbrPFpI6sX1jKZobNWL/jWECHcmbNzjDtY7CarQ7qF1A
	pI+jjV0iGokn8DTkxW3fe8t8Ir4YzPZMCyBt2ZRWzp6ebq/yj/vXeXaLvywqc9PufT4J8uFH7WH
	RvtqJ5WhgdMMhBVarel+0=
X-Received: by 2002:a05:701b:4509:10b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1b5ceda6ecfmr10068068c88.14.1796596774318;
        Sun, 06 Dec 2026 14:39:34 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm29923884c88.4.2026.12.06.14.39.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:39:34 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Paolo Abeni <pabeni@redhat.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Li Youhong <liyouhong@kylinos.cn>,
	Frank Li <Frank.Li@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jakub Kicinski <kuba@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Marek Vasut <marex@nabladev.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Danilo Krummrich <dakr@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Marcin Wojtas <marcin.s.wojtas@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH] net: ethernet: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 14:27:49 -0800
Message-ID: <20261206222830.341855-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Many Ethernet-related files in contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to remove the file path from the
header of one file, which is bad form, and fix a small formatting issue.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/net/ethernet/allwinner/sun4i-emac.c         | 5 +----
 drivers/net/ethernet/allwinner/sun4i-emac.h         | 5 +----
 drivers/net/ethernet/freescale/fec_mpc52xx.c        | 6 +-----
 drivers/net/ethernet/freescale/fec_mpc52xx.h        | 8 ++------
 drivers/net/ethernet/freescale/fec_mpc52xx_phy.c    | 5 +----
 drivers/net/ethernet/freescale/xgmac_mdio.c         | 5 +----
 drivers/net/ethernet/marvell/mvmdio.c               | 5 +----
 drivers/net/ethernet/marvell/mvneta.c               | 5 +----
 drivers/net/ethernet/marvell/mvneta_bm.c            | 5 +----
 drivers/net/ethernet/marvell/mvneta_bm.h            | 5 +----
 drivers/net/ethernet/moxa/moxart_ether.c            | 5 +----
 drivers/net/ethernet/moxa/moxart_ether.h            | 5 +----
 drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c | 5 +----
 drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c | 5 +----
 include/linux/davinci_emac.h                        | 7 +++----
 15 files changed, 18 insertions(+), 63 deletions(-)

diff --git a/drivers/net/ethernet/allwinner/sun4i-emac.c b/drivers/net/ethernet/allwinner/sun4i-emac.c
index 09b2abdfc9e8..35a8e4dcea5e 100644
--- a/drivers/net/ethernet/allwinner/sun4i-emac.c
+++ b/drivers/net/ethernet/allwinner/sun4i-emac.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner EMAC Fast Ethernet driver for Linux.
  *
@@ -6,10 +7,6 @@
  *
  * Based on the Linux driver provided by Allwinner:
  * Copyright (C) 1997  Sten Wang
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
diff --git a/drivers/net/ethernet/allwinner/sun4i-emac.h b/drivers/net/ethernet/allwinner/sun4i-emac.h
index 90bd9ad77607..930b205d6ff8 100644
--- a/drivers/net/ethernet/allwinner/sun4i-emac.h
+++ b/drivers/net/ethernet/allwinner/sun4i-emac.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Allwinner EMAC Fast Ethernet driver for Linux.
  *
@@ -6,10 +7,6 @@
  *
  * Based on the Linux driver provided by Allwinner:
  * Copyright (C) 1997  Sten Wang
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef _SUN4I_EMAC_H_
diff --git a/drivers/net/ethernet/freescale/fec_mpc52xx.c b/drivers/net/ethernet/freescale/fec_mpc52xx.c
index 5188551add0b..1a39ede8a1a5 100644
--- a/drivers/net/ethernet/freescale/fec_mpc52xx.c
+++ b/drivers/net/ethernet/freescale/fec_mpc52xx.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the MPC5200 Fast Ethernet Controller
  *
@@ -7,11 +8,6 @@
  * Copyright (C) 2007  Domen Puncer, Telargo, Inc.
  * Copyright (C) 2007  Sylvain Munaut <tnt@246tNt.com>
  * Copyright (C) 2003-2004  MontaVista, Software, Inc.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
diff --git a/drivers/net/ethernet/freescale/fec_mpc52xx.h b/drivers/net/ethernet/freescale/fec_mpc52xx.h
index 10afa54dd062..b415e5a75746 100644
--- a/drivers/net/ethernet/freescale/fec_mpc52xx.h
+++ b/drivers/net/ethernet/freescale/fec_mpc52xx.h
@@ -1,14 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * drivers/net/ethernet/freescale/fec_mpc52xx.h
- *
  * Driver for the MPC5200 Fast Ethernet Controller
  *
  * Author: Dale Farnsworth <dfarnsworth@mvista.com>
  *
- * 2003-2004 (c) MontaVista, Software, Inc.  This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2003-2004 (c) MontaVista, Software, Inc.
  */
 
 #ifndef __DRIVERS_NET_MPC52XX_FEC_H__
diff --git a/drivers/net/ethernet/freescale/fec_mpc52xx_phy.c b/drivers/net/ethernet/freescale/fec_mpc52xx_phy.c
index e25111bcbf16..0d96644755ca 100644
--- a/drivers/net/ethernet/freescale/fec_mpc52xx_phy.c
+++ b/drivers/net/ethernet/freescale/fec_mpc52xx_phy.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the MPC5200 Fast Ethernet Controller - MDIO bus driver
  *
  * Copyright (C) 2007  Domen Puncer, Telargo, Inc.
  * Copyright (C) 2008  Wolfram Sang, Pengutronix
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/ethernet/freescale/xgmac_mdio.c b/drivers/net/ethernet/freescale/xgmac_mdio.c
index c7df63305068..7096856d96c9 100644
--- a/drivers/net/ethernet/freescale/xgmac_mdio.c
+++ b/drivers/net/ethernet/freescale/xgmac_mdio.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * QorIQ 10G MDIO Controller
  *
@@ -6,10 +7,6 @@
  *
  * Authors: Andy Fleming <afleming@freescale.com>
  *          Timur Tabi <timur@freescale.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/net/ethernet/marvell/mvmdio.c b/drivers/net/ethernet/marvell/mvmdio.c
index d59cf332d1ec..87e8481c1b44 100644
--- a/drivers/net/ethernet/marvell/mvmdio.c
+++ b/drivers/net/ethernet/marvell/mvmdio.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the MDIO interface of Marvell network interfaces.
  *
@@ -11,10 +12,6 @@
  * Copyright (C) 2012 Marvell
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/net/ethernet/marvell/mvneta.c b/drivers/net/ethernet/marvell/mvneta.c
index 915c4c35364a..de7102fd2c86 100644
--- a/drivers/net/ethernet/marvell/mvneta.c
+++ b/drivers/net/ethernet/marvell/mvneta.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for Marvell NETA network card for Armada XP and Armada 370 SoCs.
  *
@@ -5,10 +6,6 @@
  *
  * Rami Rosen <rosenr@marvell.com>
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
diff --git a/drivers/net/ethernet/marvell/mvneta_bm.c b/drivers/net/ethernet/marvell/mvneta_bm.c
index 41d654041939..a600c406cf9c 100644
--- a/drivers/net/ethernet/marvell/mvneta_bm.c
+++ b/drivers/net/ethernet/marvell/mvneta_bm.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for Marvell NETA network controller Buffer Manager.
  *
  * Copyright (C) 2015 Marvell
  *
  * Marcin Wojtas <mw@semihalf.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
diff --git a/drivers/net/ethernet/marvell/mvneta_bm.h b/drivers/net/ethernet/marvell/mvneta_bm.h
index 57ac039df6f7..411b53475150 100644
--- a/drivers/net/ethernet/marvell/mvneta_bm.h
+++ b/drivers/net/ethernet/marvell/mvneta_bm.h
@@ -1,13 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Driver for Marvell NETA network controller Buffer Manager.
  *
  * Copyright (C) 2015 Marvell
  *
  * Marcin Wojtas <mw@semihalf.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef _MVNETA_BM_H_
diff --git a/drivers/net/ethernet/moxa/moxart_ether.c b/drivers/net/ethernet/moxa/moxart_ether.c
index 8bd60168624a..f2438e641bab 100644
--- a/drivers/net/ethernet/moxa/moxart_ether.c
+++ b/drivers/net/ethernet/moxa/moxart_ether.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /* MOXA ART Ethernet (RTL8201CP) driver.
  *
  * Copyright (C) 2013 Jonas Jensen
@@ -6,10 +7,6 @@
  *
  * Based on code from
  * Moxa Technology Co., Ltd. <www.moxa.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/net/ethernet/moxa/moxart_ether.h b/drivers/net/ethernet/moxa/moxart_ether.h
index bf4c3029cd0c..f066f91175cd 100644
--- a/drivers/net/ethernet/moxa/moxart_ether.h
+++ b/drivers/net/ethernet/moxa/moxart_ether.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /* MOXA ART Ethernet (RTL8201CP) driver.
  *
  * Copyright (C) 2013 Jonas Jensen
@@ -6,10 +7,6 @@
  *
  * Based on code from
  * Moxa Technology Co., Ltd. <www.moxa.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef _MOXART_ETHERNET_H
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c
index b9218c07eb6b..0b5a416bb8cd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Generic DWMAC platform driver
  *
  * Copyright (C) 2007-2011  STMicroelectronics Ltd
  * Copyright (C) 2015 Joachim Eastwood <manabian@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c
index c68d7de1f8ac..af513778e04c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * DWMAC glue for NXP LPC18xx/LPC43xx Ethernet
  *
  * Copyright (C) 2015 Joachim Eastwood <manabian@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/mfd/syscon.h>
diff --git a/include/linux/davinci_emac.h b/include/linux/davinci_emac.h
index 28e6cf1356da..9cdee42f2998 100644
--- a/include/linux/davinci_emac.h
+++ b/include/linux/davinci_emac.h
@@ -1,13 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * TI DaVinci EMAC platform support
  *
  * Author: Kevin Hilman, Deep Root Systems, LLC
  *
- * 2007 (c) Deep Root Systems, LLC. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2007 (c) Deep Root Systems, LLC.
  */
+
 #ifndef _LINUX_DAVINCI_EMAC_H
 #define _LINUX_DAVINCI_EMAC_H
 
-- 
2.43.0

