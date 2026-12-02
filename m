Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179974;
	b=iuE6Hg9H5hr6tdgxdYd6DsAfW3DZR1gV4Vh/GWtqmr0TdYAppgCcKq3UYFP1JruKab20
	 d6buH823cvvErpw5yKAdQ9ugiG04xxK/JNsq07nv2v94w7HK5MGrUMHF0BrqDVbzAnjtm
	 ckhCEEMQC7sE8c1LAYRKyi1YqjTpct4WxVr062qCTZukGrxYvCaTwfh08HmuZQT0ZtQei
	 fd2sPThG3ao4mmV0p6+LQzJPWP1N4aJYmTQsspaRmxRVLqmh8LcnNoCGSJeSw49NmSpta
	 N/OKyABehcyDr1a7FYKG1gvZgwrlBMt57e/Wn7qvk900j97KDyl+WK4B6IHb03NUowA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179974;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=rVClgd+lTHcF6rdZ4W2lrxZPery7NuwcwPAaAduJh0A=;
	b=LTxVf2pcGLCEzF5XwkOUEnHW28MHs8cm2OL5e0KKOEqNldNslAlPhknmucii0qXssRfx
	 6kZS3UROq1TSDwpPiCmkre5xGoJf4RLN0hF/UvH3n76jhslRFaqQf0eZZQWY8hxEvnLyC
	 Se+5BkqpxBpgKcKN+ReR+zqcWeZIyk21b0kjKFdTJzg+ppWrhEbAjHsFov2ONo/JOHxpt
	 CXjjcs3Db59R+M9JDkuF0vD6csVeRY0UkXWq6lTpVXiwChkE1qgL/RwOHZUCQZEYQ67+4
	 aXAp23Fli21OjwC1b+E+EZTicFgtt0aSQwnii7ZLI/yNbJVm0NlM112t06px+ozD5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB363606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB363606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: zesmtpsz4t1796179925t8c8ccc2f
X-QQ-Originating-IP: NbMUatzQpSX3GwR1Ta9cY01RXTwD9sCtC5YCPEdfnfw=
Received: from smtpclient.apple ( [122.235.196.55])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 10:52:02 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12436485399534401867
EX-QQ-RecipientCnt: 10
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH net-next v2 2/3] net: wangxun: expose queue stats via
 netdev-genl
From: "mengyuanlou@net-swift.com" <mengyuanlou@net-swift.com>
In-Reply-To: <179611418489.3146.4243252111245579894@kernel.org>
Date: Wed, 2 Dec 2026 10:51:51 +0800
Cc: netdev@vger.kernel.org,
 jiawenwu@trustnetic.com,
 duanqiangwen@net-swift.com,
 linglingzhang@net-swift.com,
 andrew+netdev@lunn.ch,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <0D7313F5-5D47-4D27-A376-218F996C2282@net-swift.com>
