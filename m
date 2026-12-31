Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689567;
	b=LvoNgJAtENgnzUjDmTIeIswAkBQx0jBcVbVjM/ZaJzYlYxMPFXNcSe0sM7toaqe/pjqD
	 JirrTAq4OQEFFQsVGp5zk9tydbdeqY53njjKubuz9CKBUMz0zfJvysT2SB/rJc74NA5HH
	 ffXBkRzCDsmguoncDoIavFJwYoguCn4ob27BoX8Ze4Yb+KTKNrUPIGsOMl3kclFJFDnh/
	 UdLPqAInOY9h7y3A4haR2CQ0KXAeL0qYTBruVTe0vN5Te/UjvzflIsP6A6OxGdcwMYqNx
	 zqiTiKjPiH3kmDnBN2N6jHbgJvVkdPjGUOUqz3YUHor3z9kTrEZIYpGnjsQXaAjRJeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689567;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MqflcuvZPRDaeA9ygvEytdeWdCbF/00+LfYGKBI/KRo=;
	b=u7khfCvM6q9PIywQoxnWhrHuGuOu8cU1gz+zuF4nqMErV5QbZgEiD1s9ilc4yaqj4VT5
	 x+EP9GigBHwy8w/rqH4hxqRBTzSvK8B1DY+SkwUas2YwGki/ZHxe4kZwg2XAGhbABkLuN
	 6mbikaSn3ounMPDREMDbkzUwHIuG3jP8nD6p2qeVOrXod2UuOWPNs1ptsThJLZaRunkga
	 WRq7L9luzf0QZuDwl5X7Wl3LNkQCZInyTqTWbCkGuDdDKzOTzjA+Fkk8vqu6tO/upUDW9
	 ODX1z8uUpnk219r2Dbh4+BK+FveguU//k3FlQtXz/6SStQ/DF4phful0+3goOWXcNrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfX+LTrV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC054606A688
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfX+LTrV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798689566;
	b=OTfAfF2SwZWqhNakchsXyy4hmGs9JlwLgRUYi2bKjux27Z2FC65jxwTK7wB2LVLKdvEc
	 weE++hLZ7no4UdHqMiiXM59PamjBReWU8ljSV9LvKtYwNN2KccQyw8wctib7l0qWMj/ZU
	 GxBLkLWgK3XcUZvKEEECk3+uU+wJ7azBpmRlGeCPMaDqkaiuPvlxu4FqGqRduLp+ZSc6n
	 fJTgUqfi4056xS17QqT6O/MzMU7zqWXKBJii+DpL/WssOxPWRRjqMGYJDJ6GE6Fhk7+s6
	 mNTS6N0g+P41VDO/nbDov2pLwssyxRAv37CGJrrMySwhR9IINzBVaarABZKbKw+yUFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689566;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MqflcuvZPRDaeA9ygvEytdeWdCbF/00+LfYGKBI/KRo=;
	b=mei31MEZsIx+eiPP9hTvmD3y+KFFBEbfbkULZs2Z+tYYMSPonZT/21wNgUs99fNNjAQC
	 CPeuLA1z2zXZlvElBl/uYlNldqnGfHLwbw//8M4d78ol4u1eJxtanrbqI1zS5b+QQutlJ
	 uQwv6cqWGXEsoY8egSFnXVHi0s+Ej3LEhshKHYaYj0prt3iSjVtN7UDHfzzPqChq1MaST
	 4HevAJZUfsdP1CSYr2jrmT3dTUlUxxXSfd6PVxqyiHKekuc4EZD2ywLaEEGHz+LQOqYWG
	 OZBVjPST0Vyy5Cga680AMHFKSzUPZXg/8pluI6zn57ZLXqsukMomU2tJ2M77AN1q2Fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C6BB1F000E4;
	Thu, 31 Dec 2026 03:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798689566;
	bh=MqflcuvZPRDaeA9ygvEytdeWdCbF/00+LfYGKBI/KRo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UfX+LTrVXj0n51iqJjlY8qFE62g/EU17c2jLOSVZkWCi23z7CTSDx8nNcCJqs2WCE
	 YH8/PpcGVTO4fMonwOr/Gnw4dprUoQC0HTeVjoEAeMVgLKXfRWp7K0YmlJu16dPRQh
	 HDC6B6g2sG4kUQIyyAi1AHVNyFtKmU3Y+6Z8nEPPdV+jCBo5HQblhP7b7P1x0Pa7MJ
	 hEq0g6+xxbQvp+xc38JT40c8DwSU8NKZfCleyn7SmBJnunARSg/i0SS5EE40Rzi3DS
	 St6zMRXI6lV+rTCOS19qAAV52parkK/WWtVS4Cqq9F/zA+6zRMtsUR1Hsb1XWn7V4R
	 lpdRnuHUzXpiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F29058D51;
	Thu, 31 Dec 2026 03:59:25 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 21:59:26 -0600
Subject: [PATCH net v3 2/3] net: xgene: Do not leave the MDIO bus
 registered on errors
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
Message-Id: <20261230-kbug-l2876-v3-2-7708486d51db@illinois.edu>
References: <20261230-kbug-l2876-v3-0-7708486d51db@illinois.edu>
In-Reply-To: <20261230-kbug-l2876-v3-0-7708486d51db@illinois.edu>
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>, 
 Keyur Chudgar <keyur@os.amperecomputing.com>, 
 Quan Nguyen <quan@os.amperecomputing.com>, Andrew Lunn <andrew@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798689564; l=1735;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=QuPAmLh9sYDAP6x3aRyhCgzZHk7RwERRutWvugPtvT0=;
 b=p3EmDP540ckhBwse8Wl1nB5+4mz2uRn0zijOuHIkROoaAexPYPoazMMPaIAW8DHQOB6biYYtT
 ddd3h3PCaazC7BNGebtdrDtrLRzsvkc60ACwoVRVTSGzZV0Lo09yCOI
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

Read the PHY address before registering the bus, so that -EINVAL is
returned with nothing to undo. The PHY can only be registered on a
registered bus, so unregister the bus when xgene_enet_phy_register()
fails.

Fixes: de7b5b3d790a ("net: eth: xgene: change APM X-Gene SoC platform ethernet to support ACPI")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/net/ethernet/apm/xgene/xgene_enet_hw.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c b/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
index 2926e1e59941..c078a2498a86 100644
--- a/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
+++ b/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
@@ -918,20 +918,22 @@ static int xgene_mdiobus_register(struct xgene_enet_pdata *pdata,
 	/* Mask out all PHYs from auto probing. */
 	mdio->phy_mask = ~0;
 
-	/* Register the MDIO bus */
-	ret = mdiobus_register(mdio);
-	if (ret)
-		return ret;
-
 	ret = device_property_read_u32(dev, "phy-channel", &phy_addr);
 	if (ret)
 		ret = device_property_read_u32(dev, "phy-addr", &phy_addr);
 	if (ret)
 		return -EINVAL;
 
+	/* Register the MDIO bus */
+	ret = mdiobus_register(mdio);
+	if (ret)
+		return ret;
+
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


