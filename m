Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662379;
	b=fXUlF70zDV276zsWcNYdWzKUcklBQzrpHNuOnnJbeDRwemQlWxxnf0g5R9FglWLhAdzF
	 LIPOqHODMOESzz7fmspFqSpnoK/7ZUR8UC1MNe2GdS/dbziyuBC+bpAY08pgwa0JNc7G2
	 1tM8NWIUsuqlTZaKQRAcjaPpoU/hCcdi3OtWnX+4+0oMxCpqXl1JRv8mk7KJjPpBQPVJn
	 SAsR42j/o4/y2tqew00O7qjsi711tJhuu3LQjp9QEZN23bfdEICAb2fPcyoZY9MQYuPkK
	 HHCyRtTAzwMNYRhjMRjCE8zu0f1+gsbG0H5tL5UYrg4ytD8aKMeyEEVa6kTMgBGhk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662379;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=n8+Sj0CCYWoYf+ZF6DnqvTI4MnMuz/0bmo8tAxR16mk=;
	b=Nkjs6jLloBydd+tPclpp8lEFLJfZ0j5raYDFX7IMZUzNu/dfO7IldlWz9U9lkElJ4tzG
	 lr0u0OASwe2LHm5c5hIwW9SGFX+Xnfdt79fQKwtoBl2c1ORPst/iABZ9D3rA/XDBA0dWl
	 qldyNglmPyP2evgResrA06vp1TtjAgaznXRkhDFYOaO9dkpUekISaITiauQlK0jcA1rf4
	 7FNKimksdJTMX/hkTZ3SG0cNU3DAKrjZGHUfncpMRj32CV58/Yi2ZvKiO/Oo5fLCUuSEE
	 Wa1CAz478oW30E7U93O0dXQVWeVAZPs5Jr66eGg4PUAmv0YYB56+ETLi1PM3ZhTxMZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX00F78F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C70606A692
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX00F78F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A60A91F000E7;
	Wed, 30 Dec 2026 20:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662379;
	bh=n8+Sj0CCYWoYf+ZF6DnqvTI4MnMuz/0bmo8tAxR16mk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OX00F78F1rwFc8wYZDmmYQoCSJPE/HVjFnT+Ow/RrhVC3rBsdUu/66ti9S9PJwnr1
	 tMqpCh3b6tBnWauNYj13E6KszQViAqApiZhOuIrg1jgG89hjd3hM996CkyBt4RouN0
	 hRzbuNDFt7FZPpFnCMJMoajAfpOHZ8b94P6OrJmqhE8NWzar9mD23SRDpLyzAOYFwS
	 Ds/raWRRpveC7XfxXJGKAJrx8WRJEcar360u0Ujih5cWzTPK4Jc2iHqqqs6m+Qr8yp
	 3ehx4P09uWV/niUtjuVDYb2U5eQpBeGtrrIGrAfy7TgoP9yEpgolApWVIdqraoPLGJ
	 oSzOGOuPRz7Yg==
Subject:
 Re: [PATCH net] net/sched: cls_route: store fastmap entries under the full id
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org
Date: Wed, 30 Dec 2026 20:26:18 +0000
Message-ID: <179866237824.2435140.17053245050027701622@kernel.org>
In-Reply-To: <20261228212134.413346-1-omermetekaya0@gmail.com>
References: <20261228212134.413346-1-omermetekaya0@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] route4_classify() in net/sched/cls_route.c reads dst->tclassid
  into `id` at line 147 and uses that value for the fastmap check and…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but `route fromif
  DEV` filters in net/sched/cls_route.c only match when DEV's ifindex is…
- [Medium] This problem wasn't introduced by this patch, but an in-flight
  route4_classify() can store a stale fastmap entry after…
- [Medium] This problem wasn't introduced by this patch, but
  route4_classify() in net/sched/cls_route.c calls inet_iif(skb) at line…

--

net/sched: cls_route: store fastmap entries under the full id

This commit changes the fastmap key used by route4_classify() from the local
id, whose lower half may already have been cleared for the wildcard pass, to
dst->tclassid. The intent is that results from the wildcard pass are cached
under the realm that later lookups will actually use.

> diff --git a/net/sched/cls_route.c b/net/sched/cls_route.c
> index 6f8b4a98bb842..b1279a5980c4b 100644
> --- a/net/sched/cls_route.c
> +++ b/net/sched/cls_route.c
> @@ -125,7 +125,7 @@ static inline int route4_hash_wild(void)
>  		}						\
>  		return r;					\
>  	} else if (!dont_cache)					\
> -		route4_set_fastmap(head, id, iif, f);		\
> +		route4_set_fastmap(head, dst->tclassid, iif, f); \

[Severity: Medium]
Can this second load of dst->tclassid return a different value from the one
route4_classify() used for the lookup?

