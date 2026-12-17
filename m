Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477884;
	b=TyNrmioQZzq1OXctKkBTtfiJGXUJt4kwtVmd/yOE0R+Uj+BZjeUyedNlLssV6rAxiti3
	 J/x/QTlsf5wZx+2UVWLRxBkb3SYCFmaIXMa1xowyP0RtHgk3e8dFprWrr8uCGGmfzTM4B
	 jR5K8OSauhLKXlJFp7jB58pNBHjdE4cQFB1puaAZRn3N0sSbjQqkCmo8aJEBi6TxK0r/v
	 uaok5NcG/zob2hxkDypLWOld+Jz8thUnzeYZWOAaIMNVHbRucoGs/jeAMBiphywMaQFEL
	 +tvddytb9nyPPzrW37PjXpcvFBw0r9ga6YJohFXX68aJuSJAiFxlyiHb+zy66KDuAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477884;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yGdZ2kXNamTL/cqUQxHhIJFb3BmjWxcyHkyNL5qIVz8=;
	b=eI+3Da8Wm5GnWh0l/CBbHmkTE9hmUtRC1TtNnOdT/KxjZ7HQu2OtY+n9KTo6iMoRyoRI
	 7NnxMZLpPiMxai5mTvMlfrrM5Vf5bwWga5b17FSSKgYmMIm0FtQ1kJw4Z4XCTP1Arf5IT
	 hsqORlsKVm7lpcyMaRm9mq8xJiyK0fYp8Utqn8+m2S1xkFm2GOyGJ3AUBDDDO0c85ppFF
	 xZFWT/LL8lZeWr5YvA2xnu+w+uqmvvDbOxIMjWkmhIcTuMDIiNLmytR5u8+V2/qBHEBe9
	 Lhc5FcYwLkv8XeBNJd4qB55p7pBMvCcPrXvoBcnPgvDeQJHntqJ3QYKyx7aJ/Rgnnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3XCvE5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2330606A33E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3XCvE5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2C11F01565;
	Thu, 17 Dec 2026 03:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477884;
	bh=yGdZ2kXNamTL/cqUQxHhIJFb3BmjWxcyHkyNL5qIVz8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b3XCvE5sg4+UEoMAUzxvnoVECO1CzZRSbXwMaHcLBesc6Np4cU1WR5A0/rF+PfwaX
	 PZmvJEZ5IFnZaMzqSCYnghQZp4TlFCI7uLmEadt/IwYbNIgsCigV973yic7KLHeUpQ
	 I9+ccUFRIbNlcp2L7kcQz2O8TW/nYI2Q1O/FUetgEUXZYZOnsrmofLI6LSVNiuiADq
	 Mgl6iE1J+x4BmEuzvaDKLH4r21lwAM77VbRYO4Ny5G//2Mk264i9kkBd88BNqzY+jj
	 O1gEUTsPnxKZPB6MY9I/katjtVO3avPHWu5kTW/BGCerdZZ4hY/9VeSj2HpJYUKy9n
	 u+rsUzPvw/u3g==
Subject: Re: [PATCH net-next v5 10/16] tunnels: guard IPv4 tunnel functions
 with CONFIG_IPV4
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:43 +0000
Message-ID: <179747788345.3147.3073183936288055142@kernel.org>
In-Reply-To: <20261213142444.4623-11-fmancera@suse.de>
References: <20261213142444.4623-11-fmancera@suse.de>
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

- [Low] In net/ipv4/ip_tunnel_core.c, the new `if
  (!IS_ENABLED(CONFIG_IPV4)) return -EOPNOTSUPP;` at the top of…
- [Low] The commit message for "tunnels: guard IPv4 tunnel functions with
  CONFIG_IPV4" is too thin, and it is partly inaccurate.

--

tunnels: guard IPv4 tunnel functions with CONFIG_IPV4

This commit adds IS_ENABLED(CONFIG_IPV4) checks to iptunnel_xmit() and
iptunnel_pmtud_build_icmp() in net/ipv4/ip_tunnel_core.c. The goal is to
let the IP tunnel core build when INET is enabled without IPv4.

