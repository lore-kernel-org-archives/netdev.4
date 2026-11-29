Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795920836;
	b=ewZaj92f91X9oeOTjYPWMAsUrvlCglro526+Pm2EqCsifT2drl8RrDQKrlB5DPvoPmVx
	 e0AxMhI4KdvrI6oESLWd8fLNGXjOKVTXLBZ46u2a/vHqysByvHambSEkxntpki1oRIVwp
	 xAKRBvbTvH6oeOjb8KNOq2sWSsFej2oyAvgtDJGSwnRNiAyXRE0wtOzcnH8Dz0i/3qzKG
	 AmHqOoqBCbpPCCgS4+Yf1wR3AxOD4MAkinga1r9TUVIwBhP12RlJdfDGJ5S+CSuxBy+u/
	 LnOjKJvXCgp6CGYcZcukYM2JsRcZQ1YGXqrEKTbYmzElUlxAOVJOaQ6WlWll/fQrhkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=acgYMCLFlA5MnkMq3TsY9DFuIvD93qPE7V5qMZmTc6s=;
	b=dg90KfGo87WOdAk6GBCMQx1yz3ig2+lsjXtDGG6zK9XWsdtR+YYQSk+rumSbIY1V5hfu
	 KHJ33j1cSJ/+UuaBRo2Sm0soB32QMCK7mY6RaNSbKk/0pTGvnJKuiTm+w8rHjqZ4q0NGJ
	 Q2TiFOUGOtetx5y5DJNxTgHfNig3GQdT5JHCo0h6E/0cIFxli2fqenS/2gt8G2w++wPY/
	 C5tchSMXqCIcZStwZP2T7C+eUX8LJ0K+uHRKh7qumT5YXg0j2f5wfYbmUux70VXBCoRJi
	 f7WI13/XmUeu8LwYQ7u95eE8T9q9XDeL2ZVcLBLFvqZnB//e3RZVuAEQlrxQtiC7E2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfVI20fD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11F3606A324
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 02:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C11F3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfVI20fD
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1a3374400so7527250e87.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 18:53:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795920834; cv=none;
        d=google.com; s=arc-20260327;
        b=VLqnjdqOa0aswVYK9zaw74xRhOOTCUG5cL5/5qeEfqFlb9/T28u/doIQrlNB2n7Ptt
         LkS+ysS596Cyco5ncX/kr2LtuFd+Qw7r5rQsvAaAiiShpLyolsjnOb1ylDaf9DgGrWXz
         o05QHGDV0qQmeq7ZaWPBHTCfwquRFp3+JULPQvTASMHc2i7+q5KC4gYwPKCKCUHPqqxL
         03E0gLLfPPcVoPnUkL3gKzE3CptrEdQH2tB4VWOAx3afFlE9jPmb9xsPCgkCwwbN3DGG
         DZcAsPV8IcsN9rsI2ILR1TNReTSUY8XBi/xw3feOm5r3qd2gvsVnnmMXMtNZORgeSCl7
         9dOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=acgYMCLFlA5MnkMq3TsY9DFuIvD93qPE7V5qMZmTc6s=;
        fh=RLhcodA6pF69d0ABuLeNb3RDFwNnC6mYlcnspt6uEjY=;
        b=a1eIqjMP80s/j7WvAEK7pvhrxTKDvJiGSd4WhLVm/qDmVXowu2EHRoezBBVCBQuo3u
         DdcbgO52gdpDfYD3CXb5btO9Yu1jPIPXdYj1+xv6p4xDcqNR4ddgoQOam/C0/R/inNZO
         hjXtbZ1kglf1az7z5APzSbm3INosjN8b9kUJxEIOnXiTL7iObTkm5/rftEUFvVc5IerX
         K6KF063znAjgmKwLdPgwdSKEURiH9U42DOWPQ5358LhjLbkXnBMkJ8JPrNJs9V0eplnb
         y39eZlymDqj9vMEcwvx74urfhoaKhxVwX67Npe1nAXoSG/DIShum8qjC0tg8FZTf19Iu
         oVIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920834; x=1796525634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=acgYMCLFlA5MnkMq3TsY9DFuIvD93qPE7V5qMZmTc6s=;
        b=WfVI20fDtSHzt8uKyoUBOIameyCJRBqyoSiwzLi7Ouvu5Lsk1oZIxuy7rSqSo9rc2t
         sf/4Mi4lPjcdBHZr5iFsYRw/BOEnY7gJhtYwGNL76TKM9rpOR2+cCe+oMkZ4bpOWJkuR
         UoQGLEaF90bVxPsDdDQ+lyen713N+VvRbYyhec+ZHbThtpZbKbNXqvS7EdsVqp7XCr0Z
         /0AsTzG6pwUzSmufmxqdBS3hMoNzoDxDvGvZ/PYo7YSRyWuWcYKFJAl+JMm9M2+lR+2Q
         as6M9J4Em21u0cO7Eh61FU9UJ6bzI0rkTFOIr5LgGlAROJ/GI5OVLGpt3ljr9zcuav3N
         f+jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920834; x=1796525634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acgYMCLFlA5MnkMq3TsY9DFuIvD93qPE7V5qMZmTc6s=;
        b=rD8g+9kn4Pj3K6K/ZII+Wg6iYM1OuLKt8rwE5Q3o3l50ZdBQv3QtXrQ7mg0lEHI/9E
         uHpvXmZf+GEb27M5CoFb0ieM1Jw4Z4o2ZVklqMHSciFU8nryPkakDKVYBVgT1cyDiZAn
         p9E8RK+OOTMziRbT8EDOv9RbwVCvmNjxmfOQiSQi4XqU+Zsjl9O6JkmXIGgdIZ2Z7lnv
         z5kxGBoFvb5XD3ScG4n9QsU6wiV57M73wzRxDCOJJA4C+IUPxBRGj0lmKbha9159L3yP
         SsXWv9ja3IEw1Q7oeBV9Mq10KDvSjSLFhV5K3rCQXGLVJmXgKq8DhmSwxGmOaOkCaq78
         nJiA==
