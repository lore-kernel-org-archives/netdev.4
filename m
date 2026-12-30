Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636757;
	b=m+QtV2FY7DpZOpQXEycwCCTnhj3mw540s/6gzJL3DEKC8fk3tWpDDWINKQBxfDC/YjkP
	 yHpnInnpuiczaHDVEO9L1sI8ZuyIzT/SoFtrWMmo/HQvAgs1fr4CgKpSXNhE+aeBMLBSK
	 IDgdpkZkclEKJKByQnjxtvueNXrDRckol9pgm40jOrYvFdd47a08kOrZ7RFfmjDJu7UeQ
	 gGSNw3hSMZm9EsTNWEmQ3+Sg7rRnyM0gzhWcc1fBQEelKD+zGzY4hZ+h/3kr+f5plIftt
	 jO9SUlSg2NItP+kEEjDUUrIsB5ZYdaJQpjyGe0w8u6tIkb0owFJKeAf//g1vNj1VYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pJvCqzwRQgYvQXiBZeJY2Onl390RyAAunTkJPHiZNiA=;
	b=m3RBWygZIGPXbG/usfvxngWnmgbyvw5aI4fe+FYBFWk/2zQ2fMr9OGjiPXQWOnPo/3xb
	 j8SRzMTwvB9sagFEg8qGdBT8ut4Ewy2DCPrPwKkbVUxTS8SKpuMfNmWxo6nP7JsjkSgFQ
	 NdTmtM7reKSO3N5LREqXV3QiPhjy0Nz/6th0QXKg81nxLnSuR4EvAhfcwRrFvS/BNeSsr
	 yVeBwyrXaCtOmqyds0gNanSQeyFMxAZMNuCUIKCa1CU9hzLo4YkL/iSEicAboio0rNADS
	 UvaFJyXAtgzfFabWEcQFm5MyTseSauLVfboCzHregGhM7BmIStyYsSKpXWvrcfc/bAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Aly5/YhN";
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C6E606A689
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C6E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Aly5/YhN
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so4301213b6e.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798636756; x=1799241556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJvCqzwRQgYvQXiBZeJY2Onl390RyAAunTkJPHiZNiA=;
        b=Aly5/YhNpkOpBWZMwW6jWJYKABpsp8Auvq7PZWQAfJ7UCtBc7qbE2fKndtaloxFPTR
         n2VyD9Z4KOVG+jynTaEPfSeHDK2RqXcWIjaw+y0xHLds604rFS9LK8qoq8B0+y9dhVbu
         u0ggBdR5svd0Kdp7p6n1tmxKnKF+hJPRsbL8rtPXbjbNWKaXiEMRmPlix38AZTEJcwVG
         IbeBZyY5hm1miD6m6fsfezZmIwNAZOAoWpYB+IFZ3RrOwf57NJlxRK2W5bPtkddZw3SI
         pfSdOMkv7HExaY+xn3eawc/DRMTtvQi9wlwrzE1rgGCsjCWzaKaVxtEhQFbjzH4X7gGR
         SKwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636756; x=1799241556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJvCqzwRQgYvQXiBZeJY2Onl390RyAAunTkJPHiZNiA=;
        b=euBCcuNREIR8YMWktfaNXix0c77y5IxRHvstZtrqnzT24114cDoqax94oKGV70a1va
         abpIYkzyhT8Aih+jJQW3zEFEyz2nnZ5Ui5ddaWlkE4Ya6eONYWffybUgJG2g7Xobv5kn
         xLagcxIUbZRFE2VmQnH9iHeltx5AORzpKNR4Wr2vNIpnwCXr68EvpTnxi8iuHiEEXn67
         6XnRvBwzW3w5V+yZA0kCyi98c+ttutLVFK8Q2Pstc5N6x74XQzsNbFGpYHCv0U2E59OJ
         aUWPYKmvsYuaYQBoceChYDTpc4ntnnwLkoTTyADxlPTmOOi7lCRAxeQSmipuWcl8KgfV
         MVbQ==
X-Forwarded-Encrypted: i=1; AL+hErH2zAcHE0cXDUwEJ2CNLNZTbXu70VepMWWJQ7trU1Itwgz/DIw4oq4bjI8rZGl9BK2IbNPv95o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3/cqbYKxXK6miyeZNvaF/3wmn+iyVmR9ZFnJ7h3pDYKv6ZaYf
	s9JEeWq5CPiUXy+SWzg4x8IlWSkZ852vOG4QtlKeh9lcW+vd6v3KWDbMr+tsLkj0PDg=
