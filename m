Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=162.216.242.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798134990;
	b=gkjqxKYvzLRilwPzP+a7XdU1teTdmTFJymCx53RfzVMPm80XsurF0TD3APwth64klERv
	 CBIgIxcvuMDLjLVoUxH7TrEYX86t9pfe/n7uza+9diAExT3RYzzvFozy7td+Pw3SNn1m/
	 dRvrp9siwUCnMZKBwL4wTsAcM1yGhe03vk/JzKh6MlqfwSCO40+sEkL+T2Z+fzy3qGAnL
	 rVwLFvGipbJmr0qUQHx4BUp95VVXczAbZqOUTnTjHkD/UqA8pCbf0h3pD54bWMfhOTp4r
	 BvaPWkypMnM/FBaATXjxNrJgqysyAcRmUr5oeRmiLD9Z3iLgvGs6qkl6s2Z5AHK9zUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134990;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=a5P5aQnFoQzKkMbtzsdzGDbkHR0TaQCo66dX75vhNpU=;
	b=xcOOLLe4N7QVCtrGHDEDx6hh5wcEOEX/lt5X6siMz7hH2rcacvCgs5m7svQqIiGgbu+7
	 /J62pBGGujvcY3r1bffS5rspnBvHoqT1KR8nB+rkzG9BSAgdKJj+vFSADRsxIbaq1MJfY
	 jlicQZrlD6cflal8JkCJYRGKLFJ3MT4RDjdTgb1tdUoS3KBpYSHIXCeAJL9mKOaVYYUR5
	 QmVvUAWREfrm29lTUIXzFlS7ZP0VanpZ9LlFAKGOxNWVjMCYDKTXJsX+FLzLTVzK4CnkK
	 CulcrokwdQ6jkrnrQzIBUY/AnML5sGv/Fq/9PEn0W6TVmgaxgGpj1CVP5bQB2KB9v9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=psihoexpert.ro;
	spf=pass smtp.mailfrom=psihoexpert.ro;
	dkim=pass header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=CoqXshLe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=162.216.242.36
