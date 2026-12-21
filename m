Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892959;
	b=g8xboz4z3geNwEHdX72olfoTI6NppvEDEDEED0vMgjr989BzyQhgp4dmlz29yZ2LT+t/
	 nG8jW8wv2klI5I7d8YTrjeC0XbaDkJuLZFJYRckO7BJUCBG/LhPpsH64KfRHcGegBrBDE
	 KyeriUQkJKpz1+Kg8ElAIsYcTC3CM9jrPFAcEDX5BQsyZCjFl+gzrwWgANv/bz5jmmvnC
	 0ezJS1xH1hQSkMJfnYSUdU6irVsE3etveeJCbR5gNhCEZUYCnHaHT3x/IrfFKaBbCcXDb
	 LSHI1ZJr+a4BxUyMwYTsLTwQcLJZpz0mynIJMwuwytV5JioOlr7PX2gAFAX3b2H4qZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892959;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dHa59t2oZ48J5DKhZM7Uo5uoUotxU2OzcKyPj1w7Yk0=;
	b=g2kV8L472L549wm6auN/0LQM4DE7yiBslRrpw89DQkCl8Danl+7w3wqdfGWuvUAMJXCK
	 ShtnRn/CF2G79zxR6vIynBYtSbFvTH6sIoquSMRYBf4vAMCM1eJ++bAgxdR8bwzKJRtQO
	 /08iqbzbflEETp7xi4mOoWshntVRBbgMKi8APqmuzyRR78USxr9coi8gW8Fdv64vdwqfG
	 EtxaEunond7t47nZNJACa46GarNjz0Vx8WKPq7ty5E5/PBIt6KZ+r3n+6KfODzTIqSoFV
	 wXdquLenRgnnDjoiIfUra+rJP8O023NVb3k9iBW090TV86gcri32fZTX4ALhtTiHv9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF4YPLKh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDD8606A33D
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF4YPLKh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892959;
	b=ehzOB60yQdTiNTpGh3HJPYir7HYgplGQTNs6ajRV5ETTAsmsGGdkNyE9pm0+XIPhv33D
	 /I94fhzMxPuH+VxBmgaPAvOOYklGLO0IqDpRmbzBbpk5f350DkPqkjl9Dh0pL1m2zb7BZ
	 wQLk1DX3bfprINVwPZ/JeDgpjjVCxactk1RWYsiV6/BttyOKSEn2I4vHTllqQPG0JP5El
	 fo5ZEn68s2/uDyEdnaxiGET/tv5IkiPEqHsWDSmuNVZXA1UQAQvSiA5U4dYscT0poDsAY
	 045GD2m49Oh/FEMu/K6JSqUCz57axdAI3SLMDT2MQa4R0PAdgtA1eq6/c8272pv0E1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892959;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dHa59t2oZ48J5DKhZM7Uo5uoUotxU2OzcKyPj1w7Yk0=;
	b=khprvuBck8dMGZ8nopQ5U1JctXhF+3QJseavw1dP/BdTsXy+EEYSOuhO1R3rCwuxCiKs
	 3GmRBcJGSjLQeBm9IFxCJBri3+nMBH+TzYnzkqZGGZP4Pmco6QDuzvHer4QxSo/4b0D3P
	 7ERiGdcS+BZDjHYfOblzwuszFrUNxICt/ew61FwXQYy4E1zRBmgk3fSg/E/IvWaN3MT3r
	 YQlEuAfLigGBbYLktdofoveAmZN2P/NLt73dXt6Sc1LpEjf2DGUeOy5YzC9Lt34UkhjlN
	 1NQX0VYPBmiH6x0eC710dZrFeEUMawaQxD3MPKd8xcBGfBCn+xfmsRI4IztNKm/4nOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1A4B1F000DD;
	Mon, 21 Dec 2026 22:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892959;
	bh=dHa59t2oZ48J5DKhZM7Uo5uoUotxU2OzcKyPj1w7Yk0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eF4YPLKhTFIJxqEhkwJ91F6GusRjJXltYv8NdgzLzGDT04pkUQihQoW8eHaiIyv09
	 Cw45y5p8dldumBbBx9xUKLVsjdR99QsoNn/kR4G4Hwj5wAZa0pEqrxjhUJQsokwUs3
	 zy9dlmNIaWxsm4q3r88VF2y7e247kCKS0rXE7DOZ4LI7V0IEE2ZvS2RrG1cMsMNClO
	 ZanlS7vmEDVIoTOUzV3OdEqRunpuUl+zQ68WEo9j4Th9gpBVVadt8WDNWD8cuVK3s3
	 X8jeKw+RQ/DRlfk9C8NvAiotpblEP68Xx+IelI/FUaUJOcjPZ12PQewLsv9wjqTKGg
	 i1ef6IksVcBvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E731564E7;
	Mon, 21 Dec 2026 22:42:38 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 21 Dec 2026 16:42:39 -0600
Subject: [PATCH net v2 3/3] net: mdio: xgene: Return NULL when PHY
 registration fails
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
Message-Id: <20261221-kbug-l2876-v2-3-1f49adf9b0e9@illinois.edu>
References: <20261221-kbug-l2876-v2-0-1f49adf9b0e9@illinois.edu>
In-Reply-To: <20261221-kbug-l2876-v2-0-1f49adf9b0e9@illinois.edu>
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>, 
 Keyur Chudgar <keyur@os.amperecomputing.com>, 
 Quan Nguyen <quan@os.amperecomputing.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
 Andrew Lunn <andrew@lunn.ch>, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892957; l=1291;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=kTDVuL2o21EkMm0KdbV3i5rizAnIZwfo9qrsg3B5264=;
 b=JuqplXP3GexUwRGLak23LXXbgJr+wV3O0u5Nrx1ebCm8PPQFngHfBNJwbwEGkYcVh+N4oDU9F
 l+Mj3XieQ/UDd06A/qhkUmIHeMeJQVuLqFNfeUZxPmdRFyWN7TPIc32
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

xgene_enet_phy_register() frees the PHY device when
phy_device_register() fails but still returns the pointer. The ACPI
path stores it in adev->driver_data, and xgene_enet_phy_connect()
later passes the freed phy_device to phy_connect_direct(), a
use-after-free. xgene_mdiobus_register() takes the non-NULL return as
success.

Return NULL after freeing the device. xgene_mdiobus_register() and
xgene_enet_phy_connect(), which reads the pointer back from
adev->driver_data, both treat NULL as a failure.

Fixes: 43b3cf6634a4 ("drivers: net: phy: xgene: Add MDIO driver")
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/net/mdio/mdio-xgene.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/mdio/mdio-xgene.c b/drivers/net/mdio/mdio-xgene.c
index 78475749a625..070c5ef36cb5 100644
--- a/drivers/net/mdio/mdio-xgene.c
+++ b/drivers/net/mdio/mdio-xgene.c
@@ -268,8 +268,10 @@ struct phy_device *xgene_enet_phy_register(struct mii_bus *bus, int phy_addr)
 	if (!phy_dev || IS_ERR(phy_dev))
 		return NULL;
 
-	if (phy_device_register(phy_dev))
+	if (phy_device_register(phy_dev)) {
 		phy_device_free(phy_dev);
+		return NULL;
+	}
 
 	return phy_dev;
 }

-- 
2.56.1


