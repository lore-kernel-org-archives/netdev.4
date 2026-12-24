Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=162.216.242.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798151490;
	b=HdOjPaLJUlcOD3sOHTfJ7ltno4NwMi5sEG+HTk7re2c7ohVmgCuJRaEsrG4QcNU5pGYI
	 5R/FMOBBRUeGD+5GX5DHYcGKyiI1eKLNwSBzdqXcAeYMNMhNCHBWN+nrWn+HiLUfeTSjX
	 nKSKy+npqrMdLS45bsh34gYxhKCcCvvU6KJwoIaia4+DdBJI+NcJ00kuig3TC3Oxf311V
	 gQSpcbdF9MPKnTTEWyRpbZ6kxVkcaeogjK9mfR09cZ86K7wjAtgUN3iY01xzqgj13RM+3
	 mhxDgRofVLr+PyvvYPB4szJ2Cwm1Z0FEroLDKoLpntwZoIGTEq8kwgoECJ0a1bS91pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151490;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7qjWhmz+NoIBFtFzSbLLObUHaQmVgqZWUmem4We1Rrc=;
	b=sMYRXQ7dFuJaq16VITmn/bTO6J3ekQroTKGWmQBB/FKUn+tBRh+sxrQxZNxUKveILbww
	 WkgdDiF4a3QWoEPG49JWS1KaPiPTNHHPh+13jyhmdKIARAZ59ZKBQ3mwKDHwV3ulUVe5V
	 EdOYqGuWbEIFd6E1SBWQqQ1G5cAt5Nd3pzFeS2QEHBf02CUvnSAUlp2jF7UsEs/WV/I2F
	 IGUTuJ4IjZF/NGTIJ3wH9ZfwsawXM35Zgx+YHbsyrWloUwQDC0DviuxfCZMLj4ZBlPmGr
	 d9/oxmIjOlOodjMQQMFTVI04eMCYtuAbhfA3lujIn8WF3k9i5rqK5DfbckmGEnoaB0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=psihoexpert.ro;
	spf=pass smtp.mailfrom=psihoexpert.ro;
	dkim=pass header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=KxHjIjXm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=162.216.242.38
