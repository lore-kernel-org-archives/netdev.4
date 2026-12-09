Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798412;
	b=v3Kvk+2cYhEir3cygTujQM2zbQMPDrDi4irnUvln8C/4+/1b/siDJma1DiWVyALQqaSU
	 CpGHv22yJl/WdMC1VOQ4OS9GQRo1t43V00UU27EtM0+VurWJg6i829K+wCihtWtb/h9tm
	 TKlRyVBjLiXP2YuwHAJerkk6ouOtoNp9vw4VctdYzLJK928uBvgeE0hlAXZE1RA/cAVmP
	 1kKIY2ioCiIXbPZKlmx3HYvlG2UJRkgyZpBc647tmoOvCZNA4YCggZCeW1HX8nRi1/v3m
	 pVHqlFAztpG3NK4lfa/jTCOcg7yKZoqrjsGb0wz3MMCv53LnFePMluU6xkmcI2Str/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798412;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4mRAGliwLNuw+2BFZgL6UUUNFj6mz9nyFNhLC0l8B3k=;
	b=0X5TInL9KBBv+H5UKRFcxDuj2tVaP46XCnx9BhmdUSeU8ghdmNqsgQzCBkYxYvTuKbeW
	 8wDDOnFYz4ozbGy1yjskyprMDI9L43BqVEz6gTw1g45tWZR5/+rJlcNgbnNDA1T1KW6jR
	 sfcKOMhqDINwRjnCAKJPrOZLa64QtH9uRgtIH7cHQNirUbrbxJvO5VDpn6TGsqLlkFF/H
	 ETTpFePUuikFpUdXno2R5xDelGg9w9n3TU+2OsOqEBPQaxHu7TX89YNRmWI8KN61AXKpD
	 Xkl18Z02Nl7wLUo6iWrLkKACjiY1cn4LrmcEHPokXX+27pZvktiIN4CV7+6gn2fOuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYdDHzgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F79606A335
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYdDHzgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416591F0092B;
	Wed,  9 Dec 2026 06:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798412;
	bh=4mRAGliwLNuw+2BFZgL6UUUNFj6mz9nyFNhLC0l8B3k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WYdDHzgffBr+PYB7ivyYxwLe5+RYEldR8bpLJbN4qLja6frPdx+AuXQ8wF6lVtvo+
	 jq0YG0fOeh4ODkLkp+tgDzetq96PBj8jRQvIZgl6Y5oRSXe/jQJV9b7EzfHPCnRbU2
	 7rEfH4WAKU1Lmj7G9VK+sjO9uXADRXuQRFcYmbUK0cyT6MJ3LFwXfMQXmXMRWU+ueQ
	 3egF+EtffdHRx+L9wqqYKd086c1/oJ5XOq8N54OLA8pZr/Z5S5YuNgSfP9Wnmsp4eI
	 XpTXUjqkI05xWukTB99z1wEubN2hsMab/5NiBjt0ZVUJKmbUX/dhdQAj7LNCJ/vEAC
	 jXDBLJ8zCFN/w==
Subject: Re: [PATCH net] ipv6: avoid recursive routing header processing for
 VRF-local routes
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be,
 alex.aring@gmail.com, andrea.mayer@uniroma2.it
Date: Wed, 09 Dec 2026 06:40:10 +0000
Message-ID: <179679841077.3148.5081379800694104657@kernel.org>
In-Reply-To: <20261205-ipv6-srh-vrf2-v1-1-422e7756101c@certik.com>
References: <20261205-ipv6-srh-vrf2-v1-1-422e7756101c@certik.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] VRF-local SRH/RPL segments no longer pass through netfilter
  NF_INET_LOCAL_IN.
- [Low] The commit message states the remote trigger condition
  incorrectly: "An SRv6-enabled VRF slave can receive the packet from a…
- [Low] The new `if (skb->ip_summed == CHECKSUM_COMPLETE) skb->ip_summed
  = CHECKSUM_NONE;` lines in ipv6_srh_rcv() and ipv6_rpl_srh_rcv() sit…
- [Low] The new check `skb_dst(skb)->input == ip6_input` in
  ipv6_srh_rcv() (net/ipv6/exthdrs.c:463) and ipv6_rpl_srh_rcv()…

--

ipv6: avoid recursive routing header processing for VRF-local routes

This patch changes ipv6_srh_rcv() and ipv6_rpl_srh_rcv() so that they
take the iterative looped_back path when the route's input handler is
ip6_input, and not only when the route device is loopback. VRF-local
segments then no longer recurse through dst_input(). It also invalidates
a CHECKSUM_COMPLETE checksum before decrementing hop_limit on that path.

> On systems allowing unprivileged user namespaces, an unprivileged user
> can create this setup and send a 127-segment SRH, overflowing the
> kernel stack and panicking the host. An SRv6-enabled VRF slave can
> receive the packet from a peer as well.

[Severity: Low]

Is the last sentence right about which device's setting matters?

For any non-NDISC packet, vrf_ip6_rcv() replaces skb->dev with the VRF
master before the routing header is processed:

