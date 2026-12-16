Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429943;
	b=NTBni1PSEkQIS67uGTZ66XBdGoyX4INOLQQfNBg236WOiV5GtwunKEcllXk63ITgIk37
	 vKTXKTo5FQznEGIqt0h6aG6LeebEJWXqF4mGeF5uNWJj+bhS1fOHG518ISKeVisPLIATw
	 M64ACpSnUwUCzP81/eYfyH5DB5AvpMb3nURxp9LL8Q+1MsrWwXilTVhrLH+0Gic2kFDW2
	 BIeerW2zBwOifELut5CBHr/Xjww4DJ8nHbVOnw+w0ZPoLck+aolqvUN8R+VEoBsVTGCQJ
	 f3r1ZWiaiNpSQGDfL7vIpNK2FRU6dEWXDi6XLEXdvKzxwYdtN56/r6o7zvtEbLTMVQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429943;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7AgJqgQvGVKi9erStaJkjUaCqWB5CHZuWIme6YXQ1G4=;
	b=TnC9b+xSLo0R0oF3tdqmaRLDeJGrpHXC68coJwP9XwlqfWPacOWJPgJdS/WapPcFMmEp
	 iH+1YYy1W45gJhPIE4cO1h4vRcNzSGsN+mHwM+7V9xkkqlvF1QKiztJwzwGiDFSvqk9Qx
	 8v6Pdh9+2o9ZVIOHKotOOQnHCyzuWCviWWvWui01ZQ+z7UU/zB7gVS2cXZAWSp35TjRIT
	 i+y0jy7egeWmEekwS/Mb4QoV5DTFTkRaHm0k1+L0DTFvnCMBhROgQym0kRm2GJhe3rji2
	 u05GobQbqzfYVh2EA6A3n3H4I29YYopiXyrAWsmrcQaPwVXjHEhNiWlEfEXGOYJiXaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWIHufV4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC8460A3803
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWIHufV4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8341F01569
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429943;
	bh=7AgJqgQvGVKi9erStaJkjUaCqWB5CHZuWIme6YXQ1G4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DWIHufV4cRCAWwGSMRGI1mNVzk/J2bvHcz8RUc7adJeslPnPFKyWPRkVjJQBOEes7
	 seCYKsdquBoVmq1PEdfYvE697gTR6sfDvBTxsNLDK3y5FOGrCNqkt7YmuFuS8LNJ60
	 yCwyMnp+lbre9OZIAM/lBp8mbTcwi/I0kDv1y9vnv7GwDy0nYFw6ugWqH2r670rTC7
	 Hw5OKXAtfx5WcGO0J0N3uXLhXjpULxH3Q9kpfB5HKHoeCBnj0PG9mxxUiVUgMlfF3C
	 briPq+cCdpOA/EbMBrBQMjXzQBX/aWU6BaPEHPC/DC53XEc7bpAnlcqcNc1bcSMptS
	 opzLBqobzOQpw==
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4a77761ff8aso1104061fac.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:05:43 -0800 (PST)
X-Gm-Message-State: AB4q+uERa4AltLbXLAg1NutIUpjxEyHzJHoHWJrDyEegypvHztdUTkEg
	2zaZ1BqpkaD0A1DGagZvTWUJE2M7KKi3zg+A+FV7Atv3NqLfrJ4mBaeNJeFttXIjlBg+ffwwsyd
	81cVclizfAD4+5PW85IZGGYqWqC5oFn8=
X-Received: by 2002:a05:6870:1426:b0:4a7:2342:e65f with SMTP id
 586e51a60fabf-50929a7a652mr1876185fac.61.1797429942718; Wed, 16 Dec 2026
 06:05:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216135017.742-1-n0ps1edzz@gmail.com> <20261216135017.742-2-n0ps1edzz@gmail.com>
