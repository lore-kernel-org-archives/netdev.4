Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324070;
	b=Wpnvxcv78exxPgSP3lFUP3y+kHZQwSrtGie8tWmjyQdgeeTCZHiRtDo9qMjDpSCHoPQo
	 +Hy8Yw6IyNtGXFbjUveZ3Jpc5SPgCAicA9K54rRjqG8GLS8VGvLsDTs12pNKrD7/Kcf7G
	 FlFSzGc9ZSq6ooPawg0Y/TL7PCbH3l+ChBP+rE5ucgcUFpW5XcDos2FSn+D1Sh0alvvOf
	 Dc472z6LLjdrN+TR+58l1xNE4NloIweUoF9V4jAaT1TnSQt2ibriSgw50FiLZ+hi2oJBA
	 odygf/nSjH17VpXrth6J+teRz4Hgh43QZNUkNLBrBAU8dg9xtclzVHVobTj4dpRoAPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
	b=gX/Ig/tIgEGVK+jJqfIoyclayFREKWY1qxczTL9Og3T+WGzCIhBks3Q03blN5TmXT7H0
	 96qz41cgxE6SLiySTo9dNx+/pB0KmIo0TiP/rEEOM2fpvAweqUuQ9Mdt47DXHivsy/fAu
	 Wrc2OoYIRkBn6S7h3rikGaokCKbeFS2CjDlK/8uSouE2MnL7JihZWNrA9s/433vhnQ7p5
	 Z5Bov4U9lgyx3ObPKyi0faNSvLv6ulR5W7Z/byWMbazr+nHVpRF3Pp/9oERSHZ2ZS/jJJ
	 aaxMgdDfnhXLHiVjQ3KBoXwjI9NRZGZM6FojcFp7q8E2B/lWM+23iLvesGxqsa+Z3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk7yFxmZ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534ED606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 534ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk7yFxmZ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso368192f8f.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324069; x=1797928869; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
        b=Sk7yFxmZMZRa0+h3f4A9SamRGAqQr7XZC0LpRIybmzE8VJEw6cvzyCzZouqz6R0QPh
         5id4vCloi/oGQHNKXTks/QItgyblnFFrFESW/6MpQQkl/H+HYMjheFujc9f5iSpAHToC
         tH/TeHO/Zxiw5sBSMQDjtzAKq5afitO0izUdZbe02nB+HeVZhWypUscvd1BhcI3sa1Ss
         3GrRn8r5Y/PEqErNQC39PTM6RR0/Nmoz/nxhTVunTBAK0nCfenekd+Y8aAP7Ykg+LSml
         H3LKOT7U95jTmUxsHQIhauekENvxFUWUoEIB//8U4XhJh+mzZ9crDsIt7UrS51r7WxJe
         iESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324069; x=1797928869;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
        b=NNRAyxpRwiYoxWSZ4PRZy4mz+NVkEl+j9mze50Cb9wRE7t8iKnjKp90C7zY4twjgo9
         prpZCN9/kt1WI3Z+DNnsEUgz5ZlqEq5ngGVuuAwYDQENVVmDduGbfkt1Kccl/vu0TUcN
         QrLGONCE1Ehq1nt/W+HiHWw69RqlhsiAK2ZR5X2Bh2n2WQ1GiwUNiCmRiHMLOPhHCbsX
         a1d+AhX6o2XJq5T3NbhxL/JBKnhqkzoFhe+r8uAzC6dYW88i/8Z9H1xdsykaubiS7WFj
         BVbatLQsMEsZnpD38E4wHMu5AFR1n8EigZhn5lIL769NKK0xL1/35DlyCOhfXdddpklh
         R10A==
X-Forwarded-Encrypted: i=1; AL+hErHrCkM1URyL3qOYWou0yLeKJsKVxCv3Cs/7Z5AsElLSQnBG74b3BTuNAUAD9fBaM+7QwrbX7HU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS+kSAdjCiSY8rwvJXUngy3dl/DhAOEIN4Gq6rP9zG+HQy9e/5
	TKOK5FLcM+IqQYd1o00k86qduExBfHfMffmG9Ef0Z0Lz0A+zwaZKm3UR
X-Gm-Gg: AZFdTZeboD91cYYfu3K79drdN5GA9waqx4bQnLrq4lIGJqCm3fhDS25zRCBnA8uNCxV
	Y5mSduNtsr+IN9jTVFSh8cF5/4xCwRHP2tk/xVEaKar9dmuVsOFGgsv+aGw39EqI62e5n20OiNX
	TBlJ0wOwGhfHTWIXXJSydEcu4AXcsilIp5k4SwhdYyjR7CVoyFM/kmdoTiQPABA2WvPJD8rEIqR
	Yk18Pips32A024K/skq8sU6OmedUweVXOx+yULo3EdKnunO6QhBprFJKcMiNvbenKc1EuFGosUh
	xu87qkZ5QnzpbBifA3RnAic8gBLONrMZNjJp+c7CbMXQFrRRBMk2P/rRj+oCC5Bl6SbvPytfm8z
	Ww6Q2Ls8b2Z7NDLF+O0CMBYAvlLba/Kj2aIH/ypOPCsDu63RzIK/VhFfJE8Y44WG3XWLWYlEfmq
	8nfsNja6pVSHTQ74LTvZLTUXZWmVQs3P9X8fb0IWB5yTRXymodciaTYme91ZmkitgjQBiypOlYM
	azGvuxLCNNFMHK4VnQWCsZGWDfHYeJ1+R7ydONFK2XCBEg1bUh6IELhylq9yKaAe2vng0p6fM7H
	2YaELmRvdfCERybpjfiNp4ChiaLEaw5x/O5PCoJs06EEbnscGgyFRnDyTv4yOeaFO+eEMJYmg1i
	Sqi0NH0ARoh0/Eq4KaiuTZnWOekkgTBRdNm6wdg==
