Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098851;
	b=e07bqSqYjFdDcII+lF7DjxMuRW1gIJta+ielV62QpUw3DgbJm696sXb+SKx/yDf9vuuy
	 qndrnZkTIXBKahpwO4Lk/u3ckb+pcS2Y98C7nUevPfPiIkLidY553vw7bc4OUkXZXQInB
	 1SasnwL3/sV/RF4+rMYeAko7kaAgRihAQh+XeF4ZRn+BQHMXGkGpvmHDgoQ/B5rDMen/+
	 M58akXOLEZ53alSVGflnkPKE8Go4Kcm+lKfXhrSKimTSNC60KXYXJGg4rIbLmk3eqBN2H
	 O+hw7dwzDhRbVNZbuaK8I6eQtfvGukOoclGOiWKxP1amBBwNBGHFFxuqM0MFDS1Gfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098851;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qTZSaC+4YuDywNTBTkPXLA3aqSGHPAGOD3/dHYXENTQ=;
	b=PaFWkf3XQ5pNSZMbQWzahMhcsKSLIbe3aNfYuVPiPfdBTicgdosLPuG/uc0zqXuIhy3+
	 OFh5dURaaH4SZYgTe5GdyiNY1LroGSFR+T69IRN8h4WWV2qh+eugqnTeLXfY8ObXTzfcP
	 aRwB3HlSFyWMiukf2FUhcFbwHeOVPQi1kWno/y3h4LrRmkaU+uG+Z3LJLdqkjNs28YecJ
	 jOxM7Q82vvTYWLzxj7DSELLyqn9TsgIZXpvsgFlrpIXxBJBkt71Ha9c1KWqQweBCbL32K
	 YbyIgPqlIaRtHB98Fh9ELGEzF3AwwIDrsiuu0g4VcBsu5r9f+Ha7EVCvfiJUOd0F3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="IXn9m/QO";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1160D606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 04:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1160D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IXn9m/QO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=qTZSaC+4YuDywNTBTkPXLA3aqSGHPAGOD3/dHYXENTQ=;
	b=IXn9m/QOyfG3GlOaxRtApWzEIxBzFXaul7iIy+p03LD46KlXDnPR5Hrv24wiIv
	YyALpM2V4VnaHSY8g45DHgSa1jZKr1iH/Kp98fzoPYGm0V132z/H8gURt7hEn3PA
	AJ2IjwW6N4fCIEcQfApqqK2OEVGJMFK7kA2UzXVSc8csU=
Message-ID: <8e19948b-2376-4913-82cc-281bd924c668@163.com>
Date: Tue, 1 Dec 2026 12:19:54 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] prepare MDIO callers for -EPROBE_DEFER from
 __mdiobus_register()
To: andrew@lunn.ch, hkallweit1@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: linux@armlinux.org.uk, netdev@vger.kernel.org,
 netdev-bot+sashiko@kernel.org
References: <20261130023745.820141-1-18255117159@163.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <20261130023745.820141-1-18255117159@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PygvCgCnJI3rSg5rc8zkJA--.60071S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF4xWw4rGw1fXr4fArW3GFg_yoW7Jr45pa
	yUJryfZryktr45Zan7Ja10yF98X3ZxK3y5Kry5Z393XryDZFy7Gr1DGFW7uFnrXrW5GF1a
	qF4UAw13CFn8J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR5rchUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7Awsz2sOSuzJPwAA32

Hi sashiko,


Thank you for the review. The High issues are valid.

v2 will:
- drop the smsc9420 change, since its mdiobus_register() call is in
   ndo_open rather than a probe path, and the v1 version could return
   success after a PHY probe failure;
- reword the lantiq_etop and smsc911x commit messages so they no longer
   overclaim deferral from async context;
- fix the dev_err_probe() cleanup to keep netdev_err()/dev_err() at
   call sites that run before register_netdev() or discard the error,
   and fix the line-length warnings.


Best regards,
Hans

