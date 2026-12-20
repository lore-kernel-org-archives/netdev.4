Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727542;
	b=mKjwLMhQDEJ1rtCO7rgvMQTzjp7EPbuyfR5gcqgjH8Ert7WsGOVQ9ZpByo73iamyJlVq
	 gccLoRrZSy6CrF0Y1mAsI4HqTymkDxuu/n783Dpj1eZ1lNWTDsh9olMSHLtfbCXq4sJeJ
	 QKf7laDC5VTKQl+uy2sRyGGnhW/+W7CjNMHjXrrUt9PxtvglvvaeBf5NLuK0Mbenkw8BP
	 O/8Xhy2Juhg5YIerIsTukfvvkT2IHM9FLmTiEIQ+DMD4PA74v9VK5Zwlb0N+FDyU6cTaw
	 UyGze/NEVo0Gi0Y1Z/tJW95rySSusniezm2crPKJqj5W4RKDH1v9weCmWaOl5sjEdzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727542;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WreaG26xZROn2grE8vtrWcxhC4bBuSNKseSpvgTCOcA=;
	b=F06v3UaaiTUai1pBTIFmLDOCprY4EBwLziizX1zPQNvGyFc0rCeyx0Whso1ZI31G5dMR
	 WCBc+aBBp/Ec2HAEMZiCWMuFjKl7vWYd+8xL1loovxye+VwpYJN+XLGGX1dkoiZlcY0RO
	 3WYV6tGliDSaHlU/m9IgM6eYZUjXJsT9ry73aFwuoVLu/Vi0A4Z1MdPe8zV770AskBK4Y
	 2/rnfyeFoJsRxMUl1N2dkOEOPsUFgYdt+uvY8GFCVFVJBwNXyGKj2WatcEMHp3LrhGB6y
	 913oz7Rp5HcsgzYGlmpKac000iLxGgy/1OKeH2Nmi7OnSLgPkgmR0w1Hwg4cgWkwF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bk+JIC6N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1685606A337
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bk+JIC6N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE161F000DA;
	Sun, 20 Dec 2026 00:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727542;
	bh=WreaG26xZROn2grE8vtrWcxhC4bBuSNKseSpvgTCOcA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bk+JIC6NgWv+uG8XFnx8HFerP6ZlGmKGI6qAj8gu5QJGRum/d7Kbg8wMZyZCsFjoj
	 0ZUsfSwnDb7rP3odcZvcLx4ALLAIgo/KMn7Mh2ezqiNRN0wW8K5dEwbHdkhmOP5y5L
	 OKGmIv3KdhtJ+lg1dEdw0wdjbTReOjtuIZVsvv9r3thFIhuDYQ6bkM1nP+LIRIwKvZ
	 iQpj6mBLmD0zEa1HyGsq9X+qFB+6v0WyyFPQiLyvtcnU2DMx/0ty+wMGh4/OQlp/Ho
	 Scz1Z3uVYmx07hgGmy2sdAqDB5a6v2a5tKhojBxCtuLtdXoa3Rvk3SjE5cW563XSLq
	 utdDrFlLAWxBQ==
Subject: Re: [PATCH net-next v5 5/7] net: phy: broadcom: Use struct
 bcm54xx_phy_priv for BCM54616S
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc, jonathan.lemon@gmail.com
Date: Sun, 20 Dec 2026 00:45:41 +0000
Message-ID: <179772754142.3147.11992714315022507744@kernel.org>
In-Reply-To: <20261217173525.2300801-6-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-6-florian.fainelli@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message names the wrong mechanism, and the Fixes:
  tag points at the wrong commit.
- [Medium] bcm54616s_probe() (broadcom.c:826) now runs the whole
  bcm54xx_phy_probe(), not just an allocation.
- [Medium] The wakeup source registered by bcm54xx_phy_probe() is leaked
  on bcm54616s_probe()'s new error paths, and the device cannot be…

--

net: phy: broadcom: Use struct bcm54xx_phy_priv for BCM54616S

This commit drops the 1-byte struct bcm54616s_phy_priv and moves
mode_1000bx_en into struct bcm54xx_phy_priv. bcm54616s_probe() now calls
bcm54xx_phy_probe(), so phydev->priv has the layout that the shared bcm54xx
callbacks expect.

> bcm54616s_probe() stores a struct bcm54616s_phy_priv, which only holds
> a single bool, in phydev->priv. The BCM54616S driver entry however also
> uses callbacks shared with the other bcm54xx PHYs, such as
> bcm54xx_get_stats() and bcm54xx_config_init(), which cast phydev->priv
> to struct bcm54xx_phy_priv and read members like stats and ptp that lie
> past the end of the allocation.

[ ... ]

> Fixes: 5a32fcdb1e68 ("net: phy: broadcom: Add statistics for all Gigabit PHYs")

[Severity: Medium]
Is the reference to bcm54xx_get_stats() accurate? The BCM54616S entry in
broadcom_drivers[] has no .get_stats, .get_sset_count or .get_strings:

	PHY_ID_MATCH_MODEL(PHY_ID_BCM54616S),
	.name		= "Broadcom BCM54616S",
	/* PHY_GBIT_FEATURES */
	.soft_reset     = genphy_soft_reset,
	.config_init	= bcm54xx_config_init,
	.config_aneg	= bcm54616s_config_aneg,
	.config_intr	= bcm_phy_config_intr,
	.handle_interrupt = bcm_phy_handle_interrupt,
	.read_status	= bcm54616s_read_status,
	.probe		= bcm54616s_probe,
	...

