Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805286;
	b=Sc+4NosCZn9B3uT0+MaXNuxnrXChrC1slGJ9kFM8pQxEMyjwPI1Q+hKgJa0dioXTK26T
	 SQJOao/eeY9tcDiWhI+yZFGbSkbqXRD50fKQHzw//G4IK6Tx5ebDS3fMwcekZaX+SwpqG
	 BWiczP81DbFJ4Z1nlC01jbisGHuCTgbrx2rf5KPBzOmU8an/16vfplxoX9r38dChAYO+g
	 T023nHK7Cnz4szubMKyvyTIjUh8FBnvsGimycPG9JeMmSlIhQ0cT7S9dcWhTeLnCK2vQE
	 P62IdRUi0KBddar3+RSiJO6Huq1l7prTk7hM2I1KmecYQlnkcKKMJjbRFwhAQQdHCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805286;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5yFezZPtdbhi799NpAK0mNd6FSwLAya4iT0IFDHJ0ro=;
	b=TN9FrGOaY74EhnEnmRDNovHp+redn9IPkMXmA8iGNKZSPbpURf9jzRdv63VA3UnwpEAp
	 jI2ayYVJwxrBR1HA1MvJox+JxsrOL+qDur2kHyvl1TGm99feHvc6iq4CWYWxZN9eF/QkN
	 /fLcllvrL966IMi+62/dZU9UVAwHAlCDSdzry9d9rROnYK0WuWznBDLEqP9lmkJOJhNqw
	 +Re7PTiE74qh+CX8m6i/LYc/Ut0P4MMwjw8lRYI8uDG9lBFx0hyVQjWyDlsGAs9a6Cnr5
	 RYfLKOPsm6qD0TvLdLqV5990/lm+6+HuIQUq/6/vUnnNg9o6R/DDCJpmInsJPyY057A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Htbyv38Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33940606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Htbyv38Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334DF1F000D9;
	Sun, 20 Dec 2026 22:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797805285;
	bh=5yFezZPtdbhi799NpAK0mNd6FSwLAya4iT0IFDHJ0ro=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Htbyv38QrtECmF+7167pKjq42+dI9CcXL2t1Mixttln4/Scuo58Zojz6Y+Y/U/VIl
	 7MipC4SMYeYENvsZ/BHWNj45IyOOzTxjqKL/LZp5F5Z3Y4AgyUr0J6FxrNLsIAZWrQ
	 iklrWm6uad/KLxTsUD++D4Hmz46aKvR/bvW6oZ6pX0SVze31uuZqokWdmFbpxq3PKp
	 6mZyhqRxd7Ssi1YS9c3Fyzo80TcDhzQtCCXe8yjCL9w9VNi8giFOmZ5SfMtdjxx7V+
	 Q3d1nXYSRpTmFqSLeucwhXgcL6oupAlgsIy/xCAkLdMvEBcL14pTi67ZFsohOmq2IH
	 JjoAE5kYA/Zyw==
Subject: Re: [PATCH net v3] net: hix5hd2_gmac: fix memory corruption across
 interface reopen
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, shenjian15@huawei.com, shaojijie@huawei.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, p.zabel@pengutronix.de,
 zhangfei.gao@linaro.org
Date: Sun, 20 Dec 2026 22:21:24 +0000
Message-ID: <179780528474.3147.15543762421107724717@kernel.org>
In-Reply-To: <20261216220729.3247246-1-mmyangfl@gmail.com>
References: <20261216220729.3247246-1-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The open-time reset, which the fix depends on, does nothing on
  the SoC named in the commit message.
- [High] When hix5hd2_wait_tx_drain() times out, it only logs and returns
  void, so nothing records that the drain failed.
- [Medium] net: hix5hd2_gmac: hix5hd2_net_close() drains TX before
  stopping TX queue
- [Low] hix5hd2_net_close() waits a fixed msleep(30) before
  hix5hd2_free_dma_desc_rings() unmaps and frees the RX buffers.