X-Gm-Gg: AZFdTZeEqrJ8c0QDrAtMajFmjXrBGkBX1CMcZDlqtJdpWEfZXYnJ0ItlJplvnN/Aqfz
	98lTt5lhnMw8diJpM+mRBrOje7GYHElv/5xI8awKGk3v20UPOzyUD5ywAZJkogjZu1hP6cBVoGf
	5V0yWBFiNgTaUDBWEzdY06F2R66VqkycZcjYHNGQF18NutVoskxK3UVtQOFLlyXzcDuZb+pm0+s
	C6Tf6dYMeHmHDr+nfZNVX/7zH6Rm0NBqM+C8RYv/OO1V/CkCPcrs9wDTeA7GrGw3qtbRzZU3I8H
	mmQQRVvApAnKLwNCTVJF3xGvKyp2OYnjKaqnxyH4aO2bGT1z8LUHu0jTuArcC+E/kINfgB9Apv+
	l68IQ4F3SWDWheEgKNlEZwW4cSX0xArZ0Ywt9T3l4Y804YI46qmoIm/t2OVcdQHM3iFLcv7ESvl
	1a7NnK++RZ655ONcWpmRT4q9surQyAqeiTK1jH+B776pZA10rSkaGXP0KOqyDpRmFOjxt3ldCUG
	Mv0XEmfsmY0aH7y7Zchp9YWnUqqOsDzv3P62aC6gxyODrWVM9H/0owIn6csVJYj+UuIvpgjh0JF
	OVxNYZ8oIN4D4KpiQe5FIHV+QVG/oLz51B43PzRmHPL6hNX1NumXasHtWdXkjgVRkkBA6ANTd/u
	IDx5u
X-Received: by 2002:a05:6809:2309:10b0:587:8a9:4654 with SMTP id 5614622812f47-5899d5bec0cmr14746731b6e.63.1798636755624;
        Wed, 30 Dec 2026 05:19:15 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm19120122b6e.10.2026.12.30.05.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:14 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Wells Lu <wellslutw@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH net 3/4] net: sunplus: remove a port whose PHY fails to connect
Date: Wed, 30 Dec 2026 15:18:27 +0200
Message-ID: <20261230131828.532340-4-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131828.532340-1-ag@ffroot.co.za>
References: <20261230131828.532340-1-ag@ffroot.co.za>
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

spl2sw_probe() registers the net devices before it connects their
PHYs, and fails as a whole if any PHY does not connect. It then
unregisters the net devices without disconnecting the PHYs that were
already connected, so the references that phy_attach_direct() took are
leaked. Disconnecting them is not safe either: user space can open an
interface as soon as it is registered, and closing it after its PHY
is gone makes spl2sw_ethernet_stop() call phy_stop() with a NULL
phydev.

Remove only the port whose PHY fails to connect, as the driver already
does for a port without a phy-mode or a phy-handle, and fail the probe
only if no port is left. The other ports stay up and are not touched.

To do this, let spl2sw_phy_connect() connect one net device, and let
probe remove the port on failure. Probe holds rtnl from the first PHY
connection until NAPI is enabled, and spl2sw_ethernet_open() refuses a
port that has no PHY yet. Thus an open that comes before the PHYs
connect fails, and one that comes after sees a port whose PHY and NAPI
are ready. A port that probe removes was never up. This also closes a
window in which an open could unmask the interrupts before NAPI was
added.

Probe still registers the net devices before it connects the PHYs, as
before: connecting first would lose the phydev sysfs links. An open
between the registration and the PHY connection fails with -ENODEV
rather than crashing.

Tested on Tibbo LTPP3G2 and Figment Design HW84 boards.

Fixes: fd3040b9394c ("net: ethernet: Add driver for Sunplus SP7021")
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 drivers/net/ethernet/sunplus/spl2sw_driver.c | 32 +++++++++++++++-----
 drivers/net/ethernet/sunplus/spl2sw_phy.c    | 23 +++++---------
 drivers/net/ethernet/sunplus/spl2sw_phy.h    |  2 +-
 3 files changed, 34 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/sunplus/spl2sw_driver.c b/drivers/net/ethernet/sunplus/spl2sw_driver.c
index abd9c40dec10..e4dc3ef9e549 100644
--- a/drivers/net/ethernet/sunplus/spl2sw_driver.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_driver.c
@@ -10,6 +10,7 @@
 #include <linux/spinlock.h>
 #include <linux/of_net.h>
 #include <linux/reset.h>
+#include <linux/rtnetlink.h>
 #include <linux/clk.h>
 #include <linux/of.h>
 
@@ -30,6 +31,10 @@ static int spl2sw_ethernet_open(struct net_device *ndev)
 
 	netdev_dbg(ndev, "Open port = %x\n", mac->lan_port);
 
