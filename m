Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705730;
	b=hQDG7D7kdGe0ndX2fUnIfl8WkfDNB2mhrWTTnGnQ03Gm9cJIBh1wYEduz2bXgJqlNRaV
	 Tewph9HuOyR8027qeYJgQo4ctlu06aKqDOu2fJ71AsKQHCSx4UecEc4/0T4SbJmA5SLCe
	 JNGIlyINYay7TgzOcEeQKS42mqeDZ6h/llwyCf59IhHNi3OEoZqsayqjHcW23Wxf4mFe2
	 FlUa74Fh9qjLSVUx/U1icYhzpAgrDcEgTdKj1FdEhIP1REW/Ih1q9zDpvvERZgoP20zqW
	 SjVkDPjhgjFGn4JZFaLENOavV/jzvzP0Ya6+54CyZfpX6eoIMVADeVxZMjLITBrkixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705730;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/dt39vYajjCx2kxB5buvOIDsw9EE1EdzvrYC2sQX2Ok=;
	b=V+Sv14vdgbW9kp6DQkc6cOJCsRAemgT5eTY2CsqFvZB+XZ2XvDkc8ucTt20gSbbg+ttF
	 z8xaiSKpI77YHNvVQruAydZTH2U0m0Lgcaasjhn0c013QKnZ4pXGP0fXWDjxH9ebPOJiG
	 edGchRXK26EwmCobt1QXn+wZFj78PbF1Jkdy8ApYiPjaEP3jmUB9Q+XIp4DuoTmminTzM
	 JZnqVMEhv4lZ0m1HvL9jfn8PrqwOLX0wMYpdikqEN+lXhmsvvh1nDDV7B4obDh6Wf5KZ4
	 O7b9kacDrLlqHpirTYBLGA6HBqFwtQbCb6NAbKApV7xc3hzP2DhxztfiRUtdFd9Qdzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HDsnKJog;
	arc=none smtp.remote-ip=95.215.58.110
Received: from out-110.mta1.migadu.com (out-110.mta1.migadu.com [95.215.58.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC0B606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HDsnKJog
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wAgP9reTZGdFbJOZTt12rhVfIs8mJUxTT2KPeuwqUvQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798705727; v=1; x=1799310527;
 b=HDsnKJog+fX4YobZE/AhFC6FDK4BkPBnO4h+l5UNpsMmkspMJQaqyEjNgUcljAaw+uc1QKBT
 ulA4FpdN3ZKChPN/mxwFHCzM4I4vIR3GkqCbCraCPF8IF3U2M9glcvhVnUdl47xOJDzrYVX5Obf
 xC+oA5LitsgQlH368LtC/vEY=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2b1812a2525b7bfc;
	Thu, 31 Dec 2026 08:28:46 +0000
X-Mizu-Trace-ID: 2b1812a2525b7bfc
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 16:28:31 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
	horms@kernel.org, dsahern@kernel.org, alex000young@gmail.com,
	patrick.difa@gmail.com
Subject: Re: [PATCH net] ipv6: Do not mark temporary addresses as permanent
Message-ID: <azYSL9gQTyjS9OO2@fedora>
References: <20261229091217.664217-1-idosch@nvidia.com>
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
In-Reply-To: <20261229091217.664217-1-idosch@nvidia.com>

On Tue, Dec 29, 2026 at 11:12:17AM +0200, Ido Schimmel wrote:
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
> -- 
> 2.98.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
