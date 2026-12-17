Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531999;
	b=fjERmMStDM2oKHuBSKZrO4IE0Va/F1LI6kDq+DjjMXjTq+FY3O8ozgrcexRA+Z2vlG5U
	 nAsBuvGbFGuLe3qaHMV3QkHrcYL32+WmItA4WXDAAEfqWBuWF8eABX7voLO/l/ZPEmIRB
	 OgJO2rqLjI29Ic7JxxU6LsCOXvETcBI7z64OMtllCNboZ+dUfoSG8mW1IJBO7B9DLJ0yY
	 f8wzdriqJiVuGdnHsnKdHJNrf5Bx4CV58wpNDGuCYTl2n+N/XO650UD8twgO1ZXaaoOXK
	 j78f4bT7gIyxk15g7GlS+B4Tf4Z0WvdQfu/3wgMdoZsKokOjoeg1F9kdSoLzQi6XoMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531999;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cV8YUVqVDfuxQGA3q/VYIzIchTjQsxor7PPP1uL6H2I=;
	b=Ds3icRGZQHYVgEcXm1A8YjjfQtxGim5RHahtqonzcdDFsSA/J707pIr+32MCupiWYTnc
	 u0UExuP+jX5vIIgA5dcYW+f6KsshAz443qMtBwKejH4n5Ms5wV74iT8pzmDPoWEBM9zp5
	 2LspeBptABJOYedGozsh1YGw/1MKKnPstplqgx8uG6IPFV3A4L8ccImSLGAT6rFfRShPY
	 It3MRq+xfj6L1iq3VJrG1pRAb04HLEhh4oSnVph78ebw33evqA0ebJ3RKzWbIfN74ZYcm
	 DTRnM4w66IqHqngA0farA9TZ3tuMjYPULsFMJFinybjB8ZY1xLpKhS2o2P/4lzcC8RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIldWbb4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4C7606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIldWbb4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B4F1F000DC
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531999;
	bh=cV8YUVqVDfuxQGA3q/VYIzIchTjQsxor7PPP1uL6H2I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BIldWbb4liUT+YCxmghoGiKE/UqP131PrTFUNocnNmpuo3lMMktyQ9IrBE7LA4zCu
	 +2sotznhOgbBhcD7LWbEVDOtidGOVKYuwUvS4thXDqG5m88y5vXiee8LVYb4THzC4N
	 Z1tCAw1J5eqByDKpB1lCSasuCvLMmvDHDhlgszkrHIE0GmIRXHAonXPtZDYEU5NQtg
	 yozJu2xfpcVSIdO2lilSJBHg4JCYGt1r3YIsWOh6I5Fsnw3mO5P0BgWlQTecbiCbxk
	 9GTY+6gJlvd0vSZMtmA3sGptbHaCZV0dnypsT00hNEhry/lwzwvJgXBmyobHJvjj+o
	 dgeFc5Nyf+FuA==
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-483a66818edso629738fac.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:26:39 -0800 (PST)
X-Gm-Message-State: AB4q+uGy7ElmVYYB8VaoGXxLRJYO/Uh1cjYrnVkoOEkYabgXPKCw0qdn
	HMFP07octQpUWIy7dOBm9NeE28ybCZ1vZGfx0393nAw6ONFSqA71X6QkOfv7Ji0hGJcdgyzeNIb
	VPwxaO4Y5vWzSes8ryPQF/kmlGuUdiVo=
X-Received: by 2002:a05:6870:ac88:b0:499:6b20:13df with SMTP id
 586e51a60fabf-50c8cc8611amr1831807fac.30.1797531998537; Thu, 17 Dec 2026
 10:26:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217174653.2155100-1-n0ps1edzz@gmail.com> <20261217174653.2155100-2-n0ps1edzz@gmail.com>
In-Reply-To: <20261217174653.2155100-2-n0ps1edzz@gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 19:26:27 +0100
X-Gmail-Original-Message-ID: <CAL4WiioGBCWs9-8BQb1i-NbZOCbQXY+cTROF+20_E-dgxFTqEg@mail.gmail.com>
X-Gm-Features: Aa3M54rVnrwT9AgIxslrEsqf4yn1NCXYr7rJdKBR60ED-ESERaXsim6an99TA2Y
Message-ID: <CAL4WiioGBCWs9-8BQb1i-NbZOCbQXY+cTROF+20_E-dgxFTqEg@mail.gmail.com>
Subject: Re: [PATCH net v4 1/4] net: core: wait for late dst device RCU readers
To: Zhou Qiuyue <n0ps1edzz@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org, 
	idosch@nvidia.com, weiwan@google.com, kafai@fb.com, kuniyu@google.com, 
	hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 18:47, Zhou Qiuyue <n0ps1edzz@gmail.com> a=
 =C3=A9crit :
