Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750539;
	b=fXLYzgvzFU6js2QwgMtxmajm17HGBMH/7qiq/1RQEvNZFSf7wQ4GnUw8PqTTBjl6pOJK
	 qYXP+I994HQb1Bsw4gWktvuixm52Krp2KIHWAv5wC3NljX7tEB4w2v7H5GNBLMko0x4S0
	 ElaewAi20zqNj7c/EPTN1fuJTntFpROke0nZMhCtj4MXBncyGobbdPil7BZ/h2XkOE9Ro
	 ax2VyymH42V7taA5+OPLB6uQxIaghLXad+ClhmHgYa4YvtTRyk/iC51EfS5uPHWb24tTJ
	 SCCz/i2ZILNqhfcAbT0I+vD7PJJoWgQAdX5UOlzGAEY9+8+nyYbNh4ZwpcdvSXEHkeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
	b=JMw4s5lRL0T6/K0gghT8KIcldpIayRBY3pAevVEhW4U2vCjZvc4VW1x5dJDhmCiQC5jf
	 IlTo3WSexcdRpHobx+hmhtUU3AdUhlUJHDoVQsFU6Y0sW6J8K+dd3eZCHzy0mOsuz4gVC
	 G9niAkjqKHkdlBBgxu7BtMD3368vOH6Vz2IebQISMTULWGZhkVpyr94gJbQbtccKmLc1R
	 t+gPrjZsEtqqTvOu55LU3W2Fs6PkV/z6dC5dOdoKcdaNVWiPHvAqoUTPKpTnC/coUqXNX
	 Jrw2sss06FlEFGSPyPEct+OJt0MQSPRfojbB335Pd3ewQ+/u6WTIjwWJy9zqD1RY4bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIvJrXsQ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8AB606A68E
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8AB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIvJrXsQ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15662793eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750538; x=1799355338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
        b=DIvJrXsQGN03o69D3hzOPcphMICpll1IRchFRRXT7wZ97z7vNVt8tw9ttffOPo3YHT
         /LuXqV6nJWTCtC37HhSqy8mR3nsKJqu4tknefQK0wkZ+9Lb7Lhx6+qxlUN8GYo7MmT1v
         9KYpOWVn49UqRxSgZzgSPzhImZwybSncVYqzdOJrFDJbgL83yjweDZ4S6ZHjjfORlGtT
         /0iXbMMgyAEeadOdSPiYbYToh8fXJJyWxDKCZ8qGKSyckrrRmL6HFNLxiqVIjihwgJQR
         LtlppbKqCHINPiA8gChHMy/vZeAzCc+BYukF6Gre0tmloWBkm84UCYgr1uW+RxRXhdsM
         kb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750538; x=1799355338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
        b=VvN4UNe9BdRdb68oawum4V5HKL0bSFyRlQO3O4k5fjIS44YVL7AgLncX5/LyF7LN5d
         AS+Am95yYVtbsPC61AeWNDMEuqRYmOB5+dwXq8+uMw/e03gYmJzfXwQvlWdZ3rNRWkws
         TEOI6hvbZ0RUEO+3bDIVoTHhxFD6lw4ceMNjNE4SXgJYlynyuBv6plEWANfVruQIPI1g
         vQQTKTuk72z1FAKhDHEVNUUyZsLFOeCpX16+vqFeWQktRnlJaCL31lLK7BJ2xHfYRMkJ
         LAyxIxHpj2EEWFeCK2q9QjB9s4Pt9bFaTkhlkXWQ6tSRSJaCuPXZHnm9zG3TiZRT41Zt
         IgLQ==
X-Gm-Message-State: AB4q+uFkOz050LotXOTyW9ETQzn0MmNG9A1zGJpPLSZ4u5jB39n+Zh54
	7l6lt+F6FadDPoZKMd4NtUTW0R8N8xV8sjOPncVuG9TlhxISwVT2+Tj2i/afNw==
X-Gm-Gg: AZFdTZfOt91RUh8JRWOMaTpdAYdUkQaOMa9cIJtwK0yGPRkikQFIGwJM7l/g+x0EJbM
	TZeQ017oMw5f6DxksnMtbWxomjYVwkSaH/oOIawTsxlTmqNFXj7+eYCMCC85ZfNBKyEtx4PCfXX
	9eRmehtWWDwC9/tlD36QlByST6vPQFjXYz6eMZt8w2pxicKe1OfpWU+rzuJN+vQjHCj+wCzXSyc
	XFH4sqVHAEaaFxYoKLbjH5i6XRWJ5TIw5Mh0vPnRha0gD0FY1SAv8TKJDD4wJrLa/7ZOd1hRgJn
	e9GHtSsbUwrZuXFJxHqsKWABMmtuIxcGGn0flDAAZ2DBn+buscBZDA4ThHGbQn2P2RnYVMqaRzM
	py85GCmDmeUaMe8JKlSqY+bUrwxnwYEgUBmJ30wrNRWqAx8aqR/rEMFEm9aJpr3ISxhgyLLHHte
	Fw0YcGkHiH9OmIy/P+uVN++wt89uYPujTzHfMzA/jeyL6n4Jc2eldHTnV1WDKkmHufIXu4HbcuJ
	DDNzAos5Ka+kWZ5cW7m2cAMx4WhZJ+kosBQAoXkhfwf6jejYUpZ90nelOA/frggssYcGQOP34KD
	8m6EmqfDgVi+3sk5CaHHXnvX1Gwmvg==
X-Received: by 2002:a05:7300:c8a:b0:38a:b1c1:9bb2 with SMTP id 5a478bee46e88-38b278f580cmr48097689eec.25.1798750538436;
        Thu, 31 Dec 2026 12:55:38 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:36 -0800 (PST)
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
Subject: [PATCH net v9 03/15] net: au1000: disconnect the PHY before freeing the MDIO bus
Date: Thu, 31 Dec 2026 12:55:07 -0800
Message-ID: <20261231205519.1376908-4-f.fainelli@gmail.com>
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

The teardown corrections were identified by Sashiko AI review and
hardware testing, with OpenAI Codex assisting implementation, validation
and commit-message consolidation. Previously validated on MTX-1 with
opened and never-opened removal, rebind and traffic; both removal cases
left the MAC enable register at zero. MIPS build and extracted-function
ASan/UBSan checks passed before this series was consolidated.

Sashiko AI review identified the polling-only attachment path and the
additional probe-unwind case; OpenAI Codex assisted call-path analysis
and commit-message revision. The registration-failure path was reviewed
in source but was not fault-injection tested.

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

