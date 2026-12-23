Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040163;
	b=gmMesW/K/6VlLlYZXL4t5BRp6SPbeEw4rHjqh0Nut5RBWH2+ZfS5IgeD0IohkMIs9GM0
	 KSoHAQMyQKiVuc0Fm5Wfcu/wMZR1gDQNsUYzmQYQ+XsSv+nhDtuAnxb/jC+p8eoUFsASE
	 lCrh0tbuUO93o0okZx04gkBoEVRTpuzeukvaCqdbWaec1/movWfYYylZdfeaGGAoQVKpa
	 FKsiSWtO2jI9wo1GL16aMrnnnTkreITBWQbIrxZuEUk6cGeRE6rcx5pGnSgKgyeglG04z
	 s9S1xB4djqrI9bhXMxfkPxEEa3/kRPkyZQw98QGTlGfXAwK5zbOG2ECROm1rtr1jlQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040163;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zMwtFK+0vzHRrkGccaw1bJ8RA773Qcyg51GBbOfY2pA=;
	b=gM32tchDY+Wj1F5m9RUHDE873z0TIakSU8wxtrbkJ4XpTSaiRISpPjfejmznh5mpzfpo
	 0+ikuDw6oZj6w0toPD8dd6ulS8m03+T2Hfl7q1K0b88s/SCluO+fowxoJxzr1OSsXn7kF
	 K+fGSNxLbxiFaJAW6feu4DYZEv1/a50wvu+vrkj01rYxQ8B4h4LMq3nAIdTjn/YMGsQFt
	 FljWoyUV2/0ROqsORbSOraNrkovQ+9ungdjtm7vnoAEtNA/wvployJCn7CHAkVphMW/ku
	 ldkw6IlDGdxF+VYzn/e3GQal5jWSxZgPg1TUNhHlNw3U8diHdRfGwQBvTs+1g+/GEDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEgMcyJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474EF606A31A;
	Wed, 23 Dec 2026 15:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEgMcyJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D29E21F000D9;
	Wed, 23 Dec 2026 15:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798040162;
	bh=zMwtFK+0vzHRrkGccaw1bJ8RA773Qcyg51GBbOfY2pA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gEgMcyJZGx1ym1LHl+1iHwX1runithRyfPUEXwEelxVurXO1pPjY9eHv9Luyzr1f6
	 1ThgrxH3Xsueorg4hRV1xlJ/dw/tHTVIzqio9wQrxL2wlYZfg70NmvBGNVPOqO9Esg
	 5+ml58uO3oylkhR/nl/pBZk6nTugLM+Aq+lohg6iRZlNgitU0x3Uumim4K0lFQrr2c
	 7nUoHfNjr5nGdxsAqava2MmiaDQK3KhnWVjnRZziapH8oXsXHQYQV0/tovljcVduDH
	 +1S/ewWEY9lsXjJH0FiyN3W/OJA3u/tHUeje99YJy5dzPTPnex83Mf0LdqvceTPP5W
	 9h0smD2S6loyg==
Subject: Re: [PATCH net v2 1/2] udp_tunnel: bypass dst_cache when outbound
 XFRM policies match sport
From: netdev-bot+sashiko@kernel.org
To: enno@nerdworks.de
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev, pabeni@redhat.com,
 kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, willemb@google.com, kuniyu@google.com,
 antony.antony@secunet.com, mark.d.gray@redhat.com, qiuyu.xiao.qyx@gmail.com,
 b.galvani@gmail.com, linville@tuxdriver.com
Date: Wed, 23 Dec 2026 15:36:01 +0000
Message-ID: <179804016134.179043.17349624725245498232@kernel.org>
In-Reply-To: <20261220053559.16002-2-enno@nerdworks.de>
References: <20261220053559.16002-2-enno@nerdworks.de>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Publish-before-count race in xfrm_policy_insert() lets a plain
  route chosen by a new sport-selective bypass policy into the port-…
