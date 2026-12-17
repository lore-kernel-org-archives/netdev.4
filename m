Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518224;
	b=HDQTdA+K4URet9EMptZ/+50xpgQG0AxcfcolPxVvsoPdTdMw3GEy2FZIoxDOhxiDJbzz
	 oZ2T/UAbCBd4xCi1QRNgi87hyBwo2RDwa0keEVOafIqofVIM3SmoJo04tjoqQHzhyleBC
	 eQhlHxIKo7Nt7XGesWXiYQVfmm4SlxYYumz7CgJdPdOGeA2fOVoNXARX7qctTgrSQun8+
	 onNgnY4VfWE6T+EFDwxoS+9NcuEk6v8MZgaPTebR47MQ7AxQlvRNNHef0WouXx/qzsZkN
	 CsNLKZZxo+J+6w+jVQ0lt76OIUjMC/8etBtk8r8CrtW0pawI/eyeob7qaj8o7bS1/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518224;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=oiIlDQ+MqynLvvZ+RSuAO9PKiLouQAfwlJpyvnrXc1M=;
	b=yyfQ7Sjvidgs2BuIFomE8oihBTzwwQWqwyzgG9ch+Lj2Ugc4uNf+fuJR57f40m707J2z
	 b3Fx5vEktZzywkz9JoXUMLojuz4cWPhqXMLT9snqyJaNPYnDVQvKzovjtXU1I1Vl76uo+
	 qbl+y5h0IIylza4iZ9u13B9cGZesXlI420VRc1vjPRAjKRxJk2YzwEKpbCbvqVDlvhGzt
	 K+7p4NhRvonhvN9QW7jt6H38/g2uDkyjxEOboC7a9yGPZK2oK2juYKMc0aWbK9X7RiwDP
	 sYiuv2+7Ic+LyHkeW3SWFCgn+qLa1KdC9cDMZdZMiA7OzVgsI+3UQPnPTx6bhzPv0vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799C6606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jqtdw2CxBz2Ftjw; Thu, 17 Dec 2026 15:36:51 +0100 (CET)
From: Tobias Klauser <tklauser@distanz.ch>
To: Boon Khai Ng <boon.khai.ng@altera.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	maxime.chevallier@bootlin.com
Subject: [PATCH net-next] net: altera: Remove unused link state fields
Date: Thu, 17 Dec 2026 15:36:43 +0100
Message-Id: <20261217143643.19287-1-tklauser@distanz.ch>
X-Mailer: git-send-email 2.11.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

Remove oldspeed, oldduplex and oldlink from altera_tse_private. These
fields are no longer read or written since commit fef2998203e1 ("net:
altera: tse: convert to phylink").

Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
---
 drivers/net/ethernet/altera/altera_tse.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/altera/altera_tse.h b/drivers/net/ethernet/altera/altera_tse.h
index e5a56bb989da..f7ec9a3d4fe1 100644
--- a/drivers/net/ethernet/altera/altera_tse.h
+++ b/drivers/net/ethernet/altera/altera_tse.h
@@ -462,9 +462,6 @@ struct altera_tse_private {
 	int phy_addr;		/* PHY's MDIO address, -1 for autodetection */
 	phy_interface_t phy_iface;
 	struct mii_bus *mdio;
-	int oldspeed;
-	int oldduplex;
-	int oldlink;
 
 	/* ethtool msglvl option */
 	u32 msg_enable;
-- 
2.56.1

