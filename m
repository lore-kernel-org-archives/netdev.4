Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932256;
	b=AA0unUfJe6CMaiFw13EDHjiaR6hSAndgzEYszB0J8X9G32UlyD7VNJWOxpSDVM1Nsg4A
	 r0dmC7iLSltdJnhflr+carmt6lkfXfOPMSGLZ5FA/kYgZ9wtCdpADBoePF3NRUSlIvzOb
	 NV2kPACPczM+du6/C1CKRz3nwv+XPrPGQxfCrVyh0FiF5JVArKRWqZB9ctzIe/lJtJFyv
	 lzaIuLjzzPWBHRlLGo4nVLFP4pcGbPUbDu+NHkctscD+HD8l2ytM37lTNLNH2d1we8V1L
	 7C4ABY3GSfFXw3t/ydPh8NpDE9Urb0IcVLDymursBtcd4C12Z5iW8LP6nb6FncVC4iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932256;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pGGRsJvuCf//yoGYfqQHMgkNN71nwXNBrBvKTliEKIA=;
	b=Y+i/BCZhDXGjAtYeMQaz6lNNZUTCPeUl6q5CqcQFjaR7HZhnw1hvDikqMLHlWEwqJtL2
	 ICYU4gTMjx/5Eve9ztlF/jFldiA3rhP/whiqV5u6L+hn+o6oM449BAGKqZ1OAXpsx6mPO
	 Zf17UX6ckO+4+LEryS25rT5Bsp3KC9jfLZ77vL26haSHti3RIMiTNCsvy6UtSWtwUSJ1y
	 ufZWlRalqyglNTYKOwRUiJNfGk2u1PrlMR2zEpdIee4vHcs0b53otuuq0DRjUyCJYQwSg
	 r12LlPxoQwf5hIn8brKwVv2m+cTR6ydq1pV0RSqlX1Z6y0F9angWnU+ZiiUfHgpth3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEi3tfb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA0A606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEi3tfb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F63F1F00936;
	Thu, 10 Dec 2026 19:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932256;
	bh=pGGRsJvuCf//yoGYfqQHMgkNN71nwXNBrBvKTliEKIA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OEi3tfb1YpgYdhIZDvTihs9ibz4lf78HCRV5h0da1T/9Yn1wOuiWWNUtVu/LRLOEc
	 udsN8cZkp+dkm+qsIbM7aYqnjxMcWy8vIB7Wk9f2Awv4DnejqD3Jn7MHnAl0XWVATq
	 aDUoNr9gt4T+ku4bmM6wdM0PkkAtXwf63nW5FdSE3TzLUnOr8aejaBgtFRY3M19SDX
	 4knrZ9LyvW/59aYqvZOZv/uMV85nsDV1lbsYmCCo2fNP2J122tpdrBUDe13VKBLw35
	 kNPd8iAHBDxmTUvjqCR6K3jTonkNJzoo374pUZ21J7ddq3SWGzspVj8qXpvgJD9qW6
	 9BxzbPI8V5B7A==
Subject: Re: [PATCH net-next v5 1/5] net: phy: microchip_t1s: fix collision
 detection on PLCA status change
From: netdev-bot+sashiko@kernel.org
To: parthiban.veerasooran@microchip.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, UNGLinuxDriver@microchip.com
Date: Thu, 10 Dec 2026 19:50:55 +0000
Message-ID: <179693225506.3148.18148774588210192363@kernel.org>
In-Reply-To: <20261207074817.735437-2-parthiban.veerasooran@microchip.com>
References: <20261207074817.735437-2-parthiban.veerasooran@microchip.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] LAN867X Rev.D0 change in this patch that is undone later in
  the series.
- [Medium] Possible interrupt storm on PHYs that now run in interrupt
  mode.
- [Medium] net: phy: microchip_t1s: phy_id check in lan86xx_read_status()
  breaks on C45
- [Low] The tri-state fix also silently fixes a separate, user-visible
  Rev.D0 link-status bug that the commit message does not mention.
- [Low] The commit message wording about which silicon is excluded is
  ambiguous.

--

net: phy: microchip_t1s: fix collision detection on PLCA status change

This patch makes the collision detector enable bit (CDEN) in
COL_DET_CTRL0 follow the actual PLCA or CSMA/CD operating mode. It does
this through a PSTC interrupt handler and a read_status() based resync,
both of which check the PRSCTL1 fallback bit. It also treats
plca_cfg->enabled as tri-state in lan86xx_plca_set_cfg().

> Wired to LAN867X Rev.C1, C2 and LAN865X Rev.B0/B1. Rev.B1 is
> unsupported/undocumented silicon and stays out of scope. Rev.D0 is
> handled separately (follow-on patch).

