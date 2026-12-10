Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932061;
	b=JhSYl1X1m0o+hONFQvywoPPH1OiLC2Ypwm3BuqUUMVIGF0KYg0SkFS1AxUmU6sDrQbq/
	 Vd03gGe0FIpLBGRStSIe/iIQ56TmTgm5MjtZDFzj9KPu7Dg/q91tNszbvJVK8a6PPfPwi
	 qCvXUoFaM8fs4+Fc8QgMZhDiSaOtFIgE61P9lotSyJ7vpMdqgaTwRwK/34UEnOMRgitat
	 Cxibn57yNyzhDT1k7tNzUtnajR8YrqYy2EYToz++QFf23os+MIgClY7ivABJQ3eXFaeya
	 5a1gof5q1Zh3bnqVjdoEirCXX+ad+2IOmlvGSKGtM5AIP6xwC2V8NkTP5+o4UqvgAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932061;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2jmTu97D5t8iMjtjfCVEA3U+qEglIzvjz4pzVxMhnM4=;
	b=Kgk4fOAINUUUW4bmRcdyspcWi7EJzeNtalswQeWcoOFh1ixAksq3v/b35dMwKnFgsfWY
	 HtMpP2suiW6ma2WjcdjDMJuA3X/Hr3B819RUHspoj3XmLByyxOfFO2fBXiEawpispSAql
	 mVm7Nz2ZMFN+WBN25yb35kzlkJs6o/n45MzUY0vylNbfWnqtXFE+MYc3Q+uGVy29eEBjH
	 7SB9y2sot6svRFW9tyYGwGZZtCluRcYonoezW9zpxsSq8y47VLS5hjEkby3l8YlaHh1Wf
	 tPqlB4s52Tt4TjiP1v5OiQjvG81ry7+vx+dywajH1m3X4OiGuATwEmTzWOA5blh5pbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Upi0LNpG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F2A606A33F
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Upi0LNpG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99CF1F0092B;
	Thu, 10 Dec 2026 19:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932061;
	bh=2jmTu97D5t8iMjtjfCVEA3U+qEglIzvjz4pzVxMhnM4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Upi0LNpGi6Y0/KrzC+PkBw4uAseHBiLu2oy1lp0IZ9QAPem0sxHET9v6FlEuprryc
	 TNIbBBkjj5i17x/gQb4ETYTV9lQw5+UboMxzmeAYbxdWf8BHZCO2Rev6N1LW6R4ymd
	 Bxg+aV+o2Cg19ld7armKPegRvffdflHnrqjpZeMTEWN3PnarnHFK3HHXQarhN2NYi6
	 4EefahUYRxcQjgEXlhzOMYetJusQWdVPCmYsEffDdH9gEdMTrOcLphEY1CV0jXKyG+
	 GID00japw4UZvds/mYT3W1y8TFGuBS7U+zdbCMvm5rHtJk+JT1MqBj43QlIzpHH1JK
	 iZLghSSdB77wA==
Subject: Re: [PATCH net-next v3 4/5] net: phy: broadcom: Restore PTP
 timestamping config on PHY init
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc
Date: Thu, 10 Dec 2026 19:47:40 +0000
Message-ID: <179693206044.3148.10928766594460034692@kernel.org>
In-Reply-To: <20261207194640.1454021-5-florian.fainelli@broadcom.com>
References: <20261207194640.1454021-5-florian.fainelli@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: phy: broadcom: OOB priv->ptp deref via
  bcm_ptp_restore_hwtstamp()
- [Medium] bcm_ptp_restore_hwtstamp() rewrites only TX_EVENT_MODE,
  RX_EVENT_MODE, SLICE_CTRL and TX_TS_CAPTURE.
- [Medium] bcm_ptp_restore_hwtstamp() reads priv->hwts_rx and
  priv->tx_type and, through bcm_ptp_hwtstamp_program(), writes…
- [Medium] net: phy: broadcom: bcm_ptp_restore_hwtstamp() fails to purge
  priv->tx_queue
- [Low] The commit message presents this patch as groundwork for the
  upcoming BCM54210E cable-test recovery.

--

net: phy: broadcom: Restore PTP timestamping config on PHY init

This patch moves the hardware timestamping register programming out of
bcm_ptp_hwtstamp_set() into a new helper, bcm_ptp_hwtstamp_program(). It
also adds bcm_ptp_restore_hwtstamp(), which re-applies the cached
configuration and is called from bcm54xx_ptp_config_init(). After a PHY
reset, this rewrites TX_EVENT_MODE, RX_EVENT_MODE, SLICE_CTRL and
TX_TS_CAPTURE.

> Split the register programming out of bcm_ptp_hwtstamp_set() and re-apply
> it from bcm54xx_ptp_config_init() when a configuration is active. This is
> needed by the upcoming BCM54210E cable test recovery, which resets the PHY.

