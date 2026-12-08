Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691899;
	b=RYqBxaM67MPW0erLAhot8fBnPycARirxdiG2JuUKJnu2L9woLwL74x26T1rT0oOPewkf
	 xVvf13ixo/EiaibU5hngSp10X7+WSAvol3/r3l4W3rZ5cCPmGzNnWIye/Bp3U2qOJFEU4
	 9W2ROTEfMyi42PsvUGEbzf2rzZbTXZNtE0YHVvgtM6jSBT30AFWvehj4EE7Lxn5Jh6mC5
	 Zs1FjzkFgpXWhV9wEjUhYsPRFbQhGMvm/8fLzD/bQ3E0RxIXfwY/F6Yf4UNbLZVLhDTaq
	 oR9B9/kFyVHuPGLQ0A7lYT5O30E19VqQSgVFq/udXYh4+o+S0HI7+Mp7YwUH0AXvH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
	b=PnchZ7k+OE6Wkry/UGend5tUrcUFC+bquBET9Kc7/54KJH0HIhULQIjbi9i/HceL6eCQ
	 ICRWOLSRKjmya41wgMSPe3C+hT5HG6IVPoY/PcD5pnEcsxCNYOh/473EEZar2Hqhb2nFR
	 Z1ATw2vtghMEJHoIPKcNqS796sy+6b5A3heMlR1m6TooYVyIEYKQBbWIYZXChftnMGBtN
	 5cdCovrISmSWAC9tbf+7zsd5BdBG3iBCOl71fRrgMi5rP5A/mG/tJM43/YkaKl6Bf4Ztg
	 kEW9WWFjAPtk9KlUTQmRMIR3cHy6UIYqBPoCtAbb3VrJwt9JbQxwJSm5zvs3SDvShFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0lhEnA/Z";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2629606A681
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2629606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0lhEnA/Z
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so5524327eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691898; x=1797296698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=0lhEnA/ZJL2pxeIVx1jhonDD8naYkihymEboklan/cH1uyvDaHILucULSwhsbVLN7d
         vJkUZc/Tru3n4fxyBNdpV/5HRPy1pxzs1Q5xOfTsGWSx+9zpGEjydbHA6B9KTWcJeuCi
         WGkWMFCn8FfI74H7uh7PJ4WkILco2NUpZKcnRBbJmHF0uSPRDzGwGXqDmeXCdJL6agGQ
         JdBnBp0AU2eTHU2yhMwWythEpYByRthrsNUH+uPmpmST9SVKULz5ix1areB+CqN1HTMv
         /OjstOOL6hBGBZI76GAocBJNWRiwVPQu1rwnefbysMAZQnit9EQcEXKJ1jywvqDjWV4Y
         p6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691898; x=1797296698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=s1sVXEpwtD7CV+dGMUWxlektgLJDPCbPEyGLKNECoFApCt45rxuUicyAgk+d2OfzWf
         7XuIvJFJk7rUuA8/h5S0J48F7I1h4UvZhzO+yNQ5LGDanu9wES2iu+eVRomoXFK61zfd
         JvijcodWBpzvXCSN3ZyKN6d0aNJ0Jy+TsiK1k0ANnZSu7OrFgB6dZfpZ6cSy8NM/5cKK
         tBe6f+g/x1WG77irWFA2KqRLt4yjq7y4X+v7MtYcGXpuNLXJtU719Lzg4W7oAiejbIZn
         s7IxmYbyB87rxf6udnhGtDzPqlqRAM2CFAe1WqFG+YFTBteciOc0bKcW+ZbAXSCLpt63
         Nrhw==
X-Gm-Message-State: AB4q+uGmrucS7hL1qDk23ogO+EwLgH7O2O1kqSBsECdrrB6v2cd+e10p
	3c3R165cffTYpsJYEjp0e0HEzaeZZIv7zb/rJ6iRKUTD396izbfloGTsQmLuvA==