Received: from mx1.wiredblade.com (mx1.wiredblade.com [162.216.242.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C684E606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 17:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C684E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=psihoexpert.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=psihoexpert.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=CoqXshLe
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=a5P5aQnFoQzKkMbtzsdzGDbkHR0TaQCo66dX75vhNpU=;
	b=CoqXshLejcYZ3MW4rgLoy37QgffGRokQlle+jroZ2FcoJTDWjc9gb1dhr0sAxTdaN8GVCJPe96nRiQt8JRMg3Ok/xDfJDIMvNJkZeNQvkGX5UQOOXvaFClAR5dfwd1H++UeRdZ14fb7e3JxGHXo2/HVzhbK5PmkFwRD4uHMjS/Igcce390rp78u2JIM+Dzuh1KaM2hliuF2QEBqNtw/2RjjQLlcKPMLmdo/v++ylg8OggBWb5+EZ5rH1m6
	Btf68pH4biExh/z1mOrC8/qhQcmqQcRhJSseTI48R0yXu+HmPC6k/1ZI5tFCHW5e+0DDMgkKRXOlaKo50lSSL7RvFeoA==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=w3vsUsSPYjY4K7Xr96zZ2v8BdfRo6apQlvheM442s5N9dYV2GSsGGff8TsCW9XdYCiMYB779RGoUP7LoFwQrZ8I+wdsrlLUdr1i8AV3e6nq9RTYJgaTxy6Bk/qlR37KWwOCAzKCKJeEQkFBMKIMy1WG+bmQieRMzW0dAUec+XdvLCcXlZ3ZIo3xq+w4trJws3O3JqLImAxJdBEwUet3DPbHqXAA97wzTGj4+fl1Ce8fPaPvDRUhBYiJ8RJ
	Xt/XjJ7OHKPZdMApAyQ4SP4KEJFhKeM8yeZxQ4uKUreZnhtceVhegSfV0LCbG6aBByy19IH6zF3Yt4C9EnZThSCd8HWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=a5P5aQnFoQzKkMbtzsdzGDbkHR0TaQCo66dX75vhNpU=;
	b=Nlgo3xpFZMf1aNP6aj8x/7qO8V5WqntFNNMxcg2VGZ7ShE4lvuiHYaXna6fRJxLvrdG/QF3k88nAIr+JrlYp8550QqVHCx5600ipI5wIBBy5nARIz2cLROnIMDUyiGQ/VpSNZKH+fPmVEzE9/79WtDxV2Meoc4K+sRVu8VcOYXJY8cKpFQlGrtHpI80YpuM5si286+sWH20+eCKULOTEM/N9E9Xs7zoBbZsYIsEMJ/O1QGYVfeht2bmqnd
	WkWYSoznK7YyGIWgsWjgqrZKf6IxT0w9VR7pt8krpqVD1dnSuuVcCVuZ5FNlXXFc10NO1iqcv8wYa0aX8151yfifHb3A==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Thu, 24 Dec 2026 17:56:21 +0000
Date: Thu, 24 Dec 2026 19:56:17 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: Coia Prant <coiaprant@gmail.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Message-ID: <ay1cwSvy4QuLQ1nA@GRAPHRT>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <ay0l+bar8oBmrjYD@GRAPHRT>
 <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail

On Thu, 2026-12-24 22.13.52 ++0800, Coia Prant wrote:
> Marius Dinu <marius@psihoexpert.ro> 于2026年12月24日周四 22:02写道：
> >
> > On Thu, 2026-12-24 19.27.37 ++0800, Shawn Lin wrote:
> > > PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> > > DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> > > enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> > > PM_GENERIC_DOMAINS_OF.
> > >
> > > RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
> > > HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
> > > PSCI. All devices with power-domains then fail to attach to a domain and
> > > fail probe when CONFIG_MODULES=n:
> > >
> > >   rockchip-rga ff920000.rga: ignoring dependency for device,
> > >   assuming no driver
> > >   ...
> > >   panfrost ffa30000.gpu: ignoring dependency for device,
> > >   assuming no driver
> > >
> > > Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> > > driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
> > > -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> > > dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> > > ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.
> > >
> > > On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
> > > glue driver, but it no longer forces genpd on. If the XPCS device is never
> > > instantiated the driver simply never probes; if it is probed without genpd,
> > > dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
> > >
> > > Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
> > > Reported-by: Marius Dinu <marius@psihoexpert.ro>
> > > Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> > > Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> > >
> > > ---
> > >
> > > Changes in v2:
> > > - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead of
> > >   adding a Kconfig dependency, a conditional select and an xpcs_rk_create()
> > >   stub.
> > >
> > >  drivers/net/pcs/Kconfig | 1 -
> > >  1 file changed, 1 deletion(-)
> > >
> > > diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> > > index 108d47257bee..19ae5af2335a 100644
> > > --- a/drivers/net/pcs/Kconfig
> > > +++ b/drivers/net/pcs/Kconfig
> > > @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
> > >       tristate "Rockchip XPCS controller support"
> > >       depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
> > >       select GENERIC_PHY
> > > -     select PM_GENERIC_DOMAINS if PM
> > >       help
> > >         Support for XPCS controller on Rockchip RK356x SoC.
> > >
> > > --
> > > 2.25.1
> >
> > Tested on RK3288 (Asus Tinkerboard S). This works too, but I don't agree with
> > the dependecy. It forces RK3288 kernels to include a driver that will never
> > be used.
> >
> > Marius
> 
> Thanks for testing on RK3288.
> 
> Agreed that RK3288 shouldn't build a driver it can never use. But for this
> regression fix I'd like to keep the change minimal: just drop the select,
> so we don't pull PM_GENERIC_DOMAINS into RK3288 configs.
> 
> The "don't build PCS_XPCS_ROCKCHIP on RK3288" part needs a conditional
> select in DWMAC_ROCKCHIP plus a stub for xpcs_rk_create(), and that is a
> separate net-next patch rather than something to fold into the fix.
> 
> - Coia

RK3288 (and armv7 in general) is practically abandoned. If you don't do it
now, it will remain like this forever. I hope you reconsider.
Thank you.

Marius

