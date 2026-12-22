Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954269;
	b=t4INvcWtn81ikJjRfBRI//YcGCik+TyQtzvLg/x+jBbW/+fOeIKmvHE01C0qZ4O8tA8x
	 0z7VlfK7YQ/5XqyDVqv8zBHSziNUlNavawu1SNY0nY5A+2oXoPrnNwM3CdAAaJJMenD3p
	 gKTXMVv4KHzd5afU/IRN4FHuJlTJg19CUiRbOAnC3c1PsXMiQwy1TwcoWuJSzUAh5Ckyz
	 qEp2a4BrJgzd/ltB0K9b7GGrhLY/NlG47jOInPM6JhWDULACPFdM2HOfISNABGt09K2lQ
	 H+vz/kqzb49BOv5/FMz/7VzgKlFWKenNpwOp5hhdzWcaP7TqCWB8EUIuroKxx1dwr+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954269;
	h=DMARC-Filter:DKIM-Signature:Subject:In-Reply-To:Content-Type:To:
	 Message-Id:Mime-Version:User-Agent:X-Lms-Return-Path:Cc:From:
	 References:Content-Transfer-Encoding:Date:Received:X-Original-From;
	bh=ZLV/BwyfPV2wT7kcnCpnl1p7VK76tarVlY2CTtbFubc=;
	b=UCMSjj6aOZNAKVAM/RmgsPweJRbEYXF8q9Ggbkk0Vrxsw7WYj/YZFo8D98h1/RrSluxa
	 t8pkoO62qjC5QGDPmbxwDHh54xckn3xldE2Gc58pwB7jFIpKg32GwTrPo+3zoJ6urt/so
	 Sh0GQ5AGGIUuePsTWXg6Tr+sCAyJZr9CtwKoV9/TOjkhg+Jj5FGr38enAST2LhBn7OnRa
	 BtLh/y58cWSdnRZWeNAwC7ioiZiHNDO/81ipUsT99vzC1S1NLc+NPIwTwo4O9Hwj5cjsz
	 VM4d+QWY4buhDoYVMuC/OmeV/iOomMZoL2oY/DgYnbin+lmG6hNKcLNRxbrFBC6Rb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=fvMfpkvb;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB99606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=fvMfpkvb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797954261; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ZLV/BwyfPV2wT7kcnCpnl1p7VK76tarVlY2CTtbFubc=;
 b=fvMfpkvbEu7+aEt3r/edzqFoALXP0U5q8Rgd7K198bgC+86asEh2WwiA3LLUYPXSRYTDkq
 q4rM2fDeV1mRcI3ApM+/YEP1GltTS9cOen2epxYsHmqit+IHLgzqqm5RF0Nm18u+7VO1mJ
 wVE+Obz10pQ+0P0oX57IlH+A0qRfDpEatzsWJ4oQGt3gbaPtE//yTM3xa1lFdcQV4b1qUy
 hbGuFPZiWggKaWQJBjVseSGJxqWebMD1qvXUYL4ZkH1cmNdEqjf1b/UgbMnF3j7nanW6bZ
 j2ECsTPoJCCv7ObJvK43otub1QxM1RUSywz5yH/MwzOLm/KRjpMMFiSO59Uf7A==
