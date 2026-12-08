Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748842;
	b=0uGZB1GMUfdHygKXlvbIp0+M1TYrZlJLBLQklYAWtfBdM+2M4BI4cHlfx1rM1VjzbmQe
	 vOjpIMetS/E+BxPi48UGC09ZXiEbkPmhkufTSJq1eSu6Jf7RLtoATLhlvLqla6L61ZqwT
	 tXutYEODH1jsLLaIIbiK/q9IChSD2p2RekLCnopAVTsRAMgvuenXtolgoHwUULk6DJFT/
	 WJQurN21SSuvtWDQ1CmzMJDl1BACR7lYaX4XVu1iEcN0MKm6/2DIkSxArVc1aUH/ccgLF
	 ege1oN1dRhHQP68qJ26t4ZuvrE++isvQZ77FxyWpVxeCIxT/NIqko1Max73vF36Gofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748842;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pFkrX17XPvomth01VSfrSF9jCsp/iwb/VP8xRmC+l8g=;
	b=pckYXl10kdWR6jQZAlwZMfq6+VmidCQsbm6HQPP/Zbz/c/TVCbP4Y8dlGRB7aTxyzq2z
	 SgtDdwnEYOJhHw5MfYTPBIDqWsBUW03vxVA92rfkupS/KQsgNRZwKsJCJXZLpACcJ7/4f
	 BJmcOjehQiIoqKwtYTMO7Mu41QQPYyYPpFAP6u7FbdISjwUUT/z49tkOpGIvAHxQMksi5
	 zXd8ZmZKnd+3ZMxN7sJYsCN9hwct96P4Pnf9car5Uv2NPs4XPYOjsOTVzg/2zVrRucm8W
	 Z2S2dWQBriNmrPQcJh2oog9wedIGnVgN8ANb5kG0dmxONCixNmoMYz3gFEg/k7hhqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5TztVB7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ED2606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5TztVB7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18D871F0092B;
	Tue,  8 Dec 2026 16:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748842;
	bh=pFkrX17XPvomth01VSfrSF9jCsp/iwb/VP8xRmC+l8g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P5TztVB7vLLcav+cTqAizLS8gLRwZcCI2oVYmBCE9EemVzAWvjcw6GuJMbM5McfzC
	 YSoBNh12eqnDrwTBeixU9u3+8LFjnvNH1gmlWSbPtX7iWnSFFb1xni6916M6Kuoxuy
	 2hRet3hsdEH6yFv2vInMUmxX1Wh9tx+sCglvrukYy2eSKG3gr5uXpwY+JnCkEM2Nvu
	 USAN28qU6rUra3u5iz2fZKIhe9S/+51RQAvrRMwDqwqyATbEG2DdrKTQHu5CqS96GX
	 Zp/8DZs34BgGGCnIkf+0PrKGIBxB0o4Sk6RO0H/7IPxIa+rAsO3bIf/w+R6hO0LuPo
	 GtBS7GxJSI09A==
Subject: Re: [PATCH net-next] net: phy: bcm7xxx: add BCM47622 GPHY support
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Tue, 08 Dec 2026 16:54:01 +0000
Message-ID: <179674884155.3148.13532702522568636490@kernel.org>
In-Reply-To: <20261207045314.623520-1-hjf3108@gmail.com>
References: <20261207045314.623520-1-hjf3108@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new BCM7XXX_28NM_BCA_GPHY entry in
  drivers/net/phy/bcm7xxx.c uses the shadow-counter statistics path…
- [Medium] BCM7XXX_28NM_BCA_GPHY sets .resume = genphy_resume, which only
  clears BMCR_PDOWN.
- [Low] The comments in bcm63158_config_init() give register names that
  contradict the existing MISC register map for the same (reg, chl)…
- [Low] The comment and function name don't match what the patch
  registers, and the commit message doesn't match either.
- [Low] bcm63158_config_init() runs ten MDIO steps and ignores every
  return value, then returns 0 unconditionally.

--

net: phy: bcm7xxx: add BCM47622 GPHY support

This patch adds support for the internal Gigabit PHY of the BCM47622 /
BCM6755 to the bcm7xxx driver. It adds a new AFE setup routine,
bcm63158_config_init(), and a new BCM7XXX_28NM_BCA_GPHY() driver entry
macro. It also adds PHY_ID_BCM47622 to brcmphy.h.

