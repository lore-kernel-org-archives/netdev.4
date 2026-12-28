Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457857;
	b=CCtjgy4S7wrUAXV6n7cRp94miuTLdhg+k1qekA2Ynyu7UjHgfowAEoMsTaYqtKqRqCjr
	 4uZ2ggP3un3iWxKdkkb2igLpEligTiXrq3WZEd5eunux7jt1CJM5ceEehV+srYjQMeViB
	 /26FzuncKUBuZacVkLHY1pBWYbv0zE5T2YKJTyDEj9jgOakjG3V4agOA3I+aosCXmXldD
	 79lPKZfH7V+Dl/XKPVWaZMRqXatM9NTqHErwQWeoPV07xMkJcV/oPVDRYYM/6xYb2Afvb
	 nhLc9st3XLMCK7IX1lO7ca6mqsb3S6Piy27ujubVG+/ZfFALMktW2VRXQCGVeR3sEew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457857;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xRYOC6XbibFmt5mh8+lZGL2Ju/ZHzGFsTzUv36yBdXM=;
	b=gN05YVQkciV6gyPWfb0UUq2Ha8OZ40kPdyjlpbrCK+UEhEF7/TN8Wt7KqD/GCC0G9q6Q
	 kOIe0c02oV65+PViPBtzkY5V4/svp4qQ8uvooTNfwkYSsQ5/DoqamboodQBG11H+NEnRL
	 nI3wNk7KzmcaI7k/mCM3JB8ZA0hZxdjrNE7OVBpqb/as1+DosD6gEKF6w59Ang2Vq8dqs
	 OF1lxWSNnN3BwpR10R2bEm9ipE28+wyqPNEtHVQxl1oWs/ctx7X0QS8ymk2RfltJBbKTA
	 A+g+Tr6O05wfRHk/1bNYdbBqDgFsLVE/n74qwulZphcEMM+XZ4io1gRiQBtM3ZskLqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TINjReWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0ED606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TINjReWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031671F000DA;
	Mon, 28 Dec 2026 11:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457857;
	bh=xRYOC6XbibFmt5mh8+lZGL2Ju/ZHzGFsTzUv36yBdXM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TINjReWW3jBLbLsXeOOi31+H6a5IyQP1CoE1vhVjEgb5hulIb3lx0JhMxCUEhhliU
	 Cs6es6/uGIK81dlWzT85mVsFoxqoDWtq7ATFMM3EDoEq6t+b9HHGXPMq/REEkpNgVd
	 POsLWZcCoS+XFRUigVJuT+1s/aJE4uT2JsRL9VlF3nCb7DrSYe5vVleAUkXKMeCACQ
	 WaTCs0NYxPP/V6KjodkR4MJzf9FV5qF7SyhjOm/Jdr4jy5VWYO3KniV3LLnZ8dTc4+
	 IKaBMSS1OYuC/vsX3wJQUgBP539vGEVQEtsYL4ugp1LKwYeKK4WqkGm561EuWd8798
	 AWrG+BgYzoxxw==
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
From: netdev-bot+sashiko@kernel.org
To: shawn.lin@rock-chips.com
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, marius@psihoexpert.ro, heiko@sntech.de,
 coiaprant@gmail.com, edumazet@kernel.org,
 linux-arm-kernel@lists.infradead.org
Date: Mon, 28 Dec 2026 11:37:36 +0000
Message-ID: <179845785655.179043.7516493717642353617@kernel.org>
In-Reply-To: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch removes one trigger of the RK3288 breakage and leaves
  the cause in place.
- [Low] The commit message says the affected devices 'fail probe when
  CONFIG_MODULES=n', which suggests that modular kernels are unaffected.
- [Low] After this patch, nothing in the PCS_XPCS_ROCKCHIP Kconfig entry
  says that the XPCS needs a power-domain provider.

--

net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS

This commit drops the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP, so
that enabling DWMAC_ROCKCHIP on 32-bit RK3288 no longer turns on genpd when
no power-domain provider is built. RK356x continues to get PM_GENERIC_DOMAINS
through ROCKCHIP_PM_DOMAINS.

Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/

> PSCI. All devices with power-domains then fail to attach to a domain and
> fail probe when CONFIG_MODULES=n:

[Severity: Low]
This isn't a problem with the code change, but is the failure really limited
to CONFIG_MODULES=n?

With PM_GENERIC_DOMAINS=y and no provider, __genpd_dev_pm_attach() returns
driver_deferred_probe_check_state(), which never returns 0:

