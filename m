Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954687;
	b=nTzq29vfZW79DytPOnpeal27BtyYGFrkjYoNBvfCsuO/Sw49NYLHtsxPiEul5RTNEgmS
	 yWcU3SO/bMX4y1/2k9e0pBsXzk+PeJcKoKoHau/H5Ncs/rm1Og6331wBPND9NPHKxOvwG
	 bUrZVK4Xz/6VEgBnzXdqDDsyEdwQFQNwBDEpj3H24LQ9LP8aAaDLjcZ9ky9ik4SoDzGIm
	 0SaVR3H60ftjfnOcz+1MFVwySHhXu729adEsNKNVQtWD08+0dkU3tV5AorcPWN6q6J8yE
	 /Ch4U4p1QGzvqfNJZv74jpKL+1SJeQEHdVEhLMB0JeTpvz9NE2IFYRBjVPsti5dl6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fv9tbLKzar/FAooXOLjcU6TTOefvmyUMNSectrfaFaA=;
	b=i3EKz+djoaJwmd864yRcl3F5djOQSyEIg1ACtF7pLZiljr5SKBnYed5vc9yy/W43O9+r
	 x5XmuaObvgFEdrgMiI23ayOiCcaDZqFwgvEHO4diywXNMkXfoIGt9+yRiolUqP4p8hJzU
	 r+eMKpwLHNxX3XlegS6Tsg8JTR4pYsSfjF0MHk4pRMIuQbOppfS7RXTv85qQTNe9wCaL9
	 /qV2qvIKpnkir62/koTqh81WpQXx93VMSdYv/M9yaaAq6V1fhEXkKG03a3vTJsZYsO3Ah
	 Y9flZsvYOgzlkjDk1UFl1dgiTzdBwn/cd1XqizQQeN8e9Z0jiqtzRvI5uUbpfi8rnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+qi1r2E;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746DC606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+qi1r2E
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5df1f13so454672c88.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954685; x=1797559485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fv9tbLKzar/FAooXOLjcU6TTOefvmyUMNSectrfaFaA=;
        b=x+qi1r2Ex5rP4F8uNFBH/wbRIJmyIHKFf5j6PtvPosQqvoGY3MEzqGBSFzzgSwG/Rc
         lyQ5cbULl2apd73atA30YsNALl7GFkNYXwplYhOEVgAIdEaIjCYCBFOsdMSYCYpflL97
         2DEdloxTXzeE9wyOsiVSVAmvYrKvTMer5lOqZKqi0N6b9n5oORelujZgfPMmBGbUwNv0
         46zjXYr9uLd7HrqkrVixloYjlLRYj756s6qsxwLlQVsw1Buphc/v2XFqqbmWKHMaX16+
         2YQ0v7C2sXgkyrdCE2JKEDI1IDx0jrRuGCjkrDFh6XHB7amfFvRKT03XeRJNnltWLAz6
         EtVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954685; x=1797559485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fv9tbLKzar/FAooXOLjcU6TTOefvmyUMNSectrfaFaA=;
        b=Y2QRdqjAAXB2R4gyr/7qNeIg7tKIixDsxp8csAkAgAd/rEf8uz+580qZkereEfy75/
         CmuIymWxD7BVz0SG6xM5x3Tk7yGykN8xMWZ2pVQd5BXN4l0y2Kq2vFR2OJxFJ11q2Wig
         akeK2xxhj2cbn0GfZuIbwaljcj96QIa+kTCqeC0oYzHYxG2kfxMo+912nZr6QtaD3vyg
         pWzhpNH58oMjIRUtZHY4I4/qLmDu9INqL//NpOxEKXDuyrPxPyM1ibbbELSJP6xZMU5k
         J4NLOwCOIDRaLPMOVuF4tA2ARyiwKHketgwknHIEtBGf2xlTKaDcJrwNJuFXdtQaDug1
         mCQg==
X-Forwarded-Encrypted: i=1; AL+hErHnh0FskNr4+vQ8NsBbY0/Mh2ejFmvO0kxDuLikYIev+9tqzRocfZ5re3qXTVhLG3N5E+TRUTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ldSHG6iTnZQC5/rkm2DVhQSVLawC7ijczvngq5ZcedMZo7zSK
	Cp2IQIfp1j3KdJ7KstwpJ6koYozIPwMZLAp36qHpHMmwuM/jhps66j+J
X-Gm-Gg: AZFdTZcpbCguwZLO9BaD5Ziy2c0QQ6YdoMtzdbR0I8Lxyx4VSRODMpKVV0zWO3cPHuz
	6x5afk3s0Cg8/Rlgk9RYfiC3hI0WwxUdNMKhRATODEMtLe2DgH/+H7vyiAwE9mTdThpGyU4FWHp
	G780evfq1WT1+sar6eDD/6sm+aVA6OpiR04kV/KqHTucQVhoQX5pLEDY18gLimkHw8sz6b8WtPi
	ZCjVhlwSa9utgwxbyYjJw/DIAcQbbruK5Tc6Za3CWyT5H3vqBPkyXbiMln/JRTco6wunT4Xd0Ek
	kN/m7/67KNFp1NoeUIGvxDOQh7U/iCh0lX1CKhxws2ff3bxzeih5rLR2u46+pWjqWIBCTja7ur4
	W9VjsC81WT8wayWI2rtBQzWDNMPp6h9YPyDn0yEjxvpYkUSq0TwL99ASPw9+XjWQbXKdIGeQwrN
	gVKCzEzNVdGiYYEt5l0gpK4aIjMJTOH9uyOINhSGXlA6N8BRARoVab+XyjSjXdUjMkN3dzCoC7G
	w9THh6ZQzs98wgAgZW63r+b1l/LK7H1ZqcKFU1fCNsu8AXtlU0L7w9lhzogiOUSEiqRccqaaOx6
	R8LecD0+lnWdwHGVIgTqChTDCHni9mGzWd6NADqPjo7iXNGaixzSOB7CykE1dJc8aHC3mLvprJ5
	x5/A32TKf
X-Received: by 2002:a05:701a:c9c6:10b0:1b2:557a:aa12 with SMTP id a92af1059eb24-1b614d9a1d8mr1130205c88.15.1796954684819;
        Thu, 10 Dec 2026 18:04:44 -0800 (PST)
