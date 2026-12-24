Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798077511;
	b=HeUshQYEU75gKsU+Q2zwUiElAydVjmJNvYJ7wlMjc8lFVhuzt/n8Vc8tcjWVBXkiMesU
	 KV3DYUfGZFv4XSRds23TrBkr26NQ5z/cExsZKfYL/aXPdsfRy6rRbyefOJvW9Z9BhT4I/
	 hILQMM7SRjG8ErqUXko0EaqPvPMyNZfiIgna1reUOPtdovw4T5AxRUkN9oYRNKWuroljd
	 afvzuubyAKVtmXf37Ct8TYioHpY2nrUuTLBuHXvoaDqg6PeVjy7+6nsi/vNdd/nZ9lzIE
	 Tizff4WDDdKLDMsHkWKEus3F/Cbj7YPcFBSk1fOmbdXqxg/l+/4iWUfDQ1KTBx+p9+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077511;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BCgXez9Ls+Ue9r0MzsoyKyEc4Wb63farR2pmYgh58yg=;
	b=1iOf2lhkjUyl6uwCyRF34P2hOiTg6nykSCTH3YiAzDMoXEQcJW7aor+AFgS7nLbibrfK
	 UT/vWN6TIgQjQ/TK7BmntPDPQw4KplCZiSvjv+MOEpan7/WNlm6TTvmEOct8Avgaom83Q
	 3+VY/OBq4PK3Hml1QtOQYjfwK4XsUURdSx0hk1yw28ISlf56sRBRnEWpU/Xi5ZqhcXvKY
	 z7JSO7TrIAypUMmizyGB2M+SkUSDQz57sVlTk2MGmRwRYfq4+BSmLH8lwDWQndI2w7o3H
	 D9IoAIxeD126nbkoQ3wQonVKCmu04hrR/xEX1wBsg72rVscZPoeGlu/8Y3pKA6UQ1pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erpGmtRj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81543606A338
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erpGmtRj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798077511;
	b=hHEdneVfg8WRwbzs8o9AFQUEIfKNp6Cz9frKRQwBlWfmLzu5Agm2FUxTpgEsu/34p0Lb
	 NnBVflfYK9lJxynNSpQJNyFabknDqt4l1IKB0TrxIaCs+wFcIDKVzL3muNojbKmx2kvRs
	 9NNrjztkqdx6mhBHO64Qb8t6jAwaN/XG/i67wIGX111btSxIAYY/l2QkWmRqoF/gyp9Sm
	 fAuVcUnO/OgIksRldndOKUHmrKZx3IyLnKR/5rIFp2ceooZLTfvHLa3x8HOPCUx0qW3Z9
	 OuLAg6jiXGciZ3lZFGKP4EUXVleg0WCD/BMFVVRUkFrybiFaDOeUiIqKCNINjf+b9Tw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798077511;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BCgXez9Ls+Ue9r0MzsoyKyEc4Wb63farR2pmYgh58yg=;
	b=rz6lplEEbyviATXuSslCZta1qas6Z1L7ncMQdmgaY8uXumTqVNV4MLfd9l+JjQWIQavY
	 3PEass3lNUU7T5V0rjHQzRwi5yedVHcDRqGiHplZljqmL2RCNWHpMGJnWCTLh+xWBBhUE
	 HvM9pHIWZ1s0XqPv9UMD9A0qkciPG9yPJHvMj698amkL5Y2at/64Kayjt+zQEFr4fmvTR
	 Rn23ognYDe5NWCkn5EcBIa4KrunHq2SuQijGxM/gM3byp0cPlljVG0wKY/OkFEvynSveo
	 F7BYf8ixkT1rTUGe04Ug6FhAH+rsFtnmyXiSmd5dj6Ji+FNfv82HjRG9Yk5uiUCTLsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 53C631F000DA;
	Thu, 24 Dec 2026 01:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077511;
	bh=BCgXez9Ls+Ue9r0MzsoyKyEc4Wb63farR2pmYgh58yg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=erpGmtRjkVdZTN+tQJTG2FvoIlMC36a1HG1BlWoRDQHHod0ZodnODApr+8DwrIs55
	 LEi2YMICzXm1Ilb/fbGVaO234lNedBWhOh/VcqMtA0p+JfPIqg+Ndg0NG2VVbupT2c
	 1Jqd18eghwJcBjMdOGgyKfSsgOCwvefjKl8pwgDiPbVjwppqzMKKFv5NZ8aNRaUmbd
	 +r/urRWBSM5SNHtvR+WqcigRGgXrk/LL/aNqvXudSRA1LzRReQnIQEnfeDPXRXGIgU
	 hghBBcm473JFx2973joa+1kEio0R47qj4FM9M4PicpalwFmm/QSLkUvw5IzgHpqj6p
	 Qq4QCP+8y5Pkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1A4E5727E;
	Thu, 24 Dec 2026 01:58:29 +0000 (UTC)
