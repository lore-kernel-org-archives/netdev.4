Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466375;
	b=bHLoDY7I7hsjDnUeMyvhE400aGHjAsCv/PyScBGtMFWwnR3HQSrbqjU+mxPdSRXgMrEJ
	 mTHvw4BTvYR5W9BTJUzhwjgKOAiycKTQn2XDmszqUIlFZepHG+lK3aHfjqrxue5gRc9Iv
	 yt+iivQddkvpUceFeP8D4fuJAw5MmrQLOp0gKXBDIj3tzcUWkSqoOPWDpeRLkP5uUBtkF
	 CcIRCXdosj9jnUD243mc1100fx3Xh0mWV9/xVQe24eWaqg9hgMVWmGWkyidrsL0oFQDXh
	 qz1AYfUT5jkqSZIh7vssE5UNpH0gdCRESiIG3H+1ZaEB7JTrNKrQmjlaCOQlQF+Z/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
	b=QoaLIho8246byNA6I/hCVqK6ebSXfLf3wN2qyGbKT72knJ+FsxgVg0Av1VFDU0pF04f5
	 oQYJ3u9a/JK+a8FEfqng8DDubB4ngE/VWsepK15+QGrrDeQsf+H7VYZJnk+MwiYCwxUzq
	 zuuFigb8VHZdXhUQSBa8NEGPDd9JgFOYe6dt6I9hRaEcW2Z05xZCLpmwfBlx5Hu61KOVL
	 E7fKdyStHYYfasfmbxoKtq9VI9OmD1lAS8ioIg8aeCNyNsn7Y/qHtw7PgWwtD7Cer1d+K
	 HZo0zifVTY/xPPnmWGZlkAB2Gjq8JQV+LqE4xxUJkedrzS4ftvuUR69U3NCO4EJStuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="SYU/53J9";
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60912606A68B
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60912606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=SYU/53J9
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4b8587b395aso152100fac.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466374; x=1798071174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
        b=SYU/53J9HxBhA/Tk910A8jZOpvYEhHFYGHybLphV3ckZa/8JViECtcmyhV+jzt0vjv
         Vt/b3vmErtRWLA3TU6YZiS8CthZvjs+1/zXTz9Rszla2eOhJqv+Vsam1U9HveoGZiAPE
         h3NEvoY+SLmh2gjVbTBm0HGJ1RDbZEJgRKtLu9vjlqWtlNr0YNJZ+8sIBpy1rvE8zSUG
         EjwoOjNvXYWf0Al6IH51i8UJ7K26yl59FL6rA8jk+WMFYmz1dh+QPtbPuaKAt4xWNFLy
         nJMsMMgH+VU5M0sFF0qmN1pTIT8kPs0p+1R5i+AVECQKLo/MobuJPUb5EHpNXLnuDWQJ
         JTng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466374; x=1798071174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
        b=BVmakJ2+BeQUPOMmaMI0wibhB03vLGWFLzY/ftB09XOBzNp26YLrXgCg7k371ygC8F
         WGfHArapKicFPp5HfAN1dbpSnyGMUS6cLcohNmTtG8/KV6JtkWib82Kme4gJgGn2/r5N
         zBrZRylI5oaJWLWaQiC3wAntJtc1WDg/Ixw4GFPrXH3LPtyv8FvlLJKjR4GelWK33c/Z
         M2LpfHewwZIeAAeSgWxMjRFUsvLiXDdCyZIvobKAoowrOHBRVgDX3lr5+jMz0ZdOd7G5
         Y+iT2OKDPGnxKazBTc77Gps9P0ZeWkZAcen5mxQ67TceDKz1jsfVWp6g85DyChKkyWeP
         3FDA==
X-Forwarded-Encrypted: i=1; AL+hErHy8DwxhQCPfDiSgG6bHAMWD8+fCVJJumhSR0XPK9WJKCk0JutLAKDiGSOfpl7O+lJ+3SnFf+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNSGyl3yFwOY6yjelhiROCFCBtsozdFVjm3l0PawS5LhevCCAX
	FHE7ZR3G4l/eqLPA8hq2nITzFJ3cdGrRm1HAOY5K6bTQCs0i8hhkAKVYq7L3WZ/Q2kM=
