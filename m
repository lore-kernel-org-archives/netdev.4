Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830400;
	b=MhsgCFPeUG4zbOjD2Gx5cOEhs3eygDa+VqlyiDK7ZRJ58XU0aMarvrSFs9o1EK4XOjCJ
	 7jwFfTvnWkH25sJ0yoSM5+rvFniWvocvU79kHNObFDuemhmaXaVB9ZGw2ZWWuU3m3DM5m
	 akssI3u3ptwPUZkbRKhOHJ4P87dhUR394gP3buBla1SL8IK1R1Ex+j3efRWDDX31Keaii
	 ArOdHztIlohPbniqxigW3ELKJ673ROLAby4FUGlLdK7QAnQbeYYtBPkOq9t//CpyX8Z11
	 rk/xgnIfR7QcK+saK8I4NtLa0yDlSVEUbjrf1spP6vH6ix0WSad3KBcyLCzEYNHfXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830400;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FEQz0hg2RKE65E/r8pZhKsKLrY42xvXTiOrwzvmHQ7o=;
	b=FMv+xfrhg6Wng6QKjB/Y77KzFaQi5jArV6xto3o3xm3HDE7PcckbuFPqRwydGx7nimPo
	 +d0Xa8Rj9PTap3zDQoyZv/btaI1T9Q5uK41HWh0kJaasSpoXpyZFutc5IyLiIzuAaWX8/
	 oG0BSIU+fSDUEnlkfUwMou4yqExg1NHhhxu2hOrK8s0eWLMyG6Ss4OJYW/9pDCASpOpyr
	 JerjS6HN/C/DU62c/iV/TUlwlLq5uSdAppgesOC6SXkPybs8pL757yOST34Js8aVreUr0
	 +Rx6YNYJshO9jUXqa3kG8tQRgDZ/0qCia9zHvw9TvKoZORaJ2rHv+GaRGfeUTRTQoEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ+AVwAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C05606A32D;
	Wed,  9 Dec 2026 15:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ+AVwAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0C41F0092B;
	Wed,  9 Dec 2026 15:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830399;
	bh=FEQz0hg2RKE65E/r8pZhKsKLrY42xvXTiOrwzvmHQ7o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oQ+AVwANQ81ukyFL6de2kwLda0N7PUrubsJR3gGirYCvtsDw+TnhfA4FLoNI1OBXF
	 SLRASyEZW5x3XIAiUL356khpuvHurA5Qy1VBxHax52I2Drf4AH4PN4o7AZG7JFloEV
	 hawhum3ys8HJUMgDpF1qzLglP14cMQk+eTy1no3uXgTK3lJyh+QNBc/4oyWrpKO/TL
	 DpVGhe3aVBbbhoASm6PhCLU7UAQVop/i9BKDBxfqjo7Y1lTRfTAwEZUi/+e0175CH5
	 bnMxCLfHlXbi4/clsGv20m595/gpvpRS2+xXce3y69tgHa8Po5UobHK7byvHMQyr4d
	 vlI791xz+Ow3Q==
Subject:
 Re: [PATCH net] net: stmmac: keep RXC running for atomic filter updates
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: mohd.anwar@oss.qualcomm.com, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux@armlinux.org.uk,
 rmk+kernel@armlinux.org.uk, jacob.e.keller@intel.com, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Date: Wed, 09 Dec 2026 15:33:18 +0000
Message-ID: <179683039826.3148.1823259277098811385@kernel.org>
In-Reply-To: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, the only write that keeps the PHY's RX clock
  running in LPI is a single clear of MMD 3 PCS Control 1 bit 3.0.10…
- [Low] The Fixes: tag names 4218647d4556 ("net: stmmac: convert to
  phylink managed EEE support"), but that commit did not introduce the…
- [Low] The patch adds a comment in stmmac_phylink_setup() saying RXC is
  now always kept running in LPI because stmmac_set_rx_mode() and the…

--

net: stmmac: keep RXC running for atomic filter updates

With this patch, stmmac_phylink_setup() never sets eee_rx_clk_stop_enable,
so the PHY is never allowed to stop RXC during LPI. The VLAN feature check
that used to gate clock stop is dropped. STMMAC_FLAG_RX_CLK_RUNS_IN_LPI is
removed, and so is its qcs404 setting.

> Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support")

[Severity: Low]
Is this the right commit for the Fixes: tag?

4218647d4556 removed this from stmmac_mac_link_up():

    phy_eee_rx_clock_stop(phy, !(priv->plat->flags &
                                 STMMAC_FLAG_RX_CLK_RUNS_IN_LPI));

and added the equivalent in setup:

    if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI))
        priv->phylink_config.eee_rx_clk_stop_enable = true;

