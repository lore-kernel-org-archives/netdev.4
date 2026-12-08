Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796732587;
	b=TC7lj2IwVGgX4nIlpjeZYJYJNhXHV6Vvf3/9ToRpmWTN7vsZWUgh/GVapqpBBCtWHFBP
	 YOrMEKBBllvXQcZrRgM79aCvkvgZdyAusvswcaVukTSZ41dyBBlypCrIU2eAtb6xjyf0W
	 GW7LjkQOhq27Eenc1RY6BXO3pb3p+JJwHuAS0dNMjwjkglhsAfXYu4JyZfabMm8ZNB23f
	 XzgpFdb9jUzV/ejMKJ0zdYqEeFxsmFBO2pNja7v9N+T1O2lM9unAxQT/uvcr9vbvLxHhz
	 LgHPx8BSppYn61T1Oh6WDoU3dIOIIpUqAzDYBeZu+GII7YkJ3R5OUw2vbPSiW+WxDUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kswhhvzVrA+HeBDQzLKa1OB7v5Ovs4X/ywWYk6Uai2A=;
	b=tt0y2ozLPaDgRicIfBmFEHnJT4+0/xjdcSvoBVmdiOaK93HZLPbYqNDZliE8PetUpAJQ
	 wojvcsCt1ixbzW/SOpA7M0ohU/UhR7pLkLGfA65Lhm71pAy5BDY9LPThdYZHT/g0zXeMI
	 5ko1TcVkbOcthaZ+lcg1IYDoyocEvBbl99bviLRdzlHcf3z8wps2hZenwBUTx5Hlm+HjF
	 U7gg6AwefCxYkKlHBighhDHfl3ZmesslLvre85Y4JnmSGlqyzkAhv4QnKdb0bVnzwjUEU
	 rlbleI+DBGLtOjmOEkct2LZb7Yncde+TVjbmC/d18pg/20nm5tjM6b44hRyohDSQvJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FtRxn0Ss;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8D2606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8D2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FtRxn0Ss
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so1532168c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:23:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796732585; cv=none;
        d=google.com; s=arc-20260327;
        b=DrTj9xZG+1Nmd4HJEOvztCkydbxPNGKbTnBb7FxECcQFRM1FcEodD8snlXOpkFFjGA
         TwMMit5iI9cvhlxCgQDXH6p8skEoRxUg1vuIVFdqOouSj7YDCaikDrFtn19hkNCPpj9Y
         ALW/zrDhL6rcQCo6GcLRKoLCChse6l7iYJDsW8xa/YrpHbQl+NKesZrux+r+ldMj22vG
         GKI09YzDAoFWP+fIeRBTG0cJgGjN0EZeUNLTB3V7wXewWe4jVO2fUfMNdNuY54w6xCxo
         /8RJODAV5AJSC68l1QSdLKugOcNpUU2lBCsSgGhW66ezosLbXrjyqSXhU95LiqdmT5uT
         26ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kswhhvzVrA+HeBDQzLKa1OB7v5Ovs4X/ywWYk6Uai2A=;
        fh=rVT9OtekXfd6TE2t7O5k5/UwDFfrdKBPMJok66QwpwA=;
        b=T9cW5IhbjW8yJLBDGLxzexMvuglcwoKdXLQlstDAHbDab0QbEwPCkcV4NmzU1qmXBK
         gzKisXBW8BUkhMZUMUU/HVGvHrhgHZ9glEbbrWatYAIc/CkrCcUfm5rE0ZRBFpbFjeRW
         /bsUSr1OBftuMD40j7Ju/YXHIVpL9F0Eelw8ng12EKx0UD9Vgb5PKGU6LOwEXDfJzMbo
         lyt8ubj9qTUnVWvujjrswKrlu8f9aerUy1YJYr8BOM/suEWnvTt0w3v5xio7rqYy+flY
         PTxo649lGil3uOjbizRn5wUOHjMXKU6afHeA7LDwBaZvlHQfrK6inV5KXwsv27qkkgV4
         1SmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796732585; x=1797337385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kswhhvzVrA+HeBDQzLKa1OB7v5Ovs4X/ywWYk6Uai2A=;
        b=FtRxn0SskT/FZVo9UJfrtB14cM5rBE8L2nsPP9yN0Od5brIkmg7U+fKyAbtoi+0B7o
         GxvacvDr5gvHyLimrp6CtOwDs3/qP/5WR9Isc9RKRuNJHV6LXVBhzh/K0Qm89jt5wth0
         WkoHMGfupSeYDwpsjsWHH8ztkluibezjkKv0PiWcZ7G9tg6Bc5jNmZjh9S8uyOsLJ4Sd
         ZCRrZUjoR59ASb02yhZG8SERFqIC9oP7lOHSVkM2L14e+Ix781GNSQ4ZxW7MYYv3yel0
         +ZGtgo9TF1eNcln18AXixT4VGSI45V54nyh0PxifBqngDBeLjcytkwFg3fK0o2M8cF4g
         e7bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732585; x=1797337385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kswhhvzVrA+HeBDQzLKa1OB7v5Ovs4X/ywWYk6Uai2A=;
        b=YBrrglXcIgAnCf+9q3QXlKRWLi5+OYs0N9v4fYPB4I/4DIUdVJnPhEhNWwAGd0Ui9z
         AzqeXzmtYqKtBq4XpflFz69Ibfgrd4siagklYW1W27pAT+rEoajgZ9Ddpayq9hJrFVcS
         6Q0M0+m4y9tb7hvsxjho/DWudSNOkO1bWwcx3jgZSAjZI1lpjFjur6X5NIa1CMQ17Rdm
         26c45n3u4nsCpckITE9Vjlp9DufxrS2HQ11jaInA+pq9iPAKD/JIz5SIcca3fNP2O+6c
         ucAHHYtMVHph08SXpklgCVojIAoAmlmKVKhq99wGTbLZ0nZZ8ESbOV7I46NN16o0CD98
         hBEg==
