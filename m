Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381925;
	b=YTKPFafBknPKEeSnkjD84PFuPdYYoKz9ccDf8B0TN1kXrpA2QvGL/rZVUg3Z/TqUy2zx
	 OEDmQt1bPmJQrsQXsIIr5+dGaISpH//5MCPTivjJjLO88Z7hIis9xILUvjqax7HR9oIKa
	 jsDvZS/TeEMRxbkINsnjb7YHRzdHIYA4g/fFkVK/FMwi7OZW0lR47D7TnJHxSPkLGy/Ih
	 F9AuuX1gWb7rcqtXsRUkt/LvatN+LnpKCwp+yuXNK1nJLUfwZaZCazAtXhChjjUdP/sGZ
	 2swdLEhIn3HzVbeJxnJqZc2FDkKDEkLcal5wQ7ZIaokR4MuBymrapTgtGpLSagY1b9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381925;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=shW42s37l+Rp67OjsnqGJU4WelFL/PWbc022FQuiptg=;
	b=QeOUBMuHFdivIoYxvK7boS6cmpQDBi9f9V5SvqzCofIaYeu0BbXDbS9gkBcSghwHVh4t
	 4a4wgVwUhj07al9sPhSWNo1wD5e4s+wKQCqufUrZibnj/je4pZnNoDNvyHKU29ujGuATd
	 fF529KLYfwk2hlm1837DBVdEsg/wHS7l2Gj5tWuyp+hNYn01/20SXPcuDdyFf/DDfF4vH
	 oVQ4haNz6tAOVCDl2KXGgK/g4uI2uA1r1eAbJ+eirkRVURHcCKFQCJdppjmkDrPkBNriE
	 yopFEuMndOyq0ByQj/c2KgVsJqpe0zSwYP7fWNvgKt1g82A/1mwDQD9B4mLH8cdE0ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7G9YTTY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DDC606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7G9YTTY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC95E1F01562;
	Wed, 16 Dec 2026 00:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381925;
	bh=shW42s37l+Rp67OjsnqGJU4WelFL/PWbc022FQuiptg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M7G9YTTYdWRmYxEFmeQnxBnoLcY19I1fOOWYu5mHIyPvMX5nKSrolzncFRrqhwYsU
	 dEvGlD3mzRtjSV9wPmmP9W6b7tf45lCWGarPbofLHQcUfh2rXgzKTZ5U95rOhLVzlX
	 TAByvECS+c1rPlZCItjzuFPJKqg8raoFQfDgtpA4FXeCoiO3rm+EdVlLtmgv7j4Efw
	 NKHw06PhVMn4GvEGtlraCgWigV2kkWINRJflYKe/WwtNwepuQpfn/0xYwq+lwSIXxW
	 BMkvWSA1r2r1vZIiehXLO23LU+8neUr7xFHxGTwBrrzUIHq8ewiy2G8RvY56zotguh
	 USN8TBmd8G98w==
Subject: Re: [PATCH net v2] net: hix5hd2_gmac: fix memory corruption across
 interface reopen
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, shenjian15@huawei.com, shaojijie@huawei.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, p.zabel@pengutronix.de,
 zhangfei.gao@linaro.org
Date: Wed, 16 Dec 2026 00:45:24 +0000
Message-ID: <179738192445.3136.15345729410730498780@kernel.org>
In-Reply-To: <20261213104355.1979878-1-mmyangfl@gmail.com>
References: <20261213104355.1979878-1-mmyangfl@gmail.com>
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

Critical: 0 · High: 2 · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] hix5hd2_wait_tx_drain()
  (drivers/net/ethernet/hisilicon/hix5hd2_gmac.c:298-318) returns void.
- [High] net: hix5hd2_gmac: full TX ring aliases empty in
  hix5hd2_wait_tx_drain()
