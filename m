Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126255;
	b=jQevRoULSfOEq79ZJvFHZ+i85gttt5bAiCCY+efoVWUZNiMBfUfyb+I9aEbxS1ydfxUA
	 uyTshBH5L+eeqlsC75CjeN7SMsTR7dovmQGmmHnVPoptVxnnHzOZAavXD7AHhX0QxB8Y2
	 XCWPHYtuACjLpaj/CdCrPNU0IRF/e1r+NWg/Y9FmK2eIxegPm/OfAhie7d81cPSMyK6Nv
	 l0W8qtDY0eXy2yW9GpQADrZB3FGv84AkMKgRxE+MrhbB8p9RhixXHQ3+U7va/9AeJkfkD
	 lLSG3BJ3tZilSlH27PwkSjtFMKxEvDBBs8hpQuI2i9y3+wG2NPnAEVpj/dxy5Olptzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126255;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=J4rv50Pp+80cVF3TYGq5WXMGNjZRVsobw8l1uV5M+r8=;
	b=rMB5eD6LSqEGyKZrqHN4G3Xv+/3YVoHk0Z9TDcuamkGeA9NvzdN6+ASE8WWL+qMtrNiP
	 aBLUWywrBrHVxTV75k7fDlkuAKb/jY3bEH2jDJQ4KtjRnCP6s1028t9kyzu0s/UIEb2Jf
	 uy77E1wgReB+iGPVYBFMm0DaGX3YY82MrKW/60xclWd8ZgdpIjUpX3JPmXYvd3ygHEXIe
	 VOCeJ5xd8BohNoAkiIOsQjo0K9PLgSgLheHbHLBHsU52bh0Ye1qQSSct1qLYuzEMMf28a
	 pCFoAphdUw9uF3ZByMfnbjRALSwRzvzaaTb8CnK1mpEj3E3aKU3/lJeqUHcWHjuKoEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFcw9ZE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D29606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFcw9ZE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C991F000D9;
	Thu, 24 Dec 2026 15:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798126254;
	bh=J4rv50Pp+80cVF3TYGq5WXMGNjZRVsobw8l1uV5M+r8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GFcw9ZE68HPVcdLn5WyfWWjnSs2ziIULd9JWMCD33RHeeCssD3qpvkRM/tEpeM3ZB
	 JHCZrlb4W01qV4GlrOerJ8cuvB2z8OH+7PRiKbKC9ffhpCa1Q4xFiI5xnLaZu7qjpE
	 83M5s0dqExxybSfvFjEEKnrDqH8KjlwnKg/VAkDt/lDn1SSUjz18AatGdbVD129NEH
	 YSNtwi8rFbTPcz6quPCk8o3p5VLDpECWY4qVxANDg6/ubyvobxpjGuBoj3WiPYe7Gb
	 gThVH7sZsgzTlw0rkruJCri6NzRcZBAzFBp0VW8Osnq7QdHXQjSEJietu0jMWqCid+
	 HNm+7dhB/MzCA==
Subject:
 Re: [PATCH] net: lan966x: fix ptp_skbs double decrement on a stale TX skb
From: netdev-bot+sashiko@kernel.org
To: m202672221@hust.edu.cn
Cc: netdev@vger.kernel.org, sashal@kernel.org, richardcochran@gmail.com,
 horatiu.vultur@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 M202572300@hust.edu.cn
Date: Thu, 24 Dec 2026 15:30:53 +0000
Message-ID: <179812625381.179043.5813785709931821471@kernel.org>
In-Reply-To: <20261221093024.3047258-1-m202672221@hust.edu.cn>
References: <20261221093024.3047258-1-m202672221@hust.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix reads a freed skb, so the double decrement it claims to
  close can still happen.
- [Low] net: lan966x: Fixes trailer cites stable backport SHA instead of
  mainline

