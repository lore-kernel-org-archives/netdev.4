Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476965;
	b=Ew6qxSDauXNe/QxaclVXgvtG1uwJq2JB1yx88dXUmfnrNFOdDimEkLce60IDqVcS98BO
	 WajgCDevRtH6i0ejkmOC1QaOfNrCGGoQCww/onIVm0oz4ReYqd0nIP3wfaQqreOKYlaQ8
	 OSEeEyRJcoZ/ZKPFya/VXkeRL7JwjK/WAtO7+lXNOYGGG/LlLZG4xra15+4e7qwEJRVkx
	 LHUvOlcvbBGLR88RpNsPrdq1Kp3RuMB19/814499wespow9yEC6WeFrTmlO/Z8dS/nMwh
	 n6ZXqFzfb8OY4u712zEiPMuwJ+KbqN0sZOmJqcQqx74C59K047qHsIxIg8ykBNC6zKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3cM+qaCsOd7beYcoo8DUO48SKVj+x6GaqSmv3y6KFVY=;
	b=N2Aj1U/5pkaK98uILkEtE/gU12eRu/nnzOeGvqxu35kEjpuOoUllWLeZZAZx1vReBXd0
	 yG8J6VN71mMtmzVJpGIZJNIkjYHhV9QSaefVby9PsJYPhTzaUsyXRNcxuEDgN3o3HVOvm
	 kVuqHZyRvgxVzcs830KjHLP92dFEos8EWL8ZcNrobWyDXyiIbfVbkSz11T79S06gUeu/x
	 KErRINoZGbJhREYygzl7Ojnum+5nPFs9i8C7VvIMiw0wKT0PqQbLOGOp8g2He1R0CHFfM
	 nNleifH8x9n22tLGQY2k7HZbQx8FDU+PCk/P2Eb64zFk3sDyBdHbjKvSfEEhemKE8PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TKrPFknA;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2AE606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD2AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TKrPFknA
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c9f66cb38so105355585a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797476964; x=1798081764; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cM+qaCsOd7beYcoo8DUO48SKVj+x6GaqSmv3y6KFVY=;
        b=TKrPFknAn1KVPTXOb+c5/IQCzsA7NWVY2OgSgkEjwi0G4G1spB4nJjwri/mhKLnIRw
         zUItFd3Ny9Pa+1PEm0H8/VfIyoTb0XC50EQeIutIWHYtEuptfgCwEJLT4Tt2oZbQpJie
         +15TsrQp30Mg1BoMrDc8oK1+Cssw42yQFdaR3pz/nzDZJLW10rXkKA2Z77YkXUYcaBgm
         XZPrAnsafXh4uNMpBPihLVXgr8DeSnCDJHxV3q+wdVP2+uG6l7kcOYuYFyV/r3pRZBBV
         Xr6Ubl80ih7Qkm8Y72kBLNHL6TdVDTssVmlSid39jtLbg0IBKj+HPcuHDhLHdIX7pyhA
         Fcog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476964; x=1798081764;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cM+qaCsOd7beYcoo8DUO48SKVj+x6GaqSmv3y6KFVY=;
        b=vfzGvCEwHhB3Z4Vf+TvvM45TaY1fkmOTVbkjL6NHIwTed61FPwuD/LW1ImaYIRvTni
         5VYBmIVRTROf+wbZAzKWao8r2XY0Io/UXSGbFyK4ilBLooisIzKUWWQEJ40YNwUXsdIR
         4/oQrSKqfKlsUo2eLLGa4vtZVuDCzMX2Ge9nrahLeNrXFxz3pfEZPsvZlGwC1QUiuQY+
         uQMOf98wNGka8AArFIennvuiqzVjUsGKUpvZSlOEIzLYkYU5w+BY2pNmTEe8rxmJxv02
         whe02/qmCxyUM1irgEwvEgRA5EnHtCUAYQ0J2ynyVL8+CpAQVD9bOJfjaKHuIsdet63g
         nQRw==