X-Gm-Message-State: APuU4Z/FX1EIIyF0W8pnRStipBlQDJcyO6ieaEibLw/ibZMmS2f8mWBb
	u7VrGKkkfkS4Pkcr3rWouioW68uDGpK3Q6eNHcMD++bgLXxX90AOB7zK9/yMUje34XlS042NrdF
	YbpW7eljKt/mEAB3gOS4wZFZtGcIIivKk0KF0BW8L
X-Gm-Gg: AZFdTZd9E93cuyZcdL9o43vp5oQsjKrIUvHfpLCF9knhqJGGDd3a/FnDzfRxJQFCS7v
	QtMrLTZMnMzk7bA0Ew6gv3L/xA8wuNRzu+hrUPgmS7rKEggcSQYNpHeQcHtT/E2u9Lcp71kK1xF
	a08zEO+VL3QfDA+Iex0GWVWMx/U9QRQ5A/NLqtyF3dlim+2DiCWhth30pfXuEr9zfuG5L1+jtw7
	IjTBeMYFdX7INckBGVX6izwMu7WQQX2O3wmaZGZxDlYt/7YvHADtrdo6OhWCbkYhVsUqfp3w08R
	tEV0/+gNfdfW6tjZECpSBsgvgrRkHC6OpjILHiciA8/CmX3m3am91ZEspjKcjmWYY4hqgDRAYpc
	F7zmwjwp1q9Ww3NTgJMca4/hSEg0v7JHmPLhfk/GydmrUH1OwM6gmSZyQC37uxzE5x10A5pKgz2
	IQpZfy69vyYQTzXi+mdUuFcCOXFy3L8YgnsIIT5sUH2PdA2gHyIyXhmiIC7mb15GEfLNg0gA==
X-Received: by 2002:a05:7022:b15c:10b0:1b3:a8a3:c6de with SMTP id
 a92af1059eb24-1b5f1a62d8cmr3556730c88.5.1796732584788; Tue, 08 Dec 2026
 04:23:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207160121.679151-1-idosch@nvidia.com>
