Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938417;
	b=dt6nAhw69wjxhjYXV8tMalsENgixxX7f9q+FVsoyAjIQR0pIsQVzbAfT5Y+98yqv1kd1
	 BIOp3+OyuHHH85bQ1kM+E/2xC6taR5fu7xL8oIP65fQ2LW+KeyhJHfmnCNolm/E+YZ/JK
	 pqqVtRlEdhPYcQsYMVEM0Cxui4RAIY9mY+ww1SgiG4GWLU0EA2wBU9kXlABGcTE2qShKy
	 JPUKZCg+zYWaaCvpFIGi62vkdoRc/Hd9h2lB/XpNU9YFegoLR9HxOmIgZdsJaX49UcNFL
	 vi7gXSImaU1HGuYrmBcqYFjjB4j7gC86bkr1FzpjDS+4v3ivqzdt8PNGMqJQMw5n7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938417;
	h=DMARC-Filter:DKIM-Signature:To:Content-Type:X-Lms-Return-Path:Cc:
	 Date:In-Reply-To:Message-Id:Mime-Version:References:Received:
	 X-Original-From:User-Agent:From:Subject:Content-Transfer-Encoding;
	bh=QUE7rHbj8qXl9Qu+4r9I0SfH28KqIn6Igc43WL9PHIQ=;
	b=M7bN1khdf8nkwZHaxlXgYJLz5cMTQMeKX56Z6BwKaZUVehBHH/qt5WYFHK2VjPRgKcOZ
	 k43yJFlH73CaqVsgeUNKkWiGyiE9freTXxYMilZlE726u6MC/Eau710QbJP4Q4zANrBHy
	 VCQr6DBkAjIvH90w4fHewlYJjY8AEHh7JcCABg4Xpf28+a3jB87CGPROPNjq1blTVewAO
	 rPjNC8O8jBhNK6QgVOhOF4OMZZeN0Fo/06w8NUXMWhUvw7zZ7vEtPfzXQpfzVIjcJS/hS
	 i17x2E2HajVhnvm+/I3JZJlWOu7ZHFKfMXx/wvHdCGlbY3aWdw8ZWwSpCZFEHi95Pag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=TutbFFZh;
	arc=none smtp.remote-ip=209.127.231.18
