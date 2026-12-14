Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251834;
	b=QZxjOgRVq/mBriLBHIqDuSXHCC7KZyB67DfS9zc2mhX/OCgXWz3lAftSaRSnyVlHsQg3
	 OAoszvtdpO3HBdgS7dcYx9XICRWnimiqjm4JOQyrPq6wIBEYuuKu/cs8McPIgDGZWyNlP
	 3RDQC8GsTQaQJV9db92igv/drxyCUSbtDzd6kzf7RN8L8oWEVFaH7JFJswWcu3+Kb/VrS
	 I5bNqBeSkZv7NE51ViNSpYqLRz/xWxARnPy1KtCEKRcFda/ElzsHCdDhhoj3bUdo1XVxh
	 XbAQWYlsiD+FSkcOBzRV3rNrAYPIXrpvJab4KdBtoliK5seXpjfePU7UxlXBxqcowmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251834;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cT1iDvMMD1/EJKGUl+kkkMPZhsFWvxvPyiAGlLWLNlg=;
	b=xk/bDFYeOczj5Fzt9LwtH5aGTPHC1j/0i+A3Ie2Mutqj2r5JzirvJHgSLLoI4T4UhRao
	 JF+jK4nt8xxeYHNdY++TbaDNEVLjTZoLzokWEvVgfH6AQUIEWT346odhIsBTJbyomBgFu
	 +jE+Fs0L10hY4d+tdYWGKK5sIvCt1C0BqUp5xajVS1iXUYre+ln2yOAL6ZUHeBT+aIYNZ
	 YX/lXw7alf9Cm0uKKGImnD+fL0YThMxnQTc2cAWNmKrhaCUMnASUi9X7VvihcnPlEfhRO
	 0DCj0RSoWrwu97KoqgxUCtueCKWY9BazQZD4aidzBKF7E+o6VxQbCeSfk0O95NdJOGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSQmYmlq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B36606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 12:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSQmYmlq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0E31F00936;
	Mon, 14 Dec 2026 12:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251833;
	bh=cT1iDvMMD1/EJKGUl+kkkMPZhsFWvxvPyiAGlLWLNlg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aSQmYmlqCHIOTtAvDJEGkTXEYJhRAvi2j8I16LuFcy+JTNUNbalKw0lMG4DpUGt5w
	 9O7EuCLhvcKnLIjsCZ/Rkq6k/RwE+/V1a8f3es+R2Wlhk09L2eF8QzbihZF1AxC6bp
	 eTT3PqlZEF7scZeMwCiZjPrz6nfiKrP8h5rFcBxBFhsPjuTG+jbolv639FJT+1Fz6A
	 lQliFyT7Pq1Yv9sSG3fOvKEn810zq06o9wpxWFzeb+ra0oTE+pXNK22I3wQu9KtdbY
	 71YDL+xTmrC/x8Ruqc0MhMKmUnO/TyU+uxA+WSlSusSuQK+nquOqx1cAmuB4yIkdX3
	 1WyTuAULpAZxQ==
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, zxyan0222@gmail.com,
 rohan.g.thomas@altera.com, muhammad.nazim.amirul.nazle.asmade@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Mon, 14 Dec 2026 12:37:12 +0000
Message-ID: <179725183259.3136.10270169650369868891@kernel.org>
In-Reply-To: <20261211123621.939253-1-jjc@jclark.com>
References: <20261211123621.939253-1-jjc@jclark.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] smtg_crosststamp() (drivers/net/ethernet/stmicro/stmmac/dwmac-
  socfpga.c) now holds priv->aux_ts_lock from the EXT_SNAPSHOT_EN check…

--

net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS

On Agilex 5, this patch changes smtg_crosststamp() to poll the ATSNS FIFO
level in XGMAC_TIMESTAMP_STATUS instead of the transient TSIS bit. The poll
now starts only after the PTP_ACR_ATSFC FIFO clear has completed. The patch
also holds aux_ts_lock across the whole sequence, including the
EXT_SNAPSHOT_EN check and the SMTG reads, and disarms the internal snapshot
trigger on every exit path.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index 76922cbc45269..0380981e9e4d2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c

[ ... ]

