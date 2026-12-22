Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961574;
	b=wfi+C6J8Y49I6O/y6e3NYf3pfZoeoGlgmv3w3fm+dPw6POJ8bvl2xC094Bw3MDLooqDt
	 35UQMXTwCOCGBAAOjD4nKhSy9He1iNzmYensezIip3cmpT9SlKhdiMJTs/E1u81RI+wW3
	 bDQHGEh/70K4IYRc/1xi96fsJ9PzOQiekL/TmQsFYPzNmG5zir1Eyv2KiU0LIJ5+AckiR
	 oak55nca+nrfeJLHsJHqnr3SrD3V+inIgLIJ6TWBCqXmtyluKd895EDr0R0bDHdUue9CQ
	 f8HdnffgUobk+Ztr+dyOtBHTyQ0JYaTQs2b+icArjg37J3nV/0vTIzO5Fb+9OygVaDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Bx4aPhTeDAPuTK4G+tRCcLNKC/HWpVOaCbLI8C/zZQ=;
	b=Rg7qH1Vc13UMuVi8HbxksJHCr9xpvFF4CwtZcyq9yIQIKvo0zvjT8EQadxvzJk2IkudO
	 mHIPdmynevkKhbkNo12nVyxQxCUTjujMkEJbqbS/xaeyXcmw1Q+DRp8SxFFuuy3TOTfMn
	 e/HnoM2OZ133ZUGi2CzUs6Zj6ApESJjLrPe3sO3ir58Q1bOHVAC3awUFspshuEWB77Kym
	 1dCdGaVvRu5s2flE4nTMQDIuuqKDLjJyOKQnyYsqDQ5cNlMMgxDaDcmSbK5l8RdkH9TnN
	 rAwi7M3kG6nOHfuufw7rRKxZq7lkKGAYpbjO3fnsLDzTnFAO4WwzsjEJ+hJceuyiI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3+DHJuL;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF380606A33B
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF380606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3+DHJuL
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso1848824c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961573; x=1798566373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Bx4aPhTeDAPuTK4G+tRCcLNKC/HWpVOaCbLI8C/zZQ=;
        b=y3+DHJuLoZvzH+UmpBmIa7KdxHqghIBiZVUgudz98Tc4uIhUtJBo9/b7KKi0o5TMO+
         D5fLYt7BdCOyUj02UzXZcIFOGALR/AGjYQnX7SLzOG+DCTg/dOKTcxiWI8Jr6JLVMnD3
         YaFKrupJ+11ohHB1O0M2Bf6nWC4XEMTOBnHXqadIOi2bjuk24wg5t2+VfwEf0mkkO7rs
         qxD431m2KwQiHtwLiJttb10O+dNRacDJ+Au00axImwKusCnw4dPcGlfnapjQpBcqTDtR
         u+mGVkZeo7qfV5kSzqFC59bq4JhhsloIMY/PKEsuUdDdpERWE0Xe+c4+202vSatP8R18
         IxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961573; x=1798566373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Bx4aPhTeDAPuTK4G+tRCcLNKC/HWpVOaCbLI8C/zZQ=;
        b=OoBSntD4iRloE+Cbt1KxEuS/0+X7dC8Ok3LKpGe/8i09ANv7bAfxHOLUXssR9YVgaN
         8mMQk2Wa8t4DeV0m3H6TI+e0YTDmmqwwBJYxYtzoI27soDVG71IUMumHPQFTojDkjoxA
         d9eQLqCQ/Jujwbdnh0eeHoC8sXj9FbWk1kve8zzZWEihQxlvAlRtqqg42FwM/HfsMGH2
         qAAnjfaMOIXLdWcSM5r9tHpNiii2ugvsMrSaoJwVkVYyxBvWRLKSnjP+NEnXikr6a5Ax
         +ikI5q7jL208B7MCFKLmvA/oq7oPdvivVtVrGFtA9BaQ5Gv+/yncRDPtzZxcQ/GSWx2x
         KRHQ==
X-Gm-Message-State: AB4q+uFqSovlmh2lAlzDQ12J3RbPvLaHBRsR/l2Q6gBUeuFDCCTK8aS2
	c9Hm6n5zi9loljJT23m+T8U+WL87WSWAxreQUB6N+0gZsqfMh94tESeRaGuMnQ==
X-Gm-Gg: AZFdTZebL/EBHG2WZSc+qJEojf4yBcEhvet8jhTIMXLHxrLbMYbOC8PV1KK/jhwxMjN
	KEm1WTVqkleI8S6NXOqXOc8Xb4e8HqNA/HMZUlSc96Mqc0xDW61h9wzxmz/5hOT9SSE3nVSgEj/
	e14OoJ74UUJb94WtufrS8TjlFl52+ncVQu8fjOqsbmlraUiXIKYfiKbgiGG50EHbWwhqqPjnopY
	zMlAZvsyroDJQ9xvxyJzEuHGR2p8DT35NTFV3LqdNhCKMd2upT+VSEYVnutHithftBBokWTfTJw
	pfC4ey8mItRpoSmHOMXhwAWCpBDkCh3SH3VtB/dc10hsVBWeRmKDBwF7v9T2pTvyBjMwdcU9CPB
	wUaz1kcCNklqDgdUXxK28lorFglbUub7wY40rxxoHEQ0TK7YXKb54HrXBd3Nt2bVn3kmYFT9UvD
	PmHayNT7l9NBk7lmfJSsHvgCVi2DXjL6AaKUxYYQlUONIyhGMBMjq+aVPqzzeK8YTP9nbYy+Hk8
	tGXHZaHEBLjC4aWLwM5dvFDvU1c2DcFnYIDqsnJSD4PITWlyFSw+5fIxI9m1p00IkRCDRNEgPop
	Mtp5F7o/DmmanUIvBYcnCeJeOAN/Lg==
