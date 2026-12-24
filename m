Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105618;
	b=EbakcAyKRYL7b+I5AIcGkK8VWRkQww/zpkKNVaS4jLK/o+ePtxn2lYpT05BfGTbYEYh+
	 //uQhT+Xr2BArGCBuZPAxRD8J96Yu0xD7y5+hyOpUBngP0mSksTfx4xo/U6rTLeVoD/rk
	 5LPZ1/ZtHKGQMaiKTlw0R6eOmwX+hTBlz6I10su+Ed4mZyG7ebbTu5701BDgzw+3bqyFA
	 M8wQAHyFUiXpVVEGSEcQcSoHznaivDKM9b6CW3XC1BMYrR6AeH6z4rtwroGD5IcMps5TG
	 zalzlpPDsEgmZrU96DP70Eqi38nm0tVXAArYVrnn+JjMAc6bsoip0n94x+397SwCTgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
	b=XHMi6Wh89e2HLFys4xyb7GrYvbGtWxGn+Wftm1zryhGlAOAFiOSow/hLbdR/BtzdYaGT
	 l2WqcD5RX5ubz31x9e3tFMP+yl0qj/ou2Ees4Ba+GMNoW7sc1yx8SPyqgJ26FvPEF6A9r
	 bPIbyBQK8KqywYXifPcp9YftKxz7AIpZnQlD2lBs81Cwo7jncgyeD/NVnbmiYY2M/k8RM
	 lAm7ndOp2i+MxAC2DJXbRkOTkF2gGNzeLZ58RwOnf5zvjSX1arq7wFPEVuy5SmddAZYyg
	 HauGiw2vFhmNHjsQgyXbrmGqltq3VJKIswdoM1s+FNchwbUj/mvtKIG0MHRaAyXW0AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwqFCYYX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.133
