Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430152;
	b=z4ETlHwCbjJ/Y5bUFFmyxhTLBLPpnv2x+L63VCKLS0mXsmrVP4RYnJigdl6SDseYKGFq
	 /JHbnvs8bDmPbfB6ihlxRwnERcRqB+E5T6eAep/DIwUeF17C1i+sfCEc234I5n7W9inYh
	 UOphR6/enhRUD++uqSQxP6Msu1zTaPPsmfbuAtw25uNAt5o90eRQZ7v9vmwFbyccZDnxv
	 e+O8WP+Jj2vRoVlUnT32jq4TBhcJ0DE8twWDAbSso24ydfvn1z2/7FzMJNtBGeKr+Onpc
	 cVvq3friMSXVx2iQAVnS0TcorJM7vPNypun50r/v898JT3WSHLYMhzlEaBF63AyIBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430152;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=47lxZQSvuoLHnFRh7uk4w0A8FWkoH67QwJbcuNjW0Do=;
	b=Mirg3DDtt6A5+TmucE1I0BmXyht2pIzUl0oc2mHo9m0PckJlBDN45IPa6+RlZahi5bc6
	 8RnsIjnWyMZqQuhV5TnRZwA3pahY+3LWD66nGPd0/XJZUXg4Lj/Xp4ff/S8y6Vgiy3e3p
	 aw7qtYsvMSbrzkVOtCezysyalvoVoXzhAygYSwRBFR7l54vXOS4TwN4VQAI2E0girTnQc
	 PCXmp8Nff0litgsbSWMLtYEgHkA47wGETilaMXuBPzJUeSxJvUyTpQAb15zn6qQyFyK4a
	 siVuMtropeRpEdrdShynvjO7Psp0Lx02M8qXDsxr0dplei2i1LYWpYYFLiOBWRRvqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtaUmhNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B28606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtaUmhNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44AC41F00936;
	Wed, 16 Dec 2026 14:09:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430151;
	bh=47lxZQSvuoLHnFRh7uk4w0A8FWkoH67QwJbcuNjW0Do=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AtaUmhNiMC1L5wYir9jaJDv4Fx8w1ZDttGkfOCZXf0HiizKqbiQd1aEdx/PnDixwr
	 MJERznwUHFR08NzyBjh3JlotQ4CufKuqM0WtvqFoY9IToiD8nci91B5VovoONf902E
	 yyltyFMVtzcUHoq7kHwdO+x96jDV9HQ5mp9SypWM/Q96TeoFTCl7ns+zul/kaI5luc
	 i7r23h4IckX2nLdF8MslQ5cq+j/HL3UpYaLyvtTG58LJWJz3Xr/lTkJSAsv/L1PSe+
	 Gxncf8eoqEs2+7DrjNWMyC8iwQBKeNSL6Y5Z7BaMtDLtJTPvghbqxKqRu1iP0gv8uK
	 9Q1kNBGwNw0Yg==
Subject: Re: [PATCH net v2] udp: restore the network header before the encap
 error handlers
From: netdev-bot+sashiko@kernel.org
To: malhyuk97@gmail.com
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 davem@davemloft.net, dsahern@kernel.org, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org
Date: Wed, 16 Dec 2026 14:09:10 +0000
Message-ID: <179743015082.3136.15571281667981959473@kernel.org>
In-Reply-To: <20261215132959.950952-1-malhyuk97@gmail.com>
References: <20261215132959.950952-1-malhyuk97@gmail.com>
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

- [Medium] The fix leaves the IPv6 twin unfixed.
- [Low] udp: Fixes trailer cites a36e185e8c85 instead of e7cc082455cb

--

udp: restore the network header before the encap error handlers

This patch moves the network header restore in __udp4_lib_err_encap() so
it runs before __udp4_lib_err_encap_no_sk(). The FOU/GUE error handlers
and the inner protocol err_handlers then see ip_hdr() on the received
ICMP packet, which matches IPCB(skb)->opt. That closes the stack
out-of-bounds write in __ip_options_echo() reached through
gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error().

> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> index a736f0483f22a..c0d6c07f89261 100644
> --- a/net/ipv4/udp.c
> +++ b/net/ipv4/udp.c
> @@ -916,11 +916,20 @@ static struct sock *__udp4_lib_err_encap(struct net *net,
>  	}
>  
>  out:
> +	/* __udp4_lib_err_encap_no_sk() runs the FOU/GUE error handler, which
> +	 * dispatches to the inner protocol's err_handler. Those handlers are
> +	 * otherwise reached from icmp_socket_deliver() with ip_hdr() on the
> +	 * received ICMP packet, and several of them read it. Only the
> +	 * encap_err_lookup() callbacks above need the network header on the
> +	 * quoted packet, so put it back before the dispatch; gue_err() works
> +	 * off the transport header, restored afterwards.
> +	 */
> +	skb_set_network_header(skb, network_offset);
> +
>  	if (!sk)
>  		sk = ERR_PTR(__udp4_lib_err_encap_no_sk(skb, info));
>  
>  	skb_set_transport_header(skb, transport_offset);
> -	skb_set_network_header(skb, network_offset);
>  
>  	return sk;
>  }

