Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477876;
	b=uXJA3d1EVT8LLgyFS9RSJ3eCQUBxqPMOc0TespvMB27lcGqcZkRgDAo8sJBL9jv7dpRs
	 WzqNLaQQWmo2axsks2w9znGRE9xl2f309+iLm85OwPQ0b5XOvj/SyZVbrKKygcnJ0hAHi
	 kjMoMGe5BV6QQRXIcVlSofMLsxE34kscHXg0rMtMrWa1ovCID4VugWY5FZa7Irbrh8YVe
	 sH/QOw5HqqfHm5b2r3jfnP0sD5UicyyoU4p+PaM2Bz6h3uNavP69QY0xIAHrgBNc9BqFe
	 +QvWU7Wi7U14cncYsbxgkwtHsTcepUg9kLHHZbLNGCWjjWg5SXwZCeLITCn0JsezB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477876;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wC2qrcTOQRgzWT3j01zTi5F02albxenz9MetEMv5+WM=;
	b=ugdvSDEv1EyBwT9phVwhotjochgknKKfmsxO2Dnbwa7LeWgQqW6Eo3eB8FHL7l1LATX6
	 BhCfpQ1Zjv9nVgQIRY6j+oikLYgIA+XZlPdm/SGEDK/ZFZdHe4jzM3+iLlEHQ1RMiCoOZ
	 ZtTXYrsYNRMo8QoRPiSEWP77cLLaUhgQbqXQRLOob2hn37RoEmudA7owtURfLZRoh2qDZ
	 wKVGsOvoAi3R4pr+TXBGoPbBhGJ5Ox7xnOjfkA4zEUtyhhsduMQ2SoPKpTaymxEw+KCs2
	 WcD+tciUCLeUELtLUBh4dSYmFaZIvAPbvIcGsVlbzAM0WXJ7wJQZqxnYAxZ+7UMXWIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyIbhBMg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F489606A339
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyIbhBMg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4970F1F00936;
	Thu, 17 Dec 2026 03:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477875;
	bh=wC2qrcTOQRgzWT3j01zTi5F02albxenz9MetEMv5+WM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hyIbhBMgsZxJIDyDb/p/Um29Vx80iw8W1SIyzsUgtYQhTxxYgqo3S/DdarDvMZ1HE
	 5HiaHlqVQSOIMz+WRGgHtq7N7bpzDsdWFfFJddPWvuFLActTxQ6qutHufWO+z9J1/W
	 sbkx4cROfnPuI1N2c+bpfHvNfzBl2Fax1DBMK8fJd/cqHTsBkHA4HamcoOpgtHmCLE
	 pwYUR8yYo32M1us3mNYBSdKTo3Z1HkuIkBHStas/A4cth+xPxvGbTvh6XL3D8eRwsm
	 KDAbe9mvtq4TwQWI/TaqV/qta+DRHqWj4BkecUlofypfYShI8dBQz3FJRxPOqrg8Dt
	 9xeudbcu/jQPA==
Subject: Re: [PATCH net-next v5 03/16] net: inet: relocate ip_generic_getfrag
 and guard IPv4 socket logic
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:34 +0000
Message-ID: <179747787488.3147.17792867829743575720@kernel.org>
In-Reply-To: <20261213142444.4623-4-fmancera@suse.de>
References: <20261213142444.4623-4-fmancera@suse.de>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: inet_ioctl() returns -EOPNOTSUPP breaking AF_PACKET
  SIOCSIFFLAGS
- [Medium] net: ipv6: __inet6_bind() returns -EADDRNOTAVAIL instead of
  -EINVAL for V6ONLY
- [Medium] net: ipv6: udpv6_pre_connect() misses !IS_ENABLED(CONFIG_IPV4)
  guard

--

> diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
> --- a/net/ipv4/af_inet.c
> +++ b/net/ipv4/af_inet.c
> @@ -971,6 +1005,9 @@ int inet_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
>  	struct ifreq ifr;
>  	struct rtentry rt;
>  
> +	if (!IS_ENABLED(CONFIG_IPV4))
> +		return -EOPNOTSUPP;
> +
>  	switch (cmd) {
>  	case SIOCADDRT:
>  	case SIOCDELRT:

[Severity: Medium]
With CONFIG_IPV4=n no PF_INET socket can exist, but inet_ioctl() is
still reachable. packet_ioctl() in net/packet/af_packet.c forwards
SIOCSIFFLAGS, along with the address, ARP and route ioctls, to
inet_dgram_ops.ioctl. It does that under #ifdef CONFIG_INET, and
CONFIG_INET stays enabled on an IPv6-only build.

sock_do_ioctl() only falls back to dev_ioctl() when ops->ioctl()
returns -ENOIOCTLCMD. Because this returns -EOPNOTSUPP instead,
ioctl(packet_fd, SIOCSIFFLAGS, ...) now fails rather than reaching
dev_ifsioc() -> dev_change_flags(). That fallback is what happens
today with CONFIG_INET=n, and devinet_ioctl() covers the IPv4-enabled
case. Tools that change link flags through a packet socket would
stop working on IPv6-only kernels.

Would returning -ENOIOCTLCMD here work for you? The IPv4-only
commands would then end up rejected by dev_ioctl() much as they are
for inet6_ioctl(). Or would you rather guard the delegation in
packet_ioctl() with CONFIG_IPV4?

[ ... ]

> diff --git a/net/ipv6/af_inet6.c b/net/ipv6/af_inet6.c
> --- a/net/ipv6/af_inet6.c
> +++ b/net/ipv6/af_inet6.c
> @@ -302,6 +302,11 @@ int __inet6_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len,
>  		struct net_device *dev = NULL;
>  		int chk_addr_ret;
>  
> +		if (!IS_ENABLED(CONFIG_IPV4)) {
> +			err = -EADDRNOTAVAIL;
> +			goto out;
> +		}
> +
>  		/* Binding to v4-mapped address on a v6-only socket
>  		 * makes no sense
>  		 */

[Severity: Medium]
On a CONFIG_IPV4=n kernel this check runs before the ipv6_only_sock()
test just below it. Binding an IPV6_V6ONLY socket to a v4-mapped
address therefore returns -EADDRNOTAVAIL instead of the -EINVAL it
has always returned. That is a user-visible errno change, and it hits
exactly the sockets that never wanted IPv4 in the first place.

Could the IS_ENABLED(CONFIG_IPV4) check move after the
ipv6_only_sock() test? Dual-stack sockets would still get
-EADDRNOTAVAIL, and the inet_addr_type_dev_table() lookup below
would still be compiled out. __ip6_datagram_connect() in this same
patch keeps the existing ipv6_only_sock() errno, so the change would
also make the bind and connect paths consistent.

[ ... ]

> diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
> --- a/net/ipv6/datagram.c
> +++ b/net/ipv6/datagram.c
> @@ -154,7 +154,7 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
>  	int			err;
>  
>  	if (usin->sin6_family == AF_INET) {
> -		if (ipv6_only_sock(sk))
> +		if (!IS_ENABLED(CONFIG_IPV4) || ipv6_only_sock(sk))
>  			return -EAFNOSUPPORT;
>  		err = __ip4_datagram_connect(sk, uaddr, addr_len);
>  		goto ipv4_connected;

[Severity: Medium]
udpv6_pre_connect() in net/ipv6/udp.c has its own copy of this
AF_INET check before it calls udp_pre_connect(). That copy is not
updated here and still only tests ipv6_only_sock(sk).

When a cgroup connect program is attached, inet_dgram_connect() calls
prot->pre_connect() before inet_autobind() and prot->connect(). With
CONFIG_IPV4=n, an AF_INET connect() on a dual-stack UDPv6 socket
therefore runs udp_pre_connect() and the CGROUP_INET4_CONNECT hooks.
It can return -EINVAL for a short addr_len instead of -EAFNOSUPPORT.
If the program lets it through, the socket is autobound to an
ephemeral port before __ip6_datagram_connect() finally rejects the
connect.

Should udpv6_pre_connect() get the same !IS_ENABLED(CONFIG_IPV4)
test, either in this patch or elsewhere in the series?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
