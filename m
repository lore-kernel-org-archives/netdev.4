Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476263;
	b=SsEpF4p5iokP0YlGGYxkZXaftBr45/bu0TdUyk2gvqWMM25vRsQagWmRPhWxk7fyzF7G
	 oWTfBXs+YLlgvg1TlrIXkAF7ycwNzknWkABHmuKL1ku2yuj65pxZimXNtRvBOX7MoCqL8
	 iIXYVQix+0kDy5Ok29e8tZE+H3eyhaVukz9ovReRVEc5OT+SFfwtUTEjGJEBwDcMZNVkD
	 Q9WFImwLz+3Jh8iYu7dmARpZtAOcG/LJj+r3zzlN8ow8uBbfV4I/lf9Bnhn5FJ66dcEa5
	 j+zjwHwwQ/FdZIMKb8YTOlGkDphCUQwS+Fl/O8LE8r/wNnXzFUHhcvm/jhN8/vdXCSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476263;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KiwiT7ReXFC7A+4YTX/y8j/hwFTx5BQoZv4jZ436g7c=;
	b=MuhDiwArxC4dJVfHKp7huc7r56gavNCj0FHtUTdzdmlyLJWDcyVVJ+D6LVK2qTZGf8fc
	 /LBxFu3hUSDPl0qdP/L4SIDhNighGvvYd4fUohJOLCBgq8TzhLCAyXbgB+mpOwUlyFrBA
	 SpdVmF7ekurXe2N3YkooEX6AVe94iv/99vCu+qQjElm+aK1Q4Uh99kW+dDXm5cU8ZGVMc
	 U562K9jRbmhYqy3ghyES+gCPKNihzGZOhnLOTN86qYwqIsfcIyh2x5qNvBDFY6wb3NHKM
	 YWoXPyJzP7XYnYgzEFyx9SV8aELw/3mbfF6ptNeoxnlb6xD6KN7lTxe0hGfOKLk6CNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K9F6G4D5;
	arc=none smtp.remote-ip=91.218.175.97
Received: from mta0.migadu.com (out-97.mta0.migadu.com [91.218.175.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93A3606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93A3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K9F6G4D5
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=knSd4UL7s8xvwcsq0rONcjptN4P5TYVY6zRcbJzev34=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797476260; v=1; x=1798081060;
 b=K9F6G4D5gxCzwHwADcyM8YTEtHIvBrNhHVvJrCoyfTtwp2S+KfMQJ+jAG+vlNrjzNlnoMuYC
 Szjpd5JEu/HVHtL36XK8CCMcbuieFO7j5TFgPsbtv4r2H3I9cxnF5Cp7xqAngS1sobDDbD0POmT
 ze70UE18lTFAxx8bmOTn9uM4=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 03a976d542f3bbfd;
	Thu, 17 Dec 2026 02:57:40 +0000
X-Mizu-Trace-ID: 03a976d542f3bbfd
X-Migadu-Flow: FLOW_OUT
Message-ID: <e94a9503-6e00-4343-93e0-c7e4343e83e5@linux.dev>
Date: Thu, 17 Dec 2026 10:57:28 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v1 1/2] ipv6: fix IPv6 route being linked to an IPv4
 nexthop
To: Ido Schimmel <idosch@nvidia.com>, razor@blackwall.org, kuniyu@google.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
References: <20261215074219.196856-1-jiayuan.chen@linux.dev>
 <20261216163112.GA2149125@shredder>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261216163112.GA2149125@shredder>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 12:31 AM, Ido Schimmel wrote:
> Thanks for the very clear description!
> 
> On Tue, Dec 15, 2026 at 03:42:14PM +0800, Jiayuan Chen wrote:
>> syzbot reported crashes which are consistent with this race [1] [2].
>>
>> Since RTM_NEWROUTE does not hold RTNL anymore, a nexthop can be replaced
>> with an IPv4 one after the route checked it and before the route is
>> linked to it:
>>
>>   CPU0 (RTM_NEWROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)
>>
>>   ip6_route_info_create_nh()
>>     fib6_check_nexthop(nh) // IPv6
>>     rt->nh = nh
>>                                       rtnl_net_lock()
>>                                       replace_nexthop()
>>                                         fib6_check_nh_list()
>>                                           // old->f6i_list is empty
>>                                         replace_nexthop_single()
>>                                           old->nh_info = newi // IPv4
>>                                       rtnl_net_unlock()
>>   fib6_add_rt2node_nh()
>>     spin_lock(&nh->lock)
>>     list_add(&rt->nh_list, &nh->f6i_list)
>>     spin_unlock(&nh->lock)
>>
>> The routes are linked either to the replaced nexthop or to the groups it
>> is a member of, and each of them has its own nh->lock, so there is no
>> single lock to hold from the f6i_list check to the nh_info update.
>>
>> Add a no_v6 flag to struct nexthop instead. fib6_check_nh_list() sets it
>> under nh->lock when no IPv6 route is linked and the new nexthop can't be
>> used by IPv6, and fib6_add_rt2node_nh() rejects the route when it is set.
>>
>> The flag is cleared once replace_nexthop() is done, so
>> fib6_add_rt2node_nh() also checks the nexthop again under nh->lock.
> 
> This adds more complexity to the nexthop object code for the sole
> benefit of IPv6 (IPv4 and the nexthop code run under RTNL). I would like
> to instead reinstate RTNL for IPv6 RTM_NEWROUTE messages that specify a
> nexthop ID and avoid this complexity. Something like:
> 
> [a]
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -5693,6 +5693,7 @@ static int inet6_rtm_delroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>  static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>  			      struct netlink_ext_ack *extack)
>  {
> +	struct net *net = sock_net(skb->sk);
>  	struct fib6_config cfg;
>  	int err;
>  
> @@ -5705,8 +5706,15 @@ static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>  
>  	if (cfg.fc_mp)
>  		return ip6_route_multipath_add(&cfg, extack);
> -	else
> +
> +	if (!cfg.fc_nh_id)
>  		return ip6_route_add(&cfg, GFP_KERNEL, extack);
> +
> +	rtnl_net_lock(net);
> +	err = ip6_route_add(&cfg, GFP_KERNEL, extack);
> +	rtnl_net_unlock(net);
> +
> +	return err;
>  }
> 
> Nik, I vaguely remember that you mentioned a problem with nexthop
> objects and IPv6. Is this it?

