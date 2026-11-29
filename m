Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937309;
	b=0/gnwNic5EUsrma1DEsDGhAvUtS4hTgBdqd50r/IgaTCeGHejBKy/v47RnESSDJZgKyy
	 cBnh8fZoXrMhqyjsJSMmI8Eg0HdBGDSviGjkzSrvzpPQqJBVvP2rq7bMB0QKxUJaPIiSa
	 MfB1Gplg4RKPlhfuACv7+YeVeLF5dCS9SwTsaEX+0vE0/Kmya1B7V7LZHgnT5a4gZlaJI
	 NAG5gHK3CFsgHzZ59fOAS0XeZ8LFwPV4xqeJ3oy6mWj2NEYcQ8ShRXkQBF9gktUEbwwVZ
	 wrHquCvxkGXKra0jai+yhjMxIVj3ciAQK5HRpdJORXyrlnqmG2jd+zNEliRsgwbn4Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937309;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9dBoM/WKL9qFU5nATz/7LpvFGH1kfR0zjaFUYpH9/3s=;
	b=2bjSMv4c8LUHvfSSwsiZBv+LbV5Zfzw/+G6hHxFULp0YONBZPQzBlDVy7k4rAsSR7nJL
	 /0D2QoO96Wg+6hkNCCzpxX5pJB0+bcN3a83exzGCiLUd5evi5v9KYq8sHm7aojdUOScwX
	 H9ERxZPLi4xGYRoTlVBJmA+DCCZvngTbOXT2ZX8dfAp8vaMiJ3T2wGSFEFEBET7BszTuV
	 RNw4NpnzJmRkmGqwQIQAtvOzc7j4m5TTFvSfUpNehMGHMz+909GNwQiXbV3iYG/lwMgHN
	 9j2pqVQ6INdkM7dmHJj0ePBilqO5bH3Loung627psvVjX1h0evLw4M2Ne1pZm501rRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUi2Bzle;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612C1606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUi2Bzle
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937308;
	b=If9iuQPEO9/UeYBlywUx0w44KaxX5Fk6sZ8GU2AetVa8J8Xsg/IPreba/pp+ZGrrXOJX
	 xmBUG589hh86pYAnd2zEfW0AAx13WbttA0Wl74jdiVVGmg2M+eRRT9iwLD5EH/4EkvDII
	 ZgJDazqJH4p+304gJokzAxsAyHVK8mkYg1b+23KXRtordNmIRNG8TE5dHyJMIFwtmvYc6
	 v1wb8bNfyTDGdKtvvaMUpEboYNZEegncl2pvfLbEGWgOWaRBju3Cwylp1ZsxW7hFet4gu
	 YGtlDRXehZ71pf31dniAC441NLeIs/cDjZyG25B5sru81qfHrFNjJFBpgFh6PjXxgEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937308;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9dBoM/WKL9qFU5nATz/7LpvFGH1kfR0zjaFUYpH9/3s=;
	b=hozu5HBYvwh1LoJfW/z/8YA99oG6KZ0dYY7NVHK27LvFllWVy1l7bhviUDHXM/gyShb5
	 hIJNGTeHsXKZnpcVkB9uvrocnr6IHJN3MIXOcy8r8941Ih9FMOAU93BqBFmWXuQ+PgKtO
	 mYeC/2ibwozYlbZe6CYDw5IFNOquLWN8XW+knr8TU662jfkVuRbFoiw8O32+25y8kN4u4
	 +1Cdy1UTmmIBHS0bMRHc5aGdlM7W0znKnqOd9nU8P33w+FLtNaWLxJq2qdYnfw++DVFXr
	 72DEcHcr/hRYmS+9WeTAt1zbZ8tgXO3Rf+mJCGzeVTXek3NStdJYGTu9MxpfubZmKag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8720C1F000C1;
	Sun, 29 Nov 2026 07:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937308;
	bh=9dBoM/WKL9qFU5nATz/7LpvFGH1kfR0zjaFUYpH9/3s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BUi2BzleZzwyrc6vQdZCOppsAf/VbWHktFh4BCOXOhDgM4pjQXy8u4cYhYrDYzPpc
	 eVWvZ19xRNrIpmW1f9s1z3djIM1UAmsTPqj99AP1XCJuDdw8Q80mFKaTH7g4SvT3ma
	 4ythDTDIDWTt+MkRsxYitYyc+y5PbSpbVs2FOd1HZXDKycmu94uAVkINsH35IPt+5S
	 bQJOcVC0oWG2q4tfCQO3AKJzwhubuI3lLp+5bqr1YJ1ew3li5OKbexF+P2wnCtImuS
	 BMaNlpWW2R72jb84C2IrwuhAac5k+uzFHYA0LNDQDntChAuYnURU9+O3KvL+OttweN
	 HnL3J232gT1AA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14AFE4E387;
	Sun, 29 Nov 2026 07:28:19 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:28:17 +0400
