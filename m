Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932259;
	b=1rWfqdjDDrNrad62Agi41rTSraWHQTtLrB+ZS1zEEoVtWFMO2d/M/ytcmkEnvkxP4y1L
	 ybYmujQJ88L+GlsnHLn0X73tHPZJ541Wgho8H4jNwdm3LCA9IXsj4g3I5OHpjOp6fJeC6
	 osHjkfDvUMmJzG+t0ciR+mVvJEMy+fDn+/Gt+D4UWh+FABukDIiObRMKb88oHKTZmwtfV
	 mTAZv5sBnjVZkJaq6LpMeDtgDo4RrPOcmr8Qmiqg7ykmc4pyY90yV9kY4j5Kv3pe1tqyN
	 vNjmhSX2Z6au8zXOXp9+lYiPA9FoxTbY55XdLIWi/Tx9LXv8sHxiGslgdgQ+StXjXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932259;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VBtKFZ9gQ1K06cqsUHPamLtYpckwOc4QQ97JbtOo3MI=;
	b=d8YwiR6JES2mePNL2uIAgXripwWOTLut8Dl28hPLbuqpyxepUfey2Ok0Dkeum38k5yj+
	 RNrO20IbmGLvF9TQX0kqqQPnb5h/ElJYiFGPylHTNulx0tGrsAzAYEHZ3KepFOY4rdiGe
	 zgq+yDamAL0ihS/vTAQUQJEFg3k/relFewtdTrth6UmiPnCy3FLh0tWmdsoVQGL6hzkbt
	 DGSVAXuK1gcAG1aS9VSUn0rO35hOSm87mMUhU/Q0y88KvvdpI+jCWhXKBaN5yvc8ZOc4i
	 ZWI21BJR5iZvtiCTw/Lvndy3/KXb5fqrkpZGK+JIMEqrW//7KzRQcoWzNBIja+GuU3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaAda2JC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABC1606A32F
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaAda2JC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0670F1F00936;
	Thu, 10 Dec 2026 19:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932259;
	bh=VBtKFZ9gQ1K06cqsUHPamLtYpckwOc4QQ97JbtOo3MI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jaAda2JCMdKa15yCQbJLzcOJUKrkNiKSHto59nDl9EtK7DXSW2jY27/skjn9FefhC
	 3w+1ydDPBZACrFts5Iqr0DlQmqgEEPInRzGD1fv7CoOO3FdutGZIk8U0qf29j4l4Fo
	 qiBfpFYSdThaRscTpoOTTetnS0DGtUFFHHG+3Ar+Tmagj+JVL2bFH9G7Q8eu/agnJk
	 JwPz2XbAf7TiIYmoO8+HCVIYU6igOHwZDfzPiTZs5dZpbXFeFw92O4WL6U+EDCPWQW
	 mbHOopD3DY9s5JTntI14oTIRlHBNoNERYCuqzPsK/msxGQsnbgqJ6L89dQ+N15xV3t
	 T5qZmDJS9UrXA==
Subject: Re: [PATCH net-next v5 4/5] net: phy: microchip_t1s: fix collision
 detection for LAN867X Rev.D0
From: netdev-bot+sashiko@kernel.org
To: parthiban.veerasooran@microchip.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, UNGLinuxDriver@microchip.com
Date: Thu, 10 Dec 2026 19:50:58 +0000
Message-ID: <179693225853.3148.17129914143239912710@kernel.org>
In-Reply-To: <20261207074817.735437-5-parthiban.veerasooran@microchip.com>
References: <20261207074817.735437-5-parthiban.veerasooran@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, Rev.D0 can run in IRQ mode, and phylib then
  stops polling it.
- [Low] The subject says "fix collision detection for LAN867X Rev.D0",
  but the patch also makes two behaviour changes that have nothing to do…
- [Low] After this patch, two places in microchip_t1s.c give different
  collision policies for the state where PLCA is enabled, no BEACON is…
- [Low] lan867x_revd0_config_intr() changes only bit 13
  (LINK_STS_CHANGED) of IMSK1, using read-modify-write…

--

net: phy: microchip_t1s: fix collision detection for LAN867X Rev.D0