X-Gm-Gg: AZFdTZfS2ll/J0r1kjA0bJzpANLHooLToOixlOXguKnO5E9nc7ydoSkr/vbbpefffxq
	QiCdLncEBhL+I7kntvwgI7hd2f+lW/xplzlPL8h7SydmQ5fbwoLDRK7cwdL6utqxbnhJ5bCBFAO
	aRhGV3JbMt8RY5NlFFd19TtUwGU/V8gy9E2Wq6klom/Mv1Y77QjsXDqmxsMIREiK+KlrmiWiaIG
	ZJz7YDDehmVDGplWO/df6UlmlkFiWpY7zSHt8Aczuk18/H1uK3YOe1vhBskF63eFDwKgikPdnJi
	GfgCdL86VRTAVXZfFr3u2tjMakhTuDmu+gkNQB854zClscR0YmUxn/s4VJpXEdK7pX2ytrEfzFQ
	tQklKNfnWS5b+XJLujAuor5VTiVk9INyNuPjcykkLcImITyyACiKoR95kUcq96JxP0RCDbLTliT
	OZUdPKNPRCpv6cjfPKv+O3jdLkHNx+485pKy9OvrInAFA94VB98VmCmpOW4+AWzBiiBz2f/ARUZ
	cfm25oNrGfywQ7kqqe2xzha/uTwhVwPfbAAXDOZjXAT5MuEE/yu1X++l1PCANodvuyJ5q1yqCbz
	Z1oJmWx60PEWg4HJtGwn74QAjmRu3Nu977qSoGUpPKZhHpE0XgSc9b2gug==
X-Received: by 2002:a05:6870:ab8a:b0:4f3:4881:9d1 with SMTP id 586e51a60fabf-50c8bcc2968mr29748fac.25.1797466374373;
        Wed, 16 Dec 2026 16:12:54 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:54 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>,
	ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator management
Date: Wed, 16 Dec 2026 18:12:47 -0600
Message-ID: <20261217001248.2558159-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217001248.2558159-1-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

QCA8081 appears in embedded board designs paired with GPIO controlled
regulators for its power rails. Add logic to allow these regulators to
be turned on during a probe.

In order to avoid the complexity of tracking state for suspend with and
without WoL we take a tremendously simple "always-on" approach to
regulator management, essentially relying on BMCR_PDOWN to conserve
power when the phy device exists.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Added Maxime's Reviewed-by tag

 drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
index 59084c03e7a95..ec05b77b99542 100644
--- a/drivers/net/phy/qcom/qca808x.c
+++ b/drivers/net/phy/qcom/qca808x.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 
 #include <linux/phy.h>
+#include <linux/regulator/consumer.h>
 #include <linux/module.h>
 
 #include "qcom.h"
@@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
 		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
 }
 
+static int qca808x_power_on(struct phy_device *phydev)
+{
+	static const char * const regulator_names[] = {
+		"avdd18", "vdd", "vdd18", "vdd125"
+	};
+	struct device *dev = &phydev->mdio.dev;
+	u32 count = 0;
+	int ret;
+
+	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
+		if (!ret)
+			count++;
+		else if (ret != -ENODEV)
+			return ret;
+	}
+
+	if (count)
+		fsleep(phydev->mdio.reset_assert_delay);
+
+	return 0;
+}
+
 static int qca808x_probe(struct phy_device *phydev)
 {
 	struct device *dev = &phydev->mdio.dev;
 	struct qca808x_priv *priv;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
 		return -ENOMEM;
 
+	ret = qca808x_power_on(phydev);
+	if (ret)
+		return ret;
+
 	priv->led_polarity_mode = QCA808X_PHY_LED_UNSET;
 
 	phydev->priv = priv;
-- 
2.53.0

