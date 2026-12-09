Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817821;
	b=gZS1ppQOdWHS2l50tvvsLyNzErdhCiwR8EBEXxENU1oKBgtUCAq8LQOU8YcVdCkSVBJn
	 ynk5Fam/Kj1lw+jeBetjjS76HG7aDKHwn7I/VGNt1t1gVd9wu/lpz+p46r65UhKKcenDR
	 ROXN7I/mqy6wJlw/3N0fhOg0hLOB4tcKbaZdS3sOCUOzFG1crEoSdw+HCSoh1zCtsyHhC
	 8LBlwZ+DUJ5f1nFdMg7VePtFCSshWhCOMiLM9g4+h07Cs3DqGR+uSmeciWrlLbddY0FlS
	 7w1KCzO+zVYBDc38wW+eP6NSu5A2SSkVpXn6baDMTka7bR9es/eCWqH/71JsdD5V38Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817821;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jeYwfqxX+Xn9QadeJq8TZLTdm67DDrFJUHCkimxYJ6w=;
	b=Hkwja4Hdh/b7g7VHoVVShJkHkyyQRcxPteGHKh6kRHwKyAwO8I8prndHV4eu/8RNR4Wz
	 yGwPjJWosxWYyGCUt+X3JGyjTcCAxIipVoZ77Q39xMpQy4Jq20046uuOYWp0f9ohUoWmP
	 iQNd7XmLbBHJ579001DCIqf9JQHEk7QSaqUoxY5AbanARLOaMozoLDiuZOUxIElaavyVr
	 COnqmeujihPXeE/jnGTeAdukyek6KNlq8tRBrh3Mh6xPVf/lvcjdPqjdJ4yQu5k4SxXd8
	 TBt0fg1Umx6iu3pCa+4F3CTsP0YepUCzk+3hzlYrWDQJXcIhV8W/LRp+wXCh9TOx9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzgCslBm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FE1606A686
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzgCslBm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB5331F00936;
	Wed,  9 Dec 2026 12:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817820;
	bh=jeYwfqxX+Xn9QadeJq8TZLTdm67DDrFJUHCkimxYJ6w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RzgCslBm/cHKvoe5L2MtGpl901NX/DQ62ucqqmRVADkOjKFlI5ODfsXa7zDt2pUw8
	 npACNAeiZl5jZaIq3rGKtF8RkMHmHGidjI0vjGcL2W6Q+aHPIUbyHkimZ8utbyW2KA
	 C51KikOgMWjpATMqGq5pJTkonDNxhnzaXHGR6WLFzh2I5ys3lZPCGjXO0ODVs8+7vV
	 bG32Fby8dl3hzHexPYL+KS5gTJodO5174BTgokUxEp1lpFY1T6LJovMR94C+HHBbXI
	 cDduv+WwAYGywl2HSKw7k8S9BdI7NDc41ET4SOw+A7SfpT6whgwvW1RZp7ULZRIkjV
	 kZcLBjZqqoE9w==
Subject: Re: [PATCH net v2 4/4] net: hix5hd2_gmac: keep TX/RX queues alive
 across a close
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, shenjian15@huawei.com, shaojijie@huawei.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, zhangfei.gao@linaro.org,
 lidongpo@hisilicon.com
Date: Wed, 09 Dec 2026 12:03:39 +0000
Message-ID: <179681781932.3148.160896490375629431@kernel.org>
In-Reply-To: <20261206110034.4094717-5-mmyangfl@gmail.com>
References: <20261206110034.4094717-5-mmyangfl@gmail.com>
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

Critical: 0 · High: 1 · Medium: 5 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch moves the buffer release from close to device removal,
  but it does not quiesce the hardware at that point either.
- [Medium] The driver's only TX recovery, hix5hd2_net_timeout() ->
  hix5hd2_tx_timeout_task(), is dev_close() + dev_open() under RTNL.
- [Medium] TX skbs still in tx_skb[] at ifdown are now held for as long
  as the interface stays down.
- [Medium] The commit message says the block cannot be quiesced before a
  free without a disruptive reset, but the driver's own register map…
- [Medium] Keeping rx_skb[]/tx_skb[] (indexed by ring position) across
  close/open is correct only if the hardware RD/WR pointers of all four…
- [Medium] net: hix5hd2_gmac: hix5hd2_net_open() enables IRQs before
  napi_schedule()
- [Low] The commit message does not state the hardware assumption the new
  design depends on, and it describes the pre-patch impact only vaguely.

--

net: hix5hd2_gmac: keep TX/RX queues alive across a close

