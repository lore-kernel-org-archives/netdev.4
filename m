Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252207;
	b=o9y334gdXRcWcQRery49hvDaBXUKW5AlVPLiIj4mxk1wKfdz+zUZBSMGkuD5OFRrFpjv
	 RdANnmVUMpoghSkv4Ifd1vnBxi3YIdYCX3a1EUVtRk0tDdL3YiqRHzi2WivQf1hF3xSVn
	 CBMggWMBAcy9phhIjeys9xaNk+tbxFkLwYwd9thqHQUEuaand01C5lf//LuJ9x/WHnT5F
	 5jFi1fZMy7YZYtj8qnrZG8v4uQc9PTcgd8DfTLZtM9flr1d2ajymDaNGhxiqi1fzBNL0M
	 UZuwh/gfYn3yxbHhMB1JBMFIKScpYEAYvybC9M6r0+7Y3zaDw51dABSrAE/fLJdGPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252207;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GEmi5Y9+NYlcYM7F+IWVMvUq6EmhV9M8FPBnlQQlThw=;
	b=qVreuh9qt4fjW+sVJTTDNNeve+IhZ6Zwf9g2H06aauQY0IUZ6Ii7PT+jJbHGotBM+WCZ
	 Zb2jSnUL3Li+JhSZsoA/C5t+i6t+op+yw9Lv5Kx3JC+6s7X1du9mNZ3t0gRRgh7r20v2S
	 JE4CKadTQVYPOj4gv64O0CBBuJlAv+CSRU5XyJp+R9n8I3CPLbDf4z4Vi7T+zyeDr/ALF
	 8Bbf8ZD38u7snHFLyuVQs/8s+ceg31k/0G/tLIAZ/KnKiveVNQqBE+RuHduWhWgui5pxs
	 JSBM19GJtxhD4iDVzLxgQoRoI9lvEg/1YbPZrIbVA7zKnXe7W/AStcLvaTqlnquURNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ly41gsfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407DD606A327
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 02:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ly41gsfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69AF01F000D9;
	Sat, 26 Dec 2026 02:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252207;
	bh=GEmi5Y9+NYlcYM7F+IWVMvUq6EmhV9M8FPBnlQQlThw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ly41gsfP5WSOVa8mVoIkKolHcP44gK2Jfrp3VaaMeftI3Gdo2W6luktjf7pU4i9Zb
	 s80PcH6P72o4HYjbFFXmirN7JTIgeKm66PumzdwgSdgLz08rf782/mrJifpJGMygim
	 wTDmMcrtnbuKhzNiAcTi5OR2jyP2K41bMLPiUtbpepwuJQZIfNLPqOAy0ClFPqDpM8
	 PRbMOphBG+FqrEzJ1CfB+9GvERJa9sSPfrF2CslwWuIozVR5cad+l4e/CklS22qSOB
	 FJGHTZBY4o+WWtH7q0K+7ZIE6HH7KXBzxAzuveIhdyGs17s0AeteYfUtjU+bdcaF3Y
	 uvWqDHqEdFEXw==
Subject:
 Re: [PATCH net v2 4/6] ip_gre: apply encap after validating changelink
From: netdev-bot+sashiko@kernel.org
To: yuehaibing@huawei.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, tom@herbertland.com,
 netdev@vger.kernel.org, kuniyu@google.com
Date: Sat, 26 Dec 2026 02:30:06 +0000
Message-ID: <179825220600.179043.6198612728724228799@kernel.org>
In-Reply-To: <20261222021017.2722096-5-yuehaibing@huawei.com>
References: <20261222021017.2722096-5-yuehaibing@huawei.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] ip_gre: TOCTOU race on iptun_encaps across changelink encap
  checks

--

> diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
> --- a/net/ipv4/ip_gre.c
> +++ b/net/ipv4/ip_gre.c
> @@ -1535,15 +1537,19 @@ static int ipgre_changelink(struct net_device *dev, struct nlattr *tb[],
>  		return -EOPNOTSUPP;
>  	}
>  
> -	err = ipgre_newlink_encap_setup(dev, data);
> -	if (err)
> -		return err;
> +	have_encap = ipgre_netlink_encap_parms(data, &ipencap);
> +	if (have_encap) {
> +		err = ip_encap_hlen(&ipencap);
> +		if (err < 0)
> +			return err;
> +	}
>  
>  	err = ipgre_netlink_parms(dev, data, tb, &p, &fwmark);
>  	if (err < 0)
>  		return err;
>  
> -	err = ip_tunnel_changelink(dev, tb, &p, fwmark);
> +	err = ip_tunnel_changelink_encap(dev, tb, &p, fwmark,
> +					 have_encap ? &ipencap : NULL);
>  	if (err < 0)
>  		return err;
>  

[Severity: Low]
This is a narrow race, but can the encap ops go away between this check
and the point where the encap is actually installed?

ip_encap_hlen() only holds rcu_read_lock() around its own lookup of
iptun_encaps[e->type], so the result is not guaranteed to hold later.
ip_tunnel_changelink_encap() ends up in ip_tunnel_encap_setup(), which
calls ip_encap_hlen() a second time and can still fail.

ip_tunnel_encap_del_ops() clears iptun_encaps[num] with cmpxchg() and
does not take RTNL, so unloading fou or mpls_router can race with the
changelink:

  ipgre_changelink() / erspan_changelink()
    ip_encap_hlen()                  succeeds
    ipgre_netlink_parms() or
    erspan_netlink_parms()           modifies the live tunnel
                                     <- ip_tunnel_encap_del_ops()
    ip_tunnel_changelink_encap()
      ip_tunnel_encap_setup()
        ip_encap_hlen()              returns -EINVAL

By then ipgre_netlink_parms() may have written t->ignore_df, and
erspan_netlink_parms() may also have written t->erspan_ver, t->index,
t->dir and t->hwid. Nothing restores them, so the request is rejected
but the live device keeps part of the new configuration. That is the
kind of partial update this patch is trying to avoid. Before this
change the only encap lookup was in ipgre_newlink_encap_setup(), ahead
of the parsing, so an encap failure could not leave these fields
modified.

The impact is limited to inconsistent tunnel settings, and it needs a
module unload at just the wrong moment. Still, would it make sense to
use the header length computed here for the later install instead of
looking it up again, or to have the parms helpers stop writing to the
live tunnel until everything that can fail has passed? How would you
prefer to handle this?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222021017.2722096-1-yuehaibing%40huawei.com