In-Reply-To: <20261216135017.742-2-n0ps1edzz@gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 15:05:31 +0100
X-Gmail-Original-Message-ID: <CAL4WiipbUTsKV-NrD9YUg9kD_wnjOnzpt66H-7noO-pyvJuUeQ@mail.gmail.com>
X-Gm-Features: Aa3M54rmAtxdRI-cHnJhQId8xsDW9MaRVXJELh2XlTXSfDEq3QVeSlKaHZVv5LA
Message-ID: <CAL4WiipbUTsKV-NrD9YUg9kD_wnjOnzpt66H-7noO-pyvJuUeQ@mail.gmail.com>
Subject: Re: [PATCH net v3 1/5] net: core: wait for late dst device RCU readers
To: Zhou Qiuyue <n0ps1edzz@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, davem@davemloft.net, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Hangbin Liu <hangbin.liu@linux.dev>, ipsec@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 14:50, Zhou Qiuyue <n0ps1edzz@gmail.com> a=
 =C3=A9crit :
>
> Route flushing replaces each dst device pointer with the blackhole device
> and drops the old device reference.  Readers which started before that
> replacement can still be using the old pointer when
> netdev_wait_allrefs_any() observes the unregistering device's final
> reference.
>
> Wait for those readers after the reference count reaches one and before
> removing the device from the todo list.  Recheck the reference count
> because a reference can be acquired while the grace period runs.
>
> This placement addresses the v2 review: the earlier grace period ran befo=
re
> the final dst callbacks and therefore could not cover these readers.
>
> OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
> revision.  The author directed that their DCO sign-off be added.
>
> The five-patch series builds in a W=3D1 kernel.  A targeted QEMU test pas=
sed
> 100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.
>
> Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
> Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev=
_run_todo().")
> Link: https://lore-kernel.gnuweeb.org/netdev/179584815675.3135.5910244068=
046256837@kernel.org/
> Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
> ---
>  net/core/dev.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/net/core/dev.c b/net/core/dev.c
> index 4697b81..7c40554 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -12064,6 +12064,9 @@ void netdev_run_todo(void)
>                 struct net *net;
>
>                 dev =3D netdev_wait_allrefs_any(&list);
> +               synchronize_net();
> +               if (unlikely(netdev_refcnt_read(dev) !=3D 1))
> +                       continue;
>                 list_del(&dev->todo_list);
>                 net =3D dev_net(dev);
>

Nope.

This adds one synchronize_net() per device, and RTNL is not held here,
so these are not expedited.

Dismantling a netns with thousands of devices would wait for thousands
of consecutive grace periods. This defeats the purpose of the commits
you list in the Fixes: tags.

We need one grace period per batch, not per device. Something like
(untested):

LIST_HEAD(done);
...
while (!list_empty(&list)) {
dev =3D netdev_wait_allrefs_any(&list);
list_move_tail(&dev->todo_list, &done);
}

/* Wait for dst_dev_rcu() users. */
if (!list_empty(&done))
synchronize_net();

cnt =3D 0;
list_for_each_entry_safe(dev, tmp, &done, todo_list) {
struct net *net =3D dev_net(dev);

list_del(&dev->todo_list);

/* paranoia */
BUG_ON(netdev_refcnt_read(dev) !=3D 1);
...
}

About the changelog and tags:

The two Fixes: tags only cover the uncached lists flushes, which used to
run from the NETDEV_UNREGISTER notifiers, before the synchronize_net()
in unregister_netdevice_many_notify().

dst_dev_put() calls from RCU callbacks (rt_fibinfo_free_cpus(),
fib6_nh_release_dsts()) are older than that. Please describe the two
cases separately.

Same remark for patches 2-5: these readers were not in an RCU read-side
critical section at all, so they were not protected before the batching
either. The Fixes: tags you had in v2 were closer.

Please also:

- Keep in the changelogs how each issue was found, and the KASAN
  reports you had in v2, stating clearly which ones needed an added
  delay to trigger. netdev-bot already asked for this.

- Move the "addresses the v2 review" and other revision notes after
  the --- marker, and do not repeat the same paragraphs in every patch.

- Use lore.kernel.org for Link: tags.

"100 iterations without a fault" does not tell us much, given that you
needed an artificial delay to trigger the reports in the first place.
Please test with the same instrumentation, before and after the series.

Also note that many dst->dev readers in the same paths (ip_setup_cork(),
__ip_append_data(), raw_send_hdrinc(), ...) still run without RCU
protection. Please state in the cover letter what the series does not
cover.

pw-bot: cr