[Severity: Low]
This isn't a bug, but is "Rev.B1" here meant to be LAN867X Rev.B1?

It directly follows "LAN865X Rev.B0/B1", so it reads as if LAN865X Rev.B1
were excluded. The code only excludes PHY_ID_LAN867X_REVB1 in
lan86xx_read_status(). The PHY_ID_LAN865X_REVB entry does get probe,
config_intr and handle_interrupt.

Could this say "LAN867X Rev.B1" explicitly?

> diff --git a/drivers/net/phy/microchip_t1s.c b/drivers/net/phy/microchip_t1s.c
> index 73c23d311d72a..e0ec8b8f69670 100644
> --- a/drivers/net/phy/microchip_t1s.c
> +++ b/drivers/net/phy/microchip_t1s.c

[ ... ]

> @@ -444,10 +537,14 @@ static int lan867x_revd0_link_active_selection(struct phy_device *phydev,
>  static int lan86xx_plca_set_cfg(struct phy_device *phydev,
>  				const struct phy_plca_cfg *plca_cfg)
>  {
> +	struct lan86xx_priv *priv = phydev->priv;
>  	int ret;
>  
> -	/* Link status selection must be configured for LAN8670/1/2 Rev.D0 */
> -	if (phydev->phy_id == PHY_ID_LAN867X_REVD0) {
> +	/* Link status selection must be configured for LAN8670/1/2 Rev.D0.
> +	 * Only update link status selection if enabled is explicitly specified
> +	 * (not -1, which means "don't change").
> +	 */
> +	if (phydev->phy_id == PHY_ID_LAN867X_REVD0 && plca_cfg->enabled != -1) {

[Severity: Low]
This change looks correct. It also fixes a separate Rev.D0 link status
bug, which the commit message doesn't mention.

Before this patch, lan867x_revd0_link_active_selection() was called
unconditionally with plca_cfg->enabled. ethnl_set_plca() memsets plca_cfg
to 0xff, so enabled is -1 for a write that only sets node-id or node-cnt.
The bool plca_enabled parameter then turns -1 into true.

As a result, an unrelated ethtool PLCA write switched D0 link status to
follow PLCA_STATUS, and a D0 node running CSMA/CD could report link down.

That behaviour came from commit 07f5765f26c3 ("net: phy: microchip_t1s:
configure link status control for LAN867x Rev.D0"). The only Fixes: tag
here is 78341049fbcd. Stable routing isn't affected, because every tree
that has 07f5765f26c3 also has 78341049fbcd.

Could the commit message mention the D0 link status fix and add a Fixes:
tag for 07f5765f26c3? Alternatively, this hunk could go in its own patch.

>  		ret = lan867x_revd0_link_active_selection(phydev,
>  							  plca_cfg->enabled);
>  		if (ret)
> @@ -458,14 +555,15 @@ static int lan86xx_plca_set_cfg(struct phy_device *phydev,
>  	if (ret)
>  		return ret;
>  
> -	if (plca_cfg->enabled)
> -		return phy_modify_mmd(phydev, MDIO_MMD_VEND2,
> -				      LAN86XX_REG_COL_DET_CTRL0,
> -				      COL_DET_CTRL0_ENABLE_BIT_MASK,
> -				      COL_DET_DISABLE);
> +	if (plca_cfg->enabled != -1) {
> +		mutex_lock(&priv->cden_lock);
> +		ret = lan86xx_update_cden(phydev);

[Severity: Medium]
Is this also reached for LAN867X Rev.D0? The Rev.D0 entry uses
lan86xx_plca_set_cfg() and now gets lan86xx_probe(). There is no variant
check before lan86xx_update_cden().

For D0, CDEN would be set from a single PLCA_STATUS.PST and PRSCTL1
fallback read, taken right after PLCA_CTRL0.EN is written. Before this
patch, enabling PLCA always wrote COL_DET_DISABLE.

At this commit the D0 entry has no read_status, config_intr or
handle_interrupt, so nothing rewrites CDEN later. Take a follower node
that enables PLCA before any BEACONs arrive (PST=0, fallback=1). Would it
keep CDEN enabled after it starts running PLCA?

That also seems to contradict "Rev.D0 is handled separately" in the
commit message.

A later patch in this series, "net: phy: microchip_t1s: fix collision
detection for LAN867X Rev.D0", fixes this. It returns early for
PHY_ID_LAN867X_REVD0 before this CDEN update, and it programs CCMFC with
CDEN=1 in lan867x_revd0_config_init(). So the end of the series is
correct, but D0 regresses at this commit.

Could the D0 early return move into this patch?

> +		mutex_unlock(&priv->cden_lock);
> +		if (ret)
> +			return ret;
> +	}

[ ... ]

> +static int lan86xx_config_intr(struct phy_device *phydev)
> +{
> +	struct lan86xx_priv *priv = phydev->priv;
> +	int ret;
> +
> +	if (phydev->interrupts == PHY_INTERRUPT_ENABLED) {

[ ... ]

> +		return lan86xx_set_intr_mask(phydev,
> +					     LAN86XX_STS1_PLCA_STS_CHANGED,
> +					     true);
> +	}

[ ... ]

> +static irqreturn_t lan86xx_handle_interrupt(struct phy_device *phydev)
> +{
> +	struct lan86xx_priv *priv = phydev->priv;
> +	irqreturn_t ret_irq = IRQ_NONE;
> +	int sts1, ret;
> +
> +	/* Reading the status register clears the latched event bits. */
> +	sts1 = lan86xx_read_clear_sts1(phydev);
> +	if (sts1 < 0) {
> +		phy_error(phydev);
> +		return IRQ_NONE;
> +	}
> +
> +	if (sts1 & LAN86XX_STS1_PLCA_STS_CHANGED) {

[ ... ]

> +		ret_irq = IRQ_HANDLED;
> +	}
> +
> +	return ret_irq;
>  }

[Severity: Medium]
Can this cause an interrupt storm if an STS2 source asserts IRQ_N?

With config_intr and handle_interrupt set, phy_drv_supports_irq() now
returns true. LAN867X Rev.C1/C2 and LAN865X therefore use interrupt mode
whenever an IRQ is described. Before this patch, phy_probe() forced
PHY_POLL.

lan86xx_config_intr() only unmasks IMSK1.PSTC. It never programs IMSK2 or
the other IMSK1 bits, so they stay at their reset defaults.
lan86xx_handle_interrupt() only reads and clears STS1, and it returns
IRQ_NONE unless STS1.PSTC is set.

The driver already relies on STS2 bit 11 latching reset completion, in
lan867x_check_reset_complete(). RESETC or another STS2 source may be able
to assert IRQ_N, either because IMSK2 leaves it unmasked by default or
because it can't be masked. One example is an unexpected runtime reset.
In that case, nothing in the interrupt path would clear the source.

phy_request_interrupt() requests the IRQ like this:

	err = request_threaded_irq(phydev->irq, NULL, phy_interrupt,
				   IRQF_ONESHOT | IRQF_SHARED,
				   phydev_name(phydev), phydev);

phy_interrupt() then passes the driver's IRQ_NONE back. A level source
that is never acknowledged would keep firing until the IRQ core disables
the line ("nobody cared").

read_status() isn't polled in interrupt mode, so CDEN tracking would then
stop without any warning. Other devices on a shared line would also be
affected.

This depends on silicon behaviour that isn't visible in the driver, and
the same pattern is still there at the end of the series. Would it help
to mask all IMSK2 sources in lan86xx_config_intr(), or to read and clear
STS2 in lan86xx_handle_interrupt()?

[ ... ]

> @@ -503,7 +604,114 @@ static int lan86xx_read_status(struct phy_device *phydev)
>  	phydev->speed = SPEED_10;
>  	phydev->autoneg = AUTONEG_DISABLE;
>  
> -	return 0;
> +	/* LAN867X Rev.B1 is unsupported/undocumented silicon (absent from the
> +	 * current AN1699 and datasheet) and is kept out of scope for the CDEN
> +	 * tracking below.
> +	 */
> +	if (phydev->phy_id == PHY_ID_LAN867X_REVB1)
> +		return 0;
> +
> +	/* When no PHY interrupt is available, phylib polls read_status().
> +	 * Use the PLCA status from that poll to resync CDEN.
> +	 */
> +	priv = phydev->priv;
> +	mutex_lock(&priv->cden_lock);
> +	ret = lan86xx_update_cden(phydev);
> +	mutex_unlock(&priv->cden_lock);
> +	return ret;
> +}
> +
> +/* Read LAN86XX_REG_STS1, which clears the latched status bits on read. */
> +static int lan86xx_read_clear_sts1(struct phy_device *phydev)
> +{
> +	return phy_read_mmd(phydev, MDIO_MMD_VEND2, LAN86XX_REG_STS1);
> +}
> +
> +/* Mask (mask bit = 1) or unmask (mask bit = 0) the given STS1 bits in
> + * IMSK1.
> + */
> +static int lan86xx_set_intr_mask(struct phy_device *phydev, u16 mask,
> +				 bool enable)
> +{
> +	if (enable) {
> +		/* A mask bit of 0 enables the corresponding interrupt. */
> +		return phy_clear_bits_mmd(phydev, MDIO_MMD_VEND2,
> +					  LAN86XX_REG_IMSK1, mask);
> +	}
> +
> +	return phy_set_bits_mmd(phydev, MDIO_MMD_VEND2, LAN86XX_REG_IMSK1,
> +				mask);
> +}
> +
> +static int lan86xx_config_intr(struct phy_device *phydev)
> +{
> +	struct lan86xx_priv *priv = phydev->priv;
> +	int ret;
> +
> +	if (phydev->interrupts == PHY_INTERRUPT_ENABLED) {
> +		/* Read to clear any pending status before enabling. */
> +		ret = lan86xx_read_clear_sts1(phydev);
> +		if (ret < 0)
> +			return ret;
> +
> +		/* STS1 may have cleared a PSTC event that occurred while the
> +		 * interrupt was masked, so synchronize CDEN with the current
> +		 * PLCA state before enabling PSTC.
> +		 */
> +		mutex_lock(&priv->cden_lock);
> +		ret = lan86xx_update_cden(phydev);
> +		mutex_unlock(&priv->cden_lock);
> +		if (ret)
> +			return ret;
> +
> +		return lan86xx_set_intr_mask(phydev,
> +					     LAN86XX_STS1_PLCA_STS_CHANGED,
> +					     true);
> +	}
> +
> +	ret = lan86xx_set_intr_mask(phydev, LAN86XX_STS1_PLCA_STS_CHANGED,
> +				    false);
> +	if (ret)
> +		return ret;
> +
> +	/* Read to clear any pending status after disabling. */
> +	ret = lan86xx_read_clear_sts1(phydev);
> +	return ret < 0 ? ret : 0;
> +}
> +
> +static irqreturn_t lan86xx_handle_interrupt(struct phy_device *phydev)
> +{
> +	struct lan86xx_priv *priv = phydev->priv;
> +	irqreturn_t ret_irq = IRQ_NONE;
> +	int sts1, ret;
> +
> +	/* Reading the status register clears the latched event bits. */
> +	sts1 = lan86xx_read_clear_sts1(phydev);
> +	if (sts1 < 0) {
> +		phy_error(phydev);
> +		return IRQ_NONE;
> +	}
> +
> +	if (sts1 & LAN86XX_STS1_PLCA_STS_CHANGED) {
> +		/* AN1760/AN1699: disable collision detection while actually
> +		 * operating in PLCA mode; re-enable it only once actually
> +		 * operating in CSMA/CD (see lan86xx_update_cden()).
> +		 *
> +		 * https://www.microchip.com/en-us/application-notes/an1760
> +		 * https://www.microchip.com/en-us/application-notes/an1699
> +		 */
> +		mutex_lock(&priv->cden_lock);
> +		ret = lan86xx_update_cden(phydev);
> +		mutex_unlock(&priv->cden_lock);
> +		if (ret < 0) {
> +			phy_error(phydev);
> +			return IRQ_NONE;
> +		}
> +
> +		ret_irq = IRQ_HANDLED;
> +	}
> +
> +	return ret_irq;
>  }
>  
>  static struct phy_driver microchip_t1s_driver[] = {

[Severity: Medium]
Can this dereference a NULL phydev->priv on LAN867X Rev.B1?

The Rev.B1 entry in microchip_t1s_driver[] has no .probe, so
phydev->priv stays NULL for it. It still shares
lan86xx_read_status(). The only thing that keeps it away from
mutex_lock(&priv->cden_lock) is the phydev->phy_id comparison.

phydev->phy_id is only filled in by Clause 22 probing. Sometimes the
PHY is created through get_phy_device(bus, addr, true). That happens
for a DT node with compatible "ethernet-phy-ieee802.3-c45" in
fwnode_mdiobus_register_phy(), or on a C45-only bus. In that case
phy_id stays 0, and the driver binds through
genphy_match_phy_device(), which matches c45_ids.device_ids[] against
PHY_ID_LAN867X_REVB1.

The check here is then false and priv is NULL. The first phylib poll
of read_status() would oops.

I can't tell from the driver whether Rev.B1 silicon actually answers
C45 ID reads. Even so, the NULL guard shouldn't depend on how the PHY
was enumerated.

lan86xx_plca_set_cfg() uses the same phydev->phy_id pattern for
PHY_ID_LAN867X_REVD0, and so does the later Rev.D0 patch in this
series. D0 does get lan86xx_probe(), so it wouldn't crash. Under C45
enumeration, though, its link status selection and the D0 specific
handling would be skipped.

Would it be better to compare phydev->drv->phy_id instead? That is set
from the matched driver entry for both C22 and C45. Alternatively,
Rev.B1 could keep a read_status callback without the CDEN tracking, so
lan86xx_read_status() wouldn't need a variant check at all.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207074817.735437-1-parthiban.veerasooran%40microchip.com
