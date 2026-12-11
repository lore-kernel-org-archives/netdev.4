Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977954;
	b=wAuo326nMIWOp1nFCPIRxyO0vuQr3D5DjCrjt5DSwp94XtVrcjQ34fgNbiJtEF3VsRps
	 GQdUxxKDxRgcu/3t+9GN4jrdKda3nzpV+1XM4SUAp7B5KiVexEIK7toamg1MN3VLHqHgb
	 B71cWeuV89s1YCHY+Mp1c35kcgEIS/M6SH50hMzqWm5joIrIwPQNxIdXySsN3Aj/+xywZ
	 Gq5agLfaIWf/3jAh8kXHUN2Q/f0FOTGMb7ygAfmtmuZopc9Ms5e12pD8iyYC6kjdBKqDr
	 XE8Xmy1s5jRNt1ymrVs/5wFjTvaFhGW1q57fp4LNaQC7Sx2ipqweHSF2Yjx/IXQFNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977954;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xcsdgljSy/sI/rqAw9zZKo7IGgMsJgc7T4A6a1ikpKg=;
	b=I0W8AIQIsMjZvN4Q+ajXel8jT2AKVoUFwC/l+nuz4HMKfFUbr2aNI2JXhBfDlq/nZkXY
	 T2y7mE8K/NqHlWx8e5zRz48HPv4nKrAodS478z0pURfAAnBx4X+gsFAdLGccwjoPqYUxm
	 9yJcCJkT/Wzbc62qdzQTPQvPHS32+zB11HDwRMmJGv0G2Wc2aI/bAp+T1ZLJGNp/9mAzC
	 d8pYOe2yPplMHxiwtRNPfWc6iMt4BvNzVnG9aFL0lcgZxT+bNlg7R3uvogR3isQezyRNb
	 5oHIKStd5uNXy0SXJPAqiYjKg/G4ZEDQBtakHTA7IkcOXyIbYXw+tXCdKOaIH2MzZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b1Eh/uWr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD94606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1Eh/uWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5201F0092B;
	Fri, 11 Dec 2026 08:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977954;
	bh=xcsdgljSy/sI/rqAw9zZKo7IGgMsJgc7T4A6a1ikpKg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b1Eh/uWr4wCZhUchHPL4oW2d+9Q/5vKkjFPF8DOWnF2nYE2A7ck6kAMfWU44rWEY8
	 CUWWugsPMbit+daYRNVOh7ljIRKjZctQr/0L3SF8ryn6+utlIMhIoLccLO64uf7FSD
	 136z/tdSfb22PnnpxcxjYtZRXjHZsJbNKlgIOtC5eT/oGMzy6JbIpPBVMLjvWCLkmJ
	 T4gJrYl8EtNDiyKzy1sK+UbiR8ypjSidQMGdnlhx9tyJ0SpGImp/lDcJ5IEZhJTGZk
	 oftmxId5OsMfDmkvIm+GZvbvRdZSnQVQneH3pOVcshHSm23Y09hEg8ug0WW5ZAB0YI
	 X3CiD1mXDMqOQ==
Subject: Re: [PATCH net-next v2 1/3] net: stmmac: dwmac4: do not treat TBU as
 a TX event
From: netdev-bot+sashiko@kernel.org
To: contact@c127.dev
Cc: kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 davem@davemloft.net, andrew+netdev@lunn.ch, maxime.chevallier@bootlin.com,
 me@ziyao.cc, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, zhangfeionline@gmail.com
Date: Fri, 11 Dec 2026 08:32:33 +0000
Message-ID: <179697795306.3148.7699832858397649768@kernel.org>
In-Reply-To: <20261208173011.28240-2-contact@c127.dev>
References: <20261208173011.28240-2-contact@c127.dev>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] dwmac4_dma_interrupt()
  (drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c) can now return…
- [Low] The patch fixes a defect but has no `Fixes:` tag.
- [Low] The patch reverses behaviour that commit 1103d3a5531c introduced
  on purpose ('In my tests with GMAC5 this increased performance.'), and…

--

net: stmmac: dwmac4: do not treat TBU as a TX event

This commit stops dwmac4_dma_interrupt() from reporting the TBU status
bit as TX work. TBUE is not in the default interrupt enable mask, so TBU
is never cleared. On shared interrupts that made TX NAPI get scheduled
on every idle TX channel. The change mirrors the earlier xgmac fix,
305deb54c6c2.

Link: https://lore.kernel.org/netdev/20261014045607.3421104-1-zhangfeionline@gmail.com/