X-Forwarded-Encrypted: i=1; AL+hErHO4RhDpu8BYNyyJbzRcNn64MhJWylbnPMc0oWpjpCnnqx6zG2HkuVgZpqagsPxa1tbwHFpJC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9b6I22FuAKEUbFXDDtfYQBjEa9Efcvxh5tUXTjMjD/SL1Bs82k
	q+eJfOviLpZUQGKw1v0a1ir0gphS7RwRyhWExLR9j/AZUJIQ5QreAKRUo5qgNdmMiP72I+Wozp6
	sjZjK6YMJ4lr07x02QfwJtDgG1hzf8ic=
X-Gm-Gg: AZFdTZfIpMPIxyDDB2h/welN5fGn6Uj/seOXzMDCYJ2gMDlelIYwAIcN2N/bg5SDNiM
	2nm0DUMVXfgfuVhPd4GW3ag3wWUp1S76g0ZIp6b3owGwjKOMFz4mQc9auuAnbY3MI6EAS2a3hzx
	t3jdPcAvOr7M+HUrc+12nOJyaf7IiVNAOcxLQXGccR2uCWWC30TuU5/L98vc1tEMs9wVSUclabH
	W5GdJyWZHQVj3b4wSWnKvYt7hZ0z37uoqPCC3whOFLbYWpgc3f7/Rus1scaHsNjGe1m+6toI3nd
	+W3OQugNv0plwGAwaMm6+nCJ6q1S+1L4XvbyipeJdeXNlBV23EG4+v1fEVExQjeaBaadcALQn2r
	gJxF+/vgdyXvuXh2nNGeJ1rEGZ+LxYsp7MoPIR8GG1EQdF4VHKllpne3WheWEMtnMtgYvrsurD8
	rf171CTIovM5vifh/tM8QsExNVUbC+0uqwZvjhDWeOTCsINtvV7ok=
X-Received: by 2002:a05:6512:1585:b0:5c1:5cce:7f1d with SMTP id
 2adb3069b0e04-5c1bc6803c9mr7835962e87.9.1795920833505; Sat, 28 Nov 2026
 18:53:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145711.70868-2-tianx@yunsilicon.com>