[Severity: Low]
Doesn't this already happen in the current tree on suspend/resume, before
any cable test recovery is added?

bcm54xx_suspend() only calls bcm54xx_ptp_stop() -> bcm_ptp_stop(). That
cancels the aux worker and the pin functions, but priv->hwts_rx and
priv->tx_type keep their values. bcm54xx_resume() then does this:

drivers/net/phy/broadcom.c:bcm54xx_resume() {
    ...
	if (phydev->dev_flags & PHY_BRCM_IDDQ_SUSPEND) {
		ret = genphy_soft_reset(phydev);
    ...
}

and then calls bcm54xx_config_init(). Before this patch, that path only
reached bcm_ptp_config_init(), which never rewrites TX_EVENT_MODE,
RX_EVENT_MODE, SLICE_CTRL or TX_TS_CAPTURE.

bcmgenet, bcm_sf2 and bcmasp all set PHY_BRCM_IDDQ_SUSPEND. bcmgenet resume
goes through phy_resume() -> bcm54xx_resume(). So on bcmgenet with a
BCM54210E-class PHY, bcm_ptp_hwtstamp_get() would report timestamping as
enabled after resume while the hardware is back at its defaults.

The new restore runs from every config_init, so this patch also fixes the
resume case. Could the commit message mention resume and add a Fixes: tag
so the fix can go to net and stable?

> diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
> index 443917c9d1bc3..7e2005e6e067d 100644
> --- a/drivers/net/phy/bcm-phy-ptp.c
> +++ b/drivers/net/phy/bcm-phy-ptp.c

[ ... ]

> @@ -880,6 +893,18 @@ void bcm_ptp_stop(struct bcm_ptp_private *priv)
>  }
>  EXPORT_SYMBOL_GPL(bcm_ptp_stop);
>  
> +/* Re-apply the timestamping configuration after the PHY was reset, the
> + * cached state in @priv is otherwise out of sync with the hardware.
> + */
> +void bcm_ptp_restore_hwtstamp(struct bcm_ptp_private *priv)
> +{
> +	if (!priv->hwts_rx && priv->tx_type == HWTSTAMP_TX_OFF)
> +		return;
> +
> +	bcm_ptp_hwtstamp_program(priv);
> +}

[Severity: Medium]
bcm_ptp_hwtstamp_set() still does skb_queue_purge(&priv->tx_queue)
after reprogramming the engine, but bcm_ptp_restore_hwtstamp() does
not. bcm_ptp_stop() does not purge the queue either. What happens to
TX skbs that bcm_ptp_txtstamp() queued before the reset?

Once the PHY has been reset, its TX capture FIFO no longer holds
anything for those frames, so bcm_ptp_get_tstamp() keeps returning
false. bcm_ptp_do_aux_work() then returns 1, and the aux worker polls
INTR_STATUS over MDIO every jiffy.

Timed-out entries are only expired from bcm_ptp_match_tstamp(), which
only runs once a new capture arrives. Both the polling and the missing
TX timestamp for userspace therefore last until the next timestamped
PTP event frame goes out.

bcm_ptp_match_tstamp() also matches only on seq_id and msgtype, without
looking at BCM_SKB_CB(skb)->timeout. A post-reset capture with the same
pair would be delivered to the stale pre-reset skb.

The resume path with PHY_BRCM_IDDQ_SUSPEND now goes through this
restore as well. Should bcm_ptp_restore_hwtstamp() purge priv->tx_queue
the way bcm_ptp_hwtstamp_set() does? Or should whoever resets the PHY
flush it beforehand?

[Severity: Medium]
Is this restore complete for the reset path it is meant to prepare for?
The comment says the cached state in priv is brought back in sync, but
only TX_EVENT_MODE, RX_EVENT_MODE, SLICE_CTRL and TX_TS_CAPTURE are
rewritten. priv->nse_ctrl, priv->pin_active, the running pin_work and the
SYNC_OUT_0..2 registers are not.

The later commit "net: phy: broadcom: Recover BCM54210E from aborted cable
tests" adds bcm54210e_cable_test_reset(). It calls genphy_soft_reset()
from bcm54xx_config_init() when phydev->state == PHY_CABLETEST, without
calling bcm_ptp_stop() first:

phy_abort_cable_test()
  phy_init_hw()
    bcm54xx_config_init()
      bcm54210e_cable_test_reset()
        genphy_soft_reset()
      bcm54xx_ptp_config_init()
        bcm_ptp_config_init()
        bcm_ptp_restore_hwtstamp()

bcm_ptp_config_init() then unconditionally does:

	bcm_phy_write_exp(phydev, NSE_CTRL, NSE_GMODE_EN | NSE_INIT);

That clears NSE_SYNC1_FRAMESYNC, NSE_CAPTURE_EN and NSE_ONESHOT_EN in
hardware, while priv->nse_ctrl and priv->pin_active still say EXTTS or
PEROUT is active.

