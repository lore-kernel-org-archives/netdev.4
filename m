Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178962;
	b=EIhJj4MpwnJ42+UsP9eTi60lY5ytcXfSOqmMhwPf+1F+D9G2xLnmPTesjKI/aLoDLNmc
	 wz3vvHy2h4b+331c0+mu74+Jf0Ps1DNYPXmwLt0hV/dWfIFL+oNFKSQZNBDxtlQ7xwEN4
	 BUXHS8iH9oRuPGV5j8vZRXzfZF0isCtP1N0tPzC6fZnqd+OFx+14JK/Ea/vcGJWg02Abq
	 PV0pej7BBmCCFdIIfZ6X5RQYcB4+dbYpAiT4xk+NcEZNkN1Nzx8l0sHkofwm5/eCQvLFm
	 ho35sAyZlbfL1ZC1zpJx/dwAJWSDnX7vS2NqT6Xl4lgWLYJCpjsGrxtMcZpxWqykIMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178962;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=x6DUj8bXdwReCDGEJcPi9wbRBZ2oEFKBfWGHzUF//kU=;
	b=fJWe7ltH9QwPZ9iGrHLVhF1kbREKItmjdIxM246spSnYSeSyJCnlfDK/26HLCcKuSC3k
	 T1D1t2M97ElUfZ3nGCc4geWazgNezXxBpQAnv4EVgNsUw0bzMxigE0eZnbpe7nyGcRP5X
	 ZeIo1rzOWUKHM3eQh8PWaI7F1PEE2dp8l44jkcnRtJKBHnB9vxYbmUzd+r9UNKEP0OPvh
	 ISkuaVVL0UKWOe3JLDkqxFAtHCfM3GYM2XXQ3lFmJFOtyfh6Lh2C/fJrVb70pOG664Rx0
	 uHo2khd/5G9PUq+iVtDkPwQPqZzFTjGuO+h9AUIUJhknDpzqxYKNgAO/2+zcO5LJUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE389606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE389606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpgz15t1796178898t72dc1167
X-QQ-Originating-IP: vDmyDeJyX6PmGMAsB02LbMeoPAaiRl6F3p/rnQtxRKA=
Received: from smtpclient.apple ( [122.235.196.55])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 10:34:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7776915537429064931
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
Subject: Re: [PATCH net-next v2 1/3] net: libwx: preserve queue stats across
 reconfiguration
From: "mengyuanlou@net-swift.com" <mengyuanlou@net-swift.com>
In-Reply-To: <179611418308.3146.8210544015669457449@kernel.org>
Date: Wed, 2 Dec 2026 10:34:45 +0800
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
Message-Id: <3EC978D3-01D9-422A-8EDE-0043BA269EB3@net-swift.com>
References: <20261130083407.78429-2-mengyuanlou@net-swift.com>
 <179611418308.3146.8210544015669457449@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: Nl7eTg5yGHnwhbemT4nRs9zton6CsVR7kRqbwCrB8w8jtrw8/Lot6uzR
	0Cud+NZY3gotgENLh3izZpDxGdTV/KtRnKMMcK21RgosFmT9e3Fafr+F9zlp4OJWrY+peRg
	393Ce6ysIWKeSm608/pwbynkQZNdpjMKtotJBQvXBWp/GuM5ylgegZsPhb3S5UF6s+RQUJj
	HZJeXATUA6FL6sjiJUJkaR8oMX8QCJ2EMx5xuSDr6l7HUjayCbGK3w4UbaSQhgph6JZMlWM
	bMqXOLtBytFWRB/nMvI23YEURQ8TYgbEgOVYECMZD3NI13YT8fYR3MHqRx44i3OiQlclbXx
	4dnbcFrrNG6MyAgL7qZQLHzBNk/Azt0M6bqyBGmv0rbOVUzClgTs8u8SPSeeYyIo4WsXNu2
	dVTchElbErW8BmYHzZ4Q741j3WLp85TfSW2LWoUtMEzaaTqjz0ms6yurZ4KG2ik8maWgB62
	Z2e/tZ6rzqvFYqnsHi46Rjd2FuUjdJ9ehc2wJDajCFRgcvyY2SEcDz9hAjnh32teouLW751
	oGDnhDNJHc5ni0OHizJVtxy5lvkrp7ac/zVF0YT4gQBwhJgXR0pbaeOCTi6P9dh+d2r0/7G
	1L2V+iw6EN2i921fPuQJh8ddB7rlkkAAqbu8BUV9BXzhRfZHCnnpmw0xb0zJotlzFrzBP5R
	OEa2WHr0jaY+DBzyZUFOrmJKVrxvdt4DEJcZinVDE4VkoHFcztMTVtag+5qvmxZnVe029ey
	v/S27tsbKf1k56fYwzXLjcpi/AdaFVcNXwIkBJeNZJOpeFe7aSWGUkF+QO1dieY0WG294qG
	H/xoMUGi8ShN/ACDlv1Wa7CN3dz3xsj1JbPJomC+lLtqy3VqGYrcoKqxPY54KJXXAD8h8np
	5QwU4rbcgpS/MYCvyd7GGJ3fF2CWt2l4Tm6OGidSiFVOD4gipPd8wx+fJkf682TvYjK93Oj
	gBK+XUxK5/6/hT6p3Gjp25SIPFUFBSwufNAt4JYUWoOIrNHJErEzEP0HUVKoo5fjVJv1Han
	BIfh4lk69pNlh1chZUb6FZFg9I6EvihknTi2g4bbiFSeaQhv2iHPys2MrAs4eB38eG4Xdxu
	8NgPfGqFsSG1IOuQGhJLeDspPbRxQnPJ8b5chEuF+aZLpyvfeJA+gtg/bbLHKLEOA==
