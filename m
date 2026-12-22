Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930155;
	b=ByL9EJDzMEBgAnhx1+IYjM+yw2HsYwm5eleiYnOTui/SNgputKbPFRpNp9h7sJhRiXtg
	 mvsv75lSo4tlpSI7BlmVzZJ18wGckVoTqCdTYDwfhq+58umExrOOXmm0t4q4q+g0A6Zxn
	 XREDoXIVPZB/Ed0IQ/1IP+LbbNtcaqfLVRupFEUghTUTlLmKOxhhNGK826cydrFgIWWV/
	 j5Oj93oDfM3l+rgu/Q+MVyPBuvtkwmcGVyXdKdMYBpgZJ/bDKRnhyd3uSHU5w3CAqtlud
	 0byvItcWcg6+LIuCfFSOj4vQiOLJdVLxRKc/v3NkxkReEv9o8WkjrruGDKUAS+B0zzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930155;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UHsAV1X9M7+Hdjig45INoYplyxQ+J0wpkKet6+1bWPE=;
	b=HYGDZOmdYJsZrKe8yGb52ItPDYK+nuSmeDm1/dhJGcFuQ/+WQ8tQbd6SPVwCip72LMVN
	 PvP0nmmalXMZ25CI2TB2ym6GS27MqnrneilBhUyeBzb2aFueBMY/ujPY+Ij03bBRjjCIV
	 CpHF6eQbyWaLoZ+uOltnBFJF+et9f9oMbZxB6osfznQNZ4uUcZkiTLT2TKMUhGsuXW5K/
	 CNFaGoziglEiiYZRizg35T3R9Q+8TKQgl4dNF9dvdIeeGs41IgWd93YRdS2LPIYHz8vqk
	 xolCh/ubVdGFImdIKX6S/eeJbFa6ujAcOOIh6wgYJ2/UgXHxHJLNpmWnxw8Ekgkrnjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgwkk8De;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AFB606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgwkk8De
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4291F000DA;
	Tue, 22 Dec 2026 09:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930155;
	bh=UHsAV1X9M7+Hdjig45INoYplyxQ+J0wpkKet6+1bWPE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mgwkk8DegN5KU7yTBlI0GW1H1mjTpWaUxVBhCQIGHK42KbLYMDW7D23XzzoQtE7Y8
	 BLMdjb4SZmTFGI80S1EAG9bW8IOeNmCVdM1tRVvKnvev1eurvlRNpVfXH/rRcEBSa4
	 e2+kD0XC4XItiZoYLar3O6Th6m8OJd5YSBSSFHm9sccW3iAl69vuf3OQ3TyJGEOedC
	 7NwyaF2DvKKL0qrjaBqPAxUHcgdPCFbeob3Z+EBCihY4K8ElgV3kZbn0RlRpdcm8Ug
	 qPrbCt7UXFbwF6jZpSfvBPbdvjVUiDuPJEyaEseQBRCE93A4QWwVlXD6ZRCQSEu2JN
	 G+LJwjuLQlCqA==
Subject: Re: [PATCH net-next v2 2/2] net/sched: sch_cake: charge an SCTP GSO
 packet by its own segments
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: toke@toke.dk, netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Tue, 22 Dec 2026 09:02:34 +0000
Message-ID: <179793015443.3133.3195233691889125316@kernel.org>
In-Reply-To: <20261218085957.1308631-2-julius@bairaktaris.de>
References: <20261218085957.1308631-2-julius@bairaktaris.de>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The gso_segs == 0 part of the patch only works around the
  shared helper, inside CAKE.
- [Low] net/sched: sch_cake: redundant frag_list walk in cake_overhead()

--

net/sched: sch_cake: charge an SCTP GSO packet by its own segments

This patch changes cake_overhead() for SCTP GSO_BY_FRAGS skbs. Each skb
on the frag list is charged as its own packet. When the head holds more
than the headers, the skb is charged as one buffer instead. The patch
also charges an skb of at most one segment as one packet, and uses
skb->len when gso_segs is 0.

> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index 5a0199486f6b1..3cc83314a7a33 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c

[ ... ]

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