With this patch, hix5hd2_net_close() no longer frees the RX/TX buffers.
They are now released from hix5hd2_destroy_hw_desc_queue() when the
device is removed. The patch also drops netdev_reset_queue() from
hix5hd2_net_open(), schedules NAPI once after the reopen, and destroys
the hardware queues before the SG queue on teardown.

> hix5hd2_net_close() frees the buffers while the block still holds
> prefetched descriptors. On Hi3716cv200 the descriptors consumed at the
> next open carried the previous session's stamps and the received frames
> came up as slab garbage, indicating possible memory corruption.

[Severity: Low]
Could the commit message state the hardware assumption this design relies
on?

The retained rx_skb[] and tx_skb[] arrays are indexed by hardware ring
position. hix5hd2_rx_refill() refills only
CIRC_SPACE(RX_FQ_WR_ADDR, RX_FQ_RD_ADDR), and hix5hd2_net_xmit() uses
TX_BQ_WR_ADDR. This only works if the RD/WR pointer registers survive two
things: the clk_disable_unprepare() calls in close, and the
START_ADDR/DEPTH reprogramming in hix5hd2_hw_init().

If the pointers do persist, wasn't the pre-patch impact larger than
"possible memory corruption"?

Every RX descriptor between RD and WR still pointed at an skb freed in
close, and refill never rewrote those descriptors. So the DMA into freed
memory looks deterministic.

TX descriptors between TX_BQ_RD and TX_BQ_WR pointed at freed, unmapped
skbs that the hardware could still transmit. That could leak kernel
memory onto the wire.