> diff --git a/drivers/net/phy/bcm7xxx.c b/drivers/net/phy/bcm7xxx.c
> index 44147e4ab294d..202b2c9b34017 100644
> --- a/drivers/net/phy/bcm7xxx.c
> +++ b/drivers/net/phy/bcm7xxx.c
> @@ -140,6 +140,41 @@ static int bcm7xxx_28nm_a0_patch_afe_config_init(struct phy_device *phydev)
>  	return 0;
>  }
>  
> +/* BCA SDK GPHY setup, shared by BCM63158, BCM63178, BCM47622 and BCM6756 */
> +static int bcm63158_config_init(struct phy_device *phydev)

[Severity: Low]
This isn't a bug, but the comment and the function name don't match what
the patch registers. Only PHY_ID_BCM47622 is added to bcm7xxx_driver[]
and bcm7xxx_tbl[]. There are no BCM63158, BCM63178 or BCM6756 IDs in
drivers/net/phy or include/linux/brcmphy.h.

The commit message says "BCM47622 / BCM6755", but this comment says
BCM6756. Is one of them a typo?

BCM47622 is the only user of this function and of the _config_init
parameter of BCM7XXX_28NM_BCA_GPHY(). Should the naming follow BCM47622
instead?

> +{
> +	/* Dummy read, see bcm7xxx_28nm_config_init() */
> +	phy_read(phydev, MII_BMSR);
> +
> +	/* AFE_TX_CONFIG_0, turn off AOF */
> +	bcm_phy_write_misc(phydev, 0x39, 0x1, 0x0000);
> +
> +	/* AFE_TX_CONFIG_1, 1000BT AB symmetry Iq */
> +	bcm_phy_write_misc(phydev, 0x3a, 0x2, 0x0bcc);
> +
> +	/* AFE_TX_IQ_RX_LP, LPF bandwidth */
> +	bcm_phy_write_misc(phydev, 0x39, 0x0, 0x233f);
> +
> +	/* AFE_TEMPSEN_OTHERS, RCAL +6 LSB for 100 instead of 112 Ohm */
> +	bcm_phy_write_misc(phydev, 0x3b, 0x0, 0xad40);

[Severity: Low]
Are these register names right? They don't match the existing MISC
register map for the same (reg, chl) pairs. drivers/net/phy/bcm-phy-lib.h
has:

#define AFE_TX_CONFIG			MISC_ADDR(0x39, 0)
#define AFE_VDCA_ICTRL_0		MISC_ADDR(0x39, 1)
#define AFE_HPF_TRIM_OTHERS		MISC_ADDR(0x3a, 0)

bcm_cygnus_afe_config() in bcm-cygnus.c uses these names:

  (0x3A, 0x01) AFE_TX_CONFIG_1
  (0x3A, 0x03) AFE TEMPSEN_OTHERS
  (0x3B, 0x00) AFE_FUTURE_RSV

Here, (0x39, 0x1) is labeled AFE_TX_CONFIG_0 and written with 0x0000.
Elsewhere in the tree that address is the Iq bias control. The
bcm7xxx_28nm_*_afe_config_init() helpers write 0xa7da to AFE_VDCA_ICTRL_0,
and cygnus writes 0xA7C8 there.

The other names conflict too:

  (0x39, 0x0) is labeled AFE_TX_IQ_RX_LP
  (0x3a, 0x2) is labeled AFE_TX_CONFIG_1
  (0x3b, 0x0) is labeled AFE_TEMPSEN_OTHERS

If the BCA GPHY uses a different AFE layout, could that be noted here? If
it doesn't, do these writes go to the wrong registers?

Could the existing MISC_ADDR() macros also be used here, the way
DSP_TAP10 is used below?

> +
> +	/* DSP_TAP10, master current -4% as RCAL makes R smaller */
> +	bcm_phy_write_misc(phydev, DSP_TAP10, 0x091b);
> +
> +	/* Change rx_on_tune 8 to 0xf */
> +	bcm_phy_write_misc(phydev, 0x21, 0x2, 0x87f6);
> +
> +	/* Change 100Tx EEE bandwidth */
> +	bcm_phy_write_misc(phydev, 0x22, 0x2, 0x017d);
> +
> +	/* Enable ffe zero detection for Vitesse interoperability */
> +	bcm_phy_write_misc(phydev, 0x26, 0x2, 0x0015);
> +
> +	bcm_phy_r_rc_cal_reset(phydev);
> +
> +	return 0;
> +}

