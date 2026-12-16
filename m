Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435766;
	b=LvxpiC+A4vVIbIWZ5k5Sdk9MMAd8n4/6W2H7CtHyG2QWBEtvgiLiqGF9Df8UNrtwBGdF
	 6xs7XcmIIEk68byrVdhQqk/PQsIy03yhAmXXxDT+kXJLRwmPS+U+Zn626sY6EPkqqc7Dn
	 ZAa7HwVAjWy819rX0RdrXxwmTupR1AJLc9+lu+4/8xGmWZzVClm1iMtoPvwqEaDPAEFZk
	 LHEguzzBtRj6aXcEty9CFZSoOALyfZ35N//Cpeeu9SJCpbuIMNs2p2ghrwx832eLGeMBq
	 QiIdFfcrxHYma65L/eTlC9Ncy8N3YSSnXCr5jjlFR0XhwfwsXWI9BNxUI/GJDwS+ezA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435766;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SL7xwgUTVadQAc0h7YcuS3hDSWyOOUhW6Dr7ISqwKPo=;
	b=lec5IbantbpR9N6jlrOvzonrIskUQJy4EYt6emwWuaVYaEjOOL1UcWBWeW6C/2SZ2xkp
	 KLOqrLfaHgQ1CuLmvXuH9/Qg63d7DbrWvvXHoz5hhD8WZ8DQ4zlgcJmtTao7pKwaWjluy
	 CS2TGIseL57XZ75yRoRKJsYL9eJfWmCf0lHeWACSwKsku5z+S1fUGm1pNVBfrwGMXC3K4
	 UBZdchgFgu6qsRoVbnC+0Yeoxitu4SyT2wX7MKAeiFrID6AKNoEG0bEPM8894oyF5pvOr
	 44VnaAb9eJTRTqgFE4X5pBnb8ihaYtkRkFagH8E9EUSGpkRsuazH0u7KxEI7wL53gjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1jsWnnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E07606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1jsWnnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC96A1F01566;
	Wed, 16 Dec 2026 15:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435766;
	bh=SL7xwgUTVadQAc0h7YcuS3hDSWyOOUhW6Dr7ISqwKPo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S1jsWnnHgL8P9T7j5w+b5Elz4TaOPg7f2qnUjpp6E583dcOYly8cdXy5WX8nQ+t6v
	 e2aa5lMtUmAY+iGgrIHVitGnP0+EIQhvBCTD29Mxo1EFBFYS7vkixISiz3gJZ/MvEW
	 0aGsjGHDBs5BsRPcvfxUxTurGJvSrKtOCU/YmBcgP6cjvDFV331yvyYjrBTB7No4kY
	 0i61ESgcSQS0o6rutIUApMbeFvMJkqXHq/bWC94hDDOHtnU58SSjbZsBAp7mggWNpJ
	 7O1Ywwkdt3UZYSOvdOSI4bzef3jxddk4r4Sn5Zk08BKQ2g0lUkgKfFFFClYh9LtQSw
	 BvWeEo5bzX40Q==
Subject: Re: [PATCH net v3] udp: restore the network header before the encap
 error handlers
From: netdev-bot+sashiko@kernel.org
To: malhyuk97@gmail.com
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 davem@davemloft.net, dsahern@kernel.org, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org
Date: Wed, 16 Dec 2026 15:42:45 +0000
Message-ID: <179743576524.3136.7472501926889989615@kernel.org>
In-Reply-To: <20261215153733.1103405-1-malhyuk97@gmail.com>
References: <20261215153733.1103405-1-malhyuk97@gmail.com>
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

- [Medium] The fix stops at IPv4.
- [Low] udp: incorrect Fixes tag citing a36e185e8c85 instead of
  e7cc082455cb

--

udp: restore the network header before the encap error handlers

The patch moves the network header restore in __udp4_lib_err_encap() so
it happens before __udp4_lib_err_encap_no_sk() runs the FOU/GUE error
handlers. Those handlers, and any clone queued on a ping socket error
queue, then see ip_hdr() and IPCB(skb)->opt for the received ICMP packet
again. This closes a stack out-of-bounds write in __ip_options_echo()
reached through gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error().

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
The Fixes tag looks like it points at the wrong commit.
a36e185e8c85 ("udp: Handle ICMP errors for tunnels with same
destination port on both endpoints") added __udp4_lib_err_encap(), but
at that point the function only moved the network and transport headers
to the quoted packet for the up->encap_err_lookup() callback. It then
put both back before returning. Nothing else ran with the network
header on the quoted IPv4 header.

The dispatch to the FOU/GUE error handlers came later, in
e7cc082455cb ("udp: Support for error handlers of tunnels with
arbitrary destination port"). That commit added
__udp4_lib_err_encap_no_sk() and placed its call ahead of
skb_set_network_header(skb, network_offset). That is the ordering this
patch changes. Before it, there is no path from __udp4_lib_err_encap()
into gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error(), so the
stale IPCB(skb)->opt never reaches the error queue.

This is going to net and will be picked up for stable, so the tag
decides which trees get the backport. Should the tag cite e7cc082455cb
("udp: Support for error handlers of tunnels with arbitrary
destination port") instead? As far as I can tell, the same commit also
added __udp6_lib_err_encap_no_sk(). It would then be the right
reference for the IPv6 side too, if that is fixed as well.

[Severity: Medium]
Should the IPv6 side get the same change? The subject line doesn't name
a family, and the Fixes commit a36e185e8c85 added the same ordering to
__udp6_lib_err_encap() in net/ipv6/udp.c. That function still runs the
GUE6 error handlers with the network header on the quoted IPv6 header,
and only restores it afterwards:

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

The IPv6 chain looks like this:

__udp6_lib_err_encap_no_sk()
  gue6_err()
    gue6_err_proto_handler()
      icmpv6_err()
        ping_err()
          ipv6_icmp_error()

icmpv6_err() takes the ping_err() path when the byte it reads as the type
is ICMPV6_ECHO_REQUEST. On this path that byte is the high byte of the
quoted UDP source port, so the sender controls it. ipv6_icmp_error() then
clones the skb. The clone keeps the IP6CB of the received ICMPv6 packet,
but its network header points at the quoted header.

That leads to a few wrong results on IPv6:

ping_lookup() compares sk_v6_rcv_saddr with ipv6_hdr(skb)->daddr. Here
that is the quoted packet's destination, so ping6 sockets bound to a
specific address would miss the error:

			if (!ipv6_addr_any(&sk->sk_v6_rcv_saddr) &&
			    !ipv6_addr_equal(&sk->sk_v6_rcv_saddr,
					     &ipv6_hdr(skb)->daddr))
				continue;

ipv6_recv_error() would report our own address as the offender, rather
than the ICMPv6 sender:

			sin->sin6_addr = ipv6_hdr(skb)->saddr;

ip6_datagram_recv_specific_ctl() would build the hop limit, tclass,
flowinfo, pktinfo and origdstaddr cmsgs from the quoted header. It would
also apply the received packet's IP6CB extension header offsets to that
header:

	struct inet6_skb_parm *opt = IP6CB(skb);
	unsigned char *nh = skb_network_header(skb);

The IPv6 consumers bound their extension header copies with
ipv6_get_exthdr_len() and skb_tail_pointer() checks. So this looks like
wrong error queue data and missed socket matches, not the stack overflow
seen on IPv4.

Would moving skb_set_network_header(skb, network_offset) above the
__udp6_lib_err_encap_no_sk() call in __udp6_lib_err_encap() also be
needed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215153733.1103405-1-malhyuk97%40gmail.com
