Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116424;
	b=zVecHGSDE91874MDPnkK02g/4rYM894bUuJGvEBPaHb6d0S3Jf0tQNYB/FWoTc9Mczlz
	 1TK6cJLm6BkFp7KcyLAwIdIkVdMq4wh50NnKRmpfKerErn7fzh3piaoW3PgvNMk5T7bIr
	 4w92h8L4uqN16crddZw5HlrMv/m5YTsnsbZfJQ+REhN5ZB3zxKdK9cYkTir2lp03rjHMM
	 v6Lh3GjYEgYGuOJmaRv7jTX6Jf2tdrObRX9ytrSnXpoanZOocj3b/G+Cy7TyfCO7Nyqaf
	 yIjamAdNUR0Yhn2vf1ms/QuEqYYvu7Q9nnwbhjkOOrY34AA/OMEVdFHRPL/QiZISPCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116424;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Content-Type:From:Message-Id:
	 Received:X-Lms-Return-Path:References:Reply-To:Subject:Mime-Version:
	 Cc:User-Agent:X-Original-From:To:Date:Content-Transfer-Encoding;
	bh=Pvd2ipMoU69FWe7KMchttWIT8FC7SfQ/tyqRV807d7M=;
	b=pQm+EdfNc5/W2TN/iwdi1mqhNoyus+4NLBDoTQw2880tKDPTo5eeKScFZS8Mv1zVNY69
	 i2u/IwkiJl23gGQkuLAsnocBDUaau7feoMAXRPMF52fIXXpiIg4Vg7oXecghEawO17Vnf
	 UQbjlmVrOSC8vGBILi7Uf6x6+zMPAY/FkNw2Gex5CNwvE3SEjYtvMRA55DT17UHnHDi0q
	 7+UPqS3p6qlMoyPF2pcg5ILD6gkDq4LKlo0/TuSVxYeTEnDXgYRPT2MjRpJz05W/iJ9Wl
	 FQp7etk8aaJc9Vdn2LNQq69Ylrh7dMcv32zxhi/1Ri9vYe/enLX8s8DHYp4G+m39ZnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b="Y8C/PSNC";
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7EF606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 09:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7EF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=Y8C/PSNC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796116417; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Pvd2ipMoU69FWe7KMchttWIT8FC7SfQ/tyqRV807d7M=;
 b=Y8C/PSNCsY6fPBOG9mDDg76W3hQpVk/z4SRjXvQoeWgLGTH3C5H9kZvHnD2f0PcpfLOte2
 IxTvxeIgnzabu+7ue71wC+eC4ZQApO3MO6J7DsEpbHeuGWs/4ZjBmJAfcS/MrX26dH50jg
 b4yKCCbBGI8Jyt3EvVElBUy3Yle0mBKhyhzS8pP+o2lI+W5bWnmaM+cUZdbu9rnLeALJWo
 1LkIpEWvuPav8V+9zAVRolzxM6rkBgYb9nISH+BPdxDv4h0XW+4wwX3sdFvo9XCaNVr0MQ
 gnS1vv1w2tvAKxRS7sQUjJ9iHEw3Vnk9oFvy6PoY6J+ESx40/tTdCiKPkGqPdA==
