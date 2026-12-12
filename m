Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117568;
	b=UYZRgY3bnOMIE4A6ry22bAdHofs+uDPyS2qJm3FB92C8J3iLqhMrOOMMQoKbvby7ESHl
	 wdhCI1FVGyLh+EeCBa0K+P2qRxnEAbSZthpSu8KsJVsHO4f8U9xmRECm0OFWTWpPhfMhZ
	 5m3q9C+khoxqJJfaAz9E3hfm44i2vUcKd3vKG+NtLAItTIIvo1dGFWLzp460rc94yrJX1
	 lANGYm65YGQBhyC0Qi9XecKAxHalJCK2F/w4bYglkp3bT/1AaN0iauuelxIfizCWC2Cb1
	 ZSAk55oR0AH7wlIFQI5bO6p62wwmHfMs7K0yA0zoIANUmIhPnyCTUjnt6iu0XAhGCqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117568;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wCsOmBS+jNlegXil0b15BSsgIx32T9cNBSVALQ73K0g=;
	b=rwfmmtI9XIUfM65rRIFc+ZhPkRB4rcFyNag7PrTJvkw6ffsDZ3o18bEJQtwFpet5/fT2
	 6II1F85COF/AL05TIgP2l1UQUu6Q1ImDzTB610EKnIVcqEBlRK5kzzYP1Bbi+OeD13P5A
	 loIwO0n/7+Bvvuz8bKru5GCHnBkL1HuaRbkuM7943D8kNvX3kbWYi7Nlv652ulW+zMjNc
	 ErsP60awQAhbtIsJDjw9EdHiJcd2RRw4I8Gfq1xR/ZoCK4b5M+BQVDV6V1D1rSqiEdG5x
	 kRg8WxFHJHjPKLsdrR8ZYapwPJ+moC2/o1lGE5i1ghS75Coq34RZXYvNJUZmSgds5Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EW1WfXLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2E4606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 23:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EW1WfXLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408071F01562;
	Sat, 12 Dec 2026 23:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797117567;
	bh=wCsOmBS+jNlegXil0b15BSsgIx32T9cNBSVALQ73K0g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EW1WfXLC2nelc1Rj1eGV0XlxW6OJuYv0rjHfMVvw4wGrb+A/nCheqPO7WXCGlzDq9
	 iLGtyG8d1sKsVcZd6B3AbMNcm/T/wFYfERAOVjXJ9Pdvb8oogZqYvaXuXbFoZXkcpL
	 EkzhWzdWFKnpFrEg/tm/4Q0RiRkBfxycNRpAJ9BFYYAAfmUJyyY5/sn7LjoaQ0XnC3
	 a3bGqrWcCuHGqA5/g651XlnQFGzffnpQxfX25/Er/+TMFhuWnafP8CQoZGC+OSOtKc
	 UKeSGHBsCPVcgDvsOkepPGG/mTHrLIZuNsNr2VHXklxzDmJxbEFw8XpKs1Bw2oEymB
	 VYDd6Yska999w==
Subject: Re: [PATCH net] net: hix5hd2_gmac: fix memory corruption across
 interface reopen
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, shenjian15@huawei.com, shaojijie@huawei.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, p.zabel@pengutronix.de,
 zhangfei.gao@linaro.org
Date: Sat, 12 Dec 2026 23:19:26 +0000
Message-ID: <179711756674.3136.15977178684292446857@kernel.org>
In-Reply-To: <20261211230158.1551784-1-mmyangfl@gmail.com>
References: <20261211230158.1551784-1-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On timeout, hix5hd2_wait_tx_drain()
  (drivers/net/ethernet/hisilicon/hix5hd2_gmac.c:298-313) only calls…
- [Medium] The new hix5hd2_mac_core_reset() call in hix5hd2_net_open()
  returns the MAC-block registers in priv->base to their defaults:…
- [Medium] hix5hd2_wait_tx_drain() says it ensures 'no pending DMA
  transactions', but it only compares TX_BQ_RD_ADDR (descriptors the…
- [Medium] net: hix5hd2_gmac: hix5hd2_net_close() stops TX queue before
  napi_disable()
- [Low] net: hix5hd2_gmac: commit message cites ndo_set_mac_address()
  instead of helper
- [Low] net: hix5hd2_gmac: hix5hd2_wait_tx_drain() skips final check on
  timeout

--

net: hix5hd2_gmac: fix memory corruption across interface reopen

This patch resets the MAC core at open time so that descriptors left over
from the previous session are discarded. It also writes the station address
back after the reset. On close, it stops the queue first, waits for the TX
engine to drain and sleeps 30ms for RX before freeing the DMA rings.

> diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> index 12a5657653f85..3489548d0e870 100644
> --- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> +++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c

[ ... ]

> +/* Ensure no pending DMA transactions before resetting, otherwise the
> + * interconnect bus will immediately take the whole system down.
> + */
> +static void hix5hd2_wait_tx_drain(struct hix5hd2_priv *priv)
> +{
> +	unsigned long end = jiffies + msecs_to_jiffies(100);
> +	u32 done, fetched;
> +
> +	do {
> +		fetched = readl_relaxed(priv->base + TX_BQ_RD_ADDR);
> +		done = readl_relaxed(priv->base + TX_RQ_WR_ADDR);
> +		if (done == fetched)
> +			return;

[Severity: Medium]
Is comparing only TX_BQ_RD_ADDR with TX_RQ_WR_ADDR enough to show that no
TX DMA is pending?

The producer pointer is never read here. hix5hd2_net_xmit() advances it:

    pos = dma_ring_incr(pos, TX_DESC_NUM);
    writel_relaxed(dma_byte(pos), priv->base + TX_BQ_WR_ADDR);

Descriptor fetching is also still enabled while this loop runs.
DESC_WR_RD_ENA is only cleared afterwards, in hix5hd2_port_disable():

    hix5hd2_wait_tx_drain(priv);
    hix5hd2_port_disable(priv);

Suppose descriptors have been posted but not yet fetched when ndo_stop
runs. Could the loop return when fetched happens to equal done between two
frames?

The engine could then fetch the next descriptor and start reading its
buffer before port_disable takes effect. That would happen just before
hix5hd2_free_dma_desc_rings() unmaps and frees that skb.

For those never-completed entries, hix5hd2_free_dma_desc_rings() also takes
buff_addr from priv->tx_rq.desc[i]:

    desc = priv->tx_rq.desc + i;
    addr = le32_to_cpu(desc->buff_addr);
    dma_unmap_single(priv->dev, addr, skb->len, DMA_TO_DEVICE);

hix5hd2_net_xmit() writes the real address into tx_bq.desc, so the hardware
has not filled that tx_rq slot in this session. Does the unmap then use a
stale or zero DMA handle?

Would it work to disable fetching first, and then wait until done, fetched
and the posted pointer are all equal?

> +		usleep_range(50, 100);
> +	} while (time_before(jiffies, end));
> +
> +	dev_err(priv->dev, "TX drain timeout, fetched=%#x done=%#x\n",
> +		fetched, done);
> +}

[Severity: Low]
Can this report a timeout even though the drain actually finished?

Suppose the TX engine completes during the last usleep_range(), or the
task is preempted past end while sleeping. Then time_before(jiffies,
end) fails and the loop exits without reading TX_BQ_RD_ADDR and
TX_RQ_WR_ADDR again.

dev_err() then prints "TX drain timeout" with stale fetched and done
values, although the pointers may already match.

Would read_poll_timeout() work here? It does one final read after the
timeout expires. Re-checking the two pointers once after the loop,
before reporting the failure, would also avoid the false timeout.

[Severity: High]
What happens after this timeout? The function returns void, so
hix5hd2_net_close() can't tell that the drain failed, and it keeps going:

hix5hd2_net_close()
    hix5hd2_wait_tx_drain()          <- times out
    hix5hd2_port_disable()
    msleep(30)
    hix5hd2_free_dma_desc_rings()    <- unmaps and frees the TX skbs
    clk_disable_unprepare() x2

The commit message says "Drain the buffers before freeing to avoid possible
use-after-free". Doesn't that use-after-free stay reachable whenever the
drain times out?

The drain is most likely to time out on the watchdog recovery path. That
path runs only after TX has stalled, and it does close and open back to
back:

hix5hd2_tx_timeout_task()
    dev_close(priv->netdev);
    dev_open(priv->netdev, NULL);
        hix5hd2_net_open()
            clk_prepare_enable()
            hix5hd2_mac_core_reset()

Nothing checks that the earlier drain succeeded before the reset. On boards
whose DT provides a mac_core reset, such as the in-tree hi3798cv200, the
reset at open is new in this patch.

The comment above this function says a reset with DMA still pending takes
the whole system down. Could a TX stall that used to be recoverable now
cause that?

Should the timeout be returned to the caller and handled there? One option
is to use the STOP_CMD/FLUSH_CMD bits the driver already defines. Another
is to skip the free and the reset when the drain fails.

A minor point: the loop doesn't read the pointers again after its last
usleep_range(). It can therefore report a timeout even if the drain
finished during that last sleep.

[ ... ]

