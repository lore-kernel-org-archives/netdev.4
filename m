Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403052;
	b=hfRFt5uWK2vF1hldftN5ryeVdvCFvnH8AXwroV+WZwykx1B+tfvQagBcJvsdkWDlG9RI
	 6R/Y4yg9ut2HZj3RINGBW5KVkYTExacA19WN9vSQbdNQ1cA9mlKjuj0rcW9R2jTSsB3x+
	 XqZdB9DXYFyDZe0ZAh3X7uMFwJ4YQYgdn/klArfmdAKmpDPgOS9mWAPE6hb1fXgsyr2RB
	 NzMU3D8Jv81x6LVMg0gpuMqteQq9VKuWxSZ/a28fze/85toPKpL+XjzI5KAJ4xI5Wg59W
	 yVtVNnIfYO58qIqFm54lzMrkQ1q/j8xQkXQjaEVWXs3WN0bdLbg4xuF+O7rMG5P8Q5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403052;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FlszrY0M8/wdC7l3CQkJ8/akACbo39JfKnz3UyInVU4=;
	b=lH/rneFGi1JineV8kL4N0sn1IZ54rZqrOcJSJET5+cDH8M7T4elzEdx+ZGxNQ+3PSbLR
	 Zxmayhpgj/JwmIbT70GYM2BywdXUr8Kvry/hK+Vv/UYDS39tYhCqpLV35P9rUWwpW8aju
	 RGWRGJRUazX7OfnwuXrywofInJqTrz0+QFvNxkzWTX4d+kg3nvgzRB5vXNuJHDm4dbpVH
	 UdBLxNCZyBuRxv/EA57h+ZTxFrZK/GYP0eXDrhRFQKoYAIzxKOaKXpO5QlzjNu0ausQ9+
	 olMsQINbac/5Elj+AnQevdndb76G3x6gCh1UHYiIWSttxRpNr7fSfMEKdbdpEQoAx7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhUgmEi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55C6606A6A4
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhUgmEi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1532D1F0157C;
	Wed, 16 Dec 2026 06:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403052;
	bh=FlszrY0M8/wdC7l3CQkJ8/akACbo39JfKnz3UyInVU4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XhUgmEi5x7gkMhapgSBhUfwY4rEWZUSud3KPbSLir48pcN2pNDgvEdUheT53reMsC
	 Nx6AbADY4U/jTnfemOpavyciQ7dhdpzlyfDrpp9bfh3zi5pQ8liJi2Rp8R1PIveLBO
	 klh7VwKoy/FZYJcU35b4ygQwQex58grg7uZgwjKRQy/SWIqaQ8NeFN2Bw5NeeOaoch
	 JIaYIbPT210F2iu1kweWl5ddNfezBc2Ew0Wm004c0sWQputz58wJLg2zO+vdpblTey
	 ejvAfcnJDd5FTA6yhi5/0wE1jnWMKXcS7QOKhbNosdzpJVcMxWVdn4FMFG8JBqiykH
	 QrsK5zI7SDClg==
Subject: Re: [PATCH net-next v11 13/14] net: ethernet: cortina: Release
 partial RX frames on stop
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:31 +0000
Message-ID: <179740305160.3136.8183352241978613704@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-13-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-13-ecc01681f695@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit fixes a regression from a known commit but has no
  Fixes: tag.

Pre-existing issues:
- [High] gmac_stop() calls hrtimer_cancel(&port->rx_coalesce_timer) as
  its first step (line 2284).

--

net: ethernet: cortina: Release partial RX frames on stop

This commit frees the partially assembled fragment skb held in napi->skb
when gmac_stop() runs. Without this, a later reopen gets the stale skb back
from napi_get_frags(). The discarded frame is counted in rx_dropped under
the RX stats seqcount, using the irqsave helpers.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 4162570f8b399..12fa3e730189e 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -2279,12 +2279,19 @@ static int gmac_open(struct net_device *netdev)
>  static int gmac_stop(struct net_device *netdev)
>  {
>  	struct gemini_ethernet_port *port = netdev_priv(netdev);
> +	unsigned long flags;
>  
>  	hrtimer_cancel(&port->rx_coalesce_timer);
>  	netif_tx_stop_all_queues(netdev);
>  	gmac_disable_tx_rx(netdev);
>  	gmac_stop_dma(port);
>  	napi_disable(&port->napi);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Can
rx_coalesce_timer be re-armed after this hrtimer_cancel() in gmac_stop()?

The port IRQ is still requested, and RX may still be unmasked, until
gmac_enable_irq(netdev, 0) and free_irq() run later in gmac_stop(). When
rx_coalesce_nsecs is non-zero, gmac_irq() does this:

	if (val & (DEFAULT_Q0_INT_BIT << netdev->dev_id)) {
		gmac_enable_rx_irq(netdev, 0);

		if (!port->rx_coalesce_nsecs) {
			napi_schedule(&port->napi);
		} else {
			...
			hrtimer_start(&port->rx_coalesce_timer, ktime,
				      HRTIMER_MODE_REL);
		}
	}

This can happen in two ways:

- A packet arrives before gmac_disable_tx_rx() and gmac_stop_dma().
- The NAPI poll that napi_disable() waits for calls
  napi_complete_done() -> gmac_enable_rx_irq(netdev, 1) while the RX status
  bit is set again.

Nothing cancels the timer after that. gmac_set_coalesce() sets
rx_coalesce_nsecs from ethtool rx-usecs * 1000 with no upper bound. So the
timer can stay pending for seconds after ndo_stop.

If the interface is reopened in that window, gmac_open() calls
hrtimer_setup(). __hrtimer_setup() then memsets a timer that is still
linked in the hrtimer base timerqueue. Can that corrupt the timerqueue?

gmac_open() also calls hrtimer_setup() after gmac_enable_irq(netdev, 1).
That means gmac_irq() could arm the timer just before it is wiped.

If the port is removed instead, the call chain is
gemini_ethernet_port_remove() -> unregister -> ndo_stop. The
devm-allocated netdev and its embedded port are then freed while the timer
is still pending. Would gmac_coalesce_delay_expired() then dereference
freed memory?

DEFAULT_RX_COALESCE_NSECS is 0, so this path needs a non-zero ethtool -C
rx-usecs setting first.

> +	if (port->rx_skb) {
> +		napi_free_frags(&port->napi);
> +		flags = u64_stats_update_begin_irqsave(&port->rx_stats_syncp);
> +		port->stats.rx_dropped++;
> +		u64_stats_update_end_irqrestore(&port->rx_stats_syncp, flags);
> +	}
>  	port->rx_skb = NULL;

[Severity: Low]
Should this patch have a Fixes: tag?

The port->rx_skb = NULL line in gmac_stop() came from commit 06937db21ee3
("net: ethernet: cortina: Make RX SKB per-port"). Before that commit, the
in-progress skb was a static in gmac_rx() that was never cleared on stop.
On the next frame, the start-of-frame path in gmac_rx() released the stale
napi->skb:

		if (word3.bits32 & SOF_BIT) {
			if (skb) {
				napi_free_frags(&port->napi);

Now that gmac_stop() clears port->rx_skb, that check is skipped.
gmac_skb_if_good_frame() -> napi_get_frags() then returns the stale skb.
That is the failure this commit message describes.

Commit 06937db21ee3 has its own Fixes: tag and went in through the net
tree, so stable trees have probably picked it up. Would adding this tag
let stable trees pick up the fix as well?

  Fixes: 06937db21ee3 ("net: ethernet: cortina: Make RX SKB per-port")

>  	port->rx_frag_nr = 0;
>  	port->rx_dropping = false;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
