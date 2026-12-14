Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236664;
	b=bs+azq2LX5RRVzvRVB93tdICOxq+u3Zyhl24nM4EDWuaJg1yb5LrM0PVQ/8KIIoQrlsH
	 N+WePBga7RL1m8VvmZReZLGxOzBCb1+B1WDMhrsVphiBSPsJPO7RrJYmpUBmb1nfk0EZI
	 pLfOLp6uFIYUjVl6EyKXqdYVb08Sw9oVW2lyxF8HM4HKLPp3+bclG3HVy3l/nHStl0bAA
	 R7EB90/iVmlkkJ/ADqqnkSMGnu9iVD4j8E4Lw3L8wtKQGkVWNH6j9imV3oyHpcAbJVhWU
	 X4IS8yQG+d4QxO04gGqlvit8YannWdb9vyaRrM5G2oMoWq9slny/jX+L8GXW4fSmI8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
	b=bCyugOgsHLe90o3U+uT0kLq+nBv7Pgu+iOw3pnGCFfDkfcVCmkHo/3jm/Xb10GYsuUw/
	 TFnOdnHbJBOWsVbwazvezdGh/bT4j9WQIFxDEMUJjPuj6e8SDTLKCyoHmMC0mT6f8uo5R
	 JJmmfhkCRwXHsp/QVHLaq8SNdygyL0w9xmYJ4hskTNgaFN8jQ1kIASBXYvRaU+3rQr/ro
	 kAVT8KLGp6PWPNhbPjcYQxdT5eX1RFGDbn2qR4/ZsI7S67b2EMtGVTEAVyvuf3ygQmURr
	 rGJulu5s1KOsrCjRPyrEsKV6J5c1xYhFHGnZO3OTJKDJb3UPPDDrFQWHv/wMbUA/s6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b="F50ZrjP/";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85214606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85214606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=F50ZrjP/
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so24214045e9.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 00:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1797236662; x=1797841462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
        b=F50ZrjP/ca1S2U/0wkVvFQF+VGexHrJ+Xx0Ib6qzFwZmSuX8VbjpZX9VfGUMId2wYv
         c3rIOrVgrbjfMtPVmIhKBGy0ubINnmFJYrTrLAT1SwP1HfljW4DVlU9YLX54VtKstSj8
         qDp8IB+ql4qnD4IXDfSyrQyTsnpwdaZsKK1c0f+SyifGYvjSstPvfBM2n84d91B86B1J
         GQtAXViM8V33mTBUNY/S5OnEWOd7i/q+m05FKvMfxkxv3rP6CQPG+Zthbz2Y5ZPh1qmM
         HTePLcef9iLxfDh2SnhyO1uuaHKWpx2ZXwy9Yw9mBynP/lMXMV2nqnXt1CywNqxMoknd
         93Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236662; x=1797841462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
        b=nOJryF5u/UV3rmQiHSfGthXMNSHkwLgSBJd/kHrGrRaFPPHB+mjKjHMGdBw8scNQaf
         FokpCPZhGvp9F+lojNbg7c71VBPEHnnCOxts6mnLm+jSNPdOB+gpKOznxgHTmUBc3Zwy
         gMxonwdp0sO9GpTuuBgDjsE76Zeq+iXpvw977S5yYYN4eUxa3J2rZKcmut0tG24ItMGb
         z0WeuZFXdoyQs9BkhhtU8QRIQK9x7KQvSMMsn/WFmrM0UxU3iq6BI//h7z+rLsV6SGZd
         4Sonqh7mkInDbNWHWbXPkCWc+klTboGYmGPMqNfmR+aqHN3u46LTZTtfOmSV195sRL0H
         FB1g==
X-Forwarded-Encrypted: i=1; AL+hErH67X7MPVRtgPj2L/AN+Be3T8VFcJE2hcfg6FH7RVIc9ZlQdXUbPOhfPmjthcoOf5eWNopk6h0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/a0UIwZ0bCNwWp2/KzQteUkfj0NmoxJbALhmzojOvEMDBwpsiw
	pCQAIIQFsPXUwhPsM5zsg6vJ+jPfJXHAgGJ9YcPz3D2y9A8lhnDh67dby82cdhSNVzQ=
