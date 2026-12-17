Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542980;
	b=DTQdWo438U+5Ao8PKio3mMj56kAZsnwwqjFKwNZanwJFlbnLT9cZacFTlw4Rt4xoskDO
	 W/iVNnVYygC6kRWJCCDm+TzvOVbwF9yiGx3wyNTXv+TPz1gStEJH/8wweW85mCC6fm1zR
	 ZnMMGnocti6d1s8Tpsptl08wB9YUESo9z0xNT4finFsFoXaE4irIc4/fI2tfb8u5Xj/Yc
	 OWRTgRgUPT7MTk3Wto0sEDKvn55YDLazo2g32WrH8S/3Dh1+ZjWBPJjXlrl9tOf5KACD1
	 lh0NhOsm3V0yk86J0PRn5zQCegIj30hx/fvSbbPxW997QIrGRx/ClghXW0Pb8tEXv6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542980;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wWY0hS9NEuRNJK0enwmdqwSCxz+fqOeX2i6PbVuV5S8=;
	b=kEW6hB+gHIXlgbcvrbc01oA1cRCzjCmmjdv2vsHnQLyVqS7YxHCr7t0GobVejNrTTUH1
	 9m+79rpddt4jCQsAXn0KhEGTeEM5cUvq31wPswBR0GTYXLal3fQ6nTprWLOGarwUH605M
	 jcD2Zenyp2W+uZ1eF29mrw++qEISmhbIlB6XO+d5hJDbz6JnxOazS1PT/G1oT2Hq3AtLB
	 Nk2I2eJZSMamaNgM5/haoCmRaqK6OcgflkgDLIT5Q2w5Kh4gNi0kNH4MEAs/lESdv+D3U
	 s5AH5kHVLquTN2F4Aa++QppklMx9EEu2H6WSSfAD7+SFhtqDGZynW2PVghDSMdruPeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi0wjNLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC69C606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi0wjNLf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797542980;
	b=v7CkU6brKhftyhyJnloFR/9nojNL0DaaMUeq+57qsLJ7WYryl5jvK3ctHrqoNWFA5W4A
	 w9ajiLc4OB+3Ht28tJUE32eYMxEy3ECZaRctH1uWaGCBmrHjiA4mPhXf9/TexTSCt3ClA
	 tqT7HSh66KKlG2vMmVIddtYXKFJM8opwsGelOm2OrXm9+1VnJ7lxVFUHgvykor5DL8iQe
	 BZBz/VupwKR9pCLuXuDT9g0j04NyFbqzCW81yrMHBVRqXNYqUmGgfT6xuju7ulgoQLNSP
	 FzpDzZwo9mTAqH6nXS3BJVVgZ8u8b33FejGQ2DXRGXFZf1OXnKB30LgB8VeRe9suvCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wWY0hS9NEuRNJK0enwmdqwSCxz+fqOeX2i6PbVuV5S8=;
	b=J7aonlGAIsohWRBgrqZTSM0BESv6MYr9FOhWXGfacC0q+URPeG+pt4+mhd1rJZ8lPjLp
	 na+JSb3KbJ3iAZD8ytpO1PxPJHBfJBWD/zhtQ5f0my2mqVYUd1rSJ11QQ1mRQw5uDOldq
	 g/UjuSrTSTg3T8MZS0LkHWbNINMeYSjHg0se1dnPxR5EqfXB9bCVZckr1VKTTAFlOtS30
	 Yvxl2cAV+rD9y4RjjTX4hb4WLuQwK6chH3txQJKmfR/JwgO1mZ93xEkPkpVmQYiOKnqBu
	 9xNKFQiwImRetV8zUZo75V/v4kpoD+x5KcXvFNpWGDAvq8VhLEMoQ44hA3juZSowSwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C6F11F000DD;
	Thu, 17 Dec 2026 21:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542980;
	bh=wWY0hS9NEuRNJK0enwmdqwSCxz+fqOeX2i6PbVuV5S8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pi0wjNLfnDbXRAmoUItJ2AVJlta5C3siPGEbh0bd+3FvCKlYdjrCr2zTuOcSXC4D/
	 SuWyN8x7m9lYOlNPiwz8vq/kOj1b3Beg5Xwgb+jMqnwt7QzoWItAFayX71jDx52TN+
	 xA18vrV0IMyomqHjgPKBCMmGDT+o0Yc9mB2GBY5mb21fsgsZftn8uHezbvWHE1P+0s
	 V+PdO6D+vUyT64FNjMEFIFUE19qW8jpn/DSNQPmBziTyk3pJMeDUVgHWpHr6Ht7nAW
	 vtbxjluNon5mqhFbZvv8wAd6cHM3Tyiw6E8rwQUdWcY/HfvDVHIKtQB1nHAWWgVsf/
	 nd1Uzqcjj+OQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BCC89412C0;
	Thu, 17 Dec 2026 21:29:39 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Thu, 17 Dec 2026 15:29:39 -0600
Subject: [PATCH net 3/3] net: mdio: xgene: Return NULL when PHY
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
Message-Id: <20261217-kbug-l2876-v1-3-d94a49a35915@illinois.edu>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797542976; l=1284;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=d50kmxtO4SoygAQmd4mt0SpIRgcGo0M6/5oIjglKgNc=;
 b=SiE9bTqXgDHc+Td6j7CY89+04Qvn9nMcaNizJ+YPh52Tg3Y0DKE7N+3KCLog4SP6W7PDN/s6f
 lWpBcvrGyxhBDMyNd477rbm0X1y96Zcs15g8lpPxolwvDreb4tQikHQ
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

Found by a static analysis tool.

Fixes: 43b3cf6634a4 ("drivers: net: phy: xgene: Add MDIO driver")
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


