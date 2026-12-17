Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477879;
	b=0sC7JuzbtKZVZs453EWAPsOdv//sM93WtYa8lNCJdeITMjcZk4JKEgWn9KCRdqBAY6Nz
	 7Xmc9FS8LmKUUbLgo59FsVgQPeFlFgtD+fvc1ytHjojavPMbeRIQlZCwmikpYVlwPZPRi
	 WrbBN+qtHlSsxiosZP9sC9WEZKLFYfCZgzyaqYuyj5DldC9evCTu8p3AGKEc/f0l3at1j
	 tMJzfIHsY5pFbsx5D21zug2I0ytqu68P0HCXLpVEOLtR6mSZHTWhi33OCJ9dZHkOHYmWu
	 Pdplvxp8UHfvP69pvXNaZaLaIEa9s59gC4GWbeA0EYsvceaPV2UERkXFMhKl2QMPH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477879;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G5vqSebmMp6NA2hNV+hAWfk+IK8+HjWWvw7RmPF+LUE=;
	b=T8vWr+M1zpFbMosFDvf/84OUQZNdLlysKuJ+NSv1l01Ya+QKAHFWSgFGWZ28izCrfRSR
	 FyPiidS0NgfuXa19BM/Mq4qk9Yb9XLgambYpZqpIifYD/djIZ0fcIrD084Fr97gzoEzPZ
	 J8aNZnwpKEYZnp+i/RJ0gjQZHvIS7/vbB/2qFcvLooWa4o3iqvn9mwxz+6VUjqvVzM3kt
	 5KP0Oq6gpwWByCWTTR2hVX/0xrMJRIX06iQOVcwVGzNQc9yO1367avN/e7w4mdBFYvQPY
	 KWWQO/Sm/mS4F17Pr6TbZ3521anQ23PjRpvs97z5jCyBTV8vlgdkBhIi3Re+3tuNzDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8uXVAPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEF0606A33A
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8uXVAPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06041F00936;
	Thu, 17 Dec 2026 03:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477879;
	bh=G5vqSebmMp6NA2hNV+hAWfk+IK8+HjWWvw7RmPF+LUE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G8uXVAPACbrHX9C33mKadQTkY/vjgK4vT4PkVa4EV03M9retox9dgEtUrLpE/x/cw
	 ZDwSXfISsQbdrwyKaMTpLZyNJCMCWpV2gUqFjjysCVQ3fnmYkEkVIAy53f0P+Hw2zH
	 arImQ3ZkKJrUqPuEyoZBhJqNvMJ3e63/HLtfAZkkFmY7hpfO4JOX1HDI26BjJaGipg
	 rZApwvbvnTg1aCN6+I+Mjkp7bgujeV2mcl6+AWxlqRO1QKhif+K/RV0OM2wC/JdhDy
	 CZyMckAgalKn6H7R9AUf91YeZCgP6UurrURCCpmhRHbQRebPiaoNEMzH2lFYpSLxH3
	 XQHO9H+3cDCgg==
Subject: Re: [PATCH net-next v5 06/16] ipv4: udp: split IPv4 specific logic
 into udp_ipv4.c
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:38 +0000
Message-ID: <179747787834.3147.5227723862349312077@kernel.org>
In-Reply-To: <20261213142444.4623-7-fmancera@suse.de>
References: <20261213142444.4623-7-fmancera@suse.de>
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

- [Medium] ipv6: udp: missing CONFIG_IPV4 guard in udpv6_pre_connect()
- [Low] The commit message for "ipv4: udp: split IPv4 specific logic into
  udp_ipv4.c" says only that functions move from net/ipv4/udp.c to a new…

--

ipv4: udp: split IPv4 specific logic into udp_ipv4.c

This patch moves the IPv4 specific UDP code (lookup, input/output,
multicast, ICMP error handling and the AF_INET udp_prot) from
net/ipv4/udp.c into a new net/ipv4/udp_ipv4.c. The new file is only built
when CONFIG_IPV4 is enabled. The patch also adds CONFIG_IPV4 guards in
net/ipv6/udp.c, net/ipv4/udp_bpf.c, net/ipv4/af_inet.c and
include/net/udp.h.

> This patch creates udp_ipv4.c and move all the functions for packet
> matching, input/output processing, multicast and the AF_INET udp_prot
> from udp.c to the new file. The Makefile is updated to compile
> udp_ipv4.c only when CONFIG_IPV4 is enabled.

[Severity: Low]

This isn't a bug, but should the commit message also describe what
changes when CONFIG_IPV4 is disabled? The patch does more than move code
and update the Makefile, and the message mentions none of the following.

In net/ipv6/udp.c, udp6_hash4() no longer calls udp4_hash4() for a
v4-mapped sk_v6_rcv_saddr. It falls through to the IPv6 hash4 path
instead.

Also in net/ipv6/udp.c:

- udpv6_sendmsg() now returns -ENETUNREACH for AF_INET or v4-mapped
  destinations.
- udpv6_sendmsg() returns -EAFNOSUPPORT when up->pending is AF_INET.
- udp_v6_push_pending_frames() returns -EAFNOSUPPORT in that same case.

