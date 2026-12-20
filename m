Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727544;
	b=iJozDl6gOA80Jp76hrG0LmSqfkriRuejoN0u/h9o1yzgtb4j2ssHEDdBmKzFKCNFxnEU
	 F30EAN7zLHlCMQ1Kjp9iK9uuv9068yA/WuM0+PuSPEqvfCjhLtuMt7FBr2B5S4ZaGNpqr
	 QP8yzkqeFTsk3wAOApki2xu9Hk271nfy+e6XaMZ0iBiPL6VsqpuQp2edsucJebvmRLgJM
	 chYdhudSO0Y6HD40wkiOBh5ImxWmTHi1/56oKgkpPgwz1D0wXFru+AXZBJQZOe0fxXQdW
	 RUGiKWRnfkRvQtgAOfsDmlQw0PpjvHKJ3Aj86NPy9Ru2QQjzUoe/78hWLue8fLr9eFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727544;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sYM2jh5CkMUNLqEF54bN2J4MwXwr8ZeD5gaVcC/hGgM=;
	b=o4C+csIZV7JQQB2urN66RCA49Q1YwXMzi+rU8xzEwizVZ1aN150dOQcSfhPs3i3cJ3E3
	 CqIpU9bPG7ioww7oR/ka8HpNZGQ3GHks6fionlppp8KdT9hLOmaAfQMwu4Ji+ImLA5Frd
	 FZO87+vUHJqj/JsdM+hjgqtcLevpu4CAs7010wdd20QLBonKBrfDON+izxNMNfOUBLxY5
	 jYAIUJaKUMjGeH3zWAv+RYQLIEI+BCawxivl6AqKsi4loSVGc1l8wKo8JzcEB14yqk6NG
	 dbcOx55sYkXvFT5RY3R4zU04JCDQdP08FWVSpzj+vWnKb5vJb4pyJjqJbaCBVWdn73w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDKsUFeb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282FD606A336
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDKsUFeb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24EE01F000DB;
	Sun, 20 Dec 2026 00:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727544;
	bh=sYM2jh5CkMUNLqEF54bN2J4MwXwr8ZeD5gaVcC/hGgM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CDKsUFebUbtxP0xBjPbrX98vKcSiiNWdGGTFJQsBubj7HENMxq9i+RxtbcDGTzwCW
	 CHfBAMqB6EGvexQpQmAsl9+S35/tLb7IR+hJiJKcQxuvrQXENU+eBJWtj/lHpsqSCx
	 vHaTnRUvs0bt/Ni6b2Wo4dafSlx+PFLfNGoUK7QD9qaVw/kWIH7nPH9ctJnsgSgNom
	 MdAF47w6bypE64hEZXRREj2q3LikjzftJy7tsJlXWiV/mtY9+NPsiko3hwQ5xOCycG
	 qTZRb5xXme2oCxi+JcZBF0FFJRbTlVQfyZ1IFCnJU9N7hs/S85sl6Q3eYZOhaebleQ
	 CPrymZ37HcjFA==
Subject: Re: [PATCH net-next v5 7/7] net: phy: broadcom: Recover BCM54210E
 from aborted cable tests
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc, jonathan.lemon@gmail.com
Date: Sun, 20 Dec 2026 00:45:42 +0000
Message-ID: <179772754268.3147.9917623666327486540@kernel.org>
In-Reply-To: <20261217173525.2300801-8-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-8-florian.fainelli@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In drivers/net/phy/broadcom.c, bcm54210e_cable_test_reset()
  reads BCM54XX_SHD_LEDS1 and BCM54XX_SHD_LEDS2 before…
- [Medium] The new save/reset/restore sequence for the PHC is not atomic
  with respect to PTP clock operations.
- [Medium] net: phy: unlocked bcm_ptp_stop() races with bcm_ptp_enable()
  on pin_work
- [Medium] net: phy: unlocked mid-reset cable test reset via
  phy_mii_ioctl()