X-Gm-Gg: AZFdTZcsnCphrL+5dR0h/x7Rj597SBNcT+4MEji03bnzNqs9XLUbJ7YnFgE8jp2FPJd
	+7MBvbZTLmBsb1XVEbAF+4sX1gdeaABAhTXfosQ3X8t8qJY/p2e2J+O9rSY206opCoHQNamiFlb
	Mb5Xr+TLBvxHYzQg6iSUGSPC0t23zXLkfCBFFZcjUsLtVjVV80IZXrcv9fh9II8QyEVh8qusezs
	vH827/jkvusGiMwjWiEWToEt9E1t8DzSt1Oj9RoW5nPPIy/uAU/QF4YXTquQ7gbviz1cRg7tInR
	GjkaoXbApPpWkBuV7KNnALe5CyQOMeQzv1iegmNW2jzquu5uUfkYLgPhYXxEdJl8NGV1gLUNPnT
	hxXniCrtGVc10gKgaDt2WkxEFCknIUTkDN2yGGoM1406vvu67I2BQl88RrTY4RTFb8PTh8ZY2BY
	WLQVQhv7aeqk8wo9zYWXs8dZ5M23wIAfMoISTqKrWfcWOtdQPbXwrfwtHa40eeUQ7uD+Ekl4Jgu
	Nyj3DbOW0wZjRlOAbv6tUZBwRv4YAd55gPaE2MadSBJ0JBm3zXEv1LxVXGCJokwnvJDE110SurG
	79nynONk6c3lICcwK3m99u/07/qvqg5OzdlHyRZpGiPCUgrhz47WWI64lwKSgDVeKtR7Fr2XG23
	SwNPDgiFJF+xs8g==
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr49764025e9.14.1797236661643;
        Mon, 14 Dec 2026 00:24:21 -0800 (PST)
Received: from localtoast.corp.sigma-star.at ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm181754245e9.2.2026.12.14.00.24.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:24:21 -0800 (PST)
From: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
To: paul@pbarker.dev,
	niklas.soderlund@ragnatech.se,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	upstream+netdev@sigma-star.at,
	David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Subject: [PATCH v2] net: ravb: Honor the promiscuous mode state on device re-init
Date: Mon, 14 Dec 2026 09:22:40 +0100
Message-ID: <20261214082240.24812-1-david.oberhollenzer@sigma-star.at>
X-Mailer: git-send-email 2.56.1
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

When the device is initialized via ravb_emac_init, called from
the ndo_open implementation, the ECMR register is initialized
with a configuration that has the promiscuous mode bit cleared.

While this may be desirable for the default case, this device
(re-)initialization is also performed e.g. when changing the MTU
or ring params on a running device. An interface that has been set
into promiscuous mode (e.g because it has been attached to a bridge),
now silently drops out of promiscuous mode, but with the IFF_PROMISC
flag still set (leaving the bridge no longer forwarding frames
correctly).

For ravb_resume(), this has already been fixed by calling
ravb_set_rx_mode() after ravb_open().

By moving that rx-mode call into ravb_emac_init() instead, we can
also fix the configuration change cases.

This was tested on a proprietary board with a Renesas R9A07G044L2 SoC.

Fixes: 3d6b24a2ada3 ("ravb: Update ravb_emac_init_gbeth()")
Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
---
Changes in v2:
 - Move the ravb_set_rx_mode() call into ravb_emac_init() instead
   of fixing all register init variants
 - Document where this was discovered/tested
 - Add a Fixes tag
 - Fix typo in the subject

---
 drivers/net/ethernet/renesas/ravb_main.c | 27 ++++++++++++------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 641ad4054df4..bad456fcc8d0 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -597,6 +597,18 @@ static void ravb_emac_init_rcar_gen4(struct net_device *ndev)
 	ravb_emac_init_rcar(ndev);
 }
 
+/* Update promiscuous bit */
+static void ravb_set_rx_mode(struct net_device *ndev)
+{
+	struct ravb_private *priv = netdev_priv(ndev);
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	ravb_modify(ndev, ECMR, ECMR_PRM,
+		    ndev->flags & IFF_PROMISC ? ECMR_PRM : 0);
+	spin_unlock_irqrestore(&priv->lock, flags);
+}
+
 /* E-MAC init function */
 static void ravb_emac_init(struct net_device *ndev)
 {
@@ -604,6 +616,8 @@ static void ravb_emac_init(struct net_device *ndev)
 	const struct ravb_hw_info *info = priv->info;
 
 	info->emac_init(ndev);
+
+	ravb_set_rx_mode(ndev);
 }
 
 static int ravb_dmac_init_gbeth(struct net_device *ndev)
@@ -2322,18 +2336,6 @@ static struct net_device_stats *ravb_get_stats(struct net_device *ndev)
 	return nstats;
 }
 
-/* Update promiscuous bit */
-static void ravb_set_rx_mode(struct net_device *ndev)
-{
-	struct ravb_private *priv = netdev_priv(ndev);
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->lock, flags);
-	ravb_modify(ndev, ECMR, ECMR_PRM,
-		    ndev->flags & IFF_PROMISC ? ECMR_PRM : 0);
-	spin_unlock_irqrestore(&priv->lock, flags);
-}
-
 /* Device close function for Ethernet AVB */
 static int ravb_close(struct net_device *ndev)
 {
@@ -3278,7 +3280,6 @@ static int ravb_resume(struct device *dev)
 	if (ret < 0)
 		goto out_rpm_put;
 
-	ravb_set_rx_mode(ndev);
 	netif_device_attach(ndev);
 
 	return 0;
-- 
2.51.0

