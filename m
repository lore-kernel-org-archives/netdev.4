Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477875;
	b=4aGC8a7hNLxXRHrMZaXe4EVmjObDjP2IChTE41g7gcuBAtMM3eIa9DXet4T7F0EJJJ7F
	 boAEVLOMV1KibrWKEw3QqRxWhwiABTY2SElPSGfWK7DvxWkziG5hH8uHhkunHJG4libN1
	 NMR/ML/b/9iyWvuFZbIlv0s2jNtZhuyrBzO48ep4Uj3d91cz59dSnBQ9Bm7UBlsfFFggC
	 3XaKIney5FuF7+2UP8B/v6imY0v82oZIDia43YQWEbVLJzCRaj64OoHTxd8eOHPbY3c9D
	 bVtLmjWKI+AjsJIeacn6sMsF1hy8a62NnuKvT7oPQrqGiClM12FWJDiHiOZK2TtoTXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477875;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hqHc2iaPxmWVKo/2ypOsDkLkIgwt3w1VWaZlA/qY49I=;
	b=Zb300NOHWfJGNy7VeE2sv87GHyZVkxqv6yBgdh3S/YbBeEms6eP1bnPOc5yHYOMnxmqQ
	 1IQEz8pmP3Y7L7Bzchhby+cojRXJVYWAph+FH4bhWbVgZpSyfmBupaftwaSsUlu2ee0vw
	 /nyQfT60hxxVhfojAJLfsFvG25DItWT5hYuPD1a3xF21wDxOLOL9STNPJ83vpHYZEFsCz
	 K9j7aO2Ea3/GJE3mwoegrIZukJLi5+wMyqr2vlbdTkos1p8hN1SEuOqeRcaFjA1phtYwB
	 +KXL7fueSK8WgxpLQsDEXrk/tSr1KRX6SAD6AQ8/8Os8ix6WbHmNrJgIoBw4VW/OkNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeU6qbJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21562606A32A
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeU6qbJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6B01F00936;
	Thu, 17 Dec 2026 03:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477874;
	bh=hqHc2iaPxmWVKo/2ypOsDkLkIgwt3w1VWaZlA/qY49I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BeU6qbJdpz0BlTrV9ekSqwaJVlgm1YaGJyGtM1KbngTO+0K5cOVbr8ORVPfGXtj0U
	 NTPgS817O80E3lr9S8mv42Jb2040+MmMAKpaA4O4kX11cE4elUQ6ExC4PvZ0uONSgn
	 e94zhzfQdz9xcZY0vGU2n+w0VFC/PWWPBMzbNKKinHNwnjj2jNPOMvP5OEckmycmvK
	 E/LlJUgf+tEvTTHxbHH30IJ+iGtplcc2z/irsL8BHeh2Iwh3JxYjfjrKf6y4o+On9h
	 lmK/ZYIx2D+ALRLIhKuy23bbUimNPvyuCuIXB1kqOnCsR2stA+0S7R4x58J5ADXc6j
	 U3RTXifoLMAJA==
Subject: Re: [PATCH net-next v5 02/16] net: core: add IPv4 fallback stubs and
 guards for CONFIG_IPV4=n
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:33 +0000
Message-ID: <179747787375.3147.45089575502371960@kernel.org>
In-Reply-To: <20261213142444.4623-3-fmancera@suse.de>
References: <20261213142444.4623-3-fmancera@suse.de>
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

- [Medium] When CONFIG_IPV4=n, the new ip_setsockopt() and
  ip_getsockopt() stubs in include/net/ip.h (lines 884-894) return…
- [Low] The patch changes what the f1 argument of INDIRECT_CALL_INET()
  means.

--

net: core: add IPv4 fallback stubs and guards for CONFIG_IPV4=n

This patch adds static inline stubs in include/net/ip.h and
include/net/route.h so that generic networking code builds with
CONFIG_IPV4=n. It also switches several CONFIG_INET guards in net/core
and related headers to CONFIG_IPV4. With IPv4 disabled, ip_setsockopt()
and ip_getsockopt() now fail with -ENOPROTOOPT.

> diff --git a/include/linux/indirect_call_wrapper.h b/include/linux/indirect_call_wrapper.h
> index 0e4340ecd857a..edb97427164fe 100644
> --- a/include/linux/indirect_call_wrapper.h
> +++ b/include/linux/indirect_call_wrapper.h
> @@ -57,11 +57,13 @@
>   * builtin, this macro simplify dealing with indirect calls with only ipv4/ipv6
>   * alternatives
>   */
> -#if IS_ENABLED(CONFIG_IPV6)
> +#if IS_ENABLED(CONFIG_IPV4) && IS_ENABLED(CONFIG_IPV6)
>  #define INDIRECT_CALL_INET(f, f2, f1, ...) \
>  	INDIRECT_CALL_2(f, f2, f1, __VA_ARGS__)
> -#elif IS_ENABLED(CONFIG_INET)
> +#elif IS_ENABLED(CONFIG_IPV4)
>  #define INDIRECT_CALL_INET(f, f2, f1, ...) INDIRECT_CALL_1(f, f1, __VA_ARGS__)
> +#elif IS_ENABLED(CONFIG_IPV6)
> +#define INDIRECT_CALL_INET(f, f2, f1, ...) INDIRECT_CALL_1(f, f2, __VA_ARGS__)

