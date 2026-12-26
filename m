Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252206;
	b=KsHJlJQYryW96X7qf6xBtuWyAxUGltd9oWpTtibAbT6obBbVm07AG0NJMLOmcSiH9q9R
	 OwStqxx91E55lnIA8+QGkgr8wDyn493NkB4XMMHyGQXAtCShVK0dNjSXLkxZz0grIMZom
	 sQT0PVFlJWnRyciqYJ61EqDksKnHLnscqAxCfhNCShCkn0IdP1PKyDKHIhkWpCGoOHak7
	 h5z/+2T2mheGBC7lbJpXDLnxpC3gr6wqoBb28bJC/4Y6HAtb0QXF7PBVWKPGqh4JDpe+A
	 V1vB2HXO5PQw5cp1aa/2vE9jcZ4AuBkibw8ll7OPMNS6QuM0JV1JPGnzoQK6dvwT5Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252206;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Yf2BmMCn82xisSHCmwYkAlviayTVkNnbzHHKxswowBo=;
	b=bDs9TQeuBZmtFDsIPhS5kxnjHcJ1S1epKULSAbh9QKZvcOz7J8Ox9tkA3ASn/W2xUacc
	 ejWvRlNUKQ47imaoEpEqzx/b3QGEpF2FlJuAWsAx0VNO98+fZRnfeLRx/s2PfMw0lyPEE
	 UnPCuiCXJWwKewWHJC/+ULBx5CuzTXEJuu8eDwt7P71xORsmXUEk5ZMdJtuuYbjyt/TIB
	 iMiemtb1CNsAcvymb+OLBelNat+Y+aHKbGpoSnJkH9gVLJrUYRXiBDjCTgndkwT9xXo6k
	 RFV0sHUGGpmZ+XWYyXcDtaD+fVb6Bd6kjJeQgFFfMgKc65lXQj4nNxX5qzhfSINXPog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l8/1BLjo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EE5606A320
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 02:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8/1BLjo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A631F000D9;
	Sat, 26 Dec 2026 02:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252205;
	bh=Yf2BmMCn82xisSHCmwYkAlviayTVkNnbzHHKxswowBo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l8/1BLjo/w0INyVLktDKRnQ6Qgzj8jPt6NVhH+r0bFnWFl7UAjapkjYxc5iC8LRt6
	 VMPWLwX8bCZSmlfSVpjsS+DLIDwRSwkHdycqGEgP4uXuaLEqf1lRkJMN35HZnlp+y+
	 DI5o9jX06zfXmvrQlkbqTuI3gNFodAjqbqJbhFC0o5ZNr+hDeLAogLDDVA1zJTaYsY
	 h2HI3LyHhBUAA/6CyF3YgHO3pPJCB768CDbMzJOIlwIvpLkd4HSo9U/VBpklGvuyte
	 C9KdSPftbgUi2WcKpu8Ajg4M5VQXjFns/UaLIXQgF+p3XHPrT9cgua61PHwAa1ehzh
	 87xxcKQMSAr8w==
Subject: Re: [PATCH net v2 3/6] sit: apply encap after validating changelink
From: netdev-bot+sashiko@kernel.org
To: yuehaibing@huawei.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, tom@herbertland.com,
 netdev@vger.kernel.org, kuniyu@google.com
Date: Sat, 26 Dec 2026 02:30:04 +0000
Message-ID: <179825220454.179043.9741651277127659394@kernel.org>
In-Reply-To: <20261222021017.2722096-4-yuehaibing@huawei.com>
References: <20261222021017.2722096-4-yuehaibing@huawei.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Race between checking and installing the encap in
  ipip6_changelink() (net/ipv6/sit.c).
- [Medium] sit: ipip6_changelink() applies encap after
  ipip6_tunnel_update()

