Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117897;
	b=cisax2Czk1ULhVxpz/Np2mpX/CsxMNf3rBcsnna6O/yPMxTT6rr6UirghOpfWhrxOblv
	 1CJTg+Weo8R5US7K/PZeZflLPAWugGRCdkScI2LJ3nXLjRL7SG12HBTVJhRpsMpWYOoFq
	 l9wiXTJXbOxSrXaUga21/TrQ7Ih/miDKTp6zdeRAOsqxsIytdAawDpwZHlihrfg9PY6Up
	 Yc2P5sa1GVyN5pYzgmBYZFr6QMiFGGJ5Ke6PF8OvNdOirdd0ispz6pNEFojkE+My3d3v7
	 ZpWGBfV42dDXPlsQIczVajz6YIZ83VUSBXbIHNHZVn8jXShQg5TT5O5Vd77ub6hWjEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117897;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1voGrujb0rpjKN+PChvOR5+Tro7r4P8vF+2/FJ++rKg=;
	b=xc5oRsKP6XASHw/01U32B4ASSZvMwzuQDfIfK8+4QbYMJzyyv/g25Sy87XwvavzB8SxJ
	 gjd3phTid9Z39sy0/J1Yanw9irZIrSkNTCSe8gBjh8R+S9cfqrJSmE70rNFg/kdUgh+Kf
	 5NlGpCfff2ulCwWCiFkLuAx9we4nD/UY5Ox/K/mEWJ4H7F57zzp3bTFb/H4Wp8wpUTL6p
	 sJrgIBnfuYHC4EiKM56dqFt2LK17/n20PAVm5T2ZNgGXRtj+hZRMpG52Q4kPFGrTxjoGX
	 z34N4W6f5Zc8EbhLa+SMqiTd1it0sUwAS4hykxgHzMTdyBFuZuju0uA61vA4MBRBTiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf30oXDq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9627F606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf30oXDq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94ACD1F000DA;
	Thu, 24 Dec 2026 13:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117897;
	bh=1voGrujb0rpjKN+PChvOR5+Tro7r4P8vF+2/FJ++rKg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Nf30oXDqu9xA64V0YL22HAfsSpBrQVrwBRO8EPJPfiOZ48x1Iq2T+cvdJdDxEkAXF
	 1Ue7p/Q/hJorLYxmBWunMkh/Pb8k1Z15yYCtr3+ibH9H2OVm7HugR1XvdjHcdn6c0A
	 x6G6VuAXIl7BJrLPCcuq2iTAc7ifCMCeNkkAnmO5/3kSiXtqqGgER2Rb3LBdI6nujI
	 c6sq/afW27m5GY8D2sN6W9URu7MYMBUvSVB9TrG9Ai2ZA9UgUJpnYxqSx5tw13gQ6k
	 3Xpgc6NzqVovJFE0W+VLWh5bYyHSnWuOVLgbCno5K0i4kbcmSbQxw1NYg1A21nSaUq
	 nGigbJqMvbqdg==
Subject: Re: [PATCH net v2] l2tp: fix UAF of the tunnel socket's cached route
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 gnault@redhat.com, nicoyip.dev@gmail.com, bcrl@kvack.org,
 jchapman@katalix.com, lucien.xin@gmail.com
Date: Thu, 24 Dec 2026 13:11:36 +0000
Message-ID: <179811789614.179043.14579059464262118124@kernel.org>
In-Reply-To: <20261222010842.74289-1-juanagusnicco@gmail.com>
References: <20261222010842.74289-1-juanagusnicco@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] l2tp: per-packet atomic dst refcounting in
  l2tp_xmit_ipv4/ipv6()
- [Low] l2tp: unconditional security_sk_classify_flow() in
  l2tp_xmit_ipv6()

Pre-existing issues:
- [Medium] The IPv4 transmit path in l2tp_xmit_ipv4() still uses the UDP
  socket's shared inet->cork.fl as its flow, and it holds only…
- [Low] l2tp_xmit_ipv6() caches a freshly looked-up route with
  ip6_dst_store(sk, dst_clone(dst), false, false), so np->daddr_cache is…

--

l2tp: fix UAF of the tunnel socket's cached route

This patch replaces the ip_queue_xmit() and inet6_csk_xmit() calls in
l2tp_xmit_queue() with new helpers l2tp_xmit_ipv4() and l2tp_xmit_ipv6().
They check the tunnel socket's cached route with sk_dst_check() and cache
new routes with sk_dst_set() or ip6_dst_store(), matching the lockless UDP
send paths. This avoids the double release of a stale sk_dst_cache entry
that led to a use-after-free.

> diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
> index 0cd3e38bf662f..508cda3593a9b 100644
> --- a/net/l2tp/l2tp_core.c
> +++ b/net/l2tp/l2tp_core.c
> @@ -1212,6 +1212,78 @@ static int l2tp_build_l2tpv3_header(struct l2tp_session *session, void *buf,
>  	return bufp - optr;
>  }
>  
> +static int l2tp_xmit_ipv4(struct sock *sk, struct sk_buff *skb,
> +			  struct flowi *fl)
> +{
> +	struct flowi4 *fl4 = &fl->u.ip4;
> +	struct net *net = sock_net(sk);
> +	struct rtable *rt;
> +
> +	/* UDP sends update sk_dst_cache without the socket lock */
> +	rt = dst_rtable(sk_dst_check(sk, 0));
> +	if (!rt) {
> +		inet_sk_init_flowi4(inet_sk(sk), fl4);
> +		rt = ip_route_output_flow(net, fl4, sk);
> +		if (IS_ERR(rt)) {
> +			IP_INC_STATS(net, IPSTATS_MIB_OUTNOROUTES);
> +			kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
> +			return PTR_ERR(rt);
> +		}
> +		sk_dst_set(sk, dst_clone(&rt->dst));
> +	}
> +	skb_dst_set(skb, &rt->dst);
> +
> +	return ip_queue_xmit(sk, skb, fl);
> +}

[Severity: Medium]
Does this add two atomic operations on the dst refcount for every
transmitted packet, in both l2tp_xmit_ipv4() and l2tp_xmit_ipv6()?

sk_dst_check() takes a reference through sk_dst_get(), which does
rcuref_get(&dst->__rcuref), and skb_dst_set() then attaches a refcounted
dst to the skb. On devices with IFF_XMIT_DST_RELEASE, which is the
default, __dev_queue_xmit() drops it again:

net/core/dev.c:__dev_queue_xmit() {
    ...
    if (dev->priv_flags & IFF_XMIT_DST_RELEASE)
        skb_dst_drop(skb);
    else
        skb_dst_force(skb);
    ...
}

That now ends in dst_release() and rcuref_put() for each packet.

The old code avoided both. __ip_queue_xmit() and inet6_csk_xmit() read
the cached route without taking a reference and attached it with
skb_dst_set_noref() under rcu_read_lock(), so skb_dst_drop() had nothing
to release.

The cached route can be shared with other sockets and tunnels using the
same uplink, since output routes come from the per-CPU nexthop caches
(nhc_pcpu_rth_output, rt6i_pcpu). When those senders run on different
CPUs, won't the dst->__rcuref cacheline bounce between them for every
packet, with sk_lock.slock held?

The use-after-free comes from the non-atomic clear and release in
__sk_dst_check(), not from the noref attach. Would it work to keep the
noref scheme and change only how a stale route is dropped? For example,
under rcu_read_lock() held across the transmit:

- read sk->sk_dst_cache with rcu_dereference() and validate it with
  dst->ops->check() when dst->obsolete is set
- on a stale route, call sk_dst_reset(), which uses xchg(), then look up
  and store a new route
- attach the route with skb_dst_set_noref()

Or is the extra refcounting a deliberate choice to keep the fix simple
for stable? If so, could the changelog mention the per-packet cost?

[Severity: Medium]
This is a pre-existing issue, but since the commit message says L2TP now
routes "the way udp_sendmsg() and udpv6_sendmsg() do", is fl here still
the UDP socket's shared inet->cork.fl?

l2tp_xmit_core() passes it down:

    ret = l2tp_xmit_queue(tunnel, skb, &inet->cork.fl);

Only sk_lock.slock is held at this point.

On a route miss, inet_sk_init_flowi4() and ip_route_output_flow() rewrite
daddr, saddr, ports and oif in inet->cork.fl.u.ip4.

On a cache hit, the skb already has a dst, so __ip_queue_xmit() takes the
packet_routed path. ip_copy_addrs(iph, fl4) then builds the outer IP
header from whatever cork.fl holds at that moment.

On the same socket, a corked udp_sendmsg() (MSG_MORE or UDP_CORK, possibly
a sendto() to a different peer) writes the same flow under lock_sock():

net/ipv4/udp.c:udp_sendmsg() {
    ...
	fl4 = &inet->cork.fl.u.ip4;
	fl4->daddr = daddr;
	fl4->saddr = saddr;
	fl4->fl4_dport = dport;
	fl4->fl4_sport = inet->inet_sport;
	WRITE_ONCE(up->pending, AF_INET);
    ...
}

It leaves up->pending set after release_sock(), so the
sock_owned_by_user() check in l2tp_xmit_core() no longer keeps L2TP out.
The connected cache-hit path in udp_sendmsg() also reads fl4->saddr from
cork.fl without a lock.

