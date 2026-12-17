Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503963;
	b=rk/cV8yTifu+JyF9DSQEESuIHTOhd1kLH/EiALmhNrtKzzy7sF9DxS9kzYG9BBTtIvNQ
	 SAXGcyFcz4o6EFf6DF0LJsKxcr5Iaucxt00f0FA29zA2CpJq60wP0NEUpE+tmm7RHGKQq
	 nmlpwCoA4jfhomvZ43tqcMH0sufK+r1I0tMHAOctGu8xBB2eSdbvirrBL2D/AKNwn45SM
	 Ui9w33f3YNvpcaIJPWpUJHSpGUgyBVnSgV29uiE/YIuQEOYhN1gCowKotU35rcoj63NMZ
	 55ypH/jc47VGDPdAUQDQvZc2zSWH8juL/Taw3g2RvWgnW88Cbj5srrmqWveo97lk2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503963;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=Yl8DsgtKxA7DjaNQPMHo5T1/eyl/z/K9FVzc3ymnscY=;
	b=n9oOVEeNE9T9snFgIEAIbM9C3pMCnqzefcRuYEk/MVyW1YXjOfQLJiv9dx9Ovxlji2iF
	 L20VMhx00/VyS8oe4l1QFTyMxoUl7/HX6eXYLLRt+ee1J/d9Vz1xwbIlczP/z2tgMMzxd
	 3yAdXEjicEOQjCynm8Guqb3u5P2j3sH+ViZF9j+vQMdIHY9cdCLhLfOYGTv5wN2/U+GT9
	 g7p7x+Gre34c+DresPKGIbulB5rY4/RzEaKmUIXD81SwXtG0amzmcz1rK2Nx6eESt+O2C
	 Y6nowFnID2dOPulJ19ec1bNJHpjlM6GCdMjcwSW4g+BKKoLj1o1+UjALxhwT3o8v15g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D44606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jqnMr5h3kz2Ftjx; Thu, 17 Dec 2026 11:39:19 +0100 (CET)
From: Tobias Klauser <tklauser@distanz.ch>
To: Stefan Wahren <wahrenst@gmx.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net-next] qca_spi: omit unnecessary memset of netdev private data
Date: Thu, 17 Dec 2026 11:39:17 +0100
Message-Id: <20261217103917.17513-1-tklauser@distanz.ch>
X-Mailer: git-send-email 2.11.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

alloc_etherdev() zeroes the netdev private data before
qcaspi_netdev_setup(). This includes the embedded qca->txr, so both
memset() calls are redundant

Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
---
 drivers/net/ethernet/qualcomm/qca_spi.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/qca_spi.c b/drivers/net/ethernet/qualcomm/qca_spi.c
index 249b4b549a12..a8a82ae9a42b 100644
--- a/drivers/net/ethernet/qualcomm/qca_spi.c
+++ b/drivers/net/ethernet/qualcomm/qca_spi.c
@@ -879,9 +879,6 @@ qcaspi_netdev_setup(struct net_device *dev)
 	dev->max_mtu = QCAFRM_MAX_MTU;
 
 	qca = netdev_priv(dev);
-	memset(qca, 0, sizeof(struct qcaspi));
-
-	memset(&qca->txr, 0, sizeof(qca->txr));
 	qca->txr.count = QCASPI_TX_RING_MAX_LEN;
 }
 
-- 
2.56.1

