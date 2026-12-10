Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932063;
	b=aHsyyoEH8cSmGwx794m2IsQb6J4FJI9oSh+JThycd6l2N7DFuSsNW8Ebxtd9kRB3/B/L
	 BBo8M79VEMPhl8Hs5dAob702TwJ/Gjxj0P5+Mp2La7wPW+moMJXc3ws4X9bm9lcitNf2j
	 QYGHBVMcvJ4fJh8zy4ruZS+YnXBUDGzYtg66GcIiQ/jEG3Ozv3HsmYweZXNL55FcHOS4G
	 7rNFCtwsLWG51JqkvivUTqRUdmi2XkcP00B5PTiZgEpN3EHcQ7RNNFs9pdWelfa2wdPNv
	 bKxU5nynhrT/R9P99B8v8E14JjnoenUiFOOo65hW+o61HrRldtjfcFdMpdmLuS+OWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932063;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FkG/0/vnIzQGKu2m4ee0A+0k8wrUpWjtrSO+IazGL0A=;
	b=E9Sphw52wc6ZAL3vGDMCF4fLf9JMBQs3ZqkCHF7CnooFjt0uGxXakQu/fgbnfkg+0+sP
	 cb/pmUBGRVuWiieckdkXY35DuoG3AXMXxaYoHRT7NLTOpULGNXLBmD753bLmYaBNQQ2a7
	 h6W5+MwlpGXPgL1fBKuUtj2xMGO6pIZXvCXhX83wehtw9QGvxSNVTQLYdhGafZyfa78jZ
	 nj92woG/YeaDlVi7LXgjEX4vl+aySHvH3tg0+xjgjLWKTW6edVWOAOo4glwnJdkeJgSCL
	 VPoJ64rKLeG/orqS25EM5+CFXZVKxVaSUp3jvPwaQg4UQK9FBNo2aEDxUBwtugWnqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/aSssrX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AF0606A330
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/aSssrX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD7B1F0092B;
	Thu, 10 Dec 2026 19:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932062;
	bh=FkG/0/vnIzQGKu2m4ee0A+0k8wrUpWjtrSO+IazGL0A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A/aSssrXS+tQaN2trQKpFUPcYrZjMSn3HEy8nhTJCAXpKVOY0asqrbfUu+VFLImmT
	 kiwUOge4O5RrdbQioPom+q2zkMumo+/u90caJR/GknaOLdKlL8K9gM/7OwUXYJP+4Z
	 VB/EpaIM5JLgnzEakX0pBM1M+pBFkcn7Oymomm4ts4PUVI4dXZ5UWgT+5WHDPjLN9d
	 4mu2cRXZ3P460p0uipXr/XEoN0t3MkRjMo3wqiLMQcX2sTfL2fyFoRlHS9RbHZNkDC
	 ZsjlQFa0+szvM/BxQFqeCGzCxfLd1kgN/tfHVfChG6wDTkGZmWqTzRnZOZFoKMYrqo
	 rrIF/H+XdqQvA==
Subject: Re: [PATCH net-next v3 5/5] net: phy: broadcom: Recover BCM54210E
 from aborted cable tests
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc
Date: Thu, 10 Dec 2026 19:47:41 +0000
Message-ID: <179693206177.3148.642148591086461828@kernel.org>
In-Reply-To: <20261207194640.1454021-6-florian.fainelli@broadcom.com>
References: <20261207194640.1454021-6-florian.fainelli@broadcom.com>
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

Critical: 0 · High: 0 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] BCM54210E: the new soft reset is not serialized against the
  PTP clock.
- [Medium] BCM54210E: the new soft reset does not save or restore the
  1588 NCO frequency and time.
- [Medium] net: phy: broadcom: unlocked bcm54210e_cable_test_reset() via
  phy_mii_ioctl()
- [Medium] net: phy: broadcom: cable test abort reset wipes PTP EXTTS and
  PEROUT config
- [Low] BCM54210E: LED brightness set through the LED class can be lost
  after an aborted cable test.

--

net: phy: broadcom: Recover BCM54210E from aborted cable tests

This patch adds a five second timeout to the BCM54xx cable test status
polling. When a cable test on a BCM54210E is aborted, the PHY is now
soft-reset from bcm54xx_config_init() while it is still in PHY_CABLETEST.
Before the reset, the clear-on-read statistics are flushed, and the LED
control and WoL registers are saved and restored around it.

> diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
> index ea581fc4dbce7..6e6aebffee5ca 100644
> --- a/drivers/net/phy/broadcom.c
> +++ b/drivers/net/phy/broadcom.c

[ ... ]

