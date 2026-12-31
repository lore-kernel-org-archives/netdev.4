Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689567;
	b=Bzjy7lhsyqFyrO14Wclw92IEq+LDsQSJz1URvZxniYHDmV1upn9d+mILlYNOE9z5OX26
	 l/4jeg20SV4h7/bRuNChNjgBLVIVGpGLXZkAWxrQVb4Te2cIBgr6TlsOun3gqWrShwn9o
	 GxrZEjgS0wcSwwDWzchwKaVWRWi2kFEqhTIJg8TWudfeUsNku9qlo5GsE5wQF9ShVc33G
	 AIqrj2MPl1NbymDx9pXWUXeGs0jgbw1KiHTYjzWVWYXo24jp8hew4npP+qZdwbUsVVfN2
	 wE/mBkiq8cQ300hF2uiNrfboN6zYzqH0AbcZuu97Nb471rXIxPw4fuVYbPr7aC6F4uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689567;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2hwZwGJQB56tUEyf5PxOIig4ivTSICM9+lpJEQUDnSw=;
	b=YgoxSvfAmCJk2e1j1uKTO3HqeUA1LJAMItMXZj6+hQVeVW6Y1ZxMKnC0HOcda5/RdGYX
	 4B2bSPY8VDKr5Gp/aN2wxJBzycV/CqnQkp6TtHXTWegZXpcALA6dfabQggPwvradkxNoX
	 SAvQuIiNx3mxX24kLSQ+gtxsZp51BOB/RPueftMZq6Wt+gpB8R1SpmiPF1ASUx5Sbb7FP
	 hSfelwqllygBuRi8VBkewMyxBdEH92qqw5xo9Hb1l/cIh4JsoxVsU2YxebJM2MYMPQcbL
	 26L/8sj+Jt+SjINr7rpQcGbCWuWnG0n/wjnwnxGAeOid2bVEXj7fdIC+UhhG2Ft24gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb+cvmKQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B35606A68B
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb+cvmKQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798689566;
	b=XUIc3eotARcZI9neS+uV1Xa5Q4aRPqX3z8ZSPD2SE1P6/1x/R3/Zg01CkMOujkN8WPD7
	 IQmFm5GydVeIsocXdGCYTrfzxycR0xNCrYNtO2mYj/NJVEPeEpvZB5RJe4s1ROy5yv/CL
	 Fqk0v2iOZ4kWYVVZQ36qBAGeUT5KG2XciPjFoNa5bfEkytv5SsFA13g6G+svZWpMGkgj2
	 KBmseirqcnx3pOv10Kn3TdtU5F5uJY4c1Hkq4yMPkgynNVyj9c4dUYjowtH4sX+7CYRfJ
	 9i7jlnpSAF9SHvxyDahksQup+X2nj66i//635p9pb09uLw+eOBe6Otmsyli4J1DggKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689566;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2hwZwGJQB56tUEyf5PxOIig4ivTSICM9+lpJEQUDnSw=;
	b=oMxpxy4LNIAHW/46FXA/Rek280dUGlYwJFYIo4G9cVcPl0aU+5HgUuCoJzMKIe5vVadR
	 bK/xUaG0y/ph2M6ccMXvl+LiBtX8Nikn7H0+tJyLcOc1IfKZImxaWmMFsiM34bQKv8zSf
	 i3PbiGadEQI4pzlXhW6EaCQ85blRJGZR3CzVEAC9UubKZnFrkZbwmx7OBEH5YH6doSC+Z
	 AoI06dDxJ6ZqCZB6C92OTdsRp+NKZIwQcCtyl2ljQhVxFq9thOtpQDNXcfkTv1qwQGVsS
	 pyQZuJ3s3YW1ENpGj6qZGyJfTkwp1i3mon3J59txmUtpw1UdiRx6CacVW1876rYTRVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CFD891F000DE;
	Thu, 31 Dec 2026 03:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798689566;
	bh=2hwZwGJQB56tUEyf5PxOIig4ivTSICM9+lpJEQUDnSw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cb+cvmKQ0QWRq8JRVw2+iF0UkMJRhj8Kufms9Ndbvd51dLpNX7p4RtJFbvqrcL37I
	 aqb1C3451BT6NI0UlRCA8xLSRvTNd9ty9pqZG40dhwo0fWDMLysmoN/pN7vvDQvr5i
	 V5DuFJHvQolFGwXR/9/tN/K6qUqdSdwPExeQLdCoJW1lFv6zpvXmhNFuWvS9xCPIVA
	 iOPaaZ1KxIJTUO5FkZfIc4aYWjzgZoa95dfJ5xnlpV7yZSC+TTCUChd5fSjaG3tw3V
	 7qj8Ijp0SEaYZrbf6ILceSzkusb5o0uWsqtYxrjEDwAKN+VRkw8tQOiYTVW2PpfNoX
	 tkEbueJ8h1wAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FCA558D4D;
	Thu, 31 Dec 2026 03:59:25 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 21:59:25 -0600
Subject: [PATCH net v3 1/3] net: xgene: Remove the MDIO bus in probe only
 after it was set up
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
Message-Id: <20261230-kbug-l2876-v3-1-7708486d51db@illinois.edu>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798689564; l=1747;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=c74lh20nTtSzBVpWKSfnQtrVtX1yj+JbPd82E15pmQ4=;
 b=yf09uYIlkTv7p0KKoNCCXUGZ/2lGDM4tNiJ51XO01KbCGBjH2X9C47krAfHX2kokdyyFsu+KD
 UUKTQYKtwaUCen/cilCgr7pUrh0JFLHWkJaG62d+qlrxODNTczPqz1a
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

The error path of xgene_enet_probe() calls xgene_enet_mdio_remove()
for an RGMII port without the MDIO driver also when
xgene_enet_init_hw() or xgene_enet_mdio_config() failed. In both
cases pdata->mdio_bus is NULL and mdiobus_unregister() dereferences
it.

Call xgene_enet_mdio_remove() only for the failures that follow a
successful xgene_enet_mdio_config().

Found by a static analysis tool.

Fixes: 183db4812794 ("drivers: net: xgene: Correct probe sequence handling")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/net/ethernet/apm/xgene/xgene_enet_main.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
index 0e3be3a7d6e1..8ffa46fd3eb4 100644
--- a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
+++ b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
@@ -2080,7 +2080,7 @@ static int xgene_enet_probe(struct platform_device *pdev)
 			INIT_DELAYED_WORK(&pdata->link_work, link_state);
 
 		if (ret)
-			goto err1;
+			goto err_rings;
 	}
 
 	spin_lock_init(&pdata->stats_lock);
@@ -2103,13 +2103,16 @@ static int xgene_enet_probe(struct platform_device *pdev)
 	 * the effects of xgene_enet_napi_add()'s calls to netif_napi_add().
 	 */
 
+	if (!pdata->mdio_driver &&
+	    phy_interface_mode_is_rgmii(pdata->phy_mode))
+		xgene_enet_mdio_remove(pdata);
+
+err_rings:
 	xgene_enet_delete_desc_rings(pdata);
 
 err2:
 	if (pdata->mdio_driver)
 		xgene_enet_phy_disconnect(pdata);
-	else if (phy_interface_mode_is_rgmii(pdata->phy_mode))
-		xgene_enet_mdio_remove(pdata);
 err:
 	xgene_enet_gpiod_put(pdata);
 	free_netdev(ndev);

-- 
2.56.1


