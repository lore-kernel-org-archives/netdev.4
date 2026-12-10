Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873889;
	b=u6I+bGs2aqNlP9sQIgLJJly811WCZX0wJ5g+HhfiXIAGdNd0t0UOZfRiF4sPN3BvxxKw
	 CWVt/0tUw79WhxfAEeVDRudzsX6HWQyFxzD7RxSV8BacY/t1ClWwwvlpsos0S0fMQ574Z
	 s9kT0VGdPGex6KEb1bO5JSlya7DttRwRF5kS8u2bxI0d6cJvboxxtJEJoFOTplZdB4q38
	 9A10hILCds6Rs8jnYNM9zxIF5ZkvWcVCIgLg0oUR8wF/l9JT40c1pUfjC0myp4Sb8geTj
	 IKeM2BHNEw7yvjlnHgubBh21D7BDbUj2nUpLa91/FbZZ3XTmFbyvRuVcj4/SvreW5TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873889;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wSHnZcJrmetrQiXn6FMaQG5cNOTwfnSd1oKpdLyOVgk=;
	b=3scHt67i+JZzT48NrYrtlTh6lDFLtH52qfahwpLrLD0HghEJ6PN1NnEglH1r8l00wqnB
	 kjOeFlPjz8ldjtmvlsaLWlzGX6gWtxEsmLhwMiX2tAdjaU2VvBTkVT+W90MII8gNZoV23
	 8W73aLce1wcbDJAQ+Q5BWvftDuYQ27HIVHGCAwP4tXOfyMzwbQqP26HkPu2MItEZMoV9m
	 AiuI7Vd88o/QrLUt0P5AuBK2LQhX11dX+H75ZNjjSuOOmIUEnb3A41ud4TwPgs935prSq
	 IA28YwYaecRojOi4IboW9vZKJNh08+4N+LTwGqPxg8mkSWI+4PSifnLrASpVQhnIOwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPn7z2Qa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1A4606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPn7z2Qa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FC101F0092B;
	Thu, 10 Dec 2026 03:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873889;
	bh=wSHnZcJrmetrQiXn6FMaQG5cNOTwfnSd1oKpdLyOVgk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YPn7z2QaJJ+IQg9hLYpke1Zx18cda+nLQ5QQU7INNvf6v8uCQxx8PeAZr+hqHwzIP
	 7/6fkI327t6TOwpXSs/zH/bFaK6HU6AJXW25SIbaohwfhTqO5nIkdT8KpPp8G8yO4/
	 Ol1srVTlKZ8lzYI3m5Nioa3iEOC2ifJfeB2wUc1q0a2dVms0e+aVpPdp+Qyb6G0jwv
	 x3sPcOHLso+xDZRIWPHMjiv+5S/I7NgND46QIqAwX96C4TrJVRnpFJNqWpkCVsk5YI
	 kYh+tZgqEeZqwl/hXypza4U5zJn4+Sbdr24N/ihinLSMdJcgP+32qFuLapJRMNcFYL
	 2bfzUKdrQcUiw==
Subject: Re: [PATCH net-next 1/3] net: stmmac: xgmac: read the timestamp
 status register at the XGMAC address
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Thu, 10 Dec 2026 03:38:07 +0000
Message-ID: <179687388781.3148.3101980543966460487@kernel.org>
In-Reply-To: <344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com>
References: <344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new XGMAC timestamp ISR helper dwxgmac2_timestamp_status()
  (drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c, lines 1162-1202)…
- [Low] The commit message describes a user-visible bug: 'On an XGMAC
  core, external timestamp events can never be reported... XGMAC uses…

--

net: stmmac: xgmac: read the timestamp status register at the XGMAC address

This commit gives XGMAC its own stmmac_hwtimestamp ops, dwxgmac2_ptp. Its
timestamp_interrupt callback reads the timestamp status register at the
XGMAC offset (0xd20) instead of the GMAC4 offset (0xb20). The new handler
reads the status only when TSIS is set and TSIE is enabled, and reports
PTP_CLOCK_EXTTS events from the auxiliary snapshot FIFO.

> On an XGMAC core, external timestamp events can never be reported, even
> when the timestamp interrupt is enabled.
>
> XGMAC uses the GMAC4 timestamp interrupt handler, which reads the
> timestamp status register at the GMAC4 address, 0xb20. On XGMAC that
> register is at 0xd20.

[Severity: Low]
This describes a user-visible bug, but there is no Fixes: tag here or in
the other two patches of the series.

XGMAC reaches the GMAC4-address read through the stmmac_ptp table. That
read is in timestamp_interrupt() in stmmac_hwtstamp.c:

	ts_status = readl(priv->ioaddr + GMAC_TIMESTAMP_STATUS);

