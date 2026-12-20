Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727445;
	b=oyKqFN0unCnKp6/9GFzWepYGSKL8TEpTC3+51fLDxCpIM8reYYOEivuluHLUOGGYktad
	 mxlfqbj9UumLYfgysR3lczkO2KO/Aou5wwI+8mEb8ELm9JJYDfOALynSwUaFzb7E+s+N9
	 jP1V5OfhwSyv60RIVi9teeF6fGKZsVdZxSl5dY+A6gIrhR1MeDuwEdP/M6FiP8kdgyKk6
	 PQzAKkjRcgKbOuzgKRzSnwwS289u4ZZMrtbTFbPWP3NIupbWZVeU8VMVeWVFVIcq2ixbv
	 dwE32OT6KtF7A+3rqBTeCizOU3CGOfK316rQ2nTub/Qi0XX9kZzLZ/dQLfp9UBoI6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727445;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oYFH91gP5pjS/I7pGpR9GT1gKVMYcblpqVecjYCeQz4=;
	b=Zdkp5+wISE1ZIeX/k0c88p9JVlq4/n8skEXoqBIJh7JNllt1cko34Du2jzPg8gv/gwm0
	 TBS0dSkQLSWM9VvSsgW7fFoPN6bVcMneDMh1zquQ/ufIyd+BcRQWbBP7H7l+8Nx39Tnap
	 TL2ZFD9U7eLuyUznbkFbpkZrCUEPZmsqM4h9x4oIz5YTE7RHumbjVU2eXNm3rPwqhcf/n
	 P2CPkyPPlF1xP6MqP4SGhd+48Ovrg8Aa+mlHSk0dCQd4TZvDfMCMR77lS0gMf352tB64E
	 23nDHdwgy5yOmG+j7uQpgqtCFSOMmNCVieLw+vbc7+6hB8HN3WbrUiZZVbdDuHs9BDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3Uoqq9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239EB606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3Uoqq9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2113F1F000DA;
	Sun, 20 Dec 2026 00:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727445;
	bh=oYFH91gP5pjS/I7pGpR9GT1gKVMYcblpqVecjYCeQz4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z3Uoqq9jid+o26PnlJjNWH3uf7o85CId8GfI5MN2l51ugshUTJWLSMdA4K3hUazh5
	 q7KvbQleSyo5EB6QW2S/gaWPtTHDH40fYrJOAyA4lKtdbR//maIG1GKcL6KjwOGENN
	 I7TlBYqtTlLCEwJjSvcUomeolh+qro3F2tZcEwwjSRUTGM6QPPcE/HaAmxbsI0mjOp
	 9694d8NXg+B+q4FDmj2+dzTk+1aVZUJLEfPUjFYRaToA4V0TViSd00Zobl3dycxK4y
	 p1T9izIEjzjLE064gBrqU4vZaaKkzhqCcf7xFU7uGCpP2Zo6VbJTKf3C+xE5YacG79
	 j1Ocz/Fy43hEw==
Subject: Re: [PATCH net-next v2 1/3] net: stmmac: xgmac: read the timestamp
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
Date: Sun, 20 Dec 2026 00:44:03 +0000
Message-ID: <179772744365.3147.5990565625174466189@kernel.org>
In-Reply-To: <4bde13cf59e3b53c828cc86871b6f78cc0f8d1be.1797505982.git.jjc@jclark.com>
References: <4bde13cf59e3b53c828cc86871b6f78cc0f8d1be.1797505982.git.jjc@jclark.com>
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

- [Medium] The new XGMAC handler drains the shared auxiliary snapshot
  FIFO without proper serialization against the dwmac-socfpga cross-…

--

net: stmmac: xgmac: read the timestamp status register at the XGMAC address

This patch gives XGMAC its own hwtimestamp operations. The new timestamp
interrupt handler reads the timestamp status register at the XGMAC address
(0xd20) instead of the GMAC4 address (0xb20). When an external timestamp
channel is enabled, the new handler drains the auxiliary snapshot FIFO and
reports PTP_CLOCK_EXTTS events.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d458bb177bba5..d24878edb3c35 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -1163,6 +1164,63 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
>  	return ret;
>  }
>  
> +static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
> +{
> +	struct mac_device_info *hw = priv->hw;
> +	u32 status, num_snapshot, acr, i;
> +	void __iomem *ioaddr = hw->pcsr;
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
Can this FIFO drain race with the dwmac-socfpga cross-timestamp, which
uses the same auxiliary snapshot FIFO?

dwxgmac2_timestamp_status() checks STMMAC_FLAG_EXT_SNAPSHOT_EN once, with
no lock held. It then reads PTP_ACR and pops num_snapshot entries through
stmmac_get_ptptime(), which reads PTP_ATNR/PTP_ATSR. None of this holds
priv->aux_ts_lock, and stmmac.h documents that lock as protecting the
auxiliary snapshot registers.

stmmac_enable() and smtg_crosststamp() rely on that mutex and on the flag
to keep the EXTTS user and the cross-timestamp user of the FIFO apart.
Here is one possible sequence:

CPU0 (MAC interrupt)
dwxgmac2_timestamp_status()
    reads ATSNS = N
    sees STMMAC_FLAG_EXT_SNAPSHOT_EN set

CPU1
stmmac_enable(PTP_CLK_REQ_EXTTS, off)
    mutex_lock(&priv->aux_ts_lock);
    priv->plat->flags &= ~STMMAC_FLAG_EXT_SNAPSHOT_EN;
    clears the PTP_ACR channel mask
    mutex_unlock(&priv->aux_ts_lock);
smtg_crosststamp()
    sees the flag clear
    arms the internal channel in PTP_ACR
    clears the FIFO with ATSFC, toggles GPO0

CPU0
    remaining loop iterations pop the cross-timestamp snapshot
    ptp_clock_event(priv->ptp_clock, &event);  /* PTP_CLOCK_EXTTS */

In that case userspace gets a spurious EXTTS event. If PTP_ACR is read
after the re-arm, the event index could be int_snapshot_num.
smtg_crosststamp() would then either time out polling ATSNS and return
-ETIMEDOUT, or pop an empty FIFO and return a wrong device time.

stmmac_enable() clears the flag under a mutex that the hardirq handler
cannot take. So nothing waits for a handler that has already passed the
flag check. smtg_crosststamp() also polls XGMAC_TIMESTAMP_STATUS without
any lock shared with this handler, and both sides take ptp_lock only for
reading.

The comment above the flag check, "Without an external timestamp channel,
the snapshots in the FIFO belong to a cross-timestamp", depends on this
same unlocked check.

At this commit the interrupt path cannot run yet, because nothing sets
XGMAC_TSIE. It becomes reachable with "net: stmmac: xgmac: enable the
timestamp interrupt for external timestamps".

After "net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
handler", dwxgmac2_take_tx_timestamp() also calls this helper whether or
not TSIE is set. The ts_status_lock added there is not taken by
smtg_crosststamp(), so the race is still there at the end of the series.

On PREEMPT_RT, the threaded handler and the TX path can be preempted while
draining, which makes the window much wider.

The GMAC4 timestamp_interrupt() uses the same unlocked pattern. On XGMAC,
though, the old handler read 0xb20 and never drained the XGMAC FIFO, so
this race is new for XGMAC.

Should the drain be serialized against smtg_crosststamp(), for example
with a lock that both paths take around the flag check, the PTP_ACR read
and the FIFO pops?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797505982.git.jjc%40jclark.com