> @@ -349,13 +360,16 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	gpio_value |= XGMAC_GPIO_GPO0;
>  	writel(gpio_value, ioaddr + XGMAC_GPIO_STATUS);
>  
> -	/* Poll for time sync operation done */
> -	ret = readl_poll_timeout(priv->ioaddr + XGMAC_INT_STATUS, v,
> -				 (v & XGMAC_INT_TSIS), 100, 10000);
> +	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
> +	 * the FIFO level and is not cleared by reading the register.
> +	 */
> +	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
> +				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
> +				 100, 10000);
>  	if (ret) {
>  		netdev_err(priv->dev, "%s: Wait for time sync operation timeout\n",
>  			   __func__);
> -		return ret;
> +		goto disarm;
>  	}

[ ... ]

> @@ -364,8 +378,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  		.use_nsecs = false,
>  	};
>  
> -	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK,
> -				 readl(ioaddr + XGMAC_TIMESTAMP_STATUS));
> +	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v);
>  
>  	/* Repeat until the timestamps are from the FIFO last segment */
>  	for (i = 0; i < num_snapshot; i++) {

[Severity: Medium]
Does aux_ts_lock keep out every other reader of the auxiliary snapshot FIFO
here?

The ATSNS poll and the drain loop in smtg_crosststamp() assume that only
this function pops FIFO entries while the mutex is held. There is a second
consumer, timestamp_interrupt() in stmmac_hwtstamp.c, reached via
stmmac_common_interrupt()->stmmac_timestamp_interrupt(), and it never
takes aux_ts_lock.

It checks the flag without a lock. It then pops entries holding only a
read-side ptp_lock, and smtg_crosststamp() also takes ptp_lock as a reader,
so neither excludes the other:

drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c:timestamp_interrupt() {
    ...
	ts_status = readl(priv->ioaddr + GMAC_TIMESTAMP_STATUS);

	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN))
		return;

	num_snapshot = (ts_status & GMAC_TIMESTAMP_ATSNS_MASK) >>
		       GMAC_TIMESTAMP_ATSNS_SHIFT;
    ...
	for (i = 0; i < num_snapshot; i++) {
		read_lock_irqsave(&priv->ptp_lock, flags);
		get_ptptime(priv->ptpaddr, &ptp_time);
		read_unlock_irqrestore(&priv->ptp_lock, flags);
    ...
}

The EXTTS disable path in stmmac_enable() clears the flag and the ACR mask
under the mutex only. Nothing there, such as synchronize_irq() or an
irq-safe lock, waits for a handler that has already seen the flag set:

drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c:stmmac_enable() {
    ...
		} else {
			priv->plat->flags &= ~STMMAC_FLAG_EXT_SNAPSHOT_EN;
		}
    ...
		writel(acr_value, ptpaddr + PTP_ACR);
		mutex_unlock(&priv->aux_ts_lock);
    ...
}

Could this interleaving happen?

CPU0 (irq)                 CPU1                  CPU2
timestamp_interrupt()
  reads ATSNS=1
  sees flag set
                           stmmac_enable(off)
                             clears flag
                             mutex_unlock()
                                                 smtg_crosststamp()
                                                   sees flag clear
                                                   arms, clears FIFO
                                                   toggles GPO0
                                                   poll sees ATSNS=1
  get_ptptime() pops the
  internal snapshot and
  reports PTP_CLOCK_EXTTS
                                                   drains 1 entry from
                                                   the empty FIFO
                                                   returns 0

In that case smtg_crosststamp() returns success, but *device does not come
from its own snapshot. If the handler pops the entry before CPU2 polls, the
ATSNS poll times out instead.

These are the two failures that the commit message says this patch fixes:

  "It can also report success with a device time that is not from its own
  snapshot, if a channel is enabled or disabled while it runs."

On PREEMPT_RT the handler is threaded and preemptible, so the window is
wider.

At this revision, timestamp_interrupt() reads priv->ioaddr +
GMAC_TIMESTAMP_STATUS (0xb20). On XGMAC that address is in the MMC block,
the high word of the rx_udp_err_octets counter. So today the handler
effectively never drains the aux FIFO on XGMAC.

The race seems to become reachable once "net: stmmac: xgmac: deliver
external timestamp events" makes the handler read XGMAC_TIMESTAMP_STATUS.
The cover letter gives that series as the reason this patch targets
net-next.

The cover letter also mentions a separate fix to the generic aux snapshot
handler, to be sent by Zxyan Zhu. Will that fix close this window, or does
the handler also need to be serialized against smtg_crosststamp()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211123621.939253-1-jjc%40jclark.com
