Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892959;
	b=LNAGDcO2gjYUUhxAMDx0BSn4wu2braarSWzF+2Ux6ww5ghn1fQBXMoaDYNztDUA8vVsw
	 VimMRYzO9imCaBiFFbW3kacuLKCWhXhmXjgLG9xWV+EoJpOPFXo2gLi4k2zc+Sa3p8TI0
	 WWNuN2RVJpl9PzvdJAwunQ9hSRlXBMQ5AHPzdY1rFBYW8hXJFDy0l3UCaXLWw3HakkMrh
	 oxp/uITBUBmGWGjJ/4cHVrE4lIYC/PooJUhIC7+VknY+k45AUpjyr67oNkqmM+wSnA19G
	 BgVk8XqQJsx2hhzynCS/bjZ4F0yBvKJDgTlM75URKeCi4YxlVhAd95SQTwilAmE71Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892959;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S3QpImY1hmD/RMKWYkFQrqRxRLG20zUWySlj7jUSgCs=;
	b=LJ1Zvhxz7i6qzC60KvoIryilUOj2d+IzJ9BEjflMDhIBSzIND6lD664ENHt8U5YweyT+
	 9Q2M93qePG5r5KtSENKRlRfyleK0lUge9vjNDYPY+guvaD0tLdUrjOjIux9cog74j0uA+
	 n9wKST69Vy/BlHVu37C/GL0ZV3YdCn7ituCi8f8K94h6bhcsi3a1Aw+WqDybKUnPXbUZF
	 KI8V93vCOFHPfn/p3QMrSNXIaXIS8clTO3CW8PxzacBgShFlurNrKl49+tjCPYsy7ope0
	 NNNz1AOMYDwEQn5itE7TjIQQwfSf1e42zvkW2r7Ta2ZG8f1Tp+SoBILphVaDPPnO6JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OelNq3qd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D4C606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OelNq3qd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892958;
	b=nr3g+JKoIEbwPf2CBnD1XRUTMg8h6KD0a8fZeLHsluGp7iEdf8vjJMymNNwWjjXptAML
	 bo422ofjUuHQWhGNVwmR+ULsIZ1/OR2hhzpRcjNJi0z+Vy1/lbbQHvKi9GHRiXPR+J0im
	 wUf8dU0R7koNAt/LAXlLLC0qfbiNzIwrpZ5sVGbwFGTOD+y8xDm/l7vukI6lRR2EriDDI
	 XA9rwhxw2OxAVsYGFh1/W9+Z3rYIs6BDk3M0gLcKVqcZykii6qKylUuolLZcwxHRviTIg
	 pjjdQNKd1KhNh+JJOV3hksRdRA5duGvsM70ClvcXnNuS0gYjFgwZrghB1mFiVQ7vglA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892958;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S3QpImY1hmD/RMKWYkFQrqRxRLG20zUWySlj7jUSgCs=;
	b=toBIe5NEA3qqIluosm6CaZEfsKfoSL2TrweklTVD/jdIjx0OaIed5AuRb5qWdQyE7kgf
	 YIjSOq6c8+KOHWNjeE5XzIXh6J/UT44u9B+DWN9ne/y2iEu38e1rOvMBIQC23ThRAjxUK
	 eehAMMzdztddeGLpQqR/Vp/AN42GLCzF7WNkT8MbLdm3ChnNVKBJm9WCHnmZF2aaMwRXe
	 QSbdrK+jngcTZ2xvAS7Hq5e4FVyprQZMlvM/up0AtBYRDgMOo8E3XXwSvyMlrDpHABXPP
	 D5E4aeO+P+dMysiDQKlEKuXrBOtzdN6XzicyEmv89fHpq0XYLui4IzbyfLncpX8S+Tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55F1C1F000DB;
	Mon, 21 Dec 2026 22:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892958;
	bh=S3QpImY1hmD/RMKWYkFQrqRxRLG20zUWySlj7jUSgCs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OelNq3qdNzgKr8XCRf6vgwxIcOFMp0ysSjJWsJ6ozbALDRTu3zvdNR09ETNkhIBuh
	 q7S08ElXkzBNWYBOxypLIQpy2zlzcqWwMKDqjLdG9OfGOY9vEr4FXKVLNO1dj5PZMW
	 a4M/P/c1HMP+pVB8R47Rx6nNBJ7s0sCZ9HWlEwEgLD0VnmcGvSAUHD/Y2k8NLFyxJF
	 ErNOhJM9+PVWZPMoi2vlFc6APgVDJERSZuaF0cw9+UxlQBap81sL0NmwyURH3H0RsU
	 DNd4Zs5yznR1WU5nM5K2IBgZU0s0tCu9uJ0mjesMSbIP8esEEQxcNTJ27I/QMq60lB
	 pWZJCEDNsXIuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBA3C564DF;
	Mon, 21 Dec 2026 22:42:37 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 21 Dec 2026 16:42:37 -0600
Subject: [PATCH net v2 1/3] net: xgene: Remove the MDIO bus in probe only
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
Message-Id: <20261221-kbug-l2876-v2-1-1f49adf9b0e9@illinois.edu>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892957; l=1730;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=7wGzZAktlxnzBi1rDV5AzHBiYgdxV5bF91QbBaMwCBU=;
 b=oCCP48Dn/dafGAtcmqV01UN80hAcnvj6mmvgaYcr+EiO2NmjRWAkPzuMj8a8RM64WjWfKKoJG
 WwKFge5CC/XCi9RlzIJzwg2GY3uX9RsA/a2Ys3k5Upx70D2cRD+S2lR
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
index 35ea9a024736..667484f65cbb 100644
--- a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
+++ b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
@@ -2074,7 +2074,7 @@ static int xgene_enet_probe(struct platform_device *pdev)
 			INIT_DELAYED_WORK(&pdata->link_work, link_state);
 
 		if (ret)
-			goto err1;
+			goto err_rings;
 	}
 
 	spin_lock_init(&pdata->stats_lock);
@@ -2097,13 +2097,16 @@ static int xgene_enet_probe(struct platform_device *pdev)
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
 	free_netdev(ndev);
 	return ret;

-- 
2.56.1