drivers/base/dd.c:driver_deferred_probe_check_state() {
	...
	if (!driver_deferred_probe_timeout && initcalls_done) {
		dev_warn(dev, "deferred probe timeout, ignoring dependency\n");
		return -ETIMEDOUT;
	}

	return -EPROBE_DEFER;
}

With CONFIG_MODULES=y the devices first get -EPROBE_DEFER, then -ETIMEDOUT
once the deferred probe timeout (10 seconds by default) expires. In both
cases platform_probe() returns before calling the driver's own probe.

Could the changelog describe CONFIG_MODULES=n as the reported configuration
rather than as a condition for the failure?

> diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> index 108d47257bee2..19ae5af2335a9 100644
> --- a/drivers/net/pcs/Kconfig
> +++ b/drivers/net/pcs/Kconfig
> @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
>  	tristate "Rockchip XPCS controller support"
>  	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
>  	select GENERIC_PHY
> -	select PM_GENERIC_DOMAINS if PM

[Severity: High]
Does removing this select fix the cause of the RK3288 probe failures, or only
one way of reaching them?

The commit message says "RK3288 has no usable genpd provider because
ROCKCHIP_PM_DOMAINS depends on HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses
rockchip,rk3066-smp instead of PSCI."

The tree does have an RK3288 provider. rockchip_pm_domain_dt_match[] in
drivers/pmdomain/rockchip/pm-domains.c contains
"rockchip,rk3288-power-controller", and rk3288.dtsi instantiates that node.

The driver doesn't appear to need PSCI firmware either, since
rockchip_do_pmu_set_power_domain() skips the SMC call without a conduit:

	/* Inform firmware to keep this pd on or off */
	if (arm_smccc_1_1_get_conduit() != SMCCC_CONDUIT_NONE)
		arm_smccc_smc(ROCKCHIP_SIP_SUSPEND_MODE, ROCKCHIP_SLEEP_PD_CONFIG,

So the provider seems to be missing only because of the Kconfig dependency,
which can't be met on 32-bit arm when CONFIG_ARM_PSCI=n.

Is that dependency still needed? Commit bc4bc2a16097 ("pmdomain: rockchip: Fix
build error") added it to avoid an undefined reference to
arm_smccc_1_1_get_conduit().

Commit 6cc03818814a ("firmware: smccc: Provide stubs for
HAVE_ARM_SMCCC_DISCOVERY=n"), already in this tree, now covers that case:

	#define arm_smccc_1_1_get_conduit()	SMCCC_CONDUIT_NONE

With this patch, an RK3288 kernel with ARM_PSCI=n still has no power-domain
driver. Won't the same probe failures return as soon as something else enables
PM_GENERIC_DOMAINS?

In a multi-platform ARMv7 kernel, ARCH_EXYNOS and ARCH_OMAP2PLUS both select
it, and the path is then:

platform_probe()
  dev_pm_domain_attach()
    genpd_dev_pm_attach()
      __genpd_dev_pm_attach()
        driver_deferred_probe_check_state()

Would it be better to drop the HAVE_ARM_SMCCC_DISCOVERY dependency from
ROCKCHIP_PM_DOMAINS, or relax it to HAVE_ARM_SMCCC? The RK3288 devices would
then find their provider, and the select removed here would be harmless.

This alternative comes from reading the source and has not been built or
booted. COMPILE_TEST on other architectures would need checking if the
dependency is dropped completely.

>  	help
>  	  Support for XPCS controller on Rockchip RK356x SoC.

[Severity: Low]
This isn't a regression, but could the help text mention that the XPCS needs
ROCKCHIP_PM_DOMAINS?

The binding lists power-domains as required, and xpcs_rk_serdes_phy_poweron()
fails the probe without genpd:

	ret = dev_pm_genpd_rpm_always_on(dev, true);
	if (ret) {
		dev_err(dev, "Failed to power on power-domains\n");
		return ret;
	}

On arm64 with ROCKCHIP_PM_DOMAINS=n (or REGULATOR=n) and nothing else enabling
PM_GENERIC_DOMAINS, the driver still builds but its probe always fails with
-EOPNOTSUPP. xpcs_rk_create() then returns -EPROBE_DEFER to dwmac-rk, which
hides the real reason.

The removed select enabled only the genpd framework and not the provider, so
the XPCS was already unusable in that configuration before this patch.
Restoring the select would bring back the RK3288 problem, so a sentence in the
help text should be enough.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224112737.1381154-1-shawn.lin%40rock-chips.com
