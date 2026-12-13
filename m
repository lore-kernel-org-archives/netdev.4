Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177716;
	b=SfbcfcKVEYzweQtzy/m7n5mnK/twYCpQX0nCxPZZX1fAxbO2PiOLOEHWM7uRPY7ZUEt3
	 YoVyq4KKgQ0BZuMnUWkO1bl+VqYy+YO5Qe8euaeRqjrVDFBfVaJv1DMO8I+S+DfW4TmQZ
	 MgjqXplkgN7NurPDHn6y1Yit+M4a1X8nU9ShGagbgnG58048RXEqvHx4jDOUzd00M+nOa
	 /shznvH0Swhbyztftbo+54wPRszuVinoHjmSeNKhXPZG2MOtCGC6mFzCr8C73vObpo0uH
	 MMjt2Zdf75WwF980oWrHRrySPKV0jP3MwWyf8Ycy7zW6alhAqHFVB3DmW2+/wmY4w0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177716;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iarXN3sHWqNI2TTsPKpARn9QIVrjgymPcOjfF3dbEjo=;
	b=CQcYe+oJn/DsqETUKCt9rub2ReOCCoP8ZPhR5donqpLea+C7ps3630QXU+tDMSsvcUP9
	 RukRpUbdGpt3GHmgcQ9+vkXyBI79ZQZvDPEFwEMa+to59FS8WMgJgSgfFCbv7ytkdW623
	 0KnnQHU2yiaZQQw5Eqi5dGoabZAT0CQEDrCXYmmNjAePn4eB07F+nLAT2axWb8kyYx5MK
	 x2dKWVpn4dzw04BtOvm5n6FMssfxbUvS/yiJYdDdbhn4wP/3A7D4VV8O7s5jM3j3MU5y2
	 nSZ6yQ7HFC8AAqJTVb8rCyO985UmuhKm0zrRcqXde+xeyVw9wVfVtQdC5YZm78oxj0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UQ7PmDU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81470606A33E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 16:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ7PmDU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3CF41F01562;
	Sun, 13 Dec 2026 16:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177716;
	bh=iarXN3sHWqNI2TTsPKpARn9QIVrjgymPcOjfF3dbEjo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UQ7PmDU/WQm0vMtsriScNRYPGax+B62r8G6afraQ8zy2whYMNM2A5AGN2wBByLQLa
	 SSE9LvkiBYPqNefs63MzmSUFzK/Rhj8Ge4ylse5sylvL3SaSO62adZAedU+koKIh9x
	 xzf/XErwoCrP+JHdZ8FXKBF0JpvR2R5hTLawqwmoCphR4M6KEqJkh105BuOrDUI1UJ
	 VL17w6ANXjtZo7V5WtNxEsfjvXXCxxnJtcfqxW8FYzM9+jd+RumtZzUHaxUZXl6STB
	 KxdNZV/1riOcxpPOqzb0jME6CcU+WsOXjBH4rtt5H/N6W1cHvqWpqHuVXZhP4RpEjs
	 LhRQKiyyFkZfg==
Subject: Re: [PATCH net-next] ipv6: do not confirm the neighbour on ICMPv6
 PMTU updates
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 16:01:55 +0000
Message-ID: <179717771535.3136.17799827506059899204@kernel.org>
In-Reply-To: <20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79@jamessawyer.co.uk>
References: <20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79@jamessawyer.co.uk>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The commit fixes a remotely triggerable, user-visible problem:
  forged ICMPv6 PTBs from any host defeat NUD and delay default-router…

--

ipv6: do not confirm the neighbour on ICMPv6 PMTU updates

This patch makes ip6_update_pmtu() pass confirm_neigh = false to
__ip6_rt_update_pmtu(). Without it, a forged ICMPv6 Packet Too Big
refreshes the next-hop neighbour entry, which defeats NUD and default
router failover. The commit message argues that a PTB anyone can forge
is no evidence of two-way communication, and that TCP still confirms
only after its sequence number check.

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 7abf78b623384..cbfa3dbe3d8e4 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -3021,8 +3021,12 @@ void ip6_update_pmtu(struct sk_buff *skb, struct net *net, __be32 mtu,
>  	};
>  
>  	dst = ip6_route_output(net, NULL, &fl6);
> +	/* The ICMPv6 error that got us here is not proof that the next hop
> +	 * received anything: its source is not verified, so do not confirm
> +	 * the neighbour.
> +	 */
>  	if (!dst->error)
> -		__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), true);
> +		__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), false);

[Severity: High]
Does a forged PTB still confirm the neighbour through the in-tree QUIC
stack? quic_packet_rcv_err_pmtu() in net/quic/packet.c still passes
true:

net/quic/packet.c:quic_packet_rcv_err_pmtu() {
    ...
		dst = __sk_dst_get(sk);
		if (dst) {
			dst->ops->update_pmtu(dst, sk, NULL, info, true);
    ...
}

The only thing that ties the PTB to a connection is an address-based
lookup on the quoted 4-tuple, with no connection ID, packet number or
crypto check:

net/quic/packet.c:quic_packet_rcv_err() {
    ...
	 * reversed compared to incoming packets. Only address-based socket
	 * lookup is possible in this case.
	 */
	quic_get_msg_addrs(skb, &daddr, &saddr);
	sk = quic_sock_lookup(skb, &saddr, &daddr, sk, NULL);
	if (!sk)
		return -ENOENT;

	if (quic_get_mtu_info(skb, &info) || !quic_sk_accept_pmtu(sk, skb)) {
    ...
}

As far as I can tell, paths->plpmtud_interval is never set anywhere in
net/quic. That means this confirming branch is the one that always runs.

The same PTB first goes through udpv6_err_update_exception() ->
ip6_update_pmtu(), which this patch fixes. It then continues along:

icmpv6_rcv()
  udpv6_err()
    __udp6_lib_err()
      __udp6_lib_err_encap()
        quic_udp_err()
          quic_packet_rcv(sk, skb, true)
            quic_packet_rcv_err()
              quic_packet_rcv_err_pmtu()
                ip6_rt_update_pmtu(..., true)
                  __ip6_rt_update_pmtu()
                    dst_confirm_neigh()

__ip6_rt_update_pmtu() calls dst_confirm_neigh() before the
IPV6_MIN_MTU and dst6_mtu() early returns, so the MTU value does not
matter here either.

A QUIC peer, or anyone who knows or guesses the 4-tuple, could send one
PTB per second through the working router, quoting victim:port ->
attacker:port. Wouldn't that keep the dead preferred router REACHABLE,
just as the commit message describes?

Should quic_packet_rcv_err_pmtu() also pass false, either in this patch
or in a follow-up?

>  	dst_release(dst);
>  }
>  EXPORT_SYMBOL_GPL(ip6_update_pmtu);

[Severity: Low]
This isn't a bug, but the commit has no Fixes: tag and doesn't say
whether it is meant for net or net-next. The behaviour is remotely
triggerable and user-visible.

Commit bd085ef678b2 only kept the existing confirm by passing true from
ip6_update_pmtu(). The unconditional confirm in the IPv6 PMTU path is
older than that.

Could a Fixes: tag be added that points at the commit which first added
the neighbour confirm to the IPv6 PMTU update path?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79%40jamessawyer.co.uk
