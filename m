Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450257;
	b=Tl3WNfMAvmZ0WRANLSg4mMm3FwwgiwQMY3Axh27t1bQ/6WwiFAPWBchPp5iG1TemyQTp
	 3XSamh0ZFg/nclrHc0nFm2bHoEej5LVaxnx1q1mBk0nzlpGSyoaewFcTbXTOlk4ZRkENm
	 1oTA2PsAgT1O6nV6cOIXBJAiNoKqVmVCZu2mImgY6sSC5TjXD6DW8Y/9nDX03UGsHXOiE
	 KNogDHCPc3FgLuvcX4Eyt+XmjxhNAeLUOx8pIySp9v7EiOcYHNjtkNxBoVLob6dbPqZZh
	 bQGrDDo5HWPS3mfMluxuYUOEo9hVMRduKAxVL2rD3TxvbdpuPJl5q2KyCsgYZcr8B3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450257;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E+yIEBfpg8obvKAEyk5x1HyG8DNRZ7s1cnXVt4qH1ao=;
	b=lylJKYzlUU94TFq4kzJ+u2Sa2gaSDQ8pPRFfB2l4wZ3Ep0glGu1b2JcGrUyxdjhborDI
	 YQ81TJdAqNJX3VYPHGy+xJcZp5iTMZL25qfQuD5zxvbPtpDNaQyJrAcw9lelD6IW5jkVn
	 U8YhEcxC8Z8TtJLzrYGgH+zWvCdYV3fdrRuOwhopARczVKePg4U6mDvVbYHQOBJLjBBhb
	 Bcl0RgTtIJId/ASspPhTVHdeQ8Ha9vtPxKfJf8OX2486L2s/rGFyRLAxDhObvNjgrtPAr
	 Mb5lsoNlqreX/B1Phe1omxcRemX+MoWiE5W3LH6dI0Yx2DCbas23RiT0Xd/098TUj+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFU3q1Yn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF7C606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFU3q1Yn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B55C1F000D9;
	Mon, 28 Dec 2026 09:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798450257;
	bh=E+yIEBfpg8obvKAEyk5x1HyG8DNRZ7s1cnXVt4qH1ao=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VFU3q1YnzRPgRgTehPPCB2Soo8oWC47EO1ctdvHd3GsS8gF998JxHFG9pE1ZO7bd+
	 jTST1euT6ViLVNtejHi4/Saj+b+6wjsfzlKAcORg5zheRZ4Ew2vRotM5dj/JoE18pP
	 kD/m3i6logf15iqirf1hZzh+8yUnAW2RNk5qqPrvtEMR7caZdS3+ccvO0OQWpptCgl
	 defdD6FjMsUVhVcHXHWbJavpFQZ7ZcHnlnLrs17ArllWxO6AIcNcHr8C54GnP+19Hk
	 7u6nowdRunb4f1dNB7oVZi77YvObPP2CMTTKiP2tGxTF0sn9CmtNwxSS4FEgMrD0OD
	 CT5LoFUYprUiA==
Subject: Re: [PATCH] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
From: netdev-bot+sashiko@kernel.org
To: shawn.lin@rock-chips.com
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, marius@psihoexpert.ro, heiko@sntech.de,
 coiaprant@gmail.com, edumazet@kernel.org,
 linux-arm-kernel@lists.infradead.org
Date: Mon, 28 Dec 2026 09:30:56 +0000
Message-ID: <179845025607.179043.915202691989182764@kernel.org>
In-Reply-To: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
References: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says 'RK3288 has no usable genpd provider
  because ROCKCHIP_PM_DOMAINS depends on HAVE_ARM_SMCCC_DISCOVERY, while…
- [Low] The commit message says the affected RK3288 devices 'fail to
  attach to a domain and fail probe when CONFIG_MODULES=n', which…

--

net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS

This commit makes PCS_XPCS_ROCKCHIP depend on PM_GENERIC_DOMAINS instead of
selecting it, so enabling DWMAC_ROCKCHIP on RK3288 no longer turns on genpd
support. DWMAC_ROCKCHIP now selects the XPCS driver only when that dependency
is met, and a stub for xpcs_rk_create() keeps it building otherwise.

Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/

Both comments below are about the commit message.

> RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
> HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
> PSCI.

[Severity: Medium]
Is this description of the root cause accurate? The enable-method in the
device tree doesn't appear to influence whether the provider is built.

HAVE_ARM_SMCCC_DISCOVERY only depends on a build-time symbol:

drivers/firmware/arm/smccc/Kconfig:
    config HAVE_ARM_SMCCC_DISCOVERY
    	bool
    	depends on ARM_PSCI_FW
    	default y

An ARMv7 kernel can enable ARM_PSCI_FW and still boot an RK3288 board that
uses rockchip,rk3066-smp.

multi_v7_defconfig looks like an in-tree example of this. It sets
CONFIG_ROCKCHIP_PM_DOMAINS=y and CONFIG_ARCH_VIRT=y, and the latter provides
the PSCI dependency:

    ARCH_VIRT -> selects ARM_PSCI -> selects ARM_PSCI_FW

The provider in drivers/pmdomain/rockchip/pm-domains.c also matches
rockchip,rk3288-power-controller, and rockchip_do_pmu_set_power_domain()
skips the firmware notification when there is no conduit:

    /* Inform firmware to keep this pd on or off */
    if (arm_smccc_1_1_get_conduit() != SMCCC_CONDUIT_NONE)
    	arm_smccc_smc(ROCKCHIP_SIP_SUSPEND_MODE, ROCKCHIP_SLEEP_PD_CONFIG,

So isn't the regression limited to configurations where the provider is not
built, typically ARM_PSCI_FW=n, and where the XPCS driver newly turned on
PM_GENERIC_DOMAINS?

Could the commit message say that, rather than stating that RK3288 has no
usable provider? As written, it reads as a limitation of the SoC and not as a
Kconfig dependency gap that could be fixed.

>      All devices with power-domains then fail to attach to a domain and
> fail probe when CONFIG_MODULES=n:

[Severity: Low]
Is CONFIG_MODULES=n really a condition for the probe failure? The same
devices appear to fail to probe with CONFIG_MODULES=y as well.

When no genpd provider is registered, __genpd_dev_pm_attach() in
drivers/pmdomain/core.c does:

    return driver_deferred_probe_check_state(base_dev);

and that function in drivers/base/dd.c has no success return:

    if (!IS_ENABLED(CONFIG_MODULES) && initcalls_done) {
    	dev_warn(dev, "ignoring dependency for device, assuming no driver\n");
    	return -ENODEV;
    }

    if (!driver_deferred_probe_timeout && initcalls_done) {
    	dev_warn(dev, "deferred probe timeout, ignoring dependency\n");
    	return -ETIMEDOUT;
    }

    return -EPROBE_DEFER;

With modules enabled, the result is -EPROBE_DEFER until the deferred probe
timeout expires (10 seconds by default), and -ETIMEDOUT after that.

platform_probe() in drivers/base/platform.c then skips the driver's probe
callback for any of these errors:

    ret = dev_pm_domain_attach(_dev, PD_FLAG_ATTACH_POWER_ON |
    				 PD_FLAG_DETACH_POWER_OFF);
    if (ret)
    	goto out;

Only the error code, timing and log text seem to differ between the two
cases.

Would it be better to describe CONFIG_MODULES=n as the reported configuration
rather than as a requirement? Otherwise distro and stable maintainers with
modular kernels may conclude that they are not affected.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224091501.1182434-1-shawn.lin%40rock-chips.com