For PEROUT, SYNC_OUT_0..2 are written only in bcm_ptp_perout_locked() and
are not cached. bcm_ptp_perout_work() would keep re-arming one-shots with
the reset-default period and pulse width until userspace disables and
re-enables the output.

For EXTTS, bcm_ptp_extts_work() would keep polling INTR_STATUS with
capture disabled. Events would stop until some later call to
bcm_ptp_framesync_restore() with priv->nse_ctrl.

Should the pin state be restored here too, with bcm_ptp_config_init()
using priv->nse_ctrl? Or should the cable test reset call bcm_ptp_stop()
first?

> +EXPORT_SYMBOL_GPL(bcm_ptp_restore_hwtstamp);
> +
>  void bcm_ptp_config_init(struct phy_device *phydev)
>  {
>  	/* init network sync engine */
> diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
> index 586b1e51ccd11..ea581fc4dbce7 100644
> --- a/drivers/net/phy/broadcom.c
> +++ b/drivers/net/phy/broadcom.c
> @@ -374,8 +374,10 @@ static void bcm54xx_ptp_config_init(struct phy_device *phydev)
>  {
>  	struct bcm54xx_phy_priv *priv = phydev->priv;
>  
> -	if (priv->ptp)
> +	if (priv->ptp) {
>  		bcm_ptp_config_init(phydev);
> +		bcm_ptp_restore_hwtstamp(priv->ptp);
> +	}
>  }

[Severity: High]
Can priv->ptp be trusted here for every PHY that reaches
bcm54xx_ptp_config_init()?

The BCM54616S entry in broadcom_drivers[] pairs
.probe = bcm54616s_probe with .config_init = bcm54xx_config_init.
bcm54616s_probe() stores a struct bcm54616s_phy_priv in phydev->priv,
and that struct only holds a single bool, mode_1000bx_en.
bcm54xx_config_init() calls bcm54xx_ptp_config_init() unconditionally.
That function casts phydev->priv to struct bcm54xx_phy_priv and reads
priv->ptp at offset sizeof(u64 *), past the end of the allocation.

The out-of-bounds read itself is older than this patch. Until now,
though, the value was only compared against NULL. A non-NULL value only
led to bcm_ptp_config_init(), which takes the phydev and never touches
the bogus pointer.

With this change the same value is passed to
bcm_ptp_restore_hwtstamp(). That function dereferences priv->hwts_rx
and priv->tx_type, and through bcm_ptp_hwtstamp_program() it also
dereferences priv->phydev. Whenever the bytes after the 1-byte
allocation are not zero, for instance with slab red zoning enabled,
phy_init_hw() on a BCM54616S ends up following a wild pointer.

Should bcm54616s_probe() allocate a struct bcm54xx_phy_priv, with
mode_1000bx_en moved into it? Or should the PTP hooks in
bcm54xx_config_init() be limited to PHYs probed through
bcm54xx_phy_probe()? The type confusion probably deserves its own fix
with a Fixes: tag, ahead of this patch.

[Severity: Medium]
What keeps bcm_ptp_restore_hwtstamp() from running at the same time as
bcm_ptp_hwtstamp_set()? Both read priv->hwts_rx and priv->tx_type and
write the same registers through bcm_ptp_hwtstamp_program().

bcm_ptp_hwtstamp_set() runs under RTNL only, since phy_hwtstamp_set() has
ASSERT_RTNL(). It takes neither phydev->lock nor priv->mutex.

This new call can be reached from config_init without RTNL:

phy_state_machine()
  _phy_state_machine()
    phy_abort_cable_test()
      phy_init_hw()          <- phydev->lock only

bcmgenet_irq_task()
  phy_init_hw()              <- no lock

It can also be reached from resume through mdio_bus_phy_resume() and
bcm54xx_resume().

Could this interleaving happen?

CPU0 (restore)                     CPU1 (SIOCSHWTSTAMP, rx NONE, tx OFF)
bcm_ptp_hwtstamp_program()
  ctrl = SLICE_RX_EN | SLICE_TX_EN
                                   priv->hwts_rx = false
                                   priv->tx_type = HWTSTAMP_TX_OFF
                                   SLICE_CTRL = 0
                                   ptp_cancel_worker_sync()
                                   skb_queue_purge()
  SLICE_CTRL = RX_EN | TX_EN
  TX_TS_CAPTURE = TX_TS_CAP_EN

The hardware would then insert 64-bit RX timestamps into PTP event frames.
bcm_ptp_rxtstamp() returns early when !priv->hwts_rx, so the inserted
bytes are never stripped before the frames reach userspace.

Before this patch, config_init did not read this state or touch these
registers. Do both callers of bcm_ptp_hwtstamp_program() need a shared
lock?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207194640.1454021-1-florian.fainelli%40broadcom.com