+	/* Probe connects the PHY under rtnl, after registering the netdev. */
+	if (!ndev->phydev)
+		return -ENODEV;
+
 	comm->enable |= mac->lan_port;
 
 	spl2sw_mac_hw_start(comm);
@@ -482,12 +487,30 @@ static int spl2sw_probe(struct platform_device *pdev)
 	}
 	of_node_put(eth_ports_np);
 
+	/* Hold rtnl so that no port opens before its PHY and NAPI are ready. */
+	rtnl_lock();
+
+	/* Connect the PHYs. Remove a port whose PHY does not connect. */
+	for (i = 0; i < MAX_NETDEV_NUM; i++) {
+		ndev = comm->ndev[i];
+		if (!ndev || !spl2sw_phy_connect(ndev))
+			continue;
+
+		netdev_err(ndev, "Failed to connect phy, removing the port!\n");
+		mac = netdev_priv(ndev);
+		spl2sw_mac_addr_del(mac);
+		unregister_netdevice(ndev);
+		of_node_put(mac->phy_node);
+		comm->ndev[i] = NULL;
+	}
+
 	/* Find first valid net device. */
 	for (i = 0; i < MAX_NETDEV_NUM; i++) {
 		if (comm->ndev[i])
 			break;
 	}
 	if (i >= MAX_NETDEV_NUM) {
+		rtnl_unlock();
 		dev_err(&pdev->dev, "No valid ethernet port!\n");
 		ret = -ENODEV;
 		goto out_free_mdio;
@@ -496,23 +519,18 @@ static int spl2sw_probe(struct platform_device *pdev)
 	/* Save first valid net device */
 	ndev = comm->ndev[i];
 
-	ret = spl2sw_phy_connect(comm);
-	if (ret) {
-		netdev_err(ndev, "Failed to connect phy!\n");
-		goto out_unregister_dev;
-	}
-
 	/* Add and enable napi. */
 	netif_napi_add(ndev, &comm->rx_napi, spl2sw_rx_poll);
 	napi_enable(&comm->rx_napi);
 	netif_napi_add_tx(ndev, &comm->tx_napi, spl2sw_tx_poll);
 	napi_enable(&comm->tx_napi);
+
+	rtnl_unlock();
 	return 0;
 
 out_put_ports:
 	of_node_put(eth_ports_np);
 
-out_unregister_dev:
 	for (i = 0; i < MAX_NETDEV_NUM; i++) {
 		if (comm->ndev[i]) {
 			mac = netdev_priv(comm->ndev[i]);
diff --git a/drivers/net/ethernet/sunplus/spl2sw_phy.c b/drivers/net/ethernet/sunplus/spl2sw_phy.c
index a4889c52e00e..bb72f19aefe8 100644
--- a/drivers/net/ethernet/sunplus/spl2sw_phy.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_phy.c
@@ -53,25 +53,18 @@ static void spl2sw_mii_link_change(struct net_device *ndev)
 	phy_print_status(phydev);
 }
 
-int spl2sw_phy_connect(struct spl2sw_common *comm)
+int spl2sw_phy_connect(struct net_device *ndev)
 {
+	struct spl2sw_mac *mac = netdev_priv(ndev);
 	struct phy_device *phydev;
-	struct net_device *ndev;
-	struct spl2sw_mac *mac;
-	int i;
 
-	for (i = 0; i < MAX_NETDEV_NUM; i++)
-		if (comm->ndev[i]) {
-			ndev = comm->ndev[i];
-			mac = netdev_priv(ndev);
-			phydev = of_phy_connect(ndev, mac->phy_node, spl2sw_mii_link_change,
-						0, mac->phy_mode);
-			if (!phydev)
-				return -ENODEV;
+	phydev = of_phy_connect(ndev, mac->phy_node, spl2sw_mii_link_change,
+				0, mac->phy_mode);
+	if (!phydev)
+		return -ENODEV;
 
-			phy_support_asym_pause(phydev);
-			phy_attached_info(phydev);
-		}
+	phy_support_asym_pause(phydev);
+	phy_attached_info(phydev);
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/sunplus/spl2sw_phy.h b/drivers/net/ethernet/sunplus/spl2sw_phy.h
index 3d051a2548c8..c500b333b82d 100644
--- a/drivers/net/ethernet/sunplus/spl2sw_phy.h
+++ b/drivers/net/ethernet/sunplus/spl2sw_phy.h
@@ -6,7 +6,7 @@
 #ifndef __SPL2SW_PHY_H__
 #define __SPL2SW_PHY_H__
 
-int  spl2sw_phy_connect(struct spl2sw_common *comm);
+int  spl2sw_phy_connect(struct net_device *ndev);
 void spl2sw_phy_remove(struct spl2sw_common *comm);
 
 #endif
-- 
2.53.0

