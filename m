Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488321;
	b=YJpJLjmCXPM2954koxNXw+nS2lEPibwtIC+cnjyyG/XZ1OzZbjYVuqdn54D+oIQhx6yG
	 D9ea8RYts8yUNCm8NvC16ZCuTiq4vBhrag9TWQFf8bilNfKzP6ucSwepuJns2h5JdXJOf
	 3pKfzt/ZM0dSLorEH7rBaNAEqymuYCrdt0c/PhUVrjiZz/Uzxy/PAqTQnRQNvs1OqNRe2
	 J+N+G9ASBcxPUoWM6SZ2MGRqDOZw6g4yiBn8leC75ggSmdDyMSy61B6WsJdjG3Znvz4JA
	 knjgrR6WYHcilsECGv316WGAM0vJxANQKngqrG76ulwOfJttHussru4wQ7bWYNIBfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YfSRyNa0GgpHix+ee9otxeAeJXfaHTyy46YGshWOfwk=;
	b=nZlRK2Q3xiVs+vfzvg1O3xsqKVQ6BGYxdAkjU3ga6MfmhyG+uo5cUOdQwyMKh79TSRGe
	 fOha01Uk58z1y54b05IweYa+Y2Lbe42163lWQNty9fH0LHOqohkamoRSVUcJ5fTQj7osH
	 LiW6h35Zhzv4WEJkAl4EcwbcmmYLWbPiv89bUfIqmR2JJZMFHKHDGJDGalz0bBgcqfJlM
	 k6B1MT/s14TiwiJUQMWFAaj4XyoNunnCewFT0NIsD0ES288yl3dSugrAxDX8K0Cy1wM0s
	 0ih1Ot/VQn5AqeTVj2FCyqdPSnTOL9KqGDB6UTWohEAEveYAlsT3Eu/TPbsOf0MCJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=CqLW2zzB;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003ED606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=CqLW2zzB
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so2740615e9.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797488319; x=1798093119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YfSRyNa0GgpHix+ee9otxeAeJXfaHTyy46YGshWOfwk=;
        b=CqLW2zzBBn1tnshLGGq6sX9SXVHrLs3L/v4DWGTWOEOmbjxzUk1KmsfHzjCe0IbOwP
         ovQnJKSltKxyROobnRiq0xnJzjV4Jvmr5VD3+33LD+YFg7wsvQvrN7o99s3Dc6KTI/r2
         1+gEBB7G869hkIp07PgQwiqrG/aryNVp//5FjW+fJC+oQ2sDBnm9f7PiW3RRoXB5EDEB
         440JRSw8cos/TcVtWRlCR5fAvRupUg0dz1upg+EDGJydBtd1qrGuGMlf7RCQhJPDBr+J
         J6HR+SAhjnLXjnvJgKaWV5Wn9HeoYIpa2CcmTnBQt16Vmkvkq/VvpNmpobWynG6Ijtt4
         qMPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488319; x=1798093119;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfSRyNa0GgpHix+ee9otxeAeJXfaHTyy46YGshWOfwk=;
        b=saWC4VoimFhBCb9j8//q23z4Qxu8oWbRsijlIKC5jszOcZjD25NPaxGJZVuKEqVJ8K
         VltyRs8Ghghg8xKK59RFpIYG2BpXlZPwxhDbO+inUiQfkWZBjWZfulfm6oHbuUlvNht5
         AkbAEFgqwakM2XHiA4lobnRxo7eIQwlMwfZoATiA1H1cLCaZHZDrmDzMbR3VYlKDJokR
         9/eN73Ina8boIjuM3KDuA3cSEdWnjXC7bveaNisZqxRgLqPZ4Pqha+V8Z5Ma7BoXA9SI
         U1KSGWrdAEbJc25FtvnvZcdKsW8VxURVupp4A8RRccB34OEXDbe3AyTu9P6pmK6oE/mJ
         uQXw==
X-Gm-Message-State: AB4q+uGJWpIjVaY2wefrkVcB8pZpNj/hNx8EV051qt0s3tddxr3ee1La
	IFCQEL2/lTP28LttTh/dNXDqfFZMlP4M12JleGrl+OsSy2iOXAKgw/NZuYnQxFokaPI=