- [Medium] The commit message says the patch will "Mirror the approach"
  of commit d54b21d82430 ("net: hisilicon: hisi_femac: Stop the receiver…
- [Low] The concern: the fix depends on the optional 'mac_core' reset.

Pre-existing issues:
- [Medium] hix5hd2_free_dma_desc_rings() (lines 848-858) unmaps every
  outstanding TX skb with dma_unmap_single(addr, skb->len,…

--

net: hix5hd2_gmac: fix memory corruption across interface reopen

This patch makes hix5hd2_net_open() reset the MAC core and then restore
the speed/duplex state and the MAC address. In hix5hd2_net_close() it
waits for TX to drain and then sleeps for 30ms before freeing the
rings. The commit message says it mirrors the hisi_femac fix
d54b21d82430.

> diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> index 12a5657653f85..0048d444a12a5 100644
> --- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> +++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> @@ -283,6 +283,40 @@ static inline void hix5hd2_mac_interface_reset(struct hix5hd2_priv *priv)
>  	reset_control_deassert(priv->mac_ifc_rst);
>  }
>  
> +static void hix5hd2_mac_core_reset(struct hix5hd2_priv *priv)
> +{
> +	if (!priv->mac_core_rst)
> +		return;

[Severity: Low]
Does this reset run on every platform the fix is meant for?
hix5hd2_dev_probe() treats mac_core as optional:

	priv->mac_core_rst = devm_reset_control_get(dev, "mac_core");
	if (IS_ERR(priv->mac_core_rst))
		priv->mac_core_rst = NULL;

If the DT has no mac_core reset, hix5hd2_mac_core_reset() silently
does nothing, and the stale fetched descriptors would survive a
reopen.

The in-tree gmac0/gmac1 nodes in hisi-x5hd2.dtsi have no resets
property. However, clk_ether_prepare() in
drivers/clk/hisilicon/clk-hix5hd2.c already pulses the same CRG reset
bits on each clk_prepare_enable() in hix5hd2_net_open(). So this looks
limited to out-of-tree DTs.

Would it be worth warning when mac_core_rst is NULL?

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
> +	while (done != posted && time_before(jiffies, end)) {
> +		usleep_range(50, 100);
> +		done = readl_relaxed(priv->base + TX_RQ_WR_ADDR);
> +	}
> +
> +	if (done != posted)
> +		dev_err(priv->dev, "TX drain timeout, done=%#x posted=%#x\n",
> +			done, posted);
> +
> +	/* Despite the function comment, there's nothing we can do on the drain
> +	 * timeout before interface down, resulting either memory corruption or
> +	 * a system hang - let it be.
> +	 */
> +}

[Severity: High]
Can a completely full TX ring look empty here?

hix5hd2_net_xmit() does not keep a spare slot the way
hix5hd2_rx_refill() does with CIRC_SPACE(). It only stops the queue
when the slot at the write pointer is still occupied:

	pos = dma_cnt(readl_relaxed(priv->base + TX_BQ_WR_ADDR));
	if (unlikely(priv->tx_skb[pos])) {
		...
		netif_stop_queue(dev);
		return NETDEV_TX_BUSY;
	}

So all TX_DESC_NUM slots can be posted. After the last one,
TX_BQ_WR_ADDR wraps back to the same value as TX_RQ_WR_ADDR if the
hardware has not completed anything since. In that state done ==
posted on the first read. hix5hd2_wait_tx_drain() then returns at
once, without the dev_err(), while up to 1024 descriptors are still
owned by the DMA engine.

hix5hd2_net_close() then calls hix5hd2_free_dma_desc_rings(), which
unmaps and frees all of those skbs. The next hix5hd2_net_open() then
asserts mac_core_rst with that TX DMA still pending. According to the
comment above this function, that takes the whole system down.

This looks most likely in exactly the case the drain is meant to
handle. A TX stall fills the ring and stops the queue, dev_watchdog()
fires, and hix5hd2_tx_timeout_task() calls dev_close() and then
dev_open(). A stalled ring is a full ring, so the drain check is
skipped precisely when it matters.

Could the drain distinguish full from empty? One option is to also
look at priv->tx_skb[dma_cnt(posted)], since NAPI and interrupts are
still enabled at that point and reclaim can run. Another is to use
TX_BQ_VLDDESC_CNT, if it really reports the number of outstanding
descriptors. Alternatively, should hix5hd2_net_xmit() reserve one
slot so the two pointers can never alias?

[Severity: High]
What happens when the drain times out? hix5hd2_wait_tx_drain()
returns void, so hix5hd2_net_close() continues either way:

hix5hd2_net_close()
    hix5hd2_wait_tx_drain()        <- times out, only dev_err()
    hix5hd2_port_disable()
    ...
    msleep(30)
    hix5hd2_free_dma_desc_rings()
        dma_unmap_single(..., DMA_TO_DEVICE)
        dev_kfree_skb_any(skb)

That frees TX buffers the DMA engine has not handed back. That is the
use-after-free the commit message says the drain avoids.

The next hix5hd2_net_open() then asserts mac_core_rst unconditionally,
and nothing records that the drain failed. The comment above this
function says a reset with pending DMA "will immediately take the
whole system down".

The TX watchdog recovery path seems likely to hit this sequence:

dev_watchdog()
  hix5hd2_net_timeout()
    schedule_work()
      hix5hd2_tx_timeout_task()
        dev_close() -> hix5hd2_net_close()  (drain times out, rings freed)
        dev_open()  -> hix5hd2_net_open()   (hix5hd2_mac_core_reset())

If TX has really stalled, TX_RQ_WR_ADDR never catches up with
TX_BQ_WR_ADDR. The drain would then time out just before the reset.

On hi3798cv200, mac_core comes from the reset controller, and open did
not assert the core reset before this patch. That makes this sequence
new there.

Could the drain failure be recorded, so that the reset is skipped (or
the buffers are leaked) instead?

> +
>  static void hix5hd2_config_port(struct net_device *dev, u32 speed, u32 duplex)
>  {
>  	struct hix5hd2_priv *priv = netdev_priv(dev);

[ ... ]

> @@ -869,10 +910,16 @@ static int hix5hd2_net_close(struct net_device *dev)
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
>  	hix5hd2_free_dma_desc_rings(priv);

[Severity: Medium]
The commit message says:

    The sibling hisi_femac had the same defect, and was fixed by
    commit d54b21d82430 ("net: hisilicon: hisi_femac: Stop the receiver
    before releasing the RX ring"). Mirror the approach there and reset the
    MAC at open.

Is that accurate? d54b21d82430 added hisi_femac_port_reset() to
hisi_femac_net_close(), just before hisi_femac_free_skb_rings(). After
that, the receiver no longer holds the buffer addresses when they are
freed. hisi_femac_net_open() already reset the port before that commit.

Here, hix5hd2_net_close() still frees every RX/TX skb without a reset.
The only new reset runs at the next hix5hd2_net_open().

The commit message also says hix5hd2_port_disable() does not release
the fetched descriptors. So from this point until the next open, the
hardware still holds RX descriptors that point at freed skbs.

While the interface is down, only three things stop those descriptors
from being used: the cleared PORT_EN/DESC_WR_RD_ENA bits, the
msleep(30), and clk_disable_unprepare().

Could the commit message explain why the femac reset-before-free
ordering was not followed (presumably because of the pending-DMA
hang)? It could also say that safety while the interface is down now
relies on port disable and clock gating rather than a reset.

[Severity: Medium]
This is a pre-existing issue, not one introduced by this patch. The
TX loop in hix5hd2_free_dma_desc_rings() looks wrong for SG skbs:

		desc = priv->tx_rq.desc + i;
		addr = le32_to_cpu(desc->buff_addr);
		dma_unmap_single(priv->dev, addr, skb->len, DMA_TO_DEVICE);

With HAS_CAP_TSO and nr_frags != 0, hix5hd2_net_xmit() sets the
descriptor address to the coherent sg_desc entry:

		addr = priv->tx_ring.phys_addr + pos * sizeof(struct sg_desc);

As a result, the linear and fragment mappings made in
hix5hd2_fill_sg_desc() are never unmapped. A bogus address is also
passed to dma_unmap_single(). hix5hd2_xmit_reclaim() handles this case
through hix5hd2_clean_sg_desc().

For entries the hardware never completed, tx_rq.desc[i] is written by
the hardware and may be stale. So the unmap address can be wrong for
linear skbs as well.

Should the teardown path reuse the reclaim unmap logic?

>  
>  	if (dev->phydev) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213104355.1979878-1-mmyangfl%40gmail.com
