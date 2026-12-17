Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504625;
	b=HjeL6Qy+S9cau1m+jg6gCJovHT3cHbeOS8SBfEExTJ6oTRKC2oys5fhbsESm7HDzkYES
	 zDiGQ55bwq8AdAh1lnQ20ySMVK/YER8o7S5YhweSGH9jxdrUSU2pF+6Fir7ikc+pRsIOc
	 /oVYdOEOWmRNrTSUWlqeEIchGCnk7xiBggyoX5n7GlB3FISGvPm8eEENnJfMflXWXVeAf
	 lu6iYCglJO6nRCSq4+Sq0dwIPwgHZpMYeHc9CCCdy0v4e2VOoZsMmpcj4EnlhFhEFJAhf
	 n1FKn/x5FKH8uiFDE7qNDAlD0Z1fy/dsxe4QqtgpnlMLZLIkL0PHcFEWNZSH8w2UKFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504625;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=afWIFte8rAh+RspfyMC0ZGPFgJ7wXJkFc6tRsmrUv3E=;
	b=XE6AmLuuyoMBDm51Asg6OAKlAHwGrUb/FwTA2SbkPXmIFv265qOLJv8fmSk2PVXuP+mk
	 YS3Jls5v/JZ4ozNDzuvEgrjSGv1y6ZtnZrGQDaJ+skLXrkvLrdxlTd4Gbozn6e6ATmUNr
	 YHg7lNwSgnPcB8r9EXNcFUrEw/SEQgdG2N2FX3o/13vEhHGcynhQq/kJKrKZqjL21SwLn
	 2enSHUqLhzVRCIrp/pcaPtioeGOQzPkC0lYDRJ3YMxDMKSO3YipoWBXRMrZuny3PtC+/4
	 TSBA7Rg0BlItSb18poMgoSPnEz4oB4arAqot90zEcnETErVve9LTiW7B7FhMIpI0LGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C660606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C660606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jqncW56Qhz2Ftjw; Thu, 17 Dec 2026 11:50:16 +0100 (CET)
From: Tobias Klauser <tklauser@distanz.ch>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net-next] liquidio: omit unnecessary memset of netdev private data
Date: Thu, 17 Dec 2026 11:50:15 +0100
Message-Id: <20261217105015.30630-1-tklauser@distanz.ch>
X-Mailer: git-send-email 2.11.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

alloc_etherdev() already zeroes the private data, so there is no need to
clear it again in lio_vf_rep_create().

Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
---
 drivers/net/ethernet/cavium/liquidio/lio_vf_rep.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/cavium/liquidio/lio_vf_rep.c b/drivers/net/ethernet/cavium/liquidio/lio_vf_rep.c
index 989b4ddae342..7871cb86ea9c 100644
--- a/drivers/net/ethernet/cavium/liquidio/lio_vf_rep.c
+++ b/drivers/net/ethernet/cavium/liquidio/lio_vf_rep.c
@@ -515,8 +515,6 @@ lio_vf_rep_create(struct octeon_device *oct)
 		ndev->netdev_ops = &lio_vf_rep_ndev_ops;
 
 		vf_rep = netdev_priv(ndev);
-		memset(vf_rep, 0, sizeof(*vf_rep));
-
 		vf_rep->ndev = ndev;
 		vf_rep->oct = oct;
 		vf_rep->parent_ndev = oct->props[0].netdev;
-- 
2.56.1