- [High] The patch has a check-then-cache gap: a sport-selective bypass
  policy can be inserted and deleted while a single tunnel lookup is in…
- [Medium] The dst_cache bypass is netns-wide and very broad, and the
  commit message understates what it costs.
- [Medium] When no outbound policy has a sport selector, the only
  remaining guard is xfrm_dst_has_sport_selector()…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the same
  root cause the commit names ("dst_cache is not keyed by source port")…

--

udp_tunnel: bypass dst_cache when outbound XFRM policies match sport

This commit adds a per-netns count of outbound SPD and socket XFRM
policies whose selector has a non-zero sport_mask. While that count is
non-zero, udp_tunnel_dst_lookup() and udp_tunnel6_dst_lookup() skip the
dst_cache. Caching is also skipped when an xfrm_state in the returned
bundle has a sport_mask in its selector.

> diff --git a/include/net/xfrm.h b/include/net/xfrm.h
> index 47aae21ea1cb1..2cbbc77f1ea61 100644
> --- a/include/net/xfrm.h
> +++ b/include/net/xfrm.h
> @@ -1120,6 +1120,28 @@ static inline struct dst_entry *xfrm_dst_child(const struct dst_entry *dst)
>  	return NULL;
>  }
>  
> +static inline bool xfrm_has_out_sport_policy(const struct net *net)
> +{
> +#ifdef CONFIG_XFRM
> +	return READ_ONCE(net->xfrm.policy_out_sport_count) > 0;
> +#else
> +	return false;
> +#endif
> +}

[Severity: Medium]
Is this check broader than intended? __xfrm_policy_link() counts any
outbound SPD or socket policy with selector.sport_mask set. It does not
look at protocol, family or addresses. For example:

  - an unrelated 'proto tcp sport 179' policy turns off caching for every
    vxlan/geneve/bareudp device in the netns
  - an IPv6-only policy turns off IPv4 tunnel caching
  - a sport-selective IP_XFRM_POLICY on any user socket turns it off too.
    udp_tunnel_dst_lookup() calls ip_route_output_key() with no socket,
    so it can never use socket policies. The IPv6 helper only passes the
    tunnel's own kernel socket.

The commit message says:

    Normal deployments without sport-selective outbound XFRM policies stay on
    the cached fast path with a single READ_ONCE() check.

The OVS ovs-monitor-ipsec + Libreswan setup named in the commit message
installs an outbound 'sport 6081' policy, so the count never drops to
zero there. Doesn't every encapsulated packet on that setup then take the
slow path for good? That means a full FIB lookup plus xfrm_lookup() per
packet. When a policy with templates matches, it also means a new bundle
from xfrm_resolve_and_create_bundle() per packet.

The follow-up commit "geneve: avoid emitting outer source port equal to
destination port" does not seem to change this bypass.

Could the commit message describe this cost? Alternatively, could the
gate be narrowed, for example to UDP, to the matching family, or to SPD
policies only for the IPv4 path?

> +
> +static inline bool xfrm_dst_has_sport_selector(const struct dst_entry *dst)
> +{
> +#ifdef CONFIG_XFRM
> +	const struct dst_entry *iter;
> +
> +	for (iter = dst; iter && iter->xfrm; iter = xfrm_dst_child(iter)) {
> +		if (iter->xfrm->sel.sport_mask)
> +			return true;
> +	}

[Severity: Medium]
Can this walk see sport-constrained SAs that simply were not picked for
this flow? It only looks at the states in the bundle returned for the
current sport.

xfrm_state_look_at() matches x->sel against the flow, including
fl4_sport/fl6_sport. Among the matching states it prefers the newest:

net/xfrm/xfrm_state.c:xfrm_state_look_at() {
    ...
		if ((x->sel.family &&
		     (x->sel.family != family ||
		      !xfrm_selector_match(&x->sel, fl, family))) ||
		    !security_xfrm_state_pol_flow_match(x, pol,
							&fl->u.__fl_common))
			return;
    ...
		     (*best)->curlft.add_time < x->curlft.add_time))
			*best = x;
    ...
}

