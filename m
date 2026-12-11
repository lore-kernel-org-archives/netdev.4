Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977956;
	b=2qS/s6xY5xYvNZtagBPOgLkrbNXOdltL/jI0CLtEdYUMZ4x4XiA3wclmuXk1cKTVhnEE
	 2MqgZg6yirV1wGl41ZN7cp66OD0ZBfGjkcrZhSleTVAaUsIrk0eFsjJek8VWhNGlLcbcD
	 xVLZstzFI1tlmr+P1cOh/kUWXCuJ1KGUu3EJ7tj/SbMX5FEaGf/By8r4MkyETknbXR03+
	 bfglb8S5PiBonWLgFmiY+r0qYx8CJi5h9g4d3Vn9MVOPQtJePuI3nsr+/2W9d15b1RAPJ
	 rd/x2R+Iyec4wjlogE2hoU+THDa0MrGH1bCknSmkPvRD7oT8X6J5XST6J1htW2ZembA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977956;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WHC1Mm9qGLDlU+2ZJW5f8eGjjkAJxv+mrJnR7fHRA8Q=;
	b=L3+gt+WwpGS5VOrEBDpg+6GOOAt5x94elTARnJoJtXxff4b7HByI40hNTttAkEUo1FMj
	 OIA3aSiUUaOx0mssyMY1nzfmt+EP8tnFbt5bPQupg7GdwfkfqfmAMlmKTZ0cqhJ9Mj8e8
	 uSuoCSF+LcCnGhBv+uSjHCHOQxZepZ2PGl3/bcsCj0tXadI1bY6jT9gbm6dfWxWMyO3+F
	 HepUaqUuCToS+H+vq6qGt20qJQN5zb/H7Tu66V1chR3eGhjDTI97Jurk2SdYgl9rtJWnX
	 58wQFEj+Km8e8RcH3RlGhxPHKY/+FY5Iq//AlvANlSfVzF9nCL94iAAJuY2ou0U6TDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7HjxUmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2119606A331
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7HjxUmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4301F0092B;
	Fri, 11 Dec 2026 08:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977955;
	bh=WHC1Mm9qGLDlU+2ZJW5f8eGjjkAJxv+mrJnR7fHRA8Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S7HjxUmji9dyheLSrCKt6xuQoBe+esVILiMzEBN9vmwb5iHOoSTo0GbbFUeX5tJsN
	 +vu6jOG4PpFcBXL55CsoGQGHLkrQzJfWO+4WDvWXLGxv3aUyecws75Rv2IEXcDiAmv
	 rwSbG/h6Ga37wBaCHXtR1ProSt1VjYvwhNy7NDoJxXSu9qU5xvzPhSxU5jUoL5Fnvj
	 vA6NULU008TZm4TEbejDsUK0i/NQ1ubFzIT2ozgXu0KbVMtG/K5OTqzpzXZpfR60Kq
	 NQrEpF0X/pPfiq1Gl2VhsGAYrd39DlTUiBXYWNGdxMaxvTkxjx1MVr9wEfG1tZmOR3
	 WZOUu/ksWl3Kg==
Subject: Re: [PATCH net-next v2 2/3] net: stmmac: add an opt-in MSI vector
 mask for NAPI
From: netdev-bot+sashiko@kernel.org
To: contact@c127.dev
Cc: kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 davem@davemloft.net, andrew+netdev@lunn.ch, maxime.chevallier@bootlin.com,
 me@ziyao.cc, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, zhangfeionline@gmail.com
Date: Fri, 11 Dec 2026 08:32:34 +0000
Message-ID: <179697795458.3148.16732561185032363175@kernel.org>
In-Reply-To: <20261208173011.28240-3-contact@c127.dev>
References: <20261208173011.28240-3-contact@c127.dev>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A completing poll can leave RIE (or TIE) permanently cleared in
  DMA_CHAN_INTR_ENA.
