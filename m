Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677353;
	b=0l44g6uzlOHPwd6T+L++wRLcblSp4joYeLxgXTRYotr9XtG6JMeTRivvvzIiD96YOzQM
	 i+Yb9aJ002/6SA+T+SN4H21ExqUU+1DIwWkWJ8hP1O4gu9bpfBAh8FVCkEHhh6zXBfTIY
	 gSbPKLt9vN29u0Vv5QIjsGLh915xrTxNwE1K/Bzjdi9mdm5TpFTu08iTldCOfWSrwHvYG
	 HujxEA17bz0M6sqdHl86tzZ8CRmBvnxVOMFliM0LiZMbCwoB1jB5wcF9xpdvz6KbV8S0s
	 QCDFvboNuZ8aQzbRi/k3f+1r2sRGibnl/FlkEu1Nc9syqrQIX7oYqTvAmaU20TJ8Ggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677353;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PSia0Ode/vVxlGLHZqmedNPX45GYq5e3mryIBigWJ1Y=;
	b=gfndzI6INnuBKdK3pSCcOJwDQ4WxlXnvlXly1/Hzq0v4m1p9gXWnbndj/pXUFpy6jWC3
	 Vy04hassyhzMe2o7xxrNd6pujW/E+kYe65eYPCCIof4C72PoL1VGUJsASw3gbPy8fzcMY
	 Yxm+ieYMdtkFUfmCdke5Y1m6GA487oMlolRbnEN8PPDBze3GzFPejWaCb8CX0rOktdLmZ
	 GWGRxvZrI96Qb+w/KeAJipWkF0z7/FzSeYBPer/el7JT+6aJC4NWZkLHbEnpVkHNWQ5g2
	 5I3IbXhvayNUDqwc1Iskrj93+DHbYX+/O9MvMF1JDtkLdI3vVZ2Pi0hLURkdaYmiMag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7KKfKri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5C7606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7KKfKri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE561F000DA;
	Thu, 31 Dec 2026 00:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798677352;
	bh=PSia0Ode/vVxlGLHZqmedNPX45GYq5e3mryIBigWJ1Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k7KKfKriaFw3Yj86HM/wr9ue8Lr5ig7MSsA7CiEALIFqolM+YXStWmrKZi+r8RwdV
	 79SffAuPrf6cJBB4YWpsKHwhbMkShpxvmQG+ncbzTNXGJ8e3YsT3nFtsqlSyDZBArA
	 xTDvuBSv6c9m6NFJo5uIai4Kqug4Pd83GYVypbDa3nd05TgU85dav74hMcAlXeiB+1
	 CF4+WStxzAPGH0efB7DA80o6sQcbtqxKFJn4JPzbnUQI1LmsK+PjYjBf8XU4G5LSNO
	 iSFeY4hB67MYF2X2sNsEuTpvXfErWHP1ozMrTKaSQs66X8lrVEH2cNbOMpiK0dlHy+
	 6AWbPqiXvBXQg==
Subject:
 Re: [PATCH net] net: linkwatch: look up the lower device in its own netns
From: netdev-bot+sashiko@kernel.org
To: lee@jaeyeong.cc
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Thu, 31 Dec 2026 00:35:51 +0000
Message-ID: <179867735192.2435140.5112622051781793912@kernel.org>
In-Reply-To: <20261227.bug105.2ce961a6b6ae77d4@jaeyeong.cc>
References: <20261227.bug105.2ce961a6b6ae77d4@jaeyeong.cc>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] linkwatch_iflink_net() in net/core/link_watch.c returns
  dev_net(dev) when a driver implements ndo_get_iflink but has no…