Take a policy without a sport selector whose template matches two SAs:

  SA1: newer, selector limited to sport X
  SA2: older, any-port selector

A flow with sport Y resolves to SA2. That bundle has no sport_mask, so it
gets cached. A later flow with sport X then gets the cached SA2 bundle,
while an uncached lookup would pick SA1.

The SA used then depends on which flow filled the cache first. The SPI,
output mark (and so the outer routing), encapsulation and algorithms can
all differ. Traffic stays encrypted, because SA2 still satisfies the
template.

Is that the intended behaviour of the new state check?

> +#endif
> +	return false;
> +}

[ ... ]

> diff --git a/net/ipv4/udp_tunnel_core.c b/net/ipv4/udp_tunnel_core.c
> index 29581c94fdcf8..56f1002265221 100644
> --- a/net/ipv4/udp_tunnel_core.c
> +++ b/net/ipv4/udp_tunnel_core.c

[ ... ]

> @@ -234,6 +235,8 @@ struct rtable *udp_tunnel_dst_lookup(struct sk_buff *skb,
>  	struct flowi4 fl4;
>  
>  #ifdef CONFIG_DST_CACHE
> +	if (dst_cache && xfrm_has_out_sport_policy(net))
> +		dst_cache = NULL;
>  	if (dst_cache) {
>  		rt = dst_cache_get_ip4(dst_cache, saddr);
>  		if (rt)
> @@ -263,7 +266,8 @@ struct rtable *udp_tunnel_dst_lookup(struct sk_buff *skb,
>  		return ERR_PTR(-ELOOP);
>  	}
>  #ifdef CONFIG_DST_CACHE
> -	if (dst_cache)
> +	if (dst_cache && !xfrm_has_out_sport_policy(net) &&
> +	    !xfrm_dst_has_sport_selector(&rt->dst))
>  		dst_cache_set_ip4(dst_cache, &rt->dst, fl4.saddr);

[Severity: High]
What happens if a sport-selective policy is both inserted and deleted
while this lookup is in flight? Neither xfrm_has_out_sport_policy()
sample in udp_tunnel_dst_lookup() is tied to the policy set the route
lookup actually used:

  1. The first check reads 0 and the cache misses.
  2. A higher-priority 'sport P allow' policy is fully inserted:
     published, count++, rt_genid_bump_ipv4().
  3. ip_route_output_key() runs after the bump, so the rtable carries
     the current genid. xfrm_lookup() matches the allow policy and
     returns the plain dst_orig.
  4. The policy is fully deleted, through xfrm_policy_delete(), a flush,
     a delete by index or selector, or hard lifetime expiry.
     __xfrm_policy_unlink() drops the count back to 0.
  5. The second check reads 0, and xfrm_dst_has_sport_selector() returns
     false because the plain route has no ->xfrm. dst_cache_set_ip4()
     caches the plain route.

Neither __xfrm_policy_unlink() nor xfrm_policy_kill() bumps rt_genid.
Would the cached plain route then be used for flows that should match a
remaining dport-only ESP policy, sending them in cleartext? The same
sequence applies to udp_tunnel6_dst_lookup().

On non-RT kernels this needs a long interrupt or vCPU preemption on the
transmitting CPU. On PREEMPT_RT the BH section is preemptible, so the
window can be long.

Would bumping rt_genid in __xfrm_policy_unlink() for sport_mask policies,
or checking a generation counter before dst_cache_set_*(), close this?

[Severity: Medium]
This isn't a bug introduced by this patch, but the same root cause
("dst_cache is not keyed by source port") also seems to affect
sport-selective policy routing. This check does not cover it.

fib4_rule_match() matches on the flow's sport:

net/ipv4/fib_rules.c:fib4_rule_match() {
    ...
	if (!fib_rule_port_match(&rule->sport_range, rule->sport_mask,
				 fl4->fl4_sport))
		return 0;
    ...
}

IPv6 fib rules behave the same way. With no sport-selective XFRM policy
installed, the route chosen for the first flow is still cached here and
reused for every later sport. A rule such as 'ip rule add ipproto udp
sport 6081 table X' can then be bypassed. The same applies to
udp_tunnel6_dst_lookup().

A per-netns counter already exists: net->ipv4.fib_rules_require_fldissect,
incremented in fib4_rule_configure(), with an IPv6 counterpart. Could the
same gate check it as well?

>  #endif
>  	*saddr = fl4.saddr;

[ ... ]

> diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
> index d2e938d4db9aa..06d706189fd07 100644
> --- a/net/xfrm/xfrm_policy.c
> +++ b/net/xfrm/xfrm_policy.c
> @@ -2326,6 +2326,11 @@ static void __xfrm_policy_link(struct xfrm_policy *pol, int dir)
>  
>  	list_add(&pol->walk.all, &net->xfrm.policy_all);
>  	WRITE_ONCE(net->xfrm.policy_count[dir], net->xfrm.policy_count[dir] + 1);
> +	if ((dir == XFRM_POLICY_OUT ||
> +	     dir == XFRM_POLICY_MAX + XFRM_POLICY_OUT) &&
> +	    pol->selector.sport_mask)
> +		WRITE_ONCE(net->xfrm.policy_out_sport_count,
> +			   net->xfrm.policy_out_sport_count + 1);

[Severity: High]
Can a tunnel lookup see the new policy before it sees this increment?
xfrm_policy_insert() makes the policy visible to RCU readers first. Only
after that does it update the count and bump the route genid:

xfrm_policy_insert()
    xfrm_policy_insert_list()   /* hlist_add_*_rcu() */
      or xfrm_policy_inexact_insert()
    __xfrm_policy_link()        /* policy_out_sport_count + 1 */
    rt_genid_bump_ipv4() / rt_genid_bump_ipv6()

udp_tunnel_dst_lookup() and udp_tunnel6_dst_lookup() read the count with
a plain READ_ONCE(), with no lock and no barrier. Take a dport-only ESP
policy, a higher-priority 'sport P allow' policy being inserted, and a
cold per-CPU cache:

CPU1 (udp_tunnel6_dst_lookup)          CPU2 (xfrm_policy_insert)
xfrm_has_out_sport_policy() == false
                                       hlist_add_head_rcu()
ip6_dst_lookup_flow()
  xfrm_lookup() matches 'sport P allow'
  and returns the plain dst_orig
xfrm_has_out_sport_policy() == false
                                       __xfrm_policy_link()
                                         policy_out_sport_count++
                                       rt_genid_bump_ipv6()
dst_cache_set_ip6()
  rt6_get_cookie() reads the new sernum

The cookie is read when the entry is set, after the flush, so the entry
keeps passing ip6_dst_check() on any architecture. For IPv4 the same
window exists on weakly ordered CPUs, where the reader can see the new
rt_genid but still read a count of 0.

While the count is non-zero, the bad entry is never used. When the sport
policy is later removed, __xfrm_policy_unlink() drops the count to 0, but
nothing bumps rt_genid. Only xfrm_policy_insert() and xfrm_set_default()
do that, and xfrm_policy_kill() only bumps policy->genid.
dst_cache_get_ip4()/dst_cache_get_ip6() then return the cached plain
route for every flow on the tunnel. Flows that match the remaining
dport-only ESP policy go out in cleartext.

Isn't that case 3 from the commit message again? Would any of these
close the window:

  - raising the count before the policy is published, with paired
    barriers
  - bumping rt_genid when a sport policy is unlinked
  - sampling a generation counter before the lookup

>  	xfrm_pol_hold(pol);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220053559.16002-1-enno%40nerdworks.de