- [Low] hix5hd2_wait_tx_drain() says that when done == posted, checking
  tx_skb[dma_cnt(done)] tells a full ring apart from a drained one.
- [Low] hix5hd2_net_open() now resets the MAC core while the device IRQ
  (requested with devm_request_irq() in probe) is live and…
- [Low] hix5hd2_wait_tx_drain() reads priv->tx_skb[dma_cnt(done)] with
  plain, unlocked loads.

--

net: hix5hd2_gmac: fix memory corruption across interface reopen

This patch resets the MAC core in hix5hd2_net_open() so that descriptors
the hardware fetched in a previous session are discarded. It also adds a
TX drain wait and a fixed 30ms RX delay to hix5hd2_net_close() before the
ring buffers are freed. After the reset it reprograms the MAC address and
clears the cached speed/duplex.

> diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> index 12a5657653f85..b023c49812f5f 100644
> --- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> +++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> @@ -283,6 +283,44 @@ static inline void hix5hd2_mac_interface_reset(struct hix5hd2_priv *priv)
>  	reset_control_deassert(priv->mac_ifc_rst);
>  }
>  
> +static void hix5hd2_mac_core_reset(struct hix5hd2_priv *priv)
> +{
> +	if (!priv->mac_core_rst)
> +		return;

[Severity: High]
Does the open-time reset take effect on the SoC named in the commit
message?

hix5hd2_dev_probe() turns a missing reset into NULL:

	priv->mac_core_rst = devm_reset_control_get(dev, "mac_core");
	if (IS_ERR(priv->mac_core_rst))
		priv->mac_core_rst = NULL;

The binding documents the reset as optional. The in-tree Hi3716cv200 nodes
in arch/arm/boot/dts/hisilicon/hisi-x5hd2.dtsi list only a clock:

	gmac0: ethernet@1840000 {
		compatible = "hisilicon,hix5hd2-gmac", "hisilicon,hisi-gmac-v1";
		reg = <0x1840000 0x1000>,<0x184300c 0x4>;
		interrupts = <0 71 4>;
		clocks = <&clock HIX5HD2_MAC0_CLK>;
		clock-names = "mac_core";
		status = "disabled";
	};

gmac1 is the same. On these boards hix5hd2_mac_core_reset() returns early,
so the reopen sequence is the same as it was before the patch.

hix5hd2_net_close() frees every rx_skb[]. As the commit message notes,
hix5hd2_port_disable() does not release descriptors the hardware has
already fetched.

On reopen, hix5hd2_hw_init()->hix5hd2_set_desc_addr() rewrites only the
start address and depth registers, not the RD/WR pointers. Then
hix5hd2_rx_refill() fills only the free space starting from the stale
pointer:

	start = dma_cnt(readl_relaxed(priv->base + RX_FQ_WR_ADDR));
	end = dma_cnt(readl_relaxed(priv->base + RX_FQ_RD_ADDR));
	num = CIRC_SPACE(start, end, RX_DESC_NUM);

On these boards, after hix5hd2_port_enable(), can the MAC still DMA
received frames into the freed RX buffers? Stale TX_BQ entries could
likewise make the MAC transmit from freed memory.

Would it be better to reset or flush at close, as hisi_femac does in
commit d54b21d82430, or to fail or fall back when the reset line is
absent?

> +
> +	reset_control_assert(priv->mac_core_rst);
> +	reset_control_deassert(priv->mac_core_rst);
> +}
> +
> +/* Ensure no pending DMA transactions before resetting, otherwise the
> + * interconnect bus will immediately take the whole system down.
> + */
> +static void hix5hd2_wait_tx_drain(struct hix5hd2_priv *priv)
> +{
> +	unsigned long end = jiffies + msecs_to_jiffies(100);
> +	u32 done, posted;
> +
> +	posted = readl_relaxed(priv->base + TX_BQ_WR_ADDR);
> +	done = readl_relaxed(priv->base + TX_RQ_WR_ADDR);
> +	/* done == posted also matches a full ring; consult the software table
> +	 * to tell it apart from a fully drained one.
> +	 */
> +	while ((done != posted || priv->tx_skb[dma_cnt(done)]) &&
> +	       time_before(jiffies, end)) {
> +		usleep_range(50, 100);
> +		done = readl_relaxed(priv->base + TX_RQ_WR_ADDR);
> +	}

[Severity: Low]
Does the tx_skb[] check always tell a full ring apart from a drained one?

hix5hd2_net_xmit() refuses a packet only when tx_skb[pos] is non-NULL, so
all TX_DESC_NUM slots can be outstanding at once. Suppose the hardware
completes all of them before NAPI reclaims any, and TX_RQ_WR_ADDR is
allowed to wrap fully onto TX_RQ_RD_ADDR. Then hix5hd2_xmit_reclaim()
computes:

	num = CIRC_CNT(end, start, TX_DESC_NUM);

as 0, and tx_skb[] is never cleared.

The loop then sees done == posted with tx_skb[done] still set. It would
wait the full 100ms and print a false "TX drain timeout" for a ring that
has actually drained.

[Severity: Low]
This loop reads priv->tx_skb[] with no lock and no READ_ONCE(). NAPI is
still enabled here, because hix5hd2_net_close() calls this before
hix5hd2_irq_disable() and napi_disable(). hix5hd2_xmit_reclaim() writes
the same slots under netif_tx_lock():

	priv->tx_skb[pos] = NULL;

Would KCSAN report this as a data race? It looks harmless in practice,
since usleep_range() forces a reload on each pass, but an annotation might
be worth adding.

> +
> +	if (done != posted || priv->tx_skb[dma_cnt(done)])
> +		dev_err(priv->dev, "TX drain timeout, done=%#x posted=%#x\n",
> +			done, posted);
> +
> +	/* Despite the function comment, there's nothing we can do on the drain
> +	 * timeout before interface down, resulting either memory corruption or
> +	 * a system hang - let it be.
> +	 */
> +}

