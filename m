Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710046;
	b=vEGpCf7uCrz5z6F2wZa0TpKYa4AorLOjzGPdaWMWfJc/eXv6KccnNbN02K9pZCQ/aIEF
	 /Ax20TBY8WVWlp17PqMcaXtyBMqUHrkFQkhyXB5Js8sLVo6jgJICgVdBvjjeLiRAnhUcy
	 V88nJANsDnd8TAj7fmNEbnGlhx6VGbC88rG+rKJq+m2nvIO7u3TMeGnGrtXlsfAZfDan1
	 h+0vvfp/dpUOAGr/U/8HJ4kW5fu2jYFwDzfgyk968F7JWr4RlWWJRrWcE7lW0S2+51kML
	 npT9ypQjvfIV/9HZGyi1Sd6zgJW5gjAPvB7vpFwUEAOAohBaj4ZJ6NwCOEe2D+Y7Byw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710046;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=XxGp0bDgHReplpXQz7MNwWjej/oO20cgndwrxomM95I=;
	b=OUmAR4UCaABSRUry3QtnAd4BSSOrkc4IZOH/NIAIjv+lrtiC97VWmJVk75RYkkO7d6ye
	 ZebFfdgc6oxUs8An4/CXWuUWE40/KC1w+ZmXmX4K4mW8aA8hQo1yNKFcOY5ugoWPPGhSF
	 Uc5F+tron0vVHN4uIMQgQN32hRvqA8Y63yCus3l23RSi2kkh+5f8X2CHOAc+HGhyrI70D
	 DYsTpkdPn867lBIUaCp0dH6AIyMpKSp+RMSKOStJDHq+OFm4UaZNk9KpUrFvY+2t4x8/d
	 mQUOL0OlG8R4bmp+QFolvGbMCBJbEN1ZekJyzvw0tUMOnTLqDVrgFl8G+fuv/llaYvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=DBqdApqA;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77481606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77481606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=DBqdApqA
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=XxGp0bDgHReplpXQz7MNwWjej/oO20cgndwrxomM95I=;
	b=DBqdApqAFhEgEjGZ8HshtQ5NeSw0KybNJbkOOSzEGABIfeJJeOGrJ/UgaNxYuOm989ntKUi+6
	qodAlMLl1JTUgfZx4EBsXI6WRdjm0nSRPtNoqM+Rp7A7ycEmBP94lXDoVgvvSIJhM/cakGYHZjl
	MNo2+S5+rvyUJGk8MxOO6JU=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4k0MMg2HFWz1T4GS
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:38:55 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 9C1EA40581
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:40:36 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 17:40:36 +0800
Message-ID: <6b74ec2c-541a-4ad4-84cb-3e0d9fd55081@huawei.com>
Date: Thu, 31 Dec 2026 17:40:35 +0800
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
Subject: Re: [PATCH net] ipv6: Do not mark temporary addresses as permanent
To: <netdev@vger.kernel.org>
References: <20261229091217.664217-1-idosch@nvidia.com>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <20261229091217.664217-1-idosch@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/29 17:12, Ido Schimmel wrote:
> RTM_NEWADDR marks the address as permanent unless the request carries a
> finite valid lifetime. This is also true when the request replaces an
> existing temporary address, resulting in a temporary address that is
> also permanent.
> 
> When keep_addr_on_down is enabled, addrconf_ifdown() removes such an
> address from the temporary address list, but keeps the address since it
> is permanent. A subsequent deletion of the address calls ipv6_del_addr()
> which tries to remove the address from the temporary address list again,
> resulting in a general protection fault [1].
> 
> Fix by not setting IFA_F_PERMANENT on temporary addresses. Do not reject
> such requests as they are currently accepted and user space might
> inadvertently rely on that.
> 
> [1]
> Oops: general protection fault, probably for non-canonical address 0xdead000000000108: 0000 [#1] SMP
> [...]
> RIP: 0010:ipv6_del_addr (include/linux/list.h:264 include/linux/list.h:275 net/ipv6/addrconf.c:1344)
> [...]
> Call Trace:
>  <TASK>
>  inet6_addr_del.isra.0 (net/ipv6/addrconf.c:3163)
>  inet6_rtm_deladdr (net/ipv6/addrconf.c:4864)
>  rtnetlink_rcv_msg (net/core/rtnetlink.c:7169)
>  [...]
> 
> Fixes: f1705ec197e7 ("net: ipv6: Make address flushing on ifdown optional")
> Reported-by: zhuorao yang <alex000young@gmail.com>
> Closes: https://lore.kernel.org/netdev/20261201122605.8080-1-alex000young@gmail.com/
> Reported-by: Patrick Di Fazio <patrick.difa@gmail.com>
> Tested-by: Patrick Di Fazio <patrick.difa@gmail.com>
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>
> ---
> 
> Notes:
>     Sashiko:
>     
>     [Severity: Low]
>     A temporary address replaced with an infinite lifetime is no longer
>     permanent, so had_prefixroute is false when it is replaced again and the
>     old prefix route is not updated or cleaned up.
>     
>     Answer:
>     
>     Pre-existing. A single "ip address replace" with a different metric
>     already leaves a stale prefix route for any address with a finite
>     lifetime. Unlikely with temporary addresses as it requires two replaces.
>     Can be fixed separately by not relying on IFA_F_PERMANENT to determine
>     if the address had a prefix route.
>     
>     Sashiko:
>     
>     [Severity: Medium]
>     Temporary addresses with an infinite lifetime are no longer skipped early
>     by addrconf_verify_rtnl(), which now takes a lock and calculates the age
>     of each one.
>     
>     Answer:
>     
>     Not pre-existing, but noise. It is one more lock in a slow path, only for
>     temporary addresses that were replaced without a finite lifetime.
>     Autoconfigured addresses with an infinite lifetime already take this path.
> 
>  net/ipv6/addrconf.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
> index 28870650f928..2f0085058bf0 100644
> --- a/net/ipv6/addrconf.c
> +++ b/net/ipv6/addrconf.c
> @@ -4957,6 +4957,9 @@ static int inet6_addr_modify(struct net *net, struct inet6_ifaddr *ifp,
>  	if (!(ifp->flags & IFA_F_TENTATIVE) || ifp->flags & IFA_F_DADFAILED)
>  		cfg->ifa_flags &= ~IFA_F_OPTIMISTIC;
>  
> +	if (ifp->flags & IFA_F_TEMPORARY)
> +		cfg->ifa_flags &= ~IFA_F_PERMANENT;
> +
>  	if (cfg->peer_pfx &&
>  	    memcmp(&ifp->peer_addr, cfg->peer_pfx, sizeof(struct in6_addr))) {
>  		if (!ipv6_addr_any(&ifp->peer_addr))

Reviewed-by: Yue Haibing <yuehaibing@huawei.com>
