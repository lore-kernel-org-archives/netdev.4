Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518668;
	b=DgKSbcsL02nVVqtp/Ns+gGl3cNdL5/GOWkUsG3qPakarC9+3ceIAgYbZkUtE5jbpQK4Y
	 eI3UyUP+o0daY228Xs3nxFPGpQEfg6lozOYSR5Gveu/6aUQAa6ixvyIMivtVPyeCqoFQm
	 LZUZ7hC1s1MNkh2lp/3Kx8QmRxNOvKwNWOixc0KQt4GXVyXhYKniigzBQF/gBolDE3Qnt
	 Hzr5Kp4X3WPTusl/nXNuDTISEJ+E/XaoNhBXuf+lHu0Nke+WckFH8tewl9gMsuWLUE3x2
	 HyGen0XFJqi4fuiHz+wUynBvYk0qzyAuzh8/MQPfUdr75f0le13nXPq0VBGWL/5nrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518668;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=RWmNFiLktlNXR+lNTWMm0QOJuC1KfvnyLyiySP2w6z8=;
	b=P06nZKMidrZjfSrk17zqodv1G4EvC/kyLzq9pYZ7d2kSMmrpPKw5cHoAlOeyKv6dYSnL
	 BtxJluxykfY2DT4qMkHEw0G+otDwPtv5eRfPgyOCarSO2NccXBkO+A+68SluVDr+BIsev
	 jlBy8GJN/wq5AevtyjLSmsscbNrhfOGIU4m6t8nUhX1pU3ZAndDdmd617XjxfwTMMRgYi
	 6lKmfeRMmvl3SMvSjIgjOAll0xcWFctvLlT4U9eQgLAi0CLWfE3nJbXEmj1Ziwu0MM+9y
	 8w277d94MROHUJjyhwL3iOyBPpOjVQi9OWoTZW4P4aQhj5A8tBT+iqsQboiIy32KxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D4E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jqtpc6mxlz2Ftjw; Thu, 17 Dec 2026 15:44:24 +0100 (CET)
From: Tobias Klauser <tklauser@distanz.ch>
To: Boon Khai Ng <boon.khai.ng@altera.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net-next] net: altera: Don't leak priv->rx_ring in free_skbufs()
Date: Thu, 17 Dec 2026 15:44:23 +0100
Message-Id: <20261217144423.28133-1-tklauser@distanz.ch>
X-Mailer: git-send-email 2.11.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

Free priv->rx_ring in free_skbufs() along with priv->tx_ring. Otherwise,
each interface shutdown causes a leak of priv->rx_ring.

Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
---
 drivers/net/ethernet/altera/altera_tse_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/altera/altera_tse_main.c b/drivers/net/ethernet/altera/altera_tse_main.c
index 9eed0be4411e..ea95fb5c5a02 100644
--- a/drivers/net/ethernet/altera/altera_tse_main.c
+++ b/drivers/net/ethernet/altera/altera_tse_main.c
@@ -305,7 +305,7 @@ static void free_skbufs(struct net_device *dev)
 	for (i = 0; i < tx_descs; i++)
 		tse_free_tx_buffer(priv, &priv->tx_ring[i]);
 
-
+	kfree(priv->rx_ring);
 	kfree(priv->tx_ring);
 }
 
-- 
2.56.1

