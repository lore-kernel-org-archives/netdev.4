Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808758;
	b=K8M6LYpnl4TGhmT9jYB+Gch6+vyigXmHQT0QZ9K7DkxwO3SyNqy5xfyhSolWTANK4gY3
	 nQAL0VK1jC9O9T/GI3FAZdxxPnlJ96a9Cz6a5ZRXYR8ehxSqk5lwbq4u+pgmtwIebSQQt
	 VMlzWV8luoWDRipLkWaFBdp1OrowBoKhxgnxlHuxlefTiAuyZ0fYU7mPPTNASKq0BkxIw
	 ct9Twp1/s1cYs78PDBWxka5bvLIAG/WWBRbQJIEiCi8XNhNHBVtax28A635IY0KGp+seF
	 Lk7mwaLE/ySHcAyKuqvmdZRxbNO26Tg7iNEzYbhKBhRf/A83OyNHLMiD2k6V4Y8n4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hFJZmqo35KIpihe/laEd1lJgK2b408PJfn6ZaU5PXRE=;
	b=fiS/VAReAAL0WiUGG4VCNgIa425zA+ewBWtYGspuk1tI3hqiMZjD1pzR6NHuhFsk7Rkn
	 2zPYO0E8S37WIB0wXWzT6R2AltfB8OhtOI8zJiN8vyIA1U663J4PJ/4trA5H/sPa/Eq9g
	 SqZ36LAGIoXet1gF5fudImbQ1mHbVcIm/mqhJUfRvawB3au1pSZF1w9gTD6az7cGTdGVT
	 DrSRKa4BgznaQhcA6tTdz/JItzPl4QdSTwliEjpgacUESGtYcipoipPTAbyANIryL+7Fs
	 Sd2zbAyew7qEOPmC5RAacCf1Vm1hCldwXJuw7uRpW556Cwyq8n5bqAYxhpyZSYRP/SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PVvFILTo;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7545606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7545606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PVvFILTo
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso786037a91.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796808757; x=1797413557; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFJZmqo35KIpihe/laEd1lJgK2b408PJfn6ZaU5PXRE=;
        b=PVvFILToaiODkHONE+V8UNddAFhnuzheKClkPC9SPDET1+XqbFLd86cPdVdLEn0/td
         M0ZlSk42jss0EVoE7YJ1oeSy15uVIi1Xk4lNpQlIh8JH8JqUJVOlWSqT1iqV3C3v+KDo
         Bt09P5E2d4ELBWr+RKJJ2weoBB7SvUST4palw4BSs9kYp1S/RyYLwl+n8mj2J1N8Qhpz
         ymMTDHkZyMrKTlh84ZV2sbbxEx8+oEljg1N6iFCZNJfD6grm+Osn/VExk4dF5RTwrRe2
         vq6Ei5oLGjwZyuXbnpVrrA6gj2btpebvZfOwg4a9sMtm6qWoKgRfa/FP7PmJVGws5+hg
         kzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808757; x=1797413557;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFJZmqo35KIpihe/laEd1lJgK2b408PJfn6ZaU5PXRE=;
        b=zoI76VdOxZtMNkrDsSc8Vv350NTNS5tzHeo/EHxo6oFI8iN41wFnmfii31KaJWv1aF
         oUH5/Uy78B+JW61yvVKZHDiFsyX69zTn7dpa2eqHyvdm4Y1NUCknmK8BNCHVmD0kepdE
         fpvjqSzG4Qa3jyM3rr5GRYz7Y6yKIbpYHl07KC14L/JYybOk1iVj+a1ltbHLbm+iO9cS
         C7LTUnAVyHy5U7jSCoTJnO6jn/iuxzatxwo5TsN3cVBhY791KSS/7w/yZ2Uq0mEiR6fG
         VvdZeVt65GSte14qiQn/FjwYDnELy0x0qmD4GNV87OQSZ6ojpbejR6nY/ubpQi/JLxjs
         yKLA==
