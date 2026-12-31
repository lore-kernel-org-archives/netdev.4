Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750542;
	b=1ku026MXzwQKZ8BGjiq5/Vj1G+oCLnpflhRjLa7v383Vh+GtH1DrlkTG/HA+6SSlSaS2
	 tXkpK2kbrcBcleQ928WKB/h2GGxr6yydK4lR2s47q2u6DZ+DBjX7qp0/Lmkew6y/8rxM6
	 FSHc6pid4l1iQLRbVGowjkiURAb1V5egWztiID0omBa/0xDKNmOAC5rlQyN7IfeXBs1Nh
	 FOanC2rJjzIOe9pso3oqcvxu9o7nqoXHIE1D48tBL6+aQw0lldpG9Il3dzFf4HOa4gXad
	 1ibklolwe4h9rIAwyW/0/h9fLSyoJXlLxCkGhcMOr6fQiQauVTi20VOA1FGxAFj6dXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
	b=3d+aXenlx0f9NVqQusIJN7nE+NTRIuOFpOHiFoKWMV4NxlkbNBri455HGSd1MqkvT1lV
	 Ra2lkndWHGWhNfe2S9NH0ACDoCUfNugxwIeKZFOmMQNoC4+ujEa5CNPtxWEdFisI8Rh31
	 vECc9HRnDAFS2vuG/bec21wZ6+vkyWUq6A98GhyVbgcxBy0mF5OAiRaKT1wglcOtYE2zb
	 Tlq5xGP30CqXLg/azNXPGauEmrRdJhlGrCFk0VCWUEwFAB31cm5Uqxv7yEKwruD+XWANh
	 KL53i5s9q6c73nClJZ50TClPgMBK5H6rvX3N/5ZFnDY9/kRdZbRoqwAxbGgKpbcMlIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj1sU+Pg;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7965E60A262A
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7965E60A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj1sU+Pg
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14255511eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750542; x=1799355342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
        b=mj1sU+PgmRCogHMMCte4LmDNzn7HO7pT1WF7pJq1QRQL5JF6Ywf9ExjTF+ae8o3GZs
         0jLef6Wth37vX98bfdoPX7PX0os0iUqdB8Ewhbg3UefloZwmSAdPLwEc9TudXRfIMS7h
         G6TqOBw0uHhTPgf2XL+GgaNGZ4A0XZirdaQtvi3pRNefzt9vH1oMBHjFMCTgGV3h/TMl
         dcSIrDn8byQu5OxQ2Lf+Zk0KZPe93Dtu+bWJBOJGxn1mRKgH7tomB+/5LssGG7uZgeVw
         f6Pkgv8oCgdu0BXXRuh3nh9Cog/Te23uZ52kHBLuBKntGvC1LYCivNUx4Vuif80PmKBn
         HRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750542; x=1799355342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dX7vZCKW+jVey+ADE2GeEE8GhVfHMJ4Gca95rVO6FsU=;
        b=h7DwInUhNMdYLT5PO6mlRIYVOY534dSWv2cxM3SasTmPOWvwkaeeF5pWXzmFWT0/3Y
         XnruPofpO+wpdr+DPlAt9uTV+bAogZRNTXomrcCnQ2P5oSwapWpcDlL/E+g1/fyyo3Ud
         TrP/FX/PpRls2ipdnCp/qyqNIdHUWuKQZHSBFxYEbE4pskwrtb8Ih+U12ne5vwmyUFtG
         cPfU7oFcIf4G7FiAyXKSv2oSbSvxYNxdsNUoCHR+jt6Eg6esQJHAuOOllsPuIPtBQqPG
         A5MkalT4K2FMP5gp1fM6YBjTP7DA2csK85FTvOuLDCjqkRNWFLZnVG9TylkbHjXrhP4W
         oFDQ==
X-Gm-Message-State: AB4q+uE4amqA0epRuvo4SGED6qXtc2c6wxCqz6EF9qgV/xssam6K4D3k
	+CPEXsU4+MqH+tkB8WKBtQs3f0sY9Z7MZIbSUrlakzN2pNYaTEg1XrUvmNOl3Q==
