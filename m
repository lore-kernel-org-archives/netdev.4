Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477886;
	b=LvF3yFvRAdTpsqobjy/wMT2ngYYtnPa03TbUwkOsxF5z+lx1jKU8ua4jWLyPV2b/x9WO
	 /YUYxAGLZgL0X1G6GmA7lPqLubayzoYIPfwWD5wGEo9TIzSsO89kpQC6MNCt9xw6trgcO
	 YSIK2X2Q0XFjKvPKaSDtqYGkHCQX35W6Whuuh+1nUOM5xCfoXGV3cD4PD5nxpUHJJlGHN
	 eVC+nFCvoivprcUULug8AD28tAZX7oPMoFbxIWZzv9d12Sbkydn9JxFk6jwCQ/KgyhxES
	 ExgD3E+BheF4w0iRuIKIuKoq0gLL+NFTwJrXYSPoV1VkIXkhMTsjKjWFYMbwlvZKGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477886;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r17h20y6daZNPnonmSQ+u1PVJLvt9wuJ0ftNG1uaw6w=;
	b=emwv991v3mxB4Zev+bnhZJH7Ayh+MMpHIRtF32yEYQ0xKdA5nXUMVx/spVusQROoQexE
	 821jDWirEvmeAZwG/CYnRsWXMHZe46D7MsrrDmVG/1iM4d96evcQtGa2BMz9FTjThRxvJ
	 IewsZl6Fr06gZ/8+dbDmpvvbCq5cVc42iPwh8Yl6JJFG9vlv9Zf8HWGhWgiFMHznP9xar
	 FtAPgpa7LiVdq8N60ar3+d4pG0eW9KRJhrbvWLmhAn2G49zhnSQlWnexBO5DolQ0wwFhV
	 lvGAaIqlpgS83FyMrPV68+iaUlWOhYemh0aT2LKuXIZLdhrA1s2suhKO7iuOEeIqxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckdUq1WV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D650606A687
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckdUq1WV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203BC1F01564;
	Thu, 17 Dec 2026 03:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477885;
	bh=r17h20y6daZNPnonmSQ+u1PVJLvt9wuJ0ftNG1uaw6w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ckdUq1WVcC2Zy0wr9lJEbGNfSsantnbzBGcKVkldCldvq/W8g4Fi/dmVBoQiGsZev
	 sktG+dRZvYKfd9m3r1kJ1oMBuDUUMuQXDz2bVJMHlb2aGpe6mX9rFMENRH9Km0UWNA
	 6vFhdjeL+H/GZ1q6Qzobl76OLfpk4pca9qPvN7hllzLUUHnAwpFMJt2MgcuQGCuIlJ
	 gG0V9nHDOteg87yL03saI//O/90DFI0rhahWq6xj72/hUt3OftWBp/byzCuG/U4YfN
	 YVBtxoVUbBjij8d7Rkrrg4VDKEE25gzT2A4lPqPSwGDdxreb3U6H2wFJixUNhkcl1r
	 vWiE6sPdOhovQ==
Subject: Re: [PATCH net-next v5 16/16] ipv4: make CONFIG_IPV4 boolean
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:44 +0000
Message-ID: <179747788469.3147.6292311761259752700@kernel.org>
In-Reply-To: <20261213142444.4623-17-fmancera@suse.de>
References: <20261213142444.4623-17-fmancera@suse.de>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes CONFIG_IPV4 user-disableable: it is now `bool
  "The IPv4 protocol" if IPV6` with `default INET`.
- [Medium] ipv6: missing CONFIG_IPV4 guard in udpv6_pre_connect()
- [Low] The new help text for CONFIG_IPV4 says that disabling it gives 'a
  IPv6-only system' (also a typo: 'an').
- [Low] Now that IPV4=n is reachable, some IPv4-only options in
  net/ipv4/Kconfig stay visible and selectable even though the code they…

--

ipv4: make CONFIG_IPV4 boolean

This changes CONFIG_IPV4 from a hidden def_bool y into a boolean that users
can see. It is only prompted when IPV6 is enabled and defaults to INET. The
goal is to allow building an IPv6-only kernel.

> diff --git a/net/ipv4/Kconfig b/net/ipv4/Kconfig
> index f34e31f06c7fc..8b7f4a0613fb6 100644
> --- a/net/ipv4/Kconfig
> +++ b/net/ipv4/Kconfig
> @@ -3,7 +3,15 @@
>  # IP configuration
>  #
>  config IPV4
> -	def_bool y
> +	bool "The IPv4 protocol" if IPV6
> +	default INET

[Severity: Medium]
Now that IPV4=n can be reached, the UDP pre_connect path no longer
matches __ip6_datagram_connect() for an AF_INET address on a
dual-stack AF_INET6 UDP socket.

inet_dgram_connect() calls prot->pre_connect() whenever
BPF_CGROUP_PRE_CONNECT_ENABLED(sk) is true. That is true if either a
CGROUP_INET4_CONNECT or a CGROUP_INET6_CONNECT program is attached.
For udpv6_prot this lands in:

net/ipv6/udp.c:udpv6_pre_connect() {
    ...
	if (uaddr->sa_family == AF_INET) {
		if (ipv6_only_sock(sk))
			return -EAFNOSUPPORT;
		return udp_pre_connect(sk, uaddr, addr_len);
	}
    ...
}

The comment there says these checks are copied from
__ip6_datagram_connect(). That function now has:

		if (!IS_ENABLED(CONFIG_IPV4) || ipv6_only_sock(sk))
			return -EAFNOSUPPORT;

