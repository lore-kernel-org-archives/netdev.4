Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=162.216.242.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798120978;
	b=pH+3Oll9+GGyv3lFueq5svB3LOm+lRK1/8Z09Iz0mjPgsj+/mxgV+mGRqN1dFzAstbls
	 2rCv5gt9Hr8QZNzZA40sWlQs/Ugo2pFV3q9rV8DEGGuC+7U23YdLolcnNnw0oCsGqmG1P
	 ep/DpXhKVRtq3nQ1sbOPq6me5k4vfgsaMoswAsZk01xM+A5q0umjuxIS6f2tD7mX4MUgU
	 BNQA5JcGSbt1L6oNe8WbWQDidecHPOPt8I/RXX1vCQJuqy63claITiTNI7ufBghdhJQZ1
	 eblM35o2Sh+1YcShNuDM8j6SKF8afYbNlT7fps3rqDOhNzsz+GZKV7+NxUnOPaxinjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120978;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hJRnFpgL1GoTd62v094UMXc6FiJTCzZUJOBFOm/OJyM=;
	b=g2tz1ATRCmDge25focod3blKdqefu65oIHKHXT4j45TpnImw7jmlKrH5DVWk6K5iL0wV
	 7GTEFG+6mMjMlNrAFu2iZR4+KoMlgyuDxMtin/dYtHBhQQRv0OZY/Q4xPFfypcPG3YqBp
	 PpUEfv3DcOLUZw3VeFq7YO5tqhzq8XMxBnrYFW+68ubpJLufYR0fsbhpu6vTRdHEgODki
	 0qU+CePEv6Z7PoJ4xMsD1IJBou5Qt1xIdaC3VlUenSQQvScZFd1jTBACYoQQ9XvIlRhuc
	 /Mxj7R9MTptnTux+kTMEiLdu0msPJoIu+W8p4CAOfpJQ3+13aLhbfp8gpgOPXV1cYcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=psihoexpert.ro;
	spf=pass smtp.mailfrom=psihoexpert.ro;
	dkim=pass header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=G5G3DYD1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=162.216.242.36
Received: from mx1.wiredblade.com (mx1.wiredblade.com [162.216.242.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9CD606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=psihoexpert.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=psihoexpert.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=G5G3DYD1
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:In-Reply-To:References;
	bh=hJRnFpgL1GoTd62v094UMXc6FiJTCzZUJOBFOm/OJyM=;
	b=G5G3DYD1lc0D0OSFN2rjNFJI/IFf3yuqw3RamOJpB7vbGBienIpAF3D4WdC4KN5ON1qh3FiGfkOXMQyBa1Wd99QMOgO1skoc+lBIQXjC0Qn2fl+wWcwZ3NOU17hKVAyiWFXXh6yMhLCBPfdH6VwvTTWWbAlZ4V9QYyAR48Nz4PFRAony+YDDxSuBKuKAV6L81vPmsV0rrzjiLPjnq3fKmLHZ8zAJW3/rx/PZuGUsuKiNZ29b8AOaS+W8xp
	Qx9YCLup5tISMWAJHH1CXBDJAtl+0pay18/lYvhoEYsrdrYK6GZ82FZfPvmajfO3x/2shRbA3pSzWuWXxUMZMZUDdXSg==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=GgwUuwg2oNaX+36mDetTSiDsDldQk9pFORmKJd4D3mJ9ZrM9Dl+gk1BN3iifC8Gr5SxBuA69edrWksvzuWvCdAryHzEKsIb6z0YfLhwU/z3y3SY4rELeG7lwrJXCsNsCoSo08/aVDoZBop8t5JZKbfn2vFnoZNRtyR3G8/5T+77cn0ocFuRW53YrvNn2QsK6rOHpzdELwDwBoRm27DJK0Bk+HO3ZqoH6LVst77qCskDCvviqhF7zm3jcnK
	XK4bmA5doWwwXrL6MqSNqH5eoQEyyJzWfTJCmi383yL5URvCyVQEA4BwwGezEvyrNYtRcSDttne0zH244fmybNiHI/MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:In-Reply-To:References;
	bh=hJRnFpgL1GoTd62v094UMXc6FiJTCzZUJOBFOm/OJyM=;
	b=PtpaRGf0hlswzqlQmx1RskR2ds/cDtLX5K5Eoo0UkxzWa9AdY9yVkYo8GP4NseIvdJzYQhq02eKfNnWjFeHQj/UDwOGt0OSD9CHdSUu2wLQR8PmJ+P5XnxRdE/ltoJ7iOndA4txSvB1ylons4faFzryR7vZJdiUer7P4jJAW7Afb7O2zOB35lYNLw9fCZaLf/BYut77uLPj9EVjK0u5Axydq0dFpAqUQlSt4O+NJfRnwcYs2/GNvEe8j8G
	RkJZ5jku4JqMMmSPHCJxxk2xfke7xBr6sPQi9kX+KYbViXzfwkdZWnJeMx/1GULA6d+6rryDrnOc0uSpQKpGCH3p1QGw==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Thu, 24 Dec 2026 14:02:37 +0000
Date: Thu, 24 Dec 2026 16:02:33 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>, Coia Prant <coiaprant@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Message-ID: <ay0l+bar8oBmrjYD@GRAPHRT>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail

On Thu, 2026-12-24 19.27.37 ++0800, Shawn Lin wrote:
> PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> PM_GENERIC_DOMAINS_OF.
> 
> RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
> HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
> PSCI. All devices with power-domains then fail to attach to a domain and
> fail probe when CONFIG_MODULES=n:
> 
>   rockchip-rga ff920000.rga: ignoring dependency for device,
>   assuming no driver
>   ...
>   panfrost ffa30000.gpu: ignoring dependency for device,
>   assuming no driver
> 
> Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
> -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.
> 
> On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
> glue driver, but it no longer forces genpd on. If the XPCS device is never
> instantiated the driver simply never probes; if it is probed without genpd,
> dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
> 
> Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
> Reported-by: Marius Dinu <marius@psihoexpert.ro>
> Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> 
> ---
> 
> Changes in v2:
> - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead of
>   adding a Kconfig dependency, a conditional select and an xpcs_rk_create()
>   stub.
> 
>  drivers/net/pcs/Kconfig | 1 -
>  1 file changed, 1 deletion(-)
> 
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
>  
> -- 
> 2.25.1

Tested on RK3288 (Asus Tinkerboard S). This works too, but I don't agree with
the dependecy. It forces RK3288 kernels to include a driver that will never
be used.

Marius

