Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829747;
	b=TjUrRTuEJSnROCxlxhxyDfoHhH/IXhCEjq11zSKzYnuabTaeMuRIxHZGpTMxWEnKCYBb
	 vylUNjCN22dCH2aO1BjMZ6ObizHr4/kmHfesfIi/5GLO+PZYN34RC/PCJIHfJZbnLBfZr
	 4KeJ7JkfARTGGMcSesv3ITVTmThkIUShMbKUdmsaiDbMqeV5SNPwReZTl2AERqx//UR+3
	 osA/PuL5i77Ot6EHH2wNHLtGifP2MKRQ0h8w1HS1MlrvChkrqtxOJYpCjtP5cTMITgfWE
	 RBO0Xod0ZEQ1uWuyF65BWiUGQfrxtGv7yOc0DGP262jfYXoEcAXgNhisFgyrns/JUZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RrT173/U/jCZBvQpcOf71eSTMfRn8I9Ib6ouCtgAYuU=;
	b=asHozf7r4hEEQF0pVuDR9Du1lcZ4W9mn6IeLJ5w2vbhgcu8gNs/apfOOLqJ1dNKNnka6
	 6KO9LN1+sEMHhonajQNrD4emjTPsDk30a8GWwenTNVprIv89odhA/Do1PNQwoPwoNEXol
	 m+aGSaV4nD2bgU0bNfsnw2yqtkBCXMb+CZtlI3UN3McF4/Qx/TSz4chqW08CxoeKrqrx+
	 9Dg/fKSCXNbe4yCC8T6WSqRJnB5wRZhRLEqb1VkAWaJ4NPZrhfttUfHOcdWJfHlxc+VTa
	 Rc9CcMQuE+EIJuKG9kTUf3NwZq3zfDQbaHfCxB5w+BfXzgEcqwg8Rga+pL2xp+u+gog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LkgimQl8;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1BC606A33C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C1BC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LkgimQl8
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so1084075a12.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796829747; x=1797434547; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RrT173/U/jCZBvQpcOf71eSTMfRn8I9Ib6ouCtgAYuU=;
        b=LkgimQl85l2NSKCuVIjZCywftcRDa1mrdHNq/JLfdy2vBbDes7hT+0YMH3XFBDtV0J
         hAtUQsm19W4lQWMWXpfz8ikznl02gC3FSQsQvZwxeN70mWRDRoU+EE85aq0TsdU+Ahvg
         X8YXhqoWsbg7JoZeUq06DWaHJ0PQDvgDwuCOSWKpxiiWKQyXZZ0dzyXLoNQVB5xSqd55
         pD2s/pF9h5KXKSYye0mb2RRHgVAfOmJWzsiHHmsruNUgMgaMR6uXkkaaY1tKg5UVqixP
         ZhieDQP8qSboerGJ40ztWtiXeEnEAj3Y8T5ypluJp3liY7Bs7Yc/SuVVtPBZaC3/ujjf
         VpSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829747; x=1797434547;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RrT173/U/jCZBvQpcOf71eSTMfRn8I9Ib6ouCtgAYuU=;
        b=jXw+9wr+xrcZNpinkgflTD4uGHT/gltLtMIbIO6TCh/Erf2lmUNJn0MEXZqehFVwJo
         rC9evVOcrvD+LXriuQXh0OX3apKV2hSVvA4p3f/j2MAFO5LOq05aVGUTQ0yYYORCFftt
         pm2iJkIfWlnHf56Ngu3Std0MCN4MgYVwvYWq2uWsGcmUkvdoeOcCqlR/daPz0CcbbOKH
         muItIMjtO145hEmIw4Gkvm79FaIfBV2xXwA7IZ0i5bdtUA9wqHdoQHpltiHDI2D5S8oy
         3CfaktFki9ywsNgK8KFbozerNNjEnRb3AtqG0akXdDHj5G1pRfCiCeeu+6q6A09CfPSF
         hSYg==
X-Forwarded-Encrypted: i=1; AL+hErEGLIRr/gAzCY/oxr/klbPFiWhB4Z2grRxKobni2XH0OHIBaHo9TDXA5WhpnYwfC2EwIpTshb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+5gVxVUnzmGD4QWoMr0MQ/xzxwGlSnT5cf/UwNrI3iHa9onMh
	DYusnf/cibFqakJ47hNVG9Zo8z0LxHXqmZn1JpDlql5TzXwb5GepsNPLu/G78/ylJaP/k5FCgQg
	Te7fd0w==
