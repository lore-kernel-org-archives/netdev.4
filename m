Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000781;
	b=SCqic2IVo9K6fNm74DfmevWOAzTSxHospdKbx0xJGAhlWwV075X6z1X4ZwxeOJIPcAZI
	 oE0kRqzSxxtLACUbSAHtzAaW5+rVAaqWnZTOarXaYSqJS4Fpo20jHvExHYHPohMEnGT9x
	 RojD3SoGThXTgFYkBzi2XrCcqNkyv8f+1PoVTPW0PNKmcf4yVzIr+OWFB/Uq+sujD+HAT
	 lFGhpSBu3ZqbABzRd1w/hXofdUjhg4Z+6ORYxn3zFWwSgI47Wu8x1e3h6xFxJpBdKNG5B
	 2w6SSsey1353pyMxQaxr302k1iRLySRIdzNgbvi14aXtXYIznFjgZIoVmb8ReY423FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000781;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7XTJeG3MohZqFFIq0C/Ub9L2H/upXBki3SRae3TMbzg=;
	b=cVeiGZPgy71ZULPRONYrnudAUw+qift4acbDQALdS7G9OMLx7Dk8qzA5bZVshwUpof8m
	 w7SpNHWm21rb8byoI2nTS0WelZ3MdXtnEDemv/L1ZTlpZCnNWXjLOEcdVQrgDlLyC6yF0
	 mTiPWbmi6qvo6CKy3mGQavC0bLXAxJBdKzHXQAXqBBq+Wu1az2Vi5WbvLM1Qlfu0NJgGm
	 8I776JJCPTgYoCkru9VD5VoxhVBcNhYUK/soFJuLkmF6WnQT6hL0DM47ohBYz7TnOGQHp
	 IM/Al02ezmQjtSQ2swLRjHnH3QoDL0HtR/TO8Xi5tvFfkqfN7qSCUYxlPmVSlrRlmSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgeGelOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29250606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgeGelOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226361F000D9;
	Wed, 23 Dec 2026 04:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000780;
	bh=7XTJeG3MohZqFFIq0C/Ub9L2H/upXBki3SRae3TMbzg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TgeGelOnGsjbkYOnGF7TE6DQ7Mf71TFuKlyj6J+rbjLcq1zJXbBqJLKNjiObOQWvX
	 vHU6WaoorjpEkKHzLijYboiux5/iRSXyJgfFFybySus5XrLY0hfAppIn+O3V92p0vs
	 22dzSmwJx+V6+ooe6M/X/sCgsf714nO7+KHEQq0vx1NxgWezWOlx0ZWgKsErklG/Uf
	 VH+zgbH4IsoPDu/C9NBfmP+FNuY6Y6cJHUq5rU9HANazmQ7QErcrvpRWNCH4Np78UZ
	 Q3/WIjRr6rSGz8tTzVb6+vSJRKSxoqDFq4xHUTKOW7lkPzNEgrQzIzHxcBWuqmVQNi
	 oveBeyzpLETOw==
Subject: Re: [PATCH net v2] net: phy: air_en8811h: keep CKO state per PHY
 across MCU restart
From: netdev-bot+sashiko@kernel.org
To: czaja52@gmail.com
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, lucienzx159@gmail.com, bjorn@mork.no
Date: Wed, 23 Dec 2026 04:39:39 +0000
Message-ID: <179800077964.179043.4856325321946133731@kernel.org>
In-Reply-To: <20261219-en8811h-cko-v2-1-0f43d974d4d8@gmail.com>
References: <20261219-en8811h-cko-v2-1-0f43d974d4d8@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A concurrent clk_enable() on the CKO clock can be lost because
  of a check-then-act race in the new config_init code.
- [Low] The new comment "Start from the state the bootloader left CKO
  in." in an8811hb_clk_provider_setup() and en8811h_clk_provider_setup()…
- [Low] In an8811hb_clk_provider_setup() (line 961) and
  en8811h_clk_provider_setup() (line 1054), the new assignment…
- [Low] In en8811h_config_init() (line 1348) and an8811hb_config_init()
  (line 1308), CKO is gated again after the MCU restart by calling the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch now
  makes these callbacks the only place CKO state is tracked.

