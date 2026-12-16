Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414000;
	b=uoKThHh4QoTYf2Vm9SOe2s9i+0K2VA7yAVSByMBZUv1KwKofuarJImF5QuFKfXFgVb7e
	 u84pFsGbGwnksvrVWelq2GhLy11wQjc2A4E/76HeqaOvvGn4emeW96sfE/098w05QxZra
	 yQSjWsGDjX2WZ0b6bsrHNpdsEtRWPXn2vM255DcI0bdx12VYrniWJcElIABVLwQNIDevq
	 gTu/oz6THgKXweMQ/eb3QW9ku765Rz0U6ud6o4hJidyD4rmVabikjcRd9nQK9Z55MCwWk
	 lO0K/qHSh5FARjCRd/2rB7r0KAL18lxPCravMLSYCWu9biXZTnF7KZ1ggDiiHGFn+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414000;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=eTOdCnzSI8y7v9deDNKUsy5DERRQ+iep0OzQASI4m4E=;
	b=gTKuTYsX8q94wehL62oeH79kkl2VnEBGsngYE8m3yw89YcYf4HClrDMUTaqiJPIJrYUk
	 rqp7NSsV1Ft5XsfECKAdwY0rIMiahbc5RSGrUTX8Wi+FJfGambPlXrGvLl4yuhHw4wbDF
	 +7x1YrWg5Go/+rC+RqHAPz5EejDbN3IEhtZp9eaQwxN2z9bs43YNp/rUgwnpb/Pae/N3J
	 /q9vWWMsT0JGvCv5+NdjQ6Qx1BNSSFQJNKJtq+/SzMni31gDp4UHUA2oqi6+5fJZSDLfH
	 XFiZ3ZFvLF2nyyei79SUsxQMBeCzUX+rZaBHysMLaKSlGliJXZJzU3RXO5V0f1tEEeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6D3606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: zesmtpgz7t1797413937t63919ecc
X-QQ-Originating-IP: I6yQLxc1UMCVN5Wl07plsKR1KzjVQnurwtbVGEeGzU8=
Received: from smtpclient.apple ( [60.186.22.221])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 16 Dec 2026 17:38:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7206759393530978788
EX-QQ-RecipientCnt: 11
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
Subject: Re: [PATCH net-next v3 1/3] net: libwx: preserve queue stats across
 reconfiguration
From: "mengyuanlou@net-swift.com" <mengyuanlou@net-swift.com>
In-Reply-To: <179732526299.3136.11960039212298395613@kernel.org>
Date: Wed, 16 Dec 2026 17:38:43 +0800
Cc: netdev@vger.kernel.org,
 jiawenwu@trustnetic.com,
 andrew+netdev@lunn.ch,
 davem@davemloft.net,
 edumazet@kernel.org,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 duanqiangwen@net-swift.com,
 linglingzhang@net-swift.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <8BB178EF-C52F-432B-B80A-CA79306F7EA0@net-swift.com>
References: <20261211081129.31638-2-mengyuanlou@net-swift.com>
 <179732526299.3136.11960039212298395613@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: OdagxnCWHD+yI75NEQndLCYqLtkpOy8xAvWWLgZEiJuK7aUCmmijLS2L
	/k6oQ+nxWO5iuosDNP7Nd2nCu1aCH7dAhT9pDrGZRCqTctmmdPmxE/ZlgFUNuACPO9MF6Gj
	QKfJjhfO0KPgrrJpH3CgVUclOHUW59wmquHohnSFYpGt52XZ9CjxvI0wP+QZUaCmYfRFZa2
	G59MW7VjzkKKgOgAY82mCJROSm0cTgE3QskfPcbohZAg/iv8jzxsEUsKkSnQzHppUvcNEvZ
	d/mw0+K415DGfldD/atU+tbhX3KxKIGD5Rg5Uqtg15k+/bkGWKkZ/spxQY08D5yC8tQlouq
	g2Gp2KNPINgH+f2FHvqjQb9lroS7+jC0iF2PPa7xnIT7vqm02eeTIkL5YndjAt+mY7pSf4A
	CFX754Qxdr0liKKAZJC0iLtSyOa4cKvEUtCOOcL9W3XX/VZTH4ai9zkcQMr6HrxYT2W+6c2
	OP+CIcshKi4GykSEwUwSjtcwuWRGRHTwm4bNZV8xBTY9CXfeTCCCZd9Ab261AQsF20LPE+Y
	oDUt1JryLaxz+K9J4gWgnFubTNFz1j2DSNjn2vHAvKe30zoO+3JzGmEEijJ4p150QxzcI5v
	oqHRqzEXXz45npxheQ7XSibdOsTU0bCobseJCO6LiTorHZkUR5QY/ogh8SpaXu78uoh7JOE
	EHoxk+E4aLOR3kU5Go0n836vRySt0jcZ5LAOvcb7Wdkoeg0pGOqDhfqQ4aYDl8I9SKHGby5
	T+mepAXW1XlefDcELZL06HGk0O99RsnaEfS/UO/P+cKzwF1s7khRijlReIv7D1HEcbcoa9o
	ZuLwmAUwxOfHdrNq6M6BwUopBHzHvAxq53iX3jg/Ny9lsLL0Ystn3ZQuUIFAaGP+Ui9HoPf
	9mdgBbZw1m6mW99MrD97MGw4j0ZIQjcXqkekYALn2A55f05X+i649s7k68VhQZfpmlyCevX
	F4p6XzA3C66NDm4oIXUEPhcSpu9E3CrdcMvKCfcYz1o3xYzGwsQ3yfzBZmOWelfXOI+mR0W
	kLT+WlLA81v8vaCtYITlz8J9MAq13m5SKoAhIGEWCjdS79kP/PB3Zl9BQ4rkLww7+9kUjrr
	w==