- [Low] This one is speculative.
- [Low] In drivers/net/phy/broadcom.c, bcm54210e_cable_test_reset()
  returns as soon as genphy_soft_reset() returns any negative value.
- [Low] The new chip-wide BMCR soft reset is issued from inside
  bcm54xx_config_init(), through bcm54210e_cable_test_reset().
- [Low] net: phy: broadcom: unlocked read of saved_valid in
  bcm_ptp_save_clock()

--

net: phy: broadcom: Recover BCM54210E from aborted cable tests

This adds a five second timeout to the BCM54210E cable test. When phylib
re-initializes the PHY after an aborted cable test, bcm54xx_config_init()
now resets the PHY. Statistics, LED routing, wake filters and the PTP
clock time and frequency are saved before the reset and restored after
it.

> diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
> index cee52519a877b..526bc7eff68bf 100644
> --- a/drivers/net/phy/bcm-phy-ptp.c
> +++ b/drivers/net/phy/bcm-phy-ptp.c

[ ... ]

> @@ -908,6 +919,59 @@ void bcm_ptp_stop(struct bcm_ptp_private *priv)
>  }
>  EXPORT_SYMBOL_GPL(bcm_ptp_stop);
>  
> +/* A PHY reset clears the NCO, remember the PHC time and frequency so that
> + * bcm_ptp_restore_clock() can put them back. The time is advanced by the
> + * time that elapsed in between, which is good enough for a servo to pick up.
> + */
> +void bcm_ptp_save_clock(struct bcm_ptp_private *priv)
> +{
> +	mutex_lock(&priv->mutex);
> +	priv->saved_pending = true;
> +	priv->saved_valid = !bcm_ptp_framesync_ts(priv->phydev, NULL,
> +						  &priv->saved_ts,
> +						  priv->nse_ctrl);
> +	priv->saved_raw = ktime_get_raw();
> +	mutex_unlock(&priv->mutex);

[Severity: Medium]
Can PTP clock operations race with the reset here?

priv->mutex is dropped right after the snapshot. It is not taken again
until bcm_ptp_restore_clock(). In between, the chip is reset and
re-initialized with only phydev->lock held, and none of the PTP clock ops
take that lock:

bcm54xx_config_init()
  bcm54210e_cable_test_reset()
    bcm_ptp_save_clock()        <- priv->mutex released
    genphy_soft_reset()
      phy_poll_reset()          <- sleeps for at least 50ms
  __bcm54xx_config_init()
    bcm54xx_ptp_config_init()
      bcm_ptp_restore_clock()   <- priv->mutex taken again

A gettimex64 from phc2sys or ptp4l in this window would read the NCO
right after the reset, close to 0, and hand that value to the servo.

A settime64 or adjtime in the same window would either be wiped by the
reset, or reach the hardware and then be overwritten by
bcm_ptp_restore_clock() with saved_ts plus the elapsed time.

Would a clock step from userspace be silently lost in that case? Should
the whole save/reset/restore sequence be excluded against the PTP clock
ops?

> +
> +	if (!priv->saved_valid)
> +		phydev_warn(priv->phydev,
> +			    "Failed to save PHC time, it will restart from 0\n");
> +}
> +EXPORT_SYMBOL_GPL(bcm_ptp_save_clock);
> +
> +/* Must be called after bcm_ptp_config_init() */
> +void bcm_ptp_restore_clock(struct bcm_ptp_private *priv)
> +{
> +	struct timespec64 ts;
> +
> +	mutex_lock(&priv->mutex);
> +	if (priv->saved_pending) {
> +		if (priv->freq)
> +			bcm_ptp_set_freq_locked(priv, priv->freq);
> +
> +		if (priv->saved_valid) {
> +			ts = ns_to_timespec64(timespec64_to_ns(&priv->saved_ts) +
> +					ktime_to_ns(ktime_sub(ktime_get_raw(),
> +							      priv->saved_raw)));
> +			bcm_ptp_settime_locked(priv, &ts);

[Severity: Low]
bcm_ptp_save_clock() reads priv->saved_valid after dropping
priv->mutex. bcm_ptp_restore_clock() and bcm_ptp_discard_clock() both
clear that field with priv->mutex held.

The comment above bcm54210e_cable_test_reset() notes that a BMCR_RESET
write through phy_mii_ioctl() can reach bcm54xx_config_init() without
phydev->lock. A second config_init() can reach
bcm_ptp_discard_clock() or bcm_ptp_restore_clock() between the
mutex_unlock() and the test here. That is a data race on
priv->saved_valid that KCSAN would report. It would also print this
message even though bcm_ptp_framesync_ts() succeeded:

    Failed to save PHC time, it will restart from 0

This only affects a log message. Could the result of
bcm_ptp_framesync_ts() be kept in a local variable and tested after
the unlock instead?

[Severity: Low]
This one is speculative, but can the time load undo the frequency restore
here?

bcm_ptp_set_freq_locked() sets FREQ_MDIO_SEL in NCO_TIME_2_CTRL and fires
a framesync with FREQ_LOAD:

    bcm_phy_write_exp(priv->phydev, NCO_TIME_2_CTRL, FREQ_MDIO_SEL);

bcm_ptp_settime_locked() then writes the same register without that bit
and fires a second framesync:

    bcm_phy_write_exp(phydev, NCO_TIME_2_CTRL, (ns >> 36) & 0xfff);

bcm_ptp_config_init() has just set SHADOW_CTRL so that FREQ_LOAD is
always allowed on framesync. If the hardware reads the frequency select
again on the second framesync, the PHC would run at the reset default
rate until the next adjfine.

This depends on NSE behaviour that is not documented. Would loading the
time first and the frequency last avoid the question?

> +		}
> +	}
> +	priv->saved_pending = false;
> +	priv->saved_valid = false;
> +	mutex_unlock(&priv->mutex);
> +}
> +EXPORT_SYMBOL_GPL(bcm_ptp_restore_clock);

