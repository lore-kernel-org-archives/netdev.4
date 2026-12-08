Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742824;
	b=t0yWz2PTikBB/jBvCrSwPQFVEL1hT4jP6tGbxJOzAia/ZDCDLRSbJBry4KfhdSkScFsJ
	 IqPxH0jXMjjE2D//OH0Ks7owsZyW13WKnB8nAou0a8QkpotLK0NPe96xGWLe32ElQK3vI
	 pH0s2Jp22OBkbk99OMSVclQa2sbAVQaougCu/+oBuuzgMQHsUM6XlTZySvTNy1akHD/Gm
	 a8sua1rulxvxflPzLU22hVNxBR4WX9fR6Bcy95WZRXCvUqb2kdkK2/Zv546RzqxxM3cvY
	 BhEcvS8NXCutJizKpUM3KInR7n0LtThaLkPMZpGkardd20moLhDV30xPWNQeffKfbdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/NAG5ID6dW7S3WeOeBguY9AQVYxtZbGyrpwRGw5dpUk=;
	b=XtiKK+z4qJwAmyazOCKKhkcmk31MOsu88WlvIvSFZ2JdF7+cjxRKQbhMiERxKhEpuHAU
	 v1YifQIaqaVgnxwCMzNZLiqWIFppVCOVNBYYRp/8YnfiuYDmJnhUFbI2w4SUq+3KbmlqM
	 arbDzbu7wE2svlMbF2m6xhvwsKI366prJ9a6gzHOXlJAm8tsuV2F+2ZJdGaQvp8jbG1Lw
	 otjCFCqq/uKhzlgN98xbDn0xFYMhXDASbywy7R+9cLZoGqWHBVLx0U/TZZcQrOCC0/QgC
	 3Zjlkd0UBImSHvfinPH+1dTVtOU3vc3PEPngdmTECrOgUBOGKklOk7x3ZtYpd4X22DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bi7SyBw8;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CFD606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bi7SyBw8
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso44979615ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796742824; x=1797347624; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/NAG5ID6dW7S3WeOeBguY9AQVYxtZbGyrpwRGw5dpUk=;
        b=bi7SyBw8SxeHG6vUaA87ZTKwGrFA2Jldj8/RwQeQxdF4oZeJqN26iZhDcjjYs4jnPe
         /wuY70FTpVYPYx/VHcnORAkEB0Kur+OSmhc+qNEy+RJ8V0Cr9/eEuclytsErmXqGizls
         czo8Qk6N5wSGCIXBOp1EdDwEvp6MkQD/zHx7KDTEZorGjkT08k+ls2TU7Gh/g97BrdIR
         d5U2RzPq2hW1mivOO0VzvnfICQMa4UKaX10SG74yF3nPhP+ebhrRBWwO8EJ/b+NjJ0CX
         vbIKAkoltYrVNgJIheF7AeQHIfXOjDL1TxXLTyMhNn+H8WQIfY29fsAK7xKQ4El5v1vW
         ugSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742824; x=1797347624;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/NAG5ID6dW7S3WeOeBguY9AQVYxtZbGyrpwRGw5dpUk=;
        b=KOvPpXSzIPS0Wx3Ec0Fgc5M1XI5xhv4LreQzUEd5lz9HBmU0P3BOl+aX1ftwd9BT7J
         C/BSgH7H6QbYiFFqzq25ODqUr2md84QUhtmmMxQBAkkxpm0WQpnygDCpqmX+vqCix4S2
         A6kz3FfIqsRQ+SeM2nM29y5vuhddLYYDFnMc60IMOchDFhI0j5su6WOIRx3VumPWpzJF
         tCdtoQDtElQXfephYpCzg7JSiRIFkYMYjYcSdD+Q9Sc5rFMTDp9yIn5m3WFV9Uuu3VQl
         zqUa84Whl56TaC2GtD4JqSs1ZHAg6gIAG6QqyhOuH161F8brQtOUAwxjD5fiqAjFdEHH
         V0TA==
X-Forwarded-Encrypted: i=1; AL+hErEvaTSXuCvgFiQLRaoCU+fA/yyON1cBgNQsvnM1tAH3GD3ZJ4GlauQfCov67wmEHb5znJI7b1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZBfZoc+7Jpn+uya5KpvQRi3GbhJVnjnWx1AlE+2rBJfEl7/ZX
	e4bVCenSc8ZHRJ7Dv6cNNsNcvHlLuliZNllDK7RzIIiVLniMgHlm0TWkJaih9C31bcrB0H1hiFc
	3cxDV1g==
X-Received: from plai11.prod.google.com ([2002:a17:902:c94b:b0:2f0:45bd:49d9])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:22c5:b0:2f1:2fce:ff4f
 with SMTP id d9443c01a7336-2f1ba12cf29mr145162145ad.16.1796742823593; Tue, 08
 Dec 2026 07:13:43 -0800 (PST)
Date: Wed, 9 Dec 2026 00:13:43 +0900
In-Reply-To: <20261130160424.2650506-1-dmnk@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130160424.2650506-1-dmnk@google.com>
Message-ID: <axgeavkZtJSPQNHH@google.com>
Subject: Re: [PATCH net v3] inet: reject multicast and broadcast bind
 addresses on SOCK_STREAM
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Dominik Maier <dmnk@google.com>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Simon Horman <horms@kernel.org>, 
	Joanne Koong <joannelkoong@gmail.com>, netdev@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="us-ascii"

On Mon, 30 Nov 2026 17:04:24 +0100, Dominik Maier wrote:
> Binding a TCP socket to an IPv4 multicast or broadcast address lets a
> later connect() land on another user's bound unicast port without a
> conflict check.
> 
> Stream bind accepts multicast and broadcast addresses while clearing the
> stored source address, so bind conflict checks see only the receive
> address. When connect() later picks a real unicast source address, it
> moves the socket into that unicast port bucket without rechecking bind
> conflicts.