Could this lead to either of these outcomes?

- L2TP misses the cache and overwrites the pending corked flow. Then
  udp_push_pending_frames() later sends the corked datagram to the tunnel
  peer's address and ports.

- L2TP hits the cache and its packet goes out with the corked destination
  as the IP daddr. The packet uses the tunnel peer's cached route and
  carries a UDP checksum computed over inet_daddr.

The old __ip_queue_xmit() path did the same reads and writes of cork.fl, so
this patch did not introduce the problem. The IPv6 side now builds fl6 on
the stack (the old inet6_csk_xmit() also used cork.fl.u.ip6).

Would an on-stack flowi4 in l2tp_xmit_ipv4(), like fl4_stack in
udp_sendmsg(), make the IPv4 side consistent with that?

> +
> +#if IS_ENABLED(CONFIG_IPV6)
> +static int l2tp_xmit_ipv6(struct sock *sk, struct sk_buff *skb)
> +{

[ ... ]

> +	rcu_read_lock();
> +	opt = rcu_dereference(np->opt);
> +	/* UDP sends update sk_dst_cache without the socket lock */
> +	dst = sk_dst_check(sk, READ_ONCE(np->dst_cookie));
> +	if (!dst) {
> +		final_p = fl6_update_dst(&fl6, opt, &final);
> +		dst = ip6_dst_lookup_flow(sock_net(sk), sk, &fl6, final_p);
> +		if (IS_ERR(dst)) {
> +			WRITE_ONCE(sk->sk_err_soft, -PTR_ERR(dst));
> +			rcu_read_unlock();
> +			kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
> +			return PTR_ERR(dst);
> +		}
> +		ip6_dst_store(sk, dst_clone(dst), false, false);

[Severity: Low]
This isn't a functional bug, but does this part of the flow setup need
to run for every packet?

l2tp_xmit_ipv6() fills in fl6.flowi6_oif and fl6.flowi6_uid and calls
security_sk_classify_flow() before it checks the cached route. On a
cache hit, nothing reads the results: ip6_xmit() and its callees don't
look at flowi6_oif, flowi6_uid or flowi6_secid. Only the route lookup
through ip6_dst_lookup_flow() in the if (!dst) branch needs them.

The old path did this work only on a miss. inet6_csk_xmit() called
__sk_dst_check() first and reached security_sk_classify_flow() through
inet6_csk_route_socket() only when there was no valid cached route:

net/ipv6/inet6_connection_sock.c:inet6_csk_xmit() {
    ...
    dst = __sk_dst_check(sk, np->dst_cookie);
    if (unlikely(!dst)) {
        dst = inet6_csk_route_socket(sk, fl6);
    ...
}

With an LSM such as SELinux enabled, each IPv6 L2TP packet now also pays
for the sk_getsecid hook call while sk_lock.slock is held, and the
result is thrown away. The overhead is small, but it is on the transmit
fast path.

Could the flowi6_oif and flowi6_uid assignments and the
security_sk_classify_flow() call move into the if (!dst) branch, ahead
of ip6_dst_lookup_flow()? The addresses, ports, flowlabel, flowi6_proto
and flowi6_mark would have to stay where they are, since they are still
used on the ip6_xmit() path.

[Severity: Low]
This isn't a bug introduced by this patch, but should this store use
ip6_sk_dst_store_flow() the way udpv6_sendmsg() does?

The route was looked up for sk->sk_v6_daddr, but daddr_cache is set to
false. udpv6_sendmsg() shares the same sk_dst_cache and stores with:

net/ipv6/route.c:ip6_sk_dst_store_flow() {
    ...
	ip6_dst_store(sk, dst,
		      ipv6_addr_equal(&fl6->daddr, &sk->sk_v6_daddr),
    ...
}

For connected sends that comparison is true. On the UDP side,
ip6_sk_dst_check() does:

	if (ip6_rt_check(&rt->rt6i_dst, &fl6->daddr,
			 np->daddr_cache ? &sk->sk_v6_daddr : NULL) ||

With daddr_cache false and a non-/128 route, this rejects the cached dst.

After each L2TP-side cache miss, does the next connected sendmsg() on the
tunnel's UDPv6 socket then drop the route L2TP stored and look it up
again?

The cost is only an extra lookup, because the check becomes stricter, not
looser. The old inet6_csk_route_socket() path also called
ip6_dst_store(sk, dst, false, false), so this behavior predates the patch.

Would ip6_sk_dst_store_flow(sk, dst_clone(dst), &fl6) keep the two writers
consistent?

> +	}
> +	skb_dst_set(skb, dst);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222010842.74289-1-juanagusnicco%40gmail.com