X-Forwarded-Encrypted: i=1; AL+hErHc0fHIASSw5UoPWNp39OuZDMAVV//dHIn7I4QYxxM4U/xSlsWXiwsErWMNDVlegN3zhVFwRy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnfDAF5j8Ta8hytRBq6L+E66j5hJp3q61O04zeFXkSuiKxiQfV
	+zbEJPJVf18/qhT7Vdu+hBZGR7f2JRdsvN0M3QmlURW/dAxw7P8D9P2hWkss1aq3/HkqjAbjOTv
	aX9Hqoou17w==
X-Received: from qvac6-n2.prod.google.com ([2002:a05:6214:8206:20b0:924:3986:acc5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:471f:b0:946:1dc:a276
 with SMTP id af79cd13be357-94e6d15aaf3mr418099585a.18.1797476963491; Wed, 16
 Dec 2026 19:09:23 -0800 (PST)
Date: Wed, 16 Dec 2026 22:09:22 -0500
In-Reply-To: <20261208120454.692010-2-tianx@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208120454.692010-1-tianx@yunsilicon.com> <20261208120454.692010-2-tianx@yunsilicon.com>
Message-ID: <willemb.35bb831b1e569@google.com>
Subject: Re: [PATCH v3 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver skeleton
From: Willem de Bruijn <willemb@google.com>
To: Xin Tian <tianx@yunsilicon.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>
Cc: weihg@yunsilicon.com, netdev@vger.kernel.org, kerneljasonxing@gmail.com
Content-Type: text/plain; charset="utf-8"

Xin Tian wrote:
> The function must be enabled and its register window mapped before the
> driver can touch any hardware. Bind it here: enable the device, reserve
> and map its BAR, and set the 64-bit DMA mask. On its own this only has
> to bring the function up at probe and tear it back down at remove.
> 
> Signed-off-by: Xin Tian <tianx@yunsilicon.com>
> ---
>  MAINTAINERS                                   |   7 +
>  drivers/net/ethernet/Kconfig                  |   1 +
>  drivers/net/ethernet/Makefile                 |   1 +
>  drivers/net/ethernet/yunsilicon/Kconfig       |  26 ++++
>  drivers/net/ethernet/yunsilicon/Makefile      |   8 +
>  .../ethernet/yunsilicon/xsc/common/xsc_core.h |  35 +++++
>  .../ethernet/yunsilicon/xsc/common/xsc_reg.h  |  23 +++
>  .../net/ethernet/yunsilicon/xsc/pci/Kconfig   |  16 ++
>  .../net/ethernet/yunsilicon/xsc/pci/Makefile  |   9 ++
>  .../net/ethernet/yunsilicon/xsc/pci/main.c    | 146 ++++++++++++++++++
>  10 files changed, 272 insertions(+)
>  create mode 100644 drivers/net/ethernet/yunsilicon/Kconfig
>  create mode 100644 drivers/net/ethernet/yunsilicon/Makefile
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c24144478..83c8d87ff 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -30069,6 +30069,13 @@ S:	Maintained
>  F:	Documentation/input/devices/yealink.rst
>  F:	drivers/input/misc/yealink.*
>  
> +YUNSILICON XSC DRIVERS
> +M:	Honggang Wei <weihg@yunsilicon.com>
> +M:	Xin Tian <tianx@yunsilicon.com>
> +L:	netdev@vger.kernel.org
> +S:	Maintained
> +F:	drivers/net/ethernet/yunsilicon/
> +
>  ZD1211RW WIRELESS DRIVER
>  L:	linux-wireless@vger.kernel.org
>  S:	Orphan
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
> diff --git a/drivers/net/ethernet/Makefile b/drivers/net/ethernet/Makefile
> index 2b1153d35..976da2434 100644
> --- a/drivers/net/ethernet/Makefile
> +++ b/drivers/net/ethernet/Makefile
> @@ -102,6 +102,7 @@ obj-$(CONFIG_NET_VENDOR_WANGXUN) += wangxun/
>  obj-$(CONFIG_NET_VENDOR_WIZNET) += wiznet/
>  obj-$(CONFIG_NET_VENDOR_XILINX) += xilinx/
>  obj-$(CONFIG_NET_VENDOR_XIRCOM) += xircom/
> +obj-$(CONFIG_NET_VENDOR_YUNSILICON) += yunsilicon/
>  obj-$(CONFIG_NET_VENDOR_SYNOPSYS) += synopsys/
>  obj-$(CONFIG_NET_VENDOR_PENSANDO) += pensando/
>  obj-$(CONFIG_OA_TC6) += oa_tc6.o
> diff --git a/drivers/net/ethernet/yunsilicon/Kconfig b/drivers/net/ethernet/yunsilicon/Kconfig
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
> +	bool "Yunsilicon devices"
> +	default y
> +	depends on PCI
> +	depends on 64BIT || COMPILE_TEST
> +	help
> +	  If you have a network (Ethernet) device belonging to this class,
> +	  say Y.
> +
> +	  Note that the answer to this question doesn't directly affect the
> +	  kernel: saying N will just cause the configurator to skip all
> +	  the questions about Yunsilicon cards. If you say Y, you will be asked
> +	  for your specific card in the following questions.
> +
> +if NET_VENDOR_YUNSILICON
> +
> +source "drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig"
> +
> +endif # NET_VENDOR_YUNSILICON
> diff --git a/drivers/net/ethernet/yunsilicon/Makefile b/drivers/net/ethernet/yunsilicon/Makefile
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
> +obj-$(CONFIG_YUNSILICON_XSC_PCI) += xsc/pci/
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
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
> +#define XSC_PCI_VENDOR_ID		0x1f67
> +
> +#define XSC_MC_PF_DEV_ID		0x1011
> +
> +#define XSC_MF_HOST_PF_DEV_ID		0x1051
> +#define XSC_MF_SOC_PF_DEV_ID		0x1053
> +
> +#define XSC_MS_PF_DEV_ID		0x1111
> +
> +#define XSC_MV_HOST_PF_DEV_ID		0x1151
> +#define XSC_MV_SOC_PF_DEV_ID		0x1153
> +
> +#define XSC_PAGE_SHIFT_4K		12
> +#define XSC_PAGE_SIZE_4K		(_AC(1, UL) << XSC_PAGE_SHIFT_4K)
> +
> +struct xsc_core_device {
> +	struct pci_dev		*pdev;
> +	struct device		*device;
> +
> +	void __iomem		*bar;
> +	int			bar_num;
> +};
> +
> +#endif
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h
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
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig b/drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig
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
> +	tristate "Yunsilicon XSC PCI driver"
> +	depends on PCI
> +	depends on NET
> +	help
> +	  This driver provides the PCI core for Yunsilicon XSC
> +	  ethernet devices.
> +
> +	  To compile this driver as a module, choose M here. The module
> +	  will be called xsc_pci.
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> new file mode 100644
> index 000000000..c163aa950
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> @@ -0,0 +1,9 @@
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> +# All rights reserved.
> +
> +ccflags-y += -I$(srctree)/drivers/net/ethernet/yunsilicon/xsc
> +
> +obj-$(CONFIG_YUNSILICON_XSC_PCI) += xsc_pci.o
> +
> +xsc_pci-y := main.o
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> new file mode 100644
> index 000000000..5686fe595
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> @@ -0,0 +1,146 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
> + * All rights reserved.
> + */
> +
> +#include <linux/slab.h>
> +
> +#include "common/xsc_core.h"
> +
> +static const struct pci_device_id xsc_pci_id_table[] = {
> +	{ PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MC_PF_DEV_ID) },
> +	{ PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MF_HOST_PF_DEV_ID) },
> +	{ PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MF_SOC_PF_DEV_ID) },
> +	{ PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MS_PF_DEV_ID) },
> +	{ PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MV_HOST_PF_DEV_ID) },
> +	{ PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MV_SOC_PF_DEV_ID) },
> +	{ 0 }
> +};
> +
> +static int xsc_set_dma_caps(struct pci_dev *pdev)
> +{
> +	int err;
> +
> +	err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
> +	if (!err)
> +		dma_set_max_seg_size(&pdev->dev, SZ_2G);
> +
> +	return err;
> +}
> +
> +static int xsc_pci_init(struct xsc_core_device *xdev)
> +{
> +	struct pci_dev *pdev = xdev->pdev;
> +	void __iomem *bar_base;
> +	int bar_num = 0;
> +	int err;
> +
> +	err = pci_enable_device(pdev);
> +	if (err) {
> +		pci_err(pdev, "failed to enable PCI device: err=%d\n", err);
> +		goto err_out;
> +	}
> +
> +	err = pci_request_region(pdev, bar_num, KBUILD_MODNAME);
> +	if (err) {
> +		pci_err(pdev, "failed to request %s pci_region=%d: err=%d\n",
> +			KBUILD_MODNAME, bar_num, err);
> +		goto err_disable;
> +	}
> +
> +	pci_set_master(pdev);
> +
> +	err = xsc_set_dma_caps(pdev);
> +	if (err) {
> +		pci_err(pdev, "failed to set DMA capabilities mask: err=%d\n",
> +			err);
> +		goto err_release_region;
> +	}
> +
> +	bar_base = pci_ioremap_bar(pdev, bar_num);
> +	if (!bar_base) {
> +		pci_err(pdev, "failed to ioremap %s bar%d\n", KBUILD_MODNAME,
> +			bar_num);
> +		err = -ENOMEM;
> +		goto err_release_region;
> +	}
> +
> +	err = pci_save_state(pdev);
> +	if (err) {
> +		pci_err(pdev, "pci_save_state failed: err=%d\n", err);
> +		goto err_io_unmap;
> +	}
> +
> +	xdev->bar_num = bar_num;
> +	xdev->bar = bar_base;
> +
> +	return 0;
> +
> +err_io_unmap:
> +	iounmap(bar_base);
> +err_release_region:
> +	pci_release_region(pdev, bar_num);
> +err_disable:
> +	pci_disable_device(pdev);
> +err_out:
> +	return err;
> +}
> +
> +static void xsc_pci_fini(struct xsc_core_device *xdev)
> +{
> +	struct pci_dev *pdev = xdev->pdev;
> +
> +	iounmap(xdev->bar);
> +	pci_release_region(pdev, xdev->bar_num);
> +	pci_disable_device(pdev);
> +}
> +
> +static int xsc_pci_probe(struct pci_dev *pci_dev,
> +			 const struct pci_device_id *id)
> +{
> +	struct xsc_core_device *xdev;
> +	int err;
> +
> +	xdev = kzalloc_obj(*xdev, GFP_KERNEL);
> +	if (!xdev)
> +		return -ENOMEM;
> +
> +	xdev->pdev = pci_dev;
> +	xdev->device = &pci_dev->dev;
> +
> +	pci_set_drvdata(pci_dev, xdev);
> +	err = xsc_pci_init(xdev);
> +	if (err)
> +		goto err_unset_pci_drvdata;
> +
> +	return 0;
> +
> +err_unset_pci_drvdata:
> +	pci_set_drvdata(pci_dev, NULL);
> +	kfree(xdev);
> +
> +	return err;
> +}
> +
> +static void xsc_pci_remove(struct pci_dev *pci_dev)
> +{
> +	struct xsc_core_device *xdev = pci_get_drvdata(pci_dev);
> +
> +	xsc_pci_fini(xdev);
> +	pci_set_drvdata(pci_dev, NULL);
> +	kfree(xdev);
> +}
> +
> +static struct pci_driver xsc_pci_driver = {
> +	.name		= KBUILD_MODNAME,
> +	.id_table	= xsc_pci_id_table,
> +	.probe		= xsc_pci_probe,
> +	.remove		= xsc_pci_remove,
> +};
> +
> +module_pci_driver(xsc_pci_driver);
> +
> +MODULE_DEVICE_TABLE(pci, xsc_pci_id_table);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("Yunsilicon XSC PCI driver");
> -- 
> 2.43.0

Please address the sashiko findings in v4

pw-bot: cr