Subject: Re: [PATCH v3 11/11] net/xsc: add the receive path
In-Reply-To: <179708467506.3148.7918394773448775873@kernel.org>
Content-Type: text/plain; charset=UTF-8
To: <netdev-bot+sashiko@kernel.org>
Message-Id: <2e167b81-4573-4b6b-823b-93fd1876ba82@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b2a9ad3+2f969d+vger.kernel.org+tianx@yunsilicon.com>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
From: "Xin Tian" <tianx@yunsilicon.com>
References: <20261208120526.692010-12-tianx@yunsilicon.com> <179708467506.3148.7918394773448775873@kernel.org>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 22 Dec 2026 23:44:13 +0800
Received: from [127.0.0.1] ([183.193.56.44]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 23:44:18 +0800
X-Original-From: Xin Tian <tianx@yunsilicon.com>

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 6 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] xsc_eth_modify_qps_channel()
>    (drivers/net/ethernet/yunsilicon/xsc/net/main.c:497) calls=E2=80=A6
> - [Medium] xsc_eth_napi_poll() computes `tx_budget =3D
>    c->adapter->nic_param.sq_size >> 2` (normally 256, never 0) and calls=
=E2=80=A6
> - [Medium] Each RX WQE gives the device a whole order-0 page at offset 0
>    (xsc_alloc_rx_wqes: `wqe->data[0].va =3D cpu_to_le64(di->addr)`), and=
=E2=80=A6
> - [Medium] xsc_rq_notify_hw() (xsc_eth_rx.c:14-15) writes
>    `rq->wqe.wq.wqe_ctr << ilog2(xdev->caps.recv_ds_num)` into the RX=E2=
=80=A6
> - [Medium] The CQ completion path is made live before the NAPI it
>    schedules exists.
> - [Medium] net/xsc: xsc_eth_napi_poll() rearms CQs and posts RX WQEs
>    while disabled
> - [Low] In xsc_eth_open_channels() (main.c:685-726), napi_enabled is set
>    to true at line 713, after the last `goto err_close_channel` (line=E2=
=80=A6
> - [Low] The new RX path drops frames silently.
>
> --
>
> net/xsc: add the receive path
>
> This commit adds the receive path to the xsc Ethernet driver. Frames are
> received into page pool pages. A single NAPI poll now handles both TX and
> RX completions.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/ne=
t/ethernet/yunsilicon/xsc/net/main.c
>> index 34f09b85811dd..10202b5e5799c 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
>> @@ -114,6 +114,13 @@ static void xsc_eth_cq_error_event(struct xsc_core_=
cq *xcq,
>>   		   "Eth catch CQ ERROR: %x, cqn: %d\n", event, xcq->cqn);
>>   }
>>  =20
>> +static void xsc_eth_comp(struct xsc_core_cq *xcq)
>> +{
>> +	struct xsc_cq *cq =3D container_of(xcq, struct xsc_cq, xcq);
>> +
>> +	napi_schedule(cq->napi);
>> +}
>> +
>>   static int xsc_eth_alloc_cq(struct xsc_channel *c, struct xsc_cq *pcq,
>>   			    struct xsc_cq_param *pcq_param)
>>   {
>> @@ -133,6 +140,7 @@ static int xsc_eth_alloc_cq(struct xsc_channel *c, s=
truct xsc_cq *pcq,
>>   	if (ret)
>>   		return ret;
>>  =20
>> +	core_cq->comp =3D xsc_eth_comp;
>>   	core_cq->event =3D xsc_eth_cq_error_event;
>>   	core_cq->vector =3D 0;
>>  =20
>> @@ -212,6 +220,7 @@ static int xsc_eth_open_cq(struct xsc_channel *c,
>>  =20
>>   	xsc_arm_cq(pcq->xdev, pcq->xcq.cqn, pcq->wq.cc, 0);
>>  =20
>> +	pcq->napi =3D &c->napi;
>>   	pcq->channel =3D c;
>>  =20
>>   	return 0;
>> @@ -466,6 +475,8 @@ static int xsc_eth_open_channel(struct xsc_adapter *=
adapter,
>>   	if (ret)
>>   		goto err_close_sq_cq;
>>  =20
>> +	netif_napi_add(adapter->netdev, &c->napi, xsc_eth_napi_poll);
>> +
>>   	netdev_dbg(adapter->netdev, "open channel ok\n");
>>   	return 0;
>>  =20
> [Severity: Medium]
> Can xsc_eth_comp() run before cq->napi points at an initialized NAPI?
>
> xsc_eth_alloc_cq() installs core_cq->comp =3D xsc_eth_comp. Then
> xsc_eth_set_cq()->xsc_core_eth_create_cq() inserts the CQ into
> xdev->cq_table.tree. From there the hardirq path
> xsc_eq_int()->xsc_cq_completion()->cq->comp() can reach it.
>
> The CQ is armed next, and only after that is pcq->napi assigned.
> xsc_eth_close_channel() memsets qp.rq and qp.sq, so cq->napi is NULL in
> this window on every open. A completion event here would call
> napi_schedule(NULL) in hardirq context.
>
> The first open has a second window. pcq->napi already points at
> c->napi, but netif_napi_add() only runs at the end of
> xsc_eth_open_channel(), after both CQs and the SQ QP exist. A zeroed
> napi_struct has state =3D=3D 0 and poll =3D=3D NULL. napi_schedule_prep()=
 would
> then succeed, and net_rx_action() would call a NULL ->poll.
>
> Both cases need a completion event for a CQ that has no work attached
> yet. Examples are a stale or late EQE for a reused cqn, or an internal
> error event routed through xsc_cq_completion().
>
> There is a related ordering question in xsc_eth_open_channels().
> napi_enable() runs after xsc_eth_modify_qps_channel() has already posted
> RX buffers and moved the RQ to RTS:
>
>      ret =3D xsc_eth_modify_qps_channel(adapter, &adapter->channel);
>      ...
>      napi_enable(&adapter->channel.napi);
>
> netif_napi_add() leaves NAPI_STATE_SCHED set. A packet that arrives
> while the SQ RTR2RTS command is still running would make
> napi_schedule_prep() return false and only set MISSED.
> napi_enable_locked() clears SCHED but does not schedule.
>
> Is that event lost? If so, the one-shot armed RX CQ would stay unarmed
> until a TX completion happens to schedule NAPI.
>
> Could netif_napi_add() run before the CQs are created, pcq->napi be set
> before the CQ is inserted into the tree, and NAPI be enabled before the
> QPs move to RTS?
 =C2=A0 Fixed in v4:
 =C2=A0 - netif_napi_add() is moved ahead of the CQ and QP creation, so the=
 NAPI
 =C2=A0 =C2=A0 instance is fully initialized before any CQ completion callb=
ack can=20
run.
 =C2=A0 - cq->napi is assigned before the CQ is inserted into the device CQ=
=20
table,
 =C2=A0 =C2=A0 instead of after the CQ is armed, so the completion callback=
 can never
 =C2=A0 =C2=A0 observe a NULL or uninitialized NAPI pointer.
 =C2=A0 - NAPI is enabled before the RQ is posted and moved to RTS via
 =C2=A0 =C2=A0 xsc_eth_modify_qps_channel(), so an RX completion event arri=
ving while
 =C2=A0 =C2=A0 the RTR2RTS command is in flight can no longer be lost.
>> @@ -483,6 +494,8 @@ static int xsc_eth_modify_qps_channel(struct xsc_ada=
pter *adapter,
>>   {
>>   	int ret;
>>  =20
>> +	xsc_eth_post_rx_wqes(&c->qp.rq);
>> +
>>   	ret =3D xsc_core_eth_modify_qp_status(adapter->xdev, c->qp.rq.rqn,
>>   					    XSC_CMD_OP_RTR2RTS_QP);
>>   	if (ret)
> [Severity: Medium]
> The return value of xsc_eth_post_rx_wqes() is ignored here. What
> happens if the initial fill fails?
>
> xsc_alloc_rx_wqes() allocates with page_pool_dev_alloc_pages(), which is
> GFP_ATOMIC | __GFP_NOWARN, even though this runs in sleepable process
> context. If the first bulk fails, xsc_eth_post_rx_wqes() breaks out with
> nothing posted and rings the doorbell with an unchanged producer index.
> The RQ still moves to RTS, and ndo_open reports success.
>
> After open, the only refill site is in xsc_eth_napi_poll():
>
>      if (budget && xsc_eth_post_rx_wqes(rq))
>          busy =3D true;
>
> NAPI only runs when a CQ event schedules it, and an RQ with no buffers
> never produces an RX CQE. Does RX then stay stalled until a TX
> completion happens to schedule NAPI, or until the interface is reopened?
>
> On a receive-only interface, or one that never transmits, that TX
> completion may never come.
>
> Should the failure be propagated back to open? Alternatives would be a
> sleeping allocation for the initial fill, or scheduling NAPI once after
> napi_enable().
 =C2=A0 Fixed in v4: a failure of the initial RX WQE fill is now propagated=
 and
 =C2=A0 causes open to roll back
> [ ... ]
>
>> @@ -687,10 +709,15 @@ static int xsc_eth_open_channels(struct xsc_adapte=
r *adapter)
>>   	if (ret)
>>   		goto err_close_channel;
>>  =20
>> +	napi_enable(&adapter->channel.napi);
>> +	napi_enabled =3D true;
>> +
>>   	kvfree(chl_param);
>>   	return 0;
>>  =20
>>   err_close_channel:
>> +	if (napi_enabled)
>> +		napi_disable(&adapter->channel.napi);
>>   	xsc_eth_close_channel(&adapter->channel, free_rq);
>>   err_free_param:
>>   	kvfree(chl_param);
> [Severity: Low]
> Is napi_enabled ever true when err_close_channel is reached? It is set
> after the last goto err_close_channel, and only kvfree() and return 0
> follow it. That makes the conditional napi_disable() on the error path
> unreachable.
>
> Could the flag and the napi_disable() be dropped?
 =C2=A0 Done, we will drop the unreachable napi_enabled flag and the condit=
ional
 =C2=A0 napi_disable() on the error path.
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_rx.c b/driv=
ers/net/ethernet/yunsilicon/xsc/net/xsc_eth_rx.c
>> new file mode 100644
>> index 0000000000000..bc517df62bc51
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_rx.c
>> @@ -0,0 +1,212 @@
> [ ... ]
>
>> +static void xsc_rq_notify_hw(struct xsc_rq *rq)
>> +{
>> +	struct xsc_core_device *xdev =3D rq->cq.xdev;
>> +
>> +	/* reverse wqe index to ds index */
>> +	xsc_update_rx_db(xdev, rq->rqn,
>> +			 rq->wqe.wq.wqe_ctr << ilog2(xdev->caps.recv_ds_num));
>> +}
> [Severity: Medium]
> Can this producer index overflow the doorbell field? xsc_update_rx_db()
> packs next_pid with:
>
>      #define XSC_RX_DB_DATA0_NEXT_PID_MASK	GENMASK(12, 0)
>
> FIELD_PREP() then silently masks the value to 13 bits.
>
> The RQ can hold up to 2048 WQEs. xsc_eth_open_qp_rq() advertises its
> size as:
>
>      in->req.log_rq_sz =3D ilog2(xdev->caps.recv_ds_num) + q_log_size;
>
> caps.recv_ds_num is taken from firmware without validation. With
> recv_ds_num =3D 4 and rq_size =3D 2048, the initial full fill gives
> pid =3D 8192. That masks to 0, the same value as an empty ring. If this
> field also carries a wrap bit like the EQ doorbell, the limit is lower
> still.
>
> There is also a rounding mismatch. xsc_eth_build_queue_param() sizes the
> WQE stride with order_base_2(recv_ds_num * XSC_RECV_WQE_DS), which rounds
> up, while the shift here uses ilog2(recv_ds_num), which rounds down. For
> a non-power-of-two recv_ds_num, would the DS index written here disagree
> with the stride the WQ was built with?
>
> Is there a check somewhere that keeps the RQ size and recv_ds_num within
> the doorbell field width?
 =C2=A0 We have addressed this in v4: a new xsc_validate_hca_cap() validate=
s the
 =C2=A0 capabilities returned by the firmware, requiring the segment count =
to=20
be a
 =C2=A0 power of two and limiting recv_ds_num to 4 and send_ds_num to 64.=
=20
With these
 =C2=A0 constraints the ilog2() shift agrees with the order_base_2() stride=
=20
rounding,
 =C2=A0 and the RQ producer index cannot exceed the width of the doorbell f=
ield.
>> +static struct sk_buff *xsc_skb_from_cqe(struct xsc_rq *rq,
>> +					struct xsc_dma_info *di,
>> +					u32 cqe_bcnt)
>> +{
>> +	struct sk_buff *skb;
>> +	void *va;
>> +
>> +	va =3D page_address(di->page);
>> +
> [ ... ]
>
>> +	skb =3D napi_build_skb(va, PAGE_SIZE);
>> +	if (unlikely(!skb))
>> +		return NULL;
>> +
>> +	skb_put(skb, cqe_bcnt);
> [Severity: Medium]
> Each RX WQE gives the device a whole order-0 page at offset 0. The skb
> is then built over the full page with no skb_reserve(), while frames are
> capped at frag_size (1526). This raises a few questions.
>
> Every frame is charged roughly PAGE_SIZE of truesize. On 64K page
> kernels a 1.5K frame costs about 64K, and a 2048 entry ring pins about
> 128MB. Will socket receive buffers fill up and start pruning much
> earlier than expected?
>
> The only headroom is the Ethernet header, even though
> XSC_ETH_RX_MAX_HEAD_ROOM is defined. Would forwarding, VLAN insertion and
> tunnel encapsulation then need pskb_expand_head() on every packet?
>
> With no NET_IP_ALIGN offset, the IP header is only 2-byte aligned.
>
> The existing wqe_bulk calculation in xsc_eth_alloc_rq() assumes several
> frags share a page:
>
>      prq->wqe.wqe_bulk =3D PAGE_SIZE /
>          roundup_pow_of_two(xsc_rx_get_linear_frag_sz(c->adapter->nic_par=
am.mtu));
>
> Here it is only used as a refill batch size. Is one page per frame
> intended? If it is, could the commit message mention the trade-off? If
> not, would splitting the page into frag_size chunks with headroom be
> closer to what wqe_bulk expects?

 =C2=A0 We will keep one page per frame, but reserve headroom of
 =C2=A0 XSC_RX_HEADROOM (NET_SKB_PAD + NET_IP_ALIGN) in the WQE address and=
=20
DMA sync
 =C2=A0 and apply skb_reserve() accordingly.

 =C2=A0 The whole-page truesize and the fact that wqe_bulk is only used as =
a=20
refill
 =C2=A0 batch size will be documented in the commit message.
> [ ... ]
>
>> +void xsc_eth_handle_rx_cqe(struct xsc_rq *rq, struct xsc_cqe *cqe)
>> +{
> [ ... ]
>
>> +	if (unlikely(le32_to_cpu(cqe->data0) & XSC_CQE_DATA0_IS_ERR)) {
>> +		xsc_dump_error_rqcqe(rq, cqe);
>> +		page_pool_recycle_direct(rq->page_pool, di->page);
>> +		di->page =3D NULL;
>> +		xsc_wq_cyc_pop(wq);
>> +		return;
>> +	}
>> +
>> +	cqe_bcnt =3D le32_to_cpu(cqe->msg_len);
>> +	skb =3D (cqe_bcnt >=3D ETH_HLEN && cqe_bcnt <=3D rq->frag_size) ?
>> +	      xsc_skb_from_cqe(rq, di, cqe_bcnt) : NULL;
>> +
>> +	if (skb) {
>> +		skb_record_rx_queue(skb, 0);
>> +		skb->protocol =3D eth_type_trans(skb, rq->cq.channel->netdev);
>> +
>> +		napi_gro_receive(rq->cq.napi, skb);
>> +	} else {
>> +		/* when the skb took the page, it recycles it via pp_recycle */
>> +		page_pool_recycle_direct(rq->page_pool, di->page);
>> +	}
> [Severity: Low]
> Are these drops visible anywhere? Three cases recycle the page and
> return with no counter and no log message: cqe_bcnt < ETH_HLEN,
> cqe_bcnt > rq->frag_size, and napi_build_skb() failure. Error CQEs only
> get a ratelimited message.
>
> The driver has no ndo_get_stats64 and does not update rx_packets,
> rx_bytes or rx_dropped. As a result, ip -s link shows neither these
> drops nor successful receives.
>
> The commit message says:
>
>    "Receive frames on a page pool, and drive both TX and RX completions
>    from a single NAPI poll."
>
> The patch also adds TX error CQE reporting through
> xsc_dump_error_sqcqe() in xsc_poll_tx_cq(), and adds the
> netif_napi_del() and napi_disable() teardown steps. Could the commit
> message mention these as well?
 =C2=A0We would prefer not to add statistics in this version; the silent=20
drops and
 =C2=A0 the absence of ndo_get_stats64 will be noted in the commit message,=
=20
together
 =C2=A0 with the TX error CQE reporting and the netif_napi_del()/napi_disab=
le()
 =C2=A0 teardown steps.
> [ ... ]
>
>> +int xsc_eth_napi_poll(struct napi_struct *napi, int budget)
>> +{
>> +	struct xsc_channel *c =3D container_of(napi, struct xsc_channel, napi)=
;
>> +	struct xsc_rq *rq =3D &c->qp.rq;
>> +	int tx_budget =3D c->adapter->nic_param.sq_size >> 2;
>> +	bool busy;
>> +	int work_done;
>> +
>> +	busy =3D xsc_poll_tx_cq(&c->qp.sq.cq, tx_budget);
> [Severity: Medium]
> Is it safe for tx_budget to reach napi_consume_skb()? tx_budget is
> sq_size >> 2, so it is never 0. xsc_poll_tx_cq() passes it straight
> through as napi_consume_skb(skb, budget).
>
> The napi_consume_skb() kernel-doc says a non-zero budget must come from
> the budget the core passed to the NAPI poll. It also notes that the core
> may pass 0 for netpoll. netpoll does exactly that, possibly with IRQs
> disabled:
>
>    netpoll_poll_dev()->poll_napi()->poll_one_napi()
>      napi->poll(napi, 0)
>
> With a non-zero budget, napi_consume_skb() skips dev_consume_skb_any().
> It trips DEBUG_NET_WARN_ON_ONCE(!in_softirq()) and uses the softirq-only
> per-CPU skb cache and defer lists from netpoll context.
>
> Could the core's budget be passed through to napi_consume_skb(), with
> tx_budget used only as the loop limit?
 =C2=A0 This is the same issue as reported against the transmit path; it is=
=20
already
 =C2=A0 addressed there. xsc_poll_tx_cq() will take a separate napi_budget=
=20
parameter
 =C2=A0 and pass the core's budget to napi_consume_skb(), with tx_budget us=
ed=20
only as
 =C2=A0 the reclaim loop limit.
> [ ... ]
>
>> @@ -0,0 +1,212 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> + * All rights reserved.
>> + */
>> +
>> +#include "xsc_eth.h"
>> +#include "xsc_eth_txrx.h"
>> +
>> +static void xsc_rq_notify_hw(struct xsc_rq *rq)
>> +{
>> +	struct xsc_core_device *xdev =3D rq->cq.xdev;
>> +
>> +	/* reverse wqe index to ds index */
>> +	xsc_update_rx_db(xdev, rq->rqn,
>> +			 rq->wqe.wq.wqe_ctr << ilog2(xdev->caps.recv_ds_num));
>> +}
>> +
>> +static struct sk_buff *xsc_skb_from_cqe(struct xsc_rq *rq,
>> +					struct xsc_dma_info *di,
>> +					u32 cqe_bcnt)
>> +{
>> +	struct sk_buff *skb;
>> +	void *va;
>> +
>> +	va =3D page_address(di->page);
>> +
>> +	dma_sync_single_range_for_cpu(rq->cq.xdev->device, di->addr,
>> +				      0, cqe_bcnt, DMA_FROM_DEVICE);
>> +	net_prefetch(va);
>> +
>> +	skb =3D napi_build_skb(va, PAGE_SIZE);
>> +	if (unlikely(!skb))
>> +		return NULL;
>> +
>> +	skb_put(skb, cqe_bcnt);
>> +	skb_mark_for_recycle(skb);
>> +
>> +	return skb;
>> +}
>> +
>> +static void xsc_dump_error_rqcqe(struct xsc_rq *rq, struct xsc_cqe *cqe=
)
>> +{
>> +	struct xsc_channel *c =3D rq->cq.channel;
>> +	u32 data0 =3D le32_to_cpu(cqe->data0);
>> +
>> +	net_err_ratelimited("Error cqe on dev=3D%s, cqn=3D0x%x, ci=3D0x%x, rqn=
=3D0x%x, qpid=3D0x%lx, err_code=3D0x%lx\n",
>> +			    c->netdev->name, rq->cq.xcq.cqn,
>> +			    xsc_cqwq_get_ci(&rq->cq.wq), rq->rqn,
>> +			    FIELD_GET(XSC_CQE_DATA0_QP_ID_MASK, data0),
>> +			    FIELD_GET(XSC_CQE_DATA0_ERR_CODE_MASK, data0));
>> +}
>> +
>> +void xsc_eth_handle_rx_cqe(struct xsc_rq *rq, struct xsc_cqe *cqe)
>> +{
>> +	struct xsc_wq_cyc *wq =3D &rq->wqe.wq;
>> +	struct xsc_dma_info *di;
>> +	struct sk_buff *skb;
>> +	u32 cqe_bcnt;
>> +	u16 ci;
>> +
>> +	ci =3D xsc_wq_cyc_ctr2ix(wq, rq->cq.wq.cc);
>> +	di =3D &rq->wqe.di[ci];
>> +
>> +	if (unlikely(le32_to_cpu(cqe->data0) & XSC_CQE_DATA0_IS_ERR)) {
>> +		xsc_dump_error_rqcqe(rq, cqe);
>> +		page_pool_recycle_direct(rq->page_pool, di->page);
>> +		di->page =3D NULL;
>> +		xsc_wq_cyc_pop(wq);
>> +		return;
>> +	}
>> +
>> +	cqe_bcnt =3D le32_to_cpu(cqe->msg_len);
>> +	skb =3D (cqe_bcnt >=3D ETH_HLEN && cqe_bcnt <=3D rq->frag_size) ?
>> +	      xsc_skb_from_cqe(rq, di, cqe_bcnt) : NULL;
>> +
>> +	if (skb) {
>> +		skb_record_rx_queue(skb, 0);
>> +		skb->protocol =3D eth_type_trans(skb, rq->cq.channel->netdev);
>> +
>> +		napi_gro_receive(rq->cq.napi, skb);
>> +	} else {
>> +		/* when the skb took the page, it recycles it via pp_recycle */
>> +		page_pool_recycle_direct(rq->page_pool, di->page);
>> +	}
>> +	di->page =3D NULL;
>> +
>> +	xsc_wq_cyc_pop(wq);
>> +}
>> +
>> +int xsc_poll_rx_cq(struct xsc_cq *cq, int budget)
>> +{
>> +	struct xsc_rq *rq =3D container_of(cq, struct xsc_rq, cq);
>> +	struct xsc_cqe *cqe;
>> +	int work_done =3D 0;
>> +
>> +	if (!test_bit(XSC_ETH_RQ_STATE_ENABLED, &rq->state))
>> +		return 0;
>> +
>> +	while (work_done < budget) {
>> +		cqe =3D xsc_cqwq_get_cqe(&cq->wq);
>> +		if (!cqe)
>> +			break;
>> +		/* ensure cqe content is read after cqe ownership bit */
>> +		dma_rmb();
>> +
>> +		xsc_eth_handle_rx_cqe(rq, cqe);
>> +		++work_done;
>> +
>> +		xsc_cqwq_pop(&cq->wq);
>> +	}
>> +
>> +	if (work_done)
>> +		xsc_cq_notify_hw(cq);
>> +
>> +	return work_done;
>> +}
>> +
>> +void xsc_eth_dealloc_rx_wqe(struct xsc_rq *rq, u16 ix)
>> +{
>> +	struct xsc_dma_info *di =3D &rq->wqe.di[ix];
>> +
>> +	if (!di->page)
>> +		return;
>> +
>> +	page_pool_recycle_direct(rq->page_pool, di->page);
>> +	di->page =3D NULL;
>> +}
>> +
>> +static int xsc_alloc_rx_wqes(struct xsc_rq *rq, u16 head, int bulk)
>> +{
>> +	struct xsc_wq_cyc *wq =3D &rq->wqe.wq;
>> +	struct xsc_dma_info *di;
>> +	struct xsc_eth_rx_wqe_cyc *wqe;
>> +	int i;
>> +
>> +	for (i =3D 0; i < bulk; i++) {
>> +		u16 ix =3D xsc_wq_cyc_ctr2ix(wq, head + i);
>> +
>> +		di =3D &rq->wqe.di[ix];
>> +		di->page =3D page_pool_dev_alloc_pages(rq->page_pool);
>> +		if (unlikely(!di->page)) {
>> +			while (--i >=3D 0)
>> +				xsc_eth_dealloc_rx_wqe(rq,
>> +						       xsc_wq_cyc_ctr2ix(wq, head + i));
>> +			return -ENOMEM;
>> +		}
>> +		di->addr =3D page_pool_get_dma_addr(di->page);
>> +
>> +		wqe =3D xsc_wq_cyc_get_wqe(wq, ix);
>> +		wqe->data[0].va =3D cpu_to_le64(di->addr);
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +bool xsc_eth_post_rx_wqes(struct xsc_rq *rq)
>> +{
>> +	struct xsc_wq_cyc *wq =3D &rq->wqe.wq;
>> +	bool failed =3D false;
>> +	int alloc;
>> +	u16 head;
>> +
>> +	if (xsc_wq_cyc_missing(wq) < rq->wqe.wqe_bulk)
>> +		return false;
>> +
>> +	do {
>> +		head =3D xsc_wq_cyc_get_head(wq);
>> +		alloc =3D min_t(int, rq->wqe.wqe_bulk, xsc_wq_cyc_missing(wq));
>> +
>> +		if (xsc_alloc_rx_wqes(rq, head, alloc)) {
>> +			failed =3D true;
>> +			break;
>> +		}
>> +
>> +		xsc_wq_cyc_push_n(wq, alloc);
>> +	} while (xsc_wq_cyc_missing(wq) >=3D rq->wqe.wqe_bulk);
>> +
>> +	dma_wmb();
>> +
>> +	/* ensure wqes are visible to device before updating doorbell record *=
/
>> +	xsc_rq_notify_hw(rq);
>> +
>> +	return failed;
>> +}
>> +
>> +int xsc_eth_napi_poll(struct napi_struct *napi, int budget)
>> +{
>> +	struct xsc_channel *c =3D container_of(napi, struct xsc_channel, napi)=
;
>> +	struct xsc_rq *rq =3D &c->qp.rq;
>> +	int tx_budget =3D c->adapter->nic_param.sq_size >> 2;
>> +	bool busy;
>> +	int work_done;
>> +
>> +	busy =3D xsc_poll_tx_cq(&c->qp.sq.cq, tx_budget);
>> +
>> +	work_done =3D xsc_poll_rx_cq(&rq->cq, budget);
>> +	busy |=3D work_done =3D=3D budget;
>> +
>> +	if (budget && xsc_eth_post_rx_wqes(rq))
>> +		busy =3D true;
>> +
>> +	if (busy)
>> +		return budget;
>> +
>> +	if (unlikely(!napi_complete_done(napi, work_done)))
>> +		return work_done;
>> +
>> +	xsc_cq_notify_hw_rearm(&c->qp.sq.cq);
>> +	xsc_cq_notify_hw_rearm(&rq->cq);
>> +
>> +	return work_done;
>> +}
> [Severity: Medium]
> What does xsc_eth_napi_poll() do if it runs after
> xsc_eth_deactivate_channel() has cleared the ENABLED bits, but before
> napi_disable()?
>
> xsc_eth_deactivate_channel() clears XSC_ETH_RQ_STATE_ENABLED and
> XSC_ETH_SQ_STATE_ENABLED, waits in synchronize_net(), and only then
> calls napi_disable(). NAPI can be scheduled inside that window, for
> example by a TX completion still in flight from before
> netif_tx_disable(), or by an RX CQE that was already queued.
>
> In that case xsc_poll_tx_cq() and xsc_poll_rx_cq() both return 0
> straight away. They do not consume the pending CQEs and do not advance
> cq->wq.cc.
>
> xsc_eth_napi_poll() carries on anyway. With a non-zero budget it calls
> xsc_eth_post_rx_wqes(), which allocates fresh pages and rings the RX
> doorbell on an RQ that is being torn down. It then calls
> napi_complete_done(napi, 0) and rearms both CQs through
> xsc_cq_notify_hw_rearm() with the unchanged consumer index.
>
> Those CQEs are still sitting behind that consumer index. The poll loop
> never re-checks the CQ after xsc_arm_cq(), so it relies on the device
> raising a new event when an armed CQ has next_cid behind its producer.
> If the device does that here, every event schedules a poll that does no
> work and rearms again.
>
> Would that give an interrupt and softirq storm for the whole of
> synchronize_net()? That window is longer still with rcu_normal=3D1. Both
> CQs also stay armed after napi_disable() until they are destroyed.
>
> The storm is bounded by teardown. The extra pages are returned later by
> xsc_eth_close_qp_rq(), so this is not a leak or a crash. It still looks
> unintended.
>
> The open path has a similar ordering. napi_enable() in
> xsc_eth_open_channels() runs before xsc_eth_activate_channel() sets the
> ENABLED bits, so a poll in between would also rearm without draining.
>
> Should xsc_eth_post_rx_wqes() and each xsc_cq_notify_hw_rearm() call be
> gated on the matching ENABLED bit? Alternatively, could napi_disable()
> run before the bits are cleared on close, with the bits set before
> napi_enable() on open?
 =C2=A0 We will take the ordering approach rather than gating on the ENABLE=
D=20
bits:
 =C2=A0 on close, napi_disable() will run before the ENABLED bits are=20
cleared, and

 =C2=A0 on open the ENABLED bits will be set before napi_enable().


 =C2=A0 Thanks=EF=BC=8C

 =C2=A0 Xin