[Severity: Low]
The Fixes: tag points at a36e185e8c85 ("udp: Handle ICMP errors for
tunnels with same destination port on both endpoints"), but that
commit does not seem to contain the ordering being fixed here.

In a36e185e8c85, __udp4_lib_err_encap() only moved the network and
transport headers onto the quoted packet for the encap_err_lookup()
call. It then restored the network header with
skb_set_network_header(skb, network_offset) right after
lookup(sk, skb). Running the lookup on the quoted headers is intended,
and nothing else ran in between.

The dispatch that runs while the headers still sit on the quoted packet
came later, in e7cc082455cb ("udp: Support for error handlers of
tunnels with arbitrary destination port"). That commit added
__udp4_lib_err_encap_no_sk() and its loop over
iptun_encaps[]->err_handler. It also placed the call to
__udp4_lib_err_encap_no_sk(skb, info) ahead of the network header
restore.

That ordering is what lets gue_err() -> icmp_err() -> ping_err() ->
ip_icmp_error() see ip_hdr() on the quoted header while IPCB(skb)->opt
still describes the received ICMP packet.

The Fixes: tag is what stable and anyone bisecting this later will use
to find the bug-introducing change. Could the trailer be changed to the
following?

    Fixes: e7cc082455cb ("udp: Support for error handlers of tunnels with arbitrary destination port")

The same commit also added __udp6_lib_err_encap_no_sk() with the same
ordering. Any IPv6 counterpart of this fix would carry the same tag.

[Severity: Medium]
Does __udp6_lib_err_encap() in net/ipv6/udp.c need the same change? It
still points the network header at the quoted IPv6 header and restores
it only after the encap dispatch:

net/ipv6/udp.c:__udp6_lib_err_encap() {
    ...
	/* Network header needs to point to the outer IPv6 header inside ICMP */
	skb_reset_network_header(skb);
    ...
out:
	if (!sk) {
		sk = ERR_PTR(__udp6_lib_err_encap_no_sk(skb, opt, type, code,
							offset, info));
	}

	skb_set_transport_header(skb, transport_offset);
	skb_set_network_header(skb, network_offset);
    ...
}

With fou6 loaded and udpv6_encap_needed_key enabled, the IPv6 chain
looks like this:

icmpv6_rcv()->icmpv6_notify()->udpv6_err()->__udp6_lib_err_encap()
  ->__udp6_lib_err_encap_no_sk()->gue6_err()->icmpv6_err()
  ->ping_err()->ipv6_icmp_error()

icmpv6_err() reads its header from the quoted UDP header on this path:

	struct icmp6hdr *icmp6 = (struct icmp6hdr *) (skb->data + offset);
	...
		if (icmp6->icmp6_type == ICMPV6_ECHO_REQUEST)
			ping_err(skb, offset, ntohl(info));

A quoted UDP source port of 0x8000 therefore reaches ping_err() with the
echo request type and code 0.

ping_lookup() then compares sk_v6_rcv_saddr against
ipv6_hdr(skb)->daddr. Here that is the quoted remote destination, not
the local address of the received ICMPv6 packet.

The clone queued by ipv6_icmp_error() keeps the network header on the
quoted packet, while IP6CB(skb) still describes the received ICMPv6
packet. On recvmsg(MSG_ERRQUEUE):

  - ipv6_recv_error() reports ipv6_hdr(skb)->saddr as the offender. That
    is the quoted source, which is the local address, not the ICMPv6
    sender.

  - ip6_datagram_recv_specific_ctl() takes nh = skb_network_header(skb)
    and applies the ICMPv6 packet's hop-by-hop, dst0, srcrt, dst1 and
    lastopt data to the quoted header. It also builds
    IPV6_HOPLIMIT/TCLASS/FLOWINFO/PKTINFO from the quoted header.

Unlike __ip_options_echo() on IPv4, these consumers are bounded by
skb_tail_pointer(), for example through ipv6_get_exthdr_len(). So this
looks like wrong cmsg contents, wrong offender data and wrong ping socket
matching, not memory corruption.

The v2 notes call this fixing the mismatch at the root, and the commit
message does not mention IPv6. Should __udp6_lib_err_encap() get the same
reordering, either here or in a companion patch, so a stable backport
covers both families?

On the Fixes: tag, which currently reads:

    Fixes: a36e185e8c85 ("udp: Handle ICMP errors for tunnels with same destination port on both endpoints")

That commit only ran the encap_err_lookup() callbacks with the quoted
headers, which is intended. The __udp{4,6}_lib_err_encap_no_sk() dispatch
between the reset and the restore came from e7cc082455cb ("udp: Support
for error handlers of tunnels with arbitrary destination port"). Would
that be a more accurate Fixes: target?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215132959.950952-1-malhyuk97%40gmail.com
