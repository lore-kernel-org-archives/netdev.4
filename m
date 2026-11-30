Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036651;
	b=JtBvG9RcunZmbf1et7x2cEXwffqQiItesCKMuDQv3Gsv3QHR5NijrAfE/AzP6S7QtifQ
	 OH3rYQXGGqMN/CbL0nqWzDUGs36kyytcCCr0lMgdP4iGfQ5hZ2PSw9dYB4RY+dJQ1Ksea
	 GZs+lZR+cRBNS+1/C/29fq0ppEOcZ6CqILhkdmpzQHcoUCDBd2nV/Duz/u/QLnOKKUjvu
	 Bg6bAkc2Qf50s0Hb482BDS0Ynh1ITYdjdEtSEO8ID6IJKFG9q3ryoGB6vi28pIayDEuSa
	 b6cjJrutvATKLD7ynPkpdyk8dPEqWYdgsGPCv1vQmbdBB0Ouh+cK/k3aPi7Etwn2+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gx4HIT/8Au/p5WbAI5fpq+k4fqAt/PP751PIlzU4XX0=;
	b=Ztk8rxDV0LRy87cccUUIQuwAV26XxPExBEYOV5EZxZ1QZAA7/M4pemcn26ZMj2WR5oTm
	 RuvMUhY71+SMplnWLtXuWJKcvDMrC4XYa1V9gS0TLxDFL7HLgQJfTlFm1jdsN1M7dc6Ox
	 WUdJcsskWGqAjHoLuSyqp71xxqFwIqS1ncRFzGEjF+yvVbfStoILt7FfYBhkDmahWYZ+2
	 doGpbzctzpfL022/h0P/wKTkLknJT1Q1OVOOaqobE8M50yGkp0G8PgnYLEf5ilB2sdp6z
	 Q6A/NKfLaj7XCwy6Nmn32MxLz7PTBt3BZ++mMEfHSivL7O62JlEb7cWVOe1sF5Wlbyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQuU5620;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2EB606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2EB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQuU5620
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5ec20398b05so8536325e0c.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036650; x=1796641450; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gx4HIT/8Au/p5WbAI5fpq+k4fqAt/PP751PIlzU4XX0=;
        b=yQuU5620jsYdjSpfmCp4v5qvvqChsDj67IegCyBrVN9O5yY3wcjEhRi9/kKQdRtmE6
         82vveTIqEbvcAFEKET/kxqCVZIr9nRd9T6QaZYAmk6ySOQkEhSNT0BZVxWBjM8p9o/PI
         5el2buuTEUMX7QwEear4m/ndq85Cj32gfhViQeN5DqwfhPNnDTB8+YnJguDT4MD7rVV1
         1DRWl+lnmv7NXruVUNxNsKOp/A96efzsr+nKFYUS1yibbROe2dPDTwweL0e/V3DDft4u
         bxlsEIgQ2lJcWvO6GzbZTD/gJrXz7xKoGEEARE7Na+zpcfHLqmtjW0Yk4AGGTV0UZyvQ
         XAlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036650; x=1796641450;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gx4HIT/8Au/p5WbAI5fpq+k4fqAt/PP751PIlzU4XX0=;
        b=WutTcrL7PtsOx7UHU7yh2r22cmKCNwuHof+w2sL27xQT3XrHG8zv9ZI5JIStQMzfKM
         sadGxojRfMjDLaHSVe1WqM2irije8+79IidoqVVKXsGjxpXlFg/sgzvcJ1Ue+4XOj+VY
         2ccCUr+f+PnNsSNWdaoNM2YSzYE/WCRqptewUNAkR8fdubeUpGS0Nj7RJl0gBO7TYEw5
         DilML4yBf8D4jRuLgnmBD4fC1chzL0UDzAeS5tGNs6NXOGVOdub+Q+OT1riKEj+kFbXu
         iLY9dphiMVEjvIg9WxMUJA00+zPDJR2puDLIXk32/2dNOOwEAiy/duHOCFivbzN8XLKH
         i/rg==
X-Forwarded-Encrypted: i=1; AL+hErEbnXRxJKN1BgEconqHRcjhksoQ6pAO87iUFwm7aTm9e76wxg3LG6RNXsfzg8JdEd1EHyZD+W4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tbzZt4IRyP1YYPVHKkRiYEZEx+ysJ8dpf+nWRFYog+oZhqFCz
	XCjAhk94grBwIhSEp3ChD6Kk8A2KPJzEojgvryn5yCJZC+kCluabtREP
