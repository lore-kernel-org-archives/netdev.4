Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414181;
	b=JdL6Xzk9XV16NLXearVHDRe2j/TG9hDlFSsDGVJ5sXxRdV5AK6kUoFyl8mraudvD0etk
	 4Ldytl7DuXU/Fo5MUMQMY+UVWe54d45fW6A55IXKrNwz3NAjlyFEHfkHZTuzi3Go6G6ig
	 FBwCpIhDECHSLMBIMSBgVzTxwYnohOblC9TB11rYQsV5yZ0FmUcgAiZsteQWcOI8f0ut/
	 aEEp8UaMgYimQB0b4BeGWwbXzVlyupUuAgoZPs+t8ztewzbkl1Jg/ZfBPshYNCJIq6XIC
	 9Rdh9B0o7mApOSUix9c99rM2EG6bJasgfYx2NNLp3AKRh3XqZ8zLFTV1NU+WJPlyimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414181;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=n2q4VbK0Y+ApOWFgbuc0VWNDvQvmUIIqh68pVghmnIY=;
	b=JXigACwmjfD+KV9IYucUA7XM1lc50wwxqTIJqs5el0kkaHsOrE0/WsuhY93NuCIdBO9I
	 AvhNpZ5X71nLjxF/QEt0l5Qxb0kBxxY6Aatf0Nv51hOE3aNDHeA+IdqYu3SQxfBfrZ8Om
	 q2I3fBZIkCthmRc8oqv08VlLKqMLXD+Roz8ZYV5xR6rkaVoT8hJK4W9ZtO2IrGYbcApv9
	 yv1WMAWufi9ti4mrsXzNikQEtNLVFribpKd8Oo6vPyY/LMDuvG2xUVBGNOp4jUtNYqZvH
	 2NneeiOQFPjdKAIijeoTZI83M1gWRvHteztwx8D5rDzKBDOrJBJwLIewZTVhWb3mIMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=oVi5ml1c;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC67606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=oVi5ml1c
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=n2q4VbK0Y+ApOWFgbuc0VWNDvQvmUIIqh68pVghmnIY=;
	b=oVi5ml1cFqef4dv17XuMIa90RiXV8c7wSIu1qmgeK3SqwATJWYq1AdRxEJIdtBscIsX+VinHB
	14ie39YOfCeBaFfFksHIIGPPQ16svXIpFuFXBAQuM1aDkPG1siGdwokSH8TgpWx9p4uNXX4a1lg
	kFhv95O6cAmTwQjFj8npe2o=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jq87B5RqxzLlXs;
	Wed, 16 Dec 2026 17:41:10 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 9D91240563;
	Wed, 16 Dec 2026 17:42:49 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 17:42:48 +0800
Message-ID: <99ff5aad-a0ba-48fa-9414-dbbd8527ccce@huawei.com>
Date: Wed, 16 Dec 2026 17:42:48 +0800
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
Subject: Re: [PATCH net-next] ip6_tunnel: validate encap before updating
 tunnel state
To: <netdev-bot+sashiko@kernel.org>
CC: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <tom@herbertland.com>,
	<netdev@vger.kernel.org>
References: <20261211092354.657467-1-yuehaibing@huawei.com>
 <179732810481.3136.17945044526939479159@kernel.org>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <179732810481.3136.17945044526939479159@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/15 17:48, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The patch fixes only one way a changelink can fail after