[Severity: Low]
Should the return values of bcm_phy_write_misc() be checked here? It
returns a negative errno when the write to MII_BCM54XX_AUX_CTL or to the
expansion register fails. Every result is dropped, and
bcm63158_config_init() always returns 0.

If an MDIO write fails, phy_init_hw() treats the PHY as configured even
though the trims were only partly applied.

bcm_phy_r_rc_cal_reset() returns void. If only its second write (the
deassert) fails, the R_CAL/RC_CAL engine stays in reset and no error is
reported.

The older AFE helpers in this file also ignore these errors, but this
function is new code.

[ ... ]

> @@ -917,7 +952,26 @@ static int bcm7xxx_28nm_probe(struct phy_device *phydev)
>  	.suspend	= bcm7xxx_28nm_suspend,				\
>  }
>  
> +#define BCM7XXX_28NM_BCA_GPHY(_oui, _name, _config_init)		\
> +{									\
> +	.phy_id		= (_oui),					\
> +	.phy_id_mask	= 0xfffffff0,					\
> +	.name		= _name,					\
> +	/* PHY_GBIT_FEATURES */						\
> +	.flags		= PHY_IS_INTERNAL,				\
> +	.soft_reset	= genphy_soft_reset,				\
> +	.config_init	= _config_init,					\
> +	.suspend	= genphy_suspend,				\

[Severity: Medium]
Does this lose the PHY counters across suspend? This entry uses the
shadow counter path:

  .probe     = bcm7xxx_28nm_probe
  .get_stats = bcm7xxx_28nm_get_phy_stats

Every other entry here that uses these stats callbacks sets
.suspend = bcm7xxx_28nm_suspend:

static int bcm7xxx_28nm_suspend(struct phy_device *phydev)
{
	struct bcm7xxx_phy_priv *priv = phydev->priv;

	mutex_lock(&phydev->lock);
	bcm_phy_update_stats_shadow(phydev, priv->stats);
	mutex_unlock(&phydev->lock);

	return genphy_suspend(phydev);
}

genphy_suspend() alone does not save the clear-on-read hardware counters
into priv->stats.

On resume, this path issues BMCR_RESET and clears the counters:

  mdio_bus_phy_resume()->phy_init_hw()->genphy_soft_reset()

bcm_phy_get_stat() only adds the hardware counts into the shadow when the
counters are read. Any counts since the last ethtool --phy-statistics read
would then be lost on each suspend/resume cycle.

Commit 32cd651d14fc ("net: phy: broadcom: Save PHY counters during
suspend") fixed this same problem in this driver.

Could this entry use .suspend = bcm7xxx_28nm_suspend instead? That
function already ends with genphy_suspend().

> +	.resume		= genphy_resume,				\

[Severity: Medium]
Does this need to re-apply the AFE settings on resume? genphy_resume()
only clears BMCR_PDOWN. Every other entry in bcm7xxx_driver[] re-runs its
workaround setup on resume, for example:

static int bcm7xxx_28nm_resume(struct phy_device *phydev)
{
	int ret;

	/* Re-apply workarounds coming out suspend/resume */
	ret = bcm7xxx_28nm_config_init(phydev);
	...
}

bcm7xxx_28nm_ephy_resume() and bcm7xxx_16nm_ephy_resume() do the same.
The 40nm EPHY uses .resume = bcm7xxx_config_init.

On an interface down/up, phy_stop() moves the PHY to PHY_HALTED, and the
state machine calls phy_suspend()->genphy_suspend(). phy_start() then
resumes through __phy_resume()->genphy_resume(). phy_init_hw() is not
called on this path, so bcm63158_config_init() does not run again.

The other 28nm PHYs appear to lose their misc register settings in
power-down. If this GPHY does too, would these settings be back at their
power-on defaults after ifdown/ifup?

  - AOF off
  - Iq
  - LPF bandwidth
  - RCAL
  - DSP_TAP10
  - rx_on_tune
  - 100TX EEE bandwidth
  - FFE zero detect
  - the R_CAL/RC_CAL reset

> +	.get_sset_count	= bcm_phy_get_sset_count,			\
> +	.get_strings	= bcm_phy_get_strings,				\
> +	.get_stats	= bcm7xxx_28nm_get_phy_stats,			\
> +	.probe		= bcm7xxx_28nm_probe,				\
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207045314.623520-1-hjf3108%40gmail.com
