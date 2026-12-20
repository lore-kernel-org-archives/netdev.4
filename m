Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727446;
	b=WfIVkGmyBVrCfeTKaodFH15mQsRTiKtl2XJku3aIgB9xylPtpPm2R+jnWHdWrkVJak+h
	 A/FDq+RcoBaMn5GJXaKInJPmYOYyrHXZ3YJsBGuruXEW0z6UZFjTg7EQmVkTV0nMHyWuM
	 2J65EIsopK/Wn5uhMeXBaoS/T2x5nA7XZ4q3NC+bSJfzjNnpRZN7bfAq+P4k7O6BApCtI
	 Dpausqh0xxw+y6B0PmS1rwBo9y3ZVBptDyuahjNJO+3uo6YIEI4GT017w+KkVmsuj6XXh
	 dWVRf21MrqgQKuSX3xFAw7yW0ekTM4EmP85yTkdQF+aN4aotCrtIvkDJTdc+eY8IZ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727446;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bTsOIr+umAPd4yOSJTOIiNA33S5AnOKsJ+k50BZrqYY=;
	b=uFq/RW7wvudmSpB6fP8c6wdE92y0+Y6muWrvB+fX8tcZH4X81hFoUJzwgvJRLCcNdA2Z
	 KvhLKQOm0fSKZOmHBY+FJ9Xz1GAjhsA6tOfruldHhBsw5MR+3JotLqVTyAQbU/T4QHnst
	 OtrHN+ugMFTvVZvy/PxO3Gll8J0hZ74kEXYe3aHRxZrBh0tMlrzQt087paXwbqkiFtuwM
	 oXc9xG2XNriFvRugbb6kFqcFJ7Fas8ZdfWARLSUcQsFuMSgzYmlWPXQYs7b7JG2Kz2Ajv
	 wTTMb9VykLt/hDvjg2wqKv8D35o29bLcKCfEGGSYDLF0+TikdU5muGJZV4Wo85sK2jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNRnbPpp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CE1606A33B
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNRnbPpp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E2831F000D9;
	Sun, 20 Dec 2026 00:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727446;
	bh=bTsOIr+umAPd4yOSJTOIiNA33S5AnOKsJ+k50BZrqYY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MNRnbPppyT/lOaHXai0M13p67NM34Uje1sdxXgnEHMLUeEGDat/A0DypJXmc0eOyF
	 x07ddUC95q7qdZH0MSlklukeOpME7Y4xGHaMIN4s9kkadntNwvZ+ZWK7rUMYXW09sd
	 qVjVY29Y9dt6MDVtPhWQMWpy8lI4cbwEapTx+bIpD7mSWzgEmpwXMVeer51W/nxhLQ
	 XIueFtuuUQ9DEvXVnS8kjXI1DYiZ8LRxAtRUHiK3uweiutNyLbMYzYzaG2alf/TG2j
	 GHnDAmNNonEBZAUgZp5e5YzI09gTUfyI07el3aBAB03iVBOe+QRSL/83ABzLyl3GoB
	 Yz73Akr6titqw==
Subject: Re: [PATCH net-next v2 2/3] net: stmmac: xgmac: collect TX timestamps
 in the timestamp interrupt handler
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Sun, 20 Dec 2026 00:44:05 +0000
Message-ID: <179772744516.3147.10897384623152776659@kernel.org>
In-Reply-To: <895f5d21fd82e348787a37c901bf5d3cd098f873.1797505982.git.jjc@jclark.com>
References: <895f5d21fd82e348787a37c901bf5d3cd098f873.1797505982.git.jjc@jclark.com>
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

- [Medium] The patch adds a TX-completion caller of
  dwxgmac2_timestamp_status() and documents an exclusion with…

--

net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler

This commit makes the XGMAC timestamp interrupt handler read a waiting TX
timestamp and keep it in a kfifo protected by a new ts_status_lock. The TX
path takes held timestamps from the kfifo. When the kfifo is empty, the TX
path calls dwxgmac2_timestamp_status() itself, which also reports pending
auxiliary snapshots.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d24878edb3c35..e34be83f68abc 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -1164,6 +1170,11 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
>  	return ret;
>  }
>  
> +/* The interrupt handler and the TX path read the timestamp status register
> + * here, with ts_status_lock held. smtg_crosststamp() polls the register
> + * without the lock, but only while no external timestamp channel is on, when
> + * this function does not read the snapshots.
> + */
>  static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)

[Severity: Medium]
Does the locking actually enforce the exclusion this comment describes?

dwxgmac2_timestamp_status() holds only hw->ts_status_lock. Two paths change
STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR: stmmac_enable(PTP_CLK_REQ_EXTTS)
in stmmac_ptp.c and smtg_crosststamp() in dwmac-socfpga.c. Both hold only
priv->aux_ts_lock, and neither takes ts_status_lock.

This patch adds a TX completion caller that is not gated on TSIE. It runs
whenever hw->tx_ts is empty:

stmmac_get_tx_hwtstamp() / stmmac_xsk_fill_timestamp()
  stmmac_get_mac_tx_timestamp()
    dwxgmac2_get_mac_tx_timestamp()
      dwxgmac2_take_tx_timestamp()
        dwxgmac2_timestamp_status()

Inside dwxgmac2_timestamp_status(), the flag is tested once, after
num_snapshot has already been taken from the status read:

	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) ||
	    !priv->ptp_clock)
		return;
	...
	acr = readl(priv->ptpaddr + PTP_ACR);
	...
	for (i = 0; i < num_snapshot; i++) {
		...
		stmmac_get_ptptime(priv, priv->ptpaddr, &ts);
		...
		ptp_clock_event(priv->ptp_clock, &event);
	}

Can the following interleaving happen while an EXTTS channel is on and
ptp4l is sending timestamped packets?

CPU0 (TX NAPI, ts_status_lock held)
dwxgmac2_timestamp_status()
  reads XGMAC_TIMESTAMP_STATUS, ATSNS > 0
  sees STMMAC_FLAG_EXT_SNAPSHOT_EN set

CPU1
stmmac_enable(EXTTS, off)
  clears STMMAC_FLAG_EXT_SNAPSHOT_EN and the PTP_ACR mask
smtg_crosststamp()
  sees the flag clear, arms the internal channel in PTP_ACR
  sets ATSFC, toggles GPO0, polls ATSNS

CPU0
  reads PTP_ACR, which now selects the internal channel
  pops the cross-timestamp snapshot in the loop
  reports it as PTP_CLOCK_EXTTS

If so, userspace would get a bogus EXTTS event, possibly carrying the
internal channel's index. smtg_crosststamp() would then either time out
waiting on ATSNS or read the wrong FIFO entry.

The window is narrow without PREEMPT_RT. With PREEMPT_RT, ts_status_lock
is a sleeping lock, so the TX NAPI thread can be preempted inside the
window.

The follow-up commit "net: stmmac: xgmac: enable the timestamp interrupt
for external timestamps" sets TSIE. After that, the interrupt-side caller
seems to have the same window, and the final state of the series does not
appear to close it.

Is something else expected to keep STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR
stable while dwxgmac2_timestamp_status() drains the snapshot FIFO?

>  {
>  	struct mac_device_info *hw = priv->hw;

[ ... ]

> +static bool dwxgmac2_take_tx_timestamp(struct stmmac_priv *priv, u64 *ts)
>  {
> -	void __iomem *ioaddr = hw->pcsr;
> -	u32 value;
> +	struct mac_device_info *hw = priv->hw;
> +	unsigned long flags;
> +	bool found;
> +
> +	spin_lock_irqsave(&hw->ts_status_lock, flags);
> +	if (kfifo_is_empty(&hw->tx_ts))
> +		dwxgmac2_timestamp_status(priv);
> +	found = kfifo_get(&hw->tx_ts, ts);
> +	spin_unlock_irqrestore(&hw->ts_status_lock, flags);
> +
> +	return found;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797505982.git.jjc%40jclark.com
