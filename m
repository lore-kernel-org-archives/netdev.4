Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542980;
	b=pO+Grcv+Kl3LmmhYr30+TVcFcK9RJTWFGONhp59YNuujSQyl3UoVsIMhBwaaRnGf0aCf
	 iYT//nMx6cLN/B06rW7TFx0MYBobBYi6AG7bq8fs/E6+i9mIgHuyZ3+GwAFYeD61jPdJd
	 wRkjWwT9VUvpaG3EW2RBCKyCeaahOOZBv4rzECaFZL36oCIGfuFAKoinJehXxeeKfYyr+
	 QfqvdMBWAO2A1jhPZFZ5WuyuAJzvgT7qep+B9h+uzkJ16yFRNvG3Qu4Kv4OloPQ91hhED
	 omznBzwqOWrtJBvsPILefJ+pvawfcNRJdEAf21M0DFXvCNLnQomwNB58yXg3TkbMPrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542980;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l4mfNhStBHo6TiA7dL9CtTBPjAXCY/dz6PcgjydwnEI=;
	b=PJM9MVUDSJRXivYHzQXuyeA56kNTNCALrqQJxE/MdrWf6x8cZKNXLP+jgmMG/mBghEvN
	 3RRmkHgTjvrnT/zLRKMOLmr56GC3QuE/7AQQflWNcu5YkmttpMKyPD1+ZC+/s9Wz0RsV2
	 2wrmR0csXoMJ/3JMd8it3KdVlBKtjaL93DLb3gY3H3va58L0PYBYti4ugpyXr6sWFtfVW
	 QazIIzeTA8j5b33LzXuYviBDNY/f3MQXikWuHwzszeunPNx8DQLPp5hMGyfZxs7gouvQT
	 d5LXt8xDJmWf62GK3X4UEbefQ5T8I3tpXOfWW9nNOdepaDnA3iBEWQdHyhD6U3z6xYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoO5ls6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F507606A333
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoO5ls6s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797542980;
	b=0WNijrQfgfvWoA9HBGPKGsHlTP8R23MTk1sV2flm0cnjWzjujh1wqd+8PvRbgq6OV9Gf
	 0YdoTNStqlOxyc5elwpLoxkoMXUc4bJhFGfFM236uIC4PuYJJlU156v65B/uhCk86mY0G
	 UNpkZiOKkcLVanAAWX/eHmyxNyMJiCS+zjfT3eCIbFhZs2HqHZmu/bV9Hvz4FVVjvP8JI
	 ykEf/pnrcvkq/jCZlYHLRbVfjeWZaiwVtf7xkZYWwLeqXFytAwD+OppsNxrg9T+X2u56Z
	 QGpHCundh5wpeMXEvyVjrCsaEgxVcG2c/HQkuqXibpcRpK0BhoPw80nPIIXH8q5NF8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l4mfNhStBHo6TiA7dL9CtTBPjAXCY/dz6PcgjydwnEI=;
	b=ax6/JqYycicO1P7g2t7mOlv6yn2OLyfoY3kRZsDJU4F1SCxpziU9dcGhBUF+A3sanUFY
	 gpQP+F1xBDX7r3QaVJzJrBZQ5uiR12hv7Ry4L3h+FxibZf+l8Zwp8MLgK0kcN2gqRbHqI
	 m/Dr44yPA0bxhhFJZ45lPzok2r1asz9pQ+KjMIAblOIDaHMo/jnAV4+NmVx/Dk3hSjruw
	 BDqjxeaoLypvpodKgyfvdfAzFIvpiL3D3og6wZoF3iIL2gCF/UGSgNUAJ+I9ojAK8KXU6
	 iS7bpxvnBIq0uaB5U02EkIxkciJ+BnvZraWf1RYfwJ0W7U62jL1N9o97cNGeD+S4Gpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0510B1F000DB;
	Thu, 17 Dec 2026 21:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542980;
	bh=l4mfNhStBHo6TiA7dL9CtTBPjAXCY/dz6PcgjydwnEI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aoO5ls6sqU3Oa0oEfH5rNiwbjJmFpSQ5cZ7upryXt7fALloVNPsSwqrxuxjSj/g4+
	 KeEl1I8bkTLHxJmlSN7Ufek6hQr8cySp7Zw0UbHTGw9RqRJbOukWTP8V+Ubf/QVUnH
	 A614tNOl6IcZfVa5DI4FRF5DwC582dvT9a8iyYmrgbnoK19fIcjoH+rGOQeBXxS7/x
	 0aDyJOto/XFx252U4miPIDdUCuAsdbLCFNtW+zgWUKilu8mnx933QTRdVAZOsDc69Y
	 uuDFhgJ3kr+2U1cEWKLoyEJ6MLjFSN/3xkAAvv0GMKd1CK81KkI3S6sOodXHbif91T
	 QPZGQ1PujCNsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 879C1412BC;
	Thu, 17 Dec 2026 21:29:39 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Thu, 17 Dec 2026 15:29:38 -0600
Subject: [PATCH net 2/3] net: xgene: Unregister the MDIO bus on
 xgene_mdiobus_register() errors
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-kbug-l2876-v1-2-d94a49a35915@illinois.edu>
References: <20261217-kbug-l2876-v1-0-d94a49a35915@illinois.edu>
In-Reply-To: <20261217-kbug-l2876-v1-0-d94a49a35915@illinois.edu>
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>, 
 Keyur Chudgar <keyur@os.amperecomputing.com>, 
 Quan Nguyen <quan@os.amperecomputing.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797542976; l=1381;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=LQP/Ey/iQ8Hq04fIXZAKAPeSpCUzyS0EZI9H/gujzw4=;
 b=CVYvSFqP+nxwXZkrBQnr90OqC7NYHY+3P3ypiPtHLXTZGJYYudr2keW/T+q3H8lfEzxzhdMaF
 qc4Z3D/ZPrMDreragrK1qPl6bN5vYeTrPIuCSJPqGC8fdPDvTTX7Jtd
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

On the non-DT path, xgene_mdiobus_register() returns -EINVAL or -EIO
after mdiobus_register() has succeeded and leaves the bus registered.
xgene_enet_mdio_config() then calls mdiobus_free(), which triggers the
"not in UNREGISTERED state" WARN and leaks the registered bus device.

Unregister the bus before these two returns.

Found by a static analysis tool.

Fixes: de7b5b3d790a ("net: eth: xgene: change APM X-Gene SoC platform ethernet to support ACPI")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/net/ethernet/apm/xgene/xgene_enet_hw.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c b/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
index b943016037de..9b4be36b68b0 100644
--- a/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
+++ b/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
@@ -926,12 +926,16 @@ static int xgene_mdiobus_register(struct xgene_enet_pdata *pdata,
 	ret = device_property_read_u32(dev, "phy-channel", &phy_addr);
 	if (ret)
 		ret = device_property_read_u32(dev, "phy-addr", &phy_addr);
-	if (ret)
+	if (ret) {
+		mdiobus_unregister(mdio);
 		return -EINVAL;
+	}
 
 	phy = xgene_enet_phy_register(mdio, phy_addr);
-	if (!phy)
+	if (!phy) {
+		mdiobus_unregister(mdio);
 		return -EIO;
+	}
 
 	return ret;
 }

-- 
2.56.1