Pre-existing issues:
- [High] lan966x_fdma_xmit() has two early exits that skip
  lan966x_ptp_txtstamp_release() for an skb that…

--

net: lan966x: fix ptp_skbs double decrement on a stale TX skb

This commit moves the stale skb purge in lan966x_ptp_txtstamp_request()
under ptp_ts_id_lock. It also changes lan966x_ptp_txtstamp_release() so
that it only unlinks the skb and drops its slot when skb->next is
non-NULL. The goal is to stop ptp_skbs from being decremented twice when
a stale skb is purged while its xmit is still in flight.

> diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> index 9be2cfe6feeb7..1fd39cf55f5e7 100644
> --- a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> +++ b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
> @@ -413,9 +413,16 @@ int lan966x_ptp_txtstamp_request(struct lan966x_port *port,
>  	if (rew_op != IFH_REW_OP_TWO_STEP_PTP)
>  		return 0;
>  
> -	purged = lan966x_ptp_txtstamp_old_release(port);
> -
>  	spin_lock_irqsave(&lan966x->ptp_ts_id_lock, flags);
> +

[Severity: Low]
This is a metadata issue only, with no effect on the code.

The Fixes: tag cites 33575065401d. That looks like the stable tree
backport of "net: lan966x: release the in-flight slot of a stale TX
skb", not the mainline commit. It carries an [ Upstream commit
074caa30a627... ] line and the stable maintainer's sign-off, and it is
not an ancestor of the base this patch applies to. The stable tooling,
and anyone resolving the tag with git log or git show against mainline,
will not find the commit that introduced the problem.

The lan966x->ptp_skbs -= purged accounting that this patch moves under
ptp_ts_id_lock came in with 074caa30a627 in mainline. Could the trailer
be changed to the mainline SHA in v2?

    Fixes: 074caa30a627 ("net: lan966x: release the in-flight slot of a stale TX skb")

[ ... ]

> +	purged = lan966x_ptp_txtstamp_old_release(port);
>  	lan966x->ptp_skbs -= purged;

[ ... ]

> @@ -445,9 +452,22 @@ void lan966x_ptp_txtstamp_release(struct lan966x_port *port,
>  	unsigned long flags;
>  
>  	spin_lock_irqsave(&lan966x->ptp_ts_id_lock, flags);
> -	port->ts_id--;
> -	lan966x->ptp_skbs--;
> -	skb_unlink(skb, &port->tx_skbs);
> +

[ ... ]

> +	spin_lock(&port->tx_skbs.lock);
> +	if (skb->next) {
> +		__skb_unlink(skb, &port->tx_skbs);
> +		port->ts_id--;
> +		lan966x->ptp_skbs--;
> +	}

[Severity: High]
Can this check read a freed skb in the same race the commit message
describes?

lan966x_ptp_txtstamp_request() puts the caller's skb on port->tx_skbs
with skb_queue_tail() and takes no extra reference. The queue entry and
the in-flight ndo_start_xmit therefore share a single reference.

The netdev has NUM_PRIO_QUEUES TX queues, and lan966x_port_xmit() calls
lan966x_ptp_txtstamp_request() before it takes lan966x->tx_lock. CPU A
can stall past LAN966X_PTP_TIMEOUT, either in lan966x_port_inj_ready() or
while waiting on tx_lock. During that stall, CPU B can send a two-step
frame on another txq of the same port:

CPU A
lan966x_port_xmit()
  lan966x_ptp_txtstamp_request()
    skb_queue_tail(&port->tx_skbs, skb);
  spin_lock(&lan966x->tx_lock);
  lan966x_port_ifh_xmit()
    lan966x_port_inj_ready()      <- stalls for more than 10ms

CPU B
lan966x_port_xmit()
  lan966x_ptp_txtstamp_request()
    lan966x_ptp_txtstamp_old_release()
      __skb_unlink(skb, &port->tx_skbs);
      dev_kfree_skb_any(skb);

lan966x_ptp_txtstamp_old_release() runs with irqs disabled, so
dev_kfree_skb_any() goes through dev_kfree_skb_irq_reason(). That
function reuses skb->next as the completion_queue link:

    skb->next = __this_cpu_read(softnet_data.completion_queue);

net_tx_action() then frees the object shortly afterwards.

When CPU A resumes, lan966x_port_ifh_xmit() keeps copying skb->data into
the injection FIFO. If the xmit then fails, this test reads skb->next
from the freed skb. The value is non-NULL whenever the completion_queue
was non-empty, for example when two skbs are purged in one walk, or
after the slab object has been reused.

If the branch is taken, __skb_unlink() writes through prev == NULL or
through stale pointers. ptp_skbs and ts_id are also decremented a second
time, which is the u16 wrap this patch is meant to fix.

After that, the release: path in lan966x_fdma_xmit() calls
dev_kfree_skb_any() on the same skb. In the non-FDMA case,
lan966x_port_ifh_xmit() returns NETDEV_TX_BUSY, so the qdisc requeues
the freed skb.

The free in lan966x_ptp_txtstamp_old_release() predates this patch, but
this patch is meant to handle the purged-while-in-flight case. Moving the
purge under ptp_ts_id_lock doesn't change the outcome, since the skb is
still freed while the xmit path owns the pointer.

Would it work better to have the queue hold its own reference? That
would mean skb_get() on enqueue and kfree_skb() on every unlink in
lan966x_ptp_txtstamp_old_release(), lan966x_ptp_irq_handler() and
lan966x_ptp_txtstamp_release(). Another option is to not let an skb age
out until its ndo_start_xmit has handed it off.

> +	spin_unlock(&port->tx_skbs.lock);
> +
>  	spin_unlock_irqrestore(&lan966x->ptp_ts_id_lock, flags);
>  }

