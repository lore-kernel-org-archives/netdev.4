Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477881;
	b=k/u7tBE++Xmuvnoy0B+HzNg0vv5RnfS/NdrI6RBF7HL2fgRK1Oyn/oR79WwPoBfini8D
	 a+IB7RwwzQqUgczyHwjeKjhxYVDeGNwiWj4kbTbkeo5nTKcCIqkmfzhg03s3L/O3J1JH4
	 G8M4R3scztkZvik7VYYa5Kdt5G4/KtyGRdGViRE2w0Gpj6uuqRbo4ly+ig0dZJOxA8EzU
	 j8CYWgyD6R696kr37iguLA86I7wGb+MvMvuYYNlZJ6XcvNg57TnQTyPnwzazkyLvi4wpZ
	 mLN56WOxJNabzMxkw+A7QJONGbFTwy+lyFIzeSVkYblSKxiz6WnJQ4scOHLioiyy0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477881;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eBUtlyu7jsc8uIEuMoQCiTB0s3nxuUTbJ79RDg7L8z8=;
	b=uF+SF19WmtKIzy0cns8ZygNRbjNbpfz6jCQeYSKCZws3DzvGrz8QsJJaLBcIBI1CJI3M
	 gN7MWCE1pOSaLxKuFR6/+0ngE/xmj4DN7sVOM/7KjqZI0TtXELAAvfSFT770kHYXfwYWL
	 OnRqXkYXlayYsxIx0Qghz8Zbcm7s1GUU8pT2g6lDDq1ii62AvpBD0thPFo07GFmHv9fxb
	 5Aag6nVdj/tXiS7AAOmjHN24bGLYxX059zJMo7J4vDxRwV899uzMC6FRIpA1xeKOZRHtu
	 mrlh2EZ/wfOlfqb6ln20k2qvchxkH4xpvwf0X05Usla2PylyZalwtJM0dlscZHPaNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faol5INZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E810A606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faol5INZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056201F01564;
	Thu, 17 Dec 2026 03:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477880;
	bh=eBUtlyu7jsc8uIEuMoQCiTB0s3nxuUTbJ79RDg7L8z8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=faol5INZ5xdVkpYCbbb91xAp3eJVUQ74v7s+mdq3y+DPBOSlM8v4CxMHcBxEGseHe
	 +bKHGnyx56IK19wmOvGd7EESCCEgYRuh8RuBBnBW0HACs0Xsy1KwUwBPPb7qcaO0KL
	 L2X18qVJKdvDt+9U1JPolpGpjyrv2RZ/y79CXh09YmwQodU1reRGDXVpG8tlQc4oWM
	 x7PEMN/yJ4ZvX/siqvIOvPCX4p/YKX6zGyGpBDrJE5xloHEeV1r4zIINFn0kU+wfhN
	 ysl93wpqVzT4Daz+rFIoT+taXKzaGuyZrLosKy4+nm2VTCuj4o3mfxBB2itLIofDXa
	 PQZqMyLW1ZaDQ==
Subject: Re: [PATCH net-next v5 07/16] ipv4: icmp: split IPv4 specific logic
 into icmp_ipv4.c
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:39 +0000
Message-ID: <179747787956.3147.10889021218500465239@kernel.org>
In-Reply-To: <20261213142444.4623-8-fmancera@suse.de>
References: <20261213142444.4623-8-fmancera@suse.de>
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

- [Low] The commit message describes a pure move of the IPv4 ICMP
  functions into the new net/ipv4/icmp_ipv4.c plus a Makefile update.

--

ipv4: icmp: split IPv4 specific logic into icmp_ipv4.c

This commit moves the IPv4-specific ICMP code (the send and receive paths,
the icmp_pointers table and the per-cpu control sockets) from
net/ipv4/icmp.c into a new net/ipv4/icmp_ipv4.c. The new file is built only
with CONFIG_IPV4, and the shared helpers stay in icmp.c. icmp_init() now
calls a new icmp_init_ipv4() to create the per-cpu sockets.