>   changing the tunnel: an ip6_encap_hlen() error.
> - [Medium] ip6_tnl_encap_setup() (net/ipv6/ip6_tunnel.c:1846) still runs
>   a plain memset(&t->encap, 0, sizeof(t->encap)) on the live tunnel.
> 
> --
> 
> ip6_tunnel: validate encap before updating tunnel state
> 
> This patch changes ip6_tnl_encap_setup() so ip6_encap_hlen() runs before
> the live tunnel's encap state is touched. This should stop a failed
> changelink from leaving encapsulation cleared. The stores are now done
> with WRITE_ONCE(), and the commit message says this matches IPv4's
> ip_tunnel_encap_setup().
> 
>> diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
>> index d743904425f81..bbb21ab0e9fb9 100644
>> --- a/net/ipv6/ip6_tunnel.c
>> +++ b/net/ipv6/ip6_tunnel.c
>> @@ -1839,19 +1839,17 @@ int ip6_tnl_encap_setup(struct ip6_tnl *t,
>>  {
>>  	int hlen;
>>  
>> -	memset(&t->encap, 0, sizeof(t->encap));
>> -
>>  	hlen = ip6_encap_hlen(ipencap);
>>  	if (hlen < 0)
>>  		return hlen;
>>  
>> -	t->encap.type = ipencap->type;
>> -	t->encap.sport = ipencap->sport;
>> -	t->encap.dport = ipencap->dport;
>> -	t->encap.flags = ipencap->flags;
>> -
>> -	t->encap_hlen = hlen;
>> -	t->hlen = t->encap_hlen + t->tun_hlen;
>> +	memset(&t->encap, 0, sizeof(t->encap));
>         ^^^^
> 
> [Severity: Medium]
> Should this memset() be dropped instead of moved?
> 
> It is a plain store to the live t->encap. During every successful
> changelink or newlink that carries IFLA_IPTUN_ENCAP_* attributes, the
> encap is briefly all zero: type == TUNNEL_ENCAP_NONE and sport, dport
> and flags are 0.
> 
> The transmit path reads these fields without RTNL:
> 
> ip6_tnl_start_xmit()->ip6_tnl_xmit()->ip6_tnl_encap()
> 
> include/net/ip6_tunnel.h:ip6_tnl_encap() {
>     ...
> 	if (t->encap.type == TUNNEL_ENCAP_NONE)
> 		return 0;
>     ...
> 		ret = ops->build_header(skb, &t->encap, protocol, fl6);
>     ...
> }
> 
> If a reader sees the transient NONE type, the packet is sent without the
> configured FOU/GUE encapsulation. If it sees the new type before
> WRITE_ONCE(t->encap.dport, ...) has run, it can build a UDP header with
> port 0. ip6_tnl_fill_info() can also report the zeroed encap to user
> space. ip6gre and ip6erspan reach this code through
> ip6gre_changelink_common().
> 
> The commit message says this matches ip_tunnel_encap_setup() and marks
> the stores "as IPv4 does". But the IPv4 version has no memset():
> 
> net/ipv4/ip_tunnel.c:ip_tunnel_encap_setup() {
>     ...
> 	hlen = ip_encap_hlen(ipencap);
> 	if (hlen < 0)
> 		return hlen;
> 
> 	WRITE_ONCE(t->encap.type, ipencap->type);
>     ...
> }
> 
> Commit 88b84cae6b94 ("ip_tunnel: use WRITE_ONCE in ip_tunnel_encap_setup")
> removed it on purpose:
> 
>     Also remove the unsafe memset() on t->encap which could cause
>     concurrent readers to transiently see zeroed fields.
> 
> struct ip_tunnel_encap has four u16/__be16 members and no padding. All
> four are overwritten right after the memset(), so it doesn't seem to do
> anything except open the race.
> 
>> +	WRITE_ONCE(t->encap.type, ipencap->type);
>> +	WRITE_ONCE(t->encap.sport, ipencap->sport);
>> +	WRITE_ONCE(t->encap.dport, ipencap->dport);
>> +	WRITE_ONCE(t->encap.flags, ipencap->flags);
>> +	WRITE_ONCE(t->encap_hlen, hlen);
>> +	WRITE_ONCE(t->hlen, hlen + t->tun_hlen);
>>  
>>  	return 0;
>>  }
> 

Agreed. I will drop the memset() instead of moving it, and keep the
stores as WRITE_ONCE(). All four fields of struct ip_tunnel_encap are
overwritten immediately below, so the memset() only widens the window
where lockless TX and ip6_tnl_fill_info() readers could observe a zeroed
encap. This will match ip_tunnel_encap_setup() after commit
88b84cae6b94 ("ip_tunnel: use WRITE_ONCE in ip_tunnel_encap_setup").


> [Severity: High]
> Can a changelink still fail after the encap has already been changed?
> 
> This patch covers the ip6_encap_hlen() failure. However, the callers
> commit the new encap, encap_hlen and hlen to the live tunnel before
> other checks that can still fail, and nothing rolls those writes back:
> 
> net/ipv6/ip6_tunnel.c:ip6_tnl_changelink() {
>     ...
> 	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
> 		int err = ip6_tnl_encap_setup(t, &ipencap);
>     ...
> 	}
> 	ip6_tnl_netlink_parms(data, &p);
> 	if (p.collect_md)
> 		return -EINVAL;
> 
> 	t = ip6_tnl_locate(net, &p, 0);
> 	if (!IS_ERR(t)) {
> 		if (t->dev != dev)
> 			return -EEXIST;
>     ...
> 	ip6_tnl_update(t, &p);
>     ...
> }
> 
> ip6gre_changelink_common() has the same ordering, which affects both
> ip6gre and ip6erspan:
> 
> net/ipv6/ip6_gre.c:ip6gre_changelink_common() {
>     ...
> 	if (ip6gre_netlink_encap_parms(data, &ipencap)) {
> 		int err = ip6_tnl_encap_setup(nt, &ipencap);
>     ...
> 	}
>     ...
> 		if (t->dev != dev)
> 			return ERR_PTR(-EEXIST);
>     ...
> 	if (ip6gre_tunnel_unregistering(t))
> 		return ERR_PTR(-ENODEV);
>     ...
> }
> 
> On these error paths, ip6_tnl_update()->ip6_tnl_link_config() (or
> ip6gre_tnl_change() and ip6erspan_calc_hlen()) never runs. So
> dev->mtu, dev->needed_headroom and dev->hard_header_len keep the values
> computed from the old encap_hlen.

Agreed. I will rework the series so ip6_tnl_encap_setup() is called only
after the fallible checks.

The same ordering will be used by ip_tunnel, sit and ip_gre/ip6_gre.
Failed changelinks will leave encap, encap_hlen, hlen and the device
MTU/headroom untouched. On success, ip6_tnl_update(),
ip6gre_tnl_change() and ip6erspan_tnl_change() will still call
link_config()/calc_hlen(), and ip6erspan_calc_hlen() will recompute the
ERSPAN header length. ip6erspan shares the ip6gre_changelink_common()
path.
> 
> For example, an RTM_NEWLINK that asks for encap NONE plus a remote
> address that clashes with another ip6tnl device returns -EEXIST. By then
> encapsulation is already off and the MTU is stale. Adding
> IFLA_IPTUN_COLLECT_METADATA gives the same result with -EINVAL.
> 
> Isn't this the case the commit message describes: "A failed changelink
> therefore silently disables encapsulation and leaves the MTU/headroom
> computed from a stale encap_hlen"?
> 
> ip6erspan has one more problem. This helper sets t->hlen to
> hlen + t->tun_hlen. ip6erspan_calc_hlen() also adds
> erspan_hdr_len(tunnel->parms.erspan_ver), so on these error paths
> t->hlen stays too small.
> 
> Would it work to run every check that can fail (collect_md, locate/find,
> unregistering) before ip6_tnl_encap_setup()? Another option is to
> validate with ip6_encap_hlen() up front and commit the encap only on the
> success path.
> 