X-Received: by 2002:a05:6000:4285:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e5599705f4mr13804080f8f.27.1797324067838;
        Tue, 15 Dec 2026 00:41:07 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fde7sm2156824f8f.7.2026.12.15.00.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:07 -0800 (PST)
Message-ID: <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com>
X-Google-Original-Message-ID: <ayD9ILxU8_16T5GM@Ansuel-XPS.>
Date: Tue, 15 Dec 2026 09:41:04 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for
 AN7581/3
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
 <willemb.16d57a3650fc6@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <willemb.16d57a3650fc6@google.com>

On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> Christian Marangi wrote:
> > This small series adds calibration support for Airoha AN7581 and
> > AN7583 integrated PHYs.
> > 
> > The calibration logic is quite big so I decided to split
> > the driver from the mediatek one to keep things organized.
> > 
> > Minor change were needed and just additional symbol to use what
> > is common between mediatek and airoha PHYs.
> > 
> > I followed the naming pattern of mtk by calling the new source
> > airoha-ge-soc and related config.
> > 
> > The calibration use lots of static table and software calibration
> > at runtime instead of using efuse to calibrate.
> > 
> > There is one pecularity where some register and calibration needs
> > to be done on port0 first and then with the related port.
> > 
> > This is O.K. as port0 presence is mandatory for the functionality
> > of the integrated switch and it's assumed to be always present
> > on the MDIO bus.
> > 
> > MAINTAINERS is updated to reflect the changed code.
> > 
> > (this was tested from a long time and also verified by Airoha for
> > correct order of calibration)
> > 
> > Changes v7:
> > - Readd missing patch for __mtk_tr_write
> > - Better handle EEE
> > - Better handle master-slave config
> > - Better handle locking on trasformer selection
> > 
> > Changes v6:
> > - Fix deadlock with phy_package
> > - Lock the bus when using the MMD package OPs
> > - Better clear and handle cross PHY register
> > - Fix non negative offset in calib table
> > - Add imply for Airoha SoC DSA driver
> > - Fix wrong documentation description for function
> > 
> > Changes v5:
> > - Add review tag
> > - Add additional helper for phy package
> > - Use __phy_package helper instead of phydev_p0
> > - Better use lock and unlock for phy package
> > - Configure base address for the phy package
> > 
> > Changes v4:
> > - Fix typo in Kconfig
> > - Prevent out-of-bounds for zcal_ctrl
> > - Protect concurrent rext_sw_calib_done
> > - Validate port 0 presence for calibration
> > - Correctly set shared local variable
> > - Use phy_package_init_once for shared tables
> > - Better handle early exit restore
> > - Better handle phy_select_page
> > 
> > Changes v3:
> > - Address comments from sashiko bot
> > - Apply review and suggested changes from Airoha
> > - Rebase on top of net-next
> > 
> > Changes v2:
> > - Split header register patch from cal_cycle part
> > - Fix missing EXPORT_SYMBOL_GPL
> > 
> > Christian Marangi (7):
> >   net: phy: mediatek: export __mtk_tr_write
> >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> >     header
> >   net: phy: add additional helper for PHY package
> >   net: phy: mediatek: split Airoha code to dedicated source
> >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> >   net: phy: mediatek: add calibration logic for AN7581
> >   net: phy: mediatek: add calibration logic for AN7583
> > 
> >  MAINTAINERS                              |    9 +
> >  drivers/net/dsa/Kconfig                  |    1 +
> >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> >  drivers/net/phy/mediatek/Makefile        |    1 +
> >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> >  drivers/net/phy/mediatek/mtk.h           |   16 +
> >  drivers/net/phy/phy_package.c            |   59 +
> >  drivers/net/phy/phylib.h                 |   78 +
> >  11 files changed, 2686 insertions(+), 531 deletions(-)
> >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > 
> > -- 
> > 2.55.0
> > 
> 
> Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> drivers/net/phy/phy_package.c (missing return value descriptions), which
> failed the kdoc and contest gate checks, and repost as v8.
>

Ok but it's getting quite annoying to post revision... sashiko signal a
single medium problem... fix it and they magically become 14... and on
other series you post patch, they are ok... then after 5 days magically
"cross-review" and you have even more problems and you also have those
review embargoed (for not a specific reason since the embargo is to prevent
user from spamming net mailing list and wait for the 24h wait time, so you
have to wait even more days to check what the bot imagined as an issue...)

This is personally not working out at all.
 
> Also, you have 22 outstanding patches on net-next, above the limit of 15.
> 

I'm greatly confused on this now. Considering the patch gets flagged as
changes requested when sashiko found the minimal error, I'm not sure where
the 22 outstanding patch are. To my count it's really 3 pending (actually 0
due to cross-review) on net and they are some fix to phylink.

Also "above the limit of 15. Did something change and now the 15 patch
limit transitioned to "from each series" to "globally for each email?"

Last time I checked the rule it was 15 patch max for series...
Would really appreciate if you can clarify this to me...

> pw-bot: cr

-- 
	Ansuel
