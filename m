Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795931267;
	b=jElXdje2ltxF3YOPGowBnT1niYG+uZV4A7WDhNlZC6vFgrRb1MkJtGlAjNyS7Ex1COzI
	 GtuROsIjD+dnyvro3hmVbgD7gaxcG1tfANSq/vtazF6125NjwbJueKDXGnr6bm1eU6zzd
	 8xcG/i0d1TSnQZKrX4YwaMk2INCuxMbhQ0eL4pOFfRGQXVCT4wtzVHGsv4+7QWezvqJ/p
	 FGXsIjzuaYkUcthJJMTKj7Xjhqy4KqUaPXhLHEntVeA7nwdbb9UUpKgbX8s/+zXDkubr6
	 0JnsjRfvyfMs/GMr9sHI5RfEJ53WVgXHftmNIy1lc/O2FEaRn7iMxJ0HxnPWIG5mfbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
	b=DT5KmtrzXDCnCImShW6RJ9HXzuF17VVAQLbxw1eQrovExyW6H3pRZ8V4OBBaPkJ/9DoH
	 AKMJxPUl0He1aPQuLHkQ1Nu/SlFT/GNeGg88XAnBabNLDgq2HVJdZyhpCtg0fm+fYqzcm
	 JklSEGd6iWc5dv7icIuoS/JPBpQ/vUBUaAVN/C89UHBOghAqWVyAvHxR2rkLIapp8L1fu
	 FeDvFIdLU1U+9ELXlQ5bx0gM8REruF+GFrG/salfe+dyvKPDjVDjm6EP4YRY6BSG5+Tvz
	 G6RHlXLNrEbEfgh8FwQlNL9ifR9cHgHXaq0qFHnJxnleXdaYj6BUTXIkqKyh0k2ivcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q50JlRyQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE32F606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 05:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE32F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q50JlRyQ
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso89240431fa.3
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 21:47:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795931265; cv=none;
        d=google.com; s=arc-20260327;
        b=mMTVLpYjvgq1d2axOZ+95k/WYmY4R6AE5iQxVhIqH/7MsuogjdumTOCk8ijERFeJUH
         kkLJgOl5oY3Fm+ruBPHy74UvMmYYMNi4zUNCQxoEl2Z7Iqh9c8MBWGdE0AfbLiAEXdxy
         BvwhGEbawJjf6lhem7Fk+OfrJ4AEh5VU8JYRsrj4RV4jhdTh4pcF7htgWD9oXHaqqu+0
         1RWW9N76ZGPbx6qwZ2EGAiMAv/6ptIZPzjxyDcfiFsaCgdXa65JLmYpn6I94zxhlAOjW
         C/Q6/QMzw1j9ovcM87bNOSrbr3uZ1dMxKniIF19AyPilmxW1cB06bJsQ3izUnNSiMYdF
         Ar4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        fh=zkfWfVdW70NAAt9KhGERKyfWf9dRK+GKDlLk+7JCfx8=;
        b=LWpZg7o7UL8LGjkMapbZIuJwulL+ebYoUHpJbqd9EC0RCXNSDAalE5/toWtdHjDhap
         K69HOH0eLJ90/zt683hZ+sygGkYRE333QRrI1PxxPkYWBTJLIZp+ROpbXe2SU7St2FtT
         PBjznCbtsUzyFmK53KbEapZL7+DZj6gWDpsWQ7VwNBzJTvS0yDM+UR7dBER4sdtPg9Zo
         ngawiIIskz70Javsfot3z5FDO3xMbfbKuH1UtsJpXOpPzHN3DVlPugcf+62twXIWIUDg
         196eXGpr6tG79/TUDJrsH9+s8KsowsuOdaBzMCBOV8oX0oeuJVCc6VsxhP62D5HMA+bQ
         RkuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795931265; x=1796536065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        b=Q50JlRyQNlPjkoBfY3g+tcaPqOsYEoIu11ZcoJnVruJQ8PLyypI89bD2/0VmIGjSZ+
         d+vPuuyF+FCz1gLfZuvo6RnCFa/dtBRVhV3M9+00xlDS9Rx3KrJk6L9DZj3mJeEkqYNI
         41CNcGjA9QDJccJnd+LXOe2qlRk17obZ4+IeHBZpIS/EmVNa7RrMcULAQ0SUvYQMt1a1
         MdnjEmqKgWS0kRX8mWHJzEQaFarziMZT1TZmkj0iuuFli3Q1g3kKF4GCcQfQqSgXH6Pp
         6rTTqR6MF8m2XE2AIypVCrbDf5JMdOWSiEw8Pf2lxMHFtfHiDG8ycyYx6V2wLhYf4S3h
         6/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931265; x=1796536065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        b=BV6FRYerot/Fqjz1S/V9fVHzBNgZSSVKtbhnVaHxHvqeyZGxM0Qaveak0dhP3CPOnM
         KpkqfRgIZipAEqnqIrDIkDj8tdxVja8KE/VR+SZtTZd5ToYSx231/Oc6ceMtd7/+R5C3
         V10HlbHAtTZzdud2eyK9ynugDqib4rJO5qvlavl3xpqYBbxFrHYn9iRz4SmIgdK4RqJn
         Pf+GpDmfnnhiHFPFzfDW5lVmXwlKg+pdHyiXG6K7WauCiZvZM1YhHQtuhmpLUWQVsFIZ
         WSq4gdJEqExHEg4y603588v80iJjix2DG5JTcAvbvksUmkMYqikmdIgVNMywFzut7U9J
         dD7A==