X-Gm-Gg: AZFdTZfB/Xrxbjbm0SXqxCFRpdr5A9uJWVmYEBxQpydKeYhvMV4MXbjWvgmSzfBCzCB
	dEdEh7c3eD2wEfzrW4HFunmAkgNbq+cqN2URc01rNQI79IZCLuvpcDqlwpcDQvklXvL+QMugFkD
	7+BP/kT1N/yKZmrQyxCS5BhP22GS4ZZYy+iKkvAadG313/iAIuLuXm8G2mepgktyHjJh6u5hmyk
	DDwaIrczTXX7vH3BPKtx3FExJYtkF6Lc/9tP1f2NqYjk6aea3d5ViANE/IV/8RPhHAsyyP80Vup
	t5vLu3fGTVFPck+lWxB8LrGPjwXjQgQnvvvnlZsbrsEsjyJxsgH7eb48CeyswUoM9Z41UoeTJoL
	9+sfptpwTJgd5KEp+zHkqf2Z1beZB5yYlQ/qUdSid7ns7UUiiT1fV+NT7LTXi9FWZCpzfrIHEnx
	9cd6ODQW60xaaXgHkJwddQi8z4xHulp0nOJMrdUBVSJx9J0CdvBeKHwFOODsehoDh0Uxn5hnnNh
	xAjeufyjetKiBXK/2Xx5gcNyc62WcQjFEkH774vHJ+Tw1vuZc5LbCcMoM6J35/aI4pzt5KRK8hR
	skDV5Ww6P5IozUkxD5zVCmp0LhQ9wjPF7FfgJs/VEyvH7NpMcyY=
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr43475416eec.17.1798750541708;
        Thu, 31 Dec 2026 12:55:41 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:40 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 05/15] net: au1000: report MDIO transaction timeouts
Date: Thu, 31 Dec 2026 12:55:09 -0800
Message-ID: <20261231205519.1376908-6-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

The MDIO write callback reports success even if the controller stays
busy and no write is issued. Propagate timeout errors and wait for write
completion so failure of the final transaction is reported to phylib as
well. Return ETIMEDOUT for read timeouts too.

Use readl_poll_timeout() for write completion with a 20 microsecond sleep
interval and a 20 millisecond timeout. The MDIO callback runs in sleepable
context, so avoid adding millisecond busy-waits for completion.

Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 245cec63bbfc..85aea837c5ce 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -42,6 +42,7 @@
 #include <linux/platform_device.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 
 #include <asm/mipsregs.h>
 #include <asm/irq.h>
@@ -285,7 +286,7 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "read_MII busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -299,26 +300,27 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "mdio_read busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 	return readl(mii_data_reg);
 }
 
-static void au1000_mdio_write(struct net_device *dev, int phy_addr,
-			      int reg, u16 value)
+static int au1000_mdio_write(struct net_device *dev, int phy_addr,
+			     int reg, u16 value)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 *const mii_control_reg = &aup->mac->mii_control;
 	u32 *const mii_data_reg = &aup->mac->mii_data;
 	u32 timedout = 20;
 	u32 mii_control;
+	int ret;
 
 	while (readl(mii_control_reg) & MAC_MII_BUSY) {
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "mdio_write busy timeout!!\n");
-			return;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -327,6 +329,13 @@ static void au1000_mdio_write(struct net_device *dev, int phy_addr,
 
 	writel(value, mii_data_reg);
 	writel(mii_control, mii_control_reg);
+
+	ret = readl_poll_timeout(mii_control_reg, mii_control,
+				 !(mii_control & MAC_MII_BUSY), 20, 20000);
+	if (ret)
+		netdev_err(dev, "mdio_write completion timeout\n");
+
+	return ret;
 }
 
 static int au1000_mdiobus_read(struct mii_bus *bus, int phy_addr, int regnum)
@@ -351,8 +360,7 @@ static int au1000_mdiobus_write(struct mii_bus *bus, int phy_addr, int regnum,
 	 */
 	au1000_enable_mac(dev);
 
-	au1000_mdio_write(dev, phy_addr, regnum, value);
-	return 0;
+	return au1000_mdio_write(dev, phy_addr, regnum, value);
 }
 
 static int au1000_mdiobus_reset(struct mii_bus *bus)
-- 
2.53.0