Received: from ?IPV6:2a03:83e0:1151:15:18db:c1e7:4974:be38? ([2620:10d:c090:500::4:183f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm488937c88.9.2026.12.10.18.04.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:04:44 -0800 (PST)
Message-ID: <b278120b-98b0-49dc-8a50-c2f2e0f13621@gmail.com>
Date: Thu, 10 Dec 2026 18:04:43 -0800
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
Subject: Re: [RFC net-next v2 1/1] net: ethernet: add MEN Z87 driver
To: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>,
 netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com,
 Filip Jensen <dev-Felipe.Jensen@duagon.com>
References: <20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com>
 <20261210135423.51961-2-dev-josejavier.rodriguez@duagon.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261210135423.51961-2-dev-josejavier.rodriguez@duagon.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 5:54 AM, Jose Javier Rodriguez Barbarin wrote:
> Add support for 16Z087 Ethernet core on MCB devices.
> 
> The MAC is based on the OpenCores design and connects to the PHY
> over MII. It supports 10/100 Mbps operation and half/full duplex
> with link management handled by phylink.
> 
> Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
> Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
> ---
>   MAINTAINERS                                   |    9 +
>   drivers/net/ethernet/Kconfig                  |    1 +
>   drivers/net/ethernet/Makefile                 |    1 +
>   drivers/net/ethernet/men/Kconfig              |   34 +
>   drivers/net/ethernet/men/Makefile             |    6 +
>   drivers/net/ethernet/men/z87/Makefile         |    8 +
>   .../net/ethernet/men/z87/men_z87_ethtool.c    |   63 +
>   drivers/net/ethernet/men/z87/men_z87_hw.h     |  217 +++
>   drivers/net/ethernet/men/z87/men_z87_i2c.c    |  233 ++++
>   drivers/net/ethernet/men/z87/men_z87_i2c.h    |   17 +
>   drivers/net/ethernet/men/z87/men_z87_main.c   | 1229 +++++++++++++++++
>   drivers/net/ethernet/men/z87/men_z87_main.h   |  118 ++
>   drivers/net/ethernet/men/z87/men_z87_phy.c    |  229 +++
>   drivers/net/ethernet/men/z87/men_z87_phy.h    |   17 +
>   drivers/net/ethernet/men/z87/men_z87_regs.h   |   94 ++
>   15 files changed, 2276 insertions(+)
>   create mode 100644 drivers/net/ethernet/men/Kconfig
>   create mode 100644 drivers/net/ethernet/men/Makefile
>   create mode 100644 drivers/net/ethernet/men/z87/Makefile
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_ethtool.c
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_hw.h
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.c
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.h
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.c
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.h
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.c
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.h
>   create mode 100644 drivers/net/ethernet/men/z87/men_z87_regs.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9336fa93ce38..8ca64c2670dc 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -18070,6 +18070,15 @@ L:	linux-watchdog@vger.kernel.org
>   S:	Maintained
>   F:	drivers/watchdog/menz69_wdt.c
>   
> +MEN Z087 ETHERNET ADAPTER DRIVER
> +M:	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
> +R:	Filip Jensen <dev-Felipe.Jensen@duagon.com>
> +L:	netdev@vger.kernel.org
> +S:	Maintained
> +F:	drivers/net/ethernet/men/Kconfig
> +F:	drivers/net/ethernet/men/Makefile
> +F:	drivers/net/ethernet/men/z87/*
> +
>   MESON AO CEC DRIVER FOR AMLOGIC SOCS
>   M:	Neil Armstrong <neil.armstrong@linaro.org>
>   L:	linux-media@vger.kernel.org
> diff --git a/drivers/net/ethernet/Kconfig b/drivers/net/ethernet/Kconfig
> index c2b0161d0bec..15ccaa66a3d4 100644
> --- a/drivers/net/ethernet/Kconfig
> +++ b/drivers/net/ethernet/Kconfig
> @@ -110,6 +110,7 @@ source "drivers/net/ethernet/litex/Kconfig"
>   source "drivers/net/ethernet/marvell/Kconfig"
>   source "drivers/net/ethernet/mediatek/Kconfig"
>   source "drivers/net/ethernet/mellanox/Kconfig"
> +source "drivers/net/ethernet/men/Kconfig"
>   source "drivers/net/ethernet/meta/Kconfig"
>   source "drivers/net/ethernet/micrel/Kconfig"
>   source "drivers/net/ethernet/microchip/Kconfig"
> diff --git a/drivers/net/ethernet/Makefile b/drivers/net/ethernet/Makefile
> index a306dae23bcb..84cdd52cb1eb 100644
> --- a/drivers/net/ethernet/Makefile
> +++ b/drivers/net/ethernet/Makefile
> @@ -58,6 +58,7 @@ obj-$(CONFIG_NET_VENDOR_LITEX) += litex/
>   obj-$(CONFIG_NET_VENDOR_MARVELL) += marvell/
>   obj-$(CONFIG_NET_VENDOR_MEDIATEK) += mediatek/
>   obj-$(CONFIG_NET_VENDOR_MELLANOX) += mellanox/
> +obj-$(CONFIG_NET_VENDOR_MEN) += men/
>   obj-$(CONFIG_NET_VENDOR_META) += meta/
>   obj-$(CONFIG_NET_VENDOR_MICREL) += micrel/
>   obj-$(CONFIG_NET_VENDOR_MICROCHIP) += microchip/
> diff --git a/drivers/net/ethernet/men/Kconfig b/drivers/net/ethernet/men/Kconfig
> new file mode 100644
> index 000000000000..7c318291ac5a
> --- /dev/null
> +++ b/drivers/net/ethernet/men/Kconfig
> @@ -0,0 +1,34 @@
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +#
> +# MEN MCB network device configuration
> +#
> +
> +config NET_VENDOR_MEN
> +	bool "MEN MCB ethernet devices"
> +	depends on I2C && MCB
> +	help
> +	  If you have a network (Ethernet) chipset belonging to this class,
> +	  say Y.
> +
> +	  Note that the answer to this question does not directly affect
> +	  the kernel: saying N will just cause the configurator to skip all
> +	  the questions regarding MEN ip cores. If you say Y, you will be asked
> +	  for your specific ip core/driver in the following questions.
> +
> +if NET_VENDOR_MEN
> +
> +config NET_MEN_Z087
> +	tristate "Z087 ethernet devices"
> +	depends on I2C
> +	depends on MCB
> +	select PHYLINK
> +	select MII
> +	select I2C_ALGOBIT
> +	help
> +	  If you have a Z087 ethernet network (Ethernet) card,
> +	  answer Y here.
> +
> +	  To compile this driver as a module, choose M here. The module
> +	  will be called men_z87_eth.
> +
> +endif #NET_VENDOR_MEN
> diff --git a/drivers/net/ethernet/men/Makefile b/drivers/net/ethernet/men/Makefile
> new file mode 100644
> index 000000000000..e1a926c34758
> --- /dev/null
> +++ b/drivers/net/ethernet/men/Makefile
> @@ -0,0 +1,6 @@
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +#
> +# Makefile for the MEN MCB network device drivers.
> +#
> +
> +obj-$(CONFIG_NET_MEN_Z087) += z87/
> diff --git a/drivers/net/ethernet/men/z87/Makefile b/drivers/net/ethernet/men/z87/Makefile
> new file mode 100644
> index 000000000000..7a8a2158af88
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/Makefile
> @@ -0,0 +1,8 @@
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +#
> +# Makefile for the MEN Z087 network device driver.
> +#
> +
> +obj-$(CONFIG_NET_MEN_Z087) += men_z87_eth.o
> +
> +men_z87_eth-y := men_z87_phy.o men_z87_ethtool.o men_z87_i2c.o men_z87_main.o
> diff --git a/drivers/net/ethernet/men/z87/men_z87_ethtool.c b/drivers/net/ethernet/men/z87/men_z87_ethtool.c
> new file mode 100644
> index 000000000000..8b8ce7809866
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_ethtool.c
> @@ -0,0 +1,63 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#include <linux/ethtool.h>
> +
> +#include "men_z87_main.h"
> +
> +static void z87_ethtool_get_drvinfo(struct net_device *dev,
> +				    struct ethtool_drvinfo *info)
> +{
> +	strscpy(info->driver, KBUILD_MODNAME, sizeof(info->driver));
> +}
> +
> +static u32 z87_ethtool_get_msglevel(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return READ_ONCE(np->msg_enable);
> +}
> +
> +static void z87_ethtool_set_msglevel(struct net_device *dev, u32 v)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	WRITE_ONCE(np->msg_enable, v);
> +}
> +
> +static int z87_get_link_ksettings(struct net_device *dev,
> +				  struct ethtool_link_ksettings *cmd)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return phylink_ethtool_ksettings_get(np->phy.phylink, cmd);
> +}
> +
> +static int z87_set_link_ksettings(struct net_device *dev,
> +				  const struct ethtool_link_ksettings *cmd)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return phylink_ethtool_ksettings_set(np->phy.phylink, cmd);
> +}
> +
> +static int z87_nway_reset(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return phylink_ethtool_nway_reset(np->phy.phylink);
> +}
> +
> +const struct ethtool_ops men_z87_ethtool_ops = {
> +	.get_drvinfo		= z87_ethtool_get_drvinfo,
> +	.get_link_ksettings	= z87_get_link_ksettings,
> +	.set_link_ksettings	= z87_set_link_ksettings,
> +	.nway_reset		= z87_nway_reset,
> +	.get_link		= ethtool_op_get_link,
> +	.get_msglevel		= z87_ethtool_get_msglevel,
> +	.set_msglevel		= z87_ethtool_set_msglevel,
> +};
> diff --git a/drivers/net/ethernet/men/z87/men_z87_hw.h b/drivers/net/ethernet/men/z87/men_z87_hw.h
> new file mode 100644
> index 000000000000..b52a6068ac7a
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_hw.h
> @@ -0,0 +1,217 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#ifndef _MEN_Z87_HW_H_
> +#define _MEN_Z87_HW_H_
> +
> +#include <linux/io.h>
> +#include <linux/netdevice.h>
> +#include <linux/bitfield.h>
> +
> +#include "men_z87_regs.h"
> +#include "men_z87_main.h"
> +
> +#define Z087_TBD_FLAGS_MASK   GENMASK(15, 0)
> +#define Z087_TBD_LEN_MASK     GENMASK(31, 16)
> +#define Z087_TBD_LEN_SHIFT    16
> +
> +static inline u32 z87_mmio_read32(unsigned long base, u32 reg)
> +{
> +	return readl((void __iomem *)(base + reg));
> +}
> +
> +static inline void z87_mmio_write32(unsigned long base, u32 reg, u32 val)
> +{
> +	writel(val, (void __iomem *)(base + reg));
> +}
> +
> +static inline u32 z87_read32(const struct net_device *dev, u32 reg)
> +{
> +	return z87_mmio_read32(dev->base_addr, reg);
> +}
> +
> +static inline void z87_write32(const struct net_device *dev, u32 reg, u32 val)
> +{
> +	z87_mmio_write32(dev->base_addr, reg, val);
> +}
> +
> +static inline void z87_set_mode_flags(const struct net_device *dev, u32 flags)
> +{
> +	z87_write32(dev, Z087_REG_MODER,
> +		    z87_read32(dev, Z087_REG_MODER) | flags);
> +}
> +
> +static inline void z87_clear_mode_flags(const struct net_device *dev, u32 flags)
> +{
> +	z87_write32(dev, Z087_REG_MODER,
> +		    z87_read32(dev, Z087_REG_MODER) & ~flags);
> +}
> +
> +static inline void z87_enable_irqs(const struct net_device *dev, u32 mask)
> +{
> +	z87_write32(dev, Z087_REG_INT_MASK,
> +		    z87_read32(dev, Z087_REG_INT_MASK) | mask);
> +}
> +
> +static inline void z87_disable_irqs(const struct net_device *dev, u32 mask)
> +{
> +	z87_write32(dev, Z087_REG_INT_MASK,
> +		    z87_read32(dev, Z087_REG_INT_MASK) & ~mask);
> +}
> +
> +/* Generic BD accessors */
> +
> +static inline void z87_bd_set_addr(const struct z87_private *np, struct z87_desc *desc, u32 addr)
> +{
> +	WRITE_ONCE(desc->addr, cpu_to_le32(addr));
> +}
> +
> +static inline u32 z87_bd_get_addr(const struct z87_private *np, struct z87_desc *desc)
> +{
> +	return le32_to_cpu(READ_ONCE(desc->addr));
> +}
> +
> +static inline void z87_bd_set_flags(const struct z87_private *np, struct z87_desc *desc, u16 f)
> +{
> +	u32 flags = le32_to_cpu(READ_ONCE(desc->flags));
> +
> +	flags |= FIELD_PREP(Z087_TBD_FLAGS_MASK, f);
> +
> +	WRITE_ONCE(desc->flags, cpu_to_le32(flags));
> +}
> +
> +static inline u16 z87_bd_get_flags(const struct z87_private *np, struct z87_desc *desc, u16 f)
> +{
> +	u32 flags = le32_to_cpu(READ_ONCE(desc->flags));
> +
> +	return FIELD_GET(Z087_TBD_FLAGS_MASK, flags) & f;
> +}
> +
> +static inline void z87_bd_clear_flags(const struct z87_private *np, struct z87_desc *desc, u16 f)
> +{
> +	u32 flags = le32_to_cpu(READ_ONCE(desc->flags));
> +
> +	flags &= ~FIELD_PREP(Z087_TBD_FLAGS_MASK, f);
> +
> +	WRITE_ONCE(desc->flags, cpu_to_le32(flags));
> +}
> +
> +static inline void z87_bd_set_len(const struct z87_private *np, struct z87_desc *desc, u16 l)
> +{
> +	u32 len = le32_to_cpu(READ_ONCE(desc->flags));
> +
> +	len &= ~Z087_TBD_LEN_MASK;
> +	len |= FIELD_PREP(Z087_TBD_LEN_MASK, l);
> +
> +	WRITE_ONCE(desc->flags, cpu_to_le32(len));
> +}
> +
> +static inline u16 z87_bd_get_len(const struct z87_private *np, struct z87_desc *desc)
> +{
> +	u32 len = le32_to_cpu(READ_ONCE(desc->flags));
> +
> +	return FIELD_GET(Z087_TBD_LEN_MASK, len);
> +}
> +
> +static inline void z87_bd_clear_len(const struct z87_private *np, struct z87_desc *desc)
> +{
> +	u32 len = le32_to_cpu(READ_ONCE(desc->flags));
> +
> +	len &= ~Z087_TBD_LEN_MASK;
> +
> +	WRITE_ONCE(desc->flags, cpu_to_le32(len));
> +}
> +
> +/* BD offset helpers */
> +static inline struct z87_desc *z87_tbd_base(const struct z87_private *np, u32 n)
> +{
> +	return np->tx_desc + n;
> +}
> +
> +static inline struct z87_desc *z87_rbd_base(const struct z87_private *np, u32 n)
> +{
> +	return np->rx_desc + n;
> +}
> +
> +/* TBD accessors */
> +static inline void z87_tbd_set_addr(const struct z87_private *np, u32 n, u32 addr)
> +{
> +	z87_bd_set_addr(np, z87_tbd_base(np, n), addr);
> +}
> +
> +static inline u32 z87_tbd_get_addr(const struct z87_private *np, u32 n)
> +{
> +	return z87_bd_get_addr(np, z87_tbd_base(np, n));
> +}
> +
> +static inline void z87_tbd_set_flags(const struct z87_private *np, u32 n, u16 f)
> +{
> +	z87_bd_set_flags(np, z87_tbd_base(np, n), f);
> +}
> +
> +static inline void z87_tbd_clear_flags(const struct z87_private *np, u32 n, u16 f)
> +{
> +	z87_bd_clear_flags(np, z87_tbd_base(np, n), f);
> +}
> +
> +static inline u16 z87_tbd_get_flags(const struct z87_private *np, u32 n, u16 f)
> +{
> +	return z87_bd_get_flags(np, z87_tbd_base(np, n), f);
> +}
> +
> +static inline void z87_tbd_set_len(const struct z87_private *np, u32 n, u16 l)
> +{
> +	z87_bd_set_len(np, z87_tbd_base(np, n), l);
> +}
> +
> +static inline u16 z87_tbd_get_len(const struct z87_private *np, u32 n)
> +{
> +	return z87_bd_get_len(np, z87_tbd_base(np, n));
> +}
> +
> +/* RBD accessors */
> +static inline void z87_rbd_set_addr(const struct z87_private *np, u32 n, u32 addr)
> +{
> +	z87_bd_set_addr(np, z87_rbd_base(np, n), addr);
> +}
> +
> +static inline u32 z87_rbd_get_addr(const struct z87_private *np, u32 n)
> +{
> +	return z87_bd_get_addr(np, z87_rbd_base(np, n));
> +}
> +
> +static inline void z87_rbd_set_flags(const struct z87_private *np, u32 n, u16 f)
> +{
> +	z87_bd_set_flags(np, z87_rbd_base(np, n), f);
> +}
> +
> +static inline void z87_rbd_clear_flags(const struct z87_private *np, u32 n, u16 f)
> +{
> +	z87_bd_clear_flags(np, z87_rbd_base(np, n), f);
> +}
> +
> +static inline u16 z87_rbd_get_flags(const struct z87_private *np, u32 n, u16 f)
> +{
> +	return z87_bd_get_flags(np, z87_rbd_base(np, n), f);
> +}
> +
> +static inline u16 z87_rbd_get_len(const struct z87_private *np, u32 n)
> +{
> +	return z87_bd_get_len(np, z87_rbd_base(np, n));
> +}
> +
> +static inline void z87_rbd_clear_len(const struct z87_private *np, u32 n)
> +{
> +	z87_bd_set_len(np, z87_rbd_base(np, n), 0);
> +}
> +
> +static inline bool z87_rbd_is_empty(const struct z87_private *np, u32 n)
> +{
> +	return z87_rbd_get_flags(np, n, OETH_RX_BD_EMPTY) != 0;
> +}
> +
> +#endif /* _MEN_Z87_HW_H_ */
> diff --git a/drivers/net/ethernet/men/z87/men_z87_i2c.c b/drivers/net/ethernet/men/z87/men_z87_i2c.c
> new file mode 100644
> index 000000000000..506c90e74047
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_i2c.c
> @@ -0,0 +1,233 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#include <linux/i2c.h>
> +#include <linux/pci.h>
> +#include <linux/bitops.h>
> +
> +#include "men_z87_main.h"
> +#include "men_z87_hw.h"
> +#include "men_z87_i2c.h"
> +
> +#define BRDID_EE_I2C_ADDR	0x57	/* CPU EEPROM I2C address */
> +#define BRDID_EE_NAME_OFFSET	9	/* board name offset in ID EEPROM */
> +#define BRDID_EE_MAC_OFFSET	0x90	/* begin of MAC(s) in Board ID EEPROM */
> +#define MAC_EE_MAGIC_NUM	0xB0	/* MAC EEPROM MAGIC number */
> +#define MAC_EE_BUF_SIZE		7	/* MAC EEPROM buffer size (6 + 1 for MAGIC Number) */
> +#define MAC_EE_I2C_ADDR		0x50	/* Device MAC EEPROM I2C address */
> +#define MAC_EE_ADDR_OFFSET	0x00	/* Device MAC EEPROM I2C address offset */
> +#define MAC_ADDR_SIZE		6	/* MAC address size (in bytes) */
> +#define ID_EE_NAME_LEN		6	/* length of name in ID EEPROM */
> +
> +#define SMB_REG_SCL		0x01
> +#define SMB_REG_SDA		0x02
> +#define MAC_EE_LEGACY_PARITY	0x00
> +
> +static void z87_set_sda(void *i2c_priv, int pinval)
> +{
> +	struct z87_i2c *i2c = i2c_priv;
> +	unsigned int tmp;
> +
> +	tmp = z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
> +
> +	if (pinval)
> +		tmp |= SMB_REG_SDA;
> +	else
> +		tmp &= ~SMB_REG_SDA;
> +
> +	z87_mmio_write32(i2c->base_addr, Z087_REG_SMBCTRL, tmp);
> +}
> +
> +static int z87_get_sda(void *i2c_priv)
> +{
> +	struct z87_i2c *i2c = i2c_priv;
> +	unsigned int tmp = 0;
> +
> +	/* Read SDA */
> +	tmp = z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
> +
> +	return (tmp & SMB_REG_SDA) ? 1 : 0;
> +}
> +
> +static void z87_set_scl(void *i2c_priv, int pinval)
> +{
> +	struct z87_i2c *i2c = i2c_priv;
> +	unsigned int tmp;
> +
> +	tmp = z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
> +
> +	if (pinval)
> +		tmp |= SMB_REG_SCL;
> +	else
> +		tmp &= ~SMB_REG_SCL;
> +
> +	z87_mmio_write32(i2c->base_addr, Z087_REG_SMBCTRL, tmp);
> +
> +	/**
> +	 * Seems to be a bug on certain hardware while trying to read
> +	 * the byte on i2c_inb() placed on i2c_algo_bit.c
> +	 *
> +	 * The solution found on other driver also works here and
> +	 * consists on moving SDA line to high after the transition
> +	 * of SCL from high to low immediately. This only happens during
> +	 * the bit reading cycle.
> +	 *
> +	 * The workaround:
> +	 * drivers/media/pci/pluto2/pluto2.c#L171
> +	 */
> +	if (pinval && i2c->i2c_bug == 0) {
> +		i2c->i2c_bug = 1;
> +	} else {
> +		if (!pinval && i2c->i2c_bug == 1)
> +			z87_set_sda(i2c, 1);
> +
> +		i2c->i2c_bug = 0;
> +	}
> +}
> +
> +static int z87_get_scl(void *i2c_priv)
> +{
> +	struct z87_i2c *i2c = i2c_priv;
> +	unsigned int tmp = 0;
> +
> +	/* Read SCL */
> +	tmp = z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
> +
> +	return (tmp & SMB_REG_SCL) ? 1 : 0;
> +}
> +
> +static u8 z87_calc_mac_parity(u8 *ptr)
> +{
> +	u32 len = ETH_ALEN;
> +	u8 parity = 0xF;
> +
> +	while (len--) {
> +		parity ^= (*ptr >> 4);
> +		parity ^= (*ptr & 0xf);
> +		ptr++;
> +	}
> +
> +	return parity;
> +}
> +
> +struct z87_i2c *z87_i2c_alloc(struct device *dev, unsigned long addr)
> +{
> +	struct z87_i2c *i2c;
> +	int ret;
> +
> +	i2c = kzalloc_obj(struct z87_i2c);
> +
> +	if (!i2c)
> +		return ERR_PTR(-ENOMEM);
> +
> +	// Initialize z87_i2c stuff
> +	i2c->base_addr = addr;
> +	i2c->i2c_bug = 0;
> +
> +	// Prepare i2c adapter
> +	i2c->adapter.owner = THIS_MODULE;
> +	i2c->adapter.dev.parent = dev;
> +	i2c->adapter.algo_data = &i2c->algo_bit;
> +	snprintf(i2c->adapter.name, sizeof(i2c->adapter.name),
> +		 "I2C adapter at %s", dev_name(dev));
> +
> +	// Prepare i2c bit-banging functions, parameters and private data.
> +	i2c->algo_bit.setsda = z87_set_sda;
> +	i2c->algo_bit.setscl = z87_set_scl;
> +	i2c->algo_bit.getsda = z87_get_sda;
> +	i2c->algo_bit.getscl = z87_get_scl;
> +	i2c->algo_bit.udelay = 10; /* Recommended for SMBus */
> +	i2c->algo_bit.timeout = usecs_to_jiffies(1000);
> +	i2c->algo_bit.data = i2c;
> +
> +	i2c_set_adapdata(&i2c->adapter, i2c);
> +
> +	ret = i2c_bit_add_bus(&i2c->adapter);
> +	if (ret < 0) {
> +		dev_err(dev, "unable to create i2c adapter error: %d\n", ret);
> +		goto end_free;
> +	}
> +
> +	return i2c;
> +
> +end_free:
> +	kfree(i2c);
> +	return ERR_PTR(ret);
> +}
> +
> +void z87_i2c_free(struct z87_i2c *priv_data)
> +{
> +	struct z87_i2c *i2c = priv_data;
> +
> +	i2c_del_adapter(&i2c->adapter);
> +	kfree(i2c);
> +}
> +
> +int z87_i2c_load_mac_from_eeprom(struct z87_i2c *i2c, u8 *mac)
> +{
> +	u8 msgbuf[MAC_EE_BUF_SIZE] = {0};
> +	bool legacy_parity = false;
> +	struct i2c_msg i2cmes[2];
> +	u8 parity;
> +	int res;
> +
> +	if (!i2c || !mac)
> +		return -EINVAL;
> +
> +	msgbuf[0] = MAC_EE_ADDR_OFFSET;
> +
> +	// Write offset in the EEPROM
> +	i2cmes[0].addr = MAC_EE_I2C_ADDR;
> +	i2cmes[0].buf = msgbuf;
> +	i2cmes[0].flags = 0;
> +	i2cmes[0].len = 1;
> +
> +	// Read magic/parity + 6 Byte MAC
> +	i2cmes[1].addr = MAC_EE_I2C_ADDR;
> +	i2cmes[1].buf = msgbuf;
> +	i2cmes[1].flags = I2C_M_RD;
> +	i2cmes[1].len = MAC_EE_BUF_SIZE;
> +
> +	res = i2c_transfer(&i2c->adapter, i2cmes, ARRAY_SIZE(i2cmes));
> +	if (res != ARRAY_SIZE(i2cmes)) {
> +		dev_err(&i2c->adapter.dev,
> +			"unable to load MAC address from EEPROM. result: %d\n", res);
> +		return -EIO;
> +	}
> +
> +	dev_dbg(&i2c->adapter.dev,
> +		"Read from i2c. Magic [%02x] MAC [%02x:%02x:%02x:%02x:%02x:%02x]\n",
> +		msgbuf[0], msgbuf[1], msgbuf[2], msgbuf[3], msgbuf[4], msgbuf[5], msgbuf[6]);
> +
> +	/*
> +	 * Check the data read is actually the MAC.
> +	 * So check in offset = 0 the magic number.
> +	 */
> +	if ((msgbuf[0] & 0xF0) != MAC_EE_MAGIC_NUM) {
> +		dev_err(&i2c->adapter.dev,
> +			"Incorrect magic number. expected: 0x%02X found: 0x%02X",
> +			(msgbuf[0] & 0xF0), MAC_EE_MAGIC_NUM);
> +		return -EINVAL;
> +	}
> +
> +	parity = z87_calc_mac_parity(((u8 *)msgbuf) + 1);
> +	if ((msgbuf[0] & 0x0F) != parity) {
> +		if ((msgbuf[0] & 0x0F) == MAC_EE_LEGACY_PARITY) {
> +			legacy_parity = true;
> +		} else {
> +			dev_err(&i2c->adapter.dev,
> +				"Incorrect MAC parity. expected: 0x%01x found: 0x%01x\n",
> +				parity, msgbuf[0] & 0x0F);
> +			return -EINVAL;
> +		}
> +	}
> +
> +	/* Accept legacy parity without rewriting EEPROM; the caller validates the MAC. */
> +	memcpy(mac, ((u8 *)msgbuf) + 1, MAC_ADDR_SIZE);
> +
> +	return 0;
> +}
> diff --git a/drivers/net/ethernet/men/z87/men_z87_i2c.h b/drivers/net/ethernet/men/z87/men_z87_i2c.h
> new file mode 100644
> index 000000000000..691ac3c96f86
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_i2c.h
> @@ -0,0 +1,17 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#ifndef _MEN_Z87_ETH_I2C_
> +#define _MEN_Z87_ETH_I2C_
> +
> +#include <linux/types.h>
> +
> +struct z87_i2c *z87_i2c_alloc(struct device *dev, unsigned long addr);
> +void z87_i2c_free(struct z87_i2c *priv_data);
> +int z87_i2c_load_mac_from_eeprom(struct z87_i2c *i2c, u8 *mac);
> +
> +#endif //_MEN_Z87_ETH_I2C_
> diff --git a/drivers/net/ethernet/men/z87/men_z87_main.c b/drivers/net/ethernet/men/z87/men_z87_main.c
> new file mode 100644
> index 000000000000..c1b61debe86d
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_main.c
> @@ -0,0 +1,1229 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* men_z87_main.c: MEN Z087 ethernet driver.
> + *
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#include <linux/mcb.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/device.h>
> +#include <linux/etherdevice.h>
> +#include <linux/netdevice.h>
> +#include <linux/workqueue.h>
> +#include <linux/interrupt.h>
> +#include <linux/spinlock.h>
> +#include <linux/if_ether.h>
> +#include <linux/if_vlan.h>
> +#include <linux/version.h>
> +#include <linux/module.h>
> +#include <linux/kernel.h>
> +
> +#include <linux/skbuff.h>
> +#include <linux/types.h>
> +#include <linux/fcntl.h>
> +#include <linux/delay.h>
> +#include <linux/errno.h>
> +#include <linux/sched.h>
> +#include <linux/i2c.h>
> +#include <linux/pci.h>
> +#include <asm/page.h>
> +#include <linux/io.h>
> +#include <linux/iopoll.h>
> +#include <linux/crc32.h>
> +#include <net/netdev_queues.h>
> +
> +#include "men_z87_main.h"
> +#include "men_z87_hw.h"
> +#include "men_z87_i2c.h"
> +#include "men_z87_phy.h"
> +
> +/* common driver defines */
> +#define MEN_ETH_ID_Z087		0x57
> +#define TX_TIMER_INTERVAL_NSEC	10000
> +#define ETH_SA_DA_MAC_HLEN	12	/* combined length or source and dest MAC addr */
> +#define Z087_IDLE_POLL_US	10
> +#define Z087_IDLE_TIMEOUT_US	10000
> +
> +#define Z87_DEF_MSG_ENABLE	  \
> +	(NETIF_MSG_DRV		| \
> +	 NETIF_MSG_PROBE	| \
> +	 NETIF_MSG_LINK		| \
> +	 NETIF_MSG_TIMER	| \
> +	 NETIF_MSG_IFDOWN	| \
> +	 NETIF_MSG_IFUP		| \
> +	 NETIF_MSG_RX_ERR	| \
> +	 NETIF_MSG_TX_ERR)
> +
> +/* MCAST defines */
> +#define MCAST_MULT_SHFT		26	/* bit shift to calculate hash bin */
> +#define MCAST_HASH_MASK		0x3f	/* pass up only lower 6 bit */
> +
> +/* IRQ defines */
> +#define Z087_IRQ_TX		(OETH_INT_TXF | OETH_INT_TXE)
> +#define Z087_IRQ_RX		(OETH_INT_RXF | OETH_INT_RXE)
> +#define Z087_IRQ_ALL		(Z087_IRQ_TX | Z087_IRQ_RX)
> +
> +static void z87_save_mac(struct net_device *dev, const u8 *mac)
> +{
> +	z87_write32(dev, Z087_REG_MAC_ADDR0,
> +		    mac[2] << 24 |
> +		    mac[3] << 16 |
> +		    mac[4] << 8 |
> +		    mac[5]
> +	);
> +
> +	z87_write32(dev, Z087_REG_MAC_ADDR1, mac[0] << 8 | mac[1]);
> +}
> +
> +static void z87_load_mac(struct net_device *dev, u8 *mac)
> +{
> +	u32 mac0_reg = 0, mac1_reg = 0;
> +
> +	mac0_reg = z87_read32(dev, Z087_REG_MAC_ADDR0);
> +	mac1_reg = z87_read32(dev, Z087_REG_MAC_ADDR1);
> +
> +	mac[0] = (mac1_reg >> 8) & 0xff;
> +	mac[1] = (mac1_reg >> 0) & 0xff;
> +	mac[2] = (mac0_reg >> 24) & 0xff;
> +	mac[3] = (mac0_reg >> 16) & 0xff;
> +	mac[4] = (mac0_reg >> 8) & 0xff;
> +	mac[5] = (mac0_reg >> 0) & 0xff;
> +}
> +
> +static void z87_hash_table_setup(struct net_device *dev)
> +{
> +	struct netdev_hw_addr *ha = NULL;
> +	u32 bin_pos = 0;
> +	u32 hash0 = 0;
> +	u32 hash1 = 0;
> +	u32 crc;
> +
> +	if (dev->flags & IFF_ALLMULTI) {
> +		/* Every multicast hash bin must match in all-multicast mode. */
> +		hash0 = 0xffffffff;
> +		hash1 = 0xffffffff;
> +	} else {
> +		netdev_for_each_mc_addr(ha, dev) {
> +			crc = ether_crc(ETH_ALEN, ha->addr);
> +			bin_pos = ((crc >> MCAST_MULT_SHFT) & MCAST_HASH_MASK);
> +
> +			if (bin_pos > 31)
> +				hash1 |= BIT(bin_pos - 32);
> +			else
> +				hash0 |= BIT(bin_pos);
> +		}
> +	}
> +
> +	z87_write32(dev, Z087_REG_HASH_ADDR0, hash0);
> +	z87_write32(dev, Z087_REG_HASH_ADDR1, hash1);
> +}
> +
> +static void z87_set_rx_mode(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +
> +	if (dev->flags & IFF_PROMISC) {
> +		if (!(z87_read32(dev, Z087_REG_MODER) & OETH_MODER_PRO))
> +			z87_set_mode_flags(dev, OETH_MODER_PRO);
> +	} else {
> +		if (z87_read32(dev, Z087_REG_MODER) & OETH_MODER_PRO)
> +			z87_clear_mode_flags(dev, OETH_MODER_PRO);
> +	}
> +
> +	z87_hash_table_setup(dev);
> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +}
> +
> +static inline int z87_tx_full(struct net_device *dev, int idx)
> +{
> +	if (idx < 32)
> +		return ~z87_read32(dev, Z087_REG_TXEMPTY0) & (BIT(idx));
> +	else
> +		return ~z87_read32(dev, Z087_REG_TXEMPTY1) & (BIT(idx - 32));
> +}
> +
> +static inline void z87_tx_doorbell(struct net_device *dev, int idx)
> +{
> +	if (idx < 32)
> +		z87_write32(dev, Z087_REG_TXEMPTY0, BIT(idx));
> +	else
> +		z87_write32(dev, Z087_REG_TXEMPTY1, BIT(idx - 32));
> +}
> +
> +static inline void z87_rx_complete(struct net_device *dev, int idx)
> +{
> +	if (idx < 32)
> +		z87_write32(dev, Z087_REG_RXEMPTY0, BIT(idx));
> +	else
> +		z87_write32(dev, Z087_REG_RXEMPTY1, BIT(idx - 32));
> +}
> +
> +static int z87_set_mac_address(struct net_device *dev, void *p)
> +{
> +	struct sockaddr *addr = p;
> +	int res;
> +
> +	res = eth_prepare_mac_addr_change(dev, p);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to prepare MAC address change\n");
> +		return res;
> +	}
> +
> +	z87_save_mac(dev, addr->sa_data);
> +
> +	eth_commit_mac_addr_change(dev, p);
> +
> +	return 0;
> +}
> +
> +static int z87_alloc_rx_bd(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	u32 i = 0, failed_idx = 0;
> +	dma_addr_t mem_hw_dma = 0;
> +	void *mem_virt_dma = NULL;
> +
> +	for (i = 0; i < Z087_RBD_NUM; i++) {
> +		mem_virt_dma = dma_alloc_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
> +						  &mem_hw_dma, GFP_KERNEL);
> +		if (!mem_virt_dma) {
> +			failed_idx = i;
> +			netdev_err(dev, "Failed to allocate Rx buffer %d\n", i);
> +			goto free_previous_rx_bd;
> +		}
> +
> +		np->rx_bd[i].addr = mem_virt_dma;
> +		np->rx_bd[i].dma = mem_hw_dma;
> +
> +		z87_rbd_set_addr(np, i, mem_hw_dma);
> +	}
> +
> +	return 0;
> +
> +free_previous_rx_bd:
> +	for (i = 0; i < failed_idx; i++) {
> +		if (np->rx_bd[i].addr) {
> +			dma_free_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
> +					  (void *)np->rx_bd[i].addr, np->rx_bd[i].dma);
> +			np->rx_bd[i].addr = NULL;
> +			np->rx_bd[i].dma = 0;
> +		}
> +	}
> +
> +	return -ENOMEM;
> +}
> +
> +static void z87_free_rx_bd(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	u32 i = 0;
> +
> +	for (i = 0; i < Z087_RBD_NUM; i++) {
> +		/* Complete any pending RX for this BD */
> +		z87_rx_complete(dev, i);
> +		z87_rbd_set_addr(np, i, 0);
> +
> +		if (np->rx_bd[i].addr) {
> +			dma_free_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
> +					  (void *)np->rx_bd[i].addr, np->rx_bd[i].dma);
> +			np->rx_bd[i].addr = NULL;
> +			np->rx_bd[i].dma = 0;
> +		}
> +	}
> +}
> +
> +static int z87_bd_setup(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	int res;
> +
> +	memset((char *)np->bd_base, 0x00, Z087_BD_AREA_SIZE);
> +
> +	/* Alloc Receive BDs */
> +	res = z87_alloc_rx_bd(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to allocate Rx BDs\n");
> +		return res;
> +	}
> +
> +	return 0;
> +}
> +
> +static int z87_dev_register(struct net_device *dev)
> +{
> +	int res;
> +
> +	/* Tell the stack that the hardware handles the FCS */
> +	dev->hw_features |= NETIF_F_RXFCS;
> +
> +	/* Tell explicitly the stack not support SG, FRAGLIST, and GSO */
> +	dev->hw_features &= ~(NETIF_F_SG | NETIF_F_FRAGLIST | NETIF_F_GSO_MASK);
> +	dev->vlan_features |= dev->hw_features;
> +	dev->features |= (dev->hw_features & ~NETIF_F_RXFCS);
> +
> +	dev->watchdog_timeo = WD_TX_TIMEOUT;
> +
> +	/* Tell the stack the maximum number of segments for TSO */
> +	netif_set_tso_max_segs(dev, 1);
> +
> +	res = register_netdev(dev);
> +	if (res < 0)
> +		return res;
> +
> +	return 0;
> +}
> +
> +static bool z87_rx_bd_errors(struct net_device *dev, unsigned int idx)
> +{
> +	const u16 rx_err_mask = OETH_RX_BD_OVERRUN | OETH_RX_BD_INVSYMB |
> +		OETH_RX_BD_DRIBBLE | OETH_RX_BD_TOOLONG |
> +		OETH_RX_BD_SHORT | OETH_RX_BD_CRCERR |
> +		OETH_RX_BD_LATECOL;
> +	struct z87_private *np = netdev_priv(dev);
> +	u16 rx_err_flags;
> +
> +	rx_err_flags = z87_rbd_get_flags(np, idx, rx_err_mask);
> +	if (!rx_err_flags)
> +		return false;
> +
> +	if (rx_err_flags & OETH_RX_BD_OVERRUN)
> +		DEV_STATS_INC(dev, rx_over_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_INVSYMB)
> +		DEV_STATS_INC(dev, rx_frame_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_DRIBBLE)
> +		DEV_STATS_INC(dev, rx_frame_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_TOOLONG)
> +		DEV_STATS_INC(dev, rx_length_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_SHORT)
> +		DEV_STATS_INC(dev, rx_length_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_CRCERR)
> +		DEV_STATS_INC(dev, rx_crc_errors);
> +
> +	if (rx_err_flags & OETH_RX_BD_LATECOL)
> +		DEV_STATS_INC(dev, collisions);
> +
> +	DEV_STATS_INC(dev, rx_errors);
> +
> +	z87_rbd_clear_flags(np, idx, rx_err_mask);
> +
> +	return true;
> +}
> +
> +static void z87_tx_bd_errors(struct net_device *dev, int idx)
> +{
> +	const u16 tx_err_mask = OETH_TX_BD_DEFER | OETH_TX_BD_CARRIER |
> +		OETH_TX_BD_UNDERRUN | OETH_TX_BD_RETLIM |
> +		OETH_TX_BD_LATECOL | OETH_TX_BD_RETRY;
> +	struct z87_private *np = netdev_priv(dev);
> +	u16 tx_bd_flags;
> +
> +	tx_bd_flags = z87_tbd_get_flags(np, idx, tx_err_mask);
> +	if (!tx_bd_flags)
> +		return;
> +
> +	if (tx_bd_flags & OETH_TX_BD_CARRIER)
> +		DEV_STATS_INC(dev, tx_carrier_errors);
> +
> +	if (tx_bd_flags & OETH_TX_BD_UNDERRUN)
> +		DEV_STATS_INC(dev, tx_fifo_errors);
> +
> +	if (tx_bd_flags & OETH_TX_BD_RETLIM)
> +		DEV_STATS_INC(dev, tx_aborted_errors);
> +
> +	if (tx_bd_flags & OETH_TX_BD_LATECOL)
> +		DEV_STATS_INC(dev, tx_window_errors);
> +
> +	DEV_STATS_INC(dev, tx_errors);
> +	DEV_STATS_ADD(dev, collisions, (tx_bd_flags & OETH_TX_BD_RETRY) >> 4);
> +
> +	z87_tbd_clear_flags(np, idx, tx_err_mask);
> +}
> +
> +static int z87_wait_core_idle(struct net_device *dev)
> +{
> +	const u32 idle_mask = OETH_MODER_RX_IDLE | OETH_MODER_TX_IDLE;
> +	u32 status;
> +	int res;
> +
> +	res = read_poll_timeout(z87_read32, status,
> +				(status & idle_mask) == idle_mask,
> +				Z087_IDLE_POLL_US, Z087_IDLE_TIMEOUT_US,
> +				false, dev, Z087_REG_MODER);
> +	if (res)
> +		netdev_err(dev, "Core idle timeout: MODER=0x%08x\n", status);
> +
> +	return res;
> +}
> +
> +static int z87_core_reset(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +	int res;
> +
> +	/*
> +	 * Clearing RXEN/TXEN resets the RX/TX areas. Both IDLE bits must
> +	 * be set before the Wishbone area can safely be reconfigured.
> +	 * Pending descriptors need not be consumed while reset is asserted.
> +	 */
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +	z87_clear_mode_flags(dev, OETH_MODER_RXEN | OETH_MODER_TXEN);
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	res = z87_wait_core_idle(dev);
> +	if (res < 0)
> +		return res;
> +
> +	z87_write32(dev, Z087_REG_BDSTART, 0);
> +
> +	/* Flush the descriptor-table detach before releasing DMA memory. */
> +	z87_read32(dev, Z087_REG_BDSTART);
> +
> +	/* Confirm both engines are still idle after the table detach. */
> +	return z87_wait_core_idle(dev);
> +}
> +
> +static void z87_clean_tx_ring(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	int i;
> +
> +	spin_lock_bh(&np->tx_lock);
> +
> +	for (i = 0; i < Z087_TBD_NUM; i++) {
> +		if (np->tx_bd[i].skb) {
> +			dma_unmap_single(np->dma_dev, np->tx_bd[i].dma,
> +					 (size_t)np->tx_bd[i].skb->len, DMA_TO_DEVICE);
> +			dev_kfree_skb_any(np->tx_bd[i].skb);
> +			np->tx_bd[i].skb = NULL;
> +			np->tx_bd[i].dma = 0;
> +			DEV_STATS_INC(dev, tx_dropped);
> +		}
> +	}
> +
> +	np->cur_tx = 0;
> +	np->dty_tx = 0;
> +
> +	netdev_reset_queue(dev);
> +
> +	spin_unlock_bh(&np->tx_lock);
> +}
> +
> +static int z87_chipset_init(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +	int res;
> +
> +	res = z87_core_reset(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to reset core\n");
> +		return res;
> +	}
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +
> +	z87_set_mode_flags(dev, np->features);
> +
> +	z87_write32(dev, Z087_REG_PACKLEN, Z87_PACKLEN_DEFAULT);
> +
> +	/* attach BD desc table address to hardware */
> +	z87_write32(dev, Z087_REG_BDSTART, np->bd_hw);
> +
> +	/* initialize all 64 Rx BDs as empty (ready for hardware) */
> +	z87_write32(dev, Z087_REG_RXEMPTY0, 0xffffffff);
> +	z87_write32(dev, Z087_REG_RXEMPTY1, 0xffffffff);
> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	/* set management indices */
> +	np->cur_tx = 0;
> +	np->dty_tx = 0;
> +	np->cur_rx = 0;
> +
> +	return 0;
> +}
> +
> +/* Retry quiescing a core that failed to stop; release retained DMA buffers on success */
> +static int z87_hw_recover(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	int res;
> +
> +	if (!test_bit(__Z87_HW_DEAD, &np->state))
> +		return 0;
> +
> +	res = z87_core_reset(dev);
> +	if (res < 0)
> +		return res;
> +
> +	z87_clean_tx_ring(dev);
> +	z87_free_rx_bd(dev);
> +
> +	clear_bit(__Z87_HW_DEAD, &np->state);
> +
> +	return 0;
> +}
> +
> +static int z87_release_tx(struct net_device *dev, int idx, int budget)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	struct sk_buff *skb;
> +	int bytes = 0;
> +
> +	z87_tx_bd_errors(dev, idx);
> +
> +	skb = np->tx_bd[idx].skb;
> +
> +	if (likely(skb)) {
> +		dma_unmap_single(np->dma_dev, np->tx_bd[idx].dma,
> +				 (size_t)skb->len, DMA_TO_DEVICE);
> +		bytes = skb->len;
> +		np->tx_bd[idx].skb = NULL;
> +		napi_consume_skb(skb, budget);
> +	}
> +
> +	return bytes;
> +}
> +
> +static void z87_reclaim_tx(struct net_device *dev, int budget)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned int tx0, tx1;
> +	int released = 0;
> +	int bytes = 0;
> +	u64 tx_reg;
> +
> +	spin_lock_bh(&np->tx_lock);
> +
> +	tx0 = z87_read32(dev, Z087_REG_TXEMPTY0);
> +	tx1 = z87_read32(dev, Z087_REG_TXEMPTY1);
> +
> +	tx_reg = ((u64)tx1 << 32) | tx0;
> +
> +	while (np->dty_tx != np->cur_tx) {
> +		unsigned int entry = np->dty_tx & (Z087_TBD_NUM - 1);
> +
> +		if (!(tx_reg & BIT_ULL(entry)))
> +			break;
> +
> +		bytes += z87_release_tx(dev, entry, budget);
> +		released++;
> +		np->dty_tx++;
> +	}
> +
> +	if (released)
> +		netdev_completed_queue(dev, released, bytes);
> +
> +	if (!test_bit(__Z87_DOWN, &np->state) && netif_queue_stopped(dev) &&
> +	    (np->cur_tx - np->dty_tx) <= (Z087_TBD_NUM / 2))
> +		netif_wake_queue(dev);
> +
> +	spin_unlock_bh(&np->tx_lock);
> +}
> +
> +static int z87_hw_start(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +	int res;
> +
> +	res = z87_hw_recover(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Hardware still not idle, refusing to start\n");
> +		return res;
> +	}
> +
> +	res = z87_chipset_init(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to initialize chipset\n");
> +		return res;
> +	}
> +
> +	/* setup the Tx/Rx buffer descriptors */
> +	res = z87_bd_setup(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Failed to setup BDs\n");
> +		return res;
> +	}
> +
> +	napi_enable(&np->napi);
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +	clear_bit(__Z87_DOWN, &np->state);
> +
> +	/* clear any pending spurious IRQs */
> +	z87_write32(dev, Z087_REG_INT_SRC, Z087_IRQ_ALL);
> +	z87_enable_irqs(dev, Z087_IRQ_ALL);
> +
> +	/* tell hardware we are ready */
> +	z87_set_mode_flags(dev, OETH_MODER_RXEN | OETH_MODER_TXEN);
> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	phylink_start(np->phy.phylink);
> +
> +	return 0;
> +}
> +
> +static int z87_hw_stop(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	unsigned long flags;
> +	int res;
> +
> +	/* already stopped by a previous failed attempt (napi disabled, phy stopped) */
> +	if (test_bit(__Z87_HW_DEAD, &np->state))
> +		return -EIO;
> +
> +	spin_lock_bh(&np->tx_lock);
> +	set_bit(__Z87_DOWN, &np->state);
> +	spin_unlock_bh(&np->tx_lock);
> +	netif_tx_disable(dev);
> +
> +	phylink_stop(np->phy.phylink);
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +
> +	/* disable all IRQs */
> +	z87_disable_irqs(dev, Z087_IRQ_ALL);
> +	z87_read32(dev, Z087_REG_INT_MASK);
> +
> +	/* clean spurious left IRQs */
> +	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);
> +
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	synchronize_irq(dev->irq);
> +	napi_disable(&np->napi);
> +
> +	/* reset the core, leave DMA engine idle prior to freeing buffers */
> +	res = z87_core_reset(dev);
> +	if (res < 0) {
> +		set_bit(__Z87_HW_DEAD, &np->state);
> +
> +		/* Do not free DMA memory: hardware might still be accessing it */
> +		return res;
> +	}
> +
> +	/* reclaim any completed Tx BDs */
> +	z87_reclaim_tx(dev, 0);
> +
> +	/* clean and free any uncompleted Tx BDs */
> +	z87_clean_tx_ring(dev);
> +
> +	/* free all Rx buffers */
> +	z87_free_rx_bd(dev);
> +
> +	return 0;
> +}
> +
> +static void z87_reset_task(struct work_struct *work)
> +{
> +	struct z87_private *np = container_of(work,
> +					      struct z87_private,
> +					      reset_task);
> +	struct net_device *dev = np->dev;
> +	bool queue_stopped, tx_full;
> +
> +	/* On contention, the next watchdog timeout calls us again */
> +	if (!rtnl_trylock())
> +		return;
> +
> +	if (!netif_running(dev) || !netif_carrier_ok(dev))
> +		goto unlock;
> +
> +	spin_lock_bh(&np->tx_lock);
> +	queue_stopped = netif_queue_stopped(dev);
> +	tx_full = z87_tx_full(dev, np->cur_tx & (Z087_TBD_NUM - 1));
> +	spin_unlock_bh(&np->tx_lock);
> +
> +	netdev_err(dev, "%s: NETDEV WATCHDOG timeout! (queue %s, %s)\n",
> +		   dev->name,
> +		   queue_stopped ? "stopped" : "running",
> +		   tx_full ? "full" : "empty");
> +
> +	if (z87_hw_stop(dev) < 0)
> +		goto unlock;
> +	if (z87_hw_start(dev) < 0)
> +		goto unlock;
> +
> +	spin_lock_bh(&np->tx_lock);
> +	DEV_STATS_INC(dev, tx_errors);
> +	spin_unlock_bh(&np->tx_lock);
> +
> +	if (netif_queue_stopped(dev))
> +		netif_wake_queue(dev);
> +
> +unlock:
> +	rtnl_unlock();
> +}
> +
> +static void z87_tx_timeout(struct net_device *dev, unsigned int txqueue)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	schedule_work(&np->reset_task);
> +}
> +
> +static inline bool z87_rx_bd_is_full(u32 rx0, u32 rx1, unsigned int pos)
> +{
> +	return (pos < 32) ? !!(rx0 & BIT(pos)) : !!(rx1 & BIT(pos - 32));
> +}
> +
> +static inline int z87_next_bd(int pos, int width)
> +{
> +	return (pos + 1) % width;
> +}
> +
> +static void z87_pass_packet(struct napi_struct *napi, unsigned int idx)
> +{
> +	struct z87_private *np = container_of(napi, struct z87_private, napi);
> +	struct net_device *dev = np->dev;
> +	struct sk_buff *skb = NULL;
> +	u32 pkt_len = 0;
> +
> +	if (unlikely(z87_rx_bd_errors(dev, idx)))
> +		goto out_err;
> +
> +	pkt_len	= z87_rbd_get_len(np, idx);
> +
> +	if (unlikely(!np->rx_bd[idx].addr)) {
> +		DEV_STATS_INC(dev, rx_errors);
> +		goto out_err;
> +	}
> +
> +	if (likely(!(dev->features & NETIF_F_RXFCS))) {
> +		if (unlikely(pkt_len <= ETH_FCS_LEN)) {
> +			DEV_STATS_INC(dev, rx_length_errors);
> +			DEV_STATS_INC(dev, rx_errors);
> +			goto out_err;
> +		}
> +		pkt_len -= ETH_FCS_LEN;
> +	}
> +
> +	if (unlikely(pkt_len < ETH_HLEN) ||
> +	    unlikely(pkt_len > Z087_ETHBUF_SIZE)) {
> +		DEV_STATS_INC(dev, rx_length_errors);
> +		DEV_STATS_INC(dev, rx_errors);
> +		goto out_err;
> +	}
> +
> +	skb = dev_alloc_skb(pkt_len + NET_IP_ALIGN);
> +
> +	if (unlikely(!skb)) {
> +		DEV_STATS_INC(dev, rx_dropped);
> +		goto out_err;
> +	}
> +
> +	skb->dev = dev;
> +
> +	/* 16 byte align the IP fields. */
> +	skb_reserve(skb, NET_IP_ALIGN);
> +	skb_copy_to_linear_data(skb, (np->rx_bd[idx].addr), pkt_len);
> +
> +	skb_put(skb, pkt_len);
> +	skb->protocol = eth_type_trans(skb, dev);
> +
> +	/* tell network stack... */
> +	dev_sw_netstats_rx_add(dev, pkt_len);
> +	napi_gro_receive(napi, skb);
> +
> +out_err:
> +	/* clean processed Rx BD nonempty Flag */
> +	z87_rx_complete(dev, idx);
> +}
> +
> +static int z87_process_rx(struct napi_struct *napi, int weight)
> +{
> +	struct z87_private *np = container_of(napi, struct z87_private, napi);
> +	u32 cur_rx = np->cur_rx;
> +	struct net_device *dev = np->dev;
> +	unsigned int rx0, rx1;
> +	int i, frames = 0;
> +	u64 rx_reg;
> +
> +	rx0 = z87_read32(dev, Z087_REG_RXEMPTY0);
> +	rx1 = z87_read32(dev, Z087_REG_RXEMPTY1);
> +	rx_reg = ((u64)rx1 << 32) | rx0;
> +
> +	if (rx_reg & BIT_ULL(cur_rx))
> +		return 0;
> +
> +	for (i = 0; i < weight; i++) {
> +		z87_pass_packet(napi, cur_rx);
> +		frames++;
> +
> +		cur_rx = z87_next_bd(cur_rx, Z087_RBD_NUM);
> +		np->cur_rx = cur_rx;
> +
> +		/* are we done ? */
> +		if (rx_reg & BIT_ULL(cur_rx))
> +			break;
> +	}
> +
> +	return frames;
> +}
> +
> +static int z87_poll(struct napi_struct *napi, int budget)
> +{
> +	struct z87_private *np = container_of(napi, struct z87_private, napi);
> +	struct net_device *dev = np->dev;
> +	unsigned long flags;
> +	int npackets = 0;
> +
> +	z87_reclaim_tx(dev, budget);
> +
> +	npackets = z87_process_rx(napi, budget);
> +
> +	if (npackets < budget && napi_complete_done(napi, npackets)) {
> +		raw_spin_lock_irqsave(&np->lock, flags);
> +		if (!test_bit(__Z87_DOWN, &np->state))
> +			z87_enable_irqs(dev, Z087_IRQ_ALL);
> +		raw_spin_unlock_irqrestore(&np->lock, flags);
> +	}
> +
> +	return npackets;
> +}
> +
> +static irqreturn_t z87_irq(int irq, void *dev_id)
> +{
> +	struct net_device *dev = (struct net_device *)dev_id;
> +	struct z87_private *np = netdev_priv(dev);
> +	u32 status, mask;
> +
> +	raw_spin_lock(&np->lock);
> +
> +	status = z87_read32(dev, Z087_REG_INT_SRC) & Z087_IRQ_ALL;
> +	mask = z87_read32(dev, Z087_REG_INT_MASK);
> +
> +	status &= mask;
> +
> +	if (unlikely(!status)) {
> +		raw_spin_unlock(&np->lock);
> +		return IRQ_NONE;
> +	}
> +
> +	/* acknowledge interrupts */
> +	z87_write32(dev, Z087_REG_INT_SRC, status);
> +
> +	/* disable interrupts */
> +	z87_disable_irqs(dev, Z087_IRQ_ALL);
> +
> +	if (likely(!test_bit(__Z87_DOWN, &np->state) &&
> +		   napi_schedule_prep(&np->napi)))
> +		__napi_schedule(&np->napi);
> +
> +	raw_spin_unlock(&np->lock);
> +
> +	return IRQ_HANDLED;
> +}
> +
> +static int z87_open(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	int res;
> +
> +	res = phylink_connect_phy(np->phy.phylink, np->phy.phydev);
> +	if (res < 0) {
> +		netdev_err(dev, "unable to connect PHY: %d\n", res);
> +		return res;
> +	}
> +
> +	res = request_irq(dev->irq, z87_irq, IRQF_SHARED, dev->name, dev);
> +	if (res < 0) {
> +		netdev_err(dev, "*** unable to get IRQ %d.\n", dev->irq);
> +		goto disconnect_phy;
> +	}
> +
> +	res = z87_hw_start(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "*** hardware start failed!\n");
> +		goto release_irq;
> +	}
> +
> +	return 0;
> +
> +release_irq:
> +	free_irq(dev->irq, dev);
> +disconnect_phy:
> +	phylink_disconnect_phy(np->phy.phylink);
> +	return res;
> +}
> +
> +static int z87_close(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	cancel_work_sync(&np->reset_task);
> +
> +	z87_hw_stop(dev);
> +
> +	free_irq(dev->irq, dev);
> +
> +	phylink_disconnect_phy(np->phy.phylink);
> +
> +	return 0;
> +}
> +
> +static int z87_start_xmit(struct sk_buff *skb, struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	dma_addr_t dma_hndler = 0;
> +	unsigned int tx_idx = 0;
> +
> +	spin_lock_bh(&np->tx_lock);
> +
> +	if (unlikely(test_bit(__Z87_DOWN, &np->state))) {
> +		netif_stop_queue(dev);
> +		spin_unlock_bh(&np->tx_lock);
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	if (unlikely(np->cur_tx - np->dty_tx >= Z087_TBD_NUM)) {
> +		netdev_warn(dev, "tx ring full, stopping queue\n");
> +		netif_stop_queue(dev);
> +		spin_unlock_bh(&np->tx_lock);
> +		return NETDEV_TX_BUSY;
> +	}
> +
> +	tx_idx = np->cur_tx & (Z087_TBD_NUM - 1);
> +
> +	if (unlikely(skb->len > Z087_ETHBUF_SIZE)) {
> +		netdev_warn(dev, "tx frame too long (%d bytes)\n", skb->len);
> +		goto drop;
> +	}
> +
> +	if (skb_put_padto(skb, ETH_ZLEN))
> +		goto unlock;
> +
> +	dma_hndler = dma_map_single(np->dma_dev, skb->data, skb->len, DMA_TO_DEVICE);
> +	if (unlikely(dma_mapping_error(np->dma_dev, dma_hndler))) {
> +		netdev_err(dev, "DMA mapping error for tx buffer %d\n", tx_idx);
> +		goto drop;
> +	}
> +
> +	z87_tbd_set_addr(np, tx_idx, dma_hndler);
> +	z87_tbd_set_len(np, tx_idx, skb->len);
> +
> +	skb_tx_timestamp(skb);
> +
> +	z87_tx_doorbell(dev, tx_idx);
> +
> +	/* Update net statistics */
> +	dev_sw_netstats_tx_add(dev, 1, skb->len);
> +
> +	np->tx_bd[tx_idx].skb = skb;
> +	np->tx_bd[tx_idx].dma = dma_hndler;
> +
> +	netdev_sent_queue(dev, skb->len);
> +
> +	np->cur_tx++;
> +
> +	/* congestion: is tx ring full now? */
> +	if (unlikely(np->cur_tx - np->dty_tx >= Z087_TBD_NUM))
> +		netif_stop_queue(dev);
> +
> +	spin_unlock_bh(&np->tx_lock);
> +
> +	return NETDEV_TX_OK;
> +
> +drop:
> +	dev_kfree_skb_any(skb);
> +unlock:
> +	DEV_STATS_INC(dev, tx_dropped);
> +	spin_unlock_bh(&np->tx_lock);
> +	return NETDEV_TX_OK;
> +}
> +
> +static int z87_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
> +{
> +	switch (cmd) {
> +	case SIOCGMIIPHY:
> +	case SIOCGMIIREG:
> +	case SIOCSMIIREG:
> +		return z87_phy_ioctl(dev, ifr, cmd);
> +	default:
> +		break;
> +	}
> +
> +	return -EOPNOTSUPP;
> +}
> +
> +static const struct net_device_ops z87_netdev_ops = {
> +	.ndo_open		= z87_open,
> +	.ndo_stop		= z87_close,
> +	.ndo_start_xmit		= z87_start_xmit,
> +	.ndo_eth_ioctl		= z87_ioctl,
> +	.ndo_tx_timeout		= z87_tx_timeout,
> +	.ndo_set_rx_mode	= z87_set_rx_mode,
> +	.ndo_validate_addr	= eth_validate_addr,
> +	.ndo_set_mac_address	= z87_set_mac_address,
> +	.ndo_get_stats64	= dev_get_tstats64,
> +};
> +
> +static void z87_load_mac_addr(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	u8 mac[ETH_ALEN] = {0, 0, 0, 0, 0, 0};
> +	struct sockaddr addr;
> +	int res;
> +
> +	z87_load_mac(dev, mac);
> +
> +	if (is_valid_ether_addr(mac)) {
> +		memcpy(addr.sa_data, mac, ETH_ALEN);
> +		goto end;
> +	}
> +
> +	res = z87_i2c_load_mac_from_eeprom(np->i2c, mac);
> +	if (!res && is_valid_ether_addr(mac)) {
> +		memcpy(addr.sa_data, mac, ETH_ALEN);
> +		goto end;
> +	}
> +
> +	eth_hw_addr_random(dev);
> +	memcpy(addr.sa_data, dev->dev_addr, ETH_ALEN);
> +end:
> +	z87_set_mac_address(dev, &addr);
> +}
> +
> +static int z87_probe(struct mcb_device *mdev,
> +		     const struct mcb_device_id *id)
> +{
> +	struct net_device *dev = NULL;
> +	struct z87_private *np = NULL;
> +	void *mem_virt_dma = NULL;
> +	dma_addr_t mem_hw_dma;
> +	struct resource *mem;
> +	int res = -ENXIO;
> +
> +	mem = mcb_request_mem(mdev, dev_name(&mdev->dev));
> +	if (IS_ERR(mem))
> +		return PTR_ERR(mem);
> +
> +	dev = devm_alloc_etherdev(&mdev->dev, sizeof(struct z87_private));
> +	if (!dev) {
> +		res = -ENOMEM;
> +		goto err_mem;
> +	}
> +
> +	dev->tstats = devm_netdev_alloc_pcpu_stats(&mdev->dev, struct pcpu_sw_netstats);
> +	if (!dev->tstats) {
> +		res = -ENOMEM;
> +		goto err_mem;
> +	}
> +
> +	if (dma_set_mask_and_coherent(mdev->dma_dev, DMA_BIT_MASK(32))) {
> +		netdev_err(dev, "can't set 32bit DMA mask, aborting\n");
> +		res = -ENOMEM;
> +		goto err_mem;
> +	}
> +
> +	dev->base_addr = (unsigned long)devm_ioremap(&mdev->dev, mem->start, Z087_CFGREG_SIZE);
> +	if (!dev->base_addr) {
> +		res = -ENOMEM;
> +		goto err_mem;
> +	}
> +
> +	dev->irq = mcb_get_irq(mdev);
> +
> +	SET_NETDEV_DEV(dev, &mdev->dev);
> +
> +	dev->netdev_ops = &z87_netdev_ops;
> +	dev->ethtool_ops = &men_z87_ethtool_ops;
> +	dev->min_mtu = ETH_MIN_MTU;
> +	dev->max_mtu = ETH_DATA_LEN;
> +
> +	np = netdev_priv(dev);
> +	np->parent = &mdev->dev;
> +	np->mem = mem;
> +	np->dma_dev = mdev->dma_dev;
> +
> +	raw_spin_lock_init(&np->lock);
> +	spin_lock_init(&np->tx_lock);
> +	set_bit(__Z87_DOWN, &np->state);
> +
> +	/* Ensure core is in a quiescent state and IRQs disabled from the start */
> +	z87_disable_irqs(dev, Z087_IRQ_ALL);
> +	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);
> +
> +	res = z87_core_reset(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "unable to perform core reset on probe: %d\n", res);
> +		goto err_mem;
> +	}
> +
> +	mcb_set_drvdata(mdev, dev);
> +
> +	netif_napi_add(dev, &np->napi, z87_poll);
> +
> +	np->dev = dev;
> +
> +	/* set the default features for the Z87 device */
> +	np->features = OETH_MODER_IFG | OETH_MODER_EXDFREN | OETH_MODER_CRCEN |
> +		       OETH_MODER_BRO | OETH_MODER_PAD | OETH_MODER_RECSMALL;
> +
> +	np->phy.hf_supported = z87_read32(dev, Z087_REG_MODER) & OETH_MODER_HD_AVAL;
> +
> +	np->msg_enable = netif_msg_init(-1, Z87_DEF_MSG_ENABLE);
> +
> +	/*
> +	 * get a coherent DMAable memory region for the BDs to have
> +	 * the 64 Rx/Tx BD static in sync with IP core
> +	 */
> +	mem_virt_dma = dma_alloc_coherent(mdev->dma_dev,
> +					  Z087_BD_AREA_SIZE, &mem_hw_dma, GFP_KERNEL);
> +	if (!mem_virt_dma) {
> +		res = -ENOMEM;
> +		goto err_napi;
> +	}
> +
> +	/* store for dma_free_coherent at module remove */
> +	np->bd_base = (unsigned long)mem_virt_dma;
> +	np->rx_desc = (struct z87_desc *)np->bd_base;
> +	np->tx_desc = np->rx_desc + Z087_RBD_NUM;
> +	np->bd_hw = mem_hw_dma;
> +
> +	/* clean BD Area */
> +	memset((void *)np->bd_base, 0, Z087_BD_AREA_SIZE);
> +
> +	/* force new interrupt behavior */
> +	z87_write32(dev, Z087_REG_COREREV,
> +		    z87_read32(dev, Z087_REG_COREREV) | REG_COREREV_IRQNEWEN);
> +
> +	if (!(z87_read32(dev, Z087_REG_COREREV)
> +		  & REG_COREREV_IRQNEWEN)) {
> +		netdev_warn(dev, "%s: Couldn't set to new IRQ behavior\n", __func__);
> +	}
> +
> +	/* init the process context work queue function to restart Z87 */
> +	INIT_WORK(&np->reset_task, z87_reset_task);
> +
> +	/* Initialize i2c core */
> +	np->i2c = z87_i2c_alloc(&mdev->dev, dev->base_addr);
> +	if (IS_ERR(np->i2c)) {
> +		res = PTR_ERR(np->i2c);
> +		goto err_dma;
> +	}
> +
> +	z87_load_mac_addr(dev);
> +
> +	res = z87_phy_register_mdio(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Unable to register MDIO bus\n");
> +		goto err_i2c;
> +	}
> +
> +	res = z87_phy_register(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Unable to register PHY\n");
> +		goto err_unregister_mdio;
> +	}
> +
> +	res = z87_dev_register(dev);
> +	if (res < 0) {
> +		netdev_err(dev, "Unable to register netdev\n");
> +		goto err_phy_unregister;
> +	}
> +
> +	netdev_info(dev, "MEN 16Z087 10/100 Ethernet controller (%pM)\n", dev->dev_addr);
> +
> +	return 0;
> +
> +err_phy_unregister:
> +	z87_phy_unregister(dev);
> +err_unregister_mdio:
> +	z87_phy_unregister_mdio(dev);
> +err_i2c:
> +	z87_i2c_free(np->i2c);
> +err_dma:
> +	dma_free_coherent(mdev->dma_dev, Z087_BD_AREA_SIZE, (void *)np->bd_base, np->bd_hw);
> +err_napi:
> +	netif_napi_del(&np->napi);
> +err_mem:
> +	mcb_set_drvdata(mdev, NULL);
> +	mcb_release_mem(mem);
> +
> +	return res;
> +}
> +
> +static void z87_remove(struct mcb_device *mdev)
> +{
> +	struct net_device *dev = mcb_get_drvdata(mdev);
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	/* disable reset task first */
> +	cancel_work_sync(&np->reset_task);
> +	unregister_netdev(dev);
> +	z87_phy_unregister(dev);
> +	z87_phy_unregister_mdio(dev);
> +	netif_napi_del(&np->napi);
> +	z87_i2c_free(np->i2c);
> +	mcb_set_drvdata(mdev, NULL);
> +
> +	if (z87_hw_recover(dev) < 0) {
> +		/*
> +		 * The reset could not be confirmed and no hardware reset
> +		 * mechanism is available through MCB. DMA may still be active,
> +		 * so intentionally leak the DMA allocations until reboot.
> +		 * Release the MMIO reservation so a later probe can retry
> +		 * quiescing the core before allocating new DMA memory.
> +		 */
> +		dev_err(&mdev->dev, "Hardware still not idle, leaking DMA buffers\n");
> +	} else {
> +		dma_free_coherent(mdev->dma_dev, Z087_BD_AREA_SIZE,
> +				  (void *)np->bd_base, np->bd_hw);
> +	}
> +
> +	mcb_release_mem(np->mem);
> +}
> +
> +static void z87_shutdown(struct mcb_device *mdev)
> +{
> +	struct net_device *dev = mcb_get_drvdata(mdev);
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	cancel_work_sync(&np->reset_task);
> +
> +	rtnl_lock();
> +	netif_device_detach(dev);
> +	dev_close(dev);
> +	if (z87_hw_recover(dev) < 0)
> +		netdev_err(dev, "Hardware still not idle at shutdown, retaining DMA buffers\n");
> +	rtnl_unlock();
> +}
> +
> +static const struct mcb_device_id men_z87_ids[] = {
> +	{ .device = MEN_ETH_ID_Z087 },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(mcb, men_z87_ids);
> +
> +static struct mcb_driver mcb_driver = {
> +	.driver = {
> +		.name = "z087-eth",
> +	},
> +	.probe = z87_probe,
> +	.remove = z87_remove,
> +	.shutdown = z87_shutdown,
> +	.id_table = men_z87_ids,
> +};
> +module_mcb_driver(mcb_driver);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("duagon Ethernet IP Core driver");
> +MODULE_AUTHOR("Thomas Schnuerer");
> +MODULE_AUTHOR("Javier Rodriguez");
> +MODULE_IMPORT_NS("MCB");
> diff --git a/drivers/net/ethernet/men/z87/men_z87_main.h b/drivers/net/ethernet/men/z87/men_z87_main.h
> new file mode 100644
> index 000000000000..71a8c6b922e0
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_main.h
> @@ -0,0 +1,118 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/* men_z87_main.h: MEN Z087 ethernet driver.
> + *
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#ifndef _MEN_Z87_MAIN_
> +#define _MEN_Z87_MAIN_
> +
> +#include <linux/netdevice.h>
> +#include <linux/etherdevice.h>
> +#include <linux/ethtool.h>
> +#include <linux/skbuff.h>
> +#include <linux/mii.h>
> +#include <linux/phy.h>
> +#include <linux/phylink.h>
> +#include <linux/i2c.h>
> +#include <linux/bits.h>
> +#include <linux/bitops.h>
> +#include <linux/i2c-algo-bit.h>
> +
> +#define Z087_ETHBUF_SIZE	0x1000		/* size of 1 BD, PAGESZ aligned */
> +#define Z087_CFGREG_SIZE	0x800		/* all from MODER to last Rx BD */
> +#define WD_TX_TIMEOUT		(5 * HZ)	/* 5 seconds TX wait timeout */
> +#define Z87_PACKLEN_DEFAULT	0x003c05fc	/* packet length defaults (without FCS) */
> +
> +/* BDDEF Buffer Descriptor defines
> + * Buffer Descriptor defines. ETH MAC can maintain up to 128 BDs in total.
> + * (0x80) BD location = base + 0x400 - base + 0x7ff ( =0x400 )
> + */
> +#define Z087_BDSIZE		0x8		/* size in bytes of one BD */
> +#define Z087_TBD_NUM		0x40		/* default number of TBDs */
> +#define Z087_RBD_NUM		0x40		/* Z087_TBD_NUM make both equal	*/
> +
> +/* BDAREA address defines within one Buffer descriptor */
> +#define Z087_BD_OFFS_LEN	0x2		/* offset of length within  BD */
> +#define Z087_BD_OFFS_ADR	0x4		/* offset of Tx/Rx frame within this BD */
> +
> +enum z87_state {
> +	__Z87_DOWN,	/* block TX and NAPI IRQ rearming while down */
> +	__Z87_HW_DEAD,	/* core failed to idle, DMA buffers retained */
> +};
> +
> +/*
> + * TX/RX Buffer Descriptors
> + * located between z87_base+0x400 and z87_base+0x800
> + */
> +struct z87_bd {
> +	void *addr;		/* pointer to buffer (cpu addr) */
> +	dma_addr_t dma;		/* dma handle from dma_map_single or dma_alloc_coherent */
> +	struct sk_buff *skb;	/* pointer to skb for this BD */
> +};
> +
> +/*
> + * z87_i2c: structure for i2c core
> + */
> +struct z87_i2c {
> +	unsigned long base_addr;
> +	struct i2c_adapter adapter;
> +	struct i2c_algo_bit_data algo_bit;
> +	unsigned int i2c_bug;
> +};
> +
> +/*
> + * z87_desc: structure for a single buffer descriptor used by the hardware.
> + * They are located between z87_base+0x400 and z87_base+0x800.
> + * This structure represents a single buffer descriptor used by the Z87 hardware.
> + * It contains the flags and the address of the buffer associated with this descriptor.
> + * It is used by the driver to manage the transmission and reception of network packets.
> + */
> +struct z87_desc {
> +	__le32 flags;	/* flags for the buffer descriptor */
> +	__le32 addr;	/* address of the buffer */
> +};
> +
> +#define Z087_BD_AREA_SIZE	((Z087_TBD_NUM + Z087_RBD_NUM) * sizeof(struct z87_desc))
> +
> +struct z87_phy {
> +	struct mii_bus *mdiobus;
> +	struct phy_device *phydev;
> +	struct phylink *phylink;
> +	struct phylink_config phylink_config;
> +	bool hf_supported;		/* half/full duplex capability */
> +};
> +
> +/*
> + * z087_private: main data struct for the driver
> + */
> +struct z87_private {
> +	u32 cur_rx;				/* current position of the Rx Bd */
> +	u32 cur_tx;				/* next Tx BD to be filled */
> +	u32 dty_tx;				/* oldest dirty Tx BD */
> +	unsigned long bd_base;			/* start address of BDs in RAM */
> +	dma_addr_t bd_hw;			/* DMA address of BDs in RAM */
> +	u32 features;				/* feature flags for the driver */
> +	struct work_struct reset_task;		/* process context resetting (ndo_tx_timeout) */
> +	struct z87_bd tx_bd[Z087_TBD_NUM];	/* Tx Buffer Descriptor address */
> +	struct z87_bd rx_bd[Z087_RBD_NUM];	/* Rx Buffer Descriptor address */
> +	struct z87_desc *tx_desc;		/* pointer to Tx descriptors */
> +	struct z87_desc *rx_desc;		/* pointer to Rx descriptors */
> +	raw_spinlock_t lock;			/* main lock, taken in hardirq */
> +	spinlock_t tx_lock;			/* lock for TX */
> +	struct device *dma_dev;			/* the device we belong to */
> +	struct device *parent;			/* parent device */
> +	struct z87_phy phy;			/* PHY device information */
> +	u32 msg_enable;				/* debug message level */
> +	struct napi_struct napi;		/* NAPI struct */
> +	struct net_device *dev;			/* net device */
> +	struct z87_i2c *i2c;			/* i2c private data */
> +	struct resource *mem;			/* memory resource */
> +	unsigned long state;
> +};
> +
> +extern const struct ethtool_ops men_z87_ethtool_ops;
> +
> +#endif /* _MEN_Z87_MAIN_ */
> diff --git a/drivers/net/ethernet/men/z87/men_z87_phy.c b/drivers/net/ethernet/men/z87/men_z87_phy.c
> new file mode 100644
> index 000000000000..9e968b70b4c8
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_phy.c
> @@ -0,0 +1,229 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#include <linux/mii.h>
> +#include "men_z87_main.h"
> +#include "men_z87_hw.h"
> +#include "men_z87_phy.h"
> +
> +/* timeout to wait for reply from MII */
> +#define MII_ACCESS_TIMEOUT	10000
> +
> +#define Z087_PHY_IDLE_POLL_US	10
> +#define Z087_PHY_IDLE_TOUT_US	10000
> +
> +static int z87_wait_status_busy_change(struct net_device *dev)
> +{
> +	u32 miival;
> +	int res;
> +
> +	res = read_poll_timeout_atomic(z87_read32, miival,
> +				       !(miival & OETH_MIISTATUS_BUSY),
> +				       Z087_PHY_IDLE_POLL_US, Z087_PHY_IDLE_TOUT_US,
> +				       false, dev, Z087_REG_MIISTATUS);
> +	if (res) {
> +		netdev_err(dev, "*** MII Read timeout!\n");
> +		return -ETIMEDOUT;
> +	}
> +
> +	return 0;
> +}
> +
> +static int z87_mdio_read(struct mii_bus *bus, int addr, int regnum)
> +{
> +	struct net_device *dev = bus->priv;
> +	int res;
> +
> +	/* wait until a previous BUSY disappears */
> +	res = z87_wait_status_busy_change(dev);
> +	if (res < 0)
> +		goto mdio_read_out;
> +
> +	/*
> +	 * set up combined PHY and Register within Phy,
> +	 * then kick off read cmd
> +	 */
> +	z87_write32(dev, Z087_REG_MIIADR, (regnum & 0xff) << 8 | addr);
> +	z87_write32(dev, Z087_REG_MIICMD, OETH_MIICMD_RSTAT);
> +
> +	/* wait until the PHY finished */
> +	res = z87_wait_status_busy_change(dev);
> +	if (res < 0)
> +		goto mdio_read_out;
> +
> +	/* fetch read Value from MIIRX_DATA */
> +	res = z87_read32(dev, Z087_REG_MIIRX_DATA);
> +
> +mdio_read_out:
> +	return res;
> +}
> +
> +static int z87_mdio_write(struct mii_bus *bus, int addr, int regnum, u16 val)
> +{
> +	struct net_device *dev = bus->priv;
> +	int res;
> +
> +	/* wait until a previous BUSY disappears */
> +	res = z87_wait_status_busy_change(dev);
> +	if (res < 0)
> +		goto mdio_write_out;
> +
> +	z87_write32(dev, Z087_REG_MIIADR, (regnum & 0xff) << 8 | addr);
> +	z87_write32(dev, Z087_REG_MIITX_DATA, val);
> +	z87_write32(dev, Z087_REG_MIICMD, OETH_MIICMD_WCTRLDATA);
> +
> +	/* wait until a previous BUSY disappears */
> +	res = z87_wait_status_busy_change(dev);
> +
> +mdio_write_out:
> +	return res;
> +}
> +
> +static struct z87_private *z87_config_to_priv(struct phylink_config *config)
> +{
> +	return container_of(config, struct z87_private, phy.phylink_config);
> +}
> +
> +static void z87_mac_config(struct phylink_config *config, unsigned int mode,
> +			   const struct phylink_link_state *state)
> +{
> +}
> +
> +static void z87_mac_link_up(struct phylink_config *config,
> +			    struct phy_device *phy, unsigned int mode,
> +			    phy_interface_t interface, int speed, int duplex,
> +			    bool tx_pause, bool rx_pause)
> +{
> +	struct z87_private *np = z87_config_to_priv(config);
> +	struct net_device *dev = np->dev;
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&np->lock, flags);
> +	if (duplex == DUPLEX_FULL)
> +		z87_set_mode_flags(dev, OETH_MODER_FULLD);
> +	else
> +		z87_clear_mode_flags(dev, OETH_MODER_FULLD);
> +	raw_spin_unlock_irqrestore(&np->lock, flags);
> +
> +	spin_lock_bh(&np->tx_lock);
> +	if (!test_bit(__Z87_DOWN, &np->state))
> +		netif_wake_queue(dev);
> +	spin_unlock_bh(&np->tx_lock);
> +}
> +
> +static void z87_mac_link_down(struct phylink_config *config, unsigned int mode,
> +			      phy_interface_t interface)
> +{
> +	struct z87_private *np = z87_config_to_priv(config);
> +
> +	netif_stop_queue(np->dev);
> +}
> +
> +static const struct phylink_mac_ops z87_phylink_mac_ops = {
> +	.mac_config	= z87_mac_config,
> +	.mac_link_up	= z87_mac_link_up,
> +	.mac_link_down	= z87_mac_link_down,
> +};
> +
> +int z87_phy_register_mdio(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	struct mii_bus *bus;
> +	int ret;
> +
> +	bus = mdiobus_alloc();
> +	if (!bus)
> +		return -ENOMEM;
> +
> +	bus->name = "men-z87-mdio";
> +	bus->read = z87_mdio_read;
> +	bus->write = z87_mdio_write;
> +	bus->parent = np->parent;
> +	bus->priv = dev;
> +
> +	snprintf(bus->id, MII_BUS_ID_SIZE, "phy-%s", dev_name(np->parent));
> +
> +	ret = mdiobus_register(bus);
> +	if (ret) {
> +		mdiobus_free(bus);
> +		return ret;
> +	}
> +
> +	np->phy.mdiobus = bus;
> +
> +	return 0;
> +}
> +
> +int z87_phy_unregister_mdio(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	mdiobus_unregister(np->phy.mdiobus);
> +	mdiobus_free(np->phy.mdiobus);
> +	np->phy.mdiobus = NULL;
> +
> +	return 0;
> +}
> +
> +int z87_phy_register(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +	struct phylink_config *config;
> +	struct phylink *phylink;
> +	struct phy_device *phydev;
> +
> +	phydev = phy_find_first(np->phy.mdiobus);
> +	if (!phydev) {
> +		netdev_err(dev, "no PHY found on MDIO bus\n");
> +		return -ENODEV;
> +	}
> +
> +	/*
> +	 * Address 0 may be a broadcast alias of the PHY, which its driver can
> +	 * disable at attach time. Prefer the PHY's own address when present.
> +	 */
> +	if (phydev->mdio.addr == 0) {
> +		struct phy_device *next = phy_find_next(np->phy.mdiobus, phydev);
> +
> +		if (next)
> +			phydev = next;
> +	}
> +
> +	config = &np->phy.phylink_config;
> +	config->dev = &dev->dev;
> +	config->type = PHYLINK_NETDEV;
> +	config->mac_capabilities = MAC_10FD | MAC_100FD;
> +	if (np->phy.hf_supported)
> +		config->mac_capabilities |= MAC_10HD | MAC_100HD;
> +	__set_bit(PHY_INTERFACE_MODE_MII, config->supported_interfaces);
> +
> +	phylink = phylink_create(config, NULL, PHY_INTERFACE_MODE_MII,
> +				 &z87_phylink_mac_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);
> +
> +	np->phy.phydev = phydev;
> +	np->phy.phylink = phylink;
> +
> +	return 0;
> +}
> +
> +void z87_phy_unregister(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	phylink_destroy(np->phy.phylink);
> +	np->phy.phylink = NULL;
> +	np->phy.phydev = NULL;
> +}
> +
> +int z87_phy_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return phylink_mii_ioctl(np->phy.phylink, ifr, cmd);
> +}
> diff --git a/drivers/net/ethernet/men/z87/men_z87_phy.h b/drivers/net/ethernet/men/z87/men_z87_phy.h
> new file mode 100644
> index 000000000000..7e172679dfad
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_phy.h
> @@ -0,0 +1,17 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#ifndef _MEN_Z87_PHY_
> +#define _MEN_Z87_PHY_
> +
> +int z87_phy_register_mdio(struct net_device *dev);
> +int z87_phy_unregister_mdio(struct net_device *dev);
> +int z87_phy_register(struct net_device *dev);
> +void z87_phy_unregister(struct net_device *dev);
> +int z87_phy_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd);
> +
> +#endif /* _MEN_Z87_PHY_ */
> diff --git a/drivers/net/ethernet/men/z87/men_z87_regs.h b/drivers/net/ethernet/men/z87/men_z87_regs.h
> new file mode 100644
> index 000000000000..88e93669daa2
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_regs.h
> @@ -0,0 +1,94 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#ifndef _MEN_Z87_REGS_H_
> +#define _MEN_Z87_REGS_H_
> +
> +#include <linux/bits.h>
> +
> +/* Z087_REGISTERS */
> +#define Z087_REG_MODER		0x00	/* Mode control */
> +#define Z087_REG_INT_SRC	0x04	/* IRQ source */
> +#define Z087_REG_INT_MASK	0x08	/* IRQ Masking */
> +#define Z087_REG_PACKLEN	0x18	/* Packet Len (min/max) */
> +#define Z087_REG_COLLCONF	0x1c	/* Collision/Retry Conf */
> +#define Z087_REG_CTRLMODER	0x24	/* Control Module Mode */
> +#define Z087_REG_MIIMODER	0x28	/* MII Mode Register */
> +#define Z087_REG_MIICMD		0x2c	/* MII command */
> +#define Z087_REG_MIIADR		0x30	/* MII Address */
> +#define Z087_REG_MIITX_DATA	0x34	/* MII Transmit Data */
> +#define Z087_REG_MIIRX_DATA	0x38	/* MII Receive Data */
> +#define Z087_REG_MIISTATUS	0x3c	/* MII Status */
> +#define Z087_REG_MAC_ADDR0	0x40	/* MAC Addr[0-3] */
> +#define Z087_REG_MAC_ADDR1	0x44	/* MAC Addr[4-5] */
> +#define Z087_REG_HASH_ADDR0	0x48	/* Hash Reg 0 */
> +#define Z087_REG_HASH_ADDR1	0x4c	/* Hash Reg 1 */
> +#define Z087_REG_TXCTRL		0x50	/* TX control */
> +#define Z087_REG_BDSTART	0x5c	/* Startaddr of TxRx BDs */
> +#define Z087_REG_RXEMPTY0	0x60	/* RxBD[31:0] empty Flag */
> +#define Z087_REG_RXEMPTY1	0x64	/* RxBD[63:32]empty Flag */
> +#define Z087_REG_TXEMPTY0	0x68	/* TxBD[31:0] empty Flag */
> +#define Z087_REG_TXEMPTY1	0x6c	/* TxBD[63:32]empty Flag */
> +#define Z087_REG_RXBDSTAT	0x70	/* RxBD count and status */
> +#define Z087_REG_SMBCTRL	0x74	/* SMBus bitbang interface */
> +#define Z087_REG_COREREV	0x78	/* core revision register */
> +#define Z087_REG_RXERRCNT1	0x7c	/* Symbol/CRC errors count */
> +#define Z087_REG_RXERRCNT2	0x80	/* # of rcvd Frames/busy Err count */
> +#define Z087_REG_TXERRCNT1	0x84	/* FIFO underrun/Late coll. count */
> +#define Z087_REG_TXERRCNT2	0x88	/* # of sent frames/TxBD full count */
> +
> +/* TXDB Tx Buffer Descriptor Bits */
> +#define OETH_TX_BD_UNDERRUN	BIT(8)		/* Tx BD Underrun Status */
> +#define OETH_TX_BD_RETRY	GENMASK(7, 4)	/* Tx BD Retry Status */
> +#define OETH_TX_BD_RETLIM	BIT(3)		/* Tx BD Retransm Limit Stat */
> +#define OETH_TX_BD_LATECOL	BIT(2)		/* Tx BD Late Collision Stat */
> +#define OETH_TX_BD_DEFER	BIT(1)		/* Tx BD Defer Status */
> +#define OETH_TX_BD_CARRIER	BIT(0)		/* Tx BD Carrier Sense Lost Status */
> +
> +/* RXDB Rx Buffer Descriptor Bits */
> +#define OETH_RX_BD_EMPTY	BIT(15)		/* Rx BD Empty */
> +#define OETH_RX_BD_OVERRUN	BIT(6)		/* Rx BD Overrun Status */
> +#define OETH_RX_BD_INVSYMB	BIT(5)		/* Rx BD Invalid Symbol Status */
> +#define OETH_RX_BD_DRIBBLE	BIT(4)		/* Rx BD Dribble Nibble Status */
> +#define OETH_RX_BD_TOOLONG	BIT(3)		/* Rx BD Too Long Status */
> +#define OETH_RX_BD_SHORT	BIT(2)		/* Rx BD Too Short Frame Status */
> +#define OETH_RX_BD_CRCERR	BIT(1)		/* Rx BD CRC Error Status */
> +#define OETH_RX_BD_LATECOL	BIT(0)		/* Rx BD Late Collision Status */
> +
> +/* COREREV Core Revision Bits */
> +#define REG_COREREV_IRQNEWEN	BIT(8)		/* Enable new interrupt behavior */
> +
> +/* MODER Register bits description */
> +#define OETH_MODER_RXEN		BIT(0)		/* Receive Enable */
> +#define OETH_MODER_TXEN		BIT(1)		/* Transmit Enable */
> +#define OETH_MODER_BRO		BIT(3)		/* Broadcast Enable*/
> +#define OETH_MODER_IAM		BIT(4)		/* Use Individual Hash */
> +#define OETH_MODER_PRO		BIT(5)		/* Promisc Mode */
> +#define OETH_MODER_IFG		BIT(6)		/* Min. IFG not required  REV01:NA */
> +#define OETH_MODER_EXDFREN	BIT(9)		/* Excess Defer REV01:NA	*/
> +#define OETH_MODER_FULLD	BIT(10)		/* Full Duplex */
> +#define OETH_MODER_CRCEN	BIT(13)		/* CRC Enable */
> +#define OETH_MODER_PAD		BIT(15)		/* Pad Enable */
> +#define OETH_MODER_RECSMALL	BIT(16)		/* Receive Small REV01:NA */
> +#define OETH_MODER_RX_IDLE	BIT(17)		/* RX Idle Status */
> +#define OETH_MODER_TX_IDLE	BIT(18)		/* TX Idle Status */
> +#define OETH_MODER_HD_AVAL	BIT(19)		/* Half duplex available */
> +
> +/* INTS Interrupt Source Register bits description */
> +#define OETH_INT_TXF            BIT(0)          /* Transmit Frame IRQ */
> +#define OETH_INT_TXE		BIT(1)		/* Transmit Error IRQ */
> +#define OETH_INT_RXF		BIT(2)		/* Receive Frame IRQ */
> +#define OETH_INT_RXE		BIT(3)		/* Receive Error IRQ */
> +
> +/* CMDR MII Command Register */
> +#define OETH_MIICMD_RSTAT	BIT(1)		/* Read Status */
> +#define OETH_MIICMD_WCTRLDATA	BIT(2)		/* Write Control Data */
> +
> +/* MIISR MII Status Register */
> +#define OETH_MIISTATUS_BUSY	BIT(1)		/* MII Busy */
> +
> +#endif /* _MEN_Z87_REGS_H_ */

Can we please split it up in multiple patches? It is hard to review as a 
single file and keep track of what is going on.

