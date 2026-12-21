Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839402;
	b=nWq+TelCHaohPB611r6pSiwG9gXAvMARkcKxAlZn36mSauWcCSJHQJWn6Y8ymhTqENZj
	 9DGKCvXnq2Z6WSIWtHdp+fgJ5QiXo5h8Ph217jhwVry9MGWWFBuxOHmB7UHm1HfPERIcR
	 ipHy8dvztKPzzJ20qzl4RrOnaE/UbYQM8SQylbrm1hrc1rNfv50D1O9r3ORF+MXOHC98g
	 xhxpTT35jj4SUsrsATY45Kyi/hqS+hnxidVCTnAblmuMVRGr8krzsQi4tKuiNcqJkDDWE
	 wvS5vG+PXNAhpIEaImYpNfxCWScmZeZR7eX+Xny42VoFxfXO0TNJ2xq8dCvwhYlGdaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839402;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rTOTP5tLz62RdqSbceEV1a/B/13K6Gw4C8nc5/E03r8=;
	b=z6zfnCgNPOXs10dV8q9HjSL557adHGz5oEKHsgAODDr27oLze3Nf9mY2hAQKMVB9UbL1
	 eWt2GF4zrEBbVXcUSsJQqYUVerdH4o1siUQwRoqJ4DWPJ6yF7vsDw+DNGTy8r5THFoSn2
	 p5zKCGhHBnMntAk4YzAZuQG4IjfXwTwxl1+mn95Bc6LyF8y4WLdLOowgFF5b5wN0ehE/Q
	 z8j+l+8rBhHc+i2uEXbdrQ3/a3nCYipnswR2N5q4qEcqX7QOHe1NvbOm9f0y9D6ZiUyDx
	 enFgFSWpqP6fuMquZFfsfOiLGbmwPRvKJv2dC4WQcDYZ+FUvUe6vi1/pyK+R2iH5T8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22690606A338
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22690606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 15:49:59 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 15:49:59 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Date: Mon, 21 Dec 2026 15:49:51 +0800
Subject: [PATCH] net: ftgmac100: Fix use-after-free of NC-SI device on
 remove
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAB7aKGsC/x2NQQ5AMBAAvyJ7tklbLeEr4lC1ZQ9KWkQi/q5xn
 MPMPJAoMiXoigciXZx4CxlkWYBbbJgJecoMSqhaKiVx1Oj5Rn/Mq3VSCAwuMUZat4vwtB7NpFv
 tGjKmaiBn9khZ+Bf98L4fuo9N0XIAAAA=
X-Change-ID: 20261221-b4-fix-ftgmac100-ncsi-remove-uaf-5d494c7e5537
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Joel Stanley
	<joel@jms.id.au>
CC: <netdev@vger.kernel.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839399; l=2991;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=xzRERk4fhhxBrE8xfYGX3y6Cs9NWM8mokt/37tj6HFw=;
 b=Ovm3/9di5BI5KPbhQmsvf6DITR2b0qgU7ScwC61krRBr00bHRGK6Ue4yED1/98jENxKh30zsW
 C7FBrgmV+QUARZy5HtJ/IyEJMGDfdOYjtjKKX/ojvtTA4R3BNFTjdHw
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=

ftgmac100_remove() calls ncsi_unregister_dev(priv->ndev) before
unregister_netdev(netdev). ncsi_unregister_dev() frees the
ncsi_dev_priv structure that priv->ndev points into, and priv->ndev is
never cleared afterwards.

If the NC-SI interface is still up when the driver is unbound,
unregister_netdev() closes it and calls ndo_stop. ftgmac100_stop()
checks priv->use_ncsi (which stays true) and calls
ncsi_stop_dev(priv->ndev) on the now-freed structure. ncsi_stop_dev()
walks NCSI_FOR_EACH_PACKAGE()/NCSI_FOR_EACH_CHANNEL() over that freed
memory, and the ncsi_report_link() it calls writes nd->state and
nd->link_up and calls nd->handler() through it.

Simply swapping the two calls isn't enough: ncsi_unregister_dev() also
does dev_remove_pack() to drop the NC-SI packet type handler, and
unregister_netdev() while the interface is still up would then run
ndo_stop (closing it, dropping the packet handler reference) only
*after* netdev_run_todo() has already checked dev->ptype_specific is
empty, reintroducing the BUG_ON(!list_empty(&dev->ptype_specific))
crash that commit 3d5179458d22 ("net: ftgmac100: Fix crash when
removing driver") fixed by putting ncsi_unregister_dev() first.

Instead, explicitly close the interface before touching either: bring
it down with dev_close() while priv->ndev is still valid (stopping
NC-SI safely), then free the NC-SI device, then unregister the netdev.
dev_close() is a no-op when the interface is already down, so
unregister_netdev()'s own close doesn't run ndo_stop a second time,
and dev->ptype_specific is already empty by the time it runs.

Fixes: 3d5179458d22 ("net: ftgmac100: Fix crash when removing driver")
Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f390..7cfd9fb9a57e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -2107,6 +2107,18 @@ static void ftgmac100_remove(struct platform_device *pdev)
 	netdev = platform_get_drvdata(pdev);
 	priv = netdev_priv(netdev);
 
+	/*
+	 * Bring the interface down (stopping NC-SI) while priv->ndev is
+	 * still valid. ncsi_unregister_dev() frees it, and unregistering
+	 * the netdev while it's still up would otherwise call ndo_stop,
+	 * which touches priv->ndev, after it has already been freed.
+	 * dev_close() is a no-op if the interface is already down, so
+	 * unregister_netdev() won't try to close it a second time.
+	 */
+	rtnl_lock();
+	dev_close(netdev);
+	rtnl_unlock();
+
 	if (priv->ndev)
 		ncsi_unregister_dev(priv->ndev);
 	unregister_netdev(netdev);

---
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261221-b4-fix-ftgmac100-ncsi-remove-uaf-5d494c7e5537

Best regards,
-- 
Jacky Chou <jacky_chou@aspeedtech.com>

