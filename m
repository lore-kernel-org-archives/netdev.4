Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328106;
	b=xpfcyNCIyqXiG2Xnc3ReHaCyfjvLPNRUaS5lJqOH0DxxaQvhV7kUSq3bkBeDWY/GM3bE
	 xjba0z04FlN0LM7H2AQHoxZHYuYaMqVYnzTOAkxxc127fxOhjISJfKJQvDrBDaSQYl9o5
	 sgY4XBCHbFZX7Knvq3PtB7/S8GXgpeDYUTvsF1q9O+DXzaKkWpg63DBdcmZZZG/lW25ZL
	 c4CP5ZfEhVroQSeSapTwI7R55IdO/LCLe/3spcGheKvvlYJek9MzcKspMAqToFX4N6JLh
	 KDVjpXLKCaEjGp7TTJq57cPRY9jOzX6sM8th3/lL36E+1WEQjyL6MGzj1lucW2aYO3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328106;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6F02VZCGdgLokRW8RSaibgPrb/xM17rpNNDdRgiDt70=;
	b=yYA6t5oO27IqPaq2kLB3dr2xRsumlxVOD51PrPGsYf3BNzKtOEVHBdsfPXLtvB3QMLml
	 rvNnBsQb3GigZsxbRZ25oH0Etad1BwMXLrkmmqaNibW1+pGs/GLQCifnPkLFPG4V6oo1C
	 X6oAhT8jyEDrsUcvJ8T38gB2JzCchjbWtRI7s5xfzI5aT8HH/8bBhe2zflZP069Oa/H42
	 fC4fWFPpp8a07O2uKB4EoktK3lTLBCot4pNlupa/5Lv2i81UZXmGT0YXzwG+7d09+2Ezi
	 kPqKZirW8VqHjkNvi71Wh8Yi3obN9rG0A5MTQJewcylHRJU9jb+x2IDDr9s+0LiAKvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed+TT8qv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE72606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed+TT8qv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B641F01564;
	Tue, 15 Dec 2026 09:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328105;
	bh=6F02VZCGdgLokRW8RSaibgPrb/xM17rpNNDdRgiDt70=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ed+TT8qvPXpS+5/hPAWrNKFT529vEnGiXx2Mtx6rT8RPFj0bbWgUcxiyq3pK5kyGY
	 f0dQgAG008StFLUNALyZpPNp35MWEf4046InyK0HOqaH1V6eyCgyoPk2xLNjclbs7i
	 ehhWIB/+9LUVodTdpQHLJiauC6AxyXgHyb+zYEP+ju3MIS++6fB1plJoC+Cq1jfyBW
	 EgUV6KVY/PZb9YtekQiiWKxUsT1myb4xDpXQE40KLP+sCBQqreo2kzAC+NiZoIGjPk
	 tsNRsTYXUUVOG3lMVJM9uArawZXBmYsFGqobSdibrSMxs4bHbGN8QnWYYhKv24BQ+X
	 Fz6i0Hb1woL6g==
Subject:
 Re: [PATCH net-next] ip6_tunnel: validate encap before updating tunnel state
From: netdev-bot+sashiko@kernel.org
To: yuehaibing@huawei.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, tom@herbertland.com, netdev@vger.kernel.org
Date: Tue, 15 Dec 2026 09:48:24 +0000
Message-ID: <179732810481.3136.17945044526939479159@kernel.org>
In-Reply-To: <20261211092354.657467-1-yuehaibing@huawei.com>
References: <20261211092354.657467-1-yuehaibing@huawei.com>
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

- [High] The patch fixes only one way a changelink can fail after
  changing the tunnel: an ip6_encap_hlen() error.
- [Medium] ip6_tnl_encap_setup() (net/ipv6/ip6_tunnel.c:1846) still runs
  a plain memset(&t->encap, 0, sizeof(t->encap)) on the live tunnel.

--

ip6_tunnel: validate encap before updating tunnel state

This patch changes ip6_tnl_encap_setup() so ip6_encap_hlen() runs before
the live tunnel's encap state is touched. This should stop a failed
changelink from leaving encapsulation cleared. The stores are now done
with WRITE_ONCE(), and the commit message says this matches IPv4's
ip_tunnel_encap_setup().

> diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
> index d743904425f81..bbb21ab0e9fb9 100644
> --- a/net/ipv6/ip6_tunnel.c
> +++ b/net/ipv6/ip6_tunnel.c
> @@ -1839,19 +1839,17 @@ int ip6_tnl_encap_setup(struct ip6_tnl *t,
>  {
>  	int hlen;
>  
> -	memset(&t->encap, 0, sizeof(t->encap));
> -
>  	hlen = ip6_encap_hlen(ipencap);
>  	if (hlen < 0)
>  		return hlen;
>  
> -	t->encap.type = ipencap->type;
> -	t->encap.sport = ipencap->sport;
> -	t->encap.dport = ipencap->dport;
> -	t->encap.flags = ipencap->flags;
> -
> -	t->encap_hlen = hlen;
> -	t->hlen = t->encap_hlen + t->tun_hlen;
> +	memset(&t->encap, 0, sizeof(t->encap));
        ^^^^

[Severity: Medium]
Should this memset() be dropped instead of moved?

It is a plain store to the live t->encap. During every successful
changelink or newlink that carries IFLA_IPTUN_ENCAP_* attributes, the
encap is briefly all zero: type == TUNNEL_ENCAP_NONE and sport, dport
and flags are 0.

The transmit path reads these fields without RTNL:

ip6_tnl_start_xmit()->ip6_tnl_xmit()->ip6_tnl_encap()

include/net/ip6_tunnel.h:ip6_tnl_encap() {
    ...
	if (t->encap.type == TUNNEL_ENCAP_NONE)
		return 0;
    ...
		ret = ops->build_header(skb, &t->encap, protocol, fl6);
    ...
}

If a reader sees the transient NONE type, the packet is sent without the
configured FOU/GUE encapsulation. If it sees the new type before
WRITE_ONCE(t->encap.dport, ...) has run, it can build a UDP header with
port 0. ip6_tnl_fill_info() can also report the zeroed encap to user
space. ip6gre and ip6erspan reach this code through
ip6gre_changelink_common().

The commit message says this matches ip_tunnel_encap_setup() and marks
the stores "as IPv4 does". But the IPv4 version has no memset():

net/ipv4/ip_tunnel.c:ip_tunnel_encap_setup() {
    ...
	hlen = ip_encap_hlen(ipencap);
	if (hlen < 0)
		return hlen;

	WRITE_ONCE(t->encap.type, ipencap->type);
    ...
}

Commit 88b84cae6b94 ("ip_tunnel: use WRITE_ONCE in ip_tunnel_encap_setup")
removed it on purpose:

    Also remove the unsafe memset() on t->encap which could cause
    concurrent readers to transiently see zeroed fields.

struct ip_tunnel_encap has four u16/__be16 members and no padding. All
four are overwritten right after the memset(), so it doesn't seem to do
anything except open the race.

> +	WRITE_ONCE(t->encap.type, ipencap->type);
> +	WRITE_ONCE(t->encap.sport, ipencap->sport);
> +	WRITE_ONCE(t->encap.dport, ipencap->dport);
> +	WRITE_ONCE(t->encap.flags, ipencap->flags);
> +	WRITE_ONCE(t->encap_hlen, hlen);
> +	WRITE_ONCE(t->hlen, hlen + t->tun_hlen);
>  
>  	return 0;
>  }

[Severity: High]
Can a changelink still fail after the encap has already been changed?

This patch covers the ip6_encap_hlen() failure. However, the callers
commit the new encap, encap_hlen and hlen to the live tunnel before
other checks that can still fail, and nothing rolls those writes back:

net/ipv6/ip6_tunnel.c:ip6_tnl_changelink() {
    ...
	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
		int err = ip6_tnl_encap_setup(t, &ipencap);
    ...
	}
	ip6_tnl_netlink_parms(data, &p);
	if (p.collect_md)
		return -EINVAL;

	t = ip6_tnl_locate(net, &p, 0);
	if (!IS_ERR(t)) {
		if (t->dev != dev)
			return -EEXIST;
    ...
	ip6_tnl_update(t, &p);
    ...
}

ip6gre_changelink_common() has the same ordering, which affects both
ip6gre and ip6erspan:

net/ipv6/ip6_gre.c:ip6gre_changelink_common() {
    ...
	if (ip6gre_netlink_encap_parms(data, &ipencap)) {
		int err = ip6_tnl_encap_setup(nt, &ipencap);
    ...
	}
    ...
		if (t->dev != dev)
			return ERR_PTR(-EEXIST);
    ...
	if (ip6gre_tunnel_unregistering(t))
		return ERR_PTR(-ENODEV);
    ...
}

On these error paths, ip6_tnl_update()->ip6_tnl_link_config() (or
ip6gre_tnl_change() and ip6erspan_calc_hlen()) never runs. So
dev->mtu, dev->needed_headroom and dev->hard_header_len keep the values
computed from the old encap_hlen.

For example, an RTM_NEWLINK that asks for encap NONE plus a remote
address that clashes with another ip6tnl device returns -EEXIST. By then
encapsulation is already off and the MTU is stale. Adding
IFLA_IPTUN_COLLECT_METADATA gives the same result with -EINVAL.

Isn't this the case the commit message describes: "A failed changelink
therefore silently disables encapsulation and leaves the MTU/headroom
computed from a stale encap_hlen"?

ip6erspan has one more problem. This helper sets t->hlen to
hlen + t->tun_hlen. ip6erspan_calc_hlen() also adds
erspan_hdr_len(tunnel->parms.erspan_ver), so on these error paths
t->hlen stays too small.

Would it work to run every check that can fail (collect_md, locate/find,
unregistering) before ip6_tnl_encap_setup()? Another option is to
validate with ip6_encap_hlen() up front and commit the encap only on the
success path.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211092354.657467-1-yuehaibing%40huawei.com
