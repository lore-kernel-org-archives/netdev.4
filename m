Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304861;
	b=RicCS5wPe9LV0KZsDkG5iC6KNUyOa1rxd+jhfAMyhGG1bINDinrJHDUPA9rSF1gajTsD
	 ICtyJcUMff9VcH8lY+t6YnhqHL6g28makQ+KLCccnrd0FJ7mGpK58jODLbtE0i3dPA2I3
	 0Hl/JFB44C6QS2khyQjLEOhXoSBOlvrLovpdvtinjW+wC80kQJ7s3a6GVfoglbnc5E3sP
	 ILwlKmBYYX5d+K+HOHDIQ1GUaoHnu0cmhRg//8fQ3mIgBYBD0mQdxV1+WCml/B2IHxRJL
	 ZqB0JF+hothyEpcZH7guDi8yUkdG1Jrf1z4gfDGuiNmrTHOiG3cmPlMaA2C6guRJSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=;
	b=rbwnYOAXETiwCJzBPuQYhn8mAp+TW/o6CB56ib9fNeL6c9k2Zu1Zx0SYvBLtEsti1Djq
	 Iu+lvl3wy7edRDzwC5JfRwt7DYs3OSQO0yHvQyMOp128aGcDd/XgnKh8Wqo3nv1KUZ6oz
	 HAMSyGP50Vmh3CZM9KzKptfuhMEo99ZJkO+UhIf1jQatdERHaoWHiPje9QXQfIb+yVDXw
	 O9QKsBIT2WqOkgrZfkwRIGK+o1NtyDeWEMtMoC5Yzk5W+9xhi4r8cvCGspBRFRi8tyC8R
	 7CSE1weMofKvp2meesmLM0csPHFoOJ7aNatHuy9rs/Kq2OI91ERv0kK93Fl4E+YbCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W7sxv4VQ;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ED5606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33ED5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W7sxv4VQ
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so42818285a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797304860; x=1797909660; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=;
        b=W7sxv4VQ9VQ5xsQlMcPItyuYu/I00elyrq5KIlSqVJ6ruyD7A0f9J6pvf/TRs2JN/Z
         pJ6D9/ISGaQNM2sS69wyJkRcjNEMk5iaYFkMCj5u0MDd+d/OUdHD2IjBR+jHE3FVBkUz
         Tiaz+VaeNn3u141LhDOzors1EjXfkawlrQSftIQRdGOLSRmDy7AT7JfGaLp91LI8o1PI
         mQtpRfTAYXfOYlJZJc/OfzwurNK/Nd9qbLGacx+MBkbzgPv3nJfJIR7gvl9ikvY/TGyl
         Xk19vROoUPVU+/M1cWxQEElDB0Nn05aiMZI45bZmbu/BIjD8gFvUja0R+smqBYBJuPfm
         /Zmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304860; x=1797909660;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=;
        b=SZM90fSn3PNGXiJ6uNFkvWF5rnrAH7XW/+Ey/L54gAfstyCN3onSfMrijlQYDjc/xx
         GnLk+CSCiHN4fCvLPJmq38c9GJHEWp7i/cwZeWe9CsAb35F824X9AKAUp+wX0HV8A15U
         /s6yWs/m4zndOxxH9Yp7H5CWGLEOhHpj9qy3sDJWC7Xb9ENVr8cvJ1M7ectUfUS/cYO0
         s41YCF7VQljutAExby1IFu2saU+AQ4XL7OmDEW+mpSvPX8nuVIBT5Z6Rb83ki/mgeboi
         ohx+xdnVqUYrPDxWov+X5NtGLhdP7pG+Tat/nPnECDp85NTT4nrqfTmJFGdOX/AxieNS
         7LgA==
X-Forwarded-Encrypted: i=1; AL+hErFTGbxNeuyWFQItwrs2LwgOHflQFuMFgKlSKTNlJ17znluifdWluHkdfSlnsSXUSsp+gP6L1fQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/WlkA4oEuJDMzU8OekSkHDqGu6qx+zuKh3iFyVGJek35oZNUk
	pgwB37hQ3ezOMLNW2gAYOyzAg/SD4NjoocnW7I5fslC8ukyOrLFFIFVHKyPa3LuDEchNmNM5guG
	Ys1QS2YFohQ==