References: <20261130083407.78429-3-mengyuanlou@net-swift.com>
 <179611418489.3146.4243252111245579894@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: NmnNH4rF2XbsV/Gf/BB8mheU+XwFOrjvSoNiKNLbU3OhXPgNu5hT+yIk
	RbeoG4upTeH9J8grtBbKSD0ukKNut1cX1/P7a5EazwpmHM84M1aZYnAddnS86KHd0NkTfMf
	fM5Fle8oqXan2B3gjGMV3+erYh7wyYVEjwvxo18s+E0ozwkEjmyLJ4+BImXmyVTxMkHqsUH
	bvRK46dQZzsAeghSkiepOhM0AwSrFQrBnN/cZZGL+++M93/kAXdVyXBYUNtMl71VQQ0Gzuc
	eQeW26iqTJOA8dUWl9zbm51md+SLVVZ7woob30n2fRRA2uSMxu7oRKbVkYo/81aK1ybhlut
	1rL4YE3cU2r5OzX3jLk9Un/6g1/pQGWHXAPH+2x85aClFqn4akHnSunfZnCkd/RzDN6V0W0
	UX8EF+jJ4DcpsOAKRifrKdliHskhDw8HdNXVscnQ05biKkusKPsbWR4DNMxtZl+W25r0Tk4
	eNr3SwQ8/gmOfOqx6hJjJpTb1IJX9kpxZxtAh2Q+ouNxlyGar9DswmrFMreiNThX71OW9/I
	4s9Kq6Wt7/bzLQd6g9SpFw6SyC2xq6z+VdKltYacKO3JhFAyIGvdPSOSBx+RyIFrXCzvnph
	gKFTw5bllsmBKLXh+gUFUkv9IdPuUeXMIifgLPA5ehmVW0hP8wxKPeS1tOCieqSECXrV2Ld
	osLtpgJ7tSjjG25hDWKxEDtTlx+IkrVhe2JN7bTNrFW5iaQv+TliKzo5+JrV36oiwfYuwHt
	shIfzeWXcejBDL4bwEPcPzc5bx8I65SQHz3g7Klbz+czSK/8C7HUF92v1aEbKGa6U0GY5DX
	nfXm+eI5rK/E9Op70Ae9p5HK66wWSVlbIUpksebyApAweJ2yzcunf5m8oKtZN4XDUulHvxx
	Quj8Rtjl/JxIEyQy96moRHWlZ6dk26K2QfdT93uwq5IC00usSE+kAbBF1daGCseAnXL/5Db
	gvfnRJxyvEwyEfLdjdIOS0U96pHOnrZCzkoy/hEs0QviL6Ah90d1WExq0gl0vheHBicqwLK
	P8BD+Y8+VoJIEboNIefpEZbL8ti3lniItcyWxSGQliYw+Hgl0Y3VXVl8/KQdqORrkFK5xtX
	O8NuxXPWxBgzpBi3w7L2rLs2Kz3AOwGvEIs8LqOrNvTWneWJ0R31+chiy/POz6T6RLqeBPK
	pUEaXObOPJEWyiM=
X-QQ-XMRINFO: OWPUhxQsoeAVkDtH8t2OZnzq49LUJy+sgQ==
X-QQ-RECHKSPAM: 0