In-Reply-To: <a3487fb5-8c74-434c-9605-75ef1a430e99@yunsilicon.com>
Content-Type: text/plain; charset=UTF-8
From: "Xin Tian" <tianx@yunsilicon.com>
Message-Id: <6cbcaecb-b0be-4ce9-afa6-9736f74d6766@yunsilicon.com>
Received: from [127.0.0.1] ([183.193.56.176]) by smtp.feishu.cn with ESMTPS; Tue, 01 Dec 2026 17:13:34 +0800
X-Lms-Return-Path: <lba+26b0e8fbf+35a5e6+vger.kernel.org+tianx@yunsilicon.com>
References: <a3487fb5-8c74-434c-9605-75ef1a430e99@yunsilicon.com>
Reply-To: Xin Tian <tianx@yunsilicon.com>
Subject: [PATCH v2 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, 
	"Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>
User-Agent: Mozilla Thunderbird
X-Original-From: Xin Tian <tianx@yunsilicon.com>
To: "Jason Xing" <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 17:13:29 +0800
Content-Transfer-Encoding: quoted-printable

(Resending as plain text; the previous copy was rejected by the
mailing list.)

On 11/29/2026 10:53 AM, Jason Xing wrote:
> On Thu, Nov 26, 2026 at 10:57=E2=80=AFPM Xin Tian<tianx@yunsilicon.com> w=
rote:
>> skeleton
> nit: make it a complete sentence instead of a simple word
  =C2=A0=C2=A0The split subject you saw was a send-side folding bug
  =C2=A0 in our SMTP script (not git send-email); already fixed on that sid=
e.
>> Add the Yunsilicon vendor Kbuild glue and the PCI layer of the XSC
>> ethernet driver. For now the PCI core only enables the device, maps
>> BAR0 and records DMA capabilities; the doorbell, command queue and
>> netdev layer are added by subsequent patches.
>>
>> Signed-off-by: Xin Tian<tianx@yunsilicon.com>
>> ---
>>   MAINTAINERS                                   |   7 +
>>   drivers/net/ethernet/Kconfig                  |   1 +
>>   drivers/net/ethernet/Makefile                 |   1 +
>>   drivers/net/ethernet/yunsilicon/Kconfig       |  26 +++
>>   drivers/net/ethernet/yunsilicon/Makefile      |   8 +
>>   .../ethernet/yunsilicon/xsc/common/xsc_core.h |  35 ++++
>>   .../ethernet/yunsilicon/xsc/common/xsc_reg.h  |  23 +++
>>   .../net/ethernet/yunsilicon/xsc/pci/Kconfig   |  16 ++
>>   .../net/ethernet/yunsilicon/xsc/pci/Makefile  |   9 +
>>   .../net/ethernet/yunsilicon/xsc/pci/main.c    | 170 ++++++++++++++++++
>>   10 files changed, 296 insertions(+)
>>   create mode 100644 drivers/net/ethernet/yunsilicon/Kconfig
>>   create mode 100644 drivers/net/ethernet/yunsilicon/Makefile
>>   create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_core=
.h
>>   create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.=
h
>>   create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig
>>   create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
>>   create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/main.c
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index c24144478..bc9e7d267 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -30069,6 +30069,13 @@ S:     Maintained
>>   F:     Documentation/input/devices/yealink.rst
>>   F:     drivers/input/misc/yealink.*
>>
>> +YUNSILICON XSC DRIVERS
>> +M:     Honggang Wei<weihg@yunsilicon.com>
>> +M:     Xin Tian<tianx@yunsilicon.com>
>> +L:netdev@vger.kernel.org
>> +S:     Maintained
>> +F:     drivers/net/ethernet/yunsilicon/xsc
>> +
>>   ZD1211RW WIRELESS DRIVER
>>   L:linux-wireless@vger.kernel.org
>>   S:     Orphan
>> diff --git a/drivers/net/ethernet/Kconfig b/drivers/net/ethernet/Kconfig
>> index 8581ccba1..88cdf87b0 100644
>> --- a/drivers/net/ethernet/Kconfig
>> +++ b/drivers/net/ethernet/Kconfig
>> @@ -189,6 +189,7 @@ source "drivers/net/ethernet/wangxun/Kconfig"
>>   source "drivers/net/ethernet/wiznet/Kconfig"
>>   source "drivers/net/ethernet/xilinx/Kconfig"
>>   source "drivers/net/ethernet/xircom/Kconfig"
>> +source "drivers/net/ethernet/yunsilicon/Kconfig"
>>   source "drivers/net/ethernet/zte/Kconfig" endif # ETHERNET diff --git =
a/drivers/net/ethernet/Makefile=20
>> b/drivers/net/ethernet/Makefile index 2b1153d35..5b571d761 100644 ---=20
>> a/drivers/net/ethernet/Makefile +++ b/drivers/net/ethernet/Makefile=20
>> @@ -101,6 +101,7 @@ obj-$(CONFIG_NET_VENDOR_VIA) +=3D via/=20
>> obj-$(CONFIG_NET_VENDOR_WANGXUN) +=3D wangxun/=20
>> obj-$(CONFIG_NET_VENDOR_WIZNET) +=3D wiznet/=20
>> obj-$(CONFIG_NET_VENDOR_XILINX) +=3D xilinx/=20
>> +obj-$(CONFIG_NET_VENDOR_YUNSILICON) +=3D yunsilicon/=20
>> obj-$(CONFIG_NET_VENDOR_XIRCOM) +=3D xircom/=20
>> obj-$(CONFIG_NET_VENDOR_SYNOPSYS) +=3D synopsys/=20
>> obj-$(CONFIG_NET_VENDOR_PENSANDO) +=3D pensando/ diff --git=20
>> a/drivers/net/ethernet/yunsilicon/Kconfig=20
>> b/drivers/net/ethernet/yunsilicon/Kconfig new file mode 100644 index=20
>> 000000000..ffdfdf4bf --- /dev/null +++=20
>> b/drivers/net/ethernet/yunsilicon/Kconfig @@ -0,0 +1,26 @@ +#=20
>> SPDX-License-Identifier: GPL-2.0 +# Copyright (C) 2021-2026, Shanghai=20
>> Yunsilicon Technology Co., Ltd. +# All rights reserved. +# +#=20
>> Yunsilicon driver configuration +# + +config NET_VENDOR_YUNSILICON +=20
>> bool "Yunsilicon devices"
>> +       default y
>> +       depends on PCI
>> +       depends on 64BIT || COMPILE_TEST
>> +       help
>> +         If you have a network (Ethernet) device belonging to this clas=
s,
>> +         say Y.
>> +
>> +         Note that the answer to this question doesn't directly affect =
the
>> +         kernel: saying N will just cause the configurator to skip all
>> +         the questions about Yunsilicon cards. If you say Y, you will b=
e asked
>> +         for your specific card in the following questions.
>> +
>> +if NET_VENDOR_YUNSILICON
>> +
>> +source "drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig"
>> +
>> +endif # NET_VENDOR_YUNSILICON
>> diff --git a/drivers/net/ethernet/yunsilicon/Makefile b/drivers/net/ethe=
rnet/yunsilicon/Makefile
>> new file mode 100644
>> index 000000000..b2924ccaf
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/Makefile
>> @@ -0,0 +1,8 @@
>> +# SPDX-License-Identifier: GPL-2.0
>> +# Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> +# All rights reserved.
>> +#
>> +# Makefile for the Yunsilicon device drivers.
>> +#
>> +
>> +obj-$(CONFIG_YUNSILICON_XSC_PCI) +=3D xsc/pci/
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/dri=
vers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
>> new file mode 100644
>> index 000000000..2d0eda8a2
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
>> @@ -0,0 +1,35 @@
>> +/* SPDX-License-Identifier: GPL-2.0 */
>> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> + * All rights reserved.
>> + */
>> +
>> +#ifndef __XSC_CORE_H
>> +#define __XSC_CORE_H
>> +
>> +#include <linux/pci.h>
>> +#include <linux/bitfield.h>
>> +
>> +#define XSC_PCI_VENDOR_ID              0x1f67
>> +
>> +#define XSC_MC_PF_DEV_ID               0x1011
>> +
>> +#define XSC_MF_HOST_PF_DEV_ID          0x1051
>> +#define XSC_MF_SOC_PF_DEV_ID           0x1053
>> +
>> +#define XSC_MS_PF_DEV_ID               0x1111
>> +
>> +#define XSC_MV_HOST_PF_DEV_ID          0x1151
>> +#define XSC_MV_SOC_PF_DEV_ID           0x1153
>> +
>> +#define XSC_PAGE_SHIFT_4K              12
>> +#define XSC_PAGE_SIZE_4K               (_AC(1, UL) << XSC_PAGE_SHIFT_4K=
)
>> +
>> +struct xsc_core_device {
>> +       struct pci_dev          *pdev;
>> +       struct device           *device;
>> +
>> +       void __iomem            *bar;
>> +       int                     bar_num;
>> +};
>> +
>> +#endif
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h
>> new file mode 100644
>> index 000000000..26773383f
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h
>> @@ -0,0 +1,23 @@
>> +/* SPDX-License-Identifier: GPL-2.0 */
>> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> + * All rights reserved.
>> + */
>> +
>> +#ifndef __XSC_REG_H
>> +#define __XSC_REG_H
>> +#define CMDQM_HOST_REQ_BUF_BASE_H_ADDR_MEM_ADDR 0x0
>> +#define CMDQM_HOST_REQ_BUF_BASE_L_ADDR_MEM_ADDR 0x4
>> +#define CMDQM_HOST_REQ_PID_MEM_ADDR 0x8
>> +#define CMDQM_HOST_RSP_BUF_BASE_H_ADDR_MEM_ADDR 0x10
>> +#define CMDQM_HOST_RSP_BUF_BASE_L_ADDR_MEM_ADDR 0x14
>> +#define CMDQM_HOST_RSP_PID_MEM_ADDR 0x18
>> +#define CMDQM_HOST_RSP_CID_MEM_ADDR 0x1c
>> +#define CMDQM_HOST_VF_ERR_STS_MEM_ADDR 0x20
>> +
>> +#define DB_CQ_FUNC_MEM_ADDR 0x8c4
>> +#define DB_EQ_FUNC_MEM_ADDR 0x8c8
>> +#define DB_CQ_CID_DIRECT_MEM_ADDR 0x8cc
>> +#define TX_DB_FUNC_MEM_ADDR 0x8d0
>> +#define RX_DB_FUNC_MEM_ADDR 0x8d4
>> +
>> +#endif
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig b/drivers/n=
et/ethernet/yunsilicon/xsc/pci/Kconfig
>> new file mode 100644
>> index 000000000..a27a37b3a
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig
>> @@ -0,0 +1,16 @@
>> +# SPDX-License-Identifier: GPL-2.0
>> +# Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> +# All rights reserved.
>> +# Yunsilicon PCI configuration
>> +#
>> +
>> +config YUNSILICON_XSC_PCI
>> +       tristate "Yunsilicon XSC PCI driver"
>> +       depends on PCI
>> +       depends on NET
>> +       help
>> +         This driver provides the PCI core for Yunsilicon XSC
>> +         ethernet devices.
>> +
>> +         To compile this driver as a module, choose M here. The module
>> +         will be called xsc_pci.
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile b/drivers/=
net/ethernet/yunsilicon/xsc/pci/Makefile
>> new file mode 100644
>> index 000000000..c163aa950
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
>> @@ -0,0 +1,9 @@
>> +# SPDX-License-Identifier: GPL-2.0
>> +# Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> +# All rights reserved.
>> +
>> +ccflags-y +=3D -I$(srctree)/drivers/net/ethernet/yunsilicon/xsc
>> +
>> +obj-$(CONFIG_YUNSILICON_XSC_PCI) +=3D xsc_pci.o
>> +
>> +xsc_pci-y :=3D main.o
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/ne=
t/ethernet/yunsilicon/xsc/pci/main.c
>> new file mode 100644
>> index 000000000..c926507a7
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
>> @@ -0,0 +1,170 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> + * All rights reserved.
>> + */
>> +
>> +#include <linux/slab.h>
>> +
>> +#include "common/xsc_core.h"
>> +
>> +static const struct pci_device_id xsc_pci_id_table[] =3D {
>> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MC_PF_DEV_ID) },
>> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MF_HOST_PF_DEV_ID) },
>> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MF_SOC_PF_DEV_ID) },
>> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MS_PF_DEV_ID) },
>> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MV_HOST_PF_DEV_ID) },
>> +       { PCI_DEVICE(XSC_PCI_VENDOR_ID, XSC_MV_SOC_PF_DEV_ID) },
>> +       { 0 }
>> +};
>> +
>> +static int xsc_set_dma_caps(struct pci_dev *pdev)
>> +{
>> +       int err;
>> +
>> +       err =3D dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
>> +       if (!err)
>> +               dma_set_max_seg_size(&pdev->dev, SZ_2G);
>> +
>> +       return err;
>> +}
>> +
>> +static int xsc_pci_init(struct xsc_core_device *xdev,
>> +                       const struct pci_device_id *id)
> Dead @id parameter.
>
> To check for unneeded parameters like this, you can use
> -Wunused-parameter under W=3D2 to flag them.

