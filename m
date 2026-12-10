Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867127;
	b=l4jVekThhrIsx7uBGMY4yrSYH85YpU22rm+5Fsn4MTKRqUVmLXJwpIdlmn7NJVaL+eSI
	 dvCmribGH2eiJ7tSZqt+IETk10SqvmSit7s30jIfsJenJp+ie4bi/Vfnt4WVFvcV0YAcd
	 h4Lu1YPv+IWmIr/UOdhA6Jlsxtj4/kze+gQq+AYuYYGvkpm8vq2uXpxtIg5kOdZCKKY8d
	 +MvwilU7f6NnxP86dZm3OX/B6C0Z3F3/BFF4PKyxWcVYSV5kEbWdDwBJejg/TbLGJv+rZ
	 2joO0XhXYOOsjmq7VZKWdXcovk1brh2H4K/kqOXJpRuTnt/bDhOrWcTYYbuIrTMrMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867127;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DPJjx8Qrildz5yGICx8qN2lazc1a/xxiGJPMou3rexw=;
	b=PUXq/sO0z0LBWmNLcxui66jnO1Heh6rByuKa6EUJssNbVy4sM/oaziklZK+5/a5ULzaa
	 FpKojed0CnMaNZ2lts7h/KU7kvlCjBPNM5p2pcmM8DPH92EbxkWQTgJ7sDGnJkS5vnEga
	 wrejvrJt15i7hijoqV0X5ncZDHC0CW6zqLl90cIyErA6x5EockTOBm6/asGHqiZ97XmBi
	 Uy18nt2zf+cvjOMjNvVYEz3APkun26h8xKthcnIiy0BayqOJTz6rzEGmwcZS7SH0E7jSU
	 1ihT5IMuAr/+ZZCfqXYufPgbZGmzsXl0zAPTE280G7uaef85dU0aiP2mOP1jGRnbk+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="QF7C/vFW";
	arc=none smtp.remote-ip=95.215.58.202
Received: from mta1.migadu.com (out-202.mta1.migadu.com [95.215.58.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B9D606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QF7C/vFW
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xmlnBL9Zwzu0VK2bsEJnOP5xxWGb0I0MYy0jCSoHOqE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796867124; v=1; x=1797471924;
 b=QF7C/vFWYL86d4M6zYF5NzmvnfhmU0LmH6HiL9EC2xj4YsSfV3BX0tNvBIqwZ1OO2PP8Lqn4
 sUxfocQuSg9rYwaViM5Jcm84S6dBVx1hqi1x3TPWLtst7eoY8LzEbVaILNcx2QOCvIq3QRC8ocl
 n7v7LkN7U/PhSzI9/PhZbF+U=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6318354513ad4296;
	Thu, 10 Dec 2026 01:45:22 +0000
X-Mizu-Trace-ID: 6318354513ad4296
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 09:45:09 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kselftest@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
Message-ID: <axoEJdSqM3DQEAMe@fedora>
References: <20261209072757.564319-1-yuyanghuang@google.com>
 <20261209072757.564319-2-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209072757.564319-2-yuyanghuang@google.com>

On Wed, Dec 09, 2026 at 04:27:56PM +0900, Yuyang Huang wrote:
> inet_dump_addr() and inet6_dump_addr() resume multi-part dumps from
> ctx->ifindex and ctx->ip_idx, the entry index on that device. If a
> round ends mid-device and that device is unregistered before the next
> recvmsg(), for_each_netdev_dump() moves to the next device. Because
> ctx->ip_idx is kept, the dump skips the first ip_idx entries of that
> unrelated device. If that device has ip_idx entries or fewer, the dump
> skips all of them.
> 
> This affects RTM_GETADDR and RTM_GETMULTICAST for IPv4 and IPv6, and
> IPv6 RTM_GETANYCAST. The dump is flagged with NLM_F_DUMP_INTR except
> for IPv6 RTM_GETMULTICAST and RTM_GETANYCAST, where the loss is silent.
> 
> When the loop reaches a device other than the one the dump stopped at,
> reset ctx->ip_idx. This mirrors dev_mc_dump() in commit ebff14be20c3
> ("net: add AF_PACKET multicast dumps").
> 
> Sashiko AI review found this pattern in the AF_PACKET multicast dump.
> Code inspection then found it here. Reproduced in virtme-ng: device A
> had 2000 IPv4 addresses. Deleting A after the first round of an
> RTM_GETADDR dump made the next device return 0 of 3 addresses. With
> IPv6 RTM_GETMULTICAST, it returned 0 of 2 groups without
> NLM_F_DUMP_INTR. With this patch, all entries are returned.
> 
> Link: https://lore.kernel.org/netdev/178901169340.219967.5720246601361596190@kernel.org/
> Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
> ---
>  net/ipv4/devinet.c  | 7 +++++++
>  net/ipv6/addrconf.c | 7 +++++++
>  2 files changed, 14 insertions(+)
> 
> diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
> index 1e9d988849c9..ab56ef5ee569 100644
> --- a/net/ipv4/devinet.c
> +++ b/net/ipv4/devinet.c
> @@ -1933,6 +1933,7 @@ static int inet_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
>  		int ip_idx;
>  	} *ctx = (void *)cb->ctx;
>  	struct in_device *in_dev;
> +	unsigned long s_ifindex;
>  	struct net_device *dev;
>  	int err = 0;
>  
> @@ -1960,7 +1961,13 @@ static int inet_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
>  
>  	cb->seq = inet_base_seq(tgt_net);
>  
> +	s_ifindex = ctx->ifindex;
>  	for_each_netdev_dump(tgt_net, dev, ctx->ifindex) {
> +		/* The device the dump stopped at is gone, do not
> +		 * skip entries of the next one.
> +		 */
> +		if (dev->ifindex != s_ifindex)
> +			ctx->ip_idx = 0;
>  		in_dev = __in_dev_get_rcu(dev);
>  		if (!in_dev)
>  			continue;
> diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
> index 0c4f0a0ad451..28870650f928 100644
> --- a/net/ipv6/addrconf.c
> +++ b/net/ipv6/addrconf.c
> @@ -5500,6 +5500,7 @@ static int inet6_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
>  		unsigned long ifindex;
>  		int ip_idx;
>  	} *ctx = (void *)cb->ctx;
> +	unsigned long s_ifindex;
>  	struct net_device *dev;
>  	struct inet6_dev *idev;
>  	int err = 0;
> @@ -5528,7 +5529,13 @@ static int inet6_dump_addr(struct sk_buff *skb, struct netlink_callback *cb,
>  	}
>  
>  	cb->seq = inet6_base_seq(tgt_net);
> +	s_ifindex = ctx->ifindex;
>  	for_each_netdev_dump(tgt_net, dev, ctx->ifindex) {
> +		/* The device the dump stopped at is gone, do not
> +		 * skip entries of the next one.
> +		 */
> +		if (dev->ifindex != s_ifindex)
> +			ctx->ip_idx = 0;
>  		idev = __in6_dev_get(dev);
>  		if (!idev)
>  			continue;
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
