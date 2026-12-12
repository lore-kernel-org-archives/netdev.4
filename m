Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084675;
	b=HEvqOFy/dZy2T2BKw4dcEKAoUGTHeTmjrC1U77MVCD5zeF2B803rjk+RQNJFEHY4npPj
	 Ip7QPLemUxDmd4Rc4Fyqnwcv743xkEBVIb5PuJsInOz/kOaLbke9aA8b2ywVpMcLJjjmR
	 lNm7lLIO6AzXdRv9nQEcG2VDKT3n562AprhfdrBZKEfNZKaAObW5pMgmO4+eQOXoqC9pu
	 9DjKDFvgHIQPl7ff5MdMH1mSX++I9ijqPsHjjELEOof8cYhkhhWiwLznYtgi19t9nHy6H
	 zGHVdfmwnFYl0cTW4WGGhLITpSo0tHI3/odzqaCbqLZKywhqLwarDOMvYTUroPzdt/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084675;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5+k32lAM8nQB5GkZZgLY4BQS6giGN5VZC9gG3M0K10k=;
	b=wG3I+2Luw8q27OuL5GjD45whAtxQP4+5VMjuVxzpjMt66BEbbS1QAtrvh2YKsqKi+gsl
	 2hepl53cRtOe6khS5i/Vm4oWXtBQEU4P5bI+ZuWqcdUy0zqUC2NGqB7Xf7jVQ9FdYgzL4
	 B2qMrUWzOKiIc+SeyGymTCz9mp1Pz1/6NsCbxLVE451H/yZONa+TQj8m/ZaH670x5dnWQ
	 p63f7aAoa+4Uf/J1JIij4Ak48Gpgq8CkB7PV+QEfUC0dJwwwY1Q1rqW0dIYo3w7feRyml
	 YIdHCDQzSX4BBOGJOFOJ/u5sOy36vBcsKKEkXSwCQnAsmkrCwYfMN4v8geb7+GOl0nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFUit9pe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540E4606A680
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFUit9pe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471291F01562;
	Sat, 12 Dec 2026 14:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084674;
	bh=5+k32lAM8nQB5GkZZgLY4BQS6giGN5VZC9gG3M0K10k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CFUit9peqVMOFeSw7pvc5L6/MYUz7TcdkAew/DcKquL7Z890S0W8EILxEhI7B5CXF
	 3FwUwMyTpba6+gf4yMwY5s5glVZ6hBEYC2yS3vCsmC4GrvtCmBd8hALT/l0BIGIKxz
	 C33+2IPb2NF8HcAPhjUF33cXTRkTiscOuEz/6hNm2QwWP9G/XUmxzrnQ3SNoQereXq
	 rPGbN+6j7EKMXz8I/oKP2y1mXHAJRoFUV6UAs/JL4Cb6z3kzu8CgdVr7tEo6H4CLXW
	 0FXq70ahsDnu3rg9/U71Wgob5kTjN3aHkRJlxL7nrlFDFxttc2NrwrPSRzRAXzpScr
	 NUA4LBt/HucPQ==
Subject: Re: [PATCH v3 10/11] net/xsc: add the transmit path
From: netdev-bot+sashiko@kernel.org
To: tianx@yunsilicon.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, leon@kernel.org,
 huangjunxian6@hisilicon.com, weihg@yunsilicon.com, netdev@vger.kernel.org,
 kerneljasonxing@gmail.com
Date: Sat, 12 Dec 2026 14:11:13 +0000
Message-ID: <179708467383.3148.17346235885228432782@kernel.org>
In-Reply-To: <20261208120520.692010-11-tianx@yunsilicon.com>
References: <20261208120520.692010-11-tianx@yunsilicon.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] xsc_poll_tx_cq() (xsc_eth_txrx.c, added by this patch) passes
  its own `budget` argument to napi_consume_skb(skb, budget) and also…
- [Medium] net/xsc: missing release-acquire ordering on sq->cc in
  xsc_poll_tx_cq()
- [Low] xsc_eth_xmit() (xsc_eth_tx.c:23-24) starts with `if
  (!READ_ONCE(adapter->opened)) return NETDEV_TX_BUSY;`.
- [Low] The software TX length guard in xsc_eth_xmit() (`skb->len >
  sq->hw_mtu`, xsc_eth_tx.c:26-27) uses sq->hw_mtu = XSC_ETH_HW_MTU_SEND…

--

net/xsc: add the transmit path