> @@ -465,10 +469,83 @@ static int bcm54811_config_init(struct phy_device *phydev)
>  	return bcm5481x_set_brrmode(phydev, priv->brr_mode);
>  }
>  
> +/* Reset the PHY to stop an ECD run that did not complete, the engine cannot be
> + * stopped otherwise. This is best effort: the caller goes on to re-initialize
> + * the PHY regardless, so failures are only logged and never skip config_init().
> + *
> + * Called from the cable test abort path with phydev->lock held.
> + */
> +static void bcm54210e_cable_test_reset(struct phy_device *phydev)
> +{

[Severity: Medium]
The comment says this runs with phydev->lock held. However,
bcm54xx_config_init() decides to reset based only on phydev->state, and
not every phy_init_hw() caller holds that lock.

phy_start_cable_test() sets phydev->state = PHY_CABLETEST and then drops
phydev->lock while the test runs. During that window, a SIOCSMIIREG
write of BMCR_RESET to the PHY's address goes through:

phy_mii_ioctl()
  phy_init_hw()
    bcm54xx_config_init()
      bcm54210e_cable_test_reset()

This path holds only RTNL and the netdev instance lock, not
phydev->lock. If the state machine hits the timeout or a status read
error at the same time, phy_abort_cable_test() runs the same function
from phy_state_machine(). That path holds phydev->lock only, so the two
callers do not exclude each other.

Both then call bcm_phy_update_stats_shadow(). bcm_phy_get_stat() does
shadow[i] += val on the u64 counters outside any lock shared by the
two callers. Increments can be lost, and on 32-bit the stores can tear.

The save/reset/restore of BCM54XX_TOP_MISC_LED_CTL, BCM54XX_WOL_MAIN_CTL
and wol_regs[] can also interleave. One side may save post-reset
defaults, then reset again after the other side restored the real
values. That wipes the WoL filters and the LED routing.

Triggering this needs CAP_NET_ADMIN and a MAC driver that routes the
ioctl to phy_mii_ioctl(). phy_mii_ioctl() calling phy_init_hw() without
phydev->lock is not new, but this function now relies on that lock.
How is it meant to be serialized against the abort path in
phy_state_machine()? Would it be more robust to trigger the reset from
the abort path explicitly, rather than inferring it from phydev->state
inside config_init()?

[ ... ]

> +	/* Preserve the programmed wake filters and interrupt routing. The LED
> +	 * routing is preserved regardless of Wake-on-LAN being enabled.
> +	 */
> +	led_ctl = bcm_phy_read_exp(phydev, BCM54XX_TOP_MISC_LED_CTL);

[Severity: Low]
Only BCM54XX_TOP_MISC_LED_CTL is saved and restored here. Can an LED
brightness set through the LED class be lost after an aborted cable test?

The BCM54210E entry uses bcm_phy_led_brightness_set(), which writes the LED
source selectors into the shadow registers:

drivers/net/phy/bcm-phy-lib.c:bcm_phy_led_brightness_set() {
    ...
	reg = index >= 2 ? BCM54XX_SHD_LEDS2 : BCM54XX_SHD_LEDS1;
    ...
	return bcm_phy_write_shadow(phydev, reg, ret);
}

After the reset, bcm54xx_config_init() rewrites BCM54XX_SHD_LEDS1 only when
!phy_on_sfp(phydev). It never rewrites BCM54XX_SHD_LEDS2.

Suppose the BMCR reset puts these selectors back to their defaults. Would
LEDs 2/3 (or 0/1 on an SFP PHY) then stop matching the brightness userspace
set, while led_cdev still reports the old value?

Before this patch, the abort path through phy_init_hw() did not reset the
PHY, so these settings survived. Whether the reset clears the shadow LED
selectors depends on the hardware.

> +
> +	wol_ctl = bcm_phy_read_exp(phydev, BCM54XX_WOL_MAIN_CTL);

[ ... ]

> +	ret = genphy_soft_reset(phydev);

[Severity: Medium]
Is this reset serialized against the PTP clock operations on a BCM54210E
that has a PHC registered?

This path holds only phydev->lock:

phy_state_machine() or phy_stop()
  phy_abort_cable_test()
    phy_init_hw()
      bcm54xx_config_init()
        bcm54210e_cable_test_reset()
          genphy_soft_reset()

genphy_soft_reset() sets BMCR_RESET and then polls in phy_poll_reset().
Afterwards, config_init() rewrites the NSE/TIME_SYNC block through
bcm54xx_ptp_config_init()->bcm_ptp_config_init().

The PTP callbacks in drivers/net/phy/bcm-phy-ptp.c take only
priv->ptp->mutex. These are bcm_ptp_gettimex(), bcm_ptp_settime(),
bcm_ptp_adjtime(), bcm_ptp_adjfine(), bcm_ptp_enable(), and
bcm_ptp_get_tstamp() in the aux worker. For example:

drivers/net/phy/bcm-phy-ptp.c:bcm_ptp_gettimex() {
    ...
	mutex_lock(&priv->mutex);
	err = bcm_ptp_framesync_ts(priv->phydev, sts, ts, priv->nse_ctrl);
	mutex_unlock(&priv->mutex);
    ...
}

bcm_ptp_framesync_ts() writes NSE_CTRL, triggers a framesync, polls
INTR_STATUS and reads HB_REG_0..3.

The reset path neither takes priv->ptp->mutex nor calls bcm_ptp_stop().
Can a userspace PHC call, such as phc2sys reading /dev/ptpN, interleave
with the reset? If so, it could return a bogus timestamp, fail with
-ETIMEDOUT, or lose a settime/adjfine.

The unlocked NSE writes in bcm_ptp_config_init() were already there before
this patch, but the full PHY reset makes the window much larger. How much a
BMCR reset disturbs the 1588 block depends on the hardware.

[Severity: Medium]
Are the 1588 NCO frequency and time preserved across this reset?

Only LED_CTL and the WoL registers are saved here. After the reset, the
only PTP re-initialization is:

drivers/net/phy/broadcom.c:bcm54xx_ptp_config_init() {
    ...
	if (priv->ptp) {
		bcm_ptp_config_init(phydev);
		bcm_ptp_restore_hwtstamp(priv->ptp);
	}
}

bcm_ptp_config_init() writes NSE_CTRL, TIME_SYNC, DPLL_SELECT,
TIMECODE_CTRL, SHADOW_CTRL and SYNC_IN_DIVIDER. bcm_ptp_restore_hwtstamp()
only reprograms the hwtstamp config.

The NCO frequency (NCO_FREQ_LSB/MSB, written by bcm_ptp_adjfine()) and the
NCO time (NCO_TIME_0/1/2, written by bcm_ptp_settime_locked() and the
adjtime path) are in the same expansion register space. Nothing in
config_init() rewrites them. bcm_ptp_adjfine() also keeps no software copy
of the frequency:

drivers/net/phy/bcm-phy-ptp.c:bcm_ptp_adjfine() {
    ...
	bcm_phy_write_exp(priv->phydev, NCO_FREQ_LSB, freq);
	bcm_phy_write_exp(priv->phydev, NCO_FREQ_MSB, freq >> 16);
    ...
}

Saving LED_CTL and the WoL registers assumes the reset clears expansion
registers. If it does, would an aborted cable test quietly put the PHC back
to nominal frequency and reset its time of day, with nothing telling
ptp4l or phc2sys? Before this patch, the abort path did not reset the PHY,
so these values survived.

The commit message says:

    The PTP timestamping configuration is re-applied by config_init().

That covers the hwtstamp settings, but not the frequency and time of the
clock itself. Should the NCO state be saved and restored as well?

> +	if (ret < 0) {
> +		phydev_err(phydev, "Failed to reset PHY after cable test: %d\n",
> +			   ret);
> +		return;
> +	}

[ ... ]

> @@ -465,10 +469,83 @@ static int bcm54811_config_init(struct phy_device *phydev)
>  	return bcm5481x_set_brrmode(phydev, priv->brr_mode);
>  }
>  
> +/* Reset the PHY to stop an ECD run that did not complete, the engine cannot be
> + * stopped otherwise. This is best effort: the caller goes on to re-initialize
> + * the PHY regardless, so failures are only logged and never skip config_init().
> + *
> + * Called from the cable test abort path with phydev->lock held.
> + */
> +static void bcm54210e_cable_test_reset(struct phy_device *phydev)
> +{
> +	static const u16 wol_regs[] = {
> +		BCM54XX_WOL_MPD_DATA1(0), BCM54XX_WOL_MPD_DATA1(1),
> +		BCM54XX_WOL_MPD_DATA1(2), BCM54XX_WOL_MPD_DATA2(0),
> +		BCM54XX_WOL_MPD_DATA2(1), BCM54XX_WOL_MPD_DATA2(2),
> +		BCM54XX_WOL_MASK(0), BCM54XX_WOL_MASK(1), BCM54XX_WOL_MASK(2),
> +		BCM54XX_WOL_INT_MASK,
> +	};
> +	struct bcm54xx_phy_priv *priv = phydev->priv;
> +	u16 wol_values[ARRAY_SIZE(wol_regs)];
> +	bool restore_wol = false;
> +	int wol_ctl, led_ctl, ret;
> +	unsigned int i;
> +
> +	/* The statistics are clear-on-read, do not lose what was counted
> +	 * since the last read.
> +	 */
> +	bcm_phy_update_stats_shadow(phydev, priv->stats);
> +
> +	/* Preserve the programmed wake filters and interrupt routing. The LED
> +	 * routing is preserved regardless of Wake-on-LAN being enabled.
> +	 */
> +	led_ctl = bcm_phy_read_exp(phydev, BCM54XX_TOP_MISC_LED_CTL);
> +
> +	wol_ctl = bcm_phy_read_exp(phydev, BCM54XX_WOL_MAIN_CTL);
> +	if (wol_ctl >= 0 && (wol_ctl & BCM54XX_WOL_EN)) {
> +		restore_wol = true;
> +		for (i = 0; i < ARRAY_SIZE(wol_regs); i++) {
> +			ret = bcm_phy_read_exp(phydev, wol_regs[i]);
> +			if (ret < 0) {
> +				restore_wol = false;
> +				break;
> +			}
> +
> +			wol_values[i] = ret;
> +		}
> +	}
> +
> +	ret = genphy_soft_reset(phydev);
> +	if (ret < 0) {
> +		phydev_err(phydev, "Failed to reset PHY after cable test: %d\n",
> +			   ret);
> +		return;
> +	}
> +
> +	if (led_ctl >= 0)
> +		bcm_phy_write_exp(phydev, BCM54XX_TOP_MISC_LED_CTL, led_ctl);
> +
> +	if (!restore_wol)
> +		return;
> +
> +	for (i = 0; i < ARRAY_SIZE(wol_regs); i++)
> +		bcm_phy_write_exp(phydev, wol_regs[i], wol_values[i]);
> +
> +	bcm_phy_write_exp(phydev, BCM54XX_WOL_MAIN_CTL,
> +			  wol_ctl & ~BCM54XX_WOL_RST);
> +}
> +
>  static int bcm54xx_config_init(struct phy_device *phydev)
>  {
>  	int reg, err, val;
>  
> +	/* phylib reinitializes the PHY before leaving PHY_CABLETEST on an
> +	 * abort. Reset the ECD engine before the defaults, including auto
> +	 * power-down, are applied below.
> +	 */
> +	if (phy_id_compare_model(phydev->drv->phy_id, PHY_ID_BCM54210E) &&
> +	    phydev->state == PHY_CABLETEST)
> +		bcm54210e_cable_test_reset(phydev);
> +
>  	reg = phy_read(phydev, MII_BCM54XX_ECR);
>  	if (reg < 0)
>  		return reg;

[Severity: Medium]
Does an aborted cable test leave active PTP pin functions broken in
hardware while the driver still thinks they are running?

After genphy_soft_reset(), the only PTP re-initialization is
bcm54xx_ptp_config_init(), which calls bcm_ptp_config_init() and
bcm_ptp_restore_hwtstamp(). Unlike bcm54xx_suspend(), nothing calls
bcm54xx_ptp_stop(). priv->pin_active, priv->nse_ctrl and the pin_work
worker are therefore left as they were.

For PEROUT, bcm_ptp_perout_locked() programs the period and pulse width
into SYNC_OUT_0, SYNC_OUT_1 and SYNC_OUT_2 only once, when the output
is enabled. bcm_ptp_perout_work() then only updates SYNOUT_TS_0..2,
SHADOW_LOAD and NSE_CTRL. If the BMCR reset puts the SYNC_OUT registers
back to defaults, nothing rewrites them. The periodic output then no
longer matches what userspace configured, while pin_work keeps
rescheduling itself.

For EXTTS, bcm_ptp_extts_locked() sets NSE_SYNC1_FRAMESYNC and
NSE_CAPTURE_EN in priv->nse_ctrl and writes it to the hardware once.
bcm_ptp_extts_work() only polls INTR_STATUS. bcm_ptp_config_init()
writes NSE_CTRL = NSE_GMODE_EN | NSE_INIT unconditionally. Capture
then stays off until userspace disables and re-enables the pin.

The NSE_CTRL overwrite was already reachable through phy_init_hw() on
the abort path before this patch. The full reset adds the loss of the
SYNC_OUT programming. As with the rest of the 1588 block, how much the
BMCR reset actually clears depends on the hardware.

Should the reset path stop the PTP pins with bcm54xx_ptp_stop(), so
software and hardware agree? Or should it save the active pin
configuration and reprogram it afterwards?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207194640.1454021-1-florian.fainelli%40broadcom.com
