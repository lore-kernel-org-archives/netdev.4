Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629720;
	b=Xd9PkTBVcASB0EkpBlAd5dIJuQyvnQv6tp9Fa1u2ypXVK+U/di4wFipuRI/j1KTtwUGI
	 rIw99ZwrB5aR1FNaajOSn0afCh0WotniiuIS2MO3/jwkN9+UV9OT0X/JhJzcfNjc4WUtc
	 RYmN697E8MadG0cKqypPrO4luxweTyZfm7kC1b9I4xM/MHOtv+IBsGlHmbJ/is25wy+nx
	 KYSsDS6CDHVKoWV9/n85u4Tf5CnYdpt0dxH/iVGwG4EIoYhXtsuMxfhKp6QWXFVtMl7si
	 5rfbHK65cZ9wTpLHB1+aY+mWqx5rhwy6ZMAS90MjtGePDYPruiyNE29nORxazZysn6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629720;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=iOutEGunvYrujSR2yq776r9STCjcV+te530FVU8s03s=;
	b=n7GqL990AOor+lwt82iVuCYi0A0290Bi2BeAnCLEXg2AnVh+6B/OexpGpiur7cjQTeaw
	 ZD8rqUpn8FtE0tQ6OLOEnguvwTf+WF4oark+DvmGPbDR4WXlE3A1kLfDZ9bJZpJgqYEoX
	 X7hvBX0/a72ZxFafu6cL6IxiHYY6u5/m0y+9uZ9f/E/PJTxFtuTU1vHVuDKuv69so36qB
	 y2+TgJCx2hlbL3B3X5FL/7irheDON79s7mW4dZ/1bV23ApULqD0tvTUymHccB2HJVWhDS
	 flvIwpnCcMUHjeliW7o5uZmsIFhQWjrRlDl5hlMIQvAitNh0tOWVx1yhnUmeHO7mz4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=GPEj5SZP;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7898606A334
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7898606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=GPEj5SZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796629720; x=1828165720;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WAiEbnL54uCGYcbeDTGUSCMgNYMc3yiH9p9bMI2oMMk=;
  b=GPEj5SZPKg615JoHy7ojqJmryKmh9KtPdoPvoi9SEXu874cvywToMhKs
   GLBk2MHDJ4i8a5PwBOLYDpGuB7dvvBx01Gv0seQYCN2lKLLYnlLEZ9AiZ
   tfFO9I+MfC/oqn9A48g8W4PJfrE41cLX32keRas6EUNuwlSmkCup7OvX3
   R6Yi3ocJyXeI5QvT1hmPgD4gGzouj55UrVzEpY749WKGddbCDRXc7zP8Q
   DxW41lxKRBYNY+ASAqvC1W9kfCnKQwemdj+Sy83hXSTwjhDv7Tv6Lf0Ab
   BCCOcq8bVukT4Ecb8+pVztm15IU7t3JOOhLx7eZb9Hde5v6kohmhg0e2J
   w==;
X-CSE-ConnectionGUID: x4sD5irPT8Sf4GXMv9AZbA==
X-CSE-MsgGUID: xkZ/HLG0SgaHUP6kELYORA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="67547153"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 00:48:39 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 00:48:38 -0700
Received: from che-ll-i17164.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 00:48:35 -0700
From: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
	<linux@armlinux.org.uk>
CC: <netdev@vger.kernel.org>, <UNGLinuxDriver@microchip.com>,
	<Parthiban.Veerasooran@microchip.com>, Parthiban Veerasooran
	<parthiban.veerasooran@microchip.com>
Subject: [PATCH net-next v5 3/5] microchip: lan865x: enable PHY interrupt via virtual IRQ
Date: Mon, 7 Dec 2026 13:18:15 +0530
Message-ID: <20261207074817.735437-4-parthiban.veerasooran@microchip.com>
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

The LAN865X integrates the PHY directly into the MAC-PHY SPI device.
The PHY has no dedicated interrupt line; its interrupt is always
delivered as the PHYINT bit in STATUS0.

Pass the OA_TC6_PHY_INT quirk flag to oa_tc6_init() to enable the
virtual IRQ infrastructure. This lets phylib operate in interrupt mode
and drives the PHY driver's config_intr/handle_interrupt callbacks for
the LAN865X internal PHY.

This completes the collision-detection fix started in "net: phy:
microchip_t1s: fix collision detection on PLCA status change"; without
this patch (and its prerequisite, "net: ethernet: oa_tc6: deliver the
PHY interrupt to phylib"), LAN865X stays on that commit's polling-based
CDEN synchronization/fallback instead of tracking PLCA transitions
dynamically.

CDEN is synchronized to the live PLCA status when lan86xx_config_intr()
runs during phy_enable_interrupts(), then tracked on each subsequent
PLCA transition via lan86xx_handle_interrupt(). This reduces the CDEN
resync latency from the phylib poll interval (~1 s) to interrupt latency,
ensuring CDEN is updated promptly on each PLCA transition rather than
waiting for the next read_status() poll.

Fixes: 78341049fbcd ("net: phy: microchip_t1s: configure collision detection based on PLCA mode")
Signed-off-by: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>
---
 drivers/net/ethernet/microchip/lan865x/lan865x.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/microchip/lan865x/lan865x.c b/drivers/net/ethernet/microchip/lan865x/lan865x.c
index d7e5dfc22396..bd670c1c5d47 100644
--- a/drivers/net/ethernet/microchip/lan865x/lan865x.c
+++ b/drivers/net/ethernet/microchip/lan865x/lan865x.c
@@ -332,6 +332,7 @@ static const struct net_device_ops lan865x_netdev_ops = {
 
 static int lan865x_probe(struct spi_device *spi)
 {
+	struct oa_tc6_quirks tc6_quirks = {};
 	struct net_device *netdev;
 	struct lan865x_priv *priv;
 	int ret;
@@ -348,7 +349,8 @@ static int lan865x_probe(struct spi_device *spi)
 
 	netdev->netdev_ops = &lan865x_netdev_ops;
 
-	priv->tc6 = oa_tc6_init(spi, netdev, NULL);
+	tc6_quirks.quirk_flags = OA_TC6_PHY_INT;
+	priv->tc6 = oa_tc6_init(spi, netdev, &tc6_quirks);
 	if (IS_ERR(priv->tc6)) {
 		ret = PTR_ERR(priv->tc6);
 		goto free_netdev;
-- 
2.43.0