In net/ipv4/udp_bpf.c, sk_udp_recvmsg() gains an -EAFNOSUPPORT return,
and udp_bpf_v4_build_proto() skips rebuilding the IPv4 protos.

In net/ipv4/af_inet.c, inet_sendmsg() and inet_recvmsg() switch from
INDIRECT_CALL_2 to INDIRECT_CALL_1.

In include/net/udp.h, the new static inline stubs for __udp4_lib_lookup()
and udp4_lib_lookup_skb() return NULL. Every caller, including the GRO,
ICMP error, diag and BPF lookups, will then find no socket.

The sibling patch "tcp: move protocol agnostic TCP functions out of
tcp_ipv4.c" documents its equivalent tcp_ipv6.c errno policy and the
tcp_bpf_v4_build_proto() change. Could this patch do the same?

CONFIG_IPV4 is still def_bool y at this point in the series, so users
will only see these errno choices after "ipv4: make CONFIG_IPV4 boolean"
lands.

Separately, the code moved into net/ipv4/udp_ipv4.c is not byte-identical
to what was removed from net/ipv4/udp.c. For example, in udp_sendmsg(),
net/ipv4/udp.c had:

	saddr = ipc.addr;
	ipc.addr = faddr = daddr;
	...
	saddr = fl4->saddr;
	if (!ipc.addr)
		daddr = ipc.addr = fl4->daddr;

while net/ipv4/udp_ipv4.c now has:

	saddr = ipc.addr;
	ipc.addr = daddr;
	faddr = daddr;
	...
	saddr = fl4->saddr;
	if (!ipc.addr) {
		daddr = fl4->daddr;
		ipc.addr = fl4->daddr;
	}

There are other differences as well:

- udp_err() gets braces on its else branches.
- The kdoc and comments are reflowed.
- Spacing changes around uh+1, MSG_CONFIRM, MSG_PROBE and
  RTCF_BROADCAST|RTCF_MULTICAST.
- The indentation in udp_queue_rcv_one_skb() is fixed.
- Functions are reordered.

These rewrites look semantically equivalent. Because they are mixed into
the move, the move can't be checked mechanically, for example with git
diff --color-moved. Would it make sense to keep the move pure and do the
cleanups in a separate patch?

[ ... ]

> diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
> --- a/net/ipv6/udp.c
> +++ b/net/ipv6/udp.c
> @@ -1534,7 +1536,7 @@ int udpv6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  			msg->msg_name = &sin;
>  			msg->msg_namelen = sizeof(sin);
>  do_udp_sendmsg:
> -			err = ipv6_only_sock(sk) ?
> +			err = (!IS_ENABLED(CONFIG_IPV4) || ipv6_only_sock(sk)) ?
>  				-ENETUNREACH : udp_sendmsg(sk, msg, len);
>  			msg->msg_name = sin6;
>  			msg->msg_namelen = addr_len;

[Severity: Medium]
This patch adds guards to udp6_hash4(), udp_v6_push_pending_frames()
and udpv6_sendmsg(), but udpv6_pre_connect() in net/ipv6/udp.c is not
guarded. Its AF_INET branch still checks only ipv6_only_sock(sk) before
calling udp_pre_connect(). The comment there says the checks are
replicated from __ip6_datagram_connect(), which earlier in the series
was changed to reject AF_INET with -EAFNOSUPPORT when
!IS_ENABLED(CONFIG_IPV4).

inet_dgram_connect() calls prot->pre_connect() whenever
BPF_CGROUP_PRE_CONNECT_ENABLED(sk) is true. That is the case when
either CGROUP_INET4_CONNECT or CGROUP_INET6_CONNECT has a program
attached. On a CONFIG_IPV4=n kernel with a connect program attached,
connect() on an AF_INET6 UDP socket with an AF_INET sockaddr therefore
reaches udp_pre_connect():

- If addr_len < sizeof(struct sockaddr_in), it returns -EINVAL. Without
  a BPF program attached, __ip6_datagram_connect() would return
  -EAFNOSUPPORT.
- With a full sockaddr_in, it calls
  BPF_CGROUP_RUN_PROG_INET4_CONNECT_LOCK(). Any attached INET4 connect
  program then runs on a kernel without IPv4, and its verdict (for
  example -EPERM) is what userspace sees. __ip6_datagram_connect()
  would reject the address anyway.

The errno returned to userspace then depends on whether a cgroup BPF
program is attached. Should the AF_INET branch of udpv6_pre_connect()
use the same (!IS_ENABLED(CONFIG_IPV4) || ipv6_only_sock(sk)) test as
__ip6_datagram_connect() and udpv6_sendmsg()?

With that change, udp_pre_connect() would have only IPv4 callers.
Could it then move into net/ipv4/udp_ipv4.c next to udp_connect() and
udp_prot, instead of staying in the generic net/ipv4/udp.c?

CONFIG_IPV4 is still def_bool y at this point in the series, so this
path is only reachable once "ipv4: make CONFIG_IPV4 boolean" lands.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
