Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006334;
	b=o4i4C860mBRjiFWbb3O250LvyY2nOMRO2OeUtJhfs50nwvnhekZdtmeprZRredxWYeEq
	 bs6WOXzWtt06ypaeXP+4DsFkei6V6BAU39a51ppIr/eymFj/dImH6XdlkAODJDRpxjyD4
	 ywDrBD2ogDOMKScv0FpWcogQofnlKmekmq6aj+O7MH2/kGpw/Ry/odZP8PaTT59DJSITK
	 PMd3caO7c9G6D2rzDzxizYr8+uruTpwRz6PMwrqGf/WDpGlvpWq+n7PHZl+lFZX6oCwZs
	 AO5IxU0+UxZkH4GojrRLB8G9wM4IKjyE5vv4nMGq4Tc+QdmaoIXx9I+G6v65HJXkYzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006334;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FlGZqc9YWL5Mkh7K1k5NXkFuPW6tElrC5WUJXtwS2AI=;
	b=RioAv6iEdMO7+f7bdZMeVMIkg0T/Uon1bkuYgE8z99p4rH8A4Aq5kjg9P1N54Z3UQ1E9
	 0854GC/t4YM+QZNzc7HyRYCJFRzNPltoO56vi6Vplo+ffuiM9LGfgZJZw80yZqpRkI3tz
	 uJ7T9DLW5FQeG9WGXT+7yFZnE65P/TAyb4T5r/kZiie5uXsEfbatNvZ61ar+SCJoSwh+z
	 HHJHYRkiiPs6I4tj4B71Jj7HJ6FD8wR9rw/WTqFT0q7BLQPV0pxxbeJ60PRcz+4oa4I5V
	 GS+wn111KhnO0papjdsVclLMLsyOH4HwLNVO63auwk8AnpTJw59XrPovpwHpotUhUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=REpXzUid;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A635606A33B
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A635606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=REpXzUid
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fl
	GZqc9YWL5Mkh7K1k5NXkFuPW6tElrC5WUJXtwS2AI=; b=REpXzUidaClqHa9ZKw
	TCqI82VvHWEzwvr7neJYGAQI7+bSuuBhmaoM8Dno6EOgDMvEbWKFgZ7HX7z6eHZ4
	GnliRYBVUyDH54r9RttVlUKI1I0/g6gqct7ykK/ImvWhJvLD0t4bUcNJ1EXd+DUT
	55ahFubHVq8lJhs8TnMYeqMV4=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDH7wOH4Qxrij_ZLw--.6755S2;
	Mon, 30 Nov 2026 10:38:01 +0800 (CST)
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
Subject: [PATCH 0/4] prepare MDIO callers for -EPROBE_DEFER from __mdiobus_register()
Date: Mon, 30 Nov 2026 10:37:41 +0800
Message-ID: <20261130023745.820141-1-18255117159@163.com>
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
X-CM-TRANSID:_____wDH7wOH4Qxrij_ZLw--.6755S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw13Xr45AryfGw17uw1rWFg_yoWrAF1xpF
	WUA34fZrn3tr43Za1kJa18Cas8X3ZxKFWY9ryfZ395X3Z5AFyUJr1UKFWUur1qqrWUJF1a
	yr4UAw13CF9xA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUUDG5UUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wt4HGsM4YsF3wAA3T

This series prepares the networking side for a follow-up phylib change
that will make __mdiobus_register() return -EPROBE_DEFER when called
from async probe context.

Patches 1-3 fix three callers that currently convert any
mdiobus_register() error into a hard -ENXIO error.  Those callers would
otherwise break the deferred-probe path.

Patch 4 converts the networking callers of mdiobus_register(),
of_mdiobus_register() and devm_mdiobus_register() to dev_err_probe() so
that a deferred probe does not print a misleading error message.

The actual phylib core change will be sent separately once these
prerequisite fixes are accepted.  The powerpc/pasemi caller is also sent
separately to the powerpc maintainers.

---
For context, the earlier discussion is here:
https://patchwork.kernel.org/project/netdevbpf/patch/20261124070753.25972-1-18255117159@163.com/

and Andrew's guidance for this series is here:
https://lore.kernel.org/all/fbb18cc8-9ea1-49f3-a550-98d7801baf75@lunn.ch/
---

Hans Zhang (4):
  net: ethernet: lantiq_etop: propagate mdiobus_register() errors
  net: ethernet: smsc911x: propagate mdiobus_register() errors
  net: ethernet: smsc9420: propagate mdiobus_register() errors
  net: use dev_err_probe() for MDIO bus registration errors

 drivers/net/dsa/microchip/ksz_common.c                     | 4 ++--
 drivers/net/dsa/microchip/lan937x_main.c                   | 4 ++--
 drivers/net/dsa/mt7530.c                                   | 2 +-
 drivers/net/dsa/mv88e6xxx/chip.c                           | 2 +-
 drivers/net/dsa/ocelot/felix_vsc9959.c                     | 2 +-
 drivers/net/dsa/ocelot/seville_vsc9953.c                   | 2 +-
 drivers/net/dsa/realtek/rtl83xx.c                          | 4 ++--
 drivers/net/ethernet/agere/et131x.c                        | 2 +-
 drivers/net/ethernet/altera/altera_tse_main.c              | 4 ++--
 drivers/net/ethernet/amd/au1000_eth.c                      | 2 +-
 drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c                | 2 +-
 drivers/net/ethernet/asix/ax88796c_main.c                  | 2 +-
 drivers/net/ethernet/broadcom/b44.c                        | 2 +-
 drivers/net/ethernet/broadcom/bcm63xx_enet.c               | 2 +-
 drivers/net/ethernet/broadcom/bgmac-bcma-mdio.c            | 2 +-
 drivers/net/ethernet/broadcom/tg3.c                        | 2 +-
 drivers/net/ethernet/davicom/dm9051.c                      | 2 +-
 drivers/net/ethernet/ethoc.c                               | 2 +-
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
 drivers/net/ethernet/oa_tc6.c                              | 2 +-
 drivers/net/ethernet/qualcomm/emac/emac-phy.c              | 4 ++--
 drivers/net/ethernet/rdc/r6040.c                           | 2 +-
 drivers/net/ethernet/samsung/sxgbe/sxgbe_mdio.c            | 2 +-
 drivers/net/ethernet/smsc/smsc911x.c                       | 3 ++-
 drivers/net/ethernet/smsc/smsc9420.c                       | 3 ++-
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
 drivers/net/mdio/mdio-thunder.c                            | 2 +-
 drivers/net/pcs/pcs-xpcs-plat.c                            | 2 +-
 drivers/net/pcs/pcs-xpcs-rk.c                              | 2 +-
 drivers/net/usb/asix_devices.c                             | 2 +-
 drivers/net/usb/ax88172a.c                                 | 2 +-
 drivers/net/usb/lan78xx.c                                  | 2 +-
 drivers/net/usb/smsc95xx.c                                 | 2 +-
 54 files changed, 66 insertions(+), 65 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.43.0