X-Received: from pgby2-n2.prod.google.com ([2002:a05:6a02:6502:20b0:ce1:6813:3ae5])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:258e:b0:40a:5b71:5a4c
 with SMTP id adf61e73a8af0-41c5b3e44d1mr3934698637.44.1796829746414; Wed, 09
 Dec 2026 07:22:26 -0800 (PST)
Date: Thu, 10 Dec 2026 00:22:25 +0900
In-Reply-To: <09e854d9-9c20-460f-843b-dfb257a416db@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030745.2198852-1-kuniyu@google.com> <20261209030745.2198852-9-kuniyu@google.com>
 <6745baa2-0d47-4301-8225-b4ea2b22ca46@redhat.com> <axkW3gp9IQBOgd3e@google.com>
 <09e854d9-9c20-460f-843b-dfb257a416db@redhat.com>
Message-ID: <axluRuAACYgUd1Fn@google.com>
Subject: Re: [PATCH v3 net-next 08/10] tcp: Introduce Generic PLB.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, 09 Dec 2026 15:53:03 +0100, Paolo Abeni wrote:
> On 12/9/26 10:32, Kuniyuki Iwashima wrote:
> > On Wed, 09 Dec 2026 09:24:52 +0100, Paolo Abeni wrote:
> > > On 12/9/26 04:07, Kuniyuki Iwashima wrote:
> > > > diff --git a/include/net/netns/ipv4.h b/include/net/netns/ipv4.h
> > > > index 3efbc7f4b4f7..b225f30580f9 100644
> > > > --- a/include/net/netns/ipv4.h
> > > > +++ b/include/net/netns/ipv4.h
> > > > @@ -83,7 +83,8 @@ struct netns_ipv4 {
> > > >    	u8 sysctl_ip_early_demux;
> > > >    	u8 sysctl_tcp_early_demux;
> > > >    	u8 sysctl_tcp_l3mdev_accept;
> > > > -	/* 3 bytes hole, try to pack */
> > > > +	u8 sysctl_tcp_plb_loss_rehash_prob;
> > > > +	/* 1 bytes hole, try to pack */
> > > 
> > > Minor question here: either the old or the new comment are wrong,
> > > which one?
> > 
> > The old one was wrong.
> > 
> > ---8<---
> > $ pahole -C netns_ipv4 vmlinux_after
> > struct netns_ipv4 {
> > ...
> > 	u8                         sysctl_tcp_plb_loss_rehash_prob; /*    38     1 */
> > 
> > 	/* XXX 1 byte hole, try to pack */
> > 
> > 	int                        sysctl_tcp_reordering; /*    40     4 */
> > ---8<---
> > 
> > > Also overall this adds 16 bytes to struct tcp_sock, am
> > > I correct? could you please share pahole delta?
> > 
> > Yes, but the alloc size does not change (2432).
> 
> If a repost is needed for some other reason, it would be good
> to include the above info somewhere.

Sure.


> 
> > 
> > The only field added in the hot cacheline is plb_max_rate
> > (/* End of Hot Path */ after __cacheline_group_end(tcp_sock_write_rx)),
> > and the rest are added at the cold cacheline.
> > 
> > ---8<---
> > $ diff -y --width=200 tcp_sock_before.txt tcp_sock_after.txt
> > ...
> > 	__u8                       __cacheline_group_end__tcp_sock_write_rx[0]; /*  1936     0 *   |		u64                        plb_max_rate;         /*  1936     8 */
> > 	u32                        dsack_dups;           /*  1936     4 */			   |		__u8                       __cacheline_group_end__tcp_sock_write_rx[0]; /*  1944     0 *
> > 	u32                        compressed_ack_rcv_nxt; /*  1940     4 */			   |		u32                        dsack_dups;           /*  1944     4 */
> > 	struct list_head           tsq_node;             /*  1944    16 */			   |		u32                        compressed_ack_rcv_nxt; /*  1948     4 */
> > 	struct tcp_rack            rack;                 /*  1960    24 */			   |		struct list_head           tsq_node;             /*  1952    16 */
> > 												   >		struct tcp_rack            rack;                 /*  1968    24 */
> > 
> > 	/* XXX last struct has 2 bytes of padding, 1 bit of padding */						/* XXX last struct has 2 bytes of padding, 1 bit of padding */
> > 
> > 	/* --- cacheline 31 boundary (1984 bytes) --- */					   |		/* --- cacheline 31 boundary (1984 bytes) was 8 bytes ago --- */
> > 	u8                         compressed_ack;       /*  1984     1 */			   |		u8                         compressed_ack;       /*  1992     1 */
> > ...
> > 
> > 	u8                         bpf_chg_cc_inprogress:1; /*  2337: 0  1 */			   |		u8                         bpf_sock_ops_cb_flags; /*  2344     1 */
> > 												   >		u8                         bpf_chg_cc_inprogress:1; /*  2345: 0  1 */
> > 
> > 	/* XXX 7 bits hole, try to pack */									/* XXX 7 bits hole, try to pack */
> > 
> > 	u16                        timeout_rehash;       /*  2338     2 */			   |		u16                        timeout_rehash;       /*  2346     2 */
> > 	u32                        rcv_ooopack;          /*  2340     4 */			   |		u8                         plb_consec_cong_rounds; /*  2348     1 */
> > 												   >		u8                         plb_loss_recoveries;  /*  2349     1 */
> > 												   >		u8                         plb_stale_hops;       /*  2350     1 */
> > 												   >
> > 												   >		/* XXX 1 byte hole, try to pack */
> > 												   >
> > 												   >		u32                        plb_pause_until;      /*  2352     4 */
> > 												   >		u32                        rcv_ooopack;          /*  2356     4 */
> > ...
> > 	/* size: 2432, cachelines: 38, members: 178 */						   |		/* size: 2432, cachelines: 38, members: 183 */
> > 	/* sum members: 2337, holes: 8, sum holes: 54 */					   |		/* sum members: 2352, holes: 9, sum holes: 55 */
> > 	/* sum bitfield members: 55 bits, bit holes: 5, sum bit holes: 17 bits */				/* sum bitfield members: 55 bits, bit holes: 5, sum bit holes: 17 bits */
> > 	/* padding: 32 */									   |		/* padding: 16 */
> > 	/* member types with holes: 3, total: 3, bit paddings: 1, total: 1 bit */				/* member types with holes: 3, total: 3, bit paddings: 1, total: 1 bit */
> > 	/* paddings: 1, sum paddings: 2 */									/* paddings: 1, sum paddings: 2 */
> > 	/* forced alignments: 2, forced holes: 2, sum forced holes: 36 */					/* forced alignments: 2, forced holes: 2, sum forced holes: 36 */
> > };													};
> > ---8<---
> > 
> > 
> > 
> > > 
> > > > diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> > > > index c1d2acb8b7b4..85abbf6d58b9 100644
> > > > --- a/net/ipv4/tcp_ipv4.c
> > > > +++ b/net/ipv4/tcp_ipv4.c
> > > > @@ -3534,6 +3534,7 @@ static int __net_init tcp_sk_init(struct net *net)
> > > >    	net->ipv4.sysctl_tcp_plb_suspend_rto_sec = 5;
> > > >    	/* Default congestion threshold for PLB to mark a round is 50% */
> > > >    	net->ipv4.sysctl_tcp_plb_cong_thresh = (1 << TCP_PLB_SCALE) / 2;
> > > > +	net->ipv4.sysctl_tcp_plb_loss_rehash_prob = 128;
> > > 
> > > Meaning GPLB is enabled by default, right? could this be source of
> > > regressions? Worth considering opt-in?
> > 
> > I think users who could be affected by rehash should have turned
> > off net.core.txrehash or SO_TXREHASH because that was the motivation
> > of the knob/option.
> > 
> > Initially, net.core.txrehash was only enabled on the server side
> > by default, but since 2023 (c11204c78d69), it has been enabled on
> > both sides by default.
> > 
> > There is no regression report for more than 3 years, so I think
> > it's unlikely that this change causes a new regression.
> 
> Out of sheer ignorance, and just skimming over it, patch 10/10 hints
> at one such possible regression?

Those two subtests in ecmp_rehash.sh verify that dst invalidation
and syncookie socket creation deterministically keep the same local
ECMP path, and fail if even 1 out of 10 rounds changes path.

However, they generate traffic by blasting unpaced
"socat OPEN:/dev/zero" over veth, which causes lots of backlog drops
and >= 5 Fast Recoveries, triggering Generic PLB as intended (and a
flowlabel change on a reordered/duplicate packet can also trigger
tcp_rcv_spurious_retrans() on the server side).

So it's not a regression in real workloads, just a conflict between
the test's lossy traffic generator and its strict path-pinning
assertion.
