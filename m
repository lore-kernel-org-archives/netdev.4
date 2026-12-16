Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425834;
	b=41UxE7O6atnB9Z9ZJjmbKuWKxqCcBuT/0LsnszHsZ5ssIPVlU1ebjrQFn7XtUo+aAG2f
	 9WCoplzS+mAWmzAo5nNCN83kFZ67hm1TJ9KbudAcHfhvEgyCqHEP08h4dWheg5/XsOUTe
	 Xzwq76zUcV3ylSwAJKhO8gV/+w8Mq33oU9rwzYNruhmGSEVvMzdArFzVJ8sdOX25DluYD
	 xvtp5ZPKXMcnqKXZlMP9iz8znoG0k1SSXpICjzIUojDWfF3rV0cfYZH06k50s/aCcH68y
	 ZdqCRLFKFtBYfLytiUTdki8ZkrS/WL4bTBJ2G2camrj1hG0LP9GB5BaLXhPh5chWyJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425834;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CiZz/66DMuv5LHEzG4ntomhS5Uu2FkhLW4Vxt3Iq+Ro=;
	b=dHsTvjgqDtA35oVDgPdktgOJvIEVgqYG/sY9nmaUkgI2k+KCf/Np2pi/HyA7RE1KItIm
	 Xa3oESFWwwY46B0JIeOq+G1rmqcZI+6WvzYLHcXiaqf5vggEEB39y7NsHCQS5Q7NjaMeo
	 teFFSv7FEX2OsK1X5+7Sz2LCmX8H3rOJXormfOt/UZPtbPMXQzbUt2gHcsRRrULY1KHPF
	 lgLvEpfLYModfV6Uvzev2dgNQNGo/vUFT06LkpyMsW4YaFP27NzNR8IoC7jD5uwa1/Grs
	 Vd4ji+iuDnk1z4P5o7aoxmRe7EIHMBwgDVvXfPAZKBJj4T2qnSmlLxyE19pPYAtHWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHF98hQ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D03606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHF98hQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B051F00936;
	Wed, 16 Dec 2026 12:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425834;
	bh=CiZz/66DMuv5LHEzG4ntomhS5Uu2FkhLW4Vxt3Iq+Ro=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bHF98hQ3UWbGtiojZAU5YdIuaIzcP5EINDz4iN/TsTzJS4PMPHH06ohs3r8tIJTkW
	 uWcoEcrMzDaJMLueE4UTUn9hcj4cHjwgnfXN00UH9+WCifHVm1R4/FSsyuGoN/vviM
	 jB1WT65L1fAGlPqYcSqhnfHJjFU3LvRR7HPxS9rhHxezy8pxSQrtDFcvdNZE99bm+9
	 z8Y1Ht4ncOkIJLKnBbMxAeYhlxaqcPpJdVzYoQOxiZGVXrVpNuEPsXVhyr4Tmdk4ut
	 EIThutLCkAyL0rpxfrwdwIrR9cSyw0AceO09hiqvP0JAOx3Gc2+QwU1bdkTJtOtuuj
	 0/j+CFzFvT2CA==
Subject: Re: [PATCH net] tcp: fix IPv4/IPv6 type confusion on receive
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, ncardwell@google.com,
 kuniyu@google.com, dsahern@kernel.org, idosch@nvidia.com,
 martineau@kernel.org, dtatulea@nvidia.com, zhilinz@nebusec.ai,
 alice.kernel@fastmail.im, netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 12:57:12 +0000
Message-ID: <179742583280.3136.8660376677476921165@kernel.org>
In-Reply-To: <20261213065447.56333-1-juanagusnicco@gmail.com>
References: <20261213065447.56333-1-juanagusnicco@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch leaves an IPv6 receive path that can still reach
  v4-mapped TCP sockets: the ICMPv6 error handler.
- [High] The IPv4-to-native-IPv6 direction of the same receive type
  confusion is not closed.

--

tcp: fix IPv4/IPv6 type confusion on receive