This patch sets the CCMFC field in COL_DET_CTRL0 to the OA default and
forces CDEN on in lan867x_revd0_config_init(). It stops software CDEN
toggling for Rev.D0, and forces the semaphore link source when the PHY
can fall back to CSMA/CD. It also adds IRQ-driven link status handling
for Rev.D0, plus PHY_POLL_CABLE_TEST.

> net: phy: microchip_t1s: fix collision detection for LAN867X Rev.D0

[Severity: Low]

The subject describes a collision detection fix. The patch also makes two
behaviour changes that are not about collisions.

First, it moves Rev.D0 from forced phylib polling to IRQ-driven link
handling. That covers lan867x_revd0_config_intr(),
lan867x_revd0_handle_interrupt(), and PHY_POLL_CABLE_TEST, which is only
needed because of that move.

Second, it changes carrier reporting when PLCA is enabled and PRSCTL1
fallback is on. lan867x_revd0_update_link_selection() now forces the link
up instead of following PLCA_Status. That partly reverses what
07f5765f26c3 set up.

> Fixes: 07f5765f26c3 ("net: phy: microchip_t1s: configure link status control for LAN867x Rev.D0")

The Rev.D0 collision behaviour looks like it comes from e7e756779afa. That
commit wired Rev.D0 to lan86xx_plca_set_cfg(), which turned CDEN off when
PLCA was enabled through ethtool. Rev.D0 had no read_status or IRQ path to
turn it back on.

The body never names that defect. It refers instead to "the delay a
software-driven CDEN toggle had on older revisions".

Should the Fixes: tag point at e7e756779afa? Also, would stable backports
be easier if the IRQ mode and link selection changes were split into
separate patches?

> diff --git a/drivers/net/phy/microchip_t1s.c b/drivers/net/phy/microchip_t1s.c
> index e0ec8b8f69670..0e1031850b329 100644
> --- a/drivers/net/phy/microchip_t1s.c
> +++ b/drivers/net/phy/microchip_t1s.c

[ ... ]