Why not do that in __inet_bhash2_update_saddr() ?


> 
> Reject multicast, limited broadcast, and FIB-confirmed subnet broadcast
> addresses on SOCK_STREAM with -EINVAL, and never clear the bound source
> address on SOCK_STREAM when a missing FIB table falls back to broadcast.
> 
> Fixes: 28044fc1d495 ("net: Add a bhash2 table hashed by port and address")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dominik Maier <dmnk@google.com>
> ---
> v3:
> - Never clear inet->inet_saddr on SOCK_STREAM so neither the
>   missing-FIB-table RTN_BROADCAST fallback nor a FIB broadcast-route
>   removal race can leave a SOCK_STREAM socket with inet_rcv_saddr != 0
>   and inet_saddr == 0 (Sashiko).
> - Drop the __inet6_bind() IPV6_ADDR_MAPPED hunk, which never cleared
>   inet_saddr (Sashiko).
> - v2: https://lore.kernel.org/netdev/20261124180601.71719-1-dmnk@google.com/
> - v1: https://lore.kernel.org/netdev/20261119192152.2643304-1-dmnk@google.com/
> 
> Found with an AI-assisted code review tool (ARTIST) and verified in
> QEMU/KVM across multicast, broadcast, fresh netns with lo down, empty
> VRF tables, and IP_FREEBIND.
>  include/net/route.h     |  2 ++
>  net/ipv4/af_inet.c      |  9 ++++++++-
>  net/ipv4/fib_frontend.c | 24 ++++++++++++++++++++++++
>  3 files changed, 34 insertions(+), 1 deletion(-)
> 
> diff --git a/include/net/route.h b/include/net/route.h
> index 3fccd31eb74d..4fddeb902c5f 100644
> --- a/include/net/route.h
> +++ b/include/net/route.h
> @@ -263,6 +263,8 @@ unsigned int inet_dev_addr_type(struct net *net, const struct net_device *dev,
>  unsigned int inet_addr_type_dev_table(struct net *net,
>  				      const struct net_device *dev,
>  				      __be32 addr);
> +bool inet_addr_is_mcast_or_bcast(struct net *net, u32 tb_id, __be32 addr,
> +				 unsigned int addr_type);
>  void ip_rt_multicast_event(struct in_device *);
>  int ip_rt_ioctl(struct net *, unsigned int cmd, struct rtentry *rt);
>  void ip_rt_get_source(u8 *src, struct sk_buff *skb, struct rtable *rt);
> diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
> index 5d03a9149b40..020924100d9c 100644
> --- a/net/ipv4/af_inet.c
> +++ b/net/ipv4/af_inet.c
> @@ -500,6 +500,12 @@ int __inet_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len,
>  	tb_id = l3mdev_fib_table_by_index(net, sk->sk_bound_dev_if) ? : tb_id;
>  	chk_addr_ret = inet_addr_type_table(net, addr->sin_addr.s_addr, tb_id);
>  
> +	err = -EINVAL;
> +	if (sk->sk_type == SOCK_STREAM &&
> +	    inet_addr_is_mcast_or_bcast(net, tb_id, addr->sin_addr.s_addr,
> +					chk_addr_ret))
> +		goto out;
> +
>  	/* Not specified by any standard per-se, however it breaks too
>  	 * many applications when removed.  It is unfortunate since
>  	 * allowing applications to make a non-local bind solves
> @@ -535,7 +541,8 @@ int __inet_bind(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len,
>  		goto out_release_sock;
>  
>  	inet->inet_rcv_saddr = inet->inet_saddr = addr->sin_addr.s_addr;
> -	if (chk_addr_ret == RTN_MULTICAST || chk_addr_ret == RTN_BROADCAST)
> +	if (sk->sk_type != SOCK_STREAM &&
> +	    (chk_addr_ret == RTN_MULTICAST || chk_addr_ret == RTN_BROADCAST))
>  		inet->inet_saddr = 0;  /* Use device */
>  
>  	/* Make sure we are allowed to bind here. */
> diff --git a/net/ipv4/fib_frontend.c b/net/ipv4/fib_frontend.c
> index 8c123b111b3d..10edb607d99d 100644
> --- a/net/ipv4/fib_frontend.c
> +++ b/net/ipv4/fib_frontend.c
> @@ -289,6 +289,30 @@ unsigned int inet_addr_type_dev_table(struct net *net,
>  }
>  EXPORT_SYMBOL(inet_addr_type_dev_table);
>  
> +bool inet_addr_is_mcast_or_bcast(struct net *net, u32 tb_id, __be32 addr,
> +				 unsigned int addr_type)
> +{
> +	struct flowi4 fl4 = { .daddr = addr };
> +	struct fib_result res;
> +	bool is_bcast = false;
> +	struct fib_table *tb;
> +
> +	if (addr == htonl(INADDR_ANY))
> +		return false;
> +	if (addr_type == RTN_MULTICAST || ipv4_is_lbcast(addr))
> +		return true;
> +	if (addr_type != RTN_BROADCAST)
> +		return false;
> +
> +	rcu_read_lock();
> +	tb = fib_get_table(net, tb_id);
> +	if (tb && !fib_table_lookup(tb, &fl4, &res, FIB_LOOKUP_NOREF))
> +		is_bcast = res.type == RTN_BROADCAST;
> +	rcu_read_unlock();
> +	return is_bcast;
> +}
> +EXPORT_SYMBOL(inet_addr_is_mcast_or_bcast);
> +
>  __be32 fib_compute_spec_dst(struct sk_buff *skb)
>  {
>  	struct net_device *dev = skb->dev;
> 
> base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 