Its own commit message says this makes the phy_eee_rx_clock_stop() call
redundant. So before that commit, PHY RX clock stop in LPI was already
enabled on every platform except qcs404. Older kernels did the same through
phy_init_eee(phy, clk_stop_enable).

The atomic filter and VLAN register write problem in the commit message
seems to predate 4218647d4556. Could backporters read this tag and decide
that trees without 4218647d4556 (6.12, 6.6 and 6.1, for example) are
unaffected?

Those older trees don't have eee_rx_clk_stop_enable, so they would need a
separate backport anyway.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index d32d3e7b1b8c6..4199e3c2d0385 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1418,12 +1418,11 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
>  	/* Stmmac always requires an RX clock for hardware initialization */
>  	config->mac_requires_rxc = true;
>  
> -	/* Disable EEE RX clock stop to ensure VLAN register access works
> -	 * correctly.
> +	/* stmmac_set_rx_mode() and the VLAN filter callbacks run in atomic
> +	 * context and cannot block the PHY RX clock stop, so keep RXC
> +	 * running even in LPI. A platform that has verified its filter
> +	 * programming does not need RXC can re-enable PHY clock stop later.
>  	 */
> -	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> -	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> -		config->eee_rx_clk_stop_enable = true;

[Severity: Low]
The new comment says RXC is kept running because of these atomic callbacks.
Three FIXME comments in the same file still describe the problem as open.
This one sits above stmmac_set_rx_mode():

 *  FIXME: This may need RXC to be running, but it may be called with BH
 *  disabled, which means we can't call phylink_rx_clk_stop*().

The same text also appears above stmmac_vlan_rx_add_vid() and
stmmac_vlan_rx_kill_vid().

Should these be updated or removed so they agree with the new comment in
stmmac_phylink_setup()? Nothing sets eee_rx_clk_stop_enable any more, so
every phylink_rx_clk_stop_block() and phylink_rx_clk_stop_unblock() call in
stmmac is now a no-op as well. A later per-platform opt-in would need an
accurate list of the atomic paths that depend on RXC.

[Severity: Medium]
With eee_rx_clk_stop_enable always false, the only write that keeps RXC
running appears to be the one-time clear of CLKSTOP_EN (MMD 3 PCS Control 1
bit 10). That happens at PHY connect, in phylink_bringup_phy():

    ret = phy_eee_rx_clock_stop(phy,
                                pl->config->eee_rx_clk_stop_enable);

phylink_rx_clk_stop_block() and phylink_rx_clk_stop_unblock() check the same
flag, so they no longer reprogram the PHY:

    if (pl->mac_rx_clk_stop_blocked++ == 0 &&
        pl->mac_supports_eee_ops && pl->phydev &&
        pl->config->eee_rx_clk_stop_enable)
        phy_eee_rx_clock_stop(pl->phydev, false);

What happens if the PHY loses its register state across system suspend?

stmmac sets mac_managed_pm, so mdio_bus_phy_resume() and phy_init_hw() are
skipped. phylink_prepare_resume() only calls phy_resume(). The
stmmac_resume()->phylink_resume()->phylink_start()->phy_start() path does
not rewrite CLKSTOP_EN either.

dwmac-rk is one concrete case. rk_gmac_suspend() cuts PHY power when the
device is not a wakeup source:

    if (!device_may_wakeup(dev))
        rk_gmac_powerdown(bsp_priv);

That path ends in rk_phy_powerdown()->regulator_disable().

Suppose the PHY's power-on default for bit 3.0.10 allows clock stop. Could
RXC then stop in LPI again after resume? If so, stmmac_set_rx_mode() and the
VLAN filter callbacks would be back to programming registers with RXC
stopped. Filter updates could be lost, or VLAN add/del could hit the
"Timeout accessing MAC_VLAN_Tag_Filter" failure from c171e679ee66.

Whether this happens depends on the vendor default for that bit. That is
why phylink writes it explicitly at bringup. Before this patch, platforms
with clock stop enabled had RXC stop allowed anyway. So this is a gap in the
fix rather than a new regression.

>  
>  	/* Set the default transmit clock stop bit based on the platform glue */
>  	priv->tx_lpi_clk_stop = priv->plat->flags &

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98%40oss.qualcomm.com