On 11/30/26 10:37, Hans Zhang wrote:
> This series prepares the networking side for a follow-up phylib change
> that will make __mdiobus_register() return -EPROBE_DEFER when called
> from async probe context.
> 
> Patches 1-3 fix three callers that currently convert any
> mdiobus_register() error into a hard -ENXIO error.  Those callers would
> otherwise break the deferred-probe path.
> 
> Patch 4 converts the networking callers of mdiobus_register(),
> of_mdiobus_register() and devm_mdiobus_register() to dev_err_probe() so
> that a deferred probe does not print a misleading error message.
> 
> The actual phylib core change will be sent separately once these
> prerequisite fixes are accepted.  The powerpc/pasemi caller is also sent
> separately to the powerpc maintainers.
> 
> ---
> For context, the earlier discussion is here:
> https://patchwork.kernel.org/project/netdevbpf/patch/20261124070753.25972-1-18255117159@163.com/
> 
> and Andrew's guidance for this series is here:
> https://lore.kernel.org/all/fbb18cc8-9ea1-49f3-a550-98d7801baf75@lunn.ch/
> ---
> 
> Hans Zhang (4):
>    net: ethernet: lantiq_etop: propagate mdiobus_register() errors
>    net: ethernet: smsc911x: propagate mdiobus_register() errors
>    net: ethernet: smsc9420: propagate mdiobus_register() errors
>    net: use dev_err_probe() for MDIO bus registration errors
> 
>   drivers/net/dsa/microchip/ksz_common.c                     | 4 ++--
>   drivers/net/dsa/microchip/lan937x_main.c                   | 4 ++--
>   drivers/net/dsa/mt7530.c                                   | 2 +-
>   drivers/net/dsa/mv88e6xxx/chip.c                           | 2 +-
>   drivers/net/dsa/ocelot/felix_vsc9959.c                     | 2 +-
>   drivers/net/dsa/ocelot/seville_vsc9953.c                   | 2 +-
>   drivers/net/dsa/realtek/rtl83xx.c                          | 4 ++--
>   drivers/net/ethernet/agere/et131x.c                        | 2 +-
>   drivers/net/ethernet/altera/altera_tse_main.c              | 4 ++--
>   drivers/net/ethernet/amd/au1000_eth.c                      | 2 +-
>   drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c                | 2 +-
>   drivers/net/ethernet/asix/ax88796c_main.c                  | 2 +-
>   drivers/net/ethernet/broadcom/b44.c                        | 2 +-
>   drivers/net/ethernet/broadcom/bcm63xx_enet.c               | 2 +-
>   drivers/net/ethernet/broadcom/bgmac-bcma-mdio.c            | 2 +-
>   drivers/net/ethernet/broadcom/tg3.c                        | 2 +-
>   drivers/net/ethernet/davicom/dm9051.c                      | 2 +-
>   drivers/net/ethernet/ethoc.c                               | 2 +-
>   drivers/net/ethernet/faraday/ftgmac100.c                   | 2 +-
>   drivers/net/ethernet/freescale/enetc/enetc_pf_common.c     | 2 +-
>   drivers/net/ethernet/freescale/xgmac_mdio.c                | 2 +-
>   drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c    | 4 ++--
>   drivers/net/ethernet/hisilicon/hns_mdio.c                  | 2 +-
>   drivers/net/ethernet/ibm/emac/core.c                       | 4 ++--
>   drivers/net/ethernet/lantiq_etop.c                         | 5 ++---
>   drivers/net/ethernet/marvell/mvmdio.c                      | 2 +-
>   drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_mdio.c | 2 +-
>   drivers/net/ethernet/meta/fbnic/fbnic_mdio.c               | 2 +-
>   drivers/net/ethernet/oa_tc6.c                              | 2 +-
>   drivers/net/ethernet/qualcomm/emac/emac-phy.c              | 4 ++--
>   drivers/net/ethernet/rdc/r6040.c                           | 2 +-
>   drivers/net/ethernet/samsung/sxgbe/sxgbe_mdio.c            | 2 +-
>   drivers/net/ethernet/smsc/smsc911x.c                       | 3 ++-
>   drivers/net/ethernet/smsc/smsc9420.c                       | 3 ++-
>   drivers/net/ethernet/socionext/netsec.c                    | 4 ++--
>   drivers/net/ethernet/socionext/sni_ave.c                   | 2 +-
>   drivers/net/ethernet/sunplus/spl2sw_mdio.c                 | 2 +-
>   drivers/net/ethernet/tehuti/tn40_mdio.c                    | 4 ++--
>   drivers/net/ethernet/xilinx/xilinx_emaclite.c              | 2 +-
>   drivers/net/mdio/mdio-aspeed.c                             | 2 +-
>   drivers/net/mdio/mdio-bcm-iproc.c                          | 2 +-
>   drivers/net/mdio/mdio-bcm-unimac.c                         | 2 +-
>   drivers/net/mdio/mdio-ipq4019.c                            | 2 +-
>   drivers/net/mdio/mdio-mux-bcm-iproc.c                      | 2 +-
>   drivers/net/mdio/mdio-mux-bcm6368.c                        | 2 +-
>   drivers/net/mdio/mdio-pic64hpsc.c                          | 2 +-
>   drivers/net/mdio/mdio-regmap.c                             | 2 +-
>   drivers/net/mdio/mdio-thunder.c                            | 2 +-
>   drivers/net/pcs/pcs-xpcs-plat.c                            | 2 +-
>   drivers/net/pcs/pcs-xpcs-rk.c                              | 2 +-
>   drivers/net/usb/asix_devices.c                             | 2 +-
>   drivers/net/usb/ax88172a.c                                 | 2 +-
>   drivers/net/usb/lan78xx.c                                  | 2 +-
>   drivers/net/usb/smsc95xx.c                                 | 2 +-
>   54 files changed, 66 insertions(+), 65 deletions(-)
> 
> 
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5