[Severity: High]
This is a pre-existing issue, not something introduced by this patch.
lan966x_fdma_xmit() has two early exits that skip
lan966x_ptp_txtstamp_release(). In both cases,
lan966x_ptp_txtstamp_request() has already queued the skb on
port->tx_skbs and counted it in ptp_skbs:

drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c:lan966x_fdma_xmit() {
	...
	next_to_use = lan966x_fdma_get_next_dcb(tx);
	if (next_to_use < 0) {
		netif_stop_queue(dev);
		return NETDEV_TX_BUSY;
	}

	if (skb_put_padto(skb, ETH_ZLEN)) {
		dev->stats.tx_dropped++;
		return NETDEV_TX_OK;
	}
	...
}

On NETDEV_TX_BUSY, the qdisc requeues the skb and lan966x_port_xmit()
calls lan966x_ptp_txtstamp_request() again. That call runs
skb_queue_tail() on an skb that is still linked. If the skb was the tail,
doesn't __skb_insert() leave skb->next == skb->prev == skb?

That would count qlen and ptp_skbs twice. The skb_queue_walk_safe() in
lan966x_ptp_irq_handler() would then loop forever in hardirq with
tx_skbs.lock held whenever the ts_id doesn't match. Unlinking the
self-looped skb also leaves the list head pointing at it after it has
been freed.

A full TX DCB ring is normal under load, so two-step PTP frames in FDMA
mode can reach this. Each requeue also inflates ptp_skbs permanently,
and enough of them can pin it at LAN966X_MAX_PTP_ID.

When skb_put_padto() fails, it frees the skb while the skb is still
linked on port->tx_skbs. lan966x_ptp_txtstamp_old_release() or
lan966x_ptp_irq_handler() later dereference it and free it again. Every
L2 PTP frame is shorter than ETH_ZLEN, but this only happens on
allocation failure.

Should these two exits also call lan966x_ptp_txtstamp_release(), the way
the release: label does?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221093024.3047258-1-m202672221%40hust.edu.cn