X-Gm-Gg: AZFdTZeiWGBF5D28k9YCPK/vVbRIXqr8SIIuVSQjWHX8gXj08GbXwGFOGDsRK6/SnZE
	/xqJo5hx4sZPb8eZRlPNzVJBJ4o27c6vuk/dKtKP1oaV7yYUWmh4e+25YXg77/gtV1gzmjAZcoM
	s+9q4jHKY3gk37DOB425s0S4/o3vb+0nrQNQUZSHtj+ZRe7zsHMzSx8YPWT9NPKw1eOnYmV1PUl
	jixNq6rVUz/V230WL0mDZhq5ukMy6/heyINtA8EmondFM/EciTTFuMxeQQqIAHocbqJojCiFroZ
	moGCHwZUwy65W5oVx7ex2triiBOMDZSQH8yjpG5IF3t4ELLmZDrDBUJZvpdtnq7NaPSKFvRdSnp
	xX4uTuIxXE2acxtT7VHqd1U5OlIvmo15NZIHN8U357tCy3MxEeC81C2fLRGtApyDmIW9bsom9Uz
	JPyQ1Hs29KdhUIr7a5KxdDgfxt8S/cMDO5isx0wr5hUmF6vRRoUKeRZHuKkONUa5lWdwz7UnEvv
	Ihk64jRwVKrUynI0PR2F2YXyGGvEu3OKwRK18SukIH9f60xV/dwnIgfLJN/5ltvwrq60MChloR3
	Xi5a84M/l4uQBpz6YIyEOucgG9vLNg==
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr7581280eec.18.1796691897657;
        Mon, 07 Dec 2026 17:04:57 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:56 -0800 (PST)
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
Subject: [PATCH net v6 03/10] net: au1000: disconnect the PHY before freeing the MDIO bus
Date: Mon,  7 Dec 2026 17:04:41 -0800
Message-ID: <20261208010448.2916600-4-f.fainelli@gmail.com>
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

Balance phy_connect() on probe failure and removal. Otherwise device
and module references taken during PHY attachment leak, and the PHY
retains an attached_dev pointer to the freed netdev. The attachment path
uses PHY polling, so there is no PHY interrupt to release. Disconnect
before unregistering the bus while its MDIO callbacks and MAC registers
remain usable.

PHY teardown can re-enable the MAC for MDIO even if the interface was
never opened. Reset the MAC after PHY and MDIO bus teardown, before
releasing descriptors and register mappings. Skip MAC control accesses
when mac_enabled is clear, since stopping an already clock-gated MAC
hangs MTX-1. This guard also covers the existing probe failure path:
au1000_probe() resets and gates the MAC before register_netdev(), and
registration failure reaches another reset in err_out. If no intervening
MDIO access has re-enabled the MAC, that second reset must not touch its
control register. Always clear the DMA descriptor control bits and TX
state.

Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 58bc8e1b539d..7063f9e5bc7c 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -584,14 +584,17 @@ static void au1000_reset_mac_unlocked(struct net_device *dev)
 	struct au1000_private *const aup = netdev_priv(dev);
 	int i;
 
-	au1000_hard_stop(dev);
+	if (aup->mac_enabled) {
+		au1000_hard_stop(dev);
 
-	writel(MAC_EN_CLOCK_ENABLE, aup->enable);
-	wmb(); /* drain writebuffer */
-	mdelay(2);
-	writel(0, aup->enable);
-	wmb(); /* drain writebuffer */
-	mdelay(2);
+		writel(MAC_EN_CLOCK_ENABLE, aup->enable);
+		wmb(); /* drain writebuffer */
+		mdelay(2);
+		writel(0, aup->enable);
+		wmb(); /* drain writebuffer */
+		mdelay(2);
+		aup->mac_enabled = 0;
+	}
 
 	aup->tx_full = 0;
 	for (i = 0; i < NUM_RX_DMA; i++) {
@@ -603,8 +606,6 @@ static void au1000_reset_mac_unlocked(struct net_device *dev)
 		aup->tx_dma_ring[i]->buff_stat &= ~0xf;
 	}
 
-	aup->mac_enabled = 0;
-
 }
 
 static void au1000_reset_mac(struct net_device *dev)
@@ -1287,6 +1288,8 @@ static int au1000_probe(struct platform_device *pdev)
 	return 0;
 
 err_out:
+	if (dev->phydev)
+		phy_disconnect(dev->phydev);
 	if (aup->mii_bus)
 		mdiobus_unregister(aup->mii_bus);
 
@@ -1334,9 +1337,14 @@ static void au1000_remove(struct platform_device *pdev)
 	struct resource *base, *macen;
 
 	unregister_netdev(dev);
+	if (dev->phydev)
+		phy_disconnect(dev->phydev);
 	mdiobus_unregister(aup->mii_bus);
 	mdiobus_free(aup->mii_bus);
 
+	/* PHY teardown may have re-enabled the MAC for MDIO accesses. */
+	au1000_reset_mac(dev);
+
 	for (i = 0; i < NUM_RX_DMA; i++)
 		if (aup->rx_db_inuse[i])
 			au1000_ReleaseDB(aup, aup->rx_db_inuse[i]);
-- 
2.53.0