> @@ -843,6 +872,8 @@ static int hix5hd2_net_open(struct net_device *dev)
>  		return ret;
>  	}
>  
> +	hix5hd2_mac_core_reset(priv);
> +

[Severity: Medium]
Does this reset leave priv->speed and priv->duplex out of sync with the
hardware?

PORT_MODE, MODE_CHANGE_EN and MAC_DUPLEX_HALF_CTRL are in the same register
block as STATION_ADDR, so the reset should clear them as well.
hix5hd2_config_port() is the only function that writes them.
hix5hd2_adjust_link() only calls it when the cached values differ:

    if ((priv->speed != phy->speed) || (priv->duplex != phy->duplex)) {
        hix5hd2_config_port(dev, phy->speed, phy->duplex);

Take a forced link: autoneg off, speed 100, duplex full.
genphy_read_status_fixed() reports the forced values whether the link is up
or down.

So after ifdown/ifup, or after the tx-timeout dev_close() and dev_open(),
would adjust_link always see a match with the old cache and never
reprogram the port?

The MAC would then run at its reset-default speed and duplex while the PHY
runs at the forced speed. The same applies whenever the PHY keeps its link
across close at the same speed. Whether traffic actually breaks depends on
the reset defaults of these registers.

Before this patch, open did no reset on hi3798cv200, so these registers
kept their programmed values. On hix5hd2, clk_ether_prepare() in the clock
driver already pulses the core reset bits.

Would it help to set priv->speed = SPEED_UNKNOWN and priv->duplex =
DUPLEX_UNKNOWN after the reset? Reprogramming the port explicitly would
also work.

Separately, the commit message says:

    The reset also clears the station address registers, so call
    ndo_set_mac_address() to write them back.

The code calls hix5hd2_hw_set_mac_addr() directly, though. Could the
commit message be updated to match?

>  	phy = of_phy_connect(dev, priv->phy_node,
>  			     &hix5hd2_adjust_link, 0, priv->phy_mode);

[ ... ]

> @@ -853,6 +884,7 @@ static int hix5hd2_net_open(struct net_device *dev)
>  
>  	phy_start(phy);
>  	hix5hd2_hw_init(priv);
> +	hix5hd2_hw_set_mac_addr(dev);
>  	hix5hd2_rx_refill(priv);
>  
>  	netdev_reset_queue(dev);

[Severity: Medium]
Does moving netif_stop_queue() ahead of the drain let the queue be
woken again during close?

IRQs and NAPI are still live while hix5hd2_wait_tx_drain() sleeps.
When a TX completion arrives, hix5hd2_poll() runs
hix5hd2_xmit_reclaim(), which does:

    if (unlikely(netif_queue_stopped(priv->netdev)) && pkts_compl)
        netif_wake_queue(priv->netdev);

That clears __QUEUE_STATE_DRV_XOFF. Nothing later in
hix5hd2_net_close() sets it again, and the core close/open paths don't
either. The queue therefore stays awake for the rest of close and into
the next hix5hd2_net_open(), until netif_start_queue().

The qdisc is deactivated by then, but __dev_direct_xmit() (AF_PACKET
with PACKET_QDISC_BYPASS, AF_XDP copy mode) only checks
netif_running(), netif_carrier_ok() and
netif_xmit_frozen_or_drv_stopped(). A sender already past those
checks could call hix5hd2_net_xmit() while
hix5hd2_free_dma_desc_rings() runs, or after the clocks are disabled.

On reopen, __LINK_STATE_START is set before ndo_open. phy_start() can
also raise the carrier from the PHY state machine while
hix5hd2_net_open() is still in hix5hd2_hw_init() and
hix5hd2_rx_refill().

A direct xmit landing in that window calls netdev_sent_queue() before
netdev_reset_queue() zeroes the BQL state. When that frame completes,
wouldn't dql_completed() hit this check?

    BUG_ON(count > num_queued - dql->num_completed);

Before this patch netif_stop_queue() ran after napi_disable(), so the
bit stayed set across close and the following open. Could
netif_tx_disable() (or a second netif_stop_queue()) be added after
napi_disable(), keeping the early stop for the drain?

[Severity: Low]
The commit message says the station address registers are restored by
calling ndo_set_mac_address(), but hix5hd2_net_open() calls the
internal helper hix5hd2_hw_set_mac_addr() directly.

The ndo_set_mac_address hook is hix5hd2_net_set_mac_address(). It takes
a struct sockaddr and goes through eth_mac_addr() before it touches the
hardware, so it is a different path from what the code does here.

Could the commit message be reworded to name hix5hd2_hw_set_mac_addr()
instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211230158.1551784-1-mmyangfl%40gmail.com