None of these callbacks appear to read priv->stats. The out-of-bounds read
seems to come from bcm54xx_config_init() calling bcm54xx_ptp_config_init()
unconditionally:

bcm54xx_config_init()
  bcm54xx_ptp_config_init()
    struct bcm54xx_phy_priv *priv = phydev->priv;
    if (priv->ptp)

Should the Fixes: tag point at 15acf89e1286 ("net: phy: broadcom: Add
Broadcom PTP hooks to bcm-phy-lib") instead? The commit message of
5a32fcdb1e68 says BCM54616S was left out of the statistics support:

    the BCM54616S would require some switching between the coper and fiber
    modes to fetch the appropriate statistics which is not supported yet.

The unconditional priv->ptp read in config_init was added by 15acf89e1286.
Kernels that contain 5a32fcdb1e68 but not 15acf89e1286 do not have the
out-of-bounds read, but the current tag would still pull this patch into
them.

> diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
> index 195b44183ee6f..c7e5e5d277c49 100644
> --- a/drivers/net/phy/broadcom.c
> +++ b/drivers/net/phy/broadcom.c

[ ... ]

> @@ -814,20 +815,19 @@ static int bcm54811_config_aneg(struct phy_device *phydev)
>  	return bcm5481x_config_delay_swap(phydev);
>  }
>  
> -struct bcm54616s_phy_priv {
> -	bool mode_1000bx_en;
> -};
> +static int bcm54xx_phy_probe(struct phy_device *phydev);
>  
>  static int bcm54616s_probe(struct phy_device *phydev)
>  {
> -	struct bcm54616s_phy_priv *priv;
> -	int val;
> +	struct bcm54xx_phy_priv *priv;
> +	int val, ret;
>  
> -	priv = devm_kzalloc_obj(&phydev->mdio.dev, *priv);
> -	if (!priv)
> -		return -ENOMEM;
> +	/* The shared bcm54xx callbacks expect a struct bcm54xx_phy_priv */
> +	ret = bcm54xx_phy_probe(phydev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
bcm54xx_phy_probe() does more than allocate the private struct. It ends
with:

	if (!bcm54xx_phy_can_wakeup(phydev))
		return 0;

	return device_init_wakeup(&phydev->mdio.dev, true);

This means a BCM54616S with a valid PHY interrupt or a "wakeup" GPIO is now
marked wakeup-capable and wakeup-enabled. The BCM54616S entry has no
.get_wol, .set_wol, .suspend or .resume. bcm54xx_set_wakeup_irq() is
therefore never reached, and nothing arms a wake source in hardware.

Does this change how the PHY core handles this PHY? phy_may_wakeup() now
returns device_may_wakeup(), which is true. Before this patch it fell back
to phy_drv_wol_enabled(), which was false without .get_wol. So in
phy_suspend():

	phydev->wol_enabled = phy_may_wakeup(phydev) ||
			      (netdev && netdev->ethtool->wol_enabled);
	/* If the device has WOL enabled, we cannot suspend the PHY */
	if (phydev->wol_enabled && !(phydrv->flags & PHY_ALWAYS_CALL_SUSPEND))
		return -EBUSY;

this now sets wol_enabled and returns -EBUSY where it used to return 0.

phylink_phy_supports_wol() would also report this PHY as WoL-capable. For
MACs with wol_phy_speed_ctrl and no MAC WoL, phylink_phy_pm_speed_ctrl()
becomes true. phylink_suspend() then calls phylink_speed_down() for a PHY
that cannot wake the system. The PM core's wakeup_path propagation could
also keep parent power domains on during system suspend.

The commit message only describes the private struct layout. Is the wakeup
setup meant to apply to BCM54616S as well?

>  
> -	phydev->priv = priv;
> +	priv = phydev->priv;
>  
>  	val = bcm_phy_read_shadow(phydev, BCM54XX_SHD_MODE);
>  	if (val < 0)

[Severity: Medium]
Can this leak the wakeup source registered by bcm54xx_phy_probe()?
device_init_wakeup(&phydev->mdio.dev, true) is not devm-managed. After it
succeeds, bcm54616s_probe() can still fail here, and again on the second
shadow read:

		val = bcm_phy_read_shadow(phydev, BCM54616S_SHD_100FX_CTRL);
		if (val < 0)
			return val;

With "net: phy: broadcom: Propagate shadow register read errors" from
earlier in this series, both reads return the MDIO error. Neither path
calls device_init_wakeup(dev, false). The BCM54616S entry has no .remove,
and device_unbind_cleanup() does not touch the wakeup state.

On the next probe of the same device (sysfs bind, module reload, or a
deferred retry), device_wakeup_attach() finds the old source:

	if (dev->power.wakeup) {
		spin_unlock_irq(&dev->power.lock);
		return -EEXIST;
	}

bcm54xx_phy_probe() then returns -EEXIST, so the PHY cannot probe again
until reboot. device_may_wakeup() also stays true while no driver is bound.

The same leak applies to later error paths in phy_probe() and to
unbind/rebind. Other bcm54xx entries already have that problem, but this
change newly exposes BCM54616S to it.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217173525.2300801-1-florian.fainelli%40broadcom.com