> Commit 1103d3a5531c ("net: stmmac: dwmac4: Also use TBU interrupt to
> clean TX path") made dwmac4_dma_interrupt() report TBU as TX work.
> TBUE is not in the default DMA interrupt mask and only enabled bits
> are cleared, so TBU stays set on every idle TX channel.

[Severity: Low]
Should this carry a Fixes: tag?

1103d3a5531c added the TBU to handle_tx check. It also added the
writel(intr_status & intr_en, ...) write-back, at a time when TBUE was
not in DMA_CHAN_INTR_NORMAL.

The xgmac version of this fix, 305deb54c6c2, has Fixes: 8d07a7930434.
The tag here could be:

Fixes: 1103d3a5531c ("net: stmmac: dwmac4: Also use TBU interrupt to clean TX path")

> On a YT6801 forced to a single MSI, throughput, ping and interrupt rate
> did not change (5 runs each).

[Severity: Low]
The message for 1103d3a5531c said "In my tests with GMAC5 this increased
performance." Could this commit message address that claim?

TBU is sticky, so the removed check made TX completion run on every DMA
interrupt, including RX interrupts. After this patch, TX reclaim depends
on two things. One is TI, which fires every tx_coal_frames when
coalescing is on. The other is the TX coalesce hrtimer.

The only data given is from one YT6801 with a single MSI. Could the
message say whether GMAC4/GMAC5 or TX-heavy workloads were considered?
It could also say that the earlier gain came only from the extra
scheduling.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
> index 02aa1a3dd1e25..55ca172332346 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
> @@ -188,8 +188,6 @@ int dwmac4_dma_interrupt(struct stmmac_priv *priv, void __iomem *ioaddr,
>  		ret |= handle_tx;
>  	}
>  
> -	if (unlikely(intr_status & DMA_CHAN_STATUS_TBU))
> -		ret |= handle_tx;

[Severity: Medium]
Now that TBU no longer adds handle_tx, can dwmac4_dma_interrupt() return
exactly tx_hard_error because of a latched TPS bit?

TXSE (bit 1) is missing from both DMA_CHAN_INTR_DEFAULT_MASK and
DMA_CHAN_INTR_DEFAULT_MASK_4_10. That means TPS is never acknowledged by
this write:

	writel(intr_status & intr_en,
	       ioaddr + DMA_CHAN_STATUS(dwmac4_addrs, chan));

So TPS is just as sticky as TBU. Before this patch, the sticky TBU bit
ORed handle_tx into the return value. Because of that, these checks
could not match even with TPS latched:

stmmac_dma_interrupt():
		} else if (unlikely(status[chan] == tx_hard_error)) {
			stmmac_tx_err(priv, chan);

stmmac_msi_intr_tx():
	} else if (unlikely(status == tx_hard_error)) {
		stmmac_tx_err(priv, chan);

Now take the shared IRQ path (DMA_DIR_RXTX) and a channel with TPS
latched. Suppose an enabled abnormal event such as RBU sets AIS, and
neither TI nor RI is set in that read. The channel then ends up with
ret == tx_hard_error:

	if (unlikely(intr_status & DMA_CHAN_STATUS_AIS)) {
		...
		if (unlikely(intr_status & DMA_CHAN_STATUS_TPS)) {
			x->tx_process_stopped_irq++;
			ret = tx_hard_error;
		}

stmmac_tx_err() then frees all in-flight TX skbs and restarts the ring.
Its own stmmac_stop_tx_dma() call can latch TPS again, so could the
reset repeat on later RBU events?

Several paths stop TX DMA at runtime without a DMA soft reset, which
leaves TPS latched afterwards:

  stmmac_disable_tx_queue(), during XSK pool enable/disable
  stmmac_xdp_release() followed by stmmac_xdp_open(), which never calls
  stmmac_reset()
  stmmac_tx_err() itself

The XSK case looks worse. stmmac_disable_tx_queue() does:

	stmmac_stop_tx_dma(priv, queue);
	__free_dma_tx_desc_resources(priv, &priv->dma_conf, queue);

This frees tx_q->dma_tx and tx_q->tx_skbuff_dma and sets them to NULL.
If a qualifying shared interrupt arrives in that window, would
stmmac_tx_err() walk those arrays from hardirq context?

One part can't be confirmed from the code: whether the hardware sets TPS
when software clears the ST bit. The databook wording suggests it does.

Could the latched TPS be handled here as well? For example, TXSE could
be enabled, or a stale TPS could be kept from being reported as
tx_hard_error.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208173011.28240-1-contact%40c127.dev
