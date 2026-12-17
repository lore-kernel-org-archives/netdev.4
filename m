Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477874;
	b=pmR6J1ooyRC9Vi9qRupTVrIctfN8VOZiqC5PpB64D4TOwYdCzudIijBlMeoKRnWNhamt
	 lSRu5yFIBikA0K7U1/t9ZLc91mcByhsiLtJkvQY/2SB/LGm3RxysbGUM5ASRPnK54EAfC
	 owxwg9rehikanEzEInjzvte2DgxpDaAdD2cv3ZbqDJxeS5n9VhOaLrudyvJXZbTTfqyYC
	 p+nkOri9H+EYDBQKB7OEB2hjS7keYXUuUAeRKZSiUY1boEqLjwB53eGiwEHHQBFt+xhPi
	 8EIoLVaXUT+7D/BH/dIKouKNSRkbCH+Gp8/p/RpjeDocZ9WytmLszo5UY8ttF+yoPTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477874;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CBlf5U4VBlrDmF1vPc6hjcXEQ1H1crWm5qIs6Bq5Q/U=;
	b=RhXStikipuPd3STKpQfmg7sBI6lkqmHSvLWCtopQaNjacBjtOzf9aXbtOUGV3jqxdM3f
	 ohmx4J8GMOCy3WA274LBkUtv+dRth03CsW4w5xOEeybZNAIZVJzVmv04LiTpxdRDuz4wT
	 nPdopsF1sjHLb4hsdaJu+uzFuf79gW7kCC0f7yrots57ZVPCHoszrrx3qTYxSRwDojkX1
	 4uJlLY5CgfkCns6+u9W4m3YOMNdq5xC5NBHr+4svkoXaPT6wQJ+EQgSszg6QU8VKcVAI9
	 +/sN2pkBmYguMjRzuitR0qUrL9aDEGBpSvszlZTdyiQUQJ/mPmxT/t2jNFyIE3x9l0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fUI/JkrG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AC7606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUI/JkrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30A01F00936;
	Thu, 17 Dec 2026 03:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477873;
	bh=CBlf5U4VBlrDmF1vPc6hjcXEQ1H1crWm5qIs6Bq5Q/U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fUI/JkrGsaoDVAJtPqtVUM+h/cBY0bFfeopy2RZMl9DTdy+PpJYxcXhFJhRJAkxp5
	 Yg4socAd9VJ9jDXVf27kd74WOb4uhz+peZSUU1wk/Fs+EkLya9HOsayxmX6Jlu9mfa
	 MdczlJcdVB+vv0XCyVKmr7Y/kA6U7tD+WxYIU2sUbxUuazUyv05zAWKma/FT426Trj
	 BuF1O3C32gVXRQS5QP4cyZSDTsZ4xww3djkBfSuT3jEzaiY+ktVjalvZtrVT6H1Zpn
	 qHrjo4GVKkdK9y7SPgmTXfLuq7dziEQGb89zias9MdorAEGRwYQlbgOcINh9hWJfax
	 4wjborPyo8zvw==
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:32 +0000
Message-ID: <179747787251.3147.8319167699849830547@kernel.org>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
References: <20261213142444.4623-2-fmancera@suse.de>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch adds `depends on IPV4` to NET_UDP_TUNNEL in
  net/ipv4/Kconfig.

--

ipv4: introduce CONFIG_IPV4 to decouple the IPv4 stack

This patch adds a CONFIG_IPV4 symbol, for now set to def_bool y, and
moves the IPv4-only objects in net/ipv4/Makefile under it. It also adds
IPV4 dependencies to many networking, driver and filesystem Kconfig
symbols, in preparation for making IPv4 optional.

> diff --git a/net/ipv4/Kconfig b/net/ipv4/Kconfig
> index 3545fb0a045b3..f34e31f06c7fc 100644
> --- a/net/ipv4/Kconfig
> +++ b/net/ipv4/Kconfig

[ ... ]

> @@ -315,11 +324,13 @@ config NET_IPVTI
>  
>  config NET_UDP_TUNNEL
>  	tristate
> +	depends on IPV4
>  	select NET_IP_TUNNEL
>  	default n

[Severity: Low]
This patch adds an IPV4 dependency to NET_UDP_TUNNEL and to every symbol
that selects it (RDMA_RXE, WIREGUARD, OVPN, VXLAN, GENEVE, BAREUDP, GTP,
PFCP, AMT, L2TP, AF_RXRPC, IP_SCTP, TIPC_MEDIA_UDP, NET_FOU). Was IP_QUIC
missed?

net/quic/Kconfig still has:

menuconfig IP_QUIC
	tristate "QUIC: A UDP-Based Multiplexed Secure Transport (Experimental)"
	depends on INET
	depends on IPV6
	...
	select NET_UDP_TUNNEL

At this commit IPV4 is def_bool y inside "if INET", so it always matches
INET and nothing goes wrong yet.

Later in the series, "ipv4: make CONFIG_IPV4 boolean" changes IPV4 to
'bool "The IPv4 protocol" if IPV6' with 'default INET'. net/quic/Kconfig
is still unchanged at that point.

With INET=y, IPV6=y, IPV4=n and IP_QUIC=y or m, wouldn't Kconfig warn
about unmet direct dependencies for NET_UDP_TUNNEL?

The select would also force on NET_UDP_TUNNEL and, through it,
NET_IP_TUNNEL (which now depends on IPV4 too). That builds udp_tunnel.o
and ip_tunnel.o into a kernel with IPv4 disabled. net/quic/family.c also
calls IPv4 helpers such as ip_route_output_flow() and
udp_tunnel_xmit_skb() directly.

Should IP_QUIC get "depends on IPV4", like the other NET_UDP_TUNNEL
selectors?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