[Severity: High]
What happens after the drain times out? The function returns void, so
neither hix5hd2_net_close() nor the next open learns that it failed.

hix5hd2_net_close() then calls hix5hd2_free_dma_desc_rings(), which unmaps
and frees TX skbs the hardware has not completed. That is the
use-after-free the commit message says the drain is meant to avoid.

The next hix5hd2_net_open() then calls hix5hd2_mac_core_reset()
unconditionally. The comment above this function says that takes the
system down if DMA is still pending.

The driver's TX watchdog is the path most likely to hit this:

hix5hd2_net_timeout()
  schedule_work(&priv->tx_timeout_task)

hix5hd2_tx_timeout_task()
  dev_close()
    hix5hd2_net_close()
      hix5hd2_wait_tx_drain()         <- times out, TX is stuck
      hix5hd2_free_dma_desc_rings()
  dev_open()
    hix5hd2_net_open()
      hix5hd2_mac_core_reset()

This path runs exactly when TX has made no progress for watchdog_timeo
(6 * HZ). Before this patch, this recovery path never reset the core.

On SoCs that wire up the reset line, such as the in-tree hi3798cv200.dtsi,
could this turn a TX stall into a system hang?

The commit message doesn't mention this trade-off. Would it be safer to
reset only after a successful drain? Another option is to keep the
in-flight buffers and skip or escalate the reset when the drain fails.

[ ... ]

> @@ -843,6 +881,12 @@ static int hix5hd2_net_open(struct net_device *dev)
>  		return ret;
>  	}
>  
> +	mutex_lock(&priv->bus->mdio_lock);
> +	hix5hd2_mac_core_reset(priv);
> +	mutex_unlock(&priv->bus->mdio_lock);

[Severity: Low]
Can hix5hd2_interrupt() run while the core is held in reset here?

The IRQ is requested with devm_request_irq() in probe and stays live.
mdio_lock only keeps out MDIO users.

