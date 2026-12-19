Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705934;
	b=d7rdAfUPCgGpO6u+y+17IAZVAdyfIdZUqCY/ukStfHTc2gG84lzFTGvbo+lm5t9rLGDD
	 siHvno6fCftfZ97SgsAi6LPE9AnQWZQzgQc7GTqpFkmVlz4lKHa3XTXjdWrTOX09DkPdr
	 TEkSvZSUMpK/9gP/+ldgnbSgaSvkYpxoTmZrtwjlCLZ9p3L1/I/Ev6ERGQ6bo5e57uKy/
	 7BtMxJeKMyna8FSqa6ftH0QU4URCmRgFUaD9jcnXME9sPV6cNnYlC4xlqA+xRfUN+GAm3
	 fdymIoPHnBlszvS7A6KMcmS7Onx3lClztlD14LkVwHMt0e8+AwZG8Gev7r9O5UYJ7zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705934;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=6wU52ZX361FQM2aGqenRnlAW9m6BXkIPd9MYRQtGACY=;
	b=etv0e0oODqETkrWhWZzNPGZWzCyAfkXOPcxuKZoK4vlpHV4gsMGEUDlmffAX4v5D9dBG
	 bImvErtiLHXO2gQj9jpURGb8MWSJc/KdsJqk6EsTcGs4cxLOGLvc7klXCbADDcZZyq8Qx
	 yINWm1lN0tVtWb5bO7LSFf6yjsOTPld5DQrr/KCQU3cFXWuT9dj3RBQSdnBZxU/efAjfs
	 n2Ji6KBLT8kmfnL8dgqcyM2J1aoaO+5FiibOl56z627OicR+zs9bBZNgxb+uAE0fVQFB6
	 Svc3ukkuc6N1KXztbEbugBrrcyAB/k5xN5J3fB3jdq22gxtfLsHBSf/EjesbxcdOJow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=MHMksvCi;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BB2606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61BB2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=MHMksvCi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797705931; bh=CGe4H0efVi+FSXSg1aJFI/Qg0a/IJKqyf6j0FnrlgHE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=MHMksvCiCMMvGFaEIt0iGYIp/rETh/JnnHApqc0mO+FEmsqLR1GZbn7lejzqYdDJu
	 vMrni0S2jsfqZ74YtqTNARZ3oimNHjMmSsCOuMOKQjXYdQRxt482BsMWMP3zz+nbRo
	 op5c/lnHDBiyvVj5tlMXpbtHfNYjeNTTnJrqa5cqFPjVx5bpqwl9faIYmasOkc1hI2
	 xh84J5pyvm7KJqNusPHUz0WG3ILBqrLTx8ub2C0tDFjDIVdgF+Mvz2jI7RH4gsLm+m
	 pWmg9v/Mq2yK0fPZDRrvSAd++itLXnV6SIIM8lWsm6ePACblrlDTK2NRduV2xFa9aI
	 NPlq1nOacOUVQ==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, Jamal Hadi Salim
 <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net-next v2 2/2] net/sched: sch_cake: charge an SCTP GSO
 packet by its own segments
In-Reply-To: <20261218085957.1308631-2-julius@bairaktaris.de>
References: <20261218-cake-ackfilter-window-v2-0-julius@bairaktaris.de>
 <20261218085957.1308631-2-julius@bairaktaris.de>
Date: Sat, 19 Dec 2026 19:45:30 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87h5g9az3p.fsf@toke.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Julius Bairaktaris <julius@bairaktaris.de> writes:

> cake_overhead() charges a GSO skb the overhead of each segment it will
> be sent as, taking every segment but the last as gso_size plus the
> headers. SCTP builds its GSO skbs with gso_size set to GSO_BY_FRAGS
> (0xFFFF), and each skb on the frag list is one packet. For those,
> every segment but the last is charged as 65535 bytes plus headers, and
> the length of the last one wraps and is charged the mpu, so a
> two-packet SCTP skb of 3 kB costs the shaper and the flow's deficit
> about 65 kB. Every flow on the qdisc then loses link time to a local
> SCTP sender, and the adjusted-size statistics are wrong. CAKE computes
> this for every GSO skb it does not split at enqueue, as with
> no-split-gso.
>
> Charge a GSO_BY_FRAGS skb per skb on its frag list, each as the
> headers in the head plus its own length: the packets SCTP built. That
> split holds only while the head carries the headers alone. A tc program
> or action that makes part or all of the skb writable pulls packet data
> into the head, or the whole frag list, and leaves gso_size and gso_segs
> as they were. Such an skb cannot be split into the packets SCTP built
> and is charged as the one buffer it is.

Presumably such a TC program would also end up settings SKB_GSO_DODGY,
then? In which case we could handle this case in
qdisc_pkt_len_segs_init() (setting qdisc_cb->pkt_segs = 1) when we check
that anyway?

> A GSO skb that holds only its headers and has gso_segs 0 is charged
> nothing, whatever its gso_size: the per-segment sum takes segs - 1 as
> -1 and its two terms cancel.
> xen-netback sets gso_segs from the payload of a guest's frame and does
> not mark it SKB_GSO_DODGY, so a frame that holds only its headers
> arrives with gso_segs 0. Charge an skb of at most one segment as one
> packet, of its whole length when gso_segs is 0, since qdisc_pkt_len()
> has left its headers out then.

