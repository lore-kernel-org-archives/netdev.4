Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750547;
	b=q553S4WVj3UoA7lIlnyctHra1k6Bv4iQNmqICsLQqvYHDsvCsuu63XbzBAogX2XHciwt
	 EW7eBEdZ9V5YwKo183ANTyOgiWomzuwy6dtxdUJFAEnWFN7FjIZ2dxNZd1F4pHFMgTd7H
	 M0FW3fcykx4XlEIvT/20Ggn+wqtsC8Zwvx5hE02yPHUWcIZBOqH1f2fWTwuEUyYwkqIHz
	 KT4Jot14H7M1I6MOGTKvRrKCyflCeevRy8r0SMAQWr8nKUlcu3d/BwFh3sZeQCHLE3UPq
	 NvhRYXsb8ixZ7qRQfPUqg9AQdcZ71sotMhdlfRrkt21kplcs+2I/JV2Oj5kzC4weLQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
	b=oPBmqosPDb/7Jx9TUyrb+v6FjriVPUzg69NWvaxeNscvtNWe4vfn5qvkmR0QD7sPo0pq
	 Qg8CAqkp3uBAyHBKCLn+qSs4WFS9edH3AhcW7hSgH60cUbpss6muii+KVbuUBSqw0d7jc
	 grFJCvFXwmiaMC/KFVTC1LDzQRei06MOkBh7QVfTz5A4YB7J1Bpe6L6Ef8eyq56t8vI/T
	 1QpiidzGQUqcG6FKtrUAz7lkbY7ZandpqLHRU0nTL+0jCfG5hG/+CCwBgtn6irO2YQYGq
	 Z4juWQUc1kSiyAMss+ejmcC0OLNevshhWcP9nfk1Omw2PNlWzW/hB23DkV6j4xP7lxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O50P32Wy;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC3960A3811
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC3960A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O50P32Wy
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38acbc73b74so8034595eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750546; x=1799355346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
        b=O50P32WyV7uQce//zNGfwLRHOHsugnfRY1NgfoDrReFOzUal35kna0Y0Tb9IweptQO
         vN2YEP9JekBZPILqUs8y/5OZVNiYLPWJPegnu35Uga3ltAVo+X7SYy8ilP4kkU9pNodg
         0nbyTkWrwjurizeHXGKMFq2mppWdwfqVyYOL3aj1fnOtMO+K+LVjwVlIlXzDDUxh8jOu
         H2DMBoUhCHIvcycs2NTGxi1loGGucxxcYhxLZ6+QAolCiqjQxoeGnbdk3Snc/i/Tnugv
         V6Hsqkw1mV9YQGAAkBY0TBzvfEFpIo8bRNE/LOB2IF3IP9o743YLiPrlnkmIRgezvusy
         gL/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750546; x=1799355346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lbr7J/bZmwdtI8gSQ2pdKPKn+Rc4vfduKqhzutbd4Qk=;
        b=0L9vGXwOTXnfg1FUdbRw1Jw0qnujSZv3kG4Txbmq35w2WmV6rMPeGtMRyl7QMT8grs
         YdJKb162J65AOXpwGbXH9UEBpC6UCfLNfguDJfV8nRqgFQJAIo7i/BtsS4BCw+bMNcxo
         MzcRo4AMSwGHdID3rNsWsfm+Kq+iPfpD1v82ZHFH1K3yV+skEK3nE790j2f2wGLWbAwW
         W5mFeU9zlMGRJC/w1aK+O/IUncILxnUHpOyPX60ics6tTAYtMpC2M3M/mLJtcmnI/TJ9
         0Q9ekmAD1Dx8GWeTpE/2dILY76Pk9I5xvEu8vdIvQzqVdq3kGsvbn25vwdWuRJGJ+qfj
         cNww==
X-Gm-Message-State: AB4q+uF/Qb3njW3pSDulCUU8b3x2lMzsthFzWB8PZZXK5f2s7bTlv1iF
	7tWf+OJhWAmUOhpyYMuQEbdevJ07FM99kcHRKoj6HapebQfdHlLbX/IRg2WRBw==
