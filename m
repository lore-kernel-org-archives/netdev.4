Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441476;
	b=U5CB2Z5sz7ycJhl0M92GoYnVM6YukKWrGq53CvbS/FiW6Fr2EACaTruoJ7jUCXG1VeVE
	 SPG8miPRVuSyI95nmOFiMYufQmXTpiEfE0FUuHJLLXxM46xGluO5Ialu7tgZug9GRSaEH
	 ZdBEWpjJsAXH5vWVpO7SA8NOOxnTr6eKbOP0n3D1UX86qTLdSARLbSBP06JDwen/c3SZM
	 zudWEuRieS9Mp/RVqZVIP6rzKxz/3hzqYwRoxdtw2B536ieIlnD55z1She+wz/nsxqcJI
	 mxULyBdUQ0Wjtf5zzr80iCAUJotF1UqOOozUeJKCzdG+XaPP8ZMkmQLw6OwflUI4ksw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441476;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WJvgUpwR9HG/xzr+OeFzB8Xs25OB0MWJtvYgy4wGUWE=;
	b=i8a7KWwBs3OejCZTrhGO3JRd938/7EcXFGI4+E0SwCeTYGzZIdOnOUcoyCKVJgoudplT
	 tNriUc74UEbkXrUmvxpMuQoEtvBmhFpv7hakVnlsP3mm56Xho9Esrk4DJyota8FHlNdy/
	 GAz7qNkv36o/szCBwahfz3/jwWsxS1LS/+KLKR8U4D3pZO+9ljoVTi7+Mh5usQ8c1bxPR
	 bWTXgWQHEuC15NaB008EhN/Ix3ecH6pOMZuoUNxM2vh48OWlSTSTTHLkt4ey98OBFVbBk
	 dB6fNueJlIu2+KozjeKn6WFus5ETjeCAjoyYtQlGr9v7RVYkU9ZeOkSsRJpU13Bl5bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fradZLfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55523606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fradZLfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DFC1F00936;
	Wed, 16 Dec 2026 17:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441476;
	bh=WJvgUpwR9HG/xzr+OeFzB8Xs25OB0MWJtvYgy4wGUWE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fradZLfPac2OLZcpPRSrSBIBJ35AGhg9KbXloaEY9EcqS7mM4v2/4iMxbCBcMPMCu
	 ibxuD0dhlXdK1MvStocRPFxO6sRswxq89KzrnPCusGeChY862mZ6nth9fSC+5m2jg/
	 ZHwQQrLflxfXEqUle/WllJqiV/IMoojSMv/3taqsMA8BGY7g9/w8XWyj54zgRiboT7
	 JIMVciYzmFSNVTRVT9gBDz0tnpZw0WS/GQWj4Am63aFqbS+nBwo1Sqq7rJaECYaVya
	 E0zoQgfqvUMYzEUpIi+j8/OrqL3Io7xMXQ6xuukQoHx6tirYBPYgBp0GzYxhQnJr/z
	 uPX/avPQwAi2Q==
Subject: Re: [net-next PATCH] vlan: netlink: Reject unsupported NIC changes
From: netdev-bot+sashiko@kernel.org
To: phil@nwl.cc
Cc: pabeni@redhat.com, netdev@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 17:17:55 +0000
Message-ID: <179744147551.3136.1868329544837513375@kernel.org>
In-Reply-To: <20261215163139.3625340-1-phil@nwl.cc>
References: <20261215163139.3625340-1-phil@nwl.cc>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix is incomplete, or the commit message claims more than
  it does.
- [Low] The two new -EOPNOTSUPP returns in vlan_changelink()
  (net/8021q/vlan_netlink.c lines 144-150) set no extended ACK…
- [Low] Stale comment in vlan_newlink() (net/8021q/vlan_netlink.c lines
  205-207).

--

vlan: netlink: Reject unsupported NIC changes

This patch splits the VLAN changelink callback into __vlan_changelink(),
which keeps the old behaviour, and a new vlan_changelink() wrapper. The
wrapper returns -EOPNOTSUPP when IFLA_VLAN_ID or IFLA_VLAN_PROTOCOL is
present and differs from the stored value. vlan_newlink() now calls
__vlan_changelink() directly.

> diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
> index 8c0c33cff4539..5dd5081c88d04 100644
> --- a/net/8021q/vlan_netlink.c
> +++ b/net/8021q/vlan_netlink.c

[ ... ]

> @@ -135,6 +135,23 @@ static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
>  	return 0;
>  }
>  
> +static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> +			   struct nlattr *data[],
> +			   struct netlink_ext_ack *extack)
> +{
> +	struct vlan_dev_priv *vlan = vlan_dev_priv(dev);
> +
> +	if (data[IFLA_VLAN_ID] &&
> +	    nla_get_u16(data[IFLA_VLAN_ID]) != vlan->vlan_id)
> +		return -EOPNOTSUPP;

[Severity: Low]
Could this return, and the IFLA_VLAN_PROTOCOL one below, also set extack?
For example:

    NL_SET_ERR_MSG_ATTR(extack, data[IFLA_VLAN_ID], "Cannot change VLAN id");

rtnl_changelink() already returns -EOPNOTSUPP in other cases, such as
NLM_F_REPLACE, a mismatched rtnl_link_ops, or a missing changelink
callback. With a bare errno, userspace can't tell those cases apart from
this new one.

The other rejections of these attributes in this file set a message, in
vlan_validate() ("Invalid VLAN id", "Invalid VLAN protocol") and in
vlan_newlink(). vxlan_nl2conf() handles the same situation like this:

    if (changelink && (vni != conf->vni)) {
        NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_VXLAN_ID], "Cannot change VNI");
        return -EOPNOTSUPP;
    }

> +
> +	if (data[IFLA_VLAN_PROTOCOL] &&
> +	    nla_get_be16(data[IFLA_VLAN_PROTOCOL]) != vlan->vlan_proto)
> +		return -EOPNOTSUPP;
> +
> +	return __vlan_changelink(dev, tb, data, extack);
> +}

[Severity: Medium]
Is the IFLA_LINK case meant to be covered as well? The commit message
says the callback "simply ignored attributes it wasn't interested in" and
that it now returns EOPNOTSUPP "if unhandled attributes are present and
their value differs from the old one". However, only data[IFLA_VLAN_ID]
and data[IFLA_VLAN_PROTOCOL] are compared here.

vlan_newlink() requires tb[IFLA_LINK] and resolves it into
vlan->real_dev:

    if (!tb[IFLA_LINK]) {
        NL_SET_ERR_MSG_MOD(extack, "link not specified");
        return -EINVAL;
    }

    real_dev = __dev_get_by_index(link_net, nla_get_u32(tb[IFLA_LINK]));

On an existing device, nothing in rtnetlink consumes IFLA_LINK, and
do_setlink() never reads it. Consider a request like this:

    ip link set dev vlan0 link eth1 type vlan ...

It would go through
rtnl_changelink()->vlan_changelink()->__vlan_changelink(), return 0, and
leave the lower device unchanged. IFLA_LINK_NETNSID seems to have the
same gap.

That looks like the same silent no-op the commit message describes. When
IFLA_INFO_DATA is absent, rtnl_changelink() never calls ops->changelink()
at all. macvlan, ipvlan and macsec also ignore tb[IFLA_LINK] after
newlink. So a complete fix might belong in the rtnetlink core.

If the check stays in the driver, should the wrapper also reject a
tb[IFLA_LINK] that differs from vlan->real_dev->ifindex? Alternatively,
should the subject and body be narrowed to the VLAN ID and protocol?

> +
>  static int vlan_newlink(struct net_device *dev,
>  			struct rtnl_newlink_params *params,
>  			struct netlink_ext_ack *extack)
> @@ -188,7 +205,7 @@ static int vlan_newlink(struct net_device *dev,
>  	/* Note: If this initial vlan_changelink() fails, we need
>  	 * to call vlan_dev_free_egress_priority() to free memory.
>  	 */
> -	err = vlan_changelink(dev, tb, data, extack);
> +	err = __vlan_changelink(dev, tb, data, extack);

[Severity: Low]
This isn't a bug, but the comment above still says vlan_changelink(),
while the call is now __vlan_changelink(). After this patch those are
different functions. Should the comment be updated to name
__vlan_changelink()?

>  
>  	if (!err)
>  		err = register_vlan_dev(dev, extack);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215163139.3625340-1-phil%40nwl.cc