--

net: phy: air_en8811h: keep CKO state per PHY across MCU restart

This commit removes the system-wide clk_save_context() and
clk_restore_context() calls from the PHY suspend and resume callbacks. It
also drops the save_context and restore_context clk ops. The driver now
records the CKO state in the .enable and .disable ops, reads the initial
value from the hardware when the clock is registered, and gates CKO again
in .config_init() after the MCU restart when it should be off.

> diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
> index 81aa9df08deec..84d5612490983 100644
> --- a/drivers/net/phy/air_en8811h.c
> +++ b/drivers/net/phy/air_en8811h.c

[ ... ]

> @@ -894,10 +893,17 @@ static int an8811hb_clk_enable(struct clk_hw *hw)
>  {
>  	struct en8811h_priv *priv = clk_hw_to_en8811h_priv(hw);
>  	struct phy_device *phydev = priv->phydev;
> +	int ret;
> +
> +	ret = air_phy_buckpbus_reg_modify(phydev, AN8811HB_CLK_DRV,
> +					  AN8811HB_CLK_DRV_CKO_MASK,
> +					  AN8811HB_CLK_DRV_CKO_MASK);
> +	if (ret < 0)
> +		return ret;
>  
> -	return air_phy_buckpbus_reg_modify(phydev, AN8811HB_CLK_DRV,
> -					   AN8811HB_CLK_DRV_CKO_MASK,
> -					   AN8811HB_CLK_DRV_CKO_MASK);
> +	WRITE_ONCE(priv->cko_is_enabled, 1);
> +
> +	return 0;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but this patch makes these
callbacks the only place the CKO state is tracked. Can they sleep in the
context they are called from?

an8811hb_clk_enable() and en8811h_clk_enable() both reach the MDIO bus
mutex. So do the matching .disable and .is_enabled ops:

air_phy_buckpbus_reg_modify()
  phy_select_page()
    phy_save_page()
      phy_lock_mdio_bus()    <- mutex, then MDIO I/O

The clock framework calls these ops with enable_lock held, which is a
spinlock taken with IRQs disabled:

drivers/clk/clk.c:clk_core_enable() {
    lockdep_assert_held(&enable_lock);
    ...
    if (core->ops->enable)
        ret = core->ops->enable(core->hw);
    ...
}

clk_core_disable() runs under the same lock. clk_disable_unused_subtree()
also calls .is_enabled and then .disable between clk_enable_lock() and
clk_enable_unlock().

include/linux/clk-provider.h documents .enable, .disable and .is_enabled
as callbacks that must not sleep. Should these MDIO-backed gates be
implemented as .prepare, .unprepare and .is_prepared instead? Those run
under the prepare_lock mutex.

[ ... ]

> @@ -967,6 +957,9 @@ static int an8811hb_clk_provider_setup(struct device *dev, struct clk_hw *hw)
>  	init.num_parents = 0;
>  	hw->init = &init;
>  
> +	/* Start from the state the bootloader left CKO in. */
> +	priv->cko_is_enabled = an8811hb_clk_is_enabled(hw) != 0;
> +

[Severity: Low]
Is this comment accurate? By the time an8811hb_clk_provider_setup() runs,
an8811hb_probe() has already loaded the firmware and started the MCU:

an8811hb_probe() {
    ...
    ret = an8811hb_load_firmware(phydev);
    ...
    /* mcu has just restarted after firmware load */
    priv->mcu_needs_restart = false;
    ...
    ret = an8811hb_clk_provider_setup(&phydev->mdio.dev, &priv->hw);
    ...
}

an8811hb_load_firmware() runs an8811hb_mcu_assert(),
an8811hb_mcu_deassert(), EN8811H_FW_CTRL_1_START, the firmware download
and en8811h_wait_mcu_ready(). en8811h_probe() follows the same order:
en8811h_load_firmware() runs before en8811h_clk_provider_setup().

The new comment in .config_init() says that restarting the MCU turns CKO
back on. If that is true, this reads the firmware default after the
restart, not the bootloader state. In practice cko_is_enabled will almost
always start at 1, and a bootloader that left CKO gated is not honoured.

Leaving CKO on by default seems fine, and it matches the behaviour before
6b9c9def95cb. Could the comment in both provider setup functions be
changed to describe what is actually read?

[Severity: Low]
Should a failed read be handled here? When air_phy_buckpbus_reg_read()
fails, an8811hb_clk_is_enabled() returns its negative errno. The != 0
conversion turns that into cko_is_enabled = 1, and probe continues.

Other pbus accesses on the probe path propagate their errors and abort
probe, for example the AN8811HB_HWTRAP2 read in an8811hb_probe().
en8811h_clk_provider_setup() has the same conversion.

>  	ret = devm_clk_hw_register(dev, hw);
>  	if (ret)
>  		return ret;

[ ... ]

> @@ -1314,6 +1301,12 @@ static int an8811hb_config_init(struct phy_device *phydev)
>  		priv->mcu_needs_restart = true;
>  	}
>  
> +	/* Restarting the MCU turns CKO back on. Keep it off if the clock
> +	 * framework has disabled it.
> +	 */
> +	if (IS_ENABLED(CONFIG_COMMON_CLK) && !READ_ONCE(priv->cko_is_enabled))
> +		an8811hb_clk_disable(&priv->hw);
> +