If that can really happen in xen-netback, that's a driver bug that
should be fixed, not a case we should handle in cake.
>
> Fixes: a729b7f0bd5b ("sch_cake: Add overhead compensation support to the rate shaper")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> Changes in v2:
> - Split the charge per frag-list skb only while the head holds just
>   the headers ((inner) transport offset plus the SCTP header);
>   otherwise charge one packet of skb->len. A tc program or action that
>   pulls the whole frag list into the head left gso_segs > 1 and nothing
>   to walk, and v1 charged 0 (Sashiko); one that pulls part of it left
>   payload in the head, which v1 charged once per segment. skb->len, not
>   qdisc_pkt_len(), which adds headers for segments that are not sent.
> - Charge an skb of at most one segment as one packet, and one with
>   gso_segs 0 as skb->len; the per-segment sum charged it 0 (Willem de
>   Bruijn, Sashiko).
> - Under QEMU (KVM), CAKE besteffort no-split-gso, 3 runs each:
>   with a tc egress BPF program that makes each SCTP GSO skb writable
>   over its whole length, a lone SCTP sender under a 100mbit shaper got
>   797 to 868 Mbit/s with v1 and 90 to 96 Mbit/s with v2. Pulling the
>   headers and 100 payload bytes instead, a kretprobe on cake_overhead()
>   showed each pulled skb charged len + (segs - 1) * 146 bytes with v1
>   and len with v2. Header-only TCP GSO skbs with gso_segs 0 (gso_size
>   1448 and 65535, 20 each) were charged 0 by v1 and 54 bytes, their
>   length, by v2.
>
>  net/sched/sch_cake.c | 32 ++++++++++++++++++++++++++++++--
>  1 file changed, 30 insertions(+), 2 deletions(-)
>
> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index 5a0199486f6b1..3cc83314a7a33 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c
> @@ -66,6 +66,7 @@
>  #include <linux/u64_stats_sync.h>
>  #include <net/netlink.h>
>  #include <linux/if_vlan.h>
> +#include <linux/sctp.h>
>  #include <net/gso.h>
>  #include <net/pkt_sched.h>
>  #include <net/sch_priv.h>
> @@ -1423,8 +1424,35 @@ static u32 cake_overhead(struct cake_sched_data *q, const struct sk_buff *skb)
>  
>  	WRITE_ONCE(q->avg_netoff, cake_ewma(q->avg_netoff, off << 16, 8));
>  
> -	if (segs == 1)
> -		return cake_calc_overhead(q, len, off);
> +	/* One packet. A GSO skb that holds only its headers can have
> +	 * gso_segs 0, and qdisc_pkt_len() then leaves those headers out.
> +	 */
> +	if (segs <= 1)
> +		return cake_calc_overhead(q, segs ? len : skb->len, off);
> +
> +	/* SCTP: each skb on the frag list is one packet, sent behind the
> +	 * headers in the head. An skb whose head holds more than those
> +	 * headers, or that has no frag list, cannot be split into those
> +	 * packets and is charged as the one buffer it is.
> +	 */
> +	if (shinfo->gso_size == GSO_BY_FRAGS) {
> +		const struct sk_buff *frag;
> +		u32 hdr = skb->len, adjlen = 0;
> +
> +		if (skb->encapsulation)
> +			hdr_len = skb_inner_transport_offset(skb);
> +		else
> +			hdr_len = skb_transport_offset(skb);

This is duplicated from outside the GSO_BY_FRAGS conditional.

> +		hdr_len += sizeof(struct sctphdr);
> +		skb_walk_frags(skb, frag)
> +			hdr -= frag->len;
> +		if (!skb_has_frag_list(skb) || hdr != hdr_len)
> +			return cake_calc_overhead(q, skb->len, off);

These special case checks should not be needed, cf the comments above.
> +
> +		skb_walk_frags(skb, frag)
> +			adjlen += cake_calc_overhead(q, hdr + frag->len, off);
> +		return adjlen;
> +	}

So really this whole thing could be just:

diff --git i/net/sched/sch_cake.c w/net/sched/sch_cake.c
index aa4043d662c1..56e4f17178da 100644
--- i/net/sched/sch_cake.c
+++ w/net/sched/sch_cake.c
@@ -1442,6 +1442,14 @@ static u32 cake_overhead(struct cake_sched_data *q, const struct sk_buff *skb)
                                        sizeof(_tcphdr), &_tcphdr);
                if (likely(th))
                        hdr_len += __tcp_hdrlen(th);
+       } else if (unlikely(shinfo->gso_size == GSO_BY_FRAGS)) {
+               const struct sk_buff *frag;
+               u32 adjlen = 0;
+
+               hdr_len += sizeof(struct sctphdr);
+               skb_walk_frags(skb, frag)
+                       adjlen += cake_calc_overhead(q, hdr_len + frag->len, off);
+               return adjlen;
        } else {
                struct udphdr _udphdr;


no?

-Toke

pw-bot: cr
