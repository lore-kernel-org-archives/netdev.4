Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436533;
	b=qF5arQoT35gkrBUGiR0NmtCwxl4Nb5gsQfUB4ElJPTKXSOGdJEZjE7CidG9GdhChCD47
	 aOln0QcG50TIJvGbgsB/VyucRctRuNAmI5oob/Nd9xO6Y+QNEcYVTOzI96S42InApOcoc
	 ry6ka1l98GysxMppTPOfTgvQtPCjKZ0FPYhMuaGmQ8nfs/6gexV8GMmhxT/zMD8xFQsiC
	 Bh68Yd3GPYKe4AtTaa+vwGul0+o9h7Uf/s550rXkTdxxARCFQTycqgBpayZBd4Lkmx6en
	 9Bf0OSH9f6PblpFHvuK4YVr/l+0OZ171oEAmD4CRhgm98dgSm3toGjohHIMohJVO8Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436533;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HkKVgTNvJV+k/62PA1y/FCUfShLfHdZRQxOSr2Tskwg=;
	b=P0DHHC8xhyCVjMBTgxlEe+p8ufhrg5G/vhQwpCybsIdUbJ/DlUc/6fChuaVR8n/LiJqa
	 TvCRGRfBOk7B6wsq8dXRLZyfrvRJX3TyGOirghXYWtI09Ldx9vTXLZ8ruM1pg07bxS8v8
	 BnLARDQhXuzaeBQ3V5c2RUMO6iQ/zxWxozIXyymi22Pc9AT8djHmMs/8V+L0/QMP4z2v7
	 nEDjhZQ7AtmIUlicPU3UfODC2dI5qXwG2hE1pggVGJ7ikt7kz3IwRdxREudA1Je4gNMsn
	 WMlmV/vMjnnjioUbOL5srYLQmjRzdAHvNgvjG8RA+Yid2vSXKSRVsTMEYjT91QEwh9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4DJntiv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6580606A32D;
	Wed, 16 Dec 2026 15:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4DJntiv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829A71F00936;
	Wed, 16 Dec 2026 15:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436533;
	bh=HkKVgTNvJV+k/62PA1y/FCUfShLfHdZRQxOSr2Tskwg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K4DJntivMiFbV21y2yASobiZbcde9RYlZkA2O4zkvmRUXnql8akeSbSnUt+kcw8SA
	 EaQRCEgkNaMMbbQgG+O0ThuCMuCg6lin+Q5H3pAh8O4AhwX9v/ic3CTxqTj7WqhXEv
	 MCOtQuGlj+xSDviUSOoW26ZLdm4EkYmLA/cWacOkM7Y7iSz2I+FLVSrMnxAwtBiAvU
	 L923M4Twcn9U7/mqx25BKp77v7+FxlxPscNOYKmmi5tDOVjW0Q6Xl7ysR067SrAD47
	 enUPbMf2bpTNdBC+KEyW+k+3W1n63uBbQe3FlL0L70qUjRudJlmavyUnnWwGZGayv6
	 q9B5dmMu3w7eQ==
Subject: Re: [PATCH net 1/2] udp_tunnel: do not cache sport-dependent xfrm dst
 in dst_cache
From: netdev-bot+sashiko@kernel.org
To: enno@nerdworks.de
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev, pabeni@redhat.com,
 kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, willemb@google.com