X-Forwarded-Encrypted: i=1; AL+hErHyWBPMnHm5vpDBzZX3uLIYLSAeEZ7pEq1Vr3ZQY+Jxayf+4hut7Y9WUT1D4L11mWxGLPUaV18=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpI72hWlgay0FmP8F8wqYuAk9ITdLXaWGpPyY0an8t7YzKcPcf
	Zup9J3mZrQx9m/3czNdviGLa/Q9wMtRwODltJ2cb6C7+liVmaxw7Vji2Up59afMNc7J00k03UMG
	SneNM0w==
X-Received: from pjbdb14.prod.google.com ([2002:a17:90a:d64e:b0:3b0:9fec:fbb4])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4ac9:b0:3b5:dd3e:9299
 with SMTP id 98e67ed59e1d1-3b86f319cf4mr1799332a91.10.1796808756998; Wed, 09
 Dec 2026 01:32:36 -0800 (PST)
Date: Wed, 9 Dec 2026 18:32:36 +0900
In-Reply-To: <6745baa2-0d47-4301-8225-b4ea2b22ca46@redhat.com>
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
 <6745baa2-0d47-4301-8225-b4ea2b22ca46@redhat.com>
Message-ID: <axkW3gp9IQBOgd3e@google.com>
Subject: Re: [PATCH v3 net-next 08/10] tcp: Introduce Generic PLB.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, 09 Dec 2026 09:24:52 +0100, Paolo Abeni wrote:
> On 12/9/26 04:07, Kuniyuki Iwashima wrote:
> > diff --git a/include/net/netns/ipv4.h b/include/net/netns/ipv4.h
> > index 3efbc7f4b4f7..b225f30580f9 100644
> > --- a/include/net/netns/ipv4.h
> > +++ b/include/net/netns/ipv4.h
> > @@ -83,7 +83,8 @@ struct netns_ipv4 {
> >   	u8 sysctl_ip_early_demux;
> >   	u8 sysctl_tcp_early_demux;
> >   	u8 sysctl_tcp_l3mdev_accept;
> > -	/* 3 bytes hole, try to pack */
> > +	u8 sysctl_tcp_plb_loss_rehash_prob;
> > +	/* 1 bytes hole, try to pack */
> 
> Minor question here: either the old or the new comment are wrong,
> which one?

The old one was wrong.

---8<---
$ pahole -C netns_ipv4 vmlinux_after
struct netns_ipv4 {
...
	u8                         sysctl_tcp_plb_loss_rehash_prob; /*    38     1 */

	/* XXX 1 byte hole, try to pack */

	int                        sysctl_tcp_reordering; /*    40     4 */
---8<---

> Also overall this adds 16 bytes to struct tcp_sock, am
> I correct? could you please share pahole delta?

Yes, but the alloc size does not change (2432).

The only field added in the hot cacheline is plb_max_rate
(/* End of Hot Path */ after __cacheline_group_end(tcp_sock_write_rx)),
and the rest are added at the cold cacheline.

---8<---
$ diff -y --width=200 tcp_sock_before.txt tcp_sock_after.txt
...
	__u8                       __cacheline_group_end__tcp_sock_write_rx[0]; /*  1936     0 *   |		u64                        plb_max_rate;         /*  1936     8 */
	u32                        dsack_dups;           /*  1936     4 */			   |		__u8                       __cacheline_group_end__tcp_sock_write_rx[0]; /*  1944     0 *
	u32                        compressed_ack_rcv_nxt; /*  1940     4 */			   |		u32                        dsack_dups;           /*  1944     4 */
	struct list_head           tsq_node;             /*  1944    16 */			   |		u32                        compressed_ack_rcv_nxt; /*  1948     4 */
	struct tcp_rack            rack;                 /*  1960    24 */			   |		struct list_head           tsq_node;             /*  1952    16 */
												   >		struct tcp_rack            rack;                 /*  1968    24 */

	/* XXX last struct has 2 bytes of padding, 1 bit of padding */						/* XXX last struct has 2 bytes of padding, 1 bit of padding */

	/* --- cacheline 31 boundary (1984 bytes) --- */					   |		/* --- cacheline 31 boundary (1984 bytes) was 8 bytes ago --- */
	u8                         compressed_ack;       /*  1984     1 */			   |		u8                         compressed_ack;       /*  1992     1 */
...

	u8                         bpf_chg_cc_inprogress:1; /*  2337: 0  1 */			   |		u8                         bpf_sock_ops_cb_flags; /*  2344     1 */
												   >		u8                         bpf_chg_cc_inprogress:1; /*  2345: 0  1 */

	/* XXX 7 bits hole, try to pack */									/* XXX 7 bits hole, try to pack */

	u16                        timeout_rehash;       /*  2338     2 */			   |		u16                        timeout_rehash;       /*  2346     2 */
	u32                        rcv_ooopack;          /*  2340     4 */			   |		u8                         plb_consec_cong_rounds; /*  2348     1 */
												   >		u8                         plb_loss_recoveries;  /*  2349     1 */
												   >		u8                         plb_stale_hops;       /*  2350     1 */
												   >
												   >		/* XXX 1 byte hole, try to pack */
												   >
												   >		u32                        plb_pause_until;      /*  2352     4 */
												   >		u32                        rcv_ooopack;          /*  2356     4 */
...
	/* size: 2432, cachelines: 38, members: 178 */						   |		/* size: 2432, cachelines: 38, members: 183 */
	/* sum members: 2337, holes: 8, sum holes: 54 */					   |		/* sum members: 2352, holes: 9, sum holes: 55 */
	/* sum bitfield members: 55 bits, bit holes: 5, sum bit holes: 17 bits */				/* sum bitfield members: 55 bits, bit holes: 5, sum bit holes: 17 bits */
	/* padding: 32 */									   |		/* padding: 16 */
	/* member types with holes: 3, total: 3, bit paddings: 1, total: 1 bit */				/* member types with holes: 3, total: 3, bit paddings: 1, total: 1 bit */
	/* paddings: 1, sum paddings: 2 */									/* paddings: 1, sum paddings: 2 */
	/* forced alignments: 2, forced holes: 2, sum forced holes: 36 */					/* forced alignments: 2, forced holes: 2, sum forced holes: 36 */
};													};
---8<---



