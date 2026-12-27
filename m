Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361164;
	b=fz2tIXl6stMt8V26tr5KfP9ngS5scL5rIJrCxMoKD7n6gbC/IrldNIw0ZZchFSRXd7+G
	 mfCUZwZVzxyw8OZHOrY1axH34riVjBG7SkHuzydOeDXTdBmiXI5me1weOnvmFXm6H0mAp
	 uFV54gsB4RDCcC6S887iwxsWe9A1apbX/BvdjXFtQqHjPmMlg70I4P6N4QfbkKMRxUirz
	 p0KrTihqupm2JpbqrtUmUo64kP1iRtqG5tl8OXSyKBTJ50QyuzXaeP4VOgqwxm+S64duM
	 d3P6yhSAmRd6AjCI2yoCrFm+gV/DluEeIYi7Db8kj5xRVsFZcN0RjsKC3d6++Ud2sXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361164;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7zpMXO3zuQQ1Bt29UKvW89RTzBVDhmcREXUVYJ3gXYI=;
	b=t3JZV9/ai0UGv/1tA07hkxBaX3RotyFuPou4gKjcEePhybr8ap6Sc/Hm52L7RTWQ0b6+
	 sDWTe25KV/YNtEWhV0ebBm/nZYCKSGd6CG4AwTnAY9bzMg2hXkZ4xJHuxKvAD+ia92bnW
	 UVaB7wR37GEC0uDsJ5qffrVmCx6+CjAoAcWvWweuNAPy7MDWBpDy69ZJfhNLItsMb5l/W
	 odIHSirAZn3r3mra5zMPTvldfZn13rr0eXOFmPkF5x8QL1iEnqhDLFctfqswibUFp5kZQ
	 QIME1+axk90xQcN0Wzr04lkQMXAWU581WnoE5iRfV2QG3k+9zZ+OalqisNh0eZpxU9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEjWmRYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BB8606A31A;
	Sun, 27 Dec 2026 08:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEjWmRYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939B61F000DA;
	Sun, 27 Dec 2026 08:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798361163;
	bh=7zpMXO3zuQQ1Bt29UKvW89RTzBVDhmcREXUVYJ3gXYI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WEjWmRYncR9ujs7rFaJoGJrri4Zvvx8irCWgS/yyxbzY+MAJZgTvShMlqfEzWfa1+
	 NzCCGNd4n/NY2IEVab+C1z1AqexXwhtSiM3bq5abmKIWomYLy2W/fYx76i17rRzuMT
	 Gcq7YI9F/FkqaInY7SC/vNrPuF35u24DVsCGSR3sGTqNdf/4wIMbg4DKBCa4gfuYYH
	 LqTrRQoGT4FBViiEGlEDhwx6esvTijYp1lExiitaMxUzwuuKxS8obdPOP3jeoXsIIP
	 F42lrqTsNaCNFFypNPEo/l0NqkgDU73I07pVnFpHGU8Sb5jzHP0eJt6Zmyvl8zgvy5
	 UyKc64dHRjThg==
Subject: Re: [PATCH ipsec] xfrm: do not keep a route of another netns in
 tunnel device bundles
From: netdev-bot+sashiko@kernel.org
To: juny24602@gmail.com
Cc: netdev@vger.kernel.org, junvyyang@tencent.com, stable@kernel.org,
 corvus@tencent.com, steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 eyal.birger@gmail.com, benedictwong@google.com, sln@onemain.com,
 lorenzo@google.com, ipsec@lists.linux.dev
Date: Sun, 27 Dec 2026 08:46:02 +0000
Message-ID: <179836116211.179043.7075690836321779513@kernel.org>
In-Reply-To: <20261223081813.93584-1-juny24602@gmail.com>
References: <20261223081813.93584-1-juny24602@gmail.com>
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

Critical: 0 · High: 2 · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does nothing for vti/vti6 packets parked on the xfrm
  policy hold queue (DST_XFRM_QUEUE dummy bundles), so the use-after-…
- [High] In xfrmi_xmit2(), a bundle made only of transport-mode states
  keeps the other netns' route after this patch.
- [Low] The commit message justifies the replacement with 'xdst->route is
  only used to compute and revalidate the mtu of the bundle'.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  xfrm_create_dummy_bundle() leaks one reference on the original route…