X-Forwarded-Encrypted: i=1; AL+hErGMH3daoPhE15UoJZnrEGnN4auI9JvLQcFLcNoup1T+OGKc0JsEr8qFj1/j1XEAcU7MH6yufhg=@vger.kernel.org
X-Gm-Message-State: APuU4Z968YVRduxUFDpsWgg8A+B9hmjg0oWlvqmtHB9vm1nMpYgkdvNN
	oJEdPBcmG7dNi8SVch03QYCB/czdXh78p9wAT8iAUyzDubB58hRZ44wUy9Sxo8ECIL2GVbG5vjz
	m3B9vq0vAR/ybGjhdUMGU41LjsGiILFg=
X-Gm-Gg: AZFdTZe6o7hJGlRi80WDGairfr6yXVhVYE/VWjVC56mM141Gmn6jjipegCMS76qNgC9
	XGTbL2Q8h2jHZeh6+j7GX7kicH2tu16jbQasMmW1AgSzNEmDL0EbrFqHW39JEApNpXcLe2dYdHO
	zWFi5N00AOiaVCA7vAqLDUVCzTUPFrZA6JnU+DrRR38x/816Mt1VinMFvtLR9qrgixEUQL5aLdR
	AFM3ifDk6vGSF/2vuH0NMBnIThIgFxl+t5wrBa63Uz/OY+5RC2lm9tdtNNgRwDt/vb6Nx8b/Lst
	5IWo8ICEeVJfoKxJ4bs/w+tonkWh7jlvyUQBGujbmAA8wMSmvvgB5doJtvX2wR/FupJ6eNQ+gaI
	+JSPfHf2rR+80MM33FVjjkFgxS1BB59CdxVpB7d/SXg1FZA7JZkSALmUwptC7N76cuvnmphW2S1
	EVC4kC7L15JCaq+wP9B0gZs4kwo22YAZ+PcZItulo0lLdBYshhzwI=
X-Received: by 2002:a05:6512:a819:20b0:5bf:d551:8c71 with SMTP id
 2adb3069b0e04-5c1bc7d15a5mr5227757e87.18.1795931264662; Sat, 28 Nov 2026
 21:47:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145715.70868-3-tianx@yunsilicon.com>