- [Medium] linkwatch_urgent_event() in net/core/link_watch.c still uses
  the netns-unaware test `dev->ifindex != dev_get_iflink(dev)` (line…
- [Low] The commit has no Signed-off-by tag from the author (Jaeyeong
  Lee) or anyone else.
- [Low] Documentation/networking/operstates.rst (lines 136-139) still
  says the kernel recognises stacked interfaces "because their ifindex…
- [Low] linkwatch_iflink_net() in net/core/link_watch.c duplicates the
  iflink-to-netns resolution already in the static helper…
- [Low] The new teardown guard in default_operstate()
  (net/core/link_watch.c:71) adds a second plain read of dev->reg_state.

--

net: linkwatch: look up the lower device in its own netns

default_operstate() resolved the ifindex from dev_get_iflink() in the netns of
the upper device, even when the lower device lives in another netns. This
patch uses rtnl_link_ops->get_link_net() to pick the netns for the lookup, and
treats an equal ifindex as "no lower device" only if both namespaces are the
same.

Link: https://lore.kernel.org/netdev/879af1e3232451feee4a306c1e757bef188b0ee4.1600770261.git.sd@queasysnail.net/

> This issue was found with static analysis.
>
> Fixes: 8c55facecd7a ("net: linkwatch: only report IF_OPER_LOWERLAYERDOWN if iflink is actually down")
> Link: https://lore.kernel.org/netdev/879af1e3232451feee4a306c1e757bef188b0ee4.1600770261.git.sd@queasysnail.net/
>
> ---
> LLM assistance was used for the patch and commit message.

[Severity: Low]
This isn't a code issue, but the trailers have no Signed-off-by tag. Could one
be added, as Documentation/process/submitting-patches.rst requires?

The note about LLM assistance is below the --- separator, so it is dropped
when the patch is applied. The remaining changelog only says the issue "was
found with static analysis", without naming the tool.

Could the LLM note and the tool name be moved into the changelog itself?
Documentation/process/generated-content.rst asks for transparency about the
origin of content in changelogs.

> diff --git a/net/core/link_watch.c b/net/core/link_watch.c
> index 9c35aac8b2e98..689f619ecccb5 100644
> --- a/net/core/link_watch.c
> +++ b/net/core/link_watch.c
> @@ -33,6 +33,19 @@ static DECLARE_DELAYED_WORK(linkwatch_work, linkwatch_event);
>  static LIST_HEAD(lweventlist);
>  static DEFINE_SPINLOCK(lweventlist_lock);
>  
> +/*
> + * The ifindex returned by dev_get_iflink() belongs to the netns the lower
> + * device lives in, which is not necessarily the netns of @dev.
> + */
> +static struct net *linkwatch_iflink_net(const struct net_device *dev)
> +{
> +	if (dev->netdev_ops->ndo_get_iflink && dev->rtnl_link_ops &&
> +	    dev->rtnl_link_ops->get_link_net)
> +		return dev->rtnl_link_ops->get_link_net(dev);

[Severity: Low]
This isn't a bug, but could linkwatch_iflink_net() share code with the static
helper dev_get_iflink_dev() in net/core/dev.c? That helper already has the
same three-part test in negated form:

	if (!dev->netdev_ops->ndo_get_iflink || !dev->rtnl_link_ops ||
	    !dev->rtnl_link_ops->get_link_net)
		return dev;

	net = dev->rtnl_link_ops->get_link_net(dev);
	return __dev_get_by_index(net, dev_get_iflink(dev));

The two copies differ when get_link_net is missing. dev_get_iflink_dev()
returns dev itself, while linkwatch looks the ifindex up in dev_net(dev).

The existing helper can't be reused as is, because its "return dev" fallback
would lose the lowerlayerdown check for same-netns users without get_link_net,
such as DSA. Would a common helper with an agreed fallback work here?

> +
> +	return dev_net(dev);
> +}

[Severity: High]
Does this fallback leave the original problem in place for drivers that
implement ndo_get_iflink but not get_link_net?

Several in-tree drivers fit that description and can have their lower or peer
device in another netns:

  - ipvtap: ipvlan_link_new() resolves phy_dev in the link netns and
    ipvlan_get_iflink() is inherited, but neither ipvtap_link_ops nor
    ipvlan_link_register() sets get_link_net
  - DSA user ports: dsa_user_get_iflink() returns the conduit's ifindex, and
    a user port can be moved to another netns
  - netdevsim: link_device_store() links peers from two independently chosen
    namespaces, and nsim_get_iflink() returns the peer's ifindex
  - IPoIB child interfaces and virt_wifi: the lower device is resolved in the
    link netns
  - rmnet: same structure, though no carrier handling was found in the
    driver, so the practical effect may be small

For these, default_operstate() still looks up a foreign ifindex in the netns
of the upper device. If the foreign ifindex equals dev->ifindex, net_eq() is
trivially true and IF_OPER_DOWN is returned without looking at the real lower
device.

With ipvtap, carrier loss on a physical device in another netns goes through:

  ipvlan_device_event()
    netif_stacked_transfer_operstate()
      default_operstate() later runs for the ipvtap device

and reports down instead of lowerlayerdown in the same cases as the table in
the changelog.

With DSA, if the cable of a moved user port is unplugged and an unrelated
device without carrier has the conduit's ifindex, the port reports
lowerlayerdown although the conduit is up. Isn't that the wrong report that
8c55facecd7a, named in the Fixes: tag, was written to stop?

The wrong lookup in these drivers predates the patch, but the changelog
describes the fix as general. Could get_link_net() be added to the affected
drivers, or the netns of the lower device be obtained another way? Otherwise,
could the changelog state the restricted scope?

> +
>  static unsigned int default_operstate(const struct net_device *dev)
>  {
>  	if (netif_testing(dev))

[ ... ]

> @@ -53,11 +67,17 @@ static unsigned int default_operstate(const struct net_device *dev)
>  		else
>  			iflink = dev->ifindex;
>  
> -		if (iflink == dev->ifindex)
> +		if (iflink == dev->ifindex &&
> +		    (dev->reg_state > NETREG_REGISTERED ||
> +		     !dev->netdev_ops->ndo_get_iflink))
>  			return IF_OPER_DOWN;

[Severity: Low]
Can this new plain read of dev->reg_state in default_operstate() race with
netdev_run_todo() in net/core/dev.c?

netdev_run_todo() has already dropped RTNL when it does:

	netdev_lock(dev);
	WRITE_ONCE(dev->reg_state, NETREG_UNREGISTERED);
	netdev_unlock(dev);

The linkwatch worker holds RTNL, but netdev_lock_ops() is a no-op for devices
where netdev_need_ops_lock() is false. If such a device is still on
lweventlist while it is being unregistered, the two sides share no lock.

This looks benign, since NETREG_UNREGISTERING and NETREG_UNREGISTERED are both
greater than NETREG_REGISTERED and give the same decision. KCSAN could still
report it.

The earlier plain read, used to choose iflink, predates this patch. Would a
single netif_is_alive(dev) check, which uses READ_ONCE(), with an early return
of IF_OPER_DOWN replace both reads and simplify the condition?

>  
>  		ASSERT_RTNL();
> -		peer = __dev_get_by_index(dev_net(dev), iflink);
> +		link_net = linkwatch_iflink_net(dev);
> +		if (iflink == dev->ifindex && net_eq(link_net, dev_net(dev)))
> +			return IF_OPER_DOWN;

[Severity: Medium]
Should linkwatch_urgent_event() in net/core/link_watch.c get the same
treatment? It still compares the two numbers without considering the netns:

	if (dev->ifindex != dev_get_iflink(dev))
		return true;

Take a veth whose peer is in another netns and has the same ifindex. When the
peer is brought down:

  veth_close()
    netif_carrier_off()
      linkwatch_fire_event()
        linkwatch_urgent_event()

the comparison above is false. Unless the device is a LAG port or master, the
function then returns:

	return netif_carrier_ok(dev) &&	qdisc_tx_changing(dev);

which is also false, because the carrier is already off.

The event is then non-urgent and can be deferred by up to HZ. An urgent-only
pass of __linkwatch_run_queue() repeats the same test and puts the device back
on lweventlist.

Until the event is processed, the old operstate stays visible and no
RTM_NEWLINK is sent. The final state is correct, and the same veth with a
non-colliding peer ifindex is handled immediately.

The comparison predates this patch, but it breaks the rule given in the
changelog, that an equal ifindex means "no lower device" only if both
namespaces are the same.

Calling get_link_net() there doesn't look like a drop-in fix, because
linkwatch_fire_event() can run without RTNL and veth_get_link_net() uses
rtnl_dereference(). Is there another way to cover this case?

[Severity: Low]
With this net_eq() condition in default_operstate(), does
Documentation/networking/operstates.rst need an update too? Its section on
the kernel driver API still says:

  !netif_carrier_ok():
   IF_OPER_LOWERLAYERDOWN if the interface is stacked, IF_OPER_DOWN
   otherwise. Kernel can recognise stacked interfaces because their
   ifindex != iflink.

A device with ifindex == iflink is now also treated as stacked when its link
netns differs from its own, and IF_OPER_LOWERLAYERDOWN can be returned for it.

Could the text say that ifindex and iflink are only comparable within one
netns, and that the link netns has to be considered as well?

> +
> +		peer = __dev_get_by_index(link_net, iflink);
>  		if (!peer)
>  			return IF_OPER_DOWN;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227.bug105.2ce961a6b6ae77d4%40jaeyeong.cc
