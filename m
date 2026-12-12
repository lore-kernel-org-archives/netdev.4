Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097195;
	b=GHiIT4JkMSCgn91hRDmJTjFWCMlu10GmPgXnBGPbKddC7XOASemThRejCAZ7K27EMY+I
	 Esa7AhZ7RXiFRB9yj5KzKyeljO+u+mf6NsLC4sY6e1DB6rlET3dpxvIunOcRn4yZHHEAX
	 baRJHdbFiraukqz5IwCnBvF7bKpN30ZwAyzBhF+dctopP2dBcXqlw3AflHrSiOPYTILZT
	 ewRukR9RfIXKm3TiImySXUaMSBllGXpxYbMo+tFGw7dXboC791XaQsLoklLl2WEQpdXq1
	 u2IG64h/PEm65N+fwM3jmnfZAjePFOeoLl0LefF3Lfq0RceBENkbdEVuEw/a1Ck/48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097195;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WhrEvHqOzBLZRULJjISlMuiOX5C+j3Mdl4e9Z7ZDX7M=;
	b=qmv0q5bC1KrtDkFIBHpVsL5+91es9s1Fr0fwv8LEXwDATIgopKhG74aP0HKWZ/2PY9lD
	 LQU8hHfoGkrCQSVoI3o3gyO510NhOcFhmlaYyTXIQQ4imksoWvo6qT3PSodmlv1+/zcw7
	 8gmr7Y5DNDNFTR5kjdD4dyncijXjzvnW0Ym8U+CttbrWkEiGSRi+vZ4yH5MNoj/EZPJX2
	 +zGwAtgi7Q/w0KXBWbRJWeX8gTo87fvP4xxMx0qeMp6Nj7ktH9d5/y7k7+r33l7BbA5Vp
	 PCsyZBdiTFqfPoqPr6G/YTSOkndyZe48YXjfUpbh17Rbm5QupOgcTWUXxEdHURUCxEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkOYGK7N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F46B606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkOYGK7N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052B61F01565;
	Sat, 12 Dec 2026 17:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797097194;
	bh=WhrEvHqOzBLZRULJjISlMuiOX5C+j3Mdl4e9Z7ZDX7M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MkOYGK7NR8+8bFs1nm9yGoW9CZRY5w0LEr/YJzgnoMfNLFDJzMohtAuER0TKCKJwK
	 ly1836m65V38pU2oggKnLaVVrP1U4X2NX9Mpvd5b2cBeA1e03KLT329TeVUIeFuk91
	 hb5QZUz2lVwWzurUoQQvzNVqXe63w7eADHBS7h+ZqVzUA46CQ1WyFmbUXrTbBAADIz
	 L9kzvYqAMd6KQYOVQVmW29mgNqs+eUIJTZhqNELh1E0Tljs2JO08avfTPaLrJEFjAw
	 t3ZqKx04j2tyW9W5nf1qFhRMlX0r7gLEPuIiDEORsnw42h3u82KPvTKmorpe2YtJcP
	 0Dx4zSlGBmwBA==
Subject: Re: [PATCH net-next] openvswitch: give the CT limit exit helpers
 their real pointer type
From: netdev-bot+sashiko@kernel.org
To: xuyuqiabc@gmail.com
Cc: netdev@vger.kernel.org, dev@openvswitch.org, aconole@redhat.com,
 echaudro@redhat.com, i.maximets@ovn.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 vega@nebusec.ai, weir@nebusec.ai, xuyq21@lenovo.com
Date: Sat, 12 Dec 2026 17:39:53 +0000
Message-ID: <179709719353.3148.14967153745102435017@kernel.org>
In-Reply-To: <20261208223639.82501-1-xuyuqiabc@gmail.com>
References: <20261208223639.82501-1-xuyuqiabc@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message names a cause for the sparse warning that
  the diff never touches.

--

openvswitch: give the CT limit exit helpers their real pointer type

This commit changes ovs_ct_limit_exit_start() to return
struct ovs_ct_limit_info * instead of void *. It also changes
ovs_ct_limit_exit_finish() to take that type directly. The goal is to
silence a sparse warning about rcu_replace_pointer() that the kernel test
robot reported.

Closes: https://lore.kernel.org/oe-kbuild-all/20261206192628.ueMIjtzc-lkp@intel.com/

> diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
> index d3326edcabf76..17a957d170b1c 100644
> --- a/net/openvswitch/conntrack.c
> +++ b/net/openvswitch/conntrack.c
> @@ -1631,7 +1631,8 @@ static int ovs_ct_limit_init(struct net *net, struct ovs_net *ovs_net)
>  	return 0;
>  }
>  
> -static void *ovs_ct_limit_exit_start(struct ovs_net *ovs_net)
> +static struct ovs_ct_limit_info *
> +ovs_ct_limit_exit_start(struct ovs_net *ovs_net)
>  {
>  	return rcu_replace_pointer(ovs_net->ct_limit_info, NULL,
>  				   lockdep_ovsl_is_held());

[Severity: Medium]
Does this change actually reach the construct the commit message blames?
The message says:

    sparse reports that conversion as an incompatible initializer
    because the macro types its temporary from the replacement argument.

That temporary is declared in rcu_replace_pointer() in
include/linux/rcupdate.h:

    typeof(ptr) __tmp = rcu_dereference_protected((rcu_ptr), (c));

The rcu_replace_pointer(ovs_net->ct_limit_info, NULL, ...) call in
ovs_ct_limit_exit_start() is the same before and after the patch. The
replacement argument is still a bare NULL, so __tmp is still declared as
typeof(NULL). The struct ovs_ct_limit_info * to void * initializer is
generated exactly as before.

The patch changes only the enclosing function's return type and the
parameter type of ovs_ct_limit_exit_finish(). Neither one changes how the
initializer inside the macro's statement expression is type-checked. The
only change that would retype __tmp is casting the NULL argument, and the
message rules that out.

Several other in-tree callers also pass a bare NULL and assign the result
to typed pointers, for example in net/hsr/hsr_framereg.c,
net/batman-adv/gateway_client.c, net/ipv4/tcp_output.c, net/ipv4/tcp.c
and net/mac802154/scan.c. That makes the macro-temporary explanation look
unlikely to be the real cause.

If the warning really came from the void * return or parameter
conversions, could the commit message be updated to describe that? If
the initializer diagnosis is correct, is the sparse warning still present
with this patch applied?

Could the actual sparse output from the LKP report be quoted in the
commit message, with confirmation that it goes away after this patch?
That would show whether the Fixes: and Closes: tags are satisfied.

> @@ -1641,9 +1642,9 @@ static void *ovs_ct_limit_exit_start(struct ovs_net *ovs_net)
>   * RCU grace period must elapse before this function runs.  The pernet core
>   * guarantees the grace period between the .pre_exit and .exit callbacks.
>   */
> -static void ovs_ct_limit_exit_finish(struct net *net, void *data)
> +static void ovs_ct_limit_exit_finish(struct net *net,
> +				     const struct ovs_ct_limit_info *info)
>  {
> -	const struct ovs_ct_limit_info *info = data;
>  	int i;
>  
>  	if (!info)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208223639.82501-1-xuyuqiabc%40gmail.com