Received: from mx1.wiredblade.com (mx1.wiredblade.com [162.216.242.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D7C606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 22:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=psihoexpert.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=psihoexpert.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=KxHjIjXm
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=7qjWhmz+NoIBFtFzSbLLObUHaQmVgqZWUmem4We1Rrc=;
	b=KxHjIjXmN4anBLciGSF2u/2AeJUO1MsuplqAroW1JndT9FOgnqYWR042i9K857/RrON0Cho5ahQ027zZUN9NhFB4A2Fq2zpecdrpUHa3RxP4XauwarX+OGjHtn38DdUVEFhg+TOds8TjBwCcJwdrYA1iSX3x6qMzHCfTpZTwpSXWlC5WNoGZIINK+OLtS2CXgoNQ5B288MJXua4MXCzPgTc0OiFU2fMEHSfAGH1mTVBNVWdhsbdF3roELc
	W0ydeV0uHKNCwPUdw4TEowPInNob4AA3DenJlQ2bC4F194ayX38Pw2svnH1agwXzI4TisDOrxh2KnUiQXHCzMXxM9zhw==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=Idf2iAZUYatJZpCEPMO2CtS0yFo9zOWewXUzQ+Pfu5Jno+5/uG8TxrGkUlzEXWfOaPImIMrBDzue1lBBwec5vzvjCm421Sj5rKrRvX99LNZKwYehG6GTC3e1XbwdUDcPeZNvqVCacD5X2pyAgxmRsQ+wLet2ORza69DkcHXbPO8fEMz9Eq1d61D9ht2t0bhzsHd3zBcRruScB66sLYUkiY0imDqZw8W1ZZccfHhtesaA/3u0Rh/nfmwFu8
	r4cVlTsCjt0suVMcC2PZwcbRKbpcpeoP/cNVqg8U1Je7J5sPv5xDRz2RPNORN4o8xoizaDfbhj4uBe6G+Ca70/3k9Xkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=7qjWhmz+NoIBFtFzSbLLObUHaQmVgqZWUmem4We1Rrc=;
	b=xrPesXUZ+ykbRfAwPOyvay2GSk5SwmnO2ElFr7iBW5FAs76LRP3qEwSWnUzqkp6P8H/5fYDoi3IR7rYO506S88zFyHvX23GFLvqlPj6sXRrX8i73SyVKsSHRVX1PEkssdCd2acXPNXc43g3SOx27o1AtCX6ayt5iFdbN1GIsGB2uAg21ORI2h4tK9wGNsf12w1X3xaeA1L8GIXKmhVChCdCeeW85bCQ4N3hJkc/lpsb0tY5ibg/ZdO78k0
	er7AKA0FT4jD2KvgUxy/plJheZ0FIZxyfSHKidnrVSY8mK+LKXdH6Xgy4MHE7eYWJFAzGr0UmD2CCW8kp1Q2evJ0sfcQ==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Thu, 24 Dec 2026 22:31:18 +0000
Date: Fri, 25 Dec 2026 00:31:14 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	Coia Prant <coiaprant@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Message-ID: <ay2dMrHm04OVbaD8@GRAPHRT>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <5ljOGcDtQRqnzBeiimrIVQ@sntech.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5ljOGcDtQRqnzBeiimrIVQ@sntech.de>
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail

On Thu, 2026-12-24 15.38.19 ++0100, Heiko Stübner wrote:
> Am Donnerstag, 24. Dezember 2026, 12:27:37 Mitteleuropäische Normalzeit schrieb Shawn Lin:
> > PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> > DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> > enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> > PM_GENERIC_DOMAINS_OF.
> > 
> > RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
> > HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
> > PSCI. All devices with power-domains then fail to attach to a domain and
> > fail probe when CONFIG_MODULES=n:
> > 
> >   rockchip-rga ff920000.rga: ignoring dependency for device,
> >   assuming no driver
> >   ...
> >   panfrost ffa30000.gpu: ignoring dependency for device,
> >   assuming no driver
> > 
> > Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> > driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
> > -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> > dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> > ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.
> > 
> > On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
> > glue driver, but it no longer forces genpd on. If the XPCS device is never
> > instantiated the driver simply never probes; if it is probed without genpd,
> > dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
> > 
> > Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
> > Reported-by: Marius Dinu <marius@psihoexpert.ro>
> > Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> > Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> > 
> > ---
> > 
> > Changes in v2:
> > - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead of
> >   adding a Kconfig dependency, a conditional select and an xpcs_rk_create()
> >   stub.
> > 
> >  drivers/net/pcs/Kconfig | 1 -
> >  1 file changed, 1 deletion(-)
> > 
> > diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> > index 108d47257bee..19ae5af2335a 100644
> > --- a/drivers/net/pcs/Kconfig
> > +++ b/drivers/net/pcs/Kconfig
> > @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
> >  	tristate "Rockchip XPCS controller support"
> >  	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
> >  	select GENERIC_PHY
> > -	select PM_GENERIC_DOMAINS if PM
> >  	help
> >  	  Support for XPCS controller on Rockchip RK356x SoC.
> 
> hmm, I'd disagree with the solution I guess.
> 
> RK3288 also has power-domains, which I guess are currently broken due
> to the HAVE_ARM_SMCCC_DISCOVERY thing there?
> (same for rk3188, rk3066, etc)
> 
> Disabling PM_GENERIC_DOMAINS is just hacking around the actual issue
> that the arm32 power-domains are currently broken I guess?
> 
> 
> arm_smccc_1_1_get_conduit() has stubs for when 
> CONFIG_HAVE_ARM_SMCCC_DISCOVERY is not enabled.
> So I guess the nicer option would be to just set 
> drivers/pmdomain/rockchip/Kconfig to
> 
>     depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64
> 
> I guess, as the ARM32 SoCs do not care about the SIP call to
> trusted-firmware at all.
> 
> 
> Heiko
> 

The rockchip power domains driver does support RK3288, but it's not visible
in menuconfig because of HAVE_ARM_SMCCC_DISCOVERY dependency. I removed that,
built the kernel with the driver, and everything works, net and video. No
errors at all.
My system doesn't have SMCCC/PSCI/TEE-OS/BL31.

However, "depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64" does not make it
visible. I had to comment it out entirely to see the driver.

Marius

