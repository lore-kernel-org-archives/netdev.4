Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623869;
	b=J2v16HiNQjHjoJn68jmB2D0y/4KbeTC4i7wXTU1wLjhEz2GQXlxcciot/CbzC33hwrPb
	 ZVAIkAX5buc5c/qcYe/hitbRqBmHqgKYfJy6IpGyJp+iZN9v8MsPYyLAk+kmqMRU2Ee6b
	 G4/ID8/dqcW8VHZF1WuvO5JDrfZcFNZ1q3+hZzSCzKM5XLzEEiudX7nkC1vda+mggEIvM
	 GCkqYN9+ATxHO3Tz58iBHDcTaSC17+bwKOXr65lYOLxSWXSehGWG+HyhxDoNC3jLu0rOn
	 L9o689Dpqrqtjd0jjfN6U1rg1Q6Y1N0tH8RTXsqx7Ed/HioISDCvW4CfLSB3V2V5qFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623869;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6qPgR08Z7hcw4O0bngu7hIL8d2f9UphQv7lvzE4i3Bs=;
	b=ruc3Z0lzXRMY87Iq6wPgRoeMGfa+nZQOz6f3LMK6kx9YUFOoWnC3bB9MbghWL7JtcJG6
	 gdOmtwo+7UAI5nmCtEPH0Tbx458JbhGmgg/1fdEghPL2BFrTTX7vk7Kq3yENTsW3ljA1n
	 y7i5FtEZe/MV45E9KatYjiWT2zst/tJ94lkFXTm0uJ+DTbB57BL1/xk56I9YYH8qR44kX
	 0MtdPVD2gm1VV5NogzgxiVXBueoWERKeyN51QWuRrrWIa+x/o6RX/t7CYLHg054RNpmX3
	 86bbEICtv2A47QQ3wM/egtsPKhpb+d5Kl0dJgAhjrAj5xgFpk9/tMV1vVjAsmQgAmZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Llzrky/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FCD606A686
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Llzrky/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12BB1F000D9;
	Wed, 30 Dec 2026 09:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623868;
	bh=6qPgR08Z7hcw4O0bngu7hIL8d2f9UphQv7lvzE4i3Bs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Llzrky/uAHrvUvrV7k+e/+Gv05ppR8sMjLOy979/eqUOwpi4iNW8Ct2H7FuQQQfjc
	 DaKWQS7f/ipxwYrbqHGRrg5/Wrg8isgvqb6S0Oc/cxYXCJN9vBL2A2SJbm91RPkQB6
	 FyfnoTIXuLsYWXodKXw/pyET6H096ze3joP2t7VnK2JvTsSM86xv0ZRGUsl/mDX1dN
	 nK3CgMdjzjN48hYY4p/EXDSX8XpW9uhta/0cmyjUQoRDPN227KY/hi5wEyFkflv+Gx
	 Ders1Y/94kNeR341f+imPhG/VQdLFu2t5O0sWemgYll+t2VRcqUMMhQhzVzfsR2+Dn
	 1tiZjxkMOqQ8Q==
Subject: Re: [PATCH net] ipv6: Do not mark temporary addresses as permanent
From: netdev-bot+sashiko@kernel.org
To: idosch@nvidia.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, alex000young@gmail.com, patrick.difa@gmail.com
Date: Wed, 30 Dec 2026 09:44:27 +0000
Message-ID: <179862386746.2435140.5541671249215775726@kernel.org>
In-Reply-To: <20261229091217.664217-1-idosch@nvidia.com>
References: <20261229091217.664217-1-idosch@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Clearing IFA_F_PERMANENT on temporary addresses in
  inet6_addr_modify() (net/ipv6/addrconf.c:4960-4961) breaks prefix…
- [Low] The Fixes: tag names f1705ec197e7 (2016), so the patch is a
  candidate for old stable trees, but it depends on a later behavioural…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but rule 1 in the
  comment above check_cleanup_prefix_route()…

--

ipv6: Do not mark temporary addresses as permanent

This commit clears IFA_F_PERMANENT in inet6_addr_modify() when the address
being replaced is a temporary one. Previously such an address could be both
temporary and permanent, so with keep_addr_on_down enabled it was removed
from the temporary address list twice, resulting in a general protection
fault in ipv6_del_addr().

Closes: https://lore.kernel.org/netdev/20261201122605.8080-1-alex000young@gmail.com/

> Fixes: f1705ec197e7 ("net: ipv6: Make address flushing on ifdown optional")

[Severity: Low]
This isn't a bug in the tree under review, but could the commit message or a
stable annotation name the prerequisites for backports?

The Fixes: tag points to a 2016 commit, so this is a candidate for older
stable trees. The new check in inet6_addr_modify() in net/ipv6/addrconf.c
produces non-permanent temporary addresses with valid_lft ==
INFINITY_LIFE_TIME and a non-expiring prefix route.