X-Gm-Gg: AZFdTZdQReWhJ7cKe0Uf2numOXdVFlUJ8MO/zdv/6aKEIZyGGdN0y9Qj/4D5YLOOUoh
	7UVY90juLrTr4tKt5m+6Xeh1eg17FWPqK5y9JDcBp2gpbsWf0lZEQvyCQG4J9b5hT68mCVNU5fk
	q5YDX8LVc6aR1iqVZZw8Jo2JTGlAMKWOamJMP6F7Kn7uMNdXKeMJIUUa3kdDcGEWcLiOZgi7sWe
	aI6bJBKulHm39ZsuGW+VuGuQ0DntGw19T8OFgmdbIqgdNnx49uiKmdiNnqophbr7Ejsko1i989e
	KNEYpM4WCLBUVdjTl1uJfFWFjwKNIJL9uUGuScU/aGBOK6sRfqvflpXjcyZzTXplp6TOLoVBe2U
	C5Qd+CO/fpmeFOtgz030EzpdtX6SRhtBgkop/P20kU1jbCui2cCE/6rFYYe7tIdFzGY/2CyxX82
	XwOx9wr8ZCehNucoDDUeWYnCN/WKaeGFs2s2VP0fPo2E8WO6WuqUEt/8b580bDKmNlC3f0y4ugz
	znFuz2tdgOcmHRobsbKqksakzTm9VmZhU86/iMyHEq1NhIF0QvJAhnPsxN3W+u6lQ5h0D9VTi+Z
	psZX6BVGACpzbNiwQgRWzwbomf7b7Zhpf2s=
X-Received: by 2002:a05:6122:78e:b0:5ea:e18b:32e3 with SMTP id 71dfb90a1353d-5ee8af747a9mr20318833e0c.15.1796036649871;
        Mon, 30 Nov 2026 03:04:09 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:09 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Subject: [PATCH net-next 0/5] net: ethernet: ti: am65-cpsw: Add
 10GBASE-R/XFI support for J784S4
Date: Mon, 30 Nov 2026 08:02:42 -0300
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIANJXDWsC/x3NwQrCMAyA4VcZORtYpoTNVxEPcU01oF1tu1EYe
 3eLx+/y/ztkTaYZrt0OSTfLtoQGOnUwvyQ8Fc01w9APTESMG6F8V3sLyocnFOewesO8xrikgv4
 8To+55wuNDC0Sk3qr/8ENghYMWgvcj+MHWTLX1HoAAAA=
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=2326;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=p2CVGN7T8TeFWwvpRfin5099B1JZmay8YQWFlA0iiBY=;
 b=wBXrk+lWgdDEi8yQnUZ/yyzcJFSa5R0FSPE1loDcN341nAaiK9Jp8GO9mpB7VMKWtr4dRMA3b
 L2241UQwqTQAKoNGKeE4McgmNvUqer7JgvYXhR9BO5vKabs5fmRg6n9
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

This patch series adds support for the 10GBASE-R network protocol over
XFI for the TI J784S4 SoC family. The J784S4 has a CPSW9G with support
for USXGMII/XFI on ports 1 and 2.

The patches introduce the following changes:

 - Patch 1: Make phy-gmii-sel accept 10GBASE-R using the shared
   USXGMII/XFI encoding, and enable it for J784S4.

 - Patch 2: Advertise asymmetric pause support for the CPSW MAC, this
   applies to all CPSW instances, and allows phylink to bring up a link
   when the PHY is connected to a lower-speed link partner.

 - Patches 3–4: Add support for 10GBASE-R on the CPSW driver and add a
   PCS for 10GBASE-R ports, so that phylink can bring up a link when
   running in in-band mode. The USXGMII portion of the code is left
   unchanged.

 - Patch 5: Enable 10GBASE-R for the J784S4.

Patch 1 touches the TI gmii-sel PHY driver, while the rest of the series
is for netdev. Vinod, if you ack the first patch, could it go through
the net-next tree to simplify the merge process?

This series was tested on a Toradex Aquila AM69 mated with the Lotus
Carrier Board. The Lotus Carrier Board has an SFP+ cage that connects to
the J784S4 CPSW port 2, on SERDES2 lane 3. An SFP-10G-T copper module
(AQR113C PHY) was plugged into the cage, and connected to a 10Gbit/s link
partner.

The Device Tree for the Lotus Carrier Board with the Aquila AM69 will
follow in a later patch series to the TI tree.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---
Leonardo Costa (4):
      phy: ti: gmii-sel: Add 10GBASE-R mode for J784S4
      net: ethernet: ti: am65-cpsw: Add 10GBASE-R support
      net: ethernet: ti: am65-cpsw: Add PCS for 10GBASE-R ports
      net: ethernet: ti: am65-cpsw: Enable 10GBASE-R/XFI mode for J784S4 CPSW9G

Matheus Barbosa (1):
      net: ethernet: ti: am65-cpsw: advertise asymmetric pause support

 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 75 ++++++++++++++++++++++++++++++--
 drivers/net/ethernet/ti/am65-cpsw-nuss.h |  2 +
 drivers/phy/ti/phy-gmii-sel.c            |  5 ++-
 3 files changed, 77 insertions(+), 5 deletions(-)
---
base-commit: e20f88c4f08bc9dba09c48ddc9806015f79fb20b
change-id: 20261116-v1-aquila-am69-add-xfi-support-f389bc064186

Best regards,
-- 
Leonardo Costa <leonardo.costa@toradex.com>