[Severity: Medium]
Would the gso_segs 0 case be better fixed in qdisc_pkt_len_segs_init()
or in xen-netback, rather than only here in cake_overhead()?

The commit message names the shared helper as the cause:

  "since qdisc_pkt_len() has left its headers out then"

In qdisc_pkt_len_segs_init() in net/core/dev.c, only a DODGY skb has
its gso_segs recomputed, or is dropped when it carries no payload:

net/core/dev.c:qdisc_pkt_len_segs_init() {
    ...
	if (unlikely(shinfo->gso_type & SKB_GSO_DODGY)) {
		int payload = skb->len - hdr_len;

		/* Malicious packet. */
		if (payload <= 0)
			return SKB_DROP_REASON_SKB_BAD_GSO;
    ...
	}
	qdisc_skb_cb(skb)->pkt_len += (gso_segs - 1) * hdr_len;
    ...
}

When a non-DODGY skb has gso_segs 0, the u32 arithmetic leaves pkt_len
at skb->len - hdr_len. For a frame that holds only its headers, that
is 0.

xenvif_tx_submit() sets gso_segs like this:

drivers/net/xen-netback/netback.c:xenvif_tx_submit() {
    ...
			skb_shinfo(skb)->gso_segs =
				DIV_ROUND_UP(skb->len - hdrlen, mss);
    ...
}

xenvif_set_skb_gso() never sets SKB_GSO_DODGY. A header-only frame from
a guest therefore never reaches the DODGY check.

The shared helper is left as it is. Would every other qdisc and action
that reads qdisc_pkt_len() (HTB, TBF, byte-quantum schedulers, policers)
still charge this guest frame 0 bytes and count it as 0 packets?

Software GSO drops such a frame, because tcp_gso_segment() returns
-EINVAL when skb->len <= mss. The frame can reach the wire only through
a TSO device whose driver sends a TSO request with no payload. The
accounting is wrong in either case.

One option is for qdisc_pkt_len_segs_init() to treat a non-DODGY skb
with gso_segs 0 like the DODGY case: recompute gso_segs, or drop the
skb when payload <= 0. Another is for xen-netback to reject or mark
such frames. Either would cover every qdisc, and would remove the need
for the "segs ? len : skb->len" special case here.

If the fix stays in CAKE, could the commit message explain why?

[ ... ]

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
> +		hdr_len += sizeof(struct sctphdr);
> +		skb_walk_frags(skb, frag)
> +			hdr -= frag->len;
> +		if (!skb_has_frag_list(skb) || hdr != hdr_len)
> +			return cake_calc_overhead(q, skb->len, off);
> +
> +		skb_walk_frags(skb, frag)
> +			adjlen += cake_calc_overhead(q, hdr + frag->len, off);
> +		return adjlen;
> +	}
>  
>  	/* borrowed from qdisc_pkt_len_segs_init() */
>  	if (!skb->encapsulation)

[Severity: Low]
Is the first skb_walk_frags() loop needed? It only computes skb->len
minus the lengths of the frag_list skbs. skb->len is skb_headlen() plus
the paged frags plus the len of every skb on the frag_list. So that
value is exactly what skb_pagelen(skb) already returns, without
touching the frag_list.

This branch targets the skbs SCTP builds. For those,
sctp_packet_gso_append() adds each packet to head->len and
head->data_len and leaves nr_frags at 0. skb_pagelen() then reduces to
skb_headlen().

Could the check be written as

    if (!skb_has_frag_list(skb) || skb_pagelen(skb) != hdr_len)

and the remaining loop pass hdr_len + frag->len to
cake_calc_overhead()? The local hdr could then be dropped.

As written, cake_overhead() walks the frag_list of every unsplit SCTP
GSO skb twice from cake_enqueue(), under the qdisc lock with BH
disabled. At a 1500-byte MTU that can be a few dozen nodes per skb.

The fallback path is worse. When a tc program or action has pulled
part of the payload into the head, the whole walk is done only to be
thrown away before skb->len is charged.

The practical cost is small, since the second walk reads cache-warm
nodes. The existing helper would still state the intent ("the head
holds only the headers") more directly than an open-coded subtraction.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-cake-ackfilter-window-v2-0-julius%40bairaktaris.de
