Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099041;
	b=NnQjdKqpv7lyZ6Sq42D/7eGdp/DcP0gDHkUTe+MiMlXTmO32aonlbjqPtmXu/F4zZZxu
	 nFmZ76JETZL3jAgfyNuLDaflFrD2aJ4eRHfy2ta03NTmTn41JBwHB5flr+ZwHEMFZqBdx
	 1BeHhPfffIJPG1djK506ItRf4MuN98IWHnDD3EOk9tgicz3/LWFUBtcXZw1v460xtUrkt
	 6j6w6w6WzKc5zTzPinnLBT4bNITWu4HZdY0g+Qv0O5b0qYO/dopw59e9W1vKvJ+OmXMyE
	 F6qu+6MBEwhtU7Jp4gBWkRGxqdFIwf6ol3DmS+XCWs1PPpHPuBzEmc9F6p0izC6Ul/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099041;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XYQsVaIqXBkxMW4pC2YBjA0wDTtk7NGgbwSpVoutnug=;
	b=4YKPKKExOKnYGtv82bTUG4dun2s/HO2qkPqqiZ9t0nFTRJWeU+Pi8bXsJxj6jIsXJkYb
	 RuXrWHk4BqXHjtDvrYFMsROz3ZAroAA9FUEh/MenMTplUzZEj0NhJh2c+cuqzZNjjwY6I
	 c6bTyFTp6sJHrNputidRs20m82GHMOxslPehL0Y6xJQCgjwaLrHg0Y4zVwsgeEq5nyRoP
	 D1h3xxNOBY11rSuxT+N54nV9MxZKUoC49mdfV12U1Yp4shnvnRHgfiXVYl7QIQ8chZ74l
	 UVn0d3SbJ7SGZzyEF1xc+Sw0uyDoI0jfD94CL6ycHU7B/Wo9PRas1n1EYM1f888Mh0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="b1Fd/n2h";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E69606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 04:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E69606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b1Fd/n2h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XY
	QsVaIqXBkxMW4pC2YBjA0wDTtk7NGgbwSpVoutnug=; b=b1Fd/n2hauvyJyIkQ/
	xFYqXOQAy3xbpTrpfVmBcF/43i6tHi3wG7q7vOubDKXlEpjkd2K96/r/GT2BgbGi
	1L8RogdF6Rxg7MQhuDrIPWG6wv49SDT5XCJI0zYFVroqNHFCvieHS0BGQKIstWw4
	tCcfwOVOOlgxEadCl8xcIgURM=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_yStSw5rwvW2Lg--.24528S2;
	Tue, 01 Dec 2026 12:23:15 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH v2 0/3] prepare MDIO callers for -EPROBE_DEFER from __mdiobus_register()
Date: Tue,  1 Dec 2026 12:22:59 +0800
Message-ID: <20261201042302.846523-1-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3_yStSw5rwvW2Lg--.24528S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw13Xr45AF4xAw1kCw15Jwb_yoWrWr1fpF
	WUJ34Svrn7tr43Za1kJa18Cas8X3ZrKayY9ryfZ393Xas5AFyUJr1UKFWj9r1qgrWUJ3Wa
	yr4UAw13CF98A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUjD7xUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6xNdAWsOS7Pr0QAA3D

This series prepares the networking side for a follow-up phylib change
that will make __mdiobus_register() return -EPROBE_DEFER when called
from async probe context.

Patch 1 propagates the real mdiobus_register() error in lantiq_etop.
Patch 2 does the same for smsc911x, where board-file or out-of-tree
GPIO lookup tables can make deferral possible.

Patch 3 converts the networking callers that are in a real probe
context to dev_err_probe(), so deferred probes do not print a
misleading error message.  Callers that run before their net_device is
registered, or that drop the error, keep their existing dev_err() or
netdev_err() calls.

Changes in v2:
- Drop the smsc9420 change: its mdiobus_register() call is in ndo_open
  rather than a probe path, so deferral is not applicable there, and the
  v1 version could return success after a PHY probe failure.
- Reword the lantiq_etop and smsc911x commit messages so they no longer
  claim that these drivers defer from async context.