Yes. I was chasing the same syzbot panic and sent commit 29c95185ba32
("nexthop: fix IPv6 route referencing IPv4 nexthop"). I thought that
stopped the panic from the syzbot reports, but it turned out it didn't.

> 
>> An empty f6i_list does not mean that no IPv6 route is using the nexthop
>> either. A route being deleted is unlinked from f6i_list first, and its
>> nexthop is still read for the notification:
>>
>>   CPU0 (RTM_DELROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)
>>
>>   spin_lock_bh(&table->tb6_lock)
>>   fib6_del_route()
>>     fib6_purge_rt()
>>       spin_lock(&nh->lock)
>>       list_del_init(&rt->nh_list)
>>       spin_unlock(&nh->lock)
>>                                       rtnl_net_lock()
>>                                       replace_nexthop()
>>                                         fib6_check_nh_list()
>>                                           // old->f6i_list is empty
>>                                         replace_nexthop_single()
>>                                           old->nh_info = newi // IPv4
>>                                       rtnl_net_unlock()
>>     inet6_rt_del_notify()
>>       rt6_fill_node()
>>         rt6_fill_node_nexthop()
>>           nexthop_fib6_nh(nh) // NULL
>>           fib_nexthop_info()  // NULL deref
>>   spin_unlock_bh(&table->tb6_lock)
>>
>> No new route can be linked once no_v6 is set, so call synchronize_net()
>> after that and before the nexthop is replaced, to wait for the routes
>> which were just unlinked.
> 
> This problem is actually older than the RTNL removal in IPv6. Apparently
> you can do:
> 
> # ip route add 2001:db8:1::/64 nhid 1 expires 10
> 
> And the route will be deleted by GC (no RTNL). Not sure if anyone is
> actually doing that ^o^
> 
> Anyway, my point is that I agree that we need this synchronize_net()

> (which should rarely fire in production) so that we wait for IPv6 route
> deletion to complete before changing the nexthop from IPv6 to IPv4:
> 
> [b]
> diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
> --- a/net/ipv4/nexthop.c
> +++ b/net/ipv4/nexthop.c
> @@ -2617,6 +2617,10 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
>  			return err;
>  	}
>  
> +	if (!fib6_check_nexthop(old, NULL, NULL) &&
> +	    fib6_check_nexthop(new, NULL, NULL))
> +		synchronize_net();
> +
>  	if (old->is_group)
>  		err = replace_nexthop_grp(net, old, new, cfg, extack);
>  	else
> 
> But the Fixes tag should blame commit 7bf4796dd099 ("nexthops: add
> support for replace") instead.
> 
> Assuming Kuniyuki and you agree, I prefer v2 to be two patches ([a],
> then [b]). The second patch in the current set is no longer necessary
> with [a].


Agreed, reinstating rtnl_net_lock() for nexthop-id routes is the simplest
fix: it serializes the route add against replace_nexthop() directly, so
no_v6 is no longer needed.

@Kuniyuki, does reinstating rtnl_net_lock() here fit the per-netns RTNL
conversion, and is that conversion still moving forward? I want to be sure
the per-netns mutex will keep serializing this route add against the
nexthop replace once rtnl_lock() is eventually dropped.

> 
> Note that we need [a] before [b] because in replace_nexthop() we rely on
> RTNL to prevent new routes from using the nexthop while it changes from
> IPv6 to IPv4.
> 
> Once [a] is in net-next we can simplify the code further. For example,
> by removing nh->dead given that IPv6 RTM_NEWROUTE can no longer find a
> nexthop that is being deleted.