X-Gm-Gg: AZFdTZf5TaUx7nLf2qt6rwX1uFnyjIEVvqcMI08i7gMil8dT1Mwt0bLYkgEtxOjhsUb
	X23OFpbF7eh0mBZ8RC9Uovyjdp+zrtW2/oyyxBJe02Xw2Cdwv6ZXZ/hJO4+vwWzQanw6Ja/2C9k
	9N6QmiwYBm1A62Fga9J1fsSvuICKlsNtlm9xWJ0teq3jLs93k5AdWMez9rKpzkwe9jJFwrL/0ev
	Il7sXDokV7qGMO8O8TQIDh6Cxtlls45orzFlWqoaq1f6tT5MZ47FhtGP/GWCAK1sbKM0mJCVUyS
	9TFHICAI849+ZiYIr+Kb56M0KzcypUlKS0+7Rx3J0OqHWj92SjTfLjaMiEO9vFWgP5gxfv2ZJzB
	wjy+EkEYw0YZrjxezLJjk6vP2U8FTeFIGApnu8P7kg/dKDkR+Y9uJ+pS000fmlog0yis32qx1Rv
	7OvOYV97YJxTs6quktVX4CUM/6bCmYCdvukhTl+4ytMBnDXimriWNhZwyK1mOSIEkjpVImScwqZ
	hAcnIj9bSDc/NDSztmx/eoLZi9Si50ze0Y9sGlFc26w8DU7+l3wqXWciwy+w90PcHSJSvIa9mlP
	mE/hMay8fg2LORTxJYcBs0ud8JxgVou6tesUiK/cSwsp07iyv8Vjg4fkiv89W9lun79fiZHR2IM
	jWoteHGRch1rZ6eLDLTskmxwf8A==
X-Received: by 2002:a05:600c:8b6d:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bd9e0eaa05mr10032435e9.35.1797488318789;
        Wed, 16 Dec 2026 22:18:38 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm31550205e9.1.2026.12.16.22.18.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:18:38 -0800 (PST)
Message-ID: <c73f4e07-ccb2-4979-9950-dd829c46bd28@blackwall.org>
Date: Thu, 17 Dec 2026 08:18:37 +0200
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
Content-Language: en-US, bg
To: Ido Schimmel <idosch@nvidia.com>, Jiayuan Chen <jiayuan.chen@linux.dev>,
 kuniyu@google.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
References: <20261215074219.196856-1-jiayuan.chen@linux.dev>
 <20261216163112.GA2149125@shredder>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261216163112.GA2149125@shredder>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 18:31, Ido Schimmel wrote:
> Thanks for the very clear description!
> 
> On Tue, Dec 15, 2026 at 03:42:14PM +0800, Jiayuan Chen wrote:
>> syzbot reported crashes which are consistent with this race [1] [2].
>>
>> Since RTM_NEWROUTE does not hold RTNL anymore, a nexthop can be replaced
>> with an IPv4 one after the route checked it and before the route is
>> linked to it:
>>
>>    CPU0 (RTM_NEWROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)
>>
>>    ip6_route_info_create_nh()
>>      fib6_check_nexthop(nh) // IPv6
>>      rt->nh = nh
>>                                        rtnl_net_lock()
>>                                        replace_nexthop()
>>                                          fib6_check_nh_list()
>>                                            // old->f6i_list is empty
>>                                          replace_nexthop_single()
>>                                            old->nh_info = newi // IPv4
>>                                        rtnl_net_unlock()
>>    fib6_add_rt2node_nh()
>>      spin_lock(&nh->lock)
>>      list_add(&rt->nh_list, &nh->f6i_list)
>>      spin_unlock(&nh->lock)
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
>   static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>   			      struct netlink_ext_ack *extack)
>   {
> +	struct net *net = sock_net(skb->sk);
>   	struct fib6_config cfg;
>   	int err;
>   
> @@ -5705,8 +5706,15 @@ static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>   
>   	if (cfg.fc_mp)
>   		return ip6_route_multipath_add(&cfg, extack);
> -	else
> +
> +	if (!cfg.fc_nh_id)
>   		return ip6_route_add(&cfg, GFP_KERNEL, extack);
> +
> +	rtnl_net_lock(net);
> +	err = ip6_route_add(&cfg, GFP_KERNEL, extack);
> +	rtnl_net_unlock(net);
> +
> +	return err;
>   }
> 
> Nik, I vaguely remember that you mentioned a problem with nexthop
> objects and IPv6. Is this it?
> 

Oh yes, that is one of the problems. IIRC there were multiple different
scenarios that could lead to null ptr deref wrt the notifier. I recall
2 fib del sequences that could also trigger null deref. ip6_route_info_create_nh
had a race too because it reads nexthop twice.

Unfortunately my fixes back then didn't get to upstream and I can't find them.
But I fully support reinstating RTNL, there are probably more issues in there.

I only found a partial work-in-progress change that I've tested back then [1] that
deals with the route insertion race but I've lost the rest.

I do prefer the rtnl solution though, it will close all these.

Cheers,
  Nik


