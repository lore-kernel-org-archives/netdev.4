Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897630;
	b=5J94pEfrUGkJaGjvY61w6eZ3FR5hsO3//L15Ybly+en7XMk6Hf3nA+4liJ1rvtsNtuwX
	 oNakcTE/xOXnrdXxpt9EIKr8FTRwGN8YGArm1wwGdmLKOopFZVwuU0W2GC0dbXiLadatG
	 OAqAh1RIjIDAXPjFRRlor1e9rUkqtOMriNK5PKUaT923twuHgvAlykM3heFPiTuaXQuT7
	 B+BRY3akKEopgb3Di6jEq91Tdcet06r9USugbtGxbhBp9TIsKqu1m5SZbgzUpZ0BjYsR8
	 eJB50VbahPBP1xtj94jVZlvFEefQKDv0x6S9mxkdnK+j2NBPB8pYMI3bmGsuBVaEiTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897630;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xdij5b5WCRaATCv0RMfiuf+a/tNTlDrydwCIgLhFU6k=;
	b=XuKpOEiP359jkxNZ8OKlSM/voFm7XPoCFJBsaWD52HskwMQTZy/wPM5fMFiWZl4v7JM6
	 AN5g3Qg6EjNzdMhrjCQaWIWyK8zNFde6d/9KYedhyfER0t74MEWKq8RDZJX39kphCgFTR
	 QYf/EvwNkkgu+90bIKwp/PdYi3Av2sapup8bW9EncC7Dl7RcOCCeV7grtNVNaSXY42K1C
	 sIJgh2HMhI1liTnL4xpOXY4oE9/UmJQ71cgShJARgXWlk9G8zESym3PF5uttpZMPYSLRB
	 yARXLAdpDroRhVM9WbUWJP6bFuZjb2PzgUMSJY0R0xXtXxHbOHG91+0mOrmuCZBvQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYtR2zon;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F15606A684
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYtR2zon
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BED81F000DB;
	Tue, 22 Dec 2026 00:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897630;
	bh=xdij5b5WCRaATCv0RMfiuf+a/tNTlDrydwCIgLhFU6k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FYtR2zonPR3xDXsY5Wv5QDaabfQgjGiP4YVdcjZ1dxhuYu2SoubkC4F42B+CbQATI
	 JmIfQLhk3et/E7mEBBnE09qCaADdEm8rJAOVXn+yW/0rM6FgDrsUO7bMGiRYRsYNHU
	 QiTK12P7F0nLpB7v6h3YppZYZ3gCsmphyNv3Wjf9hzpRM2Dk13B4xhUoBSg9u9WSZ/
	 HUQHlTcIPWD7Gb/FNRF8G50EwvNGwt97MTMk1P2MrMmB6EU2ZNZcAuaiG10bTF+yhT
	 As2llKHtHDB4nRWGPhbbfNvSe4ve6HzR42E/Pu26/7gHYeCExmRscvY1ABNutJFoP+
	 5NFQ0TJ+pTIiQ==
Subject:
 Re: [PATCH net v2 1/2] ipv6: fix IPv6 route being linked to an IPv4 nexthop
From: netdev-bot+sashiko@kernel.org
To: jiayuan.chen@linux.dev
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kuniyu@google.com
Date: Tue, 22 Dec 2026 00:00:29 +0000
Message-ID: <179789762902.3133.13660402241759745840@kernel.org>
In-Reply-To: <20261220010018.162455-1-jiayuan.chen@linux.dev>
References: <20261220010018.162455-1-jiayuan.chen@linux.dev>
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

- [Low] The comment this patch adds to inet6_rtm_newroute()
  (net/ipv6/route.c, lines 5733-5736) gets the locking roles backwards…

--

ipv6: fix IPv6 route being linked to an IPv4 nexthop

RTM_NEWROUTE stopped holding RTNL, so a nexthop can be replaced with an
IPv4 one after the route has checked it but before the route is linked
into nh->f6i_list. This patch takes RTNL again in inet6_rtm_newroute()
when the route uses a nexthop id. Adding the route is then serialized
against replace_nexthop(). Routes without a nexthop id stay lockless.

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 795a449f57b82..2c6a06968be3b 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c

[ ... ]

> @@ -5725,8 +5726,19 @@ static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>  
>  	if (cfg.fc_mp)
>  		return ip6_route_multipath_add(&cfg, extack);
> -	else
> +
> +	if (!cfg.fc_nh_id)
>  		return ip6_route_add(&cfg, GFP_KERNEL, extack);
> +
> +	/* A nexthop can be replaced from IPv6 to IPv4 without RTNL. The
> +	 * replace side takes RTNL, so take it here too to not link an IPv6
> +	 * route to a nexthop that is becoming IPv4.
> +	 */

[Severity: Low]
This isn't a bug, but the first sentence of this comment seems to get the
locking backwards. Read literally, it says the nexthop replace runs
without RTNL, and the next sentence contradicts that.

Replace only runs through rtm_new_nexthop()->nexthop_add()->
insert_nexthop()->replace_nexthop(), and rtm_new_nexthop() always takes
the lock:

net/ipv4/nexthop.c:rtm_new_nexthop() {
    ...
	rtnl_net_lock(net);
    ...
}

The side that ran without RTNL after 169fd62799e8 was the IPv6 route add.
Could the comment say that instead?

The comment also only talks about a nexthop "becoming IPv4". This lock
also orders the route add against other replacements that
fib6_check_nexthop() rejects:

net/ipv4/nexthop.c:fib6_check_nexthop() {
    ...
		if (nhg->has_v4)
			goto no_v4_nh;
		is_fdb_nh = nhg->fdb_nh;
    ...
	if (is_fdb_nh) {
		NL_SET_ERR_MSG(extack, "Route cannot point to a fdb nexthop");
    ...
}

The replace side rechecks these only when routes are already linked:

net/ipv4/nexthop.c:fib6_check_nh_list() {
    ...
	if (list_empty(&old->f6i_list))
		return 0;
    ...
}

So a group replaced by one with has_v4 set has the same window. So does
a standalone nexthop replaced by an fdb nexthop, because
replace_nexthop_single() rejects an FDB status change only when
old->grp_list is non-empty.

This comment is the only in-code explanation for taking RTNL here again.
Would it help to describe the race as the route add racing with any
replacement that makes the nexthop invalid for IPv6, not only IPv4?

> +	rtnl_net_lock(net);
> +	err = ip6_route_add(&cfg, GFP_KERNEL, extack);
> +	rtnl_net_unlock(net);
> +
> +	return err;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220010018.162455-1-jiayuan.chen%40linux.dev