X-Received: by 2002:a05:7022:b056:10b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1c9b731b9famr2953645c88.15.1797961572730;
        Tue, 22 Dec 2026 09:46:12 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:46:08 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 11/12] net: au1000: stop the MAC before PHY suspend during system sleep
Date: Tue, 22 Dec 2026 09:41:32 -0800
Message-ID: <20261222174133.2885567-12-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

MDIO bus PM can power down a PHY while the Au1000 MAC is still
running. Stopping the PHY state machine for system sleep need not
deliver a link-down callback. This can remove the MII clocks with
RX/TX enabled, the same ordering that hangs the MTX-1 on reopen.

Let the MAC driver handle system sleep. Mark all PHYs on the bus as
MAC-managed so MDIO bus PM cannot access the gated MAC or power
down the same PHY through an unattached alias. Only operate on the
attached PHY. With the interface down, let a PHY stay awake for WoL
and propagate any actual suspend callback error.

RTNL serializes each PM callback with open and close, but does not
span the sleep interval. Detach down interfaces too. Record whether
suspend disabled the IRQ and cancel the restart if close frees it.
Restore a down interface's PHY configuration on the next open.

On resume failure keep the device detached and the IRQ masked until
another PM cycle retries setup or close allows a fresh open.

Fixes: 0f0ca340e57b ("phy: power management support")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 79 ++++++++++++++++++++++++++-
 drivers/net/ethernet/amd/au1000_eth.h |  4 ++
 2 files changed, 81 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 7131f606a52c..6d20cbe1645f 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -31,6 +31,7 @@
 #include <linux/slab.h>
 #include <linux/interrupt.h>
 #include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
 #include <linux/etherdevice.h>
 #include <linux/ethtool.h>
 #include <linux/mii.h>
@@ -39,6 +40,7 @@
 #include <linux/crc32.h>
 #include <linux/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
@@ -1012,12 +1014,79 @@ static int au1000_close(struct net_device *dev)
 	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
 
 	free_irq(dev->irq, dev);
-	netif_stop_queue(dev);
-	au1000_stop(dev);
+	if (!aup->irq_suspended) {
+		netif_stop_queue(dev);
+		au1000_stop(dev);
+	} else {
+		/* Stay detached during sleep, but allow ifup after a failed resume. */
+		aup->irq_suspended = false;
+		if (!aup->pm_suspended)
+			netif_device_attach(dev);
+	}
 
 	return 0;
 }
 
+static int au1000_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret = 0;
+
+	rtnl_lock();
+	if (netif_running(dev) && !aup->irq_suspended) {
+		netif_device_detach(dev);
+		/* Drain TX after the last IRQ that could wake the queue. */
+		disable_irq(dev->irq);
+		aup->irq_suspended = true;
+		netif_tx_disable(dev);
+		au1000_stop(dev);
+	} else {
+		/* Down or still stopped after a failed resume. */
+		if (dev->phydev)
+			ret = phy_suspend_for_pm(dev->phydev);
+		au1000_reset_mac(dev);
+		if (ret)
+			goto out;
+
+		/* Block opens until resume, including on a PHY-less MAC. */
+		netif_device_detach(dev);
+	}
+	aup->pm_suspended = true;
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static int au1000_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret = 0;
+
+	rtnl_lock();
+	aup->pm_suspended = false;
+
+	/* A close during sleep may have freed the IRQ. */
+	if (aup->irq_suspended) {
+		ret = au1000_start(dev);
+		if (ret)
+			goto out;
+
+		enable_irq(dev->irq);
+		aup->irq_suspended = false;
+		if (dev->phydev)
+			phy_start(dev->phydev);
+	}
+
+	netif_device_attach(dev);
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(au1000_pm_ops, au1000_suspend, au1000_resume);
+
 /*
  * Au1000 transmit routine.
  */
@@ -1151,6 +1220,7 @@ static int au1000_probe(struct platform_device *pdev)
 	struct au1000_private *aup = NULL;
 	struct au1000_eth_platform_data *pd;
 	struct net_device *dev = NULL;
+	struct phy_device *phydev;
 	struct db_dest *pDB, *pDBfree;
 	int irq, i, err = 0;
 	struct resource *base, *macen, *macdma;
@@ -1313,6 +1383,10 @@ static int au1000_probe(struct platform_device *pdev)
 		goto err_mdiobus_reg;
 	}
 
+	/* Unattached PHYs, including aliases, must not access a gated MAC. */
+	mdiobus_for_each_phy(aup->mii_bus, phydev)
+		phydev->mac_managed_pm = true;
+
 	dev->netdev_ops = &au1000_netdev_ops;
 
 	err = au1000_mii_probe(dev);
@@ -1463,6 +1537,7 @@ static struct platform_driver au1000_eth_driver = {
 	.remove = au1000_remove,
 	.driver = {
 		.name   = "au1000-eth",
+		.pm = pm_sleep_ptr(&au1000_pm_ops),
 	},
 };
 
diff --git a/drivers/net/ethernet/amd/au1000_eth.h b/drivers/net/ethernet/amd/au1000_eth.h
index 2489c2f4fd8a..4e3c1c582a69 100644
--- a/drivers/net/ethernet/amd/au1000_eth.h
+++ b/drivers/net/ethernet/amd/au1000_eth.h
@@ -85,6 +85,10 @@ struct au1000_private {
 				* (req. for mdio)
 				*/
 
+	/* Protected by RTNL. The IRQ stays disabled on resume failure. */
+	bool pm_suspended;
+	bool irq_suspended;
+
 	int old_link;          /* used by au1000_adjust_link */
 	int old_speed;
 	int old_duplex;
-- 
2.53.0