--

xfrm: do not keep a route of another netns in tunnel device bundles

xfrmi_xmit2(), vti6_xmit() and vti_xmit() pass the skb's route from the
device's current netns into an xfrm lookup done in the creation netns, and the
resulting bundle keeps that route in xdst->route. This patch adds
xfrm_dst_drop_foreign_route(), which replaces that route with the path of the
bundle before transmit, to avoid a use-after-free of struct net in
dst_destroy().

> xdst->route is only used to compute and revalidate the mtu of the
> bundle. When the device is in another netns, replace it with the path of
> the bundle once the mtu checks of the device are done.

[Severity: Low]
Is this description of xdst->route accurate? There appear to be other users
of the field in the tree.

nf_xfrm_me_harder() in net/netfilter/nf_nat_proto.c uses it as the inner
route for a new lookup after NAT:

	dst = skb_dst(skb);
	if (dst->xfrm)
		dst = ((struct xfrm_dst *)dst)->route;
	...
	dst = xfrm_lookup(net, dst, &fl, sk, 0);

xfrm4_update_pmtu() and xfrm4_redirect() in net/ipv4/xfrm4_policy.c, and
xfrm6_update_pmtu() and xfrm6_redirect() in net/ipv6/xfrm6_policy.c, forward
PMTU updates and redirects to it:

	struct dst_entry *path = xdst->route;

	path->ops->redirect(path, sk, skb);

After the replacement, xdst->route is the outer path, which can have a
different address family from the inner packet.

No path from these users to a replaced bundle was found. The scrub functions
reset conntrack before dst_output(), and the NAT hooks check the
XFRM_TRANSFORMED flags on later passes.

Could the commit message list these users and say why they cannot see the
replaced route, and could the comment above the helper record the same
constraint?

> diff --git a/include/net/xfrm.h b/include/net/xfrm.h
> index 47aae21ea1cb1..698d27f38e2d2 100644
> --- a/include/net/xfrm.h
> +++ b/include/net/xfrm.h
> @@ -1133,6 +1133,28 @@ static inline void xfrm_dst_destroy(struct xfrm_dst *xdst)
>  	if (likely(xdst->u.dst.xfrm))
>  		xfrm_state_put(xdst->u.dst.xfrm);
>  }
> +
> +/* Replace the route of another netns in a new, unshared bundle by its path. */
> +static inline void xfrm_dst_drop_foreign_route(struct dst_entry *dst,
> +					       struct dst_entry *orig)
> +{
> +	struct xfrm_dst *first = (struct xfrm_dst *)dst;
> +
> +	if (!orig || first->path == orig)
> +		return;

[Severity: High]
Does this early return leave the foreign route in place for vti and vti6
packets that go to the xfrm policy hold queue?

Both vti_xmit() in net/ipv4/ip_vti.c and vti6_xmit() in net/ipv6/ip6_vti.c
have:

	if (dst->flags & DST_XFRM_QUEUE)
		goto xmit;

For such a bundle, xfrm_create_dummy_bundle() in net/xfrm/xfrm_policy.c has
set route, child and path to the skb's route from dev_net(dev):

	xdst->route = dst;
	...
	xfrm_dst_set_child(xdst, dst);
	xdst->path = dst;

So first->path == orig and the helper does nothing. The loop below would not
run either, since dst->xfrm is NULL for these bundles.

xdst_queue_output() then puts the skb on pol->polq.hold_queue in the creation
netns. If the netns of the device is dismantled while the packet is held, can
the hold timer reach the freed struct net like this?

xfrm_policy_queue_process()
  xfrm_lookup(net, xfrm_dst_path(dst), &fl, sk, XFRM_LOOKUP_QUEUE)
    xfrm_lookup_with_ifid()
      u16 family = dst_orig->ops->family;

For an IPv6 route, ops points to net->ipv6.ip6_dst_ops, which is embedded in
struct net. If the SA has resolved by then, xfrm_init_pmtu() also calls
dst_mtu(xdst->route), which loads ops->mtu from the same memory.

This needs net.core.xfrm_larval_drop set to 0 in the creation netns, a policy
whose SA is not resolved yet, and IPv6 packets without a socket, such as
forwarded traffic. Packets with a socket would keep the netns alive.

When the queue drains normally, xfrm_policy_queue_process() also builds a new
bundle on the foreign route and passes it to dst_output() without calling this
helper.

Substituting first->path cannot help here, because the path is itself the
foreign route. Would it work to avoid the hold queue for cross-netns devices,
or to re-route these packets in the creation netns?

> +
> +	for (; dst && dst->xfrm; dst = ((struct xfrm_dst *)dst)->child) {

[Severity: Medium]
This is a pre-existing issue that was not introduced by this patch, but does
xfrm_create_dummy_bundle() in net/xfrm/xfrm_policy.c leak one reference on the
original route for every DST_XFRM_QUEUE bundle?

It takes two references on the route:

	dst_hold(dst);
	xdst->route = dst;
	...
	dst_hold(dst);
	xfrm_dst_set_child(xdst, dst);

On destruction, xfrm_dst_destroy() releases only xdst->route. dst_destroy() in
net/core/dst.c picks up the child only when dst->xfrm is set, which is never
the case for these bundles:

	if (dst->xfrm) {
		struct xfrm_dst *xdst = (struct xfrm_dst *) dst;

		child = xdst->child;
	}

xfrm_dst_child() and xfrm_dst_path() both test for dst->xfrm or
DST_XFRM_QUEUE, but dst_destroy() has no DST_XFRM_QUEUE test.

This happens when net.core.xfrm_larval_drop is 0 and a lookup with
XFRM_LOOKUP_QUEUE matches a policy whose SA is not resolved, including the
retries from xfrm_policy_queue_process().

The leaked reference currently keeps dst_destroy() from running on the foreign
route in the hold queue case above. Fixing only the leak would expose the
reported dst_destroy() use-after-free there, so could the two be handled
together?

> +		struct xfrm_dst *xdst = (struct xfrm_dst *)dst;
> +
> +		if (xdst->route != orig)
> +			continue;
> +
> +		dst_hold(first->path);
> +		xdst->route = first->path;
> +		xdst->route_cookie = first->path_cookie;
> +		dst_release(orig);
> +	}
> +}