[Severity: Medium]
Could a clk_enable() on the CKO clock that runs at the same time as
this check be lost?

an8811hb_config_init() and en8811h_config_init() are called from
phy_init_hw(). Neither holds a lock that the clock framework also takes.
The framework serialises .enable and .disable only with enable_lock. The
MDIO bus mutex covers each read-modify-write on its own, not the
check-then-disable sequence.

Here is one interleaving, starting with CKO disabled
(cko_is_enabled == 0):

CPU0: an8811hb_config_init()
        READ_ONCE(priv->cko_is_enabled) returns 0

CPU1: clk_prepare_enable(), enable_count 0 -> 1
        an8811hb_clk_enable()
          sets AN8811HB_CLK_DRV_CKO_MASK
          WRITE_ONCE(priv->cko_is_enabled, 1)

CPU0: an8811hb_clk_disable()
        WRITE_ONCE(priv->cko_is_enabled, 0)
        clears AN8811HB_CLK_DRV_CKO_MASK

The framework now has enable_count == 1, but CKO is gated in hardware.
Since cko_is_enabled is now 0, every later config_init keeps it gated.

This matches the setup the patch is meant to fix: a second chip is
clocked by CKO, and its driver can enable the clock while a port is
being brought up. Is there anything that serialises these two paths?
en8811h_config_init() has the same sequence.

[ ... ]

> @@ -1348,6 +1341,12 @@ static int en8811h_config_init(struct phy_device *phydev)
>  		priv->mcu_needs_restart = true;
>  	}
>  
> +	/* Restarting the MCU turns CKO back on. Keep it off if the clock
> +	 * framework has disabled it.
> +	 */
> +	if (IS_ENABLED(CONFIG_COMMON_CLK) && !READ_ONCE(priv->cko_is_enabled))
> +		en8811h_clk_disable(&priv->hw);
> +

[Severity: Low]
What happens if this register write fails? en8811h_clk_disable() is a
void clk op, and it drops the return value of
air_phy_buckpbus_reg_modify():

static void en8811h_clk_disable(struct clk_hw *hw)
{
    ...
    WRITE_ONCE(priv->cko_is_enabled, 0);

    air_phy_buckpbus_reg_modify(phydev, EN8811H_CLK_CGM,
                                EN8811H_CLK_CGM_CKO, 0);
}

The MCU restart has just turned CKO on, so if the write fails, CKO keeps
running. config_init can still return 0, and both cko_is_enabled and the
framework's enable_count say the clock is gated.

The other buckpbus accesses in config_init check and return their errors.
Could this path call air_phy_buckpbus_reg_modify() directly, or use a
helper that returns int, instead of reusing the void clk callback?
an8811hb_config_init() has the same pattern.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-en8811h-cko-v2-1-0f43d974d4d8%40gmail.com