From: Dawid Czaja via B4 Relay <devnull+czaja52.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 02:58:17 +0100
Subject: [PATCH net v3 1/2] net: phy: air_en8811h: gate CKO in .prepare and
 .unprepare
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
Message-Id: <20261224-en8811h-cko-v3-1-59f82241dd1b@gmail.com>
References: <20261224-en8811h-cko-v3-0-59f82241dd1b@gmail.com>
In-Reply-To: <20261224-en8811h-cko-v3-0-59f82241dd1b@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Lucien Jheng <lucienzx159@gmail.com>, 
 =?utf-8?q?Bj=C3=B8rn_Mork?= <bjorn@mork.no>, 
 Lucien Jheng <lucienx123@gmail.com>, Dawid Czaja <czaja52@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798077508; l=5343;
 i=czaja52@gmail.com; s=20261206; h=from:subject:message-id;
 bh=5sJ43xXZj516WlLyzyOrBT3Boy3+1WJuHHWOZOqh86A=;
 b=kXzFJgWgNnF5vCAN+++w+OEYmB9AvKD0upABynzwCP4kkOj/OBEk+MNpT1fxFDbES4XBCUgVG
 1Ub4zA/HURpArOPJvKlccernxAQ27EkfdNIBZE917KII+X3tDgcMik1
X-Developer-Key: i=czaja52@gmail.com; a=ed25519;
 pk=qSPf+kCeNzGA4u2826SQnm52MisXwixIIYOVeW2J54w=
X-Endpoint-Received: by B4 Relay for czaja52@gmail.com/20261206 with
 auth_id=1763
X-Original-From: Dawid Czaja <czaja52@gmail.com>
Reply-To: czaja52@gmail.com
Content-Transfer-Encoding: 7bit

From: Dawid Czaja <czaja52@gmail.com>

The CKO gate of the EN8811H and the AN8811HB is reached over MDIO:
air_phy_buckpbus_reg_modify() and air_phy_buckpbus_reg_read() select a
page and take the MDIO bus mutex. The clock framework calls .enable,
.disable and .is_enabled with enable_lock held, a spinlock taken with
interrupts disabled, and clk-provider.h documents that these callbacks
must not sleep. clk_disable_unused() calls .is_enabled and .disable
under the same lock.

Implement the gate as .prepare, .unprepare and .is_prepared instead.
These run under prepare_lock, a mutex, and are allowed to sleep.
Consumers have to prepare a clock before they enable it, so
clk_prepare_enable() keeps turning CKO on and clk_disable_unprepare()
keeps turning it off.

The change was prepared with the help of an AI assistant (Claude,
Anthropic).

Fixes: ba5560e53dac ("net: phy: air_en8811h: Add clk provider for CKO pin")
Fixes: 0a55766b7711 ("net: phy: air_en8811h: Add clk provider for an8811hb")
Signed-off-by: Dawid Czaja <czaja52@gmail.com>
---
 drivers/net/phy/air_en8811h.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
index 81aa9df08de..8e856bed88d 100644
--- a/drivers/net/phy/air_en8811h.c
+++ b/drivers/net/phy/air_en8811h.c
@@ -890,7 +890,7 @@ static unsigned long an8811hb_clk_recalc_rate(struct clk_hw *hw,
 	return (pbus_value & AN8811HB_HWTRAP2_CKO) ? 50000000 : 25000000;
 }
 
-static int an8811hb_clk_enable(struct clk_hw *hw)
+static int an8811hb_clk_prepare(struct clk_hw *hw)
 {
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 	struct phy_device *phydev = priv->phydev;
@@ -900,7 +900,7 @@ static int an8811hb_clk_enable(struct clk_hw *hw)
 					   AN8811HB_CLK_DRV_CKO_MASK);
 }
 