In-Reply-To: <20261126145711.70868-2-tianx@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 10:53:14 +0800
X-Gm-Features: Aa3M54pbb8qJa3LS5v3PQl0AjvR1uXkGjBwoyI7D_9mfVgfuQqJ-GTcTCBXfb8s
Message-ID: <CAL+tcoB7jTCqpstJ7z+NkYQkDh+0_+B2eSd7cFD_ThiWttnzyg@mail.gmail.com>
Subject: Re: [PATCH v2 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver
To: Xin Tian <tianx@yunsilicon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>, weihg@yunsilicon.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 10:57=E2=80=AFPM Xin Tian <tianx@yunsilicon.com> wr=
ote:
>
> skeleton

nit: make it a complete sentence instead of a simple word

>
> Add the Yunsilicon vendor Kbuild glue and the PCI layer of the XSC
> ethernet driver. For now the PCI core only enables the device, maps
> BAR0 and records DMA capabilities; the doorbell, command queue and
> netdev layer are added by subsequent patches.
>
> Signed-off-by: Xin Tian <tianx@yunsilicon.com>
> ---
>  MAINTAINERS                                   |   7 +
>  drivers/net/ethernet/Kconfig                  |   1 +
>  drivers/net/ethernet/Makefile                 |   1 +
>  drivers/net/ethernet/yunsilicon/Kconfig       |  26 +++
>  drivers/net/ethernet/yunsilicon/Makefile      |   8 +
>  .../ethernet/yunsilicon/xsc/common/xsc_core.h |  35 ++++
>  .../ethernet/yunsilicon/xsc/common/xsc_reg.h  |  23 +++
>  .../net/ethernet/yunsilicon/xsc/pci/Kconfig   |  16 ++
>  .../net/ethernet/yunsilicon/xsc/pci/Makefile  |   9 +
>  .../net/ethernet/yunsilicon/xsc/pci/main.c    | 170 ++++++++++++++++++
>  10 files changed, 296 insertions(+)
>  create mode 100644 drivers/net/ethernet/yunsilicon/Kconfig
>  create mode 100644 drivers/net/ethernet/yunsilicon/Makefile
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/main.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c24144478..bc9e7d267 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -30069,6 +30069,13 @@ S:     Maintained
>  F:     Documentation/input/devices/yealink.rst
>  F:     drivers/input/misc/yealink.*
>
> +YUNSILICON XSC DRIVERS
> +M:     Honggang Wei <weihg@yunsilicon.com>
> +M:     Xin Tian <tianx@yunsilicon.com>
> +L:     netdev@vger.kernel.org
> +S:     Maintained
> +F:     drivers/net/ethernet/yunsilicon/xsc
> +
>  ZD1211RW WIRELESS DRIVER
>  L:     linux-wireless@vger.kernel.org
>  S:     Orphan
> diff --git a/drivers/net/ethernet/Kconfig b/drivers/net/ethernet/Kconfig
> index 8581ccba1..88cdf87b0 100644
> --- a/drivers/net/ethernet/Kconfig
> +++ b/drivers/net/ethernet/Kconfig
> @@ -189,6 +189,7 @@ source "drivers/net/ethernet/wangxun/Kconfig"
>  source "drivers/net/ethernet/wiznet/Kconfig"
>  source "drivers/net/ethernet/xilinx/Kconfig"
>  source "drivers/net/ethernet/xircom/Kconfig"
> +source "drivers/net/ethernet/yunsilicon/Kconfig"
>  source "drivers/net/ethernet/zte/Kconfig"
>
>  endif # ETHERNET
> diff --git a/drivers/net/ethernet/Makefile b/drivers/net/ethernet/Makefil=
e
> index 2b1153d35..5b571d761 100644
> --- a/drivers/net/ethernet/Makefile
> +++ b/drivers/net/ethernet/Makefile
> @@ -101,6 +101,7 @@ obj-$(CONFIG_NET_VENDOR_VIA) +=3D via/
>  obj-$(CONFIG_NET_VENDOR_WANGXUN) +=3D wangxun/
>  obj-$(CONFIG_NET_VENDOR_WIZNET) +=3D wiznet/
>  obj-$(CONFIG_NET_VENDOR_XILINX) +=3D xilinx/
> +obj-$(CONFIG_NET_VENDOR_YUNSILICON) +=3D yunsilicon/
>  obj-$(CONFIG_NET_VENDOR_XIRCOM) +=3D xircom/
>  obj-$(CONFIG_NET_VENDOR_SYNOPSYS) +=3D synopsys/
>  obj-$(CONFIG_NET_VENDOR_PENSANDO) +=3D pensando/
> diff --git a/drivers/net/ethernet/yunsilicon/Kconfig b/drivers/net/ethern=
et/yunsilicon/Kconfig
> new file mode 100644
> index 000000000..ffdfdf4bf
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/Kconfig
> @@ -0,0 +1,26 @@
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> +# All rights reserved.
> +#
> +# Yunsilicon driver configuration
> +#
> +
> +config NET_VENDOR_YUNSILICON
> +       bool "Yunsilicon devices"
> +       default y
> +       depends on PCI
> +       depends on 64BIT || COMPILE_TEST
> +       help
> +         If you have a network (Ethernet) device belonging to this class=
,
> +         say Y.
> +
> +         Note that the answer to this question doesn't directly affect t=
he
> +         kernel: saying N will just cause the configurator to skip all
> +         the questions about Yunsilicon cards. If you say Y, you will be=
 asked
> +         for your specific card in the following questions.
> +
> +if NET_VENDOR_YUNSILICON
> +
> +source "drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig"
> +
> +endif # NET_VENDOR_YUNSILICON
> diff --git a/drivers/net/ethernet/yunsilicon/Makefile b/drivers/net/ether=
net/yunsilicon/Makefile
> new file mode 100644
> index 000000000..b2924ccaf
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/Makefile
> @@ -0,0 +1,8 @@
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> +# All rights reserved.
> +#
> +# Makefile for the Yunsilicon device drivers.
> +#
> +
> +obj-$(CONFIG_YUNSILICON_XSC_PCI) +=3D xsc/pci/
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> new file mode 100644
> index 000000000..2d0eda8a2
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> @@ -0,0 +1,35 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> + * All rights reserved.
> + */
> +
> +#ifndef __XSC_CORE_H
> +#define __XSC_CORE_H
> +
> +#include <linux/pci.h>
> +#include <linux/bitfield.h>
> +
> +#define XSC_PCI_VENDOR_ID              0x1f67
> +
> +#define XSC_MC_PF_DEV_ID               0x1011
> +
> +#define XSC_MF_HOST_PF_DEV_ID          0x1051
> +#define XSC_MF_SOC_PF_DEV_ID           0x1053
> +
> +#define XSC_MS_PF_DEV_ID               0x1111
> +
> +#define XSC_MV_HOST_PF_DEV_ID          0x1151
> +#define XSC_MV_SOC_PF_DEV_ID           0x1153
> +
> +#define XSC_PAGE_SHIFT_4K              12
> +#define XSC_PAGE_SIZE_4K               (_AC(1, UL) << XSC_PAGE_SHIFT_4K)
> +
> +struct xsc_core_device {
> +       struct pci_dev          *pdev;
> +       struct device           *device;
> +
> +       void __iomem            *bar;
> +       int                     bar_num;
> +};
> +
> +#endif
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h b/drive=
rs/net/ethernet/yunsilicon/xsc/common/xsc_reg.h
> new file mode 100644
> index 000000000..26773383f
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h
> @@ -0,0 +1,23 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> + * All rights reserved.
> + */
> +
> +#ifndef __XSC_REG_H
> +#define __XSC_REG_H
> +#define CMDQM_HOST_REQ_BUF_BASE_H_ADDR_MEM_ADDR 0x0
> +#define CMDQM_HOST_REQ_BUF_BASE_L_ADDR_MEM_ADDR 0x4
> +#define CMDQM_HOST_REQ_PID_MEM_ADDR 0x8
> +#define CMDQM_HOST_RSP_BUF_BASE_H_ADDR_MEM_ADDR 0x10
> +#define CMDQM_HOST_RSP_BUF_BASE_L_ADDR_MEM_ADDR 0x14
> +#define CMDQM_HOST_RSP_PID_MEM_ADDR 0x18
> +#define CMDQM_HOST_RSP_CID_MEM_ADDR 0x1c
> +#define CMDQM_HOST_VF_ERR_STS_MEM_ADDR 0x20
> +
> +#define DB_CQ_FUNC_MEM_ADDR 0x8c4
> +#define DB_EQ_FUNC_MEM_ADDR 0x8c8
> +#define DB_CQ_CID_DIRECT_MEM_ADDR 0x8cc
> +#define TX_DB_FUNC_MEM_ADDR 0x8d0
> +#define RX_DB_FUNC_MEM_ADDR 0x8d4
> +
> +#endif
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig b/drivers/ne=
t/ethernet/yunsilicon/xsc/pci/Kconfig
> new file mode 100644
> index 000000000..a27a37b3a
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig
> @@ -0,0 +1,16 @@
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> +# All rights reserved.
> +# Yunsilicon PCI configuration
> +#
> +
> +config YUNSILICON_XSC_PCI
> +       tristate "Yunsilicon XSC PCI driver"
> +       depends on PCI
> +       depends on NET
> +       help
> +         This driver provides the PCI core for Yunsilicon XSC
> +         ethernet devices.
> +
> +         To compile this driver as a module, choose M here. The module
> +         will be called xsc_pci.
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile b/drivers/n=
et/ethernet/yunsilicon/xsc/pci/Makefile
> new file mode 100644
> index 000000000..c163aa950
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> @@ -0,0 +1,9 @@
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> +# All rights reserved.
> +
> +ccflags-y +=3D -I$(srctree)/drivers/net/ethernet/yunsilicon/xsc
> +
> +obj-$(CONFIG_YUNSILICON_XSC_PCI) +=3D xsc_pci.o
> +
> +xsc_pci-y :=3D main.o
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/net=
/ethernet/yunsilicon/xsc/pci/main.c
> new file mode 100644
> index 000000000..c926507a7
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> @@ -0,0 +1,170 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> + * All rights reserved.
> + */
> +
> +#include <linux/slab.h>
> +
> +#include "common/xsc_core.h"
> +
> +static const struct pci_device_id xsc_pci_id_table[] =3D {
> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MC_PF_DEV_ID) },
> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MF_HOST_PF_DEV_ID) },
> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MF_SOC_PF_DEV_ID) },
> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MS_PF_DEV_ID) },
> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MV_HOST_PF_DEV_ID) },
> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MV_SOC_PF_DEV_ID) },
> +       { 0 }
> +};
> +
> +static int xsc_set_dma_caps(struct pci_dev *pdev)
> +{
> +       int err;
> +
> +       err =3D dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
> +       if (!err)
> +               dma_set_max_seg_size(&pdev->dev, SZ_2G);
> +
> +       return err;
> +}
> +
> +static int xsc_pci_init(struct xsc_core_device *xdev,
> +                       const struct pci_device_id *id)