X-QQ-XMRINFO: OD9hHCdaPRBwArA6RyfgiPVOvkJ/s1XdWw==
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
> - [Medium] wx_get_stats64()
>  (drivers/net/ethernet/wangxun/libwx/wx_lib.c:3147-3148) reads=E2=80=A6
> - [Low] The new TX stop counter and the existing wake counter do not
>  count the same events, so wake can be larger than stop.
> - [Low] This feature patch also carries an unannounced fix for an
>  existing bug.
>=20
> --
>=20
> net: libwx: preserve queue stats across reconfiguration
>=20
> When queue vectors are freed, this patch keeps the per-ring packet, =
byte
> and error counters in new qstats_base_* accumulators, protected by
> hw_stats_lock. It also splits the ring u64_stats_sync into napi_syncp =
and
> xmit_syncp, initializes both, and moves the rx/tx error counters under =
the
> seqcounts. A new stop_queue counter is added next to restart_queue, =
and
> the pair is reported as retained stop/wake counters.
>=20
>> diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c =
b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
>> index 10f095fb7085c..2868232792588 100644
>> --- a/drivers/net/ethernet/wangxun/libwx/wx_lib.c
>> +++ b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
>=20
> [ ... ]
>=20
>> @@ -1021,12 +1039,18 @@ static int wx_maybe_stop_tx(struct wx_ring =
*tx_ring, u16 size)
>> /* We need to check again in a case another CPU has just
>> * made room available.
>> */
>> - if (likely(wx_desc_unused(tx_ring) < size))
>> + if (likely(wx_desc_unused(tx_ring) < size)) {
>> + u64_stats_update_begin(&tx_ring->xmit_syncp);
>> + ++tx_ring->tx_stats.stop_queue;
>> + u64_stats_update_end(&tx_ring->xmit_syncp);
>> return -EBUSY;
>> + }
>>=20
>> /* A reprieve! - use start_queue because it doesn't call schedule */
>> netif_start_subqueue(tx_ring->netdev, tx_ring->queue_index);
>> + u64_stats_update_begin(&tx_ring->xmit_syncp);
>> ++tx_ring->tx_stats.restart_queue;
>> + u64_stats_update_end(&tx_ring->xmit_syncp);
>>=20
>> return 0;
>> }
>=20
> [Severity: Low]
> Can tx wake end up larger than tx stop here?
>=20
> On the reprieve path, netif_stop_subqueue() has already stopped the =
queue
> because the ring was full, and netif_start_subqueue() restarts it. =
That
> increments restart_queue but not stop_queue. wx_ring_get_tx_stats() =
then
> reports:
>=20
>    stats->tx.stop =3D ring->tx_stats.stop_queue;
>    stats->tx.wake =3D ring->tx_stats.restart_queue +
>                     restart_queue_napi;
>=20
> wx_free_q_vector() folds both values into qstats_base_tx_stats, so =
each
> reprieve adds a wake with no matching stop.
>=20
> The comment on struct wx_tx_retained_stats says these counters are =
"named
> after what netdev-genl reports". The later patch "net: wangxun: expose
> queue stats via netdev-genl" reports them as tx-stop and tx-wake =
through
> wx_get_queue_stats_tx() and wx_get_base_stats(). netdev.yaml defines
> tx-stop as the number of times the driver paused accepting new tx =
packets
> because the queue was full, and the reprieve path does pause the =
queue.
>=20
> Other drivers that use netif_subqueue_maybe_stop(), such as fbnic, =
count
> neither a stop nor a wake for the reprieve result, so the two counters
> stay paired.
>=20
> The commit message states "the reprieve path only adds a wake". Should =
the
> reprieve either count a stop as well, or not be counted as a wake?
>=20
> [ ... ]
>=20
>> @@ -2182,6 +2208,8 @@ static int wx_alloc_q_vector(struct wx *wx,
>>=20
>> /* apply Tx specific ring traits */
>> ring->count =3D wx->tx_ring_count;
>> + u64_stats_init(&ring->napi_syncp);
>> + u64_stats_init(&ring->xmit_syncp);
>>=20
>> ring->queue_index =3D txr_idx;
>> ring->reg_idx =3D wx_get_reg_idx(wx, txr_idx, false);
>=20
> [Severity: Low]
> This isn't a regression, but these u64_stats_init() calls, and the one
> added for RX rings, seem to also fix an existing bug.
>=20
> Before this patch, ring->syncp was never initialized. The rings come =
from
> kzalloc_flex() in wx_alloc_q_vector(), and there is no =
u64_stats_init()
> anywhere under drivers/net/ethernet/wangxun at the baseline.
>=20
> On 32-bit SMP kernels with CONFIG_DEBUG_LOCK_ALLOC, the first
> u64_stats_update_begin(&ring->syncp) in wx_clean_rx_irq() or
> wx_clean_tx_irq() runs seqcount_acquire() on a zeroed lockdep_map. =
That
> prints "INFO: trying to register non-static key" and turns lockdep =
off.
>=20
> The baseline also updated the 64-bit rx_stats/tx_stats counters
> (non_eop_descs, csum_err, csum_good_cnt, alloc_rx_buff_failed, rsc_*,
> restart_queue, tx_busy) outside any syncp section. wx_update_stats() =
read
> them without fetch_begin/retry, so 32-bit readers could see torn =
values.
>=20
> Could the initialization and the move under the seqcount go into a
> separate patch with a Fixes: tag? That would let them go to net and
> stable instead of riding along with this feature change.
>=20
> [ ... ]
>=20
>> @@ -3087,39 +3146,42 @@ void wx_get_stats64(struct net_device =
*netdev,
>>=20
>> num_rx_queues =3D READ_ONCE(wx->num_rx_queues);
>> num_tx_queues =3D READ_ONCE(wx->num_tx_queues);
>> + /* Pair with kfree_rcu() in wx_free_q_vector(). */
>> rcu_read_lock();
>> + /* wx_free_q_vector() folds a ring into the base values under the =
same
>> + * lock, so the snapshot cannot mix a ring with its retained value.
>> + * The lock has to span the ring walk: the base values are read =
after
>> + * it, and a ring folded in between would be counted twice.
>> + */
>> + spin_lock(&wx->hw_stats_lock);
>=20
> [Severity: Medium]
> Can the queue counts read here be stale by the time hw_stats_lock is
> taken?
>=20
> num_rx_queues and num_tx_queues are read before the lock. The ring =
walk
> and the qstats_base_* values are only consistent under the lock. The =
new
> counts and ring pointers are also published without hw_stats_lock:
> wx_set_num_queues() sets the counts, then wx_alloc_q_vector() calls
> rcu_assign_pointer().
>=20
> Consider a /proc/net/dev reader, which holds only RCU and not RTNL:
>=20
> CPU1
> wx_get_stats64()
>    num_tx_queues =3D READ_ONCE(wx->num_tx_queues);   /* 4 */
>    <preempted>
>=20
> CPU2 (ethtool -L 8 under RTNL)
> wx_clear_interrupt_scheme()
>    wx_free_q_vectors()      /* folds rings 0..3 into qstats_base_* */
> wx_init_interrupt_scheme()
>    wx_set_num_queues()      /* 8 */
>    wx_alloc_q_vectors()     /* publishes rings 0..7 */
> open, traffic flows on rings 4..7
>=20
> CPU1 resumes
>    spin_lock(&wx->hw_stats_lock);
>    walks only i < 4, then adds the full qstats_base_*
>=20
> The reader leaves out the live counters of rings 4..7. Its rx/tx =
packets
> and bytes can then be lower than an earlier snapshot. The same happens =
if
> CPU1 reads 0 just after wx_free_q_vectors().
>=20
> The commit message says the ordering "keeps base plus live rings
> invariant at every instant" and that "a reader which pairs the counts
> with the base values cannot skip a ring". wx_get_stats64() is =
unchanged
> later in the series.
>=20
> wx_update_stats() already reads the counts after spin_lock(). Would =
moving
> these two READ_ONCE() calls after spin_lock(&wx->hw_stats_lock) be =
enough
> to make wx_get_stats64() match that claim?
>=20
Reading num_rx_queues and num_tx_queues before taking hw_stats_lock =
indeed allows
a preempted reader to walk rings with stale counts after a queue =
reconfiguration and fold.

I'll move both READ_ONCE() calls after spin_lock(&wx->hw_stats_lock) in =
v2.
---
pw-bot: cr

> pw-bot: cr



> [ ... ]
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130083407.78429-1=
-mengyuanlou%40net-swift.com
>=20