- [Medium] The hardware problem the commit message names (on YT6801, an
  RI/TI latched while the DMA_CHAN_INTR_ENA bit is masked raises no MSI…
- [Medium] stmmac_setup_tc_block_cb() runs __stmmac_disable_all_queues(),
  which calls napi_disable() on every channel, and later…
- [Low] STMMAC_FLAG_NAPI_MASK_MSI_VEC is only safe when the irq core can
  resend an edge MSI that arrives while the vector is lazily disabled,…

--

net: stmmac: add an opt-in MSI vector mask for NAPI

This adds STMMAC_FLAG_NAPI_MASK_MSI_VEC. With the flag set, the per-channel
RX/TX MSI handlers disable their MSI vector with disable_irq_nosync() during
NAPI instead of masking the channel interrupt in DMA_CHAN_INTR_ENA. The
completing poll re-enables the vector and relies on the irq core to resend
events raised meanwhile, which works around the YT6801 not signalling RI/TI
latched while masked.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 15a3fa41879c2..10660e216e94b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -2592,6 +2592,78 @@ static void stmmac_stop_tx_dma(struct stmmac_priv *priv, u32 chan)
>  	stmmac_stop_tx(priv, priv->ioaddr, chan);
>  }
>  
> +/* Mask a channel interrupt for NAPI. With STMMAC_FLAG_NAPI_MASK_MSI_VEC
> + * and per-channel MSIs, the MSI vector is disabled instead of the DMA
> + * channel interrupt, so an event raised meanwhile is resent by the irq
> + * core (lazy disable) when the vector is enabled again. Called with
> + * ch->lock held.
> + */
> +static void stmmac_napi_mask_irq(struct stmmac_priv *priv, u32 chan,
> +				 u32 dir)
> +{
> +	struct stmmac_channel *ch = &priv->channel[chan];
> +
> +	if ((priv->plat->flags & STMMAC_FLAG_NAPI_MASK_MSI_VEC) &&
> +	    (priv->plat->flags & STMMAC_FLAG_MULTI_MSI_EN)) {
> +		if (dir == DMA_DIR_RX && !ch->rx_vec_masked) {
> +			ch->rx_vec_masked = true;
> +			disable_irq_nosync(priv->msi->rx_irq[chan]);
> +			return;
> +		}
> +		if (dir == DMA_DIR_TX && !ch->tx_vec_masked) {
> +			ch->tx_vec_masked = true;
> +			disable_irq_nosync(priv->msi->tx_irq[chan]);
> +			return;
> +		}
> +	}
> +
> +	stmmac_disable_dma_irq(priv, priv->ioaddr, chan, dir != DMA_DIR_TX,
> +			       dir != DMA_DIR_RX);
> +}
> +
> +/* Enable the MSI vectors stmmac_napi_mask_irq() disabled for @rx/@tx and
> + * clear @rx/@tx for them. Called with ch->lock held.
> + */
> +static void stmmac_napi_unmask_vec(struct stmmac_priv *priv, u32 chan,
> +				   bool *rx, bool *tx)
> +{
> +	struct stmmac_channel *ch = &priv->channel[chan];
> +
> +	if (*rx && ch->rx_vec_masked) {
> +		ch->rx_vec_masked = false;
> +		enable_irq(priv->msi->rx_irq[chan]);
> +		*rx = false;
> +	}
> +	if (*tx && ch->tx_vec_masked) {
> +		ch->tx_vec_masked = false;
> +		enable_irq(priv->msi->tx_irq[chan]);
> +		*tx = false;
> +	}
> +}
> +
> +/* Undo stmmac_napi_mask_irq() or a DMA mask from the other NAPI
> + * schedulers when a poll completes. Called with ch->lock held.
> + */
> +static void stmmac_napi_unmask_irq(struct stmmac_priv *priv, u32 chan,
> +				   bool rx, bool tx)
> +{
> +	stmmac_napi_unmask_vec(priv, chan, &rx, &tx);
> +	if (rx || tx)
> +		stmmac_enable_dma_irq(priv, priv->ioaddr, chan, rx, tx);
> +}