X-Received: from qkf15.prod.google.com ([2002:a05:620a:a20f:b0:94a:efd:c4d7])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2984:b0:94c:b1d0:3be9
 with SMTP id af79cd13be357-94cb1d03e36mr67151785a.32.1797304859926; Mon, 14
 Dec 2026 19:20:59 -0800 (PST)
Date: Mon, 14 Dec 2026 22:20:59 -0500
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
Message-ID: <willemb.16d57a3650fc6@google.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="utf-8"

Christian Marangi wrote:
> This small series adds calibration support for Airoha AN7581 and
> AN7583 integrated PHYs.
> 
> The calibration logic is quite big so I decided to split
> the driver from the mediatek one to keep things organized.
> 
> Minor change were needed and just additional symbol to use what
> is common between mediatek and airoha PHYs.
> 
> I followed the naming pattern of mtk by calling the new source
> airoha-ge-soc and related config.
> 
> The calibration use lots of static table and software calibration
> at runtime instead of using efuse to calibrate.
> 
> There is one pecularity where some register and calibration needs
> to be done on port0 first and then with the related port.
> 
> This is O.K. as port0 presence is mandatory for the functionality
> of the integrated switch and it's assumed to be always present
> on the MDIO bus.
> 
> MAINTAINERS is updated to reflect the changed code.
> 
> (this was tested from a long time and also verified by Airoha for
> correct order of calibration)
> 
> Changes v7:
> - Readd missing patch for __mtk_tr_write
> - Better handle EEE
> - Better handle master-slave config
> - Better handle locking on trasformer selection
> 
> Changes v6:
> - Fix deadlock with phy_package
> - Lock the bus when using the MMD package OPs
> - Better clear and handle cross PHY register
> - Fix non negative offset in calib table
> - Add imply for Airoha SoC DSA driver
> - Fix wrong documentation description for function
> 
> Changes v5:
> - Add review tag
> - Add additional helper for phy package
> - Use __phy_package helper instead of phydev_p0
> - Better use lock and unlock for phy package
> - Configure base address for the phy package
> 
> Changes v4:
> - Fix typo in Kconfig
> - Prevent out-of-bounds for zcal_ctrl
> - Protect concurrent rext_sw_calib_done
> - Validate port 0 presence for calibration
> - Correctly set shared local variable
> - Use phy_package_init_once for shared tables
> - Better handle early exit restore
> - Better handle phy_select_page
> 
> Changes v3:
> - Address comments from sashiko bot
> - Apply review and suggested changes from Airoha
> - Rebase on top of net-next
> 
> Changes v2:
> - Split header register patch from cal_cycle part
> - Fix missing EXPORT_SYMBOL_GPL
> 
> Christian Marangi (7):
>   net: phy: mediatek: export __mtk_tr_write
>   net: phy: mediatek: move MTK GE SoC registers define to dedicated
>     header
>   net: phy: add additional helper for PHY package
>   net: phy: mediatek: split Airoha code to dedicated source
>   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
>   net: phy: mediatek: add calibration logic for AN7581
>   net: phy: mediatek: add calibration logic for AN7583
> 
>  MAINTAINERS                              |    9 +
>  drivers/net/dsa/Kconfig                  |    1 +
>  drivers/net/phy/mediatek/Kconfig         |   23 +-
>  drivers/net/phy/mediatek/Makefile        |    1 +
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
>  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
>  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
>  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
>  drivers/net/phy/mediatek/mtk.h           |   16 +
>  drivers/net/phy/phy_package.c            |   59 +
>  drivers/net/phy/phylib.h                 |   78 +
>  11 files changed, 2686 insertions(+), 531 deletions(-)
>  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
>  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> 
> -- 
> 2.55.0
> 

Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
drivers/net/phy/phy_package.c (missing return value descriptions), which
failed the kdoc and contest gate checks, and repost as v8.

Also, you have 22 outstanding patches on net-next, above the limit of 15.

pw-bot: cr