[ ... ]

> diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
> index 52c0dc28ea749..c6c025bd2199f 100644
> --- a/net/xfrm/xfrm_interface_core.c
> +++ b/net/xfrm/xfrm_interface_core.c
> @@ -503,6 +503,8 @@ xfrmi_xmit2(struct sk_buff *skb, struct net_device *dev, struct flowi *fl)
>  	}
>  
>  xmit:
> +	if (!net_eq(xi->net, dev_net(dev)))
> +		xfrm_dst_drop_foreign_route(dst, skb_dst(skb));

[Severity: High]
What happens here in xfrmi_xmit2() when the bundle consists only of
transport-mode states?

For those, xfrm_bundle_create() in net/xfrm/xfrm_policy.c does no new route
lookup and reuses the incoming dst:

	if (xfrm[i]->props.mode != XFRM_MODE_TRANSPORT) {
		...
	} else
		dst_hold(dst);
	...
	xfrm_dst_set_child(xdst_prev, dst);
	xdst0->path = dst;

Every xdst->route, the last child and xdst0->path are then the skb's original
route. xfrm_dst_drop_foreign_route() sees first->path == orig and returns, and
the packet goes to dst_output() in xi->net with the foreign route still held.

If the packet is still in flight when dev_net(dev) is dismantled, for example
in asynchronous ESP crypto, can the final release of the IPv6 route hit the
same access as in the commit's KASAN trace?

dst_destroy()
	if (dst->ops->destroy)

vti and vti6 do not seem affected, since vti_state_check() and
vti6_state_check() reject states that are not in tunnel mode. xfrmi_xmit2()
checks only x and x->if_id.

This needs an skb whose route points at another device in the netns the
interface was moved to, since otherwise the tdev == dev check drops it. A tc
egress redirect to the xfrm interface can provide one, as can the
md_info->dst_orig route restored by xfrmi_xmit2(). This comes from reading the
code; the race was not reproduced.

As the path is the foreign route here too, should xfrmi_xmit2() reject such
bundles, or re-route them in xi->net?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223081813.93584-1-juny24602%40gmail.com
