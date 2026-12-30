Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652894;
	b=sC5WNaZDpRgoxpnzAjk2FQIfA9jl2UR29+Og55wxfPvKnZEsyqCFuo029CxebhFmP9tv
	 9UU7yW63qbHril2tBTxG28TY3KwieB9NBYGtXlhL/XQaUo4xKoIm0VP3b39mBlwu2e008
	 nZZxdfUta3+NLOiRqptd98yEeR6QVtBR4UWP9wIadEXsKInhsIBE0+daOE2o2E4DKbB3O
	 knguvpupheI0qIrKX90azjjc0BCttHkeTkW1nIyAedwoC6IsriEhana6pEe8sA6/Urgzn
	 waBF7JtSTquqY8dS88xuzUz08jnsUT4aCQsijwInV0bhvcB/gNi2MUJ+aPDa+s4r6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652894;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BzAx5l3Zn3VHNfHyj06DNKoI42eIRBvBoGNszwY4ZzA=;
	b=XBGKwiryqRko4mzjC6lJcLc94tc4TXEk9eS8nsmRMlctdZn3lDJ/p/KV8GpPvxNBgmD+
	 uG+i97KZ1VjSBmu/Pi4+WYr73TWBKbs947rXnTdzpetksHCUa/DntlgNTJCSZnS1AQJmQ
	 HyXZFIw5RTu9UVY1C90CANPVLdKUvynrd3kpltUr+TUmyjy4dWfQlbugk+JQ+CkyZqTJN
	 uFVbq5HGj0EaGX6xHbhRP2HlwVkbjXFKcdbSvzVAcvwOe6cACfS5zxAh1dOMISAqFhEFi
	 dXwtwAIf28nVIxUZ84FFyflT3YrO7+a2fK5Rquzk3xqdSku6VyaB+8hWCaJw6FmavHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0yOA7xY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E4D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0yOA7xY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EDB11F000C2;
	Wed, 30 Dec 2026 17:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652894;
	bh=BzAx5l3Zn3VHNfHyj06DNKoI42eIRBvBoGNszwY4ZzA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=o0yOA7xYNIE8uQ2mwIcbDeLyaeLVDj1yy2nTAXHQjQ+34x+TM8hOOABoS4dCPapqR
	 QKSbeghq86pqsbtZaJO9RQUoMSg8TKwZe72B2jaM1QMg5ehiFYfbdGkaJUHmI8L6rg
	 mgaskR9tJB0tLxruUIjd4GELJEQogsj04nPRjIWpB3oGM8z6GD3x/pN2XYVImrJNzc
	 F0uo9F77pUwzGm0RaVa6bIMdW6rtg2jSNVPDRBj22hKOQ3Ujt8UeG6SwIzC+pXe2Rx
	 edLU+X+7ARljsTeK5zmOsnoac/7gZ6B2Wj3IzA7u7zyiQKeiZQDB0HqHD+D1ceV/82
	 bsZggvCIkWdmg==
Subject: Re: [PATCH net v2 1/1] ipv6: icmp: set selectors before preferred
 source lookup
From: netdev-bot+sashiko@kernel.org
To: weir@nebusec.ai
Cc: netdev@vger.kernel.org, idosch@nvidia.com, dsahern@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, code@timstallard.me.uk, vega@nebusec.ai,
 zzyy19904204639@163.com
Date: Wed, 30 Dec 2026 17:48:13 +0000
Message-ID: <179865289300.2435140.16655826646337563324@kernel.org>
In-Reply-To: <3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639@163.com>
References: <3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639@163.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new VRF check in icmpv6_rt_has_prefsrc() (net/ipv6/icmp.c)
  looks at a different device from the code that later accepts or…
- [Medium] icmpv6_rt_has_prefsrc() (net/ipv6/icmp.c) treats any non-zero
  address from rt6_get_prefsrc() as a valid preferred source.

Unanswered issues:
- [Medium] icmpv6_rt_has_prefsrc() in net/ipv6/icmp.c is meant to be a
  read-only probe, but it passes the live reply flow to…

--

ipv6: icmp: set selectors before preferred source lookup

This commit makes icmp6_send() fill in the mark, output interface, ICMP
type/code, UID and multipath hash before it probes for a route preferred
source. It also makes icmpv6_rt_has_prefsrc() ignore a preferred source when
the route device belongs to a different VRF master, so that the source is
selected from the ingress device instead.

> diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
> index 7bba9d3932953..27dba036f3981 100644
> --- a/net/ipv6/icmp.c
> +++ b/net/ipv6/icmp.c
> @@ -246,10 +246,13 @@ static bool icmpv6_rt_has_prefsrc(struct sock *sk, u8 type,
>  	dst = ip6_route_output(net, sk, fl6);
>  	if (!dst->error) {
>  		struct rt6_info *rt = dst_rt6_info(dst);
> +		int l3mdev = fl6->flowi6_l3mdev;
>  		struct in6_addr prefsrc;
>  
>  		rt6_get_prefsrc(rt, &prefsrc);
> -		res = !ipv6_addr_any(&prefsrc);
> +		res = !ipv6_addr_any(&prefsrc) &&

[Severity: Medium]
Can this accept a preferred source that has already been invalidated?

When a preferred address is deleted, fib6_remove_prefsrc() in
net/ipv6/route.c clears only the prefix length and leaves the old address in
place:

	/* remove prefsrc entry */
	rt->fib6_prefsrc.plen = 0;

rt6_get_prefsrc() copies fib6_prefsrc.addr without looking at plen, so
icmpv6_rt_has_prefsrc() still returns true and icmp6_send() skips the
ingress device fallback.

ip6_route_get_saddr() then rejects the same preferred source because it does
check plen, and selects an address for the egress device instead:

	if (f6i && f6i->fib6_prefsrc.plen && same_vrf)
		*saddr = f6i->fib6_prefsrc.addr;

This would happen after adding a route with "src X", deleting X while the
route remains, and then triggering an ICMPv6 error for a forwarded packet,
such as hop limit exceeded.

The plen mismatch predates this patch, but the rewritten condition adds the
same_vrf half of the ip6_route_get_saddr() test without the plen half.

Should rt6_get_prefsrc() return in6addr_any when plen is 0?

> +		      (!l3mdev ||
> +		       l3mdev_master_ifindex_rcu(dst_dev_rcu(dst)) == l3mdev);

[Severity: High]
Is dst_dev_rcu(dst) the right device for this check when the route uses a
nexthop group?

The dst device comes from the nexthop chosen by the multipath hash in
fib6_select_path():

	nexthop_path_fib6_result(res, fl6->mp_hash);

The check that later decides whether the preferred source is used is in
ip6_route_get_saddr(), and it takes the device from fib6_info_nh_dev(f6i).
For a group, that resolves through nexthop_fib6_nh() to member 0, whatever
the flow hash:

	nh = nexthop_mpath_select(nh_grp, 0);

fib6_check_nexthop() doesn't appear to require group members to share an L3
domain, so the two checks can disagree for a route in VRF red.

Case A, group {nh1 on a default VRF device, nh2 on a red device} with a
default VRF preferred source, flow hashed to nh2:

  icmpv6_rt_has_prefsrc() sees a red device and returns true
  icmp6_send() skips the ingress device fallback
  ip6_route_get_saddr() sees the nh1 device, rejects the preferred source
  and selects an address using the VRF master

That is the situation the commit message says falls back to the ingress
device. If use_oif_addrs_only is set on the VRF master and it has no eligible
address, ipv6_dev_get_saddr() fails and the ICMPv6 error isn't sent.

Case B, group {nh1 in red, nh2 in the default VRF} with a red preferred
source, flow hashed to nh2:

  icmpv6_rt_has_prefsrc() sees a default VRF device and returns false
  icmp6_send() uses an ingress device address, although
  ip6_route_get_saddr() would have accepted the preferred source

Could the probe test fib6_info_nh_dev() on rt->from under RCU, or share a
helper with ip6_route_get_saddr()?

>  	}
>  	dst_release(dst);
>  	return res;
> @@ -755,6 +758,12 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
>  	memset(&fl6, 0, sizeof(fl6));
>  	fl6.flowi6_proto = IPPROTO_ICMPV6;
>  	fl6.daddr = hdr->saddr;
> +	fl6.flowi6_mark = mark;
> +	fl6.flowi6_oif = iif;
> +	fl6.fl6_icmp_type = type;
> +	fl6.fl6_icmp_code = code;
> +	fl6.flowi6_uid = sock_net_uid(net, NULL);
> +	fl6.mp_hash = rt6_multipath_hash(net, &fl6, skb, NULL);

[Severity: Medium]
With these selectors set before the probe, can icmpv6_rt_has_prefsrc() leave
an unintended source address in fl6?

The probe passes the live reply flow to ip6_route_output(), and that lookup
can write to it. If a rule matching on the mark, for example, has
FIB_RULE_FIND_SADDR and a source prefix, fib6_rule_saddr() in
net/ipv6/fib6_rules.c does:

	flp6->saddr = saddr;

Suppose fwmark_reflect is enabled, a marked forwarded packet triggers a
Packet Too Big error, and the resulting route also has a preferred source:

icmp6_send()
  icmpv6_rt_has_prefsrc()
    ip6_route_output()
      fib6_rule_saddr() stores device-selected address A in fl6.saddr
    route has preferred source B, returns true
  ingress device selection is skipped, A stays in fl6.saddr
  icmpv6_route_lookup()
    ip6_dst_lookup_tail()
      fl6->saddr is not any, so ip6_route_get_saddr() is skipped

In that case the error is sent from A and B is never applied.

A can also come from a rule whose route was later suppressed, since
fib_rules_lookup() moves on to the next rule without restoring saddr.

Before this patch, the probe ran without the mark and so would not have
matched such a rule. The final lookup then started with an unspecified source
and applied B.

Would it be better for icmpv6_rt_has_prefsrc() to run the lookup on a local
copy of the flow?

>  	if (force_saddr)
>  		saddr = force_saddr;
>  	if (saddr) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639%40163.com