In-Reply-To: <20261126145715.70868-3-tianx@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 13:47:06 +0800
X-Gm-Features: Aa3M54pIokJMPWqJQfmbzfsXlBS-_V-Y_QEHwD9LEyjTxC6osLomoLScWJ79mec
Message-ID: <CAL+tcoC+ggpjnOfSDrDVGhWwvMU4uGum8S2cM1YTgSC=uNYzig@mail.gmail.com>
Subject: Re: [PATCH v2 02/11] net/xsc: add doorbell and cmdq MMIO accessors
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
> Provide doorbell writers and cmdq register accessors operating at
> fixed offsets in the compressed-BAR register window.
>
> Signed-off-by: Xin Tian <tianx@yunsilicon.com>
> ---
>  .../ethernet/yunsilicon/xsc/common/xsc_core.h |  15 ++
>  .../net/ethernet/yunsilicon/xsc/pci/Makefile  |   2 +-
>  .../ethernet/yunsilicon/xsc/pci/doorbell.c    | 148 ++++++++++++++++++
>  3 files changed, 164 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> index 2d0eda8a2..9580d89a1 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> @@ -32,4 +32,19 @@ struct xsc_core_device {
>         int                     bar_num;
>  };
>
> +void xsc_update_tx_db(struct xsc_core_device *xdev, u32 sqn, u32 next_pi=
d);
> +void xsc_update_rx_db(struct xsc_core_device *xdev, u32 rqn, u32 next_pi=
d);
> +void xsc_arm_cq(struct xsc_core_device *xdev, u32 cqn, u32 next_cid, u8 =
solicited);
> +void xsc_update_cq_ci(struct xsc_core_device *xdev, u32 cqn, u32 next_ci=
d);
> +void xsc_update_eq_ci(struct xsc_core_device *xdev, u32 eqn, u32 next_ci=
d, u8 arm);
> +void xsc_update_cmdq_req_pid(struct xsc_core_device *xdev, u32 req_pid);
> +void xsc_update_cmdq_rsp_cid(struct xsc_core_device *xdev, u32 rsp_cid);
> +u32 xsc_get_cmdq_req_pid(struct xsc_core_device *xdev);
> +u32 xsc_get_cmdq_rsp_pid(struct xsc_core_device *xdev);
> +u32 xsc_get_cmdq_rsp_cid(struct xsc_core_device *xdev);
> +void xsc_set_cmdq_req_buf_addr(struct xsc_core_device *xdev, u32 haddr, =
u32 laddr);
> +void xsc_set_cmdq_rsp_buf_addr(struct xsc_core_device *xdev, u32 haddr, =
u32 laddr);
> +u32 xsc_read_cmdq_err_status(struct xsc_core_device *xdev);
> +void xsc_clear_cmdq_err_status(struct xsc_core_device *xdev, u32 status)=
;
> +
>  #endif
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile b/drivers/n=
et/ethernet/yunsilicon/xsc/pci/Makefile
> index c163aa950..4a08b92cd 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> @@ -6,4 +6,4 @@ ccflags-y +=3D -I$(srctree)/drivers/net/ethernet/yunsilic=
on/xsc
>
>  obj-$(CONFIG_YUNSILICON_XSC_PCI) +=3D xsc_pci.o
>
> -xsc_pci-y :=3D main.o
> +xsc_pci-y :=3D main.o doorbell.o
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c b/drivers=
/net/ethernet/yunsilicon/xsc/pci/doorbell.c
> new file mode 100644
> index 000000000..5bd64be67
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
> @@ -0,0 +1,148 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Copyright (C) 2024 - 2026, Shanghai Yunsilicon Technology Co., Ltd.
> + * All rights reserved.
> + */
> +
> +#include <linux/kernel.h>
> +#include <linux/pci.h>
> +
> +#include "common/xsc_core.h"
> +#include "common/xsc_reg.h"
> +
> +/* doorbell words */
> +#define XSC_TX_DB_DATA0_NEXT_PID_MASK  GENMASK(15, 0)
> +#define XSC_TX_DB_DATA0_QP_ID_MASK     GENMASK(30, 16)
> +#define XSC_RX_DB_DATA0_NEXT_PID_MASK  GENMASK(12, 0)
> +#define XSC_RX_DB_DATA0_QP_ID_MASK     GENMASK(27, 13)
> +#define XSC_CQ_DB_DATA0_NEXT_CID_MASK  GENMASK(15, 0)
> +#define XSC_CQ_DB_DATA0_CQ_ID_MASK     GENMASK(30, 16)
> +#define XSC_CQ_DB_DATA0_ARM            BIT(31)
> +#define XSC_EQ_DB_DATA0_NEXT_CID_MASK  GENMASK(10, 0)
> +#define XSC_EQ_DB_DATA0_EQ_ID_MASK     GENMASK(21, 11)
> +#define XSC_EQ_DB_DATA0_ARM            BIT(22)
> +
> +static u32 xsc_read32(void __iomem *bar, u32 off)
> +{
> +       return readl(bar + off);
> +}
> +
> +static void xsc_write32(void __iomem *bar, u32 off, u32 val)
> +{
> +       writel(val, bar + off);
> +}
> +
> +void xsc_update_tx_db(struct xsc_core_device *xdev, u32 sqn, u32 next_pi=
d)
> +{
> +       u32 db =3D FIELD_PREP(XSC_TX_DB_DATA0_NEXT_PID_MASK, next_pid) |
> +                FIELD_PREP(XSC_TX_DB_DATA0_QP_ID_MASK, sqn);
> +
> +       /* Make sure that descriptors are written before
> +        * updating doorbell record and ringing the doorbell
> +        */
> +       wmb();
> +
> +       writel(db, xdev->bar + TX_DB_FUNC_MEM_ADDR);

writel() already guarantees that prior memory writes are complete
before the MMIO store. Please see Documentation/memory-barriers.txt,
"readX(), writeX()" rule 3:

        3. A writeX() by a CPU thread to the peripheral will first wait for=
 the
           completion of all prior writes to memory either issued by, or
           propagated to, the same thread. This ensures that writes by the =
CPU
           to an outbound DMA buffer allocated by dma_alloc_coherent() will=
 be
           visible to a DMA engine when the CPU writes to its MMIO control
           register to trigger the transfer.

So I don't see the reason for keeping wmb() when using writel()?
idpf_rx_buf_hw_update() is a good example.

Thanks,
Jason