[ ... ]

> diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
> index 022041fe4f923..0d53ab5da8b01 100644
> --- a/drivers/net/phy/broadcom.c
> +++ b/drivers/net/phy/broadcom.c

[ ... ]

> @@ -466,7 +471,93 @@ static int bcm54811_config_init(struct phy_device *phydev)
>  	return bcm5481x_set_brrmode(phydev, priv->brr_mode);
>  }
>  
> -static int bcm54xx_config_init(struct phy_device *phydev)
> +/* Reset the PHY to stop an ECD run that did not complete, the engine cannot be
> + * stopped otherwise. This is best effort: the caller goes on to re-initialize
> + * the PHY regardless, so failures are only logged and never skip config_init().
> + *
> + * Called from the cable test abort path with phydev->lock held. A raw
> + * BMCR_RESET write through phy_mii_ioctl() while a cable test is running can
> + * get here without it, phylib does not serialize that.
> + */
> +static void bcm54210e_cable_test_reset(struct phy_device *phydev)
> +{

[ ... ]

> +	ret = genphy_soft_reset(phydev);
> +	if (ret < 0) {
> +		phydev_err(phydev, "Failed to reset PHY after cable test: %d\n",
> +			   ret);
> +		return;
> +	}

[Severity: Low]
Should every error from genphy_soft_reset() skip the LED and WoL restore?

genphy_soft_reset() can fail after BMCR_RESET has already been written:

drivers/net/phy/phy_device.c:genphy_soft_reset() {
    ...
	ret = phy_modify(phydev, MII_BMCR, BMCR_ISOLATE, res);
    ...
	ret = phy_poll_reset(phydev);
	if (ret)
		return ret;

	/* BMCR may be reset to defaults */
	if (phydev->autoneg == AUTONEG_DISABLE)
		ret = genphy_setup_forced(phydev);
    ...
}

The chip registers may already be cleared if phy_poll_reset() times out,
or if genphy_setup_forced() fails after the reset completed. The saved
wake filters and WOL_EN are then dropped, and __bcm54xx_config_init()
does not program them again.

Would WoL then stay disabled in the PHY while the host IRQ wake set up
by bcm54xx_phy_set_wol() (priv->wake_irq_enabled) stays armed? No reset
has happened only when the phy_modify() write itself fails.

> +
> +	if (led_ctl >= 0)
> +		bcm_phy_write_exp(phydev, BCM54XX_TOP_MISC_LED_CTL, led_ctl);
> +
> +	/* The LED source selectors may have been set through the LED class
> +	 * with bcm_phy_led_brightness_set().
> +	 */
> +	if (leds1 >= 0)
> +		bcm_phy_write_shadow(phydev, BCM54XX_SHD_LEDS1, leds1);

[Severity: Medium]
Is this LEDS1 restore overwritten right away?

bcm54xx_config_init() calls __bcm54xx_config_init() right after this
helper. On any PHY that is not on an SFP module, that function writes
the whole LEDS1 register without a read-modify-write:

drivers/net/phy/broadcom.c:__bcm54xx_config_init() {
    ...
	if (!phy_on_sfp(phydev)) {
		val = BCM54XX_SHD_LEDS1_LED1(BCM_LED_SRC_MULTICOLOR1) |
			BCM54XX_SHD_LEDS1_LED3(BCM_LED_SRC_MULTICOLOR1);
		bcm_phy_write_shadow(phydev, BCM54XX_SHD_LEDS1, val);
    ...
}

bcm_phy_led_brightness_set() keeps LED indices 0 and 1 in LEDS1:

    reg = index >= 2 ? BCM54XX_SHD_LEDS2 : BCM54XX_SHD_LEDS1;

After an aborted cable test, LEDs 0 and 1 would go back to link/activity
while the LED class still reports the brightness that was set. Only
LEDS2 and TOP_MISC_LED_CTL keep their restored values, plus LEDS1 on SFP
setups.

The commit message says:

    preserve the LED routing, including the LED selector shadow registers
    that bcm_phy_led_brightness_set() programs

config_init already rewrote LEDS1 on abort before this patch. Should the
commit message claim be corrected, or should LEDS1 be restored after
__bcm54xx_config_init() has applied its defaults?

> +	if (leds2 >= 0)
> +		bcm_phy_write_shadow(phydev, BCM54XX_SHD_LEDS2, leds2);

[ ... ]

> @@ -568,6 +659,30 @@ static int bcm54xx_config_init(struct phy_device *phydev)
>  	return 0;
>  }
>  
> +static int bcm54xx_config_init(struct phy_device *phydev)
> +{
> +	struct bcm54xx_phy_priv *priv = phydev->priv;
> +	int ret;
> +
> +	/* phylib reinitializes the PHY before leaving PHY_CABLETEST on an
> +	 * abort. Reset the ECD engine before the defaults, including auto
> +	 * power-down, are applied below.
> +	 */
> +	if (phy_id_compare_model(phydev->drv->phy_id, PHY_ID_BCM54210E) &&
> +	    phydev->state == PHY_CABLETEST)
> +		bcm54210e_cable_test_reset(phydev);

[Severity: Medium]
Is it safe to run the reset from the phy_mii_ioctl() path?

The comment above bcm54210e_cable_test_reset() says a BMCR_RESET write
through phy_mii_ioctl() can get here without phydev->lock. That path
also does not wait for the reset it just issued:

drivers/net/phy/phy.c:phy_mii_ioctl() {
    ...
		if (prtad == phydev->mdio.addr &&
		    devad == MII_BMCR &&
		    val & BMCR_RESET)
			return phy_init_hw(phydev);
    ...
}

The BCM54210E has no .soft_reset, so phy_init_hw() reaches
bcm54xx_config_init() without polling that reset. phydev->state is
still PHY_CABLETEST, so bcm54210e_cable_test_reset() runs unlocked
against a chip that is in reset or has just come out of it.

That has a few effects:

- bcm_phy_get_stat() does an unlocked read-modify-write of
  priv->stats[]. This races with phy_ethtool_get_stats() and the
  state machine, and the u64 stores can tear on 32-bit.

- bcm_phy_read_shadow() is a select write followed by a read. A
  concurrent phy_led_set_brightness() or bcm54xx_adjust_rxrefclk()
  can make the saved LEDS1 and LEDS2 values come from the wrong
  shadow register.

- phy_state_machine() can abort the same cable test under
  phydev->lock. It then runs its own save/reset/restore of the WoL,
  LED and PHC state, overlapping with this one.

- The WoL, LED and PHC values are saved after the ioctl already
  wrote BMCR_RESET. They may be the reset defaults rather than what
  was programmed, and a second reset follows.

bcm_ptp_framesync_ts() makes the last point worse. It stores
bcm_phy_read_exp() in a u16 and only tests INTC_FSYNC, which is bit 0.
A 0xffff read, or an odd negative errno, passes that test. saved_valid
then becomes true with a bogus time, and bcm_ptp_restore_clock()
later loads it into the PHC.

The comment documents the missing serialization but does not prevent
these races. Could the reset be limited to the phylib abort path, or
should phy_mii_ioctl() take phydev->lock before it calls
phy_init_hw()?

[Severity: Medium]
Can this race with bcm_ptp_enable()?

bcm54xx_ptp_stop() ends up in bcm_ptp_cancel_func() without
priv->mutex. That function tests and clears priv->pin_active, does a
read-modify-write of priv->nse_ctrl, writes NSE_CTRL and calls
cancel_delayed_work_sync() on priv->pin_work.

bcm_ptp_enable() is reached from PTP_PEROUT_REQUEST and
PTP_EXTTS_REQUEST on /dev/ptpN. It takes only priv->mutex, never
phydev->lock. bcm_ptp_perout_locked() and bcm_ptp_extts_locked() set
priv->pin_active before they initialize the work:

	priv->pin_active = true;
	INIT_DELAYED_WORK(&priv->pin_work, bcm_ptp_perout_work);
	schedule_delayed_work(&priv->pin_work, 0);

priv->pin_work is only initialized there, not in bcm_ptp_init(). On
the first enable, bcm_ptp_cancel_func() can see pin_active set and
call cancel_delayed_work_sync() on a zeroed delayed_work. It can also
run while INIT_DELAYED_WORK() rewrites the same structure.

The reverse order is possible too. This path clears pin_active, then
a concurrent enable skips its own cancel and re-initializes pin_work
while cancel_delayed_work_sync() is still working on it.

Nothing stops a new PEROUT or EXTTS request between
bcm54xx_ptp_stop() and genphy_soft_reset() either. pin_active and
nse_ctrl would then say the pin is active, and pin_work would keep
running against a chip that was just reset.

bcm54xx_suspend() already calls bcm_ptp_stop() without the mutex. This
patch adds a call while the interface is up and PTP users can be
active. Should the stop/save/reset sequence be serialized against
bcm_ptp_enable()? Should pin_work be initialized once in
bcm_ptp_init()?

[Severity: Low]
Does a reset issued from config_init() undo platform fixups?

phy_init_hw() runs ->soft_reset, then the fixups, then ->config_init():

drivers/net/phy/phy_device.c:phy_init_hw() {
    ...
	ret = phy_scan_fixups(phydev);
	if (ret < 0)
		return ret;

	phy_interface_zero(phydev->possible_interfaces);

	if (phydev->drv->config_init) {
		ret = phydev->drv->config_init(phydev);
    ...
}

genphy_soft_reset() in bcm54210e_cable_test_reset() would clear any
register that a phy_register_fixup*() callback wrote for this PHY.
__bcm54xx_config_init() only re-applies the driver's own defaults, so
those registers are never written again.

Would board-specific settings from such a fixup be lost after an aborted
cable test? No in-tree fixup matches PHY_ID_BCM54210E today; the
Broadcom fixup in mach-imx7d targets BCM54220. So this only affects
boards that register their own fixup.

> +
> +	ret = __bcm54xx_config_init(phydev);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217173525.2300801-1-florian.fainelli%40broadcom.com