Dead @id parameter.

To check for unneeded parameters like this, you can use
-Wunused-parameter under W=3D2 to flag them.

> +{
> +       struct pci_dev *pdev =3D xdev->pdev;
> +       void __iomem *bar_base;
> +       int bar_num =3D 0;
> +       int err;
> +
> +       err =3D pci_enable_device(pdev);
> +       if (err) {
> +               pci_err(pdev, "failed to enable PCI device: err=3D%d\n", =
err);
> +               goto err_out;
> +       }
> +
> +       err =3D pci_request_region(pdev, bar_num, KBUILD_MODNAME);
> +       if (err) {
> +               pci_err(pdev, "failed to request %s pci_region=3D%d: err=
=3D%d\n",
> +                       KBUILD_MODNAME, bar_num, err);
> +               goto err_disable;
> +       }
> +
> +       pci_set_master(pdev);
> +
> +       err =3D xsc_set_dma_caps(pdev);
> +       if (err) {
> +               pci_err(pdev, "failed to set DMA capabilities mask: err=
=3D%d\n",
> +                       err);
> +               goto err_clr_master;
> +       }
> +
> +       bar_base =3D pci_ioremap_bar(pdev, bar_num);
> +       if (!bar_base) {
> +               pci_err(pdev, "failed to ioremap %s bar%d\n", KBUILD_MODN=
AME,
> +                       bar_num);
> +               err =3D -ENOMEM;
> +               goto err_clr_master;
> +       }
> +
> +       err =3D pci_save_state(pdev);
> +       if (err) {
> +               pci_err(pdev, "pci_save_state failed: err=3D%d\n", err);
> +               goto err_io_unmap;
> +       }
> +
> +       xdev->bar_num =3D bar_num;
> +       xdev->bar =3D bar_base;
> +
> +       return 0;
> +
> +err_io_unmap:
> +       pci_iounmap(pdev, bar_base);
> +err_clr_master:
> +       pci_clear_master(pdev);

IIUC, pci_clear_master is redundant since pci_disable_device gets
called soon. A similar patch can be seen in the commit 2f48b1d854e8
("pds_core: remove redundant pci_clear_master()").

> +       pci_release_region(pdev, bar_num);
> +err_disable:
> +       pci_disable_device(pdev);
> +err_out:
> +       return err;
> +}
> +
> +static void xsc_pci_fini(struct xsc_core_device *xdev)
> +{
> +       struct pci_dev *pdev =3D xdev->pdev;
> +
> +       pci_iounmap(pdev, xdev->bar);
> +       pci_clear_master(pdev);

Same here

> +       pci_release_region(pdev, xdev->bar_num);
> +       pci_disable_device(pdev);
> +}
> +
> +static int xsc_pci_probe(struct pci_dev *pci_dev,
> +                        const struct pci_device_id *id)
> +{
> +       struct xsc_core_device *xdev;
> +       int err;
> +
> +       xdev =3D kzalloc_obj(*xdev, GFP_KERNEL);
> +       if (!xdev)
> +               return -ENOMEM;
> +
> +       xdev->pdev =3D pci_dev;
> +       xdev->device =3D &pci_dev->dev;
> +
> +       pci_set_drvdata(pci_dev, xdev);
> +       err =3D xsc_pci_init(xdev, id);
> +       if (err) {
> +               pci_err(pci_dev, "xsc_pci_init failed %d\n", err);

Error logs in xsc_pci_init are enough for users/admins to pinpoint
the issue. How about removing it?

Thanks,
Jason


> +               goto err_unset_pci_drvdata;
> +       }
> +
> +       return 0;
> +
> +err_unset_pci_drvdata:
> +       pci_set_drvdata(pci_dev, NULL);
> +       kfree(xdev);
> +
> +       return err;
> +}
> +
> +static void xsc_pci_remove(struct pci_dev *pci_dev)
> +{
> +       struct xsc_core_device *xdev =3D pci_get_drvdata(pci_dev);
> +
> +       xsc_pci_fini(xdev);
> +       pci_set_drvdata(pci_dev, NULL);
> +       kfree(xdev);
> +}
> +
> +static struct pci_driver xsc_pci_driver =3D {
> +       .name           =3D "xsc-pci",
> +       .id_table       =3D xsc_pci_id_table,
> +       .probe          =3D xsc_pci_probe,
> +       .remove         =3D xsc_pci_remove,
> +};
> +
> +static int __init xsc_init(void)
> +{
> +       int err;
> +
> +       err =3D pci_register_driver(&xsc_pci_driver);
> +       if (err) {
> +               pr_err("failed to register pci driver\n");
> +               return err;
> +       }
> +
> +       return 0;
> +}
> +
> +static void __exit xsc_fini(void)
> +{
> +       pci_unregister_driver(&xsc_pci_driver);
> +}
> +
> +module_init(xsc_init);
> +module_exit(xsc_fini);
> +
> +MODULE_DEVICE_TABLE(pci, xsc_pci_id_table);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("Yunsilicon XSC PCI driver");
> --
> 2.43.0