Pre-existing issues:
- [Low] (Baseline: discarded.

--

sit: apply encap after validating changelink

ipip6_changelink() now checks the requested encapsulation up front with
ip_encap_hlen(). It installs it with ip_tunnel_encap_setup() only after
ipip6_tunnel_update() and the 6rd update have succeeded. If the link or
fwmark changed, the MTU is recomputed after the install.

> diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
> index a7ec800216ade..878c5c4154cc6 100644
> --- a/net/ipv6/sit.c
> +++ b/net/ipv6/sit.c

[ ... ]

> @@ -1769,8 +1770,9 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
>  	if (dev == sitn->fb_tunnel_dev)
>  		return -EINVAL;
>  
> -	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
> -		err = ip_tunnel_encap_setup(t, &ipencap);
> +	have_encap = ip_tunnel_netlink_encap_parms(data, &ipencap);
> +	if (have_encap) {
> +		err = ip_encap_hlen(&ipencap);
>  		if (err < 0)
>  			return err;
>  	}
> @@ -1789,15 +1791,29 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
>  	} else
>  		t = netdev_priv(dev);
>  
> +	rebind = rtnl_dereference(t->sit_parms)->link != p.link ||
> +		 t->fwmark != fwmark;
> +
>  	err = ipip6_tunnel_update(t, &p, fwmark);
>  	if (err)
>  		return err;
>  
>  #ifdef CONFIG_IPV6_SIT_6RD
> -	if (ipip6_netlink_6rd_parms(data, &ip6rd))
> -		return ipip6_tunnel_update_6rd(t, &ip6rd);
> +	if (ipip6_netlink_6rd_parms(data, &ip6rd)) {
> +		err = ipip6_tunnel_update_6rd(t, &ip6rd);
> +		if (err)
> +			return err;
> +	}
>  #endif
>  
> +	if (have_encap) {
> +		err = ip_tunnel_encap_setup(t, &ipencap);
> +		if (err < 0)
> +			return err;

[Severity: Medium]
Can this ip_tunnel_encap_setup() call fail after the tunnel has already
been changed?

ip_tunnel_encap_setup() looks up iptun_encaps[] a second time:

net/ipv4/ip_tunnel.c:ip_tunnel_encap_setup() {
	hlen = ip_encap_hlen(ipencap);
	if (hlen < 0)
		return hlen;
    ...
}

Nothing keeps the ops registered between the early ip_encap_hlen() check
and this second lookup. ip_tunnel_encap_del_ops() clears the entry with
cmpxchg() followed by synchronize_net(), and it does not take RTNL. So
holding RTNL in changelink does not serialize against it:

CPU1 (RTM_NEWLINK on a sit dev)     CPU2 (rmmod fou)
ipip6_changelink()
  ip_encap_hlen() succeeds
  ipip6_tunnel_update()
    (may call synchronize_net())
                                    fou_fini()
                                      ip_tunnel_encap_del_fou_ops()
                                        ip_tunnel_encap_del_ops()
                                          iptun_encaps[type] -> NULL
  ip_tunnel_encap_setup()
    ip_encap_hlen() returns -EINVAL

The same race exists with mpls_iptunnel.

By the time this error is returned, ipip6_tunnel_update() has already:

- published the new sit_parms
- rehashed the tunnel
- rewritten dev_addr and broadcast
- set fwmark
- possibly called ipip6_tunnel_bind_dev()
- sent netdev_state_change()

The 6rd parameters may also have been applied. Userspace gets an error
but the live tunnel has still changed. That is the same partial update
the patch is trying to remove, only in the other direction.

Before this patch, an encap failure always returned before any tunnel
state was touched. __ip_tunnel_changelink() avoids the problem by
installing the encap right before ip_tunnel_update(), which cannot fail.

One option is to keep the hlen from the first ip_encap_hlen() call and
write t->encap.*, t->encap_hlen and t->hlen directly here, so the final
install cannot fail. Another is to install the encap before
ipip6_tunnel_update() and roll it back if a later step fails.

> +		if (rebind)
> +			ipip6_tunnel_bind_dev(t->dev);
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Does installing the encap this late expose stale state to netlink
listeners and to the TX path?

ipip6_tunnel_update() does more than store the new parameters. It also
recomputes the MTU and sends notifications, and all of that now runs
with the old encap and the old t->hlen:

ipip6_changelink()
  ipip6_tunnel_update()
    rcu_assign_pointer(t->sit_parms, new_p)
    synchronize_net()           <- if saddr or daddr changed
    ipip6_tunnel_bind_dev()     <- if link or fwmark changed, old hlen
    netdev_state_change()       <- new parms, old encap
  ipip6_tunnel_update_6rd()     <- if 6rd attributes are present
    netdev_state_change()       <- old encap again
  ip_tunnel_encap_setup()       <- encap and hlen change here
  ipip6_tunnel_bind_dev()       <- MTU corrected, no notification

This has a few visible effects when the encap changes in the same
request:

- On an IFF_UP tunnel, NETDEV_CHANGE and RTM_NEWLINK report the new
  sit_parms together with the old encap. If link or fwmark changed too,
  dev->mtu and dev->needed_headroom are also computed from the old
  hlen, so listeners can see a wrong intermediate MTU.

- Nothing in ipip6_changelink() sends a notification after the encap is
  installed. Normally do_setlink() sends one at its errout label. But if
  rtnl_changelink() fails on IFLA_INFO_SLAVE_DATA, or do_setlink()
  returns early from validate_linkmsg() or
  __dev_change_net_namespace(), that final netif_state_change() is
  skipped. Listeners are then left with the stale encap and MTU even
  though the new ones are live.

- If the addresses change, the new sit_parms are published and then
  synchronize_net() waits for a grace period before the encap is
  updated. During that time ipip6_tunnel_xmit() can send packets to the
  new endpoint with the old encapsulation.

Before this patch the encap was installed first, so the MTU calculation
and the notifications used the final values, and the synchronize_net()
wait came after both the encap and sit_parms had been updated.

Could the steps that can fail be moved ahead of the commit instead? For
example, validate the 6rd parameters and allocate new_p and new_6rd
first, then install the encap, then update the tunnel. That would still
leave the tunnel untouched when a request is rejected by those steps,
and the second ipip6_tunnel_bind_dev() call would no longer be needed.
Or is there a reason to prefer installing the encap last?

[Severity: Low]
This isn't a bug introduced by this patch, but some sibling GRE functions
use the same pattern:

- ipgre_changelink() and erspan_changelink() in net/ipv4/ip_gre.c
- ip6gre_changelink_common() in net/ipv6/ip6_gre.c

They install the encap on the live tunnel before checks that can still
reject the request (-EEXIST, -ENODEV, the flags check). A rejected
changelink would leave the tunnel with the new encap and hlen.

Later patches in this series appear to fix this:

- "ip_gre: apply encap after validating changelink" checks the encap
  with ip_encap_hlen() first and passes it to
  ip_tunnel_changelink_encap(). __ip_tunnel_changelink() then installs
  it only after all the rejection checks.
- "ip6_gre: apply encap after validating changelink" moves
  ip6_tnl_encap_setup() after the ip6gre_tunnel_locate() -EEXIST check
  and the ip6gre_tunnel_unregistering() -ENODEV check.

By the end of the series no GRE site seems to be left with this
ordering.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222021017.2722096-1-yuehaibing%40huawei.com