[Severity: High]
Can this leave RIE cleared in DMA_CHAN_INTR_ENA permanently?

Suppose stmmac_napi_mask_irq() is called with dir == DMA_DIR_RX while
ch->rx_vec_masked is already true. It skips the vector branch and falls
through to:

	stmmac_disable_dma_irq(priv, priv->ioaddr, chan, dir != DMA_DIR_TX,
			       dir != DMA_DIR_RX);

At that point both the vector and RIE are masked in the same NAPI cycle.

When the poll completes, stmmac_napi_unmask_vec() sees rx_vec_masked,
calls enable_irq() and clears *rx. stmmac_napi_unmask_irq() then skips
stmmac_enable_dma_irq() for RX. The vector ends up enabled, RIE stays 0,
and no more RX MSIs arrive on that channel.

This looks reachable. The RX/TX vectors are requested with flags 0, so
they get force-threaded under PREEMPT_RT or threadirqs. If a second RI MSI
arrives after dwmac4_dma_interrupt() has cleared RI but before
disable_irq_nosync() runs, handle_edge_irq() wakes the thread again.

With napi_defer_hard_irqs and gro_flush_timeout configured,
napi_complete_done() can return false at the end of the first run. In that
case rx_vec_masked stays true.

irq_thread() then runs stmmac_msi_intr_rx() again without checking
irqd_irq_disabled(). dwmac4_dma_interrupt() still reports RI from the raw
status while RIE is set, so napi_schedule_prep() succeeds and the
fall-through clears RIE.

The YT6801 has a single RX channel, so all RX would stop until the
interface is reopened, resumed, or its XSK pool changes.

The TX side seems to have a related ordering problem. stmmac_tx_timer()
clears TIE while tx_vec_masked is false. After a deferred completion, a TX
MSI handler that is still in flight can then mask the vector. The
completing poll only undoes the vector mask, so TIE stays off until the
next timer-driven poll.

Should the already-masked case return without touching the DMA mask?

> +
> +/* Enable the channel interrupts when a queue (re)starts. A NAPI stopped
> + * by napi_disable() may have left its vector disabled.
> + */
> +static void stmmac_start_chan_irq(struct stmmac_priv *priv, u32 chan,
> +				  bool rx, bool tx)
> +{
> +	bool vrx = rx, vtx = tx;
> +
> +	stmmac_napi_unmask_vec(priv, chan, &vrx, &vtx);
> +	stmmac_enable_dma_irq(priv, priv->ioaddr, chan, rx, tx);
> +}

[Severity: Medium]
Is there a napi_disable()/napi_enable() cycle that this doesn't cover?

stmmac_setup_tc_block_cb() calls __stmmac_disable_all_queues(), which runs
napi_disable() on every channel. It later calls stmmac_enable_all_queues().
It never goes through stmmac_enable_all_dma_irq() or
stmmac_start_chan_irq().

If an RX poll returns the full budget while the disable is pending,
__napi_poll() completes the NAPI itself:

	if (unlikely(napi_disable_pending(n))) {
		napi_complete(n);
		return work;
	}

stmmac_napi_unmask_irq() never runs on that path. The same thing happens
when completion was deferred, because napi_disable() cancels the NAPI
timer.

rx_vec_masked (or tx_vec_masked) then stays true, and the vector's disable
depth is still 1 after napi_enable(). Later MSIs are only marked
IRQS_PENDING, so NAPI isn't scheduled again on that channel until
stmmac_free_irq() and request_irq() reset the state on close and open.

The commit message says a vector left disabled by napi_disable() is
re-enabled "on open, resume and XSK pool changes". Adding a tc u32 or
flower offload rule isn't one of those cases.

