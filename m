Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629728;
	b=CrLE7VRyC0JGDJPNHCIJornTuUqfb5fhbBSE37N3al2Jfskeq9NnZh86NuyiaAkfhnfC
	 VZHeK8OVE0QNtS7YcS7EwchP3Xg7MWwGiJUtizAHLaYERtbZD2RO21ByHZs1OPR2Yfvf2
	 DhZH8gfjQXWde1fmaqZOJriIiTDBfM4kcGm+RWU9/Ftvt5TpYkHTUJLGIy7gOKZ5LB831
	 KUOkN6s791fbhxsCCcpLM2Mlokp6lI9+TkpKXW9ryyETIwhnjF49R45XOlvMDumf8qlwj
	 eDwCjShU1ux8Zs9lULeQzZg9807W+22VodOTrogx3DXGpo52Hfg2mShAiATmtVXVxXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629728;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=dwM2beHQXCGjCv+WzgmgIXbxn8NUoY+bfVwNF49t9Ac=;
	b=Mfas/96g1r5YWh+xTuJS793FMPYn0Zv92Ba/erauDujsqKy9uGxo9twfHVfOjNZqPYGN
	 Im2P9cAycUBo/OiH8/ymi+KeOAa5eyKCs6wpXBg54y6/gVZ1UTkEl0lWAm1atIihOk75b
	 jBbZ+mN+UZ/YOYSQYVpvoxx1l+Y9cGzaNXrabhEPkhkML8YAQ3/eJlIO3k8/Nzc8eldgT
	 z96qXVaXMjwUPkDMq/frhKhzfT4Uy28gpf+W2uyJTbmAriDdHohhSWafql5R7L1DtUpRp
	 IxlhjW3f5/gZ/W8L5pwh1uX2mnxcvVGRyqRvp3K75+5oF6IoLecnHMB1tQmfP+s8UsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="t/t8LPhO";
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98500606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98500606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=t/t8LPhO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796629736; x=1828165736;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dEnjso9yTQSiVE/JtBDb1W21CbCTWzZn8TJbE1BAwro=;
  b=t/t8LPhOzHCg2pAcraY4QLWcGYXQ0vuTsnRq/oRiipNoZo0A9HhnGt8x
   up/TY+BmixLX1Oi344reH8OWfpnOo28+aG0upVlvzxaO9HhDG70Noe1Sx
   sRWa3Q+1DIrytRbh/zjkGSj0Iy+y96XoVxVD7qwMf8lCBEldlXs9VTr7x
   KhVW1hDmZPuPaBCWPtNWP+SMJkQ5FNeGpA5DJMRq3KEpKmWtAX1+bBY9g
   zubUAK2uZ/p8MKMMno/zoiqG0+qIu5PlQY0pYL/M54fP52iXYTSOELEm7
   vPBz2kGtqfgTkxILQrceuTzDg4UTesqpiusRYsyTGDl3yxgw/Zhuk4y7v
   w==;
X-CSE-ConnectionGUID: dE6CHZHxRku7MnSIIoczqQ==
X-CSE-MsgGUID: cRk1rY26SCW3FpA3+ob7Mw==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="67754977"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:48:55 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 00:48:46 -0700
Received: from che-ll-i17164.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 00:48:42 -0700
From: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
	<linux@armlinux.org.uk>
CC: <netdev@vger.kernel.org>, <UNGLinuxDriver@microchip.com>,
	<Parthiban.Veerasooran@microchip.com>, Parthiban Veerasooran
	<parthiban.veerasooran@microchip.com>
Subject: [PATCH net-next v5 5/5] microchip: lan865x: fix use-after-free in lan865x_remove()
Date: Mon, 7 Dec 2026 13:18:17 +0530
Message-ID: <20261207074817.735437-6-parthiban.veerasooran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207074817.735437-1-parthiban.veerasooran@microchip.com>
References: <20261207074817.735437-1-parthiban.veerasooran@microchip.com>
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
Content-Type: text/plain

cancel_work_sync(&priv->multicast_work) was called before
unregister_netdev(). With the netdev still registered and IFF_UP,
a concurrent multicast join or promisc change can call
ndo_set_rx_mode() -> lan865x_set_multicast_list() ->
schedule_work(&priv->multicast_work), re-queuing the work after
cancel_work_sync() returns.

oa_tc6_exit() and free_netdev() then free priv->tc6 and priv->netdev,
leaving the queued work to dereference freed memory (use-after-free).

Fix by moving cancel_work_sync() after unregister_netdev().
unregister_netdev() clears IFF_UP which prevents ndo_set_rx_mode()
from being invoked, closing the race window. The subsequent
cancel_work_sync() drains any work queued before IFF_UP was cleared.

Fixes: 5cd2340cb6a3 ("microchip: lan865x: add driver support for Microchip's LAN865X MAC-PHY")
Signed-off-by: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>
---
 drivers/net/ethernet/microchip/lan865x/lan865x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/microchip/lan865x/lan865x.c b/drivers/net/ethernet/microchip/lan865x/lan865x.c
index bd670c1c5d47..f5c136832941 100644
--- a/drivers/net/ethernet/microchip/lan865x/lan865x.c
+++ b/drivers/net/ethernet/microchip/lan865x/lan865x.c
@@ -422,8 +422,8 @@ static void lan865x_remove(struct spi_device *spi)
 {
 	struct lan865x_priv *priv = spi_get_drvdata(spi);
 
-	cancel_work_sync(&priv->multicast_work);
 	unregister_netdev(priv->netdev);
+	cancel_work_sync(&priv->multicast_work);
 	oa_tc6_exit(priv->tc6);
 	free_netdev(priv->netdev);
 }
-- 
2.43.0