> 
> > diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> > index c1d2acb8b7b4..85abbf6d58b9 100644
> > --- a/net/ipv4/tcp_ipv4.c
> > +++ b/net/ipv4/tcp_ipv4.c
> > @@ -3534,6 +3534,7 @@ static int __net_init tcp_sk_init(struct net *net)
> >   	net->ipv4.sysctl_tcp_plb_suspend_rto_sec = 5;
> >   	/* Default congestion threshold for PLB to mark a round is 50% */
> >   	net->ipv4.sysctl_tcp_plb_cong_thresh = (1 << TCP_PLB_SCALE) / 2;
> > +	net->ipv4.sysctl_tcp_plb_loss_rehash_prob = 128;
> 
> Meaning GPLB is enabled by default, right? could this be source of
> regressions? Worth considering opt-in?

I think users who could be affected by rehash should have turned
off net.core.txrehash or SO_TXREHASH because that was the motivation
of the knob/option.

Initially, net.core.txrehash was only enabled on the server side
by default, but since 2023 (c11204c78d69), it has been enabled on
both sides by default.

There is no regression report for more than 3 years, so I think
it's unlikely that this change causes a new regression.

Also, the heuristic is chosen to keep rehash churn to a minimum
(evaluating every 5th loss recovery with quadratic deficit scaling,
a low 1/8 floor after two rehashes, and stale-hop decay when all
paths are equally congested) with no throughput or fairness
regression even under uniformly saturated or healthy random-loss
paths.

Unlike ECN-based PLB, Generic PLB requires no network-side ECN
deployment or specific CC, so enabling it by default lets general
workloads (such as cloud VMs running CUBIC/BBR without manual
sysctl tuning) benefit out of the box.  And that was actually
the original motivation, cloud customers faced poor performance
during data center link failures.