Subject: [PATCH net] net: qcom/emac: only disable the clocks that probe
 enabled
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
Message-Id: <20261129-s2p-v09-v1-1-6b488c52f34e@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBQFryJv3YCJIsSriIs2+anfRQz5Ggri3
 Zva5QzDnBDKTIKxOZGpsPAWK+hHA7c845sU+8owrRm0NlaJSaq0VgXqtO+s874PqHXKFPhznyZ
 E2jH/pRyvldz+e+C6vvFuaWxwAAAA
X-Change-ID: 20261129-s2p-v09-fe31d39cdd4f
To: Timur Tabi <timur@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Timur Tabi <timur@codeaurora.org>, netdev@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937298; l=3490;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=bMDYyP+WO1DQzCjKpJDWgKiWNvaRuSPA7lgHX2fFrj8=;
 b=eLf4UAWsb7IKIMUOY64Eo/wWWOoEWa1trTAUhDAzXk8eCidQJxG4cuN/ufWtUYledD+iNjzvt
 HGK5pXhg1TUBp8ommg8rpWfFDarszSg7q0MNnRvKk1Prw0auB8HZEuL
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

emac_probe() enables three clocks in emac_clks_phase1_init() and the
other four in emac_clks_phase2_init(), but every error path after
phase 1 runs emac_clks_teardown(), which disables and unprepares all
seven. When emac_phy_config(), emac_sgmii_config() or phase 2 itself
fails, the clock core warns about clocks that are already disabled
and unprepared, and a clock shared with another consumer loses that
consumer's reference.

Let phase 2 undo its own clocks on failure. In probe, disable the phase
2 clocks only on the path taken after phase 2 succeeded, and only the
phase 1 clocks on the earlier ones.

Fixes: b9b17debc69d ("net: emac: emac gigabit ethernet controller driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
---
 drivers/net/ethernet/qualcomm/emac/emac.c | 43 ++++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/emac/emac.c b/drivers/net/ethernet/qualcomm/emac/emac.c
index 699a8afc214a..8b70412d8cef 100644
--- a/drivers/net/ethernet/qualcomm/emac/emac.c
+++ b/drivers/net/ethernet/qualcomm/emac/emac.c
@@ -513,21 +513,51 @@ static int emac_clks_phase2_init(struct platform_device *pdev,
 
 	ret = clk_set_rate(adpt->clk[EMAC_CLK_HIGH_SPEED], 125000000);
 	if (ret)
-		return ret;
+		goto disable_clk_tx;
 
 	ret = clk_set_rate(adpt->clk[EMAC_CLK_MDIO], 25000000);
 	if (ret)
-		return ret;
+		goto disable_clk_tx;
 
 	ret = clk_prepare_enable(adpt->clk[EMAC_CLK_MDIO]);
 	if (ret)
-		return ret;
+		goto disable_clk_tx;
 
 	ret = clk_prepare_enable(adpt->clk[EMAC_CLK_RX]);
 	if (ret)
-		return ret;
+		goto disable_clk_mdio;
+
+	ret = clk_prepare_enable(adpt->clk[EMAC_CLK_SYS]);
+	if (ret)
+		goto disable_clk_rx;
+
+	return 0;
 
-	return clk_prepare_enable(adpt->clk[EMAC_CLK_SYS]);
+disable_clk_rx:
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_RX]);
+disable_clk_mdio:
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_MDIO]);
+disable_clk_tx:
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_TX]);
+
+	return ret;
+}
+
+/* Disable the clocks emac_clks_phase1_init enabled */
+static void emac_clks_phase1_teardown(struct emac_adapter *adpt)
+{
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_HIGH_SPEED]);
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_CFG_AHB]);
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_AXI]);
+}
+
+/* Disable the clocks emac_clks_phase2_init enabled */
+static void emac_clks_phase2_teardown(struct emac_adapter *adpt)
+{
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_SYS]);
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_RX]);
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_MDIO]);
+	clk_disable_unprepare(adpt->clk[EMAC_CLK_TX]);
 }
 
 static void emac_clks_teardown(struct emac_adapter *adpt)
@@ -707,11 +737,12 @@ static int emac_probe(struct platform_device *pdev)
 
 err_undo_napi:
 	netif_napi_del(&adpt->rx_q.napi);
+	emac_clks_phase2_teardown(adpt);
 err_undo_mdiobus:
 	put_device(&adpt->phydev->mdio.dev);
 	mdiobus_unregister(adpt->mii_bus);
 err_undo_clocks:
-	emac_clks_teardown(adpt);
+	emac_clks_phase1_teardown(adpt);
 err_undo_netdev:
 	free_netdev(netdev);
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v09-fe31d39cdd4f

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


