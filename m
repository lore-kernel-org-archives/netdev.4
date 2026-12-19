Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708639;
	b=NK0Mvhzs2iRR9ybJHM/K235+54BodM2q+IkvV5OLONa0p7iXXXUeSmiumkaK67vZfcKB
	 v/Vp/2tEnV+QyT4IJgiQGkQpef6du5Zmb6gRxeSgfWF2wVsKEj8IsVCQ9JqdzlGZW2hk9
	 qpBrZ3+esWEabBMt4dgm4D6KX2XznJJPJX0ROH3ZTL8V4h6r7yySCpkHLtYsoYBeC02ra
	 sc1Cbm+0Zg79IVYnxR92VxY4W7w9mbJrGqFmARyxhsgnL15DefbZdhclOq7xmwf0J37jQ
	 ph7MqQJxe6FJRlC1OyhOzeufOhDmmJbAhfEM/cfeDnKAa8ksRTTES3jfQrDn4NG9VgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=;
	b=IrUrYSmd7ujOqRfauc3wdsIZZJh9HHGo1sPZ/srKQb6DxrfHT1ltEVlbJysVOe0/lMO2
	 BCob4Poq3DJeD5XkTuWdSNkpaRL0XZrDfemK9ZxHoNB2DcLbBhdHABu93vV0F1vu2EBoe
	 hgB0BYKuahQ8UF6KEdlh2gItHAb6cVpLt4S3+ZPM2oPLz+qbiXoJ7ytsdKOsIFkwcsfDg
	 GjtwK0ic/pCx6AZ+D4RJZCEPA0xiBjHUWopKQneoMfrFy84qwdQAhwJ7Cstd/Ba7JBiGP
	 Rj4xNw8uC9vGpGtVon6bEZwVFMOMbukE3PSZRvyxhVYF+AJkwXg/xng4CGMf/DwnH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZTOcl9iT;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39B0606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZTOcl9iT
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94cf0da7f56so750284585a.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797708637; x=1798313437; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=;
        b=ZTOcl9iTaVh7SKImAD9f6on5ax1UY27PJNQupH9lPHb0gv9yBMFBWpdVghkwxqQr+m
         AL10spZA+XYj85RdO/eemtJJiDShA3kMZ97OpLYfu3GTuTbroBVjJiY6FJfPTMDwb2BG
         bYJgyeP3+SpmMxBjEY2+KtL5UW7PIcOlN+MAPL4YrQQ5lJLZKwp96SzmroHUzFBeVQEJ
         3cHTLB7n27FMSV9Bh9vwOTzT44MiJeB9iK8BS1BZrRe2sUVOONM1NyyxpLK9TDCFQ/DH
         N74E0f5fGkp2FdIerdFFxFFMrx9nmcuPdJBNFenbJzt/qqRpFZ80YSMC+bIZTI/aCdi1
         jOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708637; x=1798313437;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=;
        b=UG3D4Ry7BdJfSHJxbyYaqsZbdmqCC+swrpcDaxq3Cvr3KS5HqX1eS1PaULN74ousEv
         izOZGZEPpfiQ5R2IkLUlOfLs5cO8vBYKZHZKogg1IWUxX7XpYhqD0yIy7Bm9PCN0dNbb
         HdBbhee2gmI2L44aPpoMvOZu/+shCJ3HFyMN26byZSZKZ3euzVoJdd6tspsse9xUGbo+
         MX8rRZlfS7onozXZGapvS/UwMlx5IAJ9ifIuFOhb3r8W6O0sTIfPkQfE6G/grKRQHmHa
         8kngGdIPa9e0P+HNFXTWVnP+Y0VkozUJZ6AOEGgu0NX5nR3zVCADBv4Y9rAkhnASpRjl
         0K/g==
X-Forwarded-Encrypted: i=1; AL+hErEBIO/lansHiRLLOZphWf0kjvmr5tLFrSHtlPOlDumJlvmxmnE9zn3fDF1XcEMMwUjwsSrDSK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbwZCXh+hjSoYDZTrHF/bZNqvXkFygrzyr8LyRleo0eFX7YoxY
	ErtW5bvDl+U2/+Q8ljYjYxzi5KkvTa/hE5i+ipM+v7Hz9dHA1/1RkZy+Hq0khvSore5IUtW8u3p
	qwEuepY8kCw==
X-Received: from qknwb4.prod.google.com ([2002:a05:620a:4d44:b0:94a:ce95:3f95])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:28ce:b0:949:733e:ddd8
 with SMTP id af79cd13be357-951de5803c8mr466878885a.54.1797708636643; Sat, 19
 Dec 2026 11:30:36 -0800 (PST)
Date: Sat, 19 Dec 2026 14:30:36 -0500
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
Message-ID: <willemb.4ab64c3db79e@google.com>
Subject: Re: [PATCH net-next v8 0/7] net: phy: mediatek: calibration for AN7581/3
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
> Changes v8:
> - Fix kdoc warning
> - Make the calib table const
> - Reduce too long lines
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
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 2065 ++++++++++++++++++++++
>  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
>  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
>  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
>  drivers/net/phy/mediatek/mtk.h           |   16 +
>  drivers/net/phy/phy_package.c            |   61 +
>  drivers/net/phy/phylib.h                 |   82 +
>  11 files changed, 2701 insertions(+), 531 deletions(-)
>  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
>  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> 
> -- 
> 2.55.0
> 

This series fails to apply cleanly against current net-next
(drivers/net/phy/mediatek/mtk-ge-soc.c:1179). Please rebase onto latest
net-next and repost v9.

pw-bot: cr