Received: from va-2-18.ptr.blmpb.com (va-2-18.ptr.blmpb.com [209.127.231.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E020606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E020606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=TutbFFZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797938411; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=QUE7rHbj8qXl9Qu+4r9I0SfH28KqIn6Igc43WL9PHIQ=;
 b=TutbFFZhUFLowVsJA+CLl7M8ajvdfRaRzNRw6mkh7CIzcOb0fQNeVvmFLWAST07qcYC1Uf
 /GU6z4ip9Xmlp91nukVf0FF2VSVxv+v2eN904i4VuMvL/hWhBluEt5am6pwJYyxC9Z9kjr
 aIyKhwsfEOUgFh9yhMoOnu2zYc3sZnvT+u+k9mNWKLDoLhu7irU6036SgSTzTxk188wJPW
 pCg9LPlc8cUr49vwEel6qcLXR8zmLvPnVhL9hgl8K1LWim3J77IoTrdsJyDw0stgOrx4kH
 lU63X4JsgJuAXQC2P37N4d/z43g17aOESUH6a5D6BJ2jmeeVZo0fH5kln+NIIg==
To: <netdev-bot+sashiko@kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b2a5ce8+5ddff2+vger.kernel.org+tianx@yunsilicon.com>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Date: Tue, 22 Dec 2026 19:20:06 +0800
In-Reply-To: <179708467383.3148.17346235885228432782@kernel.org>
Message-Id: <6bf2480b-4b63-4993-a24b-5e78e9999fb6@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208120520.692010-11-tianx@yunsilicon.com> <179708467383.3148.17346235885228432782@kernel.org>
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 19:20:07 +0800
X-Original-From: Xin Tian <tianx@yunsilicon.com>
User-Agent: Mozilla Thunderbird
From: "Xin Tian" <tianx@yunsilicon.com>
Subject: Re: [PATCH v3 10/11] net/xsc: add the transmit path
Content-Transfer-Encoding: quoted-printable

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] xsc_poll_tx_cq() (xsc_eth_txrx.c, added by this patch) passes
>    its own `budget` argument to napi_consume_skb(skb, budget) and also=E2=
=80=A6
> - [Medium] net/xsc: missing release-acquire ordering on sq->cc in
>    xsc_poll_tx_cq()
> - [Low] xsc_eth_xmit() (xsc_eth_tx.c:23-24) starts with `if
>    (!READ_ONCE(adapter->opened)) return NETDEV_TX_BUSY;`.
> - [Low] The software TX length guard in xsc_eth_xmit() (`skb->len >
>    sq->hw_mtu`, xsc_eth_tx.c:26-27) uses sq->hw_mtu =3D XSC_ETH_HW_MTU_SE=
ND=E2=80=A6
>
> --
>
> net/xsc: add the transmit path
>
> This commit replaces the xmit stub with xsc_eth_xmit(). The new function
> maps a linear skb, posts a single-segment WQE to the send queue, rings th=
e
> doorbell and accounts the queue through BQL. It also adds xsc_poll_tx_cq(=
)
> to reap TX completions, and xsc_free_tx_wqe() to release in-flight skbs
> when the SQ is closed.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c b/driv=
ers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c
>> new file mode 100644
>> index 0000000000000..deb5fef9640ed
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c
> [ ... ]
>
>> +netdev_tx_t xsc_eth_xmit(struct sk_buff *skb, struct net_device *netdev=
)
>> +{
>> +	struct xsc_adapter *adapter =3D netdev_priv(netdev);
>> +	struct xsc_core_device *xdev =3D adapter->xdev;
>> +	struct xsc_send_wqe_ctrl_seg *cseg;
>> +	struct xsc_tx_wqe_info *wi;
>> +	struct xsc_sq *sq =3D &adapter->channel.qp.sq;
>> +	struct xsc_tx_wqe *wqe;
>> +	u32 ds_num_log =3D ilog2(xdev->caps.send_ds_num);
>> +	dma_addr_t dma_addr;
>> +	u16 pi, pc;
>> +
>> +	if (!READ_ONCE(adapter->opened))
>> +		return NETDEV_TX_BUSY;
> [Severity: Low]
> Is adapter->opened safe to use as a lockless gate here?
>
> xsc_eth_open() and xsc_eth_close() write it with plain stores under
> adapter->state_lock. The xmit path never takes that lock, and nothing
> gives release/acquire ordering against the SQ state used afterwards
> (sq->wqe_info, sq->wq, sq->txq, sq->channel).
>
> The flag also gets out of step with the TX queue state. On open,
> xsc_eth_sw_init()->xsc_eth_activate_channel() starts the queue first:
>
>      netdev_tx_reset_queue(psq->txq);
>      netif_tx_start_queue(psq->txq);
>
> and only afterwards does xsc_eth_open() do:
>
>      adapter->opened =3D true;
>
> On close, xsc_eth_close() clears opened while the queue is still
> started. netif_tx_disable() only runs later, from xsc_eth_sw_deinit().
>
> Some callers bypass the qdisc, for example netpoll in the re-open window
> between netif_tx_start_queue() and opened =3D true. For them this check i=
s
> the only guard. When it fires, NETDEV_TX_BUSY is returned without the
> queue being stopped.
>
> Could this check be dropped in favour of the txq start/stop state? If it
> has to stay, should it use smp_store_release()/smp_load_acquire()? It
> would also need to be set before netif_tx_start_queue(), and the queue
> would need to be stopped before NETDEV_TX_BUSY is returned.
 =C2=A0 We will drop the opened check from the xmit path and rely on the TX=
 queue
 =C2=A0 start/stop state instead: the queue is stopped at init and started =
after
 =C2=A0 enable_nic_hca. The link event handler will keep checking opened.
>> +
>> +	if (unlikely(skb_is_nonlinear(skb) || skb->len =3D=3D 0 ||
>> +		     skb->len > sq->hw_mtu))
>> +		goto err_drop;
> [Severity: Low]
> Does sq->hw_mtu match the MTU the device is actually programmed with?
>
> xsc_eth_open_qp_sq() sets it to the fixed 9800-byte constant:
>
>      psq->hw_mtu =3D XSC_ETH_HW_MTU_SEND;
>
> But xsc_eth_build_nic_netdev() fixes the netdev MTU at 1500:
>
>      netdev->max_mtu =3D ETH_DATA_LEN;
>
> The device is then programmed through XSC_CMD_OP_SET_MTU with
> XSC_SW2HW_MTU(1500), which is 1526 bytes:
>
>      return xsc_eth_set_hw_mtu(xdev, XSC_SW2HW_MTU(adapter->nic_param.mtu=
),
>
> A linear frame between 1527 and 9800 bytes would pass this check but be
> larger than the hardware MTU. Such frames can come from paths that don't
> enforce dev->mtu, such as tc mirred redirect or pktgen.
>
> Should this limit come from the configured MTU instead, as mlx5 does for
> sq->hw_mtu?
 =C2=A0 We will initialize sq->hw_mtu from XSC_SW2HW_MTU(adapter->nic_param=
.mtu)
 =C2=A0 instead of the fixed XSC_ETH_HW_MTU_SEND value, and drop that const=
ant.
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c b/dr=
ivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
>> new file mode 100644
>> index 0000000000000..4c34211f97b5a
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
> [ ... ]
>
>> +int xsc_poll_tx_cq(struct xsc_cq *cq, int budget)
>> +{
> [ ... ]
>
>> +	while (i < budget) {
>> +		struct xsc_tx_wqe_info *wi;
>> +		struct sk_buff *skb;
>> +
>> +		cqe =3D xsc_cqwq_get_cqe(&cq->wq);
>> +		if (!cqe)
>> +			break;
>> +		/* ensure cqe content is read after cqe ownership bit */
>> +		dma_rmb();
>> +
>> +		xsc_cqwq_pop(&cq->wq);
>> +		wi =3D &sq->wqe_info[xsc_wq_cyc_ctr2ix(&sq->wq, sqcc)];
>> +
>> +		skb =3D wi->skb;
>> +		wi->skb =3D NULL;
>> +		if (skb) {
>> +			dma_unmap_single(dev, wi->dma_addr, skb->len,
>> +					 DMA_TO_DEVICE);
>> +			nbytes +=3D skb->len;
>> +			napi_consume_skb(skb, budget);
> [Severity: Medium]
> Is a plain WRITE_ONCE() enough to hand the reclaimed slots back to
> xsc_eth_xmit()?
>
> xsc_poll_tx_cq() runs from NAPI without the TX queue lock, once the
> next patch wires it up through xsc_eth_napi_poll(). xsc_eth_xmit()
> runs under the txq lock on another CPU.
>
> The completion loop reads wi->skb and wi->dma_addr, clears wi->skb,
> and only then publishes the new consumer index here. On the other
> side, xsc_sq_free_desc() reads sq->cc with READ_ONCE(). xsc_eth_xmit()
> then rewrites the WQE and sq->wqe_info[pi] straight away.
>
> On weakly ordered CPUs, nothing in between orders those accesses
> before the sq->cc store. The driver depends on 64BIT || COMPILE_TEST,
> so arm64 and riscv are in scope:
>
> - dma_unmap_single() emits no barrier for coherent direct DMA without
>    swiotlb.
>
> - napi_consume_skb() for a same-CPU skb with no socket destructor
>    only goes through skb_unref() (an smp_rmb()) and
>    napi_skb_cache_put().
>
> - The writel() in xsc_update_cq_ci() is dmb(oshst) on arm64, which
>    only orders stores. On riscv it is fence w,o, which orders neither
>    the earlier loads nor the wi->skb =3D NULL store against the later
>    plain store to sq->cc.
>
> When the ring is full and wraps, xsc_eth_xmit() can see the new
> sq->cc and reuse the slot before the completion side is done with it.
> What goes wrong depends on which access is delayed:
>
> - The wi->skb load returns the newly posted skb. That skb is then
>    unmapped and freed while the device is still reading it.
>
> - The wi->dma_addr load returns the new mapping. The wrong buffer is
>    unmapped and the old mapping leaks.
>
> - The wi->skb =3D NULL store lands after the new skb was stored, so
>    that skb and its mapping leak. Its bytes were already charged to BQL
>    by __netdev_tx_sent_queue() and are never completed. The accounting
>    drifts until the queue wedges.
>
> Should sq->cc be published with smp_store_release() here and read
> with smp_load_acquire() in xsc_sq_free_desc()? That is the pattern
> described in Documentation/core-api/circular-buffers.rst.

 =C2=A0 We will publish sq->cc with smp_store_release() in xsc_poll_tx_cq()=
 and
 =C2=A0 read it with smp_load_acquire() in xsc_sq_free_desc().

> [Severity: High]
> Can napi_consume_skb() end up here with a non-zero budget outside NAPI
> softirq context?
>
> The budget argument of xsc_poll_tx_cq() is used both as the reclaim bound
> (while (i < budget)) and as the value passed to napi_consume_skb(). The
> only caller is xsc_eth_napi_poll(), added by the next patch in the
> series ("net/xsc: add the receive path"). It ignores the NAPI budget the
> core passes in:
>
>      int tx_budget =3D c->adapter->nic_param.sq_size >> 2;
>      ...
>      busy =3D xsc_poll_tx_cq(&c->qp.sq.cq, tx_budget);
>
> netpoll calls the poll routine with budget 0, with IRQs disabled, to mean
> "clean the Tx path only". With netconsole bound to this interface, a
> printk while the TX queue is stopped or busy leads to:
>
> netpoll_send_skb()
>    local_irq_save()
>    __netpoll_send_skb()
>      netpoll_poll_dev()
>        poll_napi()
>          poll_one_napi()
>            napi->poll(napi, 0)
>              xsc_eth_napi_poll(napi, 0)
>                xsc_poll_tx_cq(cq, sq_size >> 2)
>                  napi_consume_skb(skb, non-zero)
>
> The non-zero branch of napi_consume_skb() assumes softirq context:
>
> - It has DEBUG_NET_WARN_ON_ONCE(!in_softirq()).
> - It runs skb destructors through skb_release_all().
> - It then either calls skb_attempt_defer_free() or puts the skb in the
>    per-CPU napi_alloc_cache with napi_skb_cache_put().
>
> If netpoll interrupts a softirq that is using that cache on the same CPU,
> could the cache be corrupted, leading to lost or double-freed skbs?
>
> The kerneldoc for napi_consume_skb() says:
>
>      Non-zero @budget must come from the @budget argument passed by the c=
ore
>      to a NAPI poll function. Note that core may pass budget of 0 to NAPI=
 poll
>      for example when polling for netpoll / netconsole.
>
> Should napi_consume_skb() get the NAPI budget, or 0 when the NAPI budget
> is 0, separately from the TX reclaim bound?
 =C2=A0 Good catch. We will add a separate napi_budget parameter to=20
xsc_poll_tx_cq() and pass
 =C2=A0 the real budget from the NAPI poll function to napi_consume_skb(),

 =C2=A0 independent of the TX reclaim bound.


Thanks,

Xin

>> +		}
>> +
>> +		sqcc++;
>> +		i++;
>> +	}
> [ ... ]
>