-static void an8811hb_clk_disable(struct clk_hw *hw)
+static void an8811hb_clk_unprepare(struct clk_hw *hw)
 {
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 	struct phy_device *phydev = priv->phydev;
@@ -909,7 +909,7 @@ static void an8811hb_clk_disable(struct clk_hw *hw)
 				    AN8811HB_CLK_DRV_CKO_MASK, 0);
 }
 
-static int an8811hb_clk_is_enabled(struct clk_hw *hw)
+static int an8811hb_clk_is_prepared(struct clk_hw *hw)
 {
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 	struct phy_device *phydev = priv->phydev;
@@ -927,7 +927,7 @@ static int an8811hb_clk_save_context(struct clk_hw *hw)
 {
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 
-	priv->cko_is_enabled = an8811hb_clk_is_enabled(hw);
+	priv->cko_is_enabled = an8811hb_clk_is_prepared(hw);
 
 	return 0;
 }
@@ -937,14 +937,14 @@ static void an8811hb_clk_restore_context(struct clk_hw *hw)
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 
 	if (!priv->cko_is_enabled)
-		an8811hb_clk_disable(hw);
+		an8811hb_clk_unprepare(hw);
 }
 
 static const struct clk_ops an8811hb_clk_ops = {
 	.recalc_rate		= an8811hb_clk_recalc_rate,
-	.enable			= an8811hb_clk_enable,
-	.disable		= an8811hb_clk_disable,
-	.is_enabled		= an8811hb_clk_is_enabled,
+	.prepare		= an8811hb_clk_prepare,
+	.unprepare		= an8811hb_clk_unprepare,
+	.is_prepared		= an8811hb_clk_is_prepared,
 	.save_context		= an8811hb_clk_save_context,
 	.restore_context	= an8811hb_clk_restore_context,
 };
@@ -989,7 +989,7 @@ static unsigned long en8811h_clk_recalc_rate(struct clk_hw *hw,
 	return (pbus_value & EN8811H_HWTRAP1_CKO) ? 50000000 : 25000000;
 }
 
-static int en8811h_clk_enable(struct clk_hw *hw)
+static int en8811h_clk_prepare(struct clk_hw *hw)
 {
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 	struct phy_device *phydev = priv->phydev;
@@ -999,7 +999,7 @@ static int en8811h_clk_enable(struct clk_hw *hw)
 					   EN8811H_CLK_CGM_CKO);
 }
 
-static void en8811h_clk_disable(struct clk_hw *hw)
+static void en8811h_clk_unprepare(struct clk_hw *hw)
 {
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 	struct phy_device *phydev = priv->phydev;
@@ -1008,7 +1008,7 @@ static void en8811h_clk_disable(struct clk_hw *hw)
 				    EN8811H_CLK_CGM_CKO, 0);
 }
 
-static int en8811h_clk_is_enabled(struct clk_hw *hw)
+static int en8811h_clk_is_prepared(struct clk_hw *hw)
 {
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 	struct phy_device *phydev = priv->phydev;
@@ -1026,7 +1026,7 @@ static int en8811h_clk_save_context(struct clk_hw *hw)
 {
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 
-	priv->cko_is_enabled = en8811h_clk_is_enabled(hw);
+	priv->cko_is_enabled = en8811h_clk_is_prepared(hw);
 
 	return 0;
 }
@@ -1036,14 +1036,14 @@ static void en8811h_clk_restore_context(struct clk_hw *hw)
 	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
 
 	if (!priv->cko_is_enabled)
-		en8811h_clk_disable(hw);
+		en8811h_clk_unprepare(hw);
 }
 
 static const struct clk_ops en8811h_clk_ops = {
 	.recalc_rate		= en8811h_clk_recalc_rate,
-	.enable			= en8811h_clk_enable,
-	.disable		= en8811h_clk_disable,
-	.is_enabled		= en8811h_clk_is_enabled,
+	.prepare		= en8811h_clk_prepare,
+	.unprepare		= en8811h_clk_unprepare,
+	.is_prepared		= en8811h_clk_is_prepared,
 	.save_context		= en8811h_clk_save_context,
 	.restore_context	= en8811h_clk_restore_context,
 };

-- 
Git-157)