Will drop the unused @id parameter.

Thanks for the suggestion. I've scanned the other patches with
-Wunused-parameter and W=3D2 enabled. No new unused parameters showed up,=
=20
and I'll keep this check in mind before future submissions.

>> +{
>> +       struct pci_dev *pdev =3D xdev->pdev;
>> +       void __iomem *bar_base;
>> +       int bar_num =3D 0;
>> +       int err;
>> +
>> +       err =3D pci_enable_device(pdev);
>> +       if (err) {
>> +               pci_err(pdev, "failed to enable PCI device: err=3D%d\n",=
 err);
>> +               goto err_out;
>> +       }
>> +
>> +       err =3D pci_request_region(pdev, bar_num, KBUILD_MODNAME);
>> +       if (err) {
>> +               pci_err(pdev, "failed to request %s pci_region=3D%d: err=
=3D%d\n",
>> +                       KBUILD_MODNAME, bar_num, err);
>> +               goto err_disable;
>> +       }
>> +
>> +       pci_set_master(pdev);
>> +
>> +       err =3D xsc_set_dma_caps(pdev);
>> +       if (err) {
>> +               pci_err(pdev, "failed to set DMA capabilities mask: err=
=3D%d\n",
>> +                       err);
>> +               goto err_clr_master;
>> +       }
>> +
>> +       bar_base =3D pci_ioremap_bar(pdev, bar_num);
>> +       if (!bar_base) {
>> +               pci_err(pdev, "failed to ioremap %s bar%d\n", KBUILD_MOD=
NAME,
>> +                       bar_num);
>> +               err =3D -ENOMEM;
>> +               goto err_clr_master;
>> +       }
>> +
>> +       err =3D pci_save_state(pdev);
>> +       if (err) {
>> +               pci_err(pdev, "pci_save_state failed: err=3D%d\n", err);
>> +               goto err_io_unmap;
>> +       }
>> +
>> +       xdev->bar_num =3D bar_num;
>> +       xdev->bar =3D bar_base;
>> +
>> +       return 0;
>> +
>> +err_io_unmap:
>> +       pci_iounmap(pdev, bar_base);
>> +err_clr_master:
>> +       pci_clear_master(pdev);
> IIUC, pci_clear_master is redundant since pci_disable_device gets
> called soon. A similar patch can be seen in the commit 2f48b1d854e8
> ("pds_core: remove redundant pci_clear_master()").
>
>> +       pci_release_region(pdev, bar_num);
>> +err_disable:
>> +       pci_disable_device(pdev);
>> +err_out:
>> +       return err;
>> +}
>> +
>> +static void xsc_pci_fini(struct xsc_core_device *xdev)
>> +{
>> +       struct pci_dev *pdev =3D xdev->pdev;
>> +
>> +       pci_iounmap(pdev, xdev->bar);
>> +       pci_clear_master(pdev);
> Same here
Will remove both pci_clear_master() calls.
>
>> +       pci_release_region(pdev, xdev->bar_num);
>> +       pci_disable_device(pdev);
>> +}
>> +
>> +static int xsc_pci_probe(struct pci_dev *pci_dev,
>> +                        const struct pci_device_id *id)
>> +{
>> +       struct xsc_core_device *xdev;
>> +       int err;
>> +
>> +       xdev =3D kzalloc_obj(*xdev, GFP_KERNEL);
>> +       if (!xdev)
>> +               return -ENOMEM;
>> +
>> +       xdev->pdev =3D pci_dev;
>> +       xdev->device =3D &pci_dev->dev;
>> +
>> +       pci_set_drvdata(pci_dev, xdev);
>> +       err =3D xsc_pci_init(xdev, id);
>> +       if (err) {
>> +               pci_err(pci_dev, "xsc_pci_init failed %d\n", err);
> Error logs in xsc_pci_init are enough for users/admins to pinpoint
> the issue. How about removing it?
  =C2=A0Will remove the duplicate pci_err() in probe.

    Thanks for the detailed review,

    Xin
>
> Thanks,
> Jason
>
>> +               goto err_unset_pci_drvdata;
>> +       }
>> +
>> +       return 0;
>> +
>> +err_unset_pci_drvdata:
>> +       pci_set_drvdata(pci_dev, NULL);
>> +       kfree(xdev);
>> +
>> +       return err;
>> +}
>> +
>> +static void xsc_pci_remove(struct pci_dev *pci_dev)
>> +{
>> +       struct xsc_core_device *xdev =3D pci_get_drvdata(pci_dev);
>> +
>> +       xsc_pci_fini(xdev);
>> +       pci_set_drvdata(pci_dev, NULL);
>> +       kfree(xdev);
>> +}
>> +
>> +static struct pci_driver xsc_pci_driver =3D {
>> +       .name           =3D "xsc-pci",
>> +       .id_table       =3D xsc_pci_id_table,
>> +       .probe          =3D xsc_pci_probe,
>> +       .remove         =3D xsc_pci_remove,
>> +};
>> +
>> +static int __init xsc_init(void)
>> +{
>> +       int err;
>> +
>> +       err =3D pci_register_driver(&xsc_pci_driver);
>> +       if (err) {
>> +               pr_err("failed to register pci driver\n");
>> +               return err;
>> +       }
>> +
>> +       return 0;
>> +}
>> +
>> +static void __exit xsc_fini(void)
>> +{
>> +       pci_unregister_driver(&xsc_pci_driver);
>> +}
>> +
>> +module_init(xsc_init);
>> +module_exit(xsc_fini);
>> +
>> +MODULE_DEVICE_TABLE(pci, xsc_pci_id_table);
>> +
>> +MODULE_LICENSE("GPL");
>> +MODULE_DESCRIPTION("Yunsilicon XSC PCI driver");
>> --
>> 2.43.0