The old RIE mask leaked on this path in the same way, so the visible stall
matches pre-patch behaviour. The leaked vector disable depth is new state
added by this patch, though.

[ ... ]

> @@ -3475,7 +3555,12 @@ static enum hrtimer_restart stmmac_tx_timer(struct hrtimer *t)
>  		unsigned long flags;
>  
>  		spin_lock_irqsave(&ch->lock, flags);
> -		stmmac_disable_dma_irq(priv, priv->ioaddr, ch->index, 0, 1);
> +		/* A vector masked by a deferred NAPI completion is unmasked by
> +		 * the poll, which then leaves TIE alone.
> +		 */
> +		if (!ch->tx_vec_masked)
> +			stmmac_disable_dma_irq(priv, priv->ioaddr, ch->index,
> +					       0, 1);

[Severity: Medium]
Can the TX coalesce timer still hit the YT6801 behaviour that the commit
message describes?

When tx_vec_masked is false, stmmac_tx_timer() clears TIE. The poll it
starts re-enables TIE through the DMA register:

stmmac_napi_poll_tx()
  stmmac_napi_unmask_irq(priv, chan, false, true)
    stmmac_enable_dma_irq(priv, priv->ioaddr, chan, 0, 1)

A TI latched during that poll stays latched, because
dwmac4_dma_interrupt() only clears enabled status bits:

	writel(intr_status & intr_en,
	       ioaddr + DMA_CHAN_STATUS(dwmac4_addrs, chan));

On YT6801 the TIE re-enable then raises no MSI, so TX completion falls back
to the coalesce timer again. With low-rate TX the timer is a common way
for TX NAPI to get scheduled, so this path is hit often.

The shared-MSI path (DMA_DIR_RXTX in stmmac_napi_check(), used by the
motorcomm single-MSI fallback) also keeps the DMA mask. A later patch in
the series scopes that path out.

The commit message says:

    The TX timer and the shared interrupt keep the DMA mask.

It doesn't say why the quirk is harmless on those paths, though. The
figures in the follow-up motorcomm commit still show 14-298 TX poll gaps
over 2 ms per run, which would fit this remaining gap.

Under the flag, could the timer disable the TX vector with
disable_irq_nosync() and set tx_vec_masked, instead of clearing TIE?

>  		spin_unlock_irqrestore(&ch->lock, flags);
>  		__napi_schedule(napi);
>  	}

[ ... ]

> diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> index a67f1f71eb284..3f431088d7621 100644
> --- a/include/linux/stmmac.h
> +++ b/include/linux/stmmac.h
> @@ -211,6 +211,7 @@ enum dwmac_core_type {
>  #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)
>  #define STMMAC_FLAG_KEEP_PREAMBLE_BEFORE_SFD	BIT(15)
>  #define STMMAC_FLAG_SERDES_SUPPORTS_2500M	BIT(16)
> +#define STMMAC_FLAG_NAPI_MASK_MSI_VEC		BIT(17)

[Severity: Low]
This isn't a bug, but could this define document when the flag is safe to
set?

The flag only works if the irq core can resend an edge MSI raised while
the vector is lazily disabled, through irq_retrigger() or
CONFIG_HARDIRQS_SW_RESEND. Only the commit message says so. The comment on
stmmac_napi_mask_irq() says the event "is resent by the irq core" but
doesn't state the precondition.

If a glue sets the flag where check_irq_resend() cannot resend, the event
is lost, not delayed. The handler never ran, so RI/TI stays latched. The
DMA channel interrupt was never masked, so no later DMA unmask raises it.

The motorcomm user later in the series does check
IS_ENABLED(CONFIG_HARDIRQS_SW_RESEND).

The commit message names dwmac-intel and dwmac-loongson as untested
possible users. dwmac-s32 and dwmac-socfpga also set
STMMAC_FLAG_MULTI_MSI_EN. Should they be mentioned as well?

>  
>  struct mac_device_info;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208173011.28240-1-contact%40c127.dev
