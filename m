Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025506;
	b=on5uqDVxc9wNBsaR/Mc3hUMgCW6lYlnMuClsJmIM6h1zGNs2Tme2TtcQvhP1lZeEV6J8
	 0N4/0QyXEVN14Yu8MEVFsK2puF6KukGYyYmHI1EL3MuKEDeuD6hSC9PQDQh98rtwJzGLH
	 KrciR6C4gv+QB57WIKqbjQPxQ/Rhu0zDIEbmlDvnoBVcs1iiaSmfpcwZYIBYCz4FJugzq
	 72Nw/3Kz00XgFzjxz/WcWolIDnlIJ/Y5N1Q5fSRhkYOVjc9ppWRNsA5IEYFpdtdDo/mgB
	 z+9PPOJo5zKSeTRAZc0/ogzylE7bmPoYZSHXs5eSDEhIhZJD/BClkMOvOniIvYpdpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=JhcFHn6mdk7xmLPxnppLr/fr5ZAXRalbIbmczuU+LGc=;
	b=A78cOt2nVo3usSFIcig9nc5oJZGnHW+wjI/FJT0QxdxcUJ/xTXn6iN6TvIRUbPI7TX/m
	 vFSSSY4HY9CqFZ2eLcJJGzlF0wbIF6Wcukqv/TsU/WP1Alynk2bo+IAyjXCOGEdkfTxKa
	 HS+x0ZgiZLh8fj5hNiHffQ6+zYJzdanilT5kgByMWUOGTrplOk7PHUACLsPjsfmpznF/0
	 j+4NwUSB0EOnBSnaoJP477v2h+NjRWpgC7K3O2NqfcoCKTFW2t2yFknJOX9TXJwl0Toul
	 //DFLIInT1sEUr0ouVumQJiGm5QMRYeRZMDyTzu4ruudIAusBIk4Ly6JOuztw472wfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="B8c/imdH";
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E7C606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B8c/imdH
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921246186bfso30000026d6.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797025505; x=1797630305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JhcFHn6mdk7xmLPxnppLr/fr5ZAXRalbIbmczuU+LGc=;
        b=B8c/imdHTIB7lRSdxQPo+/kB6qosMIlLJ0zAGg9li+cd2x5SE7OuefYLVTY059QkOL
         gr5j5nRVzyI8cwcWFt7MrVRqZwLmaCGa9jMbfKZHWS7EnPXIh4xejipQUh/u5sAzeBVL
         G2JyEeDZF/PmtF5z1C6nPtSV+SkyWTXQ3hcgd0VvCkLZiAQAudx6nSOKTKld2dQgHAej
         uBaV8NT49/yIYhm9bmqvxxyLCc2VebA9Cu9rEbFhLD4AXEm86OCbGLo3l9L1tQEWPog1
         tryVcdVT8bIKA13ysVpXnEms1TgCmq/Wy/f/Hm90efvV5wHE43hDchVK3rxQWvHc8LD7
         2zjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025505; x=1797630305;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JhcFHn6mdk7xmLPxnppLr/fr5ZAXRalbIbmczuU+LGc=;
        b=dnjIYK3+ZVKEz3q6KrjJX5MFDgOShwnf3LWXO4fRqpGUvOZ1sVfb7uhlpWxdQDuGow
         g8IvKiE4gLuK3MY35KdmqlSb19TVS7T8b1lzV9FHbJH61GcPV7dbsgdJ+tmsuorPfXWY
         T7o15sjo+KjuVkpAURDq6cs39R6RR122VVOqvYCeALTbYEefQ+tt1nFkDreS4+zSfVku
         DrppE7oT9UK2saOrYwtnAFs9+KGQj3YyqONUAXWmZbY9l7EamxG05+rJ70eP8BHzhKvQ
         ltWsOe3SsuokLq+R5FcXEPo1XHsfqUfBs0G0yVJpqEycWvKnatq8Q6VeWnGz2iEOn94y
         A3JQ==
X-Forwarded-Encrypted: i=1; AL+hErF3oRhGLmAnA8e/6HbmlLvrP4hxq0BwvcRibdMqqJR3wDQx/0UBai1AxxP5VJeEoqz3NUBPA60=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T1aIOH+FXEaKJXrhe6tfXyepjvTtGJhLcmUkPtlNAS++AwD1Z
	n2Lgfyvp+Cfbg63hzLlbcme63NgZz0YreAU/YwYJ60PDIzdUhM3TKwDFdzOet4DKoOKOZ/fjHGc
	5ycnWG4Of4w==
X-Received: from qtbko15.prod.google.com ([2002:a05:622a:788f:b0:533:86e9:44e4])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:a881:b0:55d:8486:afe
 with SMTP id d75a77b69052e-55e99113a8dmr63193711cf.74.1797025504789; Fri, 11
 Dec 2026 13:45:04 -0800 (PST)