> Do not release the buffers at close; keep them until the device goes
> away. The sibling hisi_femac had the same defect, and was fixed by
> commit d54b21d82430 ("net: hisilicon: hisi_femac: Stop the receiver
> before releasing the RX ring"), which resets the port before freeing
> its ring. This one, however, has no equivalent: the interface reset
> leaves the prefetched descriptors in place, and the reset that clears
> the queue state also resets the switch-fabric port the MAC feeds, so
> neither can serve to quiesce the block before a free.

[Severity: Medium]
Were the stop and flush controls already defined in this driver
considered? The register map has them, but nothing ever writes them:

#define STOP_CMD			0x05e8
#define BITS_TX_STOP			BIT(1)
#define BITS_RX_STOP			BIT(0)
#define FLUSH_CMD			0x05eC
#define BITS_TX_FLUSH_CMD		BIT(5)
#define BITS_RX_FLUSH_CMD		BIT(4)
#define BITS_TX_FLUSH_FLAG_DOWN		BIT(3)
#define BITS_TX_FLUSH_FLAG_UP		BIT(2)
...

The driver also defines per-queue REG_EN override bits for the
hardware-owned pointers: BITS_RX_FQ_RD_ADDR_EN, BITS_RX_BQ_WR_ADDR_EN,
BITS_TX_BQ_RD_ADDR_EN and BITS_TX_RQ_WR_ADDR_EN.

Suppose stop, then flush (polling the FLUSH_FLAG bits), then a pointer
rewind works on this IP. Then a stop, flush and free sequence could
replace keeping the buffers forever. It would also cover the remove and
rebind path, let ndo_stop release TX skbs, and give ndo_tx_timeout a
real recovery.

I'm going only by the register names here. Could the commit message
explain why these controls can't be used?

> diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> index 106356a1d2645..850675fb3d132 100644
> --- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> +++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
> @@ -860,13 +860,17 @@ static int hix5hd2_net_open(struct net_device *dev)
>  	hix5hd2_hw_init(priv);
>  	hix5hd2_rx_refill(priv);
>  

[Severity: Medium]
Keeping rx_skb[] and tx_skb[] across close and open is only correct if
the RD/WR pointers of all four queues survive two things: the clock
gating in hix5hd2_net_close(), and the reprogramming done here.
hix5hd2_hw_init() rewrites DEPTH and START_ADDR for every queue:

hix5hd2_hw_init()
    hix5hd2_set_desc_depth(priv, RX_DESC_NUM, TX_DESC_NUM);
    hix5hd2_set_desc_addr(priv);

Before this patch, close emptied every slot, so this did not matter. Now
the RX free queue is kept nearly full, so roughly 1023 of the 1024
rx_skb[] entries are still held at reopen.

What happens if writing START_ADDR/DEPTH resets the queue offsets on any
supported variant (hisi-gmac-v1, hisi-gmac-v2, hi3516a)?

hix5hd2_rx_refill() would read WR == RD == 0, find rx_skb[0] occupied,
and break without posting any buffer:

	for (i = 0, pos = start; i < num; i++) {
		if (priv->rx_skb[pos]) {
			break;

hix5hd2_net_xmit() would read TX_BQ_WR_ADDR == 0, hit the retained
tx_skb[0], and return NETDEV_TX_BUSY. The retained skbs at other
positions would not be reclaimed until remove.

The commit says it was validated only on Hi3716cv200. Has this been
checked on the other variants?

> -	netdev_reset_queue(dev);
>  	netif_start_queue(dev);
>  	napi_enable(&priv->napi);

[Severity: Medium]
Does this change what the TX watchdog recovery can clear? The only
recovery is a close and open cycle:

hix5hd2_net_timeout()
  schedule_work(&priv->tx_timeout_task)
    hix5hd2_tx_timeout_task()
        dev_close(priv->netdev);
        dev_open(priv->netdev, NULL);

Before this patch, close freed every tx_skb[] entry through
hix5hd2_free_dma_desc_rings(), and open reset BQL here. That cleared the
ring-full check in hix5hd2_net_xmit():

	if (unlikely(priv->tx_skb[pos])) {
		dev->stats.tx_dropped++;
		dev->stats.tx_fifo_errors++;
		netif_stop_queue(dev);
		return NETDEV_TX_BUSY;
	}

It also cleared BQL's STACK_XOFF. netif_start_queue() only clears
DRV_XOFF.

After this patch, close keeps tx_skb[] and open no longer resets BQL. The
new napi_schedule() can only reclaim entries the hardware reported in
TX_RQ. hix5hd2_xmit_reclaim() also calls netif_wake_queue() only when
pkts_compl is non-zero.

Suppose the software and hardware TX state have diverged, for example
through lost completions or an engine that makes no progress. Would the
occupied slot then keep returning NETDEV_TX_BUSY, with the BQL in-flight
bytes stuck?

If so, the watchdog would fire every 6 seconds until the driver is
unbound. Each time it would repeat phy_disconnect()/of_phy_connect() and
flap the link.

Whether the old cycle really recovered depends on how the hardware
behaves. Either way, the commit message does not mention this change to
the recovery path.

[ ... ]

> @@ -878,7 +882,9 @@ static int hix5hd2_net_close(struct net_device *dev)
>  	hix5hd2_irq_disable(priv);
>  	napi_disable(&priv->napi);
>  	netif_stop_queue(dev);
> -	hix5hd2_free_dma_desc_rings(priv);
> +	/* The buffers stay owned across a close; release them with the rings on
> +	 * device removal.
> +	 */

[Severity: Medium]
How long are the TX skbs left in tx_skb[] at ifdown held after this?

Close disables the port, IRQs and NAPI, and gates the clocks. After that,
only two places free these skbs: hix5hd2_xmit_reclaim() after the next
open, and hix5hd2_destroy_hw_desc_queue() at device removal. This
includes entries the hardware has already completed (between
TX_RQ_RD_ADDR and TX_RQ_WR_ADDR), which could safely be reclaimed here.

Each skb with skb->sk keeps sk_wmem_alloc raised, so a closed socket
cannot finish __sk_free(). The socket and its netns reference stay
pinned.

Moving the netdev out of a namespace closes it. If it is not brought up
again, could that netns stay pinned indefinitely?

For TCP, an fclone held by the driver makes skb_still_in_host_queue()
suppress retransmits. That can stall flows that fail over to another
route.

MSG_ZEROCOPY skbs keep their user pages pinned, and their completions
are not delivered.

The commit message mentions only the BQL side effect of keeping TX
buffers. Could the entries that have already completed at least be
reclaimed at close?

[ ... ]

> @@ -1003,6 +1009,8 @@ static void hix5hd2_destroy_hw_desc_queue(struct hix5hd2_priv *priv)
>  {
>  	int i;
>  
> +	hix5hd2_free_dma_desc_rings(priv);
> +
>  	for (i = 0; i < QUEUE_NUMS; i++) {
>  		if (priv->pool[i].desc) {
>  			dma_free_coherent(priv->dev, priv->pool[i].size,

[ ... ]

> @@ -1311,9 +1319,9 @@ static void hix5hd2_dev_remove(struct platform_device *pdev)
>  	mdiobus_unregister(priv->bus);
>  	mdiobus_free(priv->bus);
>  
> +	hix5hd2_destroy_hw_desc_queue(priv);

[Severity: High]
Does this move the free-while-prefetched problem from close to remove
rather than fix it?

unregister_netdev() runs hix5hd2_net_close(), which disables the port
and gates the clocks but issues no stop, flush or reset. This call then
unmaps and frees every rx_skb[] and tx_skb[] buffer through
hix5hd2_free_dma_desc_rings(), and frees the four coherent rings.

On the next bind, the only step that clears queue state is in
hix5hd2_dev_probe():

static inline void hix5hd2_mac_core_reset(struct hix5hd2_priv *priv)
{
	if (!priv->mac_core_rst)
		return;
	...

mac_core_rst is NULL when DT has no mac_core reset. The gmac0 and gmac1
nodes in arch/arm/boot/dts/hisilicon/hisi-x5hd2.dtsi have no resets
property:

		gmac0: ethernet@1840000 {
			compatible = "hisilicon,hix5hd2-gmac", "hisilicon,hisi-gmac-v1";
			reg = <0x1840000 0x1000>,<0x184300c 0x4>;
			interrupts = <0 71 4>;
			clocks = <&clock HIX5HD2_MAC0_CLK>;
			clock-names = "mac_core";
			status = "disabled";
		};

Consider an unbind/bind or rmmod/insmod followed by ifup. Wouldn't
hix5hd2_hw_init() and hix5hd2_port_enable() let the block consume the
previous binding's prefetched descriptors?

By the commit message's own model, the block would then DMA received
frames into skb data freed at remove. It could also transmit freed
memory.

The new instance also starts with rx_skb[] and tx_skb[] all NULL, while
the hardware RD/WR pointers persist. Could hix5hd2_rx() and
hix5hd2_xmit_reclaim() then hit "inconsistent rx_skb" or "inconsistent
tx_skb"? If they do, they would stop advancing RX_BQ_RD_ADDR and
TX_RQ_RD_ADDR, and the rings would stall.

>  	if (HAS_CAP_TSO(priv->hw_cap))
>  		hix5hd2_destroy_sg_desc_queue(priv);
> -	hix5hd2_destroy_hw_desc_queue(priv);
>  	of_node_put(priv->phy_node);
>  	free_netdev(ndev);
>  }

[ ... ]

> @@ -860,13 +860,17 @@ static int hix5hd2_net_open(struct net_device *dev)
>  	hix5hd2_hw_init(priv);
>  	hix5hd2_rx_refill(priv);
>  
> -	netdev_reset_queue(dev);
>  	netif_start_queue(dev);
>  	napi_enable(&priv->napi);
>  
>  	hix5hd2_port_enable(priv);
>  	hix5hd2_irq_enable(priv);
>  
> +	/* Buffers retained across a close, but hix5hd2_hw_init() discarded any
> +	 * pending interrupt status; process any outstanding packets now.
> +	 */
> +	napi_schedule(&priv->napi);
> +
>  	return 0;
>  }
>  

[Severity: Medium]
Is it safe to schedule NAPI here after hix5hd2_irq_enable() has
already unmasked DEF_INT_MASK in ENA_PMU_INT?

The usual NAPI contract is that the device interrupt stays masked
while NAPI is scheduled, and the poll routine unmasks it when it
completes. With the new ordering, hix5hd2_port_enable() lets the block
resume the descriptors retained across the close, so completions are
likely to be raised right away.

hix5hd2_interrupt() can fire between hix5hd2_irq_enable() and this
napi_schedule(), or while the scheduled hix5hd2_poll() is running. In
either case it reads and acks RAW_PMU_INT and writes ENA_PMU_INT at the
same time as hix5hd2_poll() does the same, with no locking between
them.

The NAPI core does not lose the event. napi_schedule_prep() sets
NAPIF_STATE_MISSED, and napi_complete_done() then reschedules and
returns false. However, hix5hd2_poll() ignores that return value:

	if (work_done < budget) {
		napi_complete_done(napi, work_done);
		hix5hd2_irq_enable(priv);
	}

So it unmasks interrupts while NAPI is still scheduled, and the same
window opens again on the next poll. work_done only counts RX packets,
so TX-only completions always take this path.

Under steady traffic, wouldn't this keep producing redundant hardirqs
and extra polls? That would defeat interrupt mitigation until the link
goes idle. The same applies to the reopen done by
hix5hd2_tx_timeout_task().

Would it be better to drop hix5hd2_irq_enable() from
hix5hd2_net_open()? The scheduled poll could then unmask interrupts
once it has drained the outstanding descriptors. On the poll side,
hix5hd2_irq_enable() would also need to run only when
napi_complete_done() returns true.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206110034.4094717-1-mmyangfl%40gmail.com