ipv6_del_addr() handles that route on deletion because c7dc5b522882 ("ipv6:
clean up routes when manually removing address with a lifetime") dropped the
IFA_F_PERMANENT requirement from this test:

	if (!(ifp->flags & IFA_F_NOPREFIXROUTE))
		action = check_cleanup_prefix_route(ifp, &expires);

If this patch is applied to a tree without c7dc5b522882, would deleting such
an address skip check_cleanup_prefix_route() and leave the non-expiring
prefix route behind? The unpatched code on that tree would have cleaned it
up, because the replaced address was permanent. c7dc5b522882 has no Fixes:
or Cc: stable tag.

71fd3a0dd8ec ("ipv6: keep the prefix route of an address with an infinite
lifetime") also looks relevant. Without it, deleting a sibling address can
make the prefix route expire while the infinite-lifetime temporary address
is still valid.

No stable branch was checked, so whether a given stable tree lacks these
commits is not known.

> diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
> index 28870650f928d..2f0085058bf0a 100644
> --- a/net/ipv6/addrconf.c
> +++ b/net/ipv6/addrconf.c
> @@ -4957,6 +4957,9 @@ static int inet6_addr_modify(struct net *net, struct inet6_ifaddr *ifp,
>  	if (!(ifp->flags & IFA_F_TENTATIVE) || ifp->flags & IFA_F_DADFAILED)
>  		cfg->ifa_flags &= ~IFA_F_OPTIMISTIC;
>  
> +	if (ifp->flags & IFA_F_TEMPORARY)
> +		cfg->ifa_flags &= ~IFA_F_PERMANENT;
> +

[Severity: Medium]
Can this leave a stale or wrongly non-expiring prefix route when the same
temporary address is replaced a second time?

The first replace without a finite valid lifetime clears IFA_F_PERMANENT
here, but still leaves a non-expiring prefix route. On the next RTM_NEWADDR
replace, inet6_addr_modify() computes:

	had_prefixroute = ifp->flags & IFA_F_PERMANENT &&
			  !(ifp->flags & IFA_F_NOPREFIXROUTE);

This is now false, so both modify_prefix_route() and the
"else if (had_prefixroute)" cleanup branch are skipped. Depending on what the
second replace asks for:

- Metric change: the old-metric route is not deleted and a second route is
  added. cleanup_prefix_route() only acts on the first matching route, so the
  old one can remain after all addresses on the prefix are gone.

- Switch to noprefixroute: the non-expiring route is neither deleted nor
  given an expiry, and a later ipv6_del_addr() of that address also skips
  the cleanup.

- Return to a finite lifetime with the same metric: the fallback insert
  through addrconf_prefix_route() does not update the existing route, because
  fib6_add_rt2node() in net/ipv6/ip6_fib.c returns early:

	if (!(iter->fib6_flags & RTF_EXPIRES))
		return -EEXIST;

  addrconf_prefix_route() ignores the error, so the replace reports success
  and the route stays non-expiring.

A later RA does not seem to repair the route either. addrconf_prefix_rcv()
looks for RTF_ADDRCONF | RTF_PREFIX_RT, which the first replace cleared.

These sequences worked for infinite-lifetime temporary addresses before this
patch, since had_prefixroute was true on the second replace.

The notes describe the metric case as pre-existing because addresses with a
finite lifetime already behave this way. In that case the leftover route
carries RTF_EXPIRES and ages out, while here it does not.

Could had_prefixroute stop relying on IFA_F_PERMANENT as part of this fix, or
could the commit message at least state the limitation?

>  	if (cfg->peer_pfx &&
>  	    memcmp(&ifp->peer_addr, cfg->peer_pfx, sizeof(struct in6_addr))) {
>  		if (!ipv6_addr_any(&ifp->peer_addr))

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but should
the comment above check_cleanup_prefix_route() in net/ipv6/addrconf.c be
updated? Rule 1 no longer matches the code:

 * 1) we don't purge prefix if address was not permanent.
 *    prefix is managed by its own lifetime.

The function never tests ifp->flags for IFA_F_PERMANENT, and ipv6_del_addr()
calls it for any address without IFA_F_NOPREFIXROUTE. Deleting a
non-permanent address can therefore return CLEANUP_PREFIX_RT_DEL or
CLEANUP_PREFIX_RT_EXPIRE.

The comment also omits the rule that another address with an infinite
valid_lft keeps the prefix route:

	if (ifa->valid_lft == INFINITY_LIFE_TIME) {
		spin_unlock(&ifa->lock);
		return CLEANUP_PREFIX_RT_NOP;
	}

That rule now also covers the non-permanent, infinite-lifetime temporary
addresses created by this patch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229091217.664217-1-idosch%40nvidia.com