Date: Fri, 11 Dec 2026 16:45:04 -0500
In-Reply-To: <20261207051002.12653-1-juanagusnicco@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207051002.12653-1-juanagusnicco@gmail.com>
Message-ID: <willemb.64a5026814fe@google.com>
Subject: Re: [PATCH net] net: fix use-after-free of a stale cached route in __sk_dst_check()
From: Willem de Bruijn <willemb@google.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>, netdev@vger.kernel.org
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com, 
	willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org, 
	brauner@kernel.org, lucien.xin@gmail.com, jchapman@katalix.com, 
	bcrl@kvack.org, Juan Agustin Niccolini <juanagusnicco@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Juan Agustin Niccolini wrote:
> __sk_dst_check() relies on the socket lock: if the cached route is
> stale, it clears sk_dst_cache with a plain store and releases the route
> it read. L2TP calls it on UDP tunnel sockets, through ip_queue_xmit()
> and inet6_csk_xmit(), holding only sk_lock.slock, while udp_sendmsg()
> and udpv6_sendmsg() check and replace the cached route without any
> lock, with sk_dst_check() and sk_dst_set(). When both drop the same
> stale route, it is released twice and freed while the per-CPU route
> cache and queued packets still point to it:
>=20
>   BUG: KASAN: slab-use-after-free in ip_rcv_finish_core+0x16ca/0x1e70
>   Read of size 2 at addr ff11000004e62038 by task l2tprace/210
>=20
> dst_input() then calls the freed route's ->input.
>=20
> An unprivileged user can trigger this in a user and network namespace:
> a PPPoL2TP socket creates the tunnel on the user's own UDP socket,
> send() on that socket races with writes to the session, and route
> changes make the cached route stale. A netem qdisc, also added in the
> namespace, keeps packets holding the route until after it is freed.
>=20
> Fix this by clearing sk_dst_cache with cmpxchg() and releasing the
> route only if it was still cached; otherwise whoever replaced it has
> released it. With the socket lock held the cmpxchg() always succeeds,
> and it only runs once the route is stale.
>=20
> Fixes: d2cf3361677e ("net/l2tp: add support for L2TP over IPv6 UDP")
> Fixes: 27d53323664c ("l2tp: remove skb_dst_set() from l2tp_xmit_skb()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> ---
> Tested on mainline 292ac9b693fa with KASAN, with a reproducer that
> runs as an unprivileged user over IPv4 and IPv6 tunnels. Without the
> patch both reach the use-after-free within ten seconds and the kernel
> panics; with it, there were no reports in ten minutes each. The
> reproducer is available to the maintainers on request.
>=20
> L2TP transmit throughput without KASAN is the same with and without
> the patch, also with constant route changes (differences under 1%, in
> both directions).
>=20
> I found this bug during LLM-based static analysis.
>=20
>  net/core/sock.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>=20
> diff --git a/net/core/sock.c b/net/core/sock.c
> index 5ed63d2d8976f..8acf868c5f4fd 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -608,8 +608,12 @@ struct dst_entry *__sk_dst_check(struct sock *sk, u3=
2 cookie)
>  			       dst, cookie) =3D=3D NULL) {
>  		sk_tx_queue_clear(sk);
>  		WRITE_ONCE(sk->sk_dst_pending_confirm, 0);
> -		RCU_INIT_POINTER(sk->sk_dst_cache, NULL);
> -		dst_release(dst);
> +		/* L2TP calls this on UDP sockets, whose cached route
> +		 * udp_sendmsg() replaces without the socket lock.
> +		 */
> +		if (unrcu_pointer(cmpxchg(&sk->sk_dst_cache,
> +					  RCU_INITIALIZER(dst), NULL)) =3D=3D dst)
> +			dst_release(dst);

This should be fixed in L2TP instead.

L2TP is the only caller violating the contract: ip_queue_xmit() and inet6_c=
sk_xmit() are connection-oriented helpers whose contract requires all sk->s=
k_dst_cache accesses to be serialized by the socket lock. Across the whole =
tree, every other caller obeys this.

For instance,

In IPv4, do the route check/lookup in l2tp_xmit_queue() using sk_dst_check(=
sk, 0) (which takes a real refcount and uses atomic sk_dst_reset() if stale=
) and, on miss, ip_route_output_flow() + sk_dst_set(sk, dst_clone(&rt->dst)=
) =E2=80=94 the exact pattern udp_sendmsg() uses.

In IPv6, build a stack struct flowi6 fl6, check the cache with sk_dst_check=
(sk, READ_ONCE(np->dst_cookie)). On miss, look up via ip6_dst_lookup_flow()=
 and cache via ip6_dst_store(sk, dst_clone(dst), ...) as udpv6_sendmsg() do=
es.

Or, more complex, but perhaps more elegant and maintainable long-term:

Routing L2TP_ENCAPTYPE_UDP through udp_tunnel{,6}_xmit_skb() + a per-tunnel=
 struct dst_cache stops L2TP from touching the user UDP socket's sk_dst_cac=
he altogether.

>  		return NULL;
>  	}
> =20
>=20
> base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
> --=20
> 2.43.0
>=20