- In the dev_err_probe() cleanup, keep netdev_err()/dev_err() at call
  sites that run before register_netdev() or that discard the error, and
  fix the line-length warnings.

The actual phylib core change and the powerpc/pasemi caller will be sent
separately.

v1 series:
https://patchwork.kernel.org/project/netdevbpf/cover/20261130023745.820141-1-18255117159@163.com/

Hans Zhang (3):
  net: ethernet: lantiq_etop: propagate mdiobus_register() errors
  net: ethernet: smsc911x: propagate mdiobus_register() errors
  net: use dev_err_probe() for MDIO bus registration errors

 drivers/net/dsa/microchip/ksz_common.c                     | 4 ++--
 drivers/net/dsa/microchip/lan937x_main.c                   | 4 ++--
 drivers/net/dsa/mt7530.c                                   | 2 +-
 drivers/net/dsa/mv88e6xxx/chip.c                           | 2 +-
 drivers/net/dsa/ocelot/felix_vsc9959.c                     | 2 +-
 drivers/net/dsa/ocelot/seville_vsc9953.c                   | 2 +-
 drivers/net/dsa/realtek/rtl83xx.c                          | 4 ++--
 drivers/net/ethernet/agere/et131x.c                        | 2 +-
 drivers/net/ethernet/amd/au1000_eth.c                      | 2 +-
 drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c                | 2 +-
 drivers/net/ethernet/asix/ax88796c_main.c                  | 2 +-
 drivers/net/ethernet/broadcom/b44.c                        | 2 +-
 drivers/net/ethernet/broadcom/bcm63xx_enet.c               | 2 +-
 drivers/net/ethernet/broadcom/bgmac-bcma-mdio.c            | 2 +-
 drivers/net/ethernet/broadcom/tg3.c                        | 2 +-
 drivers/net/ethernet/davicom/dm9051.c                      | 2 +-
 drivers/net/ethernet/faraday/ftgmac100.c                   | 2 +-
 drivers/net/ethernet/freescale/enetc/enetc_pf_common.c     | 2 +-
 drivers/net/ethernet/freescale/xgmac_mdio.c                | 2 +-
 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c    | 4 ++--
 drivers/net/ethernet/hisilicon/hns_mdio.c                  | 2 +-
 drivers/net/ethernet/ibm/emac/core.c                       | 4 ++--
 drivers/net/ethernet/lantiq_etop.c                         | 5 ++---
 drivers/net/ethernet/marvell/mvmdio.c                      | 2 +-
 drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_mdio.c | 2 +-
 drivers/net/ethernet/meta/fbnic/fbnic_mdio.c               | 2 +-
 drivers/net/ethernet/qualcomm/emac/emac-phy.c              | 4 ++--
 drivers/net/ethernet/rdc/r6040.c                           | 2 +-
 drivers/net/ethernet/smsc/smsc911x.c                       | 3 ++-
 drivers/net/ethernet/socionext/netsec.c                    | 4 ++--
 drivers/net/ethernet/socionext/sni_ave.c                   | 2 +-
 drivers/net/ethernet/sunplus/spl2sw_mdio.c                 | 2 +-
 drivers/net/ethernet/tehuti/tn40_mdio.c                    | 4 ++--
 drivers/net/ethernet/xilinx/xilinx_emaclite.c              | 2 +-
 drivers/net/mdio/mdio-aspeed.c                             | 2 +-
 drivers/net/mdio/mdio-bcm-iproc.c                          | 2 +-
 drivers/net/mdio/mdio-bcm-unimac.c                         | 2 +-
 drivers/net/mdio/mdio-ipq4019.c                            | 2 +-
 drivers/net/mdio/mdio-mux-bcm-iproc.c                      | 2 +-
 drivers/net/mdio/mdio-mux-bcm6368.c                        | 2 +-
 drivers/net/mdio/mdio-pic64hpsc.c                          | 2 +-
 drivers/net/mdio/mdio-regmap.c                             | 2 +-
 drivers/net/pcs/pcs-xpcs-plat.c                            | 2 +-
 drivers/net/pcs/pcs-xpcs-rk.c                              | 2 +-
 44 files changed, 54 insertions(+), 54 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.43.0

