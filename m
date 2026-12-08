Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691900;
	b=EQ2EJoF9B7TBcLl1yeGCns/Eo6AkFLGumAgnfelnyhT96bDlU3jLsL17woQWy9IkDzJ6
	 fZ9J0ufhAKZ6MwPT2OtZoWaETmD0wUVW6BvQYEG897SH0DCCQOq/t63n/Ru2Ue24C4hcg
	 W0wgvvjJpi2nMpCelaZnjwb6BddNRDRTA8aDm/m9QAp5tIo8yAVXnlwnBhbv14t5a5VBB
	 fA+5AjmC7EYEOk0/s+F9PV9nc2wHPp32d9bzTA7hmWUOmX3AyWEpgKqxL3vZ1I4OUW9nk
	 Rt/xX3IymaaVbyf+Yf0tSDw9Ox6u9ekci4s0BoREqtIIV4FJHqrc97llQFnupnK3BRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
	b=zwlNrAZHDQlj+ni30b1umq4Cjb9bvrvB8oRpSn0RUjviz4LO09QysAE5lS4fBchPRdLQ
	 NUjbimcMxStNskjQLl8U5Np4vKyPafBcfGEE7r8BAEkQe3f6+3AnTGmTZ9cUrwA4g4vNw
	 Urq0nwqdLFhRKphZMC0Eg3/tlK0sjJFJgJZcuea0gVhgSrEbOVrNzen9F37PrXkvqkohZ
	 bi9sELX7k9UeL84YbDowspcB0rVZt7yxItXZ+6AzcjrXfl0fSxjE9Nw3uUmh//bVKLVhU
	 rvzoufZfRn0wI8khCNF2n3wVUrC/vM2AUhKd+qWcW20nmlcaU4HPQYuQ8lRnx5TLalw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrjuBH85;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5B1606A6A2
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5B1606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrjuBH85
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so6119552eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691899; x=1797296699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=jrjuBH85AI/QyIv+3z7CMaAc2fjs9XOvpEyEzwGSKAu0fy1MtB0sHEcv6qegfhLd+i
         vqRTRemMZtSnWpC2lehDMSJdf+8kQ9T4o+mIK3lrjyQncha0C/KuRegBdV4gAqmhhBZt
         30he8aCUDLWT3zblxKqzhz/cQkkVMIvOeUdnt2oo8XUgffCssRsbpftYQ74COWIguuAy
         ev1CPRlpW4G2l1CET9nx4GQkipchSZVJq2h5RpQXBcnWNxTSq3pz4AJXGkG/6iBjh5ru
         VpbRhHHlGoGXKJBvcqqL+yafmDe9h6Qb9QtQACBPV2S3IAQtgkzI6eUkK5EwUSbidpoE
         FOag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691899; x=1797296699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lLBA6BaxcKCWNCpqn1Ea1AvG0sQeIyUMuc4idnvsdA=;
        b=p9SpSCE4EM//s2l4vlhZXGDmcWGwD2pck0r0YRv+N2r0TKgUt4b1lwWB08ebgmjVJ8
         a4BrJFpqPq2+9ckqj8NZWgCW/q7cSe9WrxKn/1IASt1mR0+vaMCytiWg4LUiusNJI8bV
         npbqunc+U0pF+PiTocvNgEMS4UUoYUcNPh2WQbn6xwYog5hGtzjxOU6Cb52g3UFMjkse
         iZq4NLAXHxhsrWmdAaXYQx+ytfq90vvBL3iXjWqLrdtxRHRlH/M2aKXdSzq6rSaQ2ZuU
         5akU+qXX/xvWAann3oGP90fZvNeRz7mJYTV5m5AXaWCRb5fLRFy+BFS79fucrxiHxprW
         wWlw==
X-Gm-Message-State: AB4q+uFjY1iJ+mts+R+oTWjOdoky6rpeMNANPm13h4jkXgFIiHOzd5x5
	oz6/NsNFHCOD+fcI+GObUQdbT/p5h5ab/kTKW9l8t6RE7zgWHXCueEMHA10BMA==
X-Gm-Gg: AZFdTZe+6K1cRdYhNgzjyw1dkFJVJj5LkCO3C0o0R/NuKxQIKz6WuM+UuNIKFe0+x2O
	RDn/aSbQg46j6JD7nojLGOIM/3MBDQj3J1bWZHYVQidPVDaCUZmmCo/+yygk0a8PnD7O0Sp0dpI
	gQe/bwQINCSEXG/tN+zR5F+94GLgUIHvQ4ogN7nu2HLQaFJTqyVdELTOGgH2PJB5AvZhb7u7tYZ
	cD4QmjLhy/ZSVBNHf7/Q31h8Dhrd3ZEULmVQXpijVGQ6b6sAGRGRvuLE7H0ItMKMP9jPiX4mft7
	MhzuRpkGGBTLezEwQyBNavaLbbNUidnQHIEpf03X5Vs7RI2dVvJZvayDAxL86Dy4qkeQvc3pJFG
	O5txd0LA1saYNVCURBE400jbNMpl65WyThcqI95jEzNs2b9Rd/oOol+2NrQmppT+Q6SDHAVuXrq
	hnmD7TZ9fh4fLMqPfCzJkko4LDDMX9rURft/q5/NJwlsG7GP/jWxps6S8jUWHv0p84ty+16zvf6
	U27ueduckRc69/2KradOCW753dnPAGxtqTNBpG5xO7f7CRlk/tNddU4YMr0q5alFl//fbdXAeub
	1Rin3pB1
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr11258339eec.0.1796691899285;
        Mon, 07 Dec 2026 17:04:59 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:58 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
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
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 04/10] net: au1000: report MDIO transaction timeouts
Date: Mon,  7 Dec 2026 17:04:42 -0800
Message-ID: <20261208010448.2916600-5-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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
index 7063f9e5bc7c..1935b1d4b173 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -41,6 +41,7 @@
 #include <linux/platform_device.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 
 #include <asm/mipsregs.h>
 #include <asm/irq.h>
@@ -278,7 +279,7 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
 		mdelay(1);
 		if (--timedout == 0) {
 			netdev_err(dev, "read_MII busy timeout!!\n");
-			return -1;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -292,26 +293,27 @@ static int au1000_mdio_read(struct net_device *dev, int phy_addr, int reg)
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
 
@@ -320,6 +322,13 @@ static void au1000_mdio_write(struct net_device *dev, int phy_addr,
 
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
@@ -344,8 +353,7 @@ static int au1000_mdiobus_write(struct mii_bus *bus, int phy_addr, int regnum,
 	 */
 	au1000_enable_mac(dev, 0);
 
-	au1000_mdio_write(dev, phy_addr, regnum, value);
-	return 0;
+	return au1000_mdio_write(dev, phy_addr, regnum, value);
 }
 
 static int au1000_mdiobus_reset(struct mii_bus *bus)
-- 
2.53.0

