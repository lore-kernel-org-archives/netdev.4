Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285120;
	b=DzbV6XBVBLGTcd+wSOxL4BhcsUcHT7jiYnZhY/5bK7X1OaGIT7HR3O3URHY3vhqtB1/c
	 FpCC88ExPHv2J9xfzZalU7UgwGIcsRMuNAm30YyzwIwlW5xOCc+zjT2HFacstetbVSNSv
	 wZM7Dm+2zNAiB1el0qwzo3GFjmdzntVfCRUn4j8brydspgBGV3YxJqGoXHfCr8Sw+SRQ+
	 EbrqTAlWgLQQLefBRVa0M8jG8qOxxcVF0az6p9j2P5iJWxc/0rLQUSjj0b8cpPAtp4Kvm
	 b/NUM0esl7lFi5YJv6cbOTTgwlBWJly1EYO3Eja+jho8Y/H97CxcKz/MGkB4rEliHVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285120;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=Xuu/MC3n1qPL6M3ucIiU4q2S5YAbC38WZ9CgJZIuPFY=;
	b=4r/MuQpXw1cKfSIEgOG7q1zhzVmiWqYwdBXlPV5V2GmrCeya2//J0lf+sUz5NU3dY27n
	 F3o3Bdb1N3CTrs0erPMvqp23p8vca6NRat10cDJLqbUmbKVF4tOtxzPUgd/gV5lVTOCx4
	 1NrZkDRTqC06WPikWJjVybKXGkQ4ZTm80vM0WqOBMimR1TZZs77MfzcwmmQEJni/a9x7J
	 tPowlysZiAivf/tRYjlsukGHZxv2MPvd4T3iDtiQxly7OUWKwzUAdPwL8PJTwByHvukKb
	 mf4V3ZV4TRNrhqOzXX6pz62gpDooa1GQmae+Ue6FzuNTV4+VAd/z6UIe7a8+aQSzjGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=nlyJKYWl;
	arc=none smtp.remote-ip=185.136.64.226
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BD5606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=nlyJKYWl
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 202612030805173b1d16c38d00020729
        for <netdev@vger.kernel.org>;
        Thu, 03 Dec 2026 09:05:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Xuu/MC3n1qPL6M3ucIiU4q2S5YAbC38WZ9CgJZIuPFY=;
 b=nlyJKYWlRpRlChGC23YXpQS/wvzLkyEsv7ETw8RyzH833rJXpeEAuXbYipMbuUZDUrHlcs
 GlmJhGYI0xkfKcAOPv4Arqc+E0YbOJWv6kugJH/UBEy76rbap3szzL5bWSMQkFvLSilLSBqG
 +PYlQmT3KRgNWGhpylclxzDPvJVCNW5egkFu5wQcvw419s1s0wuuavrH6aaVM85mtmZLu5r8
 +PnYnRET+hYCw1l0aZdHDI+uvGzOsGZXH2Fh1u+PJ0UAcfpFaTrJBrLDKTgw59m7snjNHgD5
 q7IpNSNPEq8rVuuhuOgKiOwsYkWW5QfqeQBtN1VealvcHmLOo21W0Brg==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: netdev@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Kevin Hao <haokexin@gmail.com>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Murali Karicheri <m-karicheri2@ti.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>
Subject: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in promiscuous mode
Date: Thu,  3 Dec 2026 09:05:09 +0100
Message-ID: <20261203080514.577407-2-alexander.sverdlin@siemens.com>
In-Reply-To: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

In dual-MAC mode the ALE is VLAN-aware and the Unknown VLAN register is
left at its reset value, so frames tagged with a VID the ALE doesn't know
are dropped even if the interface is promiscuous. ALE_P0_UNI_FLOOD only
helps with unknown unicast in known VLANs.

This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
which encodes the source port in the VID: DSA puts the conduit into
promiscuous mode, but the ALE drops the frames coming from the switch.

Bypass the ALE in promiscuous mode, as the legacy cpsw driver does in
dual_emac mode. In dual-MAC mode the ALE never forwards between external
ports and bypass delivers all received frames to the host port only, so
the port separation is preserved. When leaving promiscuous mode restore
the bypass setting configured via devlink.

Switch mode changes reset ALE_BYPASS, re-apply the rx mode of the running
ports afterwards so that the promiscuous state isn't lost.

Fixes: ed3525eda4c4 ("net: ethernet: ti: introduce cpsw switchdev based driver part 1 - dual-emac")
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/net/ethernet/ti/cpsw_new.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/ti/cpsw_new.c b/drivers/net/ethernet/ti/cpsw_new.c
index 9ea7b6ffc992b..5f0fe96814f0c 100644
--- a/drivers/net/ethernet/ti/cpsw_new.c
+++ b/drivers/net/ethernet/ti/cpsw_new.c
@@ -100,15 +100,13 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
 	}
 
 	if (enable) {
-		/* Enable unknown unicast, reg/unreg mcast */
-		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
-				     ALE_P0_UNI_FLOOD, 1);
+		/* Bypass also delivers frames of VLANs unknown to the ALE */
+		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_BYPASS, 1);
 
 		dev_dbg(cpsw->dev, "promiscuity enabled\n");
 	} else {
-		/* Disable unknown unicast */
-		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
-				     ALE_P0_UNI_FLOOD, 0);
+		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_BYPASS,
+				     cpsw->ale_bypass);
 		dev_dbg(cpsw->dev, "promiscuity disabled\n");
 	}
 }
@@ -1769,6 +1767,14 @@ static int cpsw_dl_switch_mode_set(struct devlink *dl, u32 id,
 		cpsw_ale_control_set(cpsw->ale, 0, ALE_BYPASS, 0);
 		cpsw->data.dual_emac = true;
 	}
+
+	/* ALE_BYPASS has been reset above, re-apply promiscuity */
+	for (i = 0; i < cpsw->data.slaves; i++) {
+		struct net_device *sl_ndev = cpsw->slaves[i].ndev;
+
+		if (sl_ndev && netif_running(sl_ndev))
+			cpsw_ndo_set_rx_mode(sl_ndev);
+	}
 exit:
 	rtnl_unlock();
 
-- 
2.56.1