[Severity: Low]
This changes what f1 means for INDIRECT_CALL_INET(). Before this patch,
f1 was devirtualized whenever CONFIG_IPV6 or CONFIG_INET was enabled. The
new IPv6-only branch drops it completely.

Not every caller passes an IPv4 function as f1. inet6_lookup_reuseport()
in net/ipv6/inet6_hashtables.c passes two IPv6 functions:

	phash = INDIRECT_CALL_INET(ehashfn, udp6_ehashfn, inet6_ehashfn,
				   net, daddr, hnum, saddr, sport);

inet6_lhash2_lookup() calls it with inet6_ehashfn for TCP.

With CONFIG_IPV4=n and CONFIG_IPV6=y, the macro becomes
INDIRECT_CALL_1(ehashfn, udp6_ehashfn, ...). Does the TCP/IPv6 reuseport
listener lookup then lose its inet6_ehashfn fast path and fall back to a
retpoline indirect call?

Correctness isn't affected, but the slowdown hits the configuration this
series enables. Could that call site use INDIRECT_CALL_2() directly? The
header comment and the commit message also don't mention the change in
meaning.

>  #else
>  #define INDIRECT_CALL_INET(f, f2, f1, ...) f(__VA_ARGS__)
>  #endif

[ ... ]

> diff --git a/include/net/ip.h b/include/net/ip.h
> index 4f32ad6d27fae..dc2df1dea8dc0 100644
> --- a/include/net/ip.h
> +++ b/include/net/ip.h

[ ... ]

> @@ -806,23 +847,59 @@ int ip_options_rcv_srr(struct sk_buff *skb, struct net_device *dev);
>   *	Functions provided by ip_sockglue.c
>   */
>  
> -void ipv4_pktinfo_prepare(const struct sock *sk, struct sk_buff *skb, bool drop_dst);
> +#if IS_ENABLED(CONFIG_IPV4)

[ ... ]

> +static inline int ip_setsockopt(struct sock *sk, int level, int optname,
> +				sockptr_t optval, unsigned int optlen)
> +{
> +	return -ENOPROTOOPT;
> +}
> +
> +static inline int ip_getsockopt(struct sock *sk, int level, int optname,
> +				char __user *optval, int __user *optlen)
> +{
> +	return -ENOPROTOOPT;
> +}
> +#endif

[Severity: Medium]
With CONFIG_IPV4=n, these stubs reject every SOL_IP option.
ipv6_setsockopt() and ipv6_getsockopt() in net/ipv6/ipv6_sockglue.c
forward all non-raw SOL_IP requests to them:

	if (level == SOL_IP && sk->sk_type != SOCK_RAW)
		return ip_setsockopt(sk, level, optname, optval, optlen);

Some SOL_IP options are not IPv4-specific and have no SOL_IPV6
equivalent. Can an AF_INET6 socket on an IPv6-only kernel still use them?

IP_BIND_ADDRESS_NO_PORT sets the BIND_ADDRESS_NO_PORT inet bit in
do_ip_setsockopt(). __inet6_bind() reads that bit to skip get_port() at
bind time:

	if (snum || !(inet_test_bit(BIND_ADDRESS_NO_PORT, sk) ||
		      (flags & BIND_FORCE_ADDRESS_NO_PORT))) {

IP_LOCAL_PORT_RANGE sets inet->local_port_range. Shared v4/v6 code reads
it through inet_sk_get_local_port_range(), for example in
__inet_hash_connect(), inet_csk_find_open_port() and udp_lib_get_port().
SCTP and QUIC read it too.

Nothing in ipv6_sockglue.c sets either field. With these stubs, an
IPv6-only kernel has no way to set these per-socket knobs, and
setsockopt(fd6, IPPROTO_IP, IP_BIND_ADDRESS_NO_PORT, ...) returns
-ENOPROTOOPT.

The commit message says:

    IPv4 socket options are not supported without IPv4, including on
    AF_INET6 sockets, so ip_setsockopt() and ip_getsockopt() fail with
    -ENOPROTOOPT.

Is that accurate for these two options? Could the protocol-independent
subset of do_ip_setsockopt() and do_ip_getsockopt() stay built, or could
IPv6 equivalents be added?

The stubs are still unchanged at the end of the series, and the last
patch, "ipv4: make CONFIG_IPV4 boolean", makes CONFIG_IPV4=n selectable.

> +DECLARE_STATIC_KEY_FALSE(ip4_min_ttl);
> +int do_ip_setsockopt(struct sock *sk, int level, int optname, sockptr_t optval,
> +		     unsigned int optlen);
> +int do_ip_getsockopt(struct sock *sk, int level, int optname, sockopt_t *sopt);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
