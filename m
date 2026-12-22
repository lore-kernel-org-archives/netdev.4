Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961544;
	b=NMdRLLtQdqaWONhz9DIrcycAqv/xZHEHLBPLI1T0xqjpJJnzkwmHODMdNyY8MXt5cyuT
	 VDP1YP8XRQzNctbLqBKKzLvn1qpgd2e77NVxIDPHmqzA74Zm57E3hsnGW4yeqlWDXhzol
	 7eg2gkJgAvgdWJuXFuyqQJmrggzCmjhF9YPZLsdE1KGqlEfnKZb3BiDcui/1C4l27LyTS
	 NVnKTo2FP80cfJtXKVu77GHKXpMoLSqkPYz5jAGzH6cfGCGl9LqYiKGX0gTEZoJ1VBMQ8
	 LIoiQ06UC/g7MaanPeZ6uSYIU4rIITXiF9/DpDgaL3u6w3LIDw1Dc+ExgKBt6jidK1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
	b=QQXoXjNwu/PSJNWsCeG0qVDv2dX/Y47AAD1BE9mzuh/L/oBZkE98ojh3kYHtLipyo5iM
	 KBZj7/zIDIA1DtoErKgoqm5ncM9iWCfJoWnTsN1CMUX2R8X19OSxbv5pk94CuCd5S7jDg
	 0somDOkTSXuiln9ieryjpxMv4G0FGMG07S38IEAuy9Ie4PJXFPHXu6BE/SR37c8RNhbp2
	 UxnWvLLanAa2GWVZCG/ApYC/1vK6eqBoUK4FgxoFBxUWXh+H81M9ke1l1qCqYQ4eCSC3B
	 XZ3EhzuFvtz/WDrEd66RdK99y3tXs8wf5R3tJWDQRbsdD1as16QQkT+pHWSE7UZOH/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnKF3tz9;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A0E606A33C
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A0E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnKF3tz9
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1425541c88.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961543; x=1798566343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=nnKF3tz9dzmEXbv52+R4UkuQeABu2UpYE3GMNLmEWmuDLQRCS4FAQ/XcEsPzoUUElv
         wXk2vCyH1Z4mjqHgIVtNVuAWFZboms/FsybMqgwaFO4El07hNwTSGlD5fo/04+sNVqXq
         oPb2j2jnvjhFqq/oLLRqVemXIdX3ZmBt8OyyBDQlWgLzBCj3Nqz+hGQEv7ge8+vPla0p
         t5Dp2+zrQK9ElPfQE9nrFslMnXeDexElfsKuWjVJwboztRic0ffHJ6UV9O2EACKPVbWW
         qTAHysQM38IUudGKFCZOeweTFSRbdwsXYOUBZT7G2fI1mGc5KTWKlALlhrNdl3LkJl2s
         cfHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961543; x=1798566343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=RKH+m5pmkFsX+5ZNEQT9xOJrub2ZxefKUNWlulUZVFgVCaoTcPvJLBJdsXlHDfg/WC
         IXQkN/MdVHaVqgeuNyS4Il2xfctNk83/Yju3e6J23guH4MqI0s/st1P1ykbqk/R8IMkE
         0/p13UiyasH9mops7HbdMm81t3VfkcanLq1q01J7srzhsYnOlSf/j9E2vMoFO5aF4Y1z
         Zma6PlpQIxal6OR6EJu6rOSQ2V8bGopl7Xz9nvVFdskIA8IbnQysONI/qy8YMviwCxbG
         HkSpVOh3ILlEoDptZ+hmMzSgJSHQDwq9lQclClvzEN8pQF60iyMomrR/cZf53lVT0hsZ
         kknA==
X-Gm-Message-State: AB4q+uFe4w/EvDP3PcI+Y678G/OW6iqw2s6hoK0fk988NATbaVgy+EAM
	zilF1U282s2zFFOoQgRDuLK8AaSd8kDLKo9ZUQfTJIni0c0l4KwIaSUH5Go9UQ==
X-Gm-Gg: AZFdTZfeVTdogZvSLUcXZokWVSH8x3fdP0L+iazU4fC7iA1VCieXaEgk1XBhzbpxDTm
	1Vz5W1GMPPenx3M0sPWp6VMUNIt2Dq+X34ghz2EJzUJfMBh72kalcvu0WRXPLapiJDdH40jT5vi
	dhkHQluiqfLcp4MDy/cW1jl9/IJbVPKGCmnZWwjW7FeaVfwE461dO/8vzLH2Kr42B4MT7M9iIBS
	lkWIAMDhuErcqhaFMjkQEulYHjXXK2Q8gc18CcJs1DNLi/26xvSZnPJnogXTLmaPHLdUA0VYsoS
	i81ypi+lFbnxzaqZxVubWFOVp3xba0beETvmZn025MWH2iQDR0FsyQ/ENw7J1yv96Hrv0cA9dv1
	CyeQoRU31muX2PiwD1+IivIdCWpHiqOujBPb0T22GEHyqUR/UWM0FlYhLufeM4D4WnjJOW0A6SF
	2OOAmJD+Z9GAykfj0koJSCob+zb655cXX8LGcfbJcFLlr67JQsH6lyG2ltRcM+MBkpzB5XT86oC
	3TCQBuLQ8Bxcwk25PjAPYJFBQbjsXHTAbvF3TnJcU726TLOTLZ3ySQmlJkDEXehQbrfcuQ5BAHp
	yHQiLrVSvfRLqUJ5RRt2rgP1h4JA7A==
X-Received: by 2002:a05:7022:29c:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1c9b8f0d56dmr2512949c88.16.1797961543130;
        Tue, 22 Dec 2026 09:45:43 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:38 -0800 (PST)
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
Subject: [PATCH net v8 03/12] net: au1000: disconnect the PHY before freeing the MDIO bus
Date: Tue, 22 Dec 2026 09:41:24 -0800
Message-ID: <20261222174133.2885567-4-f.fainelli@gmail.com>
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

