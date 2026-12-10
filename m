Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873892;
	b=vigkUczC8xNndTlVwvXTr/8+nH6I6i6eQ6B8exxFO/uOHnNkLXLUmvgfZnUjjyuwLhO4
	 hFcaIt9oSyTvEtPqiXWGbLH/VUSqNnIGFfsUsA0ZPrRib9YWfT8PUIRS8LbUyW9IcDGJH
	 1a7Nx5BoKy2jzM7BA0XGqfflxaDm1xTPkYpcJkGtedCl3iNxNpOqoe2cjLAhMWBNWwZ47
	 AL6Tvm1GnBiNkHCtGEmMhiNTKkstoWa4Z/CynR090vLcGcvk2anjc/7zr+2lBe+CMFnf/
	 p6u8S3YfaHfMCFHDnr7oYBliLFOdwD01BKRNm+/+pxd0F98Qat94rh3WSwJTS4/6Rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873892;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ge5m9Y0bKdTDebi+qB9AptxeT73lK1hoz5iJJicUKR0=;
	b=rceWzPiP2CiufjbI7aDoIxPMjhRSaDG9Ht4Ntx7RrkQXOSSZVzaPhiwJvj6AaUnJyraZ
	 CG5ULPZ5MOLXcR1dHyu3gcp5ihrv7HqxxkgJubyouSw0Ca1wYs65Wliqhb63Mu1fD3d9q
	 c16UFkPhoJSDfYCphgq1KBJfw+5h5NLdXEZgzqE2LJUiiF2lSPmc1pJl+WtgkQH3UNrP6
	 nffM/lyq+anyNy3yZJqhLL17ixhQ8RD6AhEKHot3vm/+7WhgH2MGI6awX5pdbM77vKe7p
	 OD1ZtraGWOD69Vf1jrfpr32Mu7kiCnorcqOSRFSmpMSWrMua7FKKsDyJ/fqTSB70gmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qiqdyr7d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B96606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qiqdyr7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DBC21F0092B;
	Thu, 10 Dec 2026 03:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873892;
	bh=ge5m9Y0bKdTDebi+qB9AptxeT73lK1hoz5iJJicUKR0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qiqdyr7dbXndj4Ro2lM0aAhLOixePd/ySTiMrECc07XwD8dD7kyRyKHOtr7Fx4f9H
	 mt3jNoaI6dSDODk29dIqAqF7jSQYV4jCAC3CIDqXMmkNYN4fM7Qgjd49SJUMJf0rHA
	 SbLppFhSF6hZ4PNJBT4uI2SGCFwqfU6TrbRVedB8cxU5Qmk0px/DT0tjiy5+auO+6e
	 mae/6OO1d7InVYTOwqIKzjIaicuS+hDvSPsyJOkJakf8AZaNdxr16FXTJipvSnddOe
	 muCZx50qQqPPxzN70ZzA3adJxRd14hrJeXONjD05vAFlGkgcaI8qOdXZnwxtkbv8At
	 YzYWh1ANG/qHA==
Subject: Re: [PATCH net-next 3/3] net: stmmac: xgmac: enable the timestamp
 interrupt for external timestamps
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Thu, 10 Dec 2026 03:38:10 +0000
Message-ID: <179687389093.3148.8654486438985964993@kernel.org>
In-Reply-To: <48d549481bd38de9be4cf9f5f05ede6274ba8d2b.1796744156.git.jjc@jclark.com>
References: <48d549481bd38de9be4cf9f5f05ede6274ba8d2b.1796744156.git.jjc@jclark.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After a hardware re-init, nothing restores XGMAC_TSIE.
- [Medium] Enabling TSIE in stmmac_enable() races with an in-progress
  smtg_crosststamp() (dwmac-socfpga).
- [Low] The commit fixes a user-visible bug but has no Fixes: tag and
  does not say whether it targets net or net-next.
- [Low] Nothing clears XGMAC_TSIE when the interface is closed with an
  EXTTS channel still enabled.