> diff --git a/net/ipv4/icmp.c b/net/ipv4/icmp.c
> index 02cf9d9c11e24..5e8dcf71d135f 100644
> --- a/net/ipv4/icmp.c
> +++ b/net/ipv4/icmp.c

[ ... ]

> @@ -1370,7 +226,8 @@ bool icmp_build_probe(struct sk_buff *skb, struct icmphdr *icmphdr)
>  			goto send_mal_query;
>  		switch (ntohs(iio->ident.addr.ctype3_hdr.afi)) {
>  		case ICMP_AFI_IP:
> -			if (iio->ident.addr.ctype3_hdr.addrlen != sizeof(struct in_addr))
> +			if (!IS_ENABLED(CONFIG_IPV4) ||
> +			    iio->ident.addr.ctype3_hdr.addrlen != sizeof(struct in_addr))
>  				goto send_mal_query;
>  			dev = ip_dev_find(net, iio->ident.addr.ip_addr.ipv4_addr);
>  			break;

[ ... ]

> @@ -1772,28 +366,11 @@ static struct pernet_operations __net_initdata icmp_sk_ops = {
>  
>  int __init icmp_init(void)
>  {
> -	int err, i;
> -
> -	for_each_possible_cpu(i) {
> -		struct sock *sk;
> +	if (IS_ENABLED(CONFIG_IPV4)) {
> +		int err = icmp_init_ipv4();
>  
> -		err = inet_ctl_sock_create(&sk, PF_INET,
> -					   SOCK_RAW, IPPROTO_ICMP, &init_net);
> -		if (err < 0)
> +		if (err)
>  			return err;

[ ... ]

>  	}
>  	return register_pernet_subsys(&icmp_sk_ops);
>  }
> diff --git a/net/ipv4/icmp_ipv4.c b/net/ipv4/icmp_ipv4.c
> new file mode 100644
> index 0000000000000..347407488f9dd
> --- /dev/null
> +++ b/net/ipv4/icmp_ipv4.c
> @@ -0,0 +1,1463 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later

[ ... ]

> +#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt

[Severity: Low]
Does this change the prefix on the log messages that were moved?

For a built-in object, KBUILD_MODNAME is the object's basename. Here that
is now "icmp_ipv4" instead of "icmp". So the moved messages now start with
"icmp_ipv4: " instead of "icmp: ":

  icmp_route_lookup():
    net_warn_ratelimited("detected local route for %pI4 during ICMP sending, ...")

  icmp_unreach():
    net_dbg_ratelimited("%pI4: fragmentation needed and DF set\n", ...)
    net_dbg_ratelimited("%pI4: Source Route Failed\n", ...)
    net_warn_ratelimited("%pI4 sent an invalid ICMP type %u, code %u error to a broadcast: ...")

The dynamic debug module name for the debug sites also changes to
icmp_ipv4. Log monitoring that matches the old prefix would stop matching.

The similar udp_ipv4.c split hard-codes its prefix:

  #define pr_fmt(fmt) "UDP: " fmt

Would using #define pr_fmt(fmt) "icmp: " fmt here keep the current output?

Separately, the commit message says:

  "This patch creates icmp_ipv4.c and move all the functions for packet
  processing, error handling, and other from icmp.c to a new file."

The patch also makes two changes that are not moves. These are the
icmp_build_probe() and icmp_init() hunks above.

icmp_build_probe() stays in icmp.c and is shared with icmpv6_echo_reply().
It gains a new !IS_ENABLED(CONFIG_IPV4) check in the ICMP_AFI_IP case. With
IPv4 disabled, an RFC 8335 PROBE that identifies the interface by an IPv4
address now gets an ICMP_EXT_CODE_MAL_QUERY reply.

icmp_init() is also restructured. It now calls the new icmp_init_ipv4(),
declared in include/net/icmp.h, only when IS_ENABLED(CONFIG_IPV4).

Could the commit message mention these two changes as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