[1]
diff --git a/include/net/nexthop.h b/include/net/nexthop.h
index f86c115074d7..a69498279dfb 100644
--- a/include/net/nexthop.h
+++ b/include/net/nexthop.h
@@ -155,7 +155,8 @@ struct nexthop {
         u8                      nh_flags;
         bool                    is_group;
         bool                    dead;
-       spinlock_t              lock;       /* protect dead and f6i_list */
+       bool                    replacing;
+       spinlock_t              lock;       /* protect dead, replacing and f6i_list */
  
         refcount_t              refcnt;
         struct rcu_head         rcu;
diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
index a7c2b8dced4e..4a5e980d9749 100644
--- a/net/ipv4/nexthop.c
+++ b/net/ipv4/nexthop.c
@@ -1604,12 +1604,11 @@ static int fib6_check_nh_list(struct nexthop *old, struct nexthop *new,
                               struct netlink_ext_ack *extack)
  {
         struct fib6_info *f6i;
+       bool have_f6i;
         int err = 0;
  
-       if (list_empty(&old->f6i_list))
-               return 0;
-
         spin_lock_bh(&old->lock);
+       have_f6i = !list_empty(&old->f6i_list);
         list_for_each_entry(f6i, &old->f6i_list, nh_list) {
                 err = check_src_addr(&f6i->fib6_src.addr, extack);
                 if (err)
@@ -1617,7 +1616,7 @@ static int fib6_check_nh_list(struct nexthop *old, struct nexthop *new,
         }
         spin_unlock_bh(&old->lock);
  
-       if (err)
+       if (err || !have_f6i)
                 return err;
  
         return fib6_check_nexthop(new, NULL, extack);
@@ -2573,6 +2572,23 @@ static void nexthop_replace_notify(struct net *net, struct nexthop *nh,
                 __nexthop_replace_notify(net, nhge->nh_parent, info);
  }
  
+static void nexthop_replace_gate_one(struct nexthop *nh, bool replacing)
+{
+       spin_lock_bh(&nh->lock);
+       nh->replacing = replacing;
+       spin_unlock_bh(&nh->lock);
+}
+
+static void nexthop_replace_gate(struct nexthop *old, bool replacing)
+{
+       struct nh_grp_entry *nhge;
+
+       nexthop_replace_gate_one(old, replacing);
+
+       list_for_each_entry(nhge, &old->grp_list, nh_list)
+               nexthop_replace_gate_one(nhge->nh_parent, replacing);
+}
+
  static int replace_nexthop(struct net *net, struct nexthop *old,
                            struct nexthop *new, const struct nh_config *cfg,
                            struct netlink_ext_ack *extack)
@@ -2581,16 +2597,18 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
         struct nh_grp_entry *nhge;
         int err;
  
+       nexthop_replace_gate(old, true);
+
         /* check that existing FIB entries are ok with the
          * new nexthop definition
          */
         err = fib_check_nh_list(old, new, extack);
         if (err)
-               return err;
+               goto out;
  
         err = fib6_check_nh_list(old, new, extack);
         if (err)
-               return err;
+               goto out;
  
         if (!new->is_group) {
                 struct nh_info *nhi = rtnl_dereference(new->nh_info);
@@ -2605,16 +2623,17 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
                 if (new_is_reject &&
                     nexthop_num_path(nhge->nh_parent) > 1) {
                         NL_SET_ERR_MSG(extack, "Blackhole nexthop can not be a member of a group with more than one path");
-                       return -EINVAL;
+                       err = -EINVAL;
+                       goto out;
                 }
  
                 err = fib_check_nh_list(nhge->nh_parent, new, extack);
                 if (err)
-                       return err;
+                       goto out;
  
                 err = fib6_check_nh_list(nhge->nh_parent, new, extack);
                 if (err)
-                       return err;
+                       goto out;
         }
  
         if (old->is_group)
@@ -2629,6 +2648,9 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
                 nexthop_put(new);
         }
  
+out:
+       nexthop_replace_gate(old, false);
+
         return err;
  }
  
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 3e382ba1573e..0ddc8156097f 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1368,8 +1368,16 @@ static int fib6_add_rt2node_nh(struct fib6_node *fn, struct fib6_info *rt,
         if (rt->nh->dead) {
                 NL_SET_ERR_MSG(extack, "Nexthop has been deleted");
                 err = -EINVAL;
+       } else if (rt->nh->replacing) {
+               NL_SET_ERR_MSG(extack, "Nexthop is being replaced");
+               err = -EAGAIN;
         } else {
-               err = fib6_add_rt2node(fn, rt, info, extack, purge_list);
+               rcu_read_lock();
+               err = fib6_check_nexthop(rt->nh, NULL, extack);
+               rcu_read_unlock();
+               if (!err)
+                       err = fib6_add_rt2node(fn, rt, info, extack,
+                                              purge_list);
                 if (!err)
                         list_add(&rt->nh_list, &rt->nh->f6i_list);
         }