- [Low] In stmmac_enable(PTP_CLK_REQ_EXTTS, on=1), the result of `ret =
  readl_poll_timeout(ptpaddr + PTP_ACR, ..., !(acr_value &…
- [Low] Clearing TSIE in stmmac_enable(off) does not synchronize with a
  timestamp ISR that is already running.

--

net: stmmac: xgmac: enable the timestamp interrupt for external timestamps

On XGMAC cores, this patch has stmmac_enable() set XGMAC_TSIE in
XGMAC_INT_EN when an external timestamp channel is enabled, and clear it
when the channel is disabled. It also moves the aux_ts_lock unlock so the
lock now covers the FIFO clear poll and the interrupt mask update.

> On an XGMAC core, external timestamp events are not delivered after
> being enabled with the PTP_EXTTS_REQUEST ioctl.

[Severity: Low]
This fixes a user visible bug, but the commit has no Fixes: tag. It also
doesn't say whether it is meant for net or net-next. Should one be added?

On XGMAC, stmmac_ptp_register() advertises n_ext_ts from
dma_cap.aux_snapshot_n, and PTP_EXTTS_REQUEST returns success. Even so, no
events were ever delivered.

This patch depends on an earlier patch in the series, "net: stmmac:
xgmac: collect TX timestamps in the timestamp interrupt handler". That
patch's message says enabling TSIE without it causes an interrupt storm
while ptp4l is transmitting. The two earlier patches in the series have no
Fixes: tag or backport notes either.

Could the dependency be stated, so a stable backport doesn't take this
patch on its own?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
> index 062fd26eded57..0b8b65c42324c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c

[ ... ]

> @@ -229,14 +230,22 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
>  		} else {
>  			priv->plat->flags &= ~STMMAC_FLAG_EXT_SNAPSHOT_EN;
>  		}
> +
>  		netdev_dbg(priv->dev, "Auxiliary Snapshot %d %s.\n",
>  			   rq->extts.index, on ? "enabled" : "disabled");
>  		writel(acr_value, ptpaddr + PTP_ACR);
> -		mutex_unlock(&priv->aux_ts_lock);
>  		/* wait for auxts fifo clear to finish */
>  		ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
>  					 !(acr_value & PTP_ACR_ATSFC),
>  					 10, 10000);
> +		/* On XGMAC a TX timestamp also asserts the timestamp interrupt,
> +		 * so enable it only while an external timestamp channel is
> +		 * enabled.
> +		 */
> +		if (priv->plat->core_type == DWMAC_CORE_XGMAC)
> +			stmmac_mac_irq_modify(priv, on ? 0 : XGMAC_TSIE,
> +					      on ? XGMAC_TSIE : 0);

[Severity: Medium]
Is TSIE restored when the hardware is re-initialized? This
read-modify-write is the only place XGMAC_TSIE gets set.

On resume, stmmac_resume()->stmmac_hw_setup() resets the DMA (SWR) and
then calls stmmac_core_init(), which overwrites the interrupt enable
register:

drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c:dwxgmac2_core_init() {
    ...
	writel(XGMAC_INT_DEFAULT_EN, ioaddr + XGMAC_INT_EN);
    ...
}

XGMAC_INT_DEFAULT_EN is only XGMAC_LPIIE | XGMAC_PMTIE. The PTP clock
stays registered and STMMAC_FLAG_EXT_SNAPSHOT_EN stays set, so userspace
still sees the EXTTS channel as enabled.

For PTP, stmmac_resume() only calls stmmac_init_ptp_clk_freq(),
stmmac_init_timestamping() and stmmac_setup_est(). None of them check the
flag.

dwxgmac2_timestamp_interrupt() only handles events when the bit is set:

	if (readl(ioaddr + XGMAC_INT_EN) & XGMAC_TSIE)
		dwxgmac2_timestamp_status(priv);

Wouldn't an enabled EXTTS channel then silently stop delivering events
after suspend/resume? That is the symptom this commit sets out to fix.

There is also a related pre-existing issue that affects all cores. The SWR
is expected to clear PTP_ACR as well, and nothing restores the channel
there either.

Would it work to re-apply the EXTTS state (ACR channel and TSIE) after
stmmac_hw_setup()? Another option is for dwxgmac2_core_init() to set TSIE
based on STMMAC_FLAG_EXT_SNAPSHOT_EN.

[Severity: Medium]
Can enabling TSIE here race with a smtg_crosststamp() in dwmac-socfpga.c
that is already running?

The comment above dwxgmac2_timestamp_status() says "smtg_crosststamp()
reads it only while the interrupt is disabled". Nothing enforces that.
smtg_crosststamp() checks the flag without holding aux_ts_lock. It also
drops aux_ts_lock before it triggers and polls for the snapshot:

drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c:smtg_crosststamp() {
	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
		return -EBUSY;

	mutex_lock(&priv->aux_ts_lock);
    ...
	/* Release the mutex */
	mutex_unlock(&priv->aux_ts_lock);
    ...
	ret = readl_poll_timeout(priv->ioaddr + XGMAC_INT_STATUS, v,
				 (v & XGMAC_INT_TSIS), 100, 10000);
    ...
}

PTP_SYS_OFFSET_PRECISE calls the crosststamp without any PTP core lock,
and PTP_EXTTS_REQUEST only holds pincfg_mux. The two ioctls can therefore
run at the same time.

The -EBUSY check in stmmac_enable() never sees the internal channel,
because the mask is cleared before it is tested:

	acr_value &= ~PTP_ACR_MASK;

	if (on) {
		if (FIELD_GET(PTP_ACR_MASK, acr_value)) {

So this sequence looks possible:

CPU1: smtg_crosststamp()
    mutex_unlock(&priv->aux_ts_lock);

CPU2: stmmac_enable(EXTTS, on=1)
    sets STMMAC_FLAG_EXT_SNAPSHOT_EN
    writes PTP_ACR_ATSEN(index) | PTP_ACR_ATSFC
    sets XGMAC_TSIE

CPU1: smtg_crosststamp()
    toggles GPO0
    polls XGMAC_INT_STATUS for XGMAC_INT_TSIS

CPU2: dwxgmac2_timestamp_interrupt()
    dwxgmac2_timestamp_status()
        reads XGMAC_TIMESTAMP_STATUS, which clears TSIS
        drains the snapshot FIFO

On socfpga, int_snapshot_num is AUX_SNAPSHOT0. With extts index 0, the
snapshot triggered by GPO0 lands on the same channel.

The crosststamp poll can then time out with -ETIMEDOUT. The internal
snapshot is also reported to userspace as a PTP_CLOCK_EXTTS event.

The crosststamp pops the same FIFO through stmmac_get_ptptime() under
read_lock(ptp_lock). That doesn't exclude the interrupt handler's
read_lock, so a sec/nsec pair could be split between the two readers.

Before this patch TSIE was never enabled on XGMAC, so the interrupt
handler side of this race is new.

[Severity: Low]
Should TSIE be unmasked if the readl_poll_timeout() above failed?

ret isn't checked before stmmac_mac_irq_modify(). If the ATSFC clear
never completes, stmmac_enable() returns -ETIMEDOUT but leaves things
enabled. ATSEN stays set, the FIFO flush is unconfirmed,
STMMAC_FLAG_EXT_SNAPSHOT_EN stays set, and now TSIE is unmasked too.

Userspace sees the request as failed and has no reason to disable it.
Meanwhile the interrupt handler can report stale FIFO entries as EXTTS
events.

The flag and ATSEN leftovers were already there before this patch.
Unmasking the interrupt after a failed sequence is new.

Could TSIE be enabled only when ret is 0? Ideally the ACR and flag changes
would also be rolled back on timeout.

[Severity: Low]
What clears XGMAC_TSIE if the interface is closed while an EXTTS channel
is still enabled?

__stmmac_release() calls stmmac_free_irq(), and later
stmmac_release_ptp()->ptp_clock_unregister(). ptp_disable_all_events()
only disables EXTTS channels that are routed through pins:

drivers/ptp/ptp_chardev.c:ptp_disable_all_events() {
    ...
	for (i = 0; i < info->n_pins; i++)
		if (info->pin_config[i].func == PTP_PF_EXTTS)
			ptp_disable_pinfunc(info, info->pin_config[i].func,
					    info->pin_config[i].chan);
    ...
}

stmmac_ptp_clock_ops has .n_pins = 0, so stmmac_enable(EXTTS, 0) is never
called during teardown. TSIE, ATSEN and STMMAC_FLAG_EXT_SNAPSHOT_EN all
stay set. Each external edge then latches TSIS, and no handler is left to
read XGMAC_TIMESTAMP_STATUS.

The MAC IRQ is requested with IRQF_SHARED. If the line is actually shared
with another active device, could this cause a spurious interrupt storm
and get the line disabled?

On a dedicated line nothing visible happens. GMAC4 already behaves this
way, because GMAC_INT_DEFAULT_ENABLE includes GMAC_INT_TSIE.

> +		mutex_unlock(&priv->aux_ts_lock);

[Severity: Low]
When on is 0, is clearing TSIE synchronized with a timestamp interrupt
that is already running?

dwxgmac2_irq_modify() only takes hw->irq_ctrl_lock. The interrupt handler
checks the bit under hw->ts_status_lock instead:

drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c:dwxgmac2_timestamp_interrupt() {
    ...
	spin_lock_irqsave(&priv->hw->ts_status_lock, flags);
	if (readl(ioaddr + XGMAC_INT_EN) & XGMAC_TSIE)
		dwxgmac2_timestamp_status(priv);
	spin_unlock_irqrestore(&priv->hw->ts_status_lock, flags);
}

There is no synchronize_irq() either. A handler that saw TSIE set just
before the clear can still read XGMAC_TIMESTAMP_STATUS after
stmmac_enable() has released aux_ts_lock and returned.

Meanwhile, a smtg_crosststamp() that was waiting on aux_ts_lock can
program ACR, toggle GPO0 and poll TSIS. The handler's late status read can
then clear the TSIS that smtg_crosststamp() is waiting for, and
PTP_SYS_OFFSET_PRECISE fails with -ETIMEDOUT.

The window is small. Still, TSIE is used as a gate, and the code that
writes it and the code that checks it don't share a lock.

>  		break;
>  	}
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796744156.git.jjc%40jclark.com