X-QQ-XMRINFO: Mp0Kj//9VHAxS7Teg/lnRm0TQMpGWRlA2Q==
X-QQ-RECHKSPAM: 0



> 2026=E5=B9=B412=E6=9C=8815=E6=97=A5 =
17:01=EF=BC=8Cnetdev-bot+sashiko@kernel.org =E5=86=99=E9=81=93=EF=BC=9A
>=20
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let =
patchwork
> know by including "pw-bot: cr" as a separate line at the end of your =
reply
> (one such reply per series is enough).
>=20
> - [Medium] The commit says it fixes 32-bit torn reads of the error
>  counters ("rx_stats and tx_stats ... summed by wx_update_stats() =
with=E2=80=A6
> - [Medium] net: libwx: torn 64-bit stats from struct copy in
>  wx_ring_get_rx/tx_stats()
> - [Low] The commit message leaves out the Fixes: tag on purpose.
>=20
> --
>=20
> net: libwx: preserve queue stats across reconfiguration
>=20
> When queue vectors are freed, this commit keeps the per-ring packet, =
byte
> and error counters in new qstats_base_* accumulators. The aggregate
> statistics therefore survive ethtool -L, resets and resume. It also
> initializes the per-ring u64_stats seqcounts, now split into =
napi_syncp
> and xmit_syncp, moves the ring error counters under them, and adds a =
tx
> stop counter.
>=20
>> No Fixes: tag is added on purpose: the initialization cannot be
>> separated from the per-queue readers this series adds, so the lockdep
>> and torn-read fixes are not queued for stable.
>=20
> [Severity: Low]
> Is this reason accurate?
>=20
> At the baseline, nothing in drivers/net/ethernet/wangxun/ calls
> u64_stats_init() on wx_ring::syncp. The rings come zeroed from
> kzalloc_flex() in wx_alloc_q_vector().
>=20
> The readers in wx_get_ethtool_stats() and wx_get_stats64() already =
call
> u64_stats_fetch_begin() on that syncp.
>=20
> It looks like the lockdep problem could be fixed on its own by calling
> u64_stats_init(&ring->syncp) in wx_alloc_q_vector(). That fix would =
not
> need the napi_syncp/xmit_syncp split, the qstats_base_* accumulators, =
the
> stop counter or the per-queue readers added later in the series.
>=20
> The seqcount has been uninitialized since it was added:
>=20
>  3c47e8ae113a ("net: libwx: Support to receive packets in NAPI")
>=20
> Could the initialization be split out and sent to net with a Fixes: =
tag
> for 3c47e8ae113a? Stable kernels that carry that commit would then get =
the
> fix too.
>=20

I prefer not to split it out. And I will change the commit.



>> diff --git a/drivers/net/ethernet/wangxun/libwx/wx_hw.c =
b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
>> index 8385d2ee56c93..ee2a6ad8b801a 100644
>> --- a/drivers/net/ethernet/wangxun/libwx/wx_hw.c
>> +++ b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
>> @@ -2920,13 +2920,13 @@ void wx_update_stats(struct wx *wx)
>=20
> [ ... ]
>=20
>> u32 i;
>>=20
>> - if (test_bit(WX_STATE_DOWN, wx->state) ||
>> -    test_bit(WX_STATE_RESETTING, wx->state))
>> - return;
>> -
>> spin_lock(&wx->hw_stats_lock);
>> + update_hw_stats =3D !test_bit(WX_STATE_DOWN, wx->state) &&
>> +  !test_bit(WX_STATE_RESETTING, wx->state);
>=20
> [ ... ]
>=20
>> @@ -2934,48 +2934,55 @@ void wx_update_stats(struct wx *wx)
>=20
> [ ... ]
>=20
>> + wx->non_eop_descs =3D
>> + wx->qstats_base_rx_stats.non_eop_descs + non_eop_descs;
>> + wx->alloc_rx_buff_failed =3D
>> + wx->qstats_base_rx_stats.alloc_rx_buff_failed +
>> + alloc_rx_buff_failed;
>> + wx->hw_csum_rx_error =3D
>> + wx->qstats_base_rx_stats.csum_err + hw_csum_rx_error;
>> + wx->hw_csum_rx_good =3D
>> + wx->qstats_base_rx_stats.csum_unnecessary_cnt + hw_csum_rx_good;
>> +
>> + /* The ring counters are folded into this value when they are =
freed,
>> + * so keep it current even while RSC is turned off and no ring can
>> + * add to it.
>> + */
>> + wx->rsc_count =3D wx->qstats_base_rx_stats.rsc_count + rsc_count;
>> + wx->rsc_flush =3D wx->qstats_base_rx_stats.rsc_flush + rsc_flush;
>=20
> [ ... ]
>=20
>> rcu_read_unlock();
>> - wx->restart_queue =3D restart_queue;
>> - wx->tx_busy =3D tx_busy;
>> + wx->restart_queue =3D wx->qstats_base_tx_stats.wake + =
restart_queue;
>> + wx->tx_busy =3D wx->qstats_base_tx_stats.tx_busy + tx_busy;
>=20
> [Severity: Medium]
> The commit message says a 32-bit reader could see torn error counters, =
and
> that these counters are now protected. Does that protection reach the
> values that ethtool -S actually returns?
>=20
> These aggregates are written under hw_stats_lock here. However,
> wx_get_ethtool_stats() reads them after wx_update_stats() has dropped =
the
> lock, with plain loads and no seqcount:
>=20
> drivers/net/ethernet/wangxun/libwx/wx_ethtool.c:wx_get_ethtool_stats() =
{
> wx_update_stats(wx);
>=20
> for (i =3D 0; i < WX_GLOBAL_STATS_LEN; i++) {
> p =3D (char *)wx + wx_gstrings_stats[i].stat_offset;
> data[i] =3D (wx_gstrings_stats[i].sizeof_stat =3D=3D
>   sizeof(u64)) ? *(u64 *)p : *(u32 *)p;
> }
> ...
> if (test_bit(WX_FLAG_RSC_CAPABLE, wx->flags)) {
> for (k =3D 0; k < WX_RSC_STATS_LEN; k++) {
> p =3D (char *)wx + wx_gstrings_rsc_stats[k].stat_offset;
> data[i++] =3D *(u64 *)p;
> }
> }
> ...
> }
>=20
> Other wx_update_stats() callers can rewrite these fields at the same
> time: wx->tx_busy, wx->non_eop_descs, wx->restart_queue,
> wx->hw_csum_rx_good, wx->hw_csum_rx_error, wx->alloc_rx_buff_failed,
> wx->rsc_count and wx->rsc_flush. Examples are ngbe_service_task() and
> txgbe_service_task() from the workqueue, and wx_get_stats64() from
> ndo_get_stats64.
>=20
> On 32-bit, each of these u64 stores is done as two 32-bit stores. If =
one
> of these counters carries into its high word during a concurrent =
update,
> can ethtool -S still return a torn value?
>=20
> The unlocked read in wx_get_ethtool_stats() was already there before =
this
> patch. With the early return removed, though, the stores now also =
happen
> while the device is DOWN or RESETTING. The commit message names =
exactly
> that state as where ethtool -S shows the retained values.
>=20
> The new hw_stats_lock comment in wx_type.h also says "Readers hold it
> while they pair the live rings with the retained values", but this =
reader
> does not take the lock.

Makes sense, thanks. I'll take hw_stats_lock in this reader too the
overhead is small, and it keeps the locking consistent with the comment.

>=20
> [ ... ]
>=20
>> diff --git a/drivers/net/ethernet/wangxun/libwx/wx_type.h =
b/drivers/net/ethernet/wangxun/libwx/wx_type.h
>> --- a/drivers/net/ethernet/wangxun/libwx/wx_type.h
>> +++ b/drivers/net/ethernet/wangxun/libwx/wx_type.h
>> @@ -1114,13 +1128,65 @@ struct wx_ring {
>> };
>>=20
>> struct wx_queue_stats stats;
>> - struct u64_stats_sync syncp;
>> + /* Guards the counters updated from NAPI: stats and rx_stats on an =
RX
>> + * ring, stats and tx_stats.restart_queue_napi on a TX ring.
>> + */
>> + struct u64_stats_sync napi_syncp;
>> + /* Guards the counters updated from the xmit path on a TX ring:
>> + * tx_stats.restart_queue, tx_stats.stop_queue and tx_stats.tx_busy.
>> + * Keep it separate from napi_syncp so that the two producers never
>> + * hold the same seqcount odd at the same time.
>> + */
>> + struct u64_stats_sync xmit_syncp;
>> union {
>> struct wx_tx_queue_stats tx_stats;
>> struct wx_rx_queue_stats rx_stats;
>> };
>> } ____cacheline_internodealigned_in_smp;
>>=20
>> +struct wx_rx_ring_stats {
>> + struct wx_queue_stats queue;
>> + struct wx_rx_queue_stats rx;
>> +};
>> +
>> +struct wx_tx_ring_stats {
>> + struct wx_queue_stats queue;
>> + struct wx_tx_retained_stats tx;
>> +};
>> +
>> +static inline void wx_ring_get_rx_stats(struct wx_ring *ring,
>> + struct wx_rx_ring_stats *stats)
>> +{
>> + unsigned int start;
>> +
>> + do {
>> + start =3D u64_stats_fetch_begin(&ring->napi_syncp);
>> + stats->queue =3D ring->stats;
>> + stats->rx =3D ring->rx_stats;
>> + } while (u64_stats_fetch_retry(&ring->napi_syncp, start));
>> +}
>> +
>> +static inline void wx_ring_get_tx_stats(struct wx_ring *ring,
>> + struct wx_tx_ring_stats *stats)
>> +{
>> + u64 restart_queue_napi;
>> + unsigned int start;
>> +
>> + do {
>> + start =3D u64_stats_fetch_begin(&ring->napi_syncp);
>> + stats->queue =3D ring->stats;
>> + restart_queue_napi =3D ring->tx_stats.restart_queue_napi;
>> + } while (u64_stats_fetch_retry(&ring->napi_syncp, start));
>> +
>> + do {
>> + start =3D u64_stats_fetch_begin(&ring->xmit_syncp);
>> + stats->tx.stop =3D ring->tx_stats.stop_queue;
>> + stats->tx.wake =3D ring->tx_stats.restart_queue +
>> + restart_queue_napi;
>> + stats->tx.tx_busy =3D ring->tx_stats.tx_busy;
>> + } while (u64_stats_fetch_retry(&ring->xmit_syncp, start));
>> +}
>> +
>> struct wx_q_vector {
>> struct wx *wx;
>> int cpu;        /* CPU for DCA */
>=20
> [Severity: Medium]
> On 64-bit kernels u64_stats_fetch_begin() and u64_stats_fetch_retry()
> compile to nothing. This loop then relies on every u64 in the snapshot
> being read with a single load. Do the struct assignments here
> guarantee that?
>=20
> ring->stats, ring->rx_stats and ring->tx_stats are plain u64 fields in
> struct wx_queue_stats, struct wx_rx_queue_stats and struct
> wx_tx_queue_stats. Their writers are wx_clean_rx_irq(),
> wx_clean_tx_irq(), wx_maybe_stop_tx() and wx_xmit_frame_ring(). They
> update the fields with ordinary +=3D and ++ while another CPU can be
> running this reader.
>=20
> The old readers loaded ring->stats.packets and ring->stats.bytes one
> field at a time. Here, stats->queue =3D ring->stats and stats->rx =3D
> ring->rx_stats copy 16 and 48 bytes as a block. The compiler is free
> to lower such a copy to memcpy(). On x86-64 that can end up as rep
> movsb, which gives no single-copy atomicity per u64.
>=20
> A counter that is updated in the middle of the copy could then be
> returned with a mix of old and new bytes. That torn value would reach
> wx_get_stats64(), wx_update_stats() and wx_get_ethtool_stats(), and
> any later caller of these helpers. The plain accesses are also data
> races that KCSAN will report.
>=20
> wx_ring_get_tx_stats() has the same issue. It copies stats->queue =3D
> ring->stats as a block, and it reads ring->tx_stats.stop_queue,
> restart_queue, restart_queue_napi and tx_busy without any marking.
>=20
> Would it make sense to convert the ring counters to u64_stats_t and
> use u64_stats_add(), u64_stats_inc() and u64_stats_read(), or
> u64_stats_copy() for the block copy? Or, at least, to read each field
> with READ_ONCE() instead of assigning whole structs?


Agreed, that is a much cleaner and safer approach. For the next
version, I will convert the ring counters to u64_stats_t and use
u64_stats_add(), u64_stats_inc(), u64_stats_read(), and
u64_stats_copy() instead of plain struct assignments and unmarked
reads.=20


>=20
> --=20
> Sashiko AI review =C2=B7 =
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211081129.31638-1=
-mengyuanlou%40net-swift.com


pw-bot: cr




>=20

