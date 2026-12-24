Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123100;
	b=w6bYLCSZrP7TP5QAEuRvXaQeCaOqt6w2RVuctF0XOctM+wCPl1pqVX12P9luZRIrBIp8
	 zBHuCDpYGMRusRN0nCKoTxL+qwczjbxzI0JVvXS868bP7NPNyNd593pd+cikqY6hos/GH
	 agPAO9zMCoMFgHr+iOSQoGFHTBfOqC0qYK1Pi2TeF8YHLYlg4mmC6fRxHRiiRV9DkW6iC
	 JUfFmu5clxSTwkbxbwc/BREB6Vb4d7NagEiW6EVldPfKrOhwnKwUjBaKf9Y3b+WrnXnoP
	 o1/0NeAeznGU/NZ7IV647B5CZkSMrh45HFiffQTBZAZZc1B7f1Zxu1uCb0fXVDe3bIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123100;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=8CZVvobQF3f6bsUGPPt8hoW4BqODPyebSSZeUQ3sfGE=;
	b=Gvcj7u2A5SqfGrNaNIPVvIc+WvBrQAuRsmaSwNHwaahC1MqIvJOlfDaCMs0bsy/kVrc8
	 HuM4dTJfHkatmvPWIrX9O3ow6LXUfTv8LzzJverW2sU7ziXCWY3+OHfaWhGEDN5kXK5xL
	 SqT5BtUYXst6BPZFr7R8kxpWOgnSbOUU/62g6Tv+iYFr5+0l5m3ZdSYB8s6SkJNa9kdQH
	 0T5UTROwPOcsqgwIMv3plk7K2/MjEuLY0Wedbh0blQZnpVYXxynd7qkXifFmLtLHylkL4
	 SVdUySFlx5uYb2NVuWIDTQ/XdDwO4NRveKMXButUx+64Uf3uXGsD9sA0WXZLxlKdd3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=VsuBvJjD;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0606606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0606606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=VsuBvJjD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=8CZVvobQF3f6bsUGPPt8hoW4BqODPyebSSZeUQ3sfGE=; b=VsuBvJjD/86F5eRC+gf/rHFXvn
	0bwqzorX9bP/UaiIk7N1iyNb9MTOSZJmxDNGxsJUlfGtUHZbz8sNj3g1vOiE3w/qEOMbOye4xEj/O
	KnxQcCVecKuSVXpJ1X+ZOnekWp6YVzUWG4vYPJbidY4y7aQuU0ODmc7M/9ZzBrahM3YkvbNvvYsjN
	AcAEBvGBiWCMkeXeT3iCnwSIi0WYuAjF9rNFDtufEkuW76qqwuXFk036fOPMdGX1+gZhAEFl5Pfkx
	ZpelSJbvyz3sNjGm31eFHXleEjVHV6CPaRZGpwHUwYDepFk9D6nvlj4/PVDfogSft1U6iuWGNU4fd
	ryHX5KqQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 Shawn Lin <shawn.lin@rock-chips.com>
Cc: linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 Marius Dinu <marius@psihoexpert.ro>, Coia Prant <coiaprant@gmail.com>,
 Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org,
 Shawn Lin <shawn.lin@rock-chips.com>
Subject:
 Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Date: Thu, 24 Dec 2026 15:38:19 +0100
Message-ID: <5ljOGcDtQRqnzBeiimrIVQ@sntech.de>
In-Reply-To: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Donnerstag, 24. Dezember 2026, 12:27:37 Mitteleurop=C3=A4ische Normalzei=
t schrieb Shawn Lin:
> PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> PM_GENERIC_DOMAINS_OF.
>=20
> RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
> HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
> PSCI. All devices with power-domains then fail to attach to a domain and
> fail probe when CONFIG_MODULES=3Dn:
>=20
>   rockchip-rga ff920000.rga: ignoring dependency for device,
>   assuming no driver
>   ...
>   panfrost ffa30000.gpu: ignoring dependency for device,
>   assuming no driver
>=20
> Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
> -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.
>=20
> On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
> glue driver, but it no longer forces genpd on. If the XPCS device is never
> instantiated the driver simply never probes; if it is probed without genp=
d,
> dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
>=20
> Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue d=
river")
> Reported-by: Marius Dinu <marius@psihoexpert.ro>
> Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
>=20
> ---
>=20
> Changes in v2:
> - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead =
of
>   adding a Kconfig dependency, a conditional select and an xpcs_rk_create=
()
>   stub.
>=20
>  drivers/net/pcs/Kconfig | 1 -
>  1 file changed, 1 deletion(-)
>=20
> diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> index 108d47257bee..19ae5af2335a 100644
> --- a/drivers/net/pcs/Kconfig
> +++ b/drivers/net/pcs/Kconfig
> @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
>  	tristate "Rockchip XPCS controller support"
>  	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
>  	select GENERIC_PHY
> -	select PM_GENERIC_DOMAINS if PM
>  	help
>  	  Support for XPCS controller on Rockchip RK356x SoC.

hmm, I'd disagree with the solution I guess.

RK3288 also has power-domains, which I guess are currently broken due
to the HAVE_ARM_SMCCC_DISCOVERY thing there?
(same for rk3188, rk3066, etc)

Disabling PM_GENERIC_DOMAINS is just hacking around the actual issue
that the arm32 power-domains are currently broken I guess?


arm_smccc_1_1_get_conduit() has stubs for when=20
CONFIG_HAVE_ARM_SMCCC_DISCOVERY is not enabled.
So I guess the nicer option would be to just set=20
drivers/pmdomain/rockchip/Kconfig to

    depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64

I guess, as the ARM32 SoCs do not care about the SIP call to
trusted-firmware at all.


Heiko