> 2026=E5=B9=B412=E6=9C=881=E6=97=A5 =
16:36=EF=BC=8Cnetdev-bot+sashiko@kernel.org =E5=86=99=E9=81=93=EF=BC=9A
>=20
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 2
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let =
patchwork
> know by including "pw-bot: cr" as a separate line at the end of your =
reply
> (one such reply per series is enough).
>=20
> - [Medium] wx_get_queue_stats_tx() and wx_get_base_stats() export TX
>  stop/wake counters through netdev-genl, but the two counters are =
not=E2=80=A6
> - [Low] The commit message says the PF-only hardware counters left in
>  ethtool -S "have no netdev-genl attribute" and names rdmdrop=E2=80=A6
> - [Low] wx_get_queue_stats_rx() and wx_get_base_stats() fill the =
netdev-
>  genl rx-alloc-fail attribute from rx_stats.alloc_rx_buff_failed.
>=20
> --
>=20
> net: wangxun: expose queue stats via netdev-genl
>=20
> This patch implements netdev_stat_ops in libwx and registers them for =
the
> ngbe, ngbevf, txgbe and txgbevf netdevs. Per-queue packet, byte, RX
> allocation failure, checksum and TX stop/wake counters become =
available
> through netdev-genl. get_base_stats() reports the counters kept when a
> queue vector is torn down.
>=20
>> diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c =
b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
>> index 2868232792588..0502b5d8e96e8 100644
>> --- a/drivers/net/ethernet/wangxun/libwx/wx_lib.c
>> +++ b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
>=20
> [ ... ]
>=20
>> @@ -3193,6 +3194,95 @@ void wx_get_stats64(struct net_device *netdev,
>> }
>> EXPORT_SYMBOL(wx_get_stats64);
>>=20
>> +static void wx_get_queue_stats_rx(struct net_device *dev, int idx,
>> +  struct netdev_queue_stats_rx *stats)
>> +{
>=20
> [ ... ]
>=20
>> + wx_ring_get_rx_stats(ring, &ring_stats);
>> + stats->packets =3D ring_stats.queue.packets;
>> + stats->bytes =3D ring_stats.queue.bytes;
>> + stats->alloc_fail =3D ring_stats.rx.alloc_rx_buff_failed;
>=20
> [Severity: Low]
> Does rx_stats.alloc_rx_buff_failed cover everything rx-alloc-fail is
> defined to count?
>=20
> netdev.yaml describes rx-alloc-fail as "Number of times skb or buffer
> allocation failed on the Rx datapath". The only place that increments
> alloc_rx_buff_failed is wx_clean_rx_irq(), when wx_build_skb() fails =
to
> allocate an skb:
>=20
>    skb =3D wx_build_skb(rx_ring, rx_buffer, rx_desc);
>=20
>    /* exit if we failed to retrieve a buffer */
>    if (!skb) {
>        rx_stats.alloc_rx_buff_failed++;
>        break;
>    }
>=20
> When a page pool refill fails in wx_alloc_mapped_page(), the function
> returns without updating any counter:
>=20
>    page =3D page_pool_dev_alloc_pages(rx_ring->page_pool);
>    if (unlikely(!page))
>        return false;
>=20
> wx_alloc_rx_buffers() then just stops refilling.
>=20
> Under memory pressure, could rx-alloc-fail read 0 while ring refills =
are
> failing? wx_get_base_stats() exports the same counter through
> qstats_base_rx_stats.alloc_rx_buff_failed. The rest of the series does
> not change this.
>=20
>> + stats->csum_unnecessary =3D ring_stats.rx.csum_unnecessary_cnt;
>> + stats->csum_bad =3D ring_stats.rx.csum_err;
>> +
>> +out:
>> + rcu_read_unlock();
>> +}
>> +
>> +static void wx_get_queue_stats_tx(struct net_device *dev, int idx,
>> +  struct netdev_queue_stats_tx *stats)
>> +{
>=20
> [ ... ]
>=20
>> + wx_ring_get_tx_stats(ring, &ring_stats);
>> + stats->packets =3D ring_stats.queue.packets;
>> + stats->bytes =3D ring_stats.queue.bytes;
>> + stats->stop =3D ring_stats.tx.stop;
>> + stats->wake =3D ring_stats.tx.wake;
>=20
> [Severity: Medium]
> Can tx-wake end up larger than tx-stop here?
>=20
> wx_maybe_stop_tx() always stops the queue with netif_stop_subqueue().
> However, it only increments stop_queue when the re-check still finds =
too
> few descriptors. On the reprieve path it counts a restart but not the
> stop that came just before it:
>=20
>    netif_stop_subqueue(tx_ring->netdev, tx_ring->queue_index);
>    ...
>    if (likely(wx_desc_unused(tx_ring) < size)) {
>        ...
>        ++tx_ring->tx_stats.stop_queue;
>        ...
>        return -EBUSY;
>    }
              =20
u64_stats_update_begin(&tx_ring->xmit_syncp);
++tx_ring->tx_stats.stop_queue;
u64_stats_update_end(&tx_ring->xmit_syncp);

 That=E2=80=99s right, tx_stats.stop_queue should not in =
"likely(wx_desc_unused(tx_ring) < size)" check.
>=20
>    /* A reprieve! - use start_queue because it doesn't call schedule =
*/
>    netif_start_subqueue(tx_ring->netdev, tx_ring->queue_index);
>    ...
>    ++tx_ring->tx_stats.restart_queue;
>=20
> wx_ring_get_tx_stats() then reports:
>=20
>    stats->tx.stop =3D ring->tx_stats.stop_queue;
>    stats->tx.wake =3D ring->tx_stats.restart_queue +
>                     restart_queue_napi;
>=20
> A race with TX completion can make the gap larger:
>=20
> CPU1 (xmit)                         CPU2 (NAPI)
> wx_maybe_stop_tx()
>  netif_stop_subqueue()
>                                    wx_clean_tx_irq()
>                                      __netif_subqueue_stopped()
>                                      netif_wake_subqueue()
>                                      ++restart_queue_napi
>  wx_desc_unused() >=3D size
>  netif_start_subqueue()
>  ++restart_queue
>=20
> That is one real pause, zero counted stops and two counted wakes.
>=20
> netdev.yaml defines tx-stop as the number of times the driver paused
> accepting packets and tx-wake as the number of times it restarted, so
> consumers would expect wake <=3D stop. For comparison, gve_tx_dqo.c =
counts a
> stop before the reprieve check and a wake on the reprieve.
>=20
> The earlier "net: libwx: preserve queue stats across reconfiguration"
> commit chose this deliberately ("the reprieve path only adds a wake").
> Once the counters are mapped to the tx-stop/tx-wake uAPI, though, the
> pair no longer balances.
>=20
> Would it make sense to count the stop unconditionally after
> netif_stop_subqueue() in wx_maybe_stop_tx()?
>=20
> The retained totals that wx_get_base_stats() reports in tx->stop and
> tx->wake have the same asymmetry. The later "net: wangxun: expose VF
> stats through ndo_get_stats64" commit in the series does not touch
> wx_maybe_stop_tx() or the stat_ops.
>=20
>> +
>> +out:
>> + rcu_read_unlock();
>> +}
>> +
>> +static void wx_get_base_stats(struct net_device *dev,
>> +      struct netdev_queue_stats_rx *rx,
>> +      struct netdev_queue_stats_tx *tx)
>> +{
>> + struct wx *wx =3D netdev_priv(dev);
>> +
>> + /* Read the retained values the same way as wx_get_stats64(), so =
that
>> + * they cannot be updated while they are being gathered.
>> + */
>> + spin_lock(&wx->hw_stats_lock);
>> + rx->bytes =3D wx->qstats_base_rx.bytes;
>> + rx->packets =3D wx->qstats_base_rx.packets;
>> + rx->alloc_fail =3D wx->qstats_base_rx_stats.alloc_rx_buff_failed;
>> + rx->csum_unnecessary =3D
>> + wx->qstats_base_rx_stats.csum_unnecessary_cnt;
>> + rx->csum_bad =3D wx->qstats_base_rx_stats.csum_err;
>=20
> [Severity: Low]
> The commit message says:
>=20
>    The PF-only hardware counters that have no netdev-genl attribute =
stay
>    available through ethtool -S, among them rdmdrop, which the driver
>    reports as rx_no_dma_resources;
>=20
> Is that accurate for rdmdrop? wx_update_stats() adds in the
> clear-on-read WX_RDM_DRP_PKT register:
>=20
>    hwstats->rdmdrop +=3D rd32(wx, WX_RDM_DRP_PKT);
>=20
> ethtool -S labels this counter rx_no_dma_resources.
>=20
> netdev.yaml defines rx-hw-drop-overruns as "Number of packets dropped
> due to transient lack of resources, such as buffer space, host
> descriptors etc.". rx-hw-drops also covers packets that entered the
> device but never left it.
>=20
> include/net/netdev_queues.h allows get_base_stats() to report
> device-level counters that belong to no queue. sfc and bnge already
> report similar counters as hw_drop_overruns.
>=20
> Could wx_get_base_stats() fill rx->hw_drop_overruns from rdmdrop on =
the
> PF (!wx->is_vf)?
>=20
> WX_RDM_DRP_PKT may also count drops on VF pools when SR-IOV is =
enabled.
> If that is the reason to leave it out, could the commit message say so
> instead? The rest of the series does not change this.
>=20
> [ ... ]
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130083407.78429-1=
-mengyuanlou%40net-swift.com
>=20