The fastmap check and the filter walk use the value read earlier:

	id = dst->tclassid;

The key is now read again here, and also in the ROUTE4_FAILURE store at the
end of route4_classify().

In net/ipv4/route.c, rt_set_nexthop() makes the rtable visible to other CPUs
before tclassid is final:

	rt->dst.tclassid = nh->nh_tclassid;
	...
	if (unlikely(fnhe))
		cached = rt_bind_exception(rt, fnhe, daddr, do_cache);
	else if (do_cache)
		cached = rt_cache_route(nhc, rt);
	...
	set_class_tag(rt, res->tclassid);
	...
	set_class_tag(rt, itag);

With an ip rule that sets realms X, a route without a realm of its own, and
itag == 0, could this happen?

CPU0
rt_set_nexthop()
   rt->dst.tclassid = 0
   rt_cache_route()

CPU1
route4_classify()
   id = dst->tclassid (0)
   walks the table for realm 0

CPU0
   set_class_tag() changes tclassid to X

CPU1
   route4_set_fastmap(head, dst->tclassid, ...) stores the realm 0 result
   under X

Later packets with realm X and the same iif would then get the wrong class,
or a false miss, until the slot is overwritten or the fastmap is reset.

Before this patch the key always came from the single snapshot in id.

Would it be better to save the full id in a local variable before it is
masked, ideally with the initial load done via READ_ONCE(), and pass that
variable to both route4_set_fastmap() calls?

>  	return 0;						\
>  }
>  
> @@ -194,7 +194,7 @@ TC_INDIRECT_SCOPE int route4_classify(struct sk_buff *skb,
>  	}
>  
>  	if (!dont_cache)
> -		route4_set_fastmap(head, id, iif, ROUTE4_FAILURE);
> +		route4_set_fastmap(head, dst->tclassid, iif, ROUTE4_FAILURE);

[Severity: Medium]
This is a pre-existing issue, but can an in-flight route4_classify() store a
stale result here after route4_change() has linked a new filter and reset the
fastmap?

The filter walk runs under RCU without fastmap_lock. The lock is only taken
later in route4_set_fastmap(), where the check is:

	if (f == ROUTE4_FAILURE || !f->dying) {

This accepts ROUTE4_FAILURE, and any live but less specific filter, even if
the table changed after the walk:

CPU0
route4_classify()
   walks the table for realm R, finds no match

CPU1
route4_change()
   rcu_assign_pointer(*fp, f);
   route4_reset_fastmap(head, fold);

CPU0
   route4_set_fastmap(..., ROUTE4_FAILURE)

Packets with realm R and the same iif would then bypass the new filter until
the slot is overwritten or the fastmap is reset again.

The patch does seem to widen the exposure. ROUTE4_FAILURE and second-pass
results used to be stored under id & ~0xFFFF, so lookups for realms with a
non-zero low half did not hit them. They are now stored under the full id.

Could a generation counter, sampled before the walk and checked under
fastmap_lock before storing, close this?

>  failure:
>  	return -1;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but do route fromif filters only
match when the ifindex is a multiple of 16?

route4_change() picks the bucket for a new filter with:

	h = from_hash(f->handle >> 16);

For a fromif handle, from_hash() returns:

	return 16 + (id & 0xF);

route4_classify() searches the bucket given by route4_hash_iif():

	return 16 + ((iif >> 16) & 0xF);

inet_iif() normally returns a plain ifindex, and route4_policy caps
TCA_ROUTE4_IIF at 0x7FFF. For any ifindex a filter can name, the lookup
therefore always uses bucket 16.

A filter for ifindex 2 is linked into bucket 18, so it is accepted and dumped
correctly but never visited by route4_classify(). The resulting miss, or the
result of a less specific filter, is then cached by the route4_set_fastmap()
calls changed in this patch.

The existing fromif test in tc-tests/filters/route.json (6573) only checks
the filter dump, so it would not notice this.

Should route4_hash_iif() return 16 + (iif & 0xF) to match from_hash(), as a
separate patch?

[Severity: Medium]
This is also a pre-existing issue, but what does route4_classify() use as the
input ifindex when the skb carries an IPv6 dst?

The dst is only checked for NULL before this call:

	iif = inet_iif(skb);

inet_iif() treats the dst as a struct rtable:

	if (rt && rt->rt_iif)
		return rt->rt_iif;

On 64-bit builds, rt_iif in struct rtable overlaps the first four bytes of
rt6i_dst.addr in struct rt6_info. For filters attached with protocol ipv6 or
all, IPv6 prefix or address bytes would then be used for fromif matching and
as part of the fastmap key.

For example, a route to 2000::/3 gives an apparent ifindex of 32 on
little-endian.

Can this miss the real input interface, or match an unrelated fromif filter?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228212134.413346-1-omermetekaya0%40gmail.com