>
> dst_dev_put() can run from RCU callbacks such as rt_fibinfo_free_cpus()
> and fib6_nh_release_dsts().  Those callbacks may run after
> netdev_run_todo()'s initial rcu_barrier() and drop the last dst-held
> reference to an unregistering device.

This is too terse, and I think the rcu_barrier() part is misleading.

Whether the callback runs before or after the initial rcu_barrier()
does not matter: rcu_barrier() waits for queued callbacks, not for
readers. What matters is that nothing waits for a grace period after
the last synchronize_net() of unregister_netdevice_many_notify().

Please spell out the whole chain:

1) Per-cpu dsts cached in a nexthop (nhc_pcpu_rth_output, rt6i_pcpu)
   keep pointing to the device until free_fib_info_rcu() or
   fib6_info_destroy_rcu() run. Removing the routes under RTNL only
   queues these callbacks.

2) From these callbacks, dst_dev_put() both replaces dst->dev_rcu
   and releases the device reference.

3) The grace period preceding these callbacks does not help a reader
   owning a reference on the dst (sk_dst_cache for instance). It can
   enter an RCU read-side critical section and load dst->dev_rcu
   right before the callback runs.

4) Once the device refcount reaches one, netdev_run_todo() frees
   the device without waiting for this reader.

If you want to keep the mention of callbacks queued after the initial
rcu_barrier(), please give a concrete example, e.g.
rt6_uncached_list_flush_dev(NULL) -> ip6_dst_ifdown() ->
fib6_info_release() -> call_rcu_hurry(fib6_info_destroy_rcu).

Please also say in the changelog that this patch was not reproduced
on its own, as you wrote in your v3 reply.

>
> The later batching changes moved rt_flush_dev(NULL) and
> rt6_uncached_list_flush_dev(NULL) into netdev_run_todo().  Those flushes
> also replace dst->dev and drop the old reference after the barrier.
>
> In either case, netdev_wait_allrefs_any() can observe the final reference
> while an RCU reader still uses the old pointer.  Freeing the device then
> causes a use-after-free.
>
> Collect completed devices, wait for one network RCU grace period after
> the whole batch completes, then free them.  This avoids one grace period
> per device.
>
> Sashiko reported the missing writer-side grace period.  Ido Schimmel
> confirmed it and suggested the fix.
>
> Fixes: 4a6ce2b6f2ec ("net: introduce a new function dst_dev_put()")
> Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
> Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev=
_run_todo().")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
> Link: https://lore.kernel.org/netdev/179550368695.3135.125790946049541751=
82@kernel.org/
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Link: https://lore.kernel.org/netdev/20261125190113.GA421469@shredder/
> Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
> ---
>  net/core/dev.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
>
> diff --git a/net/core/dev.c b/net/core/dev.c
> index fc8b79d604c..4bae07d8baf 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -12018,6 +12018,7 @@ void netdev_run_todo(void)
>  {
>         struct net_device *dev, *tmp;
>         struct list_head list;
> +       LIST_HEAD(done);
>         int cnt;
>  #ifdef CONFIG_LOCKDEP
>         struct list_head unlink_list;
> @@ -12060,13 +12061,19 @@ void netdev_run_todo(void)
>                 rt6_uncached_list_flush_dev(NULL);
>         }
>
> -       cnt =3D 0;
>         while (!list_empty(&list)) {
> -               struct net *net;
> -
>                 dev =3D netdev_wait_allrefs_any(&list);
> +               list_move_tail(&dev->todo_list, &done);
> +       }
> +
> +       if (!list_empty(&done))
> +               synchronize_net();

I think that such a costly barrier in such a place needs a comment, like

/* dst_dev_put(), rt_flush_dev(NULL) and
 * rt6_uncached_list_flush_dev(NULL) can replace dst->dev_rcu
 * and release the device reference without a grace period.
 * Wait for dst_dev_rcu() users before freeing this group.
 */


> +
> +       cnt =3D 0;
> +       list_for_each_entry_safe(dev, tmp, &done, todo_list) {
> +               struct net *net =3D dev_net(dev);
> +
>                 list_del(&dev->todo_list);
> -               net =3D dev_net(dev);
>
>                 /* paranoia */
>                 BUG_ON(netdev_refcnt_read(dev) !=3D 1);
> --
> 2.56.1
>