The patch changes TCP early demux on both IPv4 and IPv6. A cached
sk_rx_dst is now attached only when its family matches the packet. It
also drops TCP segments with a v4-mapped source address in
tcp_v6_rcv(), so IPv6 packets can no longer reach v4-mapped sockets
through an ehash collision.

> diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
> index c74886b1f4453..ab92dcfe4a301 100644
> --- a/net/ipv4/ip_input.c
> +++ b/net/ipv4/ip_input.c
> @@ -354,8 +354,13 @@ static int tcp_v4_early_demux(struct sk_buff *skb)
>  		if (sk_fullsock(sk)) {
>  			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
>  
> -			if (dst)
> +			/* IPv6 sockets carry LOOPBACK4_IPV6 as their IPv4
> +			 * addresses, so one can be found here with an IPv6 dst.
> +			 */
> +			if (dst && dst->ops->family == AF_INET)
>  				dst = dst_check(dst, 0);
> +			else
> +				dst = NULL;
>  			if (dst &&
>  			    sk->sk_rx_dst_ifindex == skb->skb_iif)
>  				skb_dst_set_noref(skb, dst);

[Severity: High]

The new comment says the IPv4 established lookup can return a native
IPv6 socket. This hunk stops early demux from attaching that socket's
IPv6 dst. Is the IPv4 segment still delivered to the IPv6 socket after
that?

tcp_v6_init_req() gives native IPv6 requests LOOPBACK4_IPV6 as their
IPv4 addresses, and passive children inherit them:

    ireq->ir_rmt_addr = LOOPBACK4_IPV6;
    ireq->ir_loc_addr = LOOPBACK4_IPV6;

inet_match() in include/net/inet_hashtables.h does not check the family:

    if (!net_eq(sock_net(sk), net) ||
        READ_ONCE(sk->sk_portpair) != ports ||
        sk->sk_addrpair != cookie)
            return false;

Take an IPv4 segment 127.0.0.6:X -> 127.0.0.6:Y whose inet_ehashfn()
value equals the IPv6 sk_hash. tcp_v4_rcv()->__inet_lookup_skb() can
match it to the native IPv6 socket or request. The IPv4 side has no
equivalent of the new tcp_v6_rcv() check.

For an established socket:

tcp_v4_rcv()
  tcp_v4_do_rcv()
    tcp_rcv_established()
      inet6_sk_rx_dst_set()
        sk->sk_rx_dst_cookie = rt6_get_cookie(dst_rt6_info(dst));

Here dst is the IPv4 skb's rtable.

For a NEW_SYN_RECV request:

tcp_v4_rcv()
  tcp_check_req()
    tcp_v6_syn_recv_sock()
      if (skb->protocol == htons(ETH_P_IP))
        tcp_v4_syn_recv_sock()
          inet_opt = rcu_dereference(ireq->ireq_opt);

In the inet_request_sock union, ireq_opt aliases the IPv6 request's
ipv6_opt, which is non-NULL with CALIPSO.

The resulting AF_INET6 child has a native sk_v6_daddr but uses the
ipv6_mapped af_ops and sk_backlog_rcv = tcp_v4_do_rcv. Native IPv6
segments to it pass the new tcp_v6_rcv() check. When backlogged, they
are processed by tcp_v4_do_rcv().

That mirrors the v6 direction described in the commit message:

    "a backlogged segment is processed by tcp_v4_do_rcv(), and an ACK
    completing an IPv4 request takes the IPv6 branch of
    tcp_v6_syn_recv_sock()."

127.0.0.0/8 is always local, and loopback_xmit() keeps the output dst.
So a user with CAP_NET_RAW in their own user and network namespace can
inject such segments on lo. Using the key leak the commit message
describes, that user can also compute a colliding tuple offline.

The notes say the tcp_v4_err() ICMPv4 case is handled separately. Is
there anything that stops tcp_v4_rcv() from delivering IPv4 segments to
native IPv6 sockets? Without that, the local user namespace reach looks
open in this direction.

[ ... ]

> diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
> index 4ffb91952f6cd..2f13d4f0f511c 100644
> --- a/net/ipv6/tcp_ipv6.c
> +++ b/net/ipv6/tcp_ipv6.c
> @@ -1777,6 +1777,12 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
>  	th = (const struct tcphdr *)skb->data;
>  	hdr = ipv6_hdr(skb);
>  
> +	if (unlikely(ipv6_addr_v4mapped(&hdr->saddr))) {
> +		__IP6_INC_STATS(net, NULL, IPSTATS_MIB_INHDRERRORS);
> +		drop_reason = SKB_DROP_REASON_IP_INHDR;
> +		goto discard_it;
> +	}
> +

[Severity: High]

This check covers incoming segments. Can ICMPv6 errors still reach
v4-mapped sockets through tcp_v6_err()?

tcp_v6_err() does the same established lookup on the inner header
quoted in the ICMPv6 payload, and it has no v4-mapped check:

    sk = __inet6_lookup_established(net, &hdr->daddr, th->dest,
                                    &hdr->saddr, ntohs(th->source),
                                    inet6_iif(skb), inet6_sdif(skb));

A v4-mapped socket is hashed with inet_ehashfn(). inet6_match() only
checks sk_family == AF_INET6 and compares the ::ffff: addresses. So the
same 32-bit sk_hash collision lets a quoted ::ffff:L -> ::ffff:R tuple
find the socket. icmpv6_notify() and ndisc_redirect_rcv() do not filter
v4-mapped inner addresses either.

Assume an in-window seq. ICMPV6_PKT_TOOBIG with mtu >= IPV6_MIN_MTU, on
a socket not owned by the user, calls tcp_v6_mtu_reduced() directly
rather than through icsk_af_ops. So tcp_v4_mtu_reduced() is skipped:

tcp_v6_err()
  tcp_v6_mtu_reduced()
    inet6_csk_update_pmtu()
      inet6_csk_route_socket()
        memset(fl6, 0, sizeof(*fl6));
        ...
        ip6_dst_store(sk, dst, false, false);

inet6_csk_route_socket() rewrites inet->cork.fl as a flowi6. The flowi4
saddr and daddr share words with flowi6.daddr, so both end up as 0.

If no IPv6 route covers ::ffff:R, the rtable stays in sk_dst_cache.
__ip_queue_xmit() then reuses the clobbered fl4 in ip_copy_addrs(iph,
fl4). Would the mapped connection then send 0.0.0.0 -> 0.0.0.0
segments?

If an IPv6 route covers it (for example ::/0), an rt6_info gets stored
in the mapped socket's sk_dst_cache. ip6_dst_check() ignores the cookie
for nexthop object routes:

    if (rt->sernum)
        return rt6_is_valid(rt) ? dst : NULL;

So __ip_queue_xmit()->__sk_dst_check(sk, 0) keeps the dst, and
dst_rtable() treats the rt6_info as an rtable. Isn't this the same
cross-family confusion the patch fixes in tcp_v4_early_demux()?

The NDISC_REDIRECT case is similar. ipv4_dst_check() ignores the
cookie, so __sk_dst_check(sk, np->dst_cookie) returns the mapped
socket's IPv4 rtable. Then this runs ip_do_redirect() on the IPv6 NDISC
skb:

    dst->ops->redirect(dst, sk, skb);

ip_do_redirect() parses skb->data, which is the quoted IPv6 header, as
an iphdr. It takes old_gw from the outer IPv6 header and the gateway
from the NDISC message, and the sender controls all of these.

PKT_TOOBIG does not need a link-local source, so this path can be
reached from off-link.

The commit message says "no IPv6 connection can have such a peer", but
this patch enforces that only in tcp_v6_rcv(). The notes cover the
ICMPv4 path but not the ICMPv6 one. Should tcp_v6_err(), or the lookup
itself, also reject v4-mapped inner addresses?

>  lookup:
>  	sk = __inet6_lookup_skb(skb, __tcp_hdrlen(th),
>  				th->source, th->dest, inet6_iif(skb), sdif,

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213065447.56333-1-juanagusnicco%40gmail.com