This commit replaces the xmit stub with xsc_eth_xmit(). The new function
maps a linear skb, posts a single-segment WQE to the send queue, rings the
doorbell and accounts the queue through BQL. It also adds xsc_poll_tx_cq()
to reap TX completions, and xsc_free_tx_wqe() to release in-flight skbs
when the SQ is closed.

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c
> new file mode 100644
> index 0000000000000..deb5fef9640ed
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c

[ ... ]

> +netdev_tx_t xsc_eth_xmit(struct sk_buff *skb, struct net_device *netdev)
> +{
> +	struct xsc_adapter *adapter = netdev_priv(netdev);
> +	struct xsc_core_device *xdev = adapter->xdev;
> +	struct xsc_send_wqe_ctrl_seg *cseg;
> +	struct xsc_tx_wqe_info *wi;
> +	struct xsc_sq *sq = &adapter->channel.qp.sq;
> +	struct xsc_tx_wqe *wqe;
> +	u32 ds_num_log = ilog2(xdev->caps.send_ds_num);
> +	dma_addr_t dma_addr;
> +	u16 pi, pc;
> +
> +	if (!READ_ONCE(adapter->opened))
> +		return NETDEV_TX_BUSY;

[Severity: Low]
Is adapter->opened safe to use as a lockless gate here?

xsc_eth_open() and xsc_eth_close() write it with plain stores under
adapter->state_lock. The xmit path never takes that lock, and nothing
gives release/acquire ordering against the SQ state used afterwards
(sq->wqe_info, sq->wq, sq->txq, sq->channel).

The flag also gets out of step with the TX queue state. On open,
xsc_eth_sw_init()->xsc_eth_activate_channel() starts the queue first:

    netdev_tx_reset_queue(psq->txq);
    netif_tx_start_queue(psq->txq);

and only afterwards does xsc_eth_open() do:

    adapter->opened = true;

On close, xsc_eth_close() clears opened while the queue is still
started. netif_tx_disable() only runs later, from xsc_eth_sw_deinit().

Some callers bypass the qdisc, for example netpoll in the re-open window
between netif_tx_start_queue() and opened = true. For them this check is
the only guard. When it fires, NETDEV_TX_BUSY is returned without the
queue being stopped.

Could this check be dropped in favour of the txq start/stop state? If it
has to stay, should it use smp_store_release()/smp_load_acquire()? It
would also need to be set before netif_tx_start_queue(), and the queue
would need to be stopped before NETDEV_TX_BUSY is returned.

> +
> +	if (unlikely(skb_is_nonlinear(skb) || skb->len == 0 ||
> +		     skb->len > sq->hw_mtu))
> +		goto err_drop;

[Severity: Low]
Does sq->hw_mtu match the MTU the device is actually programmed with?

xsc_eth_open_qp_sq() sets it to the fixed 9800-byte constant:

    psq->hw_mtu = XSC_ETH_HW_MTU_SEND;

But xsc_eth_build_nic_netdev() fixes the netdev MTU at 1500:

    netdev->max_mtu = ETH_DATA_LEN;

The device is then programmed through XSC_CMD_OP_SET_MTU with
XSC_SW2HW_MTU(1500), which is 1526 bytes:

    return xsc_eth_set_hw_mtu(xdev, XSC_SW2HW_MTU(adapter->nic_param.mtu),

A linear frame between 1527 and 9800 bytes would pass this check but be
larger than the hardware MTU. Such frames can come from paths that don't
enforce dev->mtu, such as tc mirred redirect or pktgen.

Should this limit come from the configured MTU instead, as mlx5 does for
sq->hw_mtu?

[ ... ]

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
> new file mode 100644
> index 0000000000000..4c34211f97b5a
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c

[ ... ]

> +int xsc_poll_tx_cq(struct xsc_cq *cq, int budget)
> +{

[ ... ]

> +	while (i < budget) {
> +		struct xsc_tx_wqe_info *wi;
> +		struct sk_buff *skb;
> +
> +		cqe = xsc_cqwq_get_cqe(&cq->wq);
> +		if (!cqe)
> +			break;
> +		/* ensure cqe content is read after cqe ownership bit */
> +		dma_rmb();
> +
> +		xsc_cqwq_pop(&cq->wq);
> +		wi = &sq->wqe_info[xsc_wq_cyc_ctr2ix(&sq->wq, sqcc)];
> +
> +		skb = wi->skb;
> +		wi->skb = NULL;
> +		if (skb) {
> +			dma_unmap_single(dev, wi->dma_addr, skb->len,
> +					 DMA_TO_DEVICE);
> +			nbytes += skb->len;
> +			napi_consume_skb(skb, budget);

[Severity: Medium]
Is a plain WRITE_ONCE() enough to hand the reclaimed slots back to
xsc_eth_xmit()?

xsc_poll_tx_cq() runs from NAPI without the TX queue lock, once the
next patch wires it up through xsc_eth_napi_poll(). xsc_eth_xmit()
runs under the txq lock on another CPU.

The completion loop reads wi->skb and wi->dma_addr, clears wi->skb,
and only then publishes the new consumer index here. On the other
side, xsc_sq_free_desc() reads sq->cc with READ_ONCE(). xsc_eth_xmit()
then rewrites the WQE and sq->wqe_info[pi] straight away.

On weakly ordered CPUs, nothing in between orders those accesses
before the sq->cc store. The driver depends on 64BIT || COMPILE_TEST,
so arm64 and riscv are in scope:

- dma_unmap_single() emits no barrier for coherent direct DMA without
  swiotlb.

- napi_consume_skb() for a same-CPU skb with no socket destructor
  only goes through skb_unref() (an smp_rmb()) and
  napi_skb_cache_put().

- The writel() in xsc_update_cq_ci() is dmb(oshst) on arm64, which
  only orders stores. On riscv it is fence w,o, which orders neither
  the earlier loads nor the wi->skb = NULL store against the later
  plain store to sq->cc.

When the ring is full and wraps, xsc_eth_xmit() can see the new
sq->cc and reuse the slot before the completion side is done with it.
What goes wrong depends on which access is delayed:

- The wi->skb load returns the newly posted skb. That skb is then
  unmapped and freed while the device is still reading it.

- The wi->dma_addr load returns the new mapping. The wrong buffer is
  unmapped and the old mapping leaks.

- The wi->skb = NULL store lands after the new skb was stored, so
  that skb and its mapping leak. Its bytes were already charged to BQL
  by __netdev_tx_sent_queue() and are never completed. The accounting
  drifts until the queue wedges.

Should sq->cc be published with smp_store_release() here and read
with smp_load_acquire() in xsc_sq_free_desc()? That is the pattern
described in Documentation/core-api/circular-buffers.rst.

[Severity: High]
Can napi_consume_skb() end up here with a non-zero budget outside NAPI
softirq context?

The budget argument of xsc_poll_tx_cq() is used both as the reclaim bound
(while (i < budget)) and as the value passed to napi_consume_skb(). The
only caller is xsc_eth_napi_poll(), added by the next patch in the
series ("net/xsc: add the receive path"). It ignores the NAPI budget the
core passes in:

    int tx_budget = c->adapter->nic_param.sq_size >> 2;
    ...
    busy = xsc_poll_tx_cq(&c->qp.sq.cq, tx_budget);

netpoll calls the poll routine with budget 0, with IRQs disabled, to mean
"clean the Tx path only". With netconsole bound to this interface, a
printk while the TX queue is stopped or busy leads to:

netpoll_send_skb()
  local_irq_save()
  __netpoll_send_skb()
    netpoll_poll_dev()
      poll_napi()
        poll_one_napi()
          napi->poll(napi, 0)
            xsc_eth_napi_poll(napi, 0)
              xsc_poll_tx_cq(cq, sq_size >> 2)
                napi_consume_skb(skb, non-zero)

The non-zero branch of napi_consume_skb() assumes softirq context:

- It has DEBUG_NET_WARN_ON_ONCE(!in_softirq()).
- It runs skb destructors through skb_release_all().
- It then either calls skb_attempt_defer_free() or puts the skb in the
  per-CPU napi_alloc_cache with napi_skb_cache_put().

If netpoll interrupts a softirq that is using that cache on the same CPU,
could the cache be corrupted, leading to lost or double-freed skbs?

The kerneldoc for napi_consume_skb() says:

    Non-zero @budget must come from the @budget argument passed by the core
    to a NAPI poll function. Note that core may pass budget of 0 to NAPI poll
    for example when polling for netpoll / netconsole.

Should napi_consume_skb() get the NAPI budget, or 0 when the NAPI budget
is 0, separately from the TX reclaim bound?

> +		}
> +
> +		sqcc++;
> +		i++;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120454.692010-1-tianx%40yunsilicon.com