In-Reply-To: <20261207160121.679151-1-idosch@nvidia.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 8 Dec 2026 04:22:53 -0800
X-Gm-Features: Aa3M54pEDZQGoPap3EB-a6Nv4PsnvxMl2rwkoPoyLC72h5P9lOIsjchuxV4NN-A
Message-ID: <CAAVpQUCqg_MA9k4PguWH1XGynfjwmYHVkz3M_7eWrebRNY5SXQ@mail.gmail.com>
Subject: Re: [PATCH net] ipv6: Do not insert a route whose nexthop device left
 the netns
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, edumazet@kernel.org, willemb@google.com, 
	dsahern@kernel.org, horms@kernel.org, ozgunkultekin@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:03=E2=80=AFAM Ido Schimmel <idosch@nvidia.com> wro=
te:
>
> Since commit 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in
> inet6_rtm_newroute()."), nothing prevents the nexthop device of a route
> from being moved to another netns between the time the device is looked
> up and the time the route is inserted into the FIB. If the route is
> inserted after __dev_change_net_namespace() flushed the routes using the
> device from the old netns, the route is left in the old netns pointing
> to a device in another netns.
>
> Such a route is never flushed, so the device reference is leaked and
> the route's cached dsts can be used after the device's netns is freed.
> An unprivileged user can trigger a use-after-free of the freed netns
> from its own network namespace [1].
>
> Fix by checking under the table lock that the nexthop device is still
> listed in the netns before inserting the route. The device is unlisted
> before the routes are flushed and both the flush and the insertion take
> the table lock, so either the insertion sees the device as unlisted or
> the flush sees the route. Checking dev_net(dev) is not enough as it is
> only updated after the routes are flushed.
>
> Do the check in fib6_add() so that it covers all the RTNL-less callers:
> RTM_NEWROUTE (single path and multipath), SIOCADDRT and anycast joins.
> fib6_add() is called with BH disabled, so dev_get_by_index_rcu() can be
> used without rcu_read_lock().
>
> [1]
> BUG: KASAN: slab-use-after-free in xfrm_lookup_with_ifid (net/xfrm/xfrm_p=
olicy.c:3189)
> Read of size 2 at addr ffff88811665af40 by task ip6rt_netns_uaf/155
>
> CPU: 0 UID: 1000 PID: 155 Comm: ip6rt_netns_uaf [...]
> Call Trace:
>  <TASK>
>  kasan_report (mm/kasan/report.c:595)
>  xfrm_lookup_with_ifid (net/xfrm/xfrm_policy.c:3189)
>  xfrm_lookup_route (net/xfrm/xfrm_policy.c:3355)
>  ip6_dst_lookup_flow (net/ipv6/ip6_output.c:1299)
>  udpv6_sendmsg (net/ipv6/udp.c:1705)
>  __sys_sendto (net/socket.c:2283)
>  [...]
>
> Allocated by task 155:
>  copy_net_ns (net/core/net_namespace.c:571)
>  create_new_namespaces (kernel/nsproxy.c:132)
>  unshare_nsproxy_namespaces (kernel/nsproxy.c:234)
>  ksys_unshare (kernel/fork.c:3321)
>  [...]
>
> Freed by task 59:
>  cleanup_net (net/core/net_namespace.c:722)
>  process_one_work (kernel/workqueue.c:3497)
>  worker_thread (kernel/workqueue.c:3580)
>  [...]
>
> The buggy address belongs to the object at ffff88811665a240
>  which belongs to the cache net_namespace of size 8320
>
> Fixes: 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in inet6_rtm=
_newroute().")
> Fixes: eb1ac9ff6c4a ("ipv6: anycast: Don't hold RTNL for IPV6_JOIN_ANYCAS=
T.")
> Cc: stable@vger.kernel.org
> Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin <ozgunkultekin@gmail.com>
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Thanks !