Received: from mail-ej2-f5.google.com (mail-ej2-f5.google.com [74.125.228.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C75606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 09:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwqFCYYX
Received: by mail-ej2-f5.google.com with SMTP id a640c23a62f3a-c5582d80c51so157825966b.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:46:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105616; cv=none;
        d=google.com; s=arc-20260327;
        b=SLwAgYt7FGcFlv+8+lfuI8YtUZ6yWND9ffajiTCXlkHWPDMyd3I2PZe65xpJV0oGMH
         uQiyHaUMWSsDYruQx9jpHClZLyjgD9P2+0VUeLQB0L8u/8vqrda4gvoDzEOLQvq7fP3j
         KJP723V5pC1Rcz4pSdrJMAdVROUYOZRU6zVq6hv9OqqZuF9Sj6sbOfhrxjfLLiqsiXxJ
         7tDrkbt/YV4JcZ/0LGhHbjzbW3tLlIm7Nr3JlhLHXEcFzE2Q7lMCsh7iCSsuioJYd5Mw
         i/NPONWHnCJ62FXIge6YGfnHPm23f7DUNIhZe4Q75DsB+efX7eDz1sphz9047qwHV/Nj
         dNUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        fh=PNtiJ1g/TsztJtwdauMiQfxGzr9sHeuxvC6G71JsiPM=;
        b=BLveuFmhRfzIlGBoETLb8ZiT29oroaA/ZJuPpOexKtJ2JL2NiFO+fkLEimq06qWvk1
         x64IJ4TIiAfOXbRJXsqaa/haaW4MMlK2s7OqBpfWxCukGXoQDCagMXXX6aI3nQuuNQh5
         j+52T2M4x8869CVv7wmM3gEk2ev2n30+5+7dwGv6EdPfr/aqq15YaihEGDvrT+rtlzx5
         CfKLJ6pOJmDkCPUbngYWf1uyivb8KviTnjA+nhpdzIVGQurLSUlS3XBqo570NH4AtbqZ
         ag9jLXtQioSvRaAz69SVkaEnCB6/LmvbvNorro7c8uQIPeBL2nYB5DdOCIeTJWeUuBmd
         TqkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105616; x=1798710416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        b=MwqFCYYXFr2lF58mDL/egvRXPluGc0zUvaP8iu77NQG0j+W4G7L3VkChFtTsElI3Q5
         EeBIIODgF+AYhgORPxuzP/b2sSOWAoHnODreHuwVeh7oXMbUehGKJcXHWdJWXBzQ7hPi
         ONwfZzeb5dJpi/UWsO202aeK0PPNpgY9d2gw5aL7KzaDmstH0oOfM1fZUFZugHyhr2+J
         Dn0Nj+R+ZnB8AbaDBDWISZg10Z0MBO+tY87vOj/1ZRsK/04BB53t/GCaEJRsOcWnthBt
         Zccr7oxnLCvd9MVmrHDRcSs5b7g7CWQgkk3F1eje+PmVLyHrLx5y8cEqbk9u9AD8mpfC
         JifA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105616; x=1798710416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        b=ghiFXOYglihx1PIDQIUpBjITEyX0A95GDAhrLWHfwg0pyHOSb68ltynWqxKkZtlOPE
         3wsjmquFNtweZLppy5IP6kPcOz4FSo2V3Qzu5I4zLja11bxPfdO2eT6BOow6JKV6g+y5
         moW2JLxJwrcOyi1VnA+lUsWxj5xpov4W87nQhLtzLa9U6mKWohWC2nlf/MdosYwG1VvW
         IKGyvPdeSwx7ZGw+e2HIQmqjJccSMfZtT+5togSpPVhnn2qUSWr57Ub6iSppt9cdHRaz
         +1T648ZfG3TnVXsM8LVFjHHhSjE+QdAZ28YT2jdFVngiZ4iAqPP3fAnrhy3xQIHHxMin
         s2mA==
X-Forwarded-Encrypted: i=1; AL+hErFf3ynImH3svmtY4JJQ/blIaM+Ja8aQ3+kF+LlrsgN6drD/2TrmRTGAJi1FvATDXuaED/sWDho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGofkPI6OA06lwuUMY9g1nXWoprO1YNkZBwrHn4KucNVNtX2grn
	XwJE+6pE6ApDF1u4IarfRUZBxeldHyLsSZAi0CIP+Im4j3g38kY3Tqs5NCOVKhyZFKoJRPeTDIN
	QxHpKcIZTF/g5Wc2NK7sv69ebFQomCwfjEhoKPiY=
X-Gm-Gg: AZFdTZe3ZfY2aZ/5naoX2efC9s07uJI4jHyGCncqfZApzIns1Dysl7KK8HjTKDEGxjW
	aFAs50OvcQRPb8SMZvARtq+ULPIR7mlKNCzx5ARygIaR9R/CMNB4MkxLJE9pJNljxoNLUFfzbUw
	scL31F6S1qKAGrx7bEkiT6uzg1+iapQEaKxpKNpiMF1UTeVfQY6FY4wo3yTqyOR+XiGqK2E3gFj
	cVxuASSO2dK5VpvCqre/aq/+yFqkkQIcwmF9s8ag2pLJ3cjOm1uhhkUiIF6aqtP8wCbYIYkBvIv
	SNedHVPOsD5DGvf8wAbPfwmYMdYmpMAYM58dW5rzoFxe/msy70VqUYzMIiPuMslgz0kYcrSc94W
	z8uAubV/i1/lfzJqyIY8qddhWnO/ou7xw9ov2CMvlQGvT6IuhqXdXHnVT4hgYfh7hENBXu/25IU
	McfvCClnJHP+UpwW00DXg6g/X7615VUOL9FcBgAfCIwagvSzGqj9SR2w==
X-Received: by 2002:a17:907:dab:b0:c55:e789:18a8 with SMTP id
 a640c23a62f3a-c59ea819a46mr535003566b.26.1798105616087; Thu, 24 Dec 2026
 01:46:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
In-Reply-To: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Thu, 24 Dec 2026 17:46:44 +0800
X-Gm-Features: Aa3M54qx7xmejf-5vSBAkDyDww4Ic8edv_WlXNhVe1iKVf9YN3Xu3l9CweaRNlk
Message-ID: <CALj3r0iY2oejH5gz28dmQYLeVivBhfen_oHRQZsHtRzKzKK7DA@mail.gmail.com>
Subject: Re: [PATCH] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	Marius Dinu <marius@psihoexpert.ro>, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Shawn Lin <shawn.lin@rock-chips.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8824=E6=
=97=A5=E5=91=A8=E5=9B=9B 17:15=E5=86=99=E9=81=93=EF=BC=9A
>
> PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> PM_GENERIC_DOMAINS_OF.
>
> RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends o=
n
> HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead o=
f
> PSCI. All devices with power-domains then fail to attach to a domain and
> fail probe when CONFIG_MODULES=3Dn:
>
>   rockchip-rga ff920000.rga: ignoring dependency for device,
>   assuming no driver
>   ...
>   panfrost ffa30000.gpu: ignoring dependency for device,
>   assuming no driver
>
> Make PCS_XPCS_ROCKCHIP depend on PM_GENERIC_DOMAINS instead of selecting
> it. Since select ignores dependencies, only select PCS_XPCS_ROCKCHIP from
> DWMAC_ROCKCHIP when the dependency is met, and provide a stub for
> xpcs_rk_create() so DWMAC_ROCKCHIP still builds on RK3288 without the XPC=
S
> driver. RK356x already gets PM_GENERIC_DOMAINS from ROCKCHIP_PM_DOMAINS.
>
> Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue d=
river")
> Reported-by: Marius Dinu <marius@psihoexpert.ro>
> Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> Tested-by: Marius Dinu <marius@psihoexpert.ro>
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> ---
>
>  drivers/net/ethernet/stmicro/stmmac/Kconfig | 2 +-
>  drivers/net/pcs/Kconfig                     | 2 +-
>  include/linux/pcs/pcs-xpcs-rk.h             | 9 +++++++++
>  3 files changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/et=
hernet/stmicro/stmmac/Kconfig
> index c3346b686999..b87f3516128f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> @@ -170,7 +170,7 @@ config DWMAC_ROCKCHIP
>         default ARCH_ROCKCHIP
>         depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
>         select MFD_SYSCON
> -       select PCS_XPCS_ROCKCHIP
> +       select PCS_XPCS_ROCKCHIP if PM_GENERIC_DOMAINS || COMPILE_TEST
>         help
>           Support for Ethernet controller on Rockchip RK3288 SoC.
>
> diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> index 108d47257bee..da06b0a11f97 100644
> --- a/drivers/net/pcs/Kconfig
> +++ b/drivers/net/pcs/Kconfig
> @@ -26,8 +26,8 @@ config PCS_XPCS_PLATFORM
>  config PCS_XPCS_ROCKCHIP
>         tristate "Rockchip XPCS controller support"
>         depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
> +       depends on PM_GENERIC_DOMAINS || COMPILE_TEST
>         select GENERIC_PHY
> -       select PM_GENERIC_DOMAINS if PM
>         help
>           Support for XPCS controller on Rockchip RK356x SoC.
>
> diff --git a/include/linux/pcs/pcs-xpcs-rk.h b/include/linux/pcs/pcs-xpcs=
-rk.h
> index e3ca3d51f7c7..34f421a76ebd 100644
> --- a/include/linux/pcs/pcs-xpcs-rk.h
> +++ b/include/linux/pcs/pcs-xpcs-rk.h
> @@ -3,9 +3,18 @@
>  #define __LINUX_PCS_XPCS_ROCKCHIP_H
>
>  #include <linux/device.h>
> +#include <linux/err.h>
>  #include <linux/of.h>
>  #include <linux/pcs/pcs-xpcs.h>
>
> +#if IS_ENABLED(CONFIG_PCS_XPCS_ROCKCHIP)
>  struct dw_xpcs *xpcs_rk_create(struct device *dev, struct device_node *p=
cs, int port);
> +#else
> +static inline struct dw_xpcs *xpcs_rk_create(struct device *dev,
> +                                            struct device_node *pcs, int=
 port)
> +{
> +       return ERR_PTR(-ENODEV);
> +}
> +#endif
>
>  #endif /* __LINUX_PCS_XPCS_ROCKCHIP_H */
> --
> 2.25.1

Thanks for the report and the patch =E2=80=94 appreciated.

As the maintainer of this driver, I'd rather keep this minimal: just drop
the `select PM_GENERIC_DOMAINS if PM` line from PCS_XPCS_ROCKCHIP.
Neither `depends on PM_GENERIC_DOMAINS` nor a stub for xpcs_rk_create()
is needed.

The select is what pulls PM_GENERIC_DOMAINS into RK3288 configs and
breaks the power-domain users there. Removing it is enough to avoid
that. RK356x still gets PM_GENERIC_DOMAINS from ROCKCHIP_PM_DOMAINS, so
the XPCS driver has what it needs on the platforms that actually use it.

On RK3288, DWMAC_ROCKCHIP can still select PCS_XPCS_ROCKCHIP and build
the glue driver; it just won't force genpd on. If the XPCS device is
never instantiated, the driver simply never probes. If it is probed
without genpd, dev_pm_genpd_rpm_always_on() returns -EOPNOTSUPP and probe
fails cleanly.

So I'd keep this minimal: delete the select line only. No depends, no
conditional select, no stub.

Sorry for regression.

- Coia
