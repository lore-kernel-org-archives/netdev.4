Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892959;
	b=3wN+Bd/KK70pmKJGNC+4yg8qXlYcERF6n6VBChjGYMKJN3TExp7leROok7KA+cGSaRnY
	 w5qjOe5M9x/H+WGh5maYIZh2jltiOwcYRZkiYEWu2YGFEsTT4zFhBYf8xg7tgasNvxSev
	 RPQpQdIWeFu3mkxZwnBrhme//NObQGu4JAP5loJEujV2HMVx7bKhYfxKmxH+mWno3CfW9
	 nmBq5ItOrZbxE8/xYkPRmecxh2FQrKl6YlQEJ7oRpi4fBlKNKq/BOEeXoOhjPKmXDJb8w
	 Errok6ng8wMwjLqfH6aq1gRJ+Z9zf0w9ILs2DmhPRs27uYPq4wD2f9UnaK3CJwqtl3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892959;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MqflcuvZPRDaeA9ygvEytdeWdCbF/00+LfYGKBI/KRo=;
	b=fW3dwqvG3Xmwcd7bBbBKtDZJluzXRLMyQs3sVyi6DF5CM57ZBQ8EvQh/HyG+nL9a0sVx
	 Y9mWYXeNwoI7MYYef3tJ2W4WjW8QiNnnxPB3XUf/q02I6RPnAdZQPUAdWxalpk4gaI0Ef
	 npBl1KFcU+KF++v9c5b2yTtVttRK3Dr6SSj2XMeeRXoUyjZY9KkorP7z8TSyZEC1wdZrn
	 AbevwIfUaH6CFlKln7uenjb7c39ZIfmecP17zagscLUjlqkM6ZE1FggkwHSJLbvBVHU99
	 zLVQHeuEX2AxaU3DD6xGul+MAN98+HcZjJ4Vd5gXe+kGHXJLy85q8uaVxN8+50rsddA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bptIVq69;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F79606A337
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bptIVq69
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892959;
	b=kYpGPbmNyFYoKapXtnqMUDhKwSwU4abfzThi/pYvbYcGfIRsweJArMNGKc7pr9m+ShIF
	 2Y925fjJlBPCBPa6t2g0Eu9+pdVwxG/Hg1gPjxqulyWStYjZsVZI6EuxoEpW1i4cMjgHC
	 exu+AgpeBxwB5c3krV980nStiSf2KMAAMrN+flvWJPvYgKqq0pC0MBHII3NJ5Y4dQE6jJ
	 jS+2X4fbyvlTX/6XxBouUEUioVNQdPbZfYyqwqMJ8yt5hJwm076NM5svSieQHEp1da4dC
	 Gix83yKmj8ePFZpS4rDrX7FaaaTc7+kSlHQ0BGh7r2LhdkgrlPHcZix1rYdvlHjc+Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892959;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MqflcuvZPRDaeA9ygvEytdeWdCbF/00+LfYGKBI/KRo=;
	b=eYDa3iacZvnyu5lZ66AgmDYMYZ/4NbUHK5lmxwstuT1sEBq2LAxCrWLMw3y5mNyquIfk
	 kJUO851JkMn5xJON5pk3TVE7kY2AF6e8GV42KgtDjXYJSAWBiPP2Abu77hD6zgpD/MxXL
	 dAaapd9DQ7kseZ6o/IwBx7zauYhZattAk4reKetlW+KgBEoAnS1gbm6j+DIKKfbw3+XXg
	 JRFziEqLoO1LpMTHk4iTyPMuFFM89hJSk1nT+j2PfKphDrq7v3W7ny1+Cej7U84YQ7Ll2
	 02OKvM7pTNefjClqN7eBil3zWJuOEHB7WiRdLecQmUqEpAvwLaI7NP+fcr33cvU0tPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90E081F000DC;
	Mon, 21 Dec 2026 22:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892959;
	bh=MqflcuvZPRDaeA9ygvEytdeWdCbF/00+LfYGKBI/KRo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bptIVq69jKL0izW2z35UGWW1l2PSYeLzBTA+sH5x5QSc96OGFU+jTVoA2jT4JuqZO
	 cLaV+fLqbI88fsT3++K2lhb7ppqShd7BaysNSbYCCXwhb3w9gT2KMiEYWR1C5VbF4l
	 i4NDNLm9G/urgx1OXdYfDL4qXy/kh5KV2um0TKcIWV53s9bbnPd1jiumvEzkOcZoEr
	 0fw5NWdwq0XW185YUGibTXO8QaoDA8g05/ArYvRsy71H109aGmzrINXkxmWxPMllFa
	 R8q9kNnbAkQRRsL+6mwhRHHD6WsQZrCDZnCkvVzonZavynvsIAAVLnb49Eq+6qPqUH
	 SBxdvKbkiNmAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22853564E3;
	Mon, 21 Dec 2026 22:42:38 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 21 Dec 2026 16:42:38 -0600
Subject: [PATCH net v2 2/3] net: xgene: Do not leave the MDIO bus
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
Message-Id: <20261221-kbug-l2876-v2-2-1f49adf9b0e9@illinois.edu>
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
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892957; l=1735;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=QuPAmLh9sYDAP6x3aRyhCgzZHk7RwERRutWvugPtvT0=;
 b=8/y+KzngACDgcrrwFnaFkGZ7dEgjUvh9/eWLLOQNZ/Cnb6J5TkQdZ/h8RWcCr50RkcDxMaLTk
 hk8ygpKdP80AjfqEX/7ToT5MrKQ0yjgdF+jPquYJnQUubL1q2+9mIy7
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