Date: Wed, 16 Dec 2026 15:55:32 +0000
Message-ID: <179743653205.3136.4025826860560223407@kernel.org>
In-Reply-To: <20261215154733.45018-2-enno@nerdworks.de>
References: <20261215154733.45018-2-enno@nerdworks.de>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix only covers part of the bug class it claims to close.
- [Medium] The Fixes: tags (72fc68c6356b "ipv4: add new arguments to
  udp_tunnel_dst_lookup()" and 946fcfdbc5b9 "ipv6: add new arguments to…

--

udp_tunnel: do not cache sport-dependent xfrm dst in dst_cache

This patch skips dst_cache_set_ip{4,6}() in udp_tunnel_dst_lookup() and
udp_tunnel6_dst_lookup() when the returned xfrm_dst bundle has a transform
or matched policy whose selector constrains sport_mask. To walk the bundle,
it adds a new helper, xfrm_dst_has_sport_selector(), in include/net/xfrm.h.

> Fixes: 72fc68c6356b ("ipv4: add new arguments to udp_tunnel_dst_lookup()")
> Fixes: 946fcfdbc5b9 ("ipv6: add new arguments to udp_tunnel6_dst_lookup()")

[Severity: Medium]
Are these the right commits for the Fixes: tags?

Both commits only added the sport/dport (and related) parameters to the
generic helpers, so that geneve and vxlan could be converted to use them.
They carried the existing behaviour over unchanged.

Passing the per-flow sport to the lookup and then caching the result in
the port-agnostic dst_cache seems to come from 34beb2159451 ("geneve: add
transport ports in route lookup for geneve"). That commit added this to
geneve_get_v4_rt() and geneve_get_v6_dst() in drivers/net/geneve.c:

    fl4->fl4_sport = sport;
    ...
    fl6->fl6_sport = sport;

Both functions were already caching the result:

    if (use_cache)
        dst_cache_set_ip4(dst_cache, &rt->dst, fl4->saddr);
    ...
    if (use_cache)
        dst_cache_set_ip6(dst_cache, dst, &fl6->saddr);

With the current tags, stable trees older than v6.7 that carry
34beb2159451 will look unaffected. The Geneve IPsec setups described in
the commit message would then not get a backport.

Would Fixes: 34beb2159451 be more accurate here?

> diff --git a/include/net/xfrm.h b/include/net/xfrm.h
> index 47aae21ea1cb1..4a87be552a3a5 100644
> --- a/include/net/xfrm.h
> +++ b/include/net/xfrm.h
> @@ -1120,6 +1120,28 @@ static inline struct dst_entry *xfrm_dst_child(const struct dst_entry *dst)
>  	return NULL;
>  }
>  
> +static inline bool xfrm_dst_has_sport_selector(const struct dst_entry *dst)
> +{
> +#ifdef CONFIG_XFRM
> +	const struct dst_entry *iter;
> +
> +	for (iter = dst; iter && (iter->xfrm || (iter->flags & DST_XFRM_QUEUE));
> +	     iter = xfrm_dst_child(iter)) {

[Severity: High]
Can sport-dependent lookup results still end up in the port-agnostic
dst_cache?

This loop only runs while iter->xfrm or DST_XFRM_QUEUE is set. For a
plain rtable or rt6_info the helper returns false right away, and the
caller caches the route.

xfrm_lookup_with_ifid() in net/xfrm/xfrm_policy.c returns a plain dst in
two cases. The first is when no policy matched this sport:

	if (!(flags & XFRM_LOOKUP_ICMP)) {
		dst = dst_orig;
		goto ok;
	}

The second is when the matched policy has no templates (allow/bypass):

	} else {
		/* Flow passes untransformed */
		dst_release(dst);
		dst = dst_orig;
	}

In the second case, the bundle that held the matched policy (which may be
sport-constrained) is released before the function returns.

How can the helper see that matched policy, as the commit message
describes?

The helper also can't see sport policies that didn't match this packet
but would match other sports.

These configurations still seem reachable:

A) The SPD only has "udp sport P -> ESP". The first packet on a CPU has
sport != P, so udp_tunnel_dst_lookup() caches the plain route. Later
packets with sport == P hit the cache and go out in cleartext.

B) A higher-priority "sport P allow" policy sits above "dport 6081 ESP".
One packet with sport P caches the bypass route. Until the entry is
invalidated, every later packet on that CPU skips ESP, whatever its
sport.

C) A dport-only bundle (sport_mask == 0) is cached. Later packets whose
sport should select a higher-priority sport-specific block policy, or a
policy with a different SA, reuse that bundle instead.

On a cache hit, neither function redoes the lookup for the current
sport:

udp_tunnel_dst_lookup() {
	...
		rt = dst_cache_get_ip4(dst_cache, saddr);
		if (rt)
			return rt;
	...
}

dst_cache_get_ip6() in udp_tunnel6_dst_lookup() has the same pattern.

Geneve, vxlan and bareudp derive the outer sport with udp_flow_src_port()
from the inner flow. Whoever controls the inner flows can therefore pick
which result gets cached.

Would a different approach work better? Some options:

  - include sport in the cache key
  - skip caching when the netns has any sport-selective output policy
  - stop passing the per-flow sport to a cached lookup

The second patch in the series (geneve: avoid emitting outer source port
equal to destination port) doesn't touch the caching logic. Does this gap
remain at the end of the series?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215154733.45018-1-enno%40nerdworks.de
