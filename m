Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834589;
	b=UvO9O6AEmAFVJjwbIiVoEv4KVY0J4O8AzYO/cJ7Vqyxg9CaU8Bve9fsnbdqL+Fg4D6Id
	 56nFNfM6mH0R+ePqFiu+Ue0v6/SyM+J/Vifa3YPFZtkV9MYv+FS64rvIUvNlRq19f0ddA
	 ynYARHwP/+bVxO5Ssl+hYR9YLtZmgTpaMqPTl4i1S01DDH5RTumsVD432fDU1mVNDIAx7
	 iRtOWaMwyMcXDuWZ9AaZqJii4iIWEYEe3YSIqaGtvUTnrhI8fyvK74a8PWrny/LVYWcOM
	 9J5ODEwccvZnEnsdbgNO5Lgiw/S9U34L2V8JPTgqob7l6wzi9DejwcADWvxNn/9IS3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834589;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1tg12f1lnI8k1JnnLZEHeAcS/HlIzSvFieaRzu5C4fQ=;
	b=1oNwP3hwcsS+VmcazQmOrUGYZ5+nx6ZOOpKJr85Z53qAAIfVQwxkx7/+kXBDchMgZ8gs
	 B7ZQUALNqZ8Xa8C577t8Ma/YqkRwJ9yL2684GaX3Jt8FLsfoRKRCsKNBaKxNmALgpl2uF
	 r1ZNOdsMq4/qxy6CvSABAIiGRu3/BP+6qZEEgDP5n043744WOQUyaj+00qMGn6hm3vAJj
	 0ER0BAUejFJ92/nZ1jXANwGMyuE3ozUbVC9STpwCidML0+k9c0tc9luqfrkGXAeA1DPsW
	 hCp0VF/KL7FHCCqHCvMjhcCw8DaAd3k/5I26nQF6Q2OTojwJ45ZWEdl7Yura9kfAYnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mG3uyeVQ;
	arc=none smtp.remote-ip=95.215.58.234
Received: from mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CCC606A336
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CCC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mG3uyeVQ
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=H+iNUYpD/BymdGux9rBQmkw7AahzWWQ9OVWv6syUdKs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797834586; v=1; x=1798439386;
 b=mG3uyeVQeFINBP0aFR3l88YBm+5+vaMnJCE3vtaOMRmn75HqMLQ3YuyGM5sa+LgUbQXS2Ilw
 U1ZD5KFKU24s7pvC+DSv+iKBDilw05v3JEjZKg3xJ84SFiTIDuVYs9z3nZ4j0A4sOFM+f8BpWHl
 nlZriKbXy2IxL/rEVkL7susg=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a46b9dec9cd9f1d9;
	Mon, 21 Dec 2026 06:29:46 +0000
X-Mizu-Trace-ID: a46b9dec9cd9f1d9
X-Migadu-Flow: FLOW_OUT
Message-ID: <bf03b7a7-8769-4270-9808-d6617931d367@linux.dev>
Date: Mon, 21 Dec 2026 14:29:41 +0800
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
Subject: Re: [PATCH net v2 1/2] ipv6: fix IPv6 route being linked to an IPv4
 nexthop
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Kuniyuki Iwashima <kuniyu@google.com>
References: <20261220010018.162455-1-jiayuan.chen@linux.dev>
 <20261220161928.GA473753@shredder>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261220161928.GA473753@shredder>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/21/26 12:19 AM, Ido Schimmel wrote:
> On Sun, Dec 20, 2026 at 09:00:15AM +0800, Jiayuan Chen wrote:
>> syzbot reported crashes consistent with this race [1] [2].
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
>>     list_add(&rt->nh_list, &nh->f6i_list)
>>
>> The IPv6 route then points at an IPv4 nexthop, and a later lookup calls
>> nexthop_fib6_nh() which returns NULL, leading to a NULL deref.
>>
>> nexthop replace runs under RTNL. Take RTNL too when adding an IPv6 route
>> with a nexthop id, so the two are serialized: either replace sees the
>> route in f6i_list and is rejected, or the route sees the replaced
>> nexthop and is rejected.
>>
>> Routes without a nexthop id stay lockless.
>>
>> [1] https://syzkaller.appspot.com/bug?id=e17283eb2f8dcf3dd9b47fe6f67a95f71faadad0
>> [2] https://syzkaller.appspot.com/bug?id=fe3672b290333aced7f4fbf0d3af5dbe7a933878
>>
>> Fixes: 169fd62799e8 ("ipv6: Get rid of RTNL for SIOCADDRT and RTM_NEWROUTE.")
>> Suggested-by: Ido Schimmel <idosch@nvidia.com>
>> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
>> ---
>> v1: https://lore.kernel.org/netdev/20261215074219.196856-1-jiayuan.chen@linux.dev/
>>
>> v2: reinstate RTNL for routes with a nexthop id instead of the no_v6 flag;
>>     drop the second patch, no longer needed.
>> ---
>>  net/ipv6/route.c | 14 +++++++++++++-
>>  1 file changed, 13 insertions(+), 1 deletion(-)
>>
>> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
>> index 795a449f57b8..2c6a06968be3 100644
>> --- a/net/ipv6/route.c
>> +++ b/net/ipv6/route.c
>> @@ -5713,6 +5713,7 @@ static int inet6_rtm_delroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>>  static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>>  			      struct netlink_ext_ack *extack)
>>  {
>> +	struct net *net = sock_net(skb->sk);
>>  	struct fib6_config cfg;
>>  	int err;
>>  
>> @@ -5725,8 +5726,19 @@ static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>>  
>>  	if (cfg.fc_mp)
>>  		return ip6_route_multipath_add(&cfg, extack);
>> -	else
>> +
>> +	if (!cfg.fc_nh_id)
>>  		return ip6_route_add(&cfg, GFP_KERNEL, extack);
>> +
>> +	/* A nexthop can be replaced from IPv6 to IPv4 without RTNL. The
>> +	 * replace side takes RTNL, so take it here too to not link an IPv6
>> +	 * route to a nexthop that is becoming IPv4.
>> +	 */
> 
> This comment is not accurate: nexthop replace runs under RTNL, it's the
> IPv6 route add that doesn't. Please drop it, the commit message already
> explains why RTNL is taken here.
> 
> With the comment removed:
> 
> Reviewed-by: Ido Schimmel <idosch@nvidia.com>
> 

Hi Ido,

Thanks for your review, all sound reasonable and I will update it.


>> +	rtnl_net_lock(net);
>> +	err = ip6_route_add(&cfg, GFP_KERNEL, extack);
>> +	rtnl_net_unlock(net);
>> +
>> +	return err;
>>  }
>>  
>>  /* add the overhead of this fib6_nh to nexthop_len */
>> -- 
>> 2.43.0
>>

