Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542980;
	b=qixDlp0zXixc0DX5jRWhL4sMqSwejts4yjTt/oz/WFcj+K/o0yuBWChqPeaBT3YwkMG7
	 dFoVhnp/X6PeMA23N3QCgAPq5enGwL/GRel9PDFXTzcqbh3jLLk3492j+G+/vYDalNa5d
	 fw88p/WvEVG3a03msw+DySzNxWf2m8Mws0mueSCUaRF1RJSYi8+2mvgCtUbvmPH9FD5AO
	 ZNaDEpiE5vFUB9eSCfbQT5XvHM+sA+xs1GEvBeKwrLUL9DTDFdIv0qPDQVGg9YFmlCKB4
	 WQ8OVJvVpOpHgqzsxN5aib2KzP9GML/UcLgimPqWTzs9yElh7heqhxAmmVkQnjEuv0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542980;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t5k+iLbi6o/LBmkQqQRBxD2LUKtRPVrTrx5WxQKyAP0=;
	b=Flhkmo+tNNqcZc8b7iBLmUSpPRE904dw+deuQ3CuAV5GOVzc+lfJ2Hvjtl2Ul5mlEDFl
	 fAvrv29cEzURY/Hw+9AtgOqsUJUm7MSc0gfHJf6MF/a0V+AQum1o62Hy52yhodpT42KJU
	 0LhidwRj0Ru9U35Dc/wc17VL2JCo95UrNxGtv07LXz6SjgD1H4FnMU1PKvnTpJdkzdGuV
	 V9YgUMqm7jB9eTTU/FaQIMxWk2deV5Dz5tM1tiStktVbJZfLvS1ZJ9xtJ51NqTAWODrT4
	 Eftjz64aA4F7/425medIZTz7/f2Z5KDmry1yxZLfGFmcwi3rfVn9UFCSw4P4D4SuXiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnUi6OIx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCCF606A332
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnUi6OIx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797542980;
	b=1hai+u1IrbwhUV0vi63/1Z/9GN2V/JOfFmMLcRB27KwvEzLZa8PBaU77Fzr0MOLRiyOR
	 FQzyR4JBRMrdF8EmZj3Kp8WUxuGVg9XtwWz3CIZo0A8IQ8xkTQJQeM3GuoeVptzBhLYfd
	 Hwu4/1rn0zuZA4WqygrihLfj0DxbswzhN6vwtscbmjrGr1lNiWGfZJwyJ2A4lQOTpLmpP
	 KGnfqvRiEo+3o+BwIIl6la4/W6sx610x3+FBGjusNfOqDRbVQG5AJD8QUOpRVThxppZwB
	 3/gfAPoni8FBbVGgG7w+y1LA+Ef7NOwMiqzqGnYL6uGo4sQSSeCXXIetgFrps805Hsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t5k+iLbi6o/LBmkQqQRBxD2LUKtRPVrTrx5WxQKyAP0=;
	b=0ef2GOw1XF/7HuyMB2hgQS95m6hgZgio/idg2YfF2+skJatCVH9csvKjEByWkzMIH/Za
	 aeCjGymEp+kEnlzdqcM6eoUBxuOydj8quiwFKY6adJxKuiLEU9mXC6B3CRRl2vb5tbKny
	 77H1uy0tmVBmnMyC44f7/SLX0OAnS3wjfC+whbyFmnbVzUszSNkAdIp3hUbcqjKerfxp2
	 2yH3CJpm7MxcnVKIEUxNLfmfwIM6Iv9CSCdUZQFmEpyhTPffpRSF31Cnm8KLs+PTVgQWK
	 YvYjKJWT51cx5Z6YzXrBUAh/daVZDIMqw6nsEmC/qyg17BGx7WmF/wJO5AQNe6RPLUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C57A41F000D9;
	Thu, 17 Dec 2026 21:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542980;
	bh=t5k+iLbi6o/LBmkQqQRBxD2LUKtRPVrTrx5WxQKyAP0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nnUi6OIxAM+XhQrozFX2AaMOXO5bdE1k8Txxm+mYJujbczr6PIOqMKUxoK6f2yVXO
	 4cY22VoavJdJDycoVd4ubB9H/uzWVitRQ0EtbXtmwTHp6KP4ihEZiAdv6mUXvhgpWu
	 nsmyqD8mj++UToFj3ii6UK8/Qhsq1ipBwIon8FdMp6Vxl7rtHb1qBmIcdgfXZtqoUp
	 TlzbcKkDyueyZc0XWzkGs6Y/FpPKstOMmvsVs5r4pV5ojtBeLtNXNuTG6lJeGhzF90
	 IInwIZys9oJ5mrXLFWbkOLhoBe0PaFSkF0kca++WRjuiwuIzvwfd3ArdIVkpsqSJt5
	 WZzUB1dru51nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51DAC4128B;
	Thu, 17 Dec 2026 21:29:39 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Thu, 17 Dec 2026 15:29:37 -0600
Subject: [PATCH net 1/3] net: xgene: Check for a NULL MDIO bus in
 xgene_enet_mdio_remove()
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
Message-Id: <20261217-kbug-l2876-v1-1-d94a49a35915@illinois.edu>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797542976; l=1145;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=+7Zl49xsUp8Rn0HJ1/HcY+s/TOwPJZTsiVejU45Xi8A=;
 b=LBsZBmknFlgjDL0vJJBpMtyCKKPHqXQaktCR8cWdhi1IF60MT5aeo5zqSdkLz/Kx8ZM/J1Frj
 Yb0hps8h2sBBYB3HrP+hM159TgYG2oaaNno+1dYLIz5sBYfzxtP+SbO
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

Return from xgene_enet_mdio_remove() when there is no bus.

Found by a static analysis tool.

Fixes: 183db4812794 ("drivers: net: xgene: Correct probe sequence handling")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/net/ethernet/apm/xgene/xgene_enet_hw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c b/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
index 2926e1e59941..b943016037de 100644
--- a/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
+++ b/drivers/net/ethernet/apm/xgene/xgene_enet_hw.c
@@ -985,6 +985,9 @@ void xgene_enet_mdio_remove(struct xgene_enet_pdata *pdata)
 	if (ndev->phydev)
 		phy_disconnect(ndev->phydev);
 
+	if (!pdata->mdio_bus)
+		return;
+
 	mdiobus_unregister(pdata->mdio_bus);
 	mdiobus_free(pdata->mdio_bus);
 	pdata->mdio_bus = NULL;

-- 
2.56.1