In hix5hd2_net_close(), hix5hd2_irq_disable() runs before napi_disable().
That means a hix5hd2_poll() on another CPU can still do this after close
has cleared ENA_PMU_INT:

	napi_complete_done(napi, work_done);
	hix5hd2_irq_enable(priv);

When the clocks come back on in the next open, a pending interrupt could
run hix5hd2_interrupt() on another CPU. It would access RAW_PMU_INT
between reset_control_assert() and reset_control_deassert().

Before this patch, the core reset ran only in probe, before the IRQ was
requested.

> +
> +	priv->speed = SPEED_UNKNOWN;

[ ... ]

> @@ -869,10 +914,16 @@ static int hix5hd2_net_close(struct net_device *dev)
>  {
>  	struct hix5hd2_priv *priv = netdev_priv(dev);
>  
> +	hix5hd2_wait_tx_drain(priv);
>  	hix5hd2_port_disable(priv);
>  	hix5hd2_irq_disable(priv);
>  	napi_disable(&priv->napi);
>  	netif_stop_queue(dev);
> +
> +	/* Wait RX drained. There's no observable registers, so wait a short
> +	 * period of time, as what the vendor does.
> +	 */
> +	msleep(30);

[Severity: Medium]
hix5hd2_wait_tx_drain() runs before the TX queue is stopped. Can
hix5hd2_net_xmit() still post new descriptors after the drain has
sampled TX_BQ_WR_ADDR?

By the time ndo_stop is called, __dev_close_many() has cleared
__LINK_STATE_START. dev_deactivate_many() has also swapped the qdiscs
to noop_qdisc. Neither step sets DRV_XOFF on the txq or takes
HARD_TX_LOCK.

Some callers bypass the qdisc and go through __dev_direct_xmit(),
such as AF_PACKET with PACKET_QDISC_BYPASS and AF_XDP in generic mode.
__dev_direct_xmit() checks netif_running() first. After taking
HARD_TX_LOCK it only checks netif_xmit_frozen_or_drv_stopped(). A
sender that passed the netif_running() check before close, and was
preempted before HARD_TX_LOCK(), can therefore still reach
hix5hd2_net_xmit().

In hix5hd2_net_close() the drain reads posted only once.
netif_stop_queue() runs only after hix5hd2_port_disable(),
hix5hd2_irq_disable() and napi_disable(), and nothing waits for an
in-flight HARD_TX_LOCK holder.

A late submission could land after the drain has returned. Its skb
would then be unmapped and freed by hix5hd2_free_dma_desc_rings()
while the hardware may still fetch it. It could also race with the
free loop itself, or touch registers after clk_disable_unprepare().
The drain this patch adds does not cover that case.

Would calling netif_tx_disable() before the drain close this window?
NAPI is still running at that point, though.
hix5hd2_xmit_reclaim() calls netif_wake_queue() whenever the queue is
stopped and packets have completed, so the queue could be woken again
during the drain.

Does the close path need to keep TX reclaim from waking the queue
first? Alternatively, should the drain do the reclaim itself after
NAPI is disabled?

[Severity: Low]
Is the "no observable registers" comment accurate? This file defines
several stop/flush and RX FIFO registers that are never used:

	#define STOP_CMD			0x05e8
	#define BITS_TX_STOP			BIT(1)
	#define BITS_RX_STOP			BIT(0)
	#define FLUSH_CMD			0x05eC
	...
	#define RX_CFF_NUM_REG			0x05f0
	#define PMU_FSM_REG			0x05f8
	#define RX_FIFO_PKT_IN_NUM		0x05fc
	#define RX_FIFO_PKT_OUT_NUM		0x0600

Could one of these confirm that the RX engine is idle before
hix5hd2_free_dma_desc_rings() unmaps and frees the RX buffers? As written,
only a fixed delay protects them.

>  	hix5hd2_free_dma_desc_rings(priv);
>  
>  	if (dev->phydev) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216220729.3247246-1-mmyangfl%40gmail.com