It was added by commit f4da56529da6 ("net: stmmac: Add support for
external trigger timestamping").

Should this patch carry a Fixes: tag for f4da56529da6? If it is instead
preparatory work for the later patch that enables XGMAC_TSIE ("net: stmmac:
xgmac: enable the timestamp interrupt for external timestamps"), could the
message avoid presenting it as a standalone fix?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d5bcbd6dfadf0..08aead9989414 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -1158,6 +1159,63 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
>  	return ret;
>  }
>  
> +static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
> +{
> +	struct mac_device_info *hw = priv->hw;
> +	void __iomem *ioaddr = hw->pcsr;
> +	u32 status, num_snapshot, acr, i;
> +	struct ptp_clock_event event;
> +	unsigned long flags;
> +	u64 ts;
> +
> +	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
> +
> +	/* Without an external timestamp channel, the snapshots in the FIFO
> +	 * belong to a cross-timestamp.
> +	 */
> +	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) ||
> +	    !priv->ptp_clock)
> +		return;
> +
> +	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, status);
> +	if (!num_snapshot)
> +		return;
> +
> +	acr = readl(priv->ptpaddr + PTP_ACR);
> +	/* stmmac_enable() sets the flag before it writes the channel to
> +	 * PTP_ACR, so it is possible that no channel is selected.
> +	 */
> +	if (!FIELD_GET(PTP_ACR_MASK, acr))
> +		return;
> +
> +	event.type = PTP_CLOCK_EXTTS;
> +	event.index = ilog2(FIELD_GET(PTP_ACR_MASK, acr));
> +
> +	for (i = 0; i < num_snapshot; i++) {
> +		read_lock_irqsave(&priv->ptp_lock, flags);
> +		stmmac_get_ptptime(priv, priv->ptpaddr, &ts);
> +		read_unlock_irqrestore(&priv->ptp_lock, flags);
> +
> +		event.timestamp = ts;
> +		ptp_clock_event(priv->ptp_clock, &event);
> +	}
> +}

[Severity: Medium]
Can dwxgmac2_timestamp_status() race with the other users of the auxiliary
snapshot FIFO?

In hardirq context it reads the flag, ATSNS and PTP_ACR, then drains the
FIFO, all without priv->aux_ts_lock. stmmac.h documents that lock as
protecting the auxiliary snapshot registers. ptp_lock is taken only as a
reader, so it does not keep other readers away from the FIFO.

stmmac_enable() for PTP_CLK_REQ_EXTTS changes the flag and flushes the
FIFO while holding only aux_ts_lock:

drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c:stmmac_enable() {
    ...
			priv->plat->flags |= STMMAC_FLAG_EXT_SNAPSHOT_EN;

			/* Enable External snapshot trigger */
			acr_value |= PTP_ACR_ATSEN(rq->extts.index);
			acr_value |= PTP_ACR_ATSFC;
    ...
		writel(acr_value, ptpaddr + PTP_ACR);
    ...
}

Suppose this handler has already read num_snapshot = N when that writel()
lands. It would then take event.index from the new ACR value and pop N
entries from a FIFO that was just cleared. Would that report bogus or
misattributed PTP_CLOCK_EXTTS events through ptp_clock_event()?

The "already enabled" check in stmmac_enable() doesn't seem to stop a
second enable. It tests acr_value after the mask has been cleared:

		acr_value &= ~PTP_ACR_MASK;

		if (on) {
			if (FIELD_GET(PTP_ACR_MASK, acr_value)) {

Because of that, re-enabling a channel or enabling a second one always
reaches the ATSFC flush.

There is a similar window with smtg_crosststamp() in dwmac-socfpga.c. It
checks the flag before it takes the mutex:

	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
		return -EBUSY;

	mutex_lock(&priv->aux_ts_lock);

It then reprograms PTP_ACR for int_snapshot_num, polls XGMAC_INT_TSIS, and
pops the same FIFO under read_lock_irqsave(&priv->ptp_lock, ...).

An EXTTS enable could land between that flag check and mutex_lock() while
TSIE is on. If so, could this handler read XGMAC_TIMESTAMP_STATUS (which,
per the comment in dwxgmac2_timestamp_interrupt(), clears the TSIS that
smtg_crosststamp() polls), report the internal snapshot as an EXTTS event
with index int_snapshot_num, and consume it? Could the cross-timestamp then
time out, or could both sides pop the FIFO at the same time?

The comment above the PTP_ACR read only covers one ordering: the flag is
set before the channel is written to PTP_ACR. The rest of the series
doesn't seem to close these windows:

- "net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
  handler" adds hw->ts_status_lock. Only the ISR and the TX path take it,
  not stmmac_enable() or smtg_crosststamp().
- "net: stmmac: xgmac: enable the timestamp interrupt for external
  timestamps" enables XGMAC_TSIE while EXTTS is on, which makes these
  windows reachable.
- After the series, a comment says "smtg_crosststamp() reads it only while
  the interrupt is disabled". That depends on the lockless
  STMMAC_FLAG_EXT_SNAPSHOT_EN check described above.

The GMAC4 timestamp_interrupt() already uses the same lockless pattern.
On XGMAC, though, this handler now also drains the FIFO, so it competes
with the socfpga cross-timestamp.

> +
> +void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
> +{

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796744156.git.jjc%40jclark.com