X-Gm-Gg: AZFdTZcImtk++SRy3rtx34zt9e8Q5wlhY8XgL9F/3h3VoN3YD0Po29Iaa7mKkS05zvy
	+W844/3Cg+U546680JvOzUcMwVv4Pt4VZAY/o4B7EmkLrtLswWCrpSbFpJnrovIQvBqfTT0q4R5
	lMmwsmUW6vnT0xx4mt5YgLcxRqVMKJQ7ondKsjMHce/unHknG092HCaRBJn8XJL3C7PxYf9asaM
	TZHFaQsjdCJVSrtIyGt867wD9IjZjLcz6re5dVfs6CUR0VCMzsFhF6fYGvCpJ2o1KT9khUiOxkE
	V4c30IMdDksydK1YAQMutho2OaETjkkL519W1e5eXVNLfjW3oUbzVKBJCeg4BDbUZRDvBuAfK+9
	oWJN0AyG+LSu9a+FO/Smr0ePBmSailap7xEbFjSim9R4LA3vgi3dXtBOBacxX5zN8XOMfjv7AY/
	POvw/UXo26S5chmWHHzNfqTr5Xqvs2zwZEBGs213bai4JEOAElcOTu1/XqwZd7/BHe1XF78GH4y
	1TuGa3DmHTc4MPYsfJsWG7xadH9VLAaoYTQQx+uTyiglEoMYkI9rJth3lcs+Hxl5yoqnugTYLvn
	cgD3DldHwyT78G7BrTqT3atLZY7FzatEiE1XrGlMO2pbE0oEKnlu
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr32479079eec.5.1798750545845;
        Thu, 31 Dec 2026 12:55:45 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:44 -0800 (PST)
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
Subject: [PATCH net v9 07/15] net: au1000: restore receive filtering before enabling RX
Date: Thu, 31 Dec 2026 12:55:11 -0800
Message-ID: <20261231205519.1376908-8-f.fainelli@gmail.com>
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

MAC initialization overwrites the receive mode, dropping promiscuous and
multicast settings after a watchdog reset without notifying the network
stack. Restore the requested filtering before the control write that
enables RX, avoiding a window with the wrong filter.

Factor receive-mode programming into a helper shared by initialization
and the receive-mode callback. Hold the address-list lock before the
device lock through initialization so the filter snapshot stays current.
Protect callback control-register updates with the device lock as well.

The core can still call the receive-mode callback while IFF_UP is
set on close, after the driver has gated the MAC clock. Check
mac_enabled under the same lock before accessing the control or hash
registers. The next open restores the filter from the address list.

Keep the all-multicast message at debug level. Both initialization
and the subsequent receive-mode callback program the filter on open,
and watchdog recovery also replays it.

Sashiko AI review identified the close race and repeated messages.
A host test reproduced both with simulated registers. OpenAI Codex
assisted with these changes and testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 28 ++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 286be05220f2..f72b4af3aaf3 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -692,6 +692,8 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 	.set_link_ksettings = phy_ethtool_set_link_ksettings,
 };
 
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg);
+
 /* MDIO may already have enabled the MAC. Force a reset on every start. */
 static void au1000_init(struct net_device *dev, bool restart)
 {
@@ -742,6 +744,8 @@ static void au1000_init(struct net_device *dev, bool restart)
 		control |= MAC_FULL_DUPLEX;
 	}
 
+	control = au1000_rx_mode(dev, control);
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
@@ -1049,20 +1053,19 @@ static void au1000_work(struct net_device *dev, unsigned long events)
 	enable_irq(dev->irq);
 }
 
-static void au1000_multicast_list(struct net_device *dev)
+/* Caller holds the address-list lock and aup->lock. */
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg)
 {
 	struct au1000_private *aup = netdev_priv(dev);
-	u32 reg;
 
 	netif_dbg(aup, drv, dev, "%s: flags=%x\n", __func__, dev->flags);
-	reg = readl(&aup->mac->control);
 	if (dev->flags & IFF_PROMISC) {			/* Set promiscuous. */
 		reg |= MAC_PROMISCUOUS;
 	} else if ((dev->flags & IFF_ALLMULTI)  ||
 			   netdev_mc_count(dev) > MULTICAST_FILTER_LIMIT) {
 		reg |= MAC_PASS_ALL_MULTI;
 		reg &= ~MAC_PROMISCUOUS;
-		netdev_info(dev, "Pass all multicast\n");
+		netif_dbg(aup, drv, dev, "Pass all multicast\n");
 	} else {
 		struct netdev_hw_addr *ha;
 		u32 mc_filter[2];	/* Multicast hash filter */
@@ -1076,7 +1079,22 @@ static void au1000_multicast_list(struct net_device *dev)
 		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
-	writel(reg, &aup->mac->control);
+	return reg;
+}
+
+static void au1000_multicast_list(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	u32 reg;
+
+	spin_lock_irqsave(&aup->lock, flags);
+	/* IFF_UP can outlive the MAC clock during close. */
+	if (aup->mac_enabled) {
+		reg = au1000_rx_mode(dev, readl(&aup->mac->control));
+		writel(reg, &aup->mac->control);
+	}
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 static const struct net_device_ops au1000_netdev_ops = {
-- 
2.53.0