With IPV4=n and IPV6_V6ONLY=0, udpv6_pre_connect() falls through to
udp_pre_connect() instead. If addr_len is shorter than struct
sockaddr_in, that returns -EINVAL, even when only an INET6 connect
program is attached. Otherwise it runs
BPF_CGROUP_RUN_PROG_INET4_CONNECT_LOCK(). An attached
CGROUP_INET4_CONNECT program then executes, with side effects such as
bpf_bind() or map updates. This happens for a connect() that
__ip6_datagram_connect() rejects with -EAFNOSUPPORT right afterwards.

Nothing gets connected over IPv4 and there is no crash. But the errno
an unprivileged caller sees now depends on whether a cgroup BPF
program is attached. An IPv4 connect hook also runs on a kernel that
has no IPv4 stack.

Should udpv6_pre_connect() get the same !IS_ENABLED(CONFIG_IPV4)
check as __ip6_datagram_connect(), so both return -EAFNOSUPPORT
before any BPF program runs?

[Severity: Medium]
INET=y, IPV6=y, IPV4=n can now be reached. In that configuration, can
IP_QUIC still be enabled and force NET_UDP_TUNNEL on?

net/quic/Kconfig:
menuconfig IP_QUIC
	tristate "QUIC: A UDP-Based Multiplexed Secure Transport (Experimental)"
	depends on INET
	depends on IPV6
	...
	select NET_UDP_TUNNEL

net/ipv4/Kconfig:
config NET_UDP_TUNNEL
	tristate
	depends on IPV4
	select NET_IP_TUNNEL

The select ignores the IPV4 dependency. Kconfig would then warn about
unmet direct dependencies for NET_UDP_TUNNEL and NET_IP_TUNNEL.

The link step looks like it fails too. ip_tunnel.o is built from
CONFIG_NET_IP_TUNNEL alone, and tnl_update_pmtu() has no CONFIG_IPV4
guard:

net/ipv4/ip_tunnel.c:tnl_update_pmtu() {
    ...
			icmp_ndo_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(mtu));
    ...
}

The Core Netfilter menu depends on IPV4, so NF_NAT is off. That makes
icmp_ndo_send() the inline in include/net/icmp.h, which calls
__icmp_send(). The only definition of __icmp_send() is in
net/ipv4/icmp_ipv4.c, and that file is built under obj-$(CONFIG_IPV4).

The exported functions ip_md_tunnel_xmit() and ip_tunnel_xmit() both reach
tnl_update_pmtu(). Wouldn't this give an undefined reference to
__icmp_send? With IP_QUIC=y that is a vmlinux link error. With IP_QUIC=m
it is a modpost error for ip_tunnel.ko.

Every other NET_UDP_TUNNEL selector has an IPV4 dependency: NET_FOU,
RDMA_RXE, WIREGUARD, OVPN, VXLAN, GENEVE, BAREUDP, GTP, PFCP, AMT, L2TP,
AF_RXRPC, IP_SCTP and TIPC_MEDIA_UDP.

Should IP_QUIC get a depends on IPV4 before this prompt is exposed? The
other option is to wait until NET_UDP_TUNNEL no longer depends on IPV4.

> +	help
> +	  Support for IP version 4 (IPv4).
> +
> +	  Disabling this option compiles the kernel networking stack without
> +	  IPv4 support, resulting in a IPv6-only system.

[Severity: Low]
This isn't a bug, but "a IPv6-only system" should be "an IPv6-only
system".

Could the help text also say what else is lost with IPV4=n? In the
current tree, several subsystems that IPv6 users need depend on IPV4:

net/netfilter/Kconfig:
menu "Core Netfilter Configuration"
	depends on INET && IPV4 && NETFILTER

net/ipv6/netfilter/Kconfig:
	depends on INET && IPV6 && NETFILTER && IPV4

net/xfrm/Kconfig:
config XFRM
	bool
	depends on INET && IPV4

These options in net/ipv6/Kconfig also depend on IPV4: INET6_AH,
INET6_ESP, INET6_IPCOMP, IPV6_MIP6, IPV6_VTI, IPV6_SIT, IPV6_TUNNEL,
IPV6_GRE, IPV6_MROUTE, IPV6_SEG6_LWTUNNEL, IPV6_RPL_LWTUNNEL and
IPV6_IOAM6_LWTUNNEL.

So answering N here gives an IPv6-only kernel without nftables, ip6tables
or IPsec.

The earlier commit "ipv4: introduce CONFIG_IPV4 to decouple the IPv4
stack" says removing these dependencies is follow-up work. The prompt that
users see doesn't mention this, though.

Could the help text and the commit message point this out?

> +
> +	  If unsure, say Y.
>  
>  config IP_MULTICAST
>  	bool "IP: multicasting"

[Severity: Low]
This isn't a bug, but now that IPV4=n can be reached, should IP_MULTICAST
get a depends on IPV4 like its siblings?

IP_MULTICAST controls igmp.o and the IGMP registration in inet4_init().
Both are only built with CONFIG_IPV4.

Several other options are in the same position:

  IP_FIB_TRIE_STATS: only affects fib_trie.c
  IP_ROUTE_VERBOSE: only affects the IPv4 route and fib code
  NET_IPGRE_DEMUX: registers IPPROTO_GRE in the IPv4 protocol table, and
  all of its users already depend on IPV4

IP_PNP, NET_IPIP, NET_IPGRE, SYN_COOKIES, IP_MULTIPLE_TABLES and IP_MROUTE
already have depends on IPV4. On an IPv6-only config, the options listed
above still show up in the menu but do nothing.

IP_ROUTE_MULTIPATH, and so its parent IP_ADVANCED_ROUTER, should stay
visible. tcp_v6_connect() and the IPv6 multipath hashing in
net/ipv6/route.c both use it. For the same reason, it is correct that the
fib_multipath_hash_seed sysctl sits outside the CONFIG_IPV4 block.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