drivers/net/vrf.c:vrf_ip6_rcv() {
    ...
	if (!is_ndisc) {
		struct net_device *orig_dev = skb->dev;

		dev_dstats_rx_add(vrf_dev, skb->len);
		skb->dev = vrf_dev;
    ...
}

ipv6_rthdr_rcv() then takes idev from skb->dev:

	struct inet6_dev *idev = __in6_dev_get(skb->dev);

ipv6_srh_rcv() gates on min(devconf_all->seg6_enabled,
idev->cnf.seg6_enabled). That means the slave's seg6_enabled has no
effect here.

Remote exposure depends on all.seg6_enabled plus the VRF master's
seg6_enabled, or rpl_seg_enabled for RPL.

Should this sentence refer to the VRF master instead of the slave?

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index ccc549de3c8a0..2e0d247366d26 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -459,7 +459,8 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  		return -1;
>  	}
>  
> -	if (skb_dst_dev(skb)->flags & IFF_LOOPBACK) {
> +	if ((skb_dst_dev(skb)->flags & IFF_LOOPBACK) ||
> +	    skb_dst(skb)->input == ip6_input) {

[Severity: Medium]

With this change, do VRF-local SRH and RPL segments stop passing through
the netfilter NF_INET_LOCAL_IN hook?

Before this patch, a VRF-local route used the VRF master as its device
(or the slave, for strict addresses), so the IFF_LOOPBACK test failed.
ip6_rt_init_dst() still gives such a route ip6_input:

net/ipv6/route.c:ip6_rt_init_dst() {
    ...
	if (res->fib6_type == RTN_LOCAL || res->fib6_type == RTN_ANYCAST) {
		rt->dst.input = ip6_input;
    ...
}

So each rewritten destination went through dst_input()->ip6_input(),
which runs:

	res = NF_HOOK(NFPROTO_IPV6, NF_INET_LOCAL_IN,
		      dev_net_rcu(skb->dev), NULL, skb, skb->dev, NULL,
		      ip6_input_finish);

With the new input == ip6_input test, these segments take goto
looped_back instead. LOCAL_IN then runs only once, for the first outer
destination.

The final segment address goes back to ip6_protocol_deliver_rcu() via
return 1. INPUT chain rules never see it.

Here is an example. A host has seg6_enabled set on all and on the VRF
master, and has the INPUT rule "ip6 daddr B drop". A packet is sent to an
allowed local address A, with an SRH listing B in the same VRF.

Before this patch, the packet was dropped when LOCAL_IN ran again with
daddr B. With this patch it would be delivered to sockets bound to B.

Non-VRF local routes on the loopback device already behave this way, so
this brings the VRF case in line with them. The same applies to the
matching change in ipv6_rpl_srh_rcv().

Could the changelog say that VRF-local segments lose per-segment INPUT
filtering? It currently only mentions the hop-limit check being newly
applied.

>  		if (ipv6_hdr(skb)->hop_limit <= 1) {

[ ... ]

> @@ -467,6 +468,8 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  			kfree_skb_reason(skb, SKB_DROP_REASON_IP_TTL_EXCEEDED);
>  			return -1;
>  		}
> +		if (skb->ip_summed == CHECKSUM_COMPLETE)
> +			skb->ip_summed = CHECKSUM_NONE;
>  		ipv6_hdr(skb)->hop_limit--;

[Severity: Low]

These lines are inside the shared IFF_LOOPBACK || input == ip6_input
block. They also change the existing non-VRF loopback path, not only the
new VRF case.

That path already did hop_limit-- without adjusting a CHECKSUM_COMPLETE
skb->csum, which left the csum stale:

  - in ipv6_srh_rcv(), after seg6_update_csum()
  - in ipv6_rpl_srh_rcv(), after skb_postpush_rcsum() over the new IPv6
    header

ip6_protocol_deliver_rcu() then subtracts the modified network header
via skb_postpull_rcsum().

The commit message presents the invalidation as part of newly applying
the hop-limit decrement to VRF-local segments. Could it also say that
this fixes an existing checksum problem on the plain loopback path?

The note below the changelog says net-next 47f89dfc930b ("seg6: update
skb checksum when ipv6_srh_rcv() decrements the Hop Limit") fixes the
SRH side differently, and that the merge drops these lines there.

[ ... ]

> @@ -618,7 +621,8 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  		return -1;
>  	}
>  
> -	if (skb_dst_dev(skb)->flags & IFF_LOOPBACK) {
> +	if ((skb_dst_dev(skb)->flags & IFF_LOOPBACK) ||
> +	    skb_dst(skb)->input == ip6_input) {

[Severity: Low]

This is a plain load of dst->input, both here and in the same check in
ipv6_srh_rcv().

Another CPU can write that field without a lock while the noref dst set
by ip6_route_input() is still in use:

net/core/dst.c:dst_dev_put() {
    ...
	WRITE_ONCE(dst->input, dst_discard);
    ...
}

Other lockless readers use READ_ONCE(), for example dst_input():

	return INDIRECT_CALL_INET(READ_ONCE(skb_dst(skb)->input),
				  ip6_input, ip_local_deliver, skb);

lwtunnel_set_redirect() also uses READ_ONCE(dst->input).

Would KCSAN report a data race against dst_dev_put() here?

Using READ_ONCE(skb_dst(skb)->input) == ip6_input in both receivers
would follow the existing convention. Either value read leads to safe
behavior, so only the annotation is missing.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-ipv6-srh-vrf2-v1-1-422e7756101c%40certik.com