> To enable compiling INET subsystem withou IPv4, IPv4 specific IP tunnel
> core functions must be bypassed when the protocol is disabled.

[Severity: Low]
This isn't a bug, but could the commit message explain why each guard is
needed? There is also a typo: "withou".

ip_tunnel_core.o stays obj-y. route.o (__ip_select_ident()) and
ip_output.o (ip_local_out()) move under obj-$(CONFIG_IPV4), and
include/net/ip.h has no stubs for those two symbols. So the guard in
iptunnel_xmit() really exists so that dead-code elimination drops those
references at link time.

Every in-tree caller of iptunnel_xmit() already depends on IPV4:
ip_tunnel.c (NET_IP_TUNNEL), udp_tunnel_core.c (NET_UDP_TUNNEL) and sit.c
(IPV6_SIT). That means the new runtime branch (tx_errors increment,
ip_rt_put(), kfree_skb()) never runs. If something did reach it, the
traffic would be dropped silently, with only tx_errors incremented.

Would a compile-time #if around iptunnel_xmit() be better? Then a future
caller that isn't gated on IPV4 would fail at link time instead of
silently dropping packets.

The claim that these functions "must be bypassed" also doesn't seem to
hold for iptunnel_pmtud_build_icmp(); see below.

> diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
> index 6c2855adff289..ddb8bf44040fd 100644
> --- a/net/ipv4/ip_tunnel_core.c
> +++ b/net/ipv4/ip_tunnel_core.c

[ ... ]

> @@ -226,6 +234,9 @@ static int iptunnel_pmtud_build_icmp(struct sk_buff *skb, int mtu)
>  	struct ethhdr eh;
>  	int len, err;
>  
> +	if (!IS_ENABLED(CONFIG_IPV4))
> +		return -EOPNOTSUPP;
> +

[Severity: Low]
Is this guard needed? iptunnel_pmtud_build_icmp() only uses generic skb
and Ethernet helpers plus ip_send_check().

The earlier patch "net: inet: relocate ip_generic_getfrag and guard IPv4
socket logic" moved ip_send_check() into af_inet.c, which is obj-y. So
nothing here needs CONFIG_IPV4 to link.

The guard also changes what the exported skb_tunnel_check_pmtu()
returns. That function is documented as "Return: 0 if ICMP error not
needed, length if built, negative value on error".

With CONFIG_IPV4=n, the ETH_P_IP branch now returns -EOPNOTSUPP. The IPv6
branch in the same function handles a protocol that isn't built by
falling through to return 0:

net/ipv4/ip_tunnel_core.c:skb_tunnel_check_pmtu() {
    ...
	if (skb->protocol == htons(ETH_P_IP))
		return iptunnel_pmtud_check_icmp(skb, mtu);

#if IS_ENABLED(CONFIG_IPV6)
	if (skb->protocol == htons(ETH_P_IPV6))
		return iptunnel_pmtud_check_icmpv6(skb, mtu);
#endif
	return 0;
}

The callers drop the packet on a negative value. vxlan_xmit_one() does
"if (err < 0) goto tx_error;". geneve_xmit_skb() and geneve6_xmit_skb()
release the dst and return the error.

If these paths ran with CONFIG_IPV4=n, wouldn't every oversized DF inner
IPv4 frame on a bridged tunnel be dropped, with no ICMP reply sent back?

This can't happen today. VXLAN, GENEVE and BAREUDP still depend on
INET && IPV4, and they are the only callers of skb_tunnel_check_pmtu().
However, the first patch of the series plans to remove the IPv4
dependency "where it makes sense", and UDP tunnels over an IPv6 underlay
look like likely candidates.

Could this guard be dropped, keeping only the one in iptunnel_xmit()? If
the IPv4 PMTU path really has to be disabled, two options would match how
IPv6 is handled: return 0 here, or wrap the ETH_P_IP dispatch in
skb_tunnel_check_pmtu() with #if IS_ENABLED(CONFIG_IPV4).

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