> @@ -545,7 +577,7 @@ static int lan86xx_plca_set_cfg(struct phy_device *phydev,
>  	 * (not -1, which means "don't change").
>  	 */
>  	if (phydev->phy_id == PHY_ID_LAN867X_REVD0 && plca_cfg->enabled != -1) {
> -		ret = lan867x_revd0_link_active_selection(phydev,
> +		ret = lan867x_revd0_update_link_selection(phydev,
>  							  plca_cfg->enabled);
>  		if (ret)
>  			return ret;

[Severity: Medium]

Rev.D0 now has .config_intr and .handle_interrupt. When an IRQ is
described, phylib no longer polls it.

This call rewrites LAN867X_REG_LINK_STATUS_CTRL. It can switch the link
source between the semaphore (forced up) and PLCA_Status, which can change
the BMSR link state without any event on the wire.

Does anything kick the phylib state machine after this change?
phy_ethtool_set_plca_cfg() only calls the driver and then unlocks:

drivers/net/phy/phy.c:phy_ethtool_set_plca_cfg() {
    ...
	ret = phydev->drv->set_plca_cfg(phydev, plca_cfg);

out_drv:
	kfree(curr_plca_cfg);
	mutex_unlock(&phydev->lock);
    ...
}

lan86xx_plca_set_cfg() doesn't call phy_trigger_machine() either.

Here is an example. With PLCA enabled, fallback disabled and no BEACON,
the link source is PLCA_Status and the link is down. Running
"ethtool --set-plca-cfg ... enable off" switches the source to the
semaphore, so the hardware link goes up.

If the PHY doesn't latch STS1.LINK_STS_CHANGED when software changes the
link source, would phylib keep reporting carrier down until some unrelated
hardware event arrives?

Before this patch, Rev.D0 had no .config_intr, so phy_probe() forced
PHY_POLL and the change showed up within one poll interval.
PHY_POLL_CABLE_TEST keeps cable test polling working, but it doesn't seem
to cover this case.

[ ... ]

> @@ -582,6 +620,21 @@ static int lan867x_revd0_config_init(struct phy_device *phydev)
>  			return ret;
>  	}
>  
> +	/* AN1699: Configure CCMFC (Collision Counting and MAC Forwarding
> +	 * Control) to OA default (0x1) so that the hardware autonomously gates
> +	 * collision forwarding to the MAC based on the live PLCA_Status:
> +	 * collisions are neither counted nor forwarded when PLCA_Status is OK,
> +	 * and are counted/forwarded when not OK. This eliminates the need for
> +	 * software-driven CDEN toggling. CDEN defaults to enabled on Rev.D0
> +	 * and remains enabled.
> +	 */
> +	ret = phy_modify_mmd(phydev, MDIO_MMD_VEND2, LAN86XX_REG_COL_DET_CTRL0,
> +			     COL_DET_CTRL0_CCMFC_MASK |
> +			     COL_DET_CTRL0_ENABLE_BIT_MASK,
> +			     COL_DET_CTRL0_CCMFC_OA_DEFAULT | COL_DET_ENABLE);
> +	if (ret)
> +		return ret;

[Severity: Low]

Does this match the rule documented above lan86xx_update_cden() for this
state: PLCA enabled, no BEACON, and PRSCTL1 fallback disabled?

drivers/net/phy/microchip_t1s.c:
 * A missing BEACON (pst == 0) only means the device is running CSMA/CD if
 * autonomous fallback is enabled (PRSCTL1 bit 10); if fallback is disabled,
 * the device stays pinned to PLCA mode regardless of BEACON presence,
 * so collision detection must remain disabled.
 ...
	 * PLCA enabled + no BEACON + no fallback -> CDEN disabled

This hunk forces CDEN to 1. The CCMFC comment says collisions are
counted/forwarded whenever PLCA_Status is not OK, with no dependence on
fallback.

lan86xx_plca_set_cfg() now also returns early for Rev.D0, so the
fallback-aware lan86xx_update_cden() no longer runs for it.

lan867x_revd0_update_link_selection() in the same patch treats fallback
disabled as a distinct pinned-to-PLCA state, but collision forwarding does
not make that distinction.

Is either the CCMFC description or the generic CDEN rule wrong for Rev.D0?
If the generic rule does apply to Rev.D0 silicon, would Rev.D0 now forward
collisions to the MAC in the pinned-PLCA, no-BEACON state?

[ ... ]

> @@ -714,6 +767,48 @@ static irqreturn_t lan86xx_handle_interrupt(struct phy_device *phydev)
>  	return ret_irq;
>  }
>  
> +static int lan867x_revd0_config_intr(struct phy_device *phydev)
> +{
> +	u16 mask = LAN86XX_STS1_LINK_STS_CHANGED;
> +	int sts1, ret;
> +
> +	if (phydev->interrupts == PHY_INTERRUPT_ENABLED) {
> +		/* Read to clear any pending status before enabling. */
> +		sts1 = lan86xx_read_clear_sts1(phydev);
> +		if (sts1 < 0)
> +			return sts1;
> +
> +		return lan86xx_set_intr_mask(phydev, mask, true);
> +	}

[ ... ]

> +static irqreturn_t lan867x_revd0_handle_interrupt(struct phy_device *phydev)
> +{
> +	irqreturn_t ret_irq = IRQ_NONE;
> +	int sts1;
> +
> +	sts1 = lan86xx_read_clear_sts1(phydev);
> +	if (sts1 < 0) {
> +		phy_error(phydev);
> +		return IRQ_NONE;
> +	}
> +
> +	if (sts1 & LAN86XX_STS1_LINK_STS_CHANGED) {
> +		phy_trigger_machine(phydev);
> +		ret_irq = IRQ_HANDLED;
> +	}
> +
> +	return ret_irq;
> +}

[Severity: Low]

lan86xx_set_intr_mask() does a read-modify-write on IMSK1. So
lan867x_revd0_config_intr() changes only bit 13 (LINK_STS_CHANGED), and
every other IMSK1 source keeps whatever value the register already holds.
The disable path also masks only bit 13.

lan867x_revd0_handle_interrupt() then reads STS1, which clears all latched
bits, but it returns IRQ_NONE unless LINK_STS_CHANGED is set.

Suppose another STS1 source is left unmasked by the reset default or by an
earlier boot stage. Would each such event raise the PHY IRQ, have its
status silently dropped, and be counted as unhandled?

Enough of those events could make the spurious interrupt detection disable
the line. That would also stop LINK_STS_CHANGED delivery.

The commit message says CDEN is set explicitly to cope with prior state
such as kexec. Should IMSK1 also be written with a known value here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207074817.735437-1-parthiban.veerasooran%40microchip.com
