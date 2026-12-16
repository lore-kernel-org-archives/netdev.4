Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438377;
	b=0XrSZvATCuQUV42mIUyk6EjmLua1eL5gdcZ6OepMhPNkTzhC9qFaCbkLEDdnFjciEsvc
	 vthDO+lb5LqttlAP9ljiQIw4aKj8eAD8A+Ts3qCBBmGYkkc+69k/4BmzlXGQ1dvrBmyrR
	 C7geoY72ybWAeZPiw7JiNatAuGVZomdYHjOckefmcJQ3O9rFM5vli2qXr2u8h+HJcP23+
	 tRxDabLBwMoFLznzHT93XTkWXJ+n2afy7YpP3SueeqHuiTBs1Jne3VL7BrerOLjEVFbhu
	 ZgnONWtCu48UJke2UJysF9/QD0Lxmko7dS/GwpjOWsRoPp+ZGSLuUf3ksDRZkHK/OwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438377;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1vA4Lqbt7W1BcV/Ayh/JUiQgY90szZlW8gZXa19h/LU=;
	b=FJWMCBUEF6ewvtiRCSSSp2YOBuaWF2Yt1MJRCAK88h2kXvDkBw58gRadLOpgzE+UlYu4
	 IwfhAJ8HjcvtYoxaRJjxjsXxhuBCGE3bDHGSCgGO7aJ21acliMfw459J2vQa1dZuktBzm
	 W2CmUTAswKAse/tFL6SfCFLHeZ6X7yYONSKYeMMH9RqBHSJycrIXs/O5Cqe/6kkr/xvEo
	 iouI8GM+pPEcp8Iv4fCYgOotao4UVf6lBOJbg1yVp7TMdG3sBhDpAyO5UqQAyHJVYT6/v
	 y/jJtkmx9gwRxlCwuAOo/0kOGJw7FJiFsmMp0JbUHPMXIbt19vUqeVavQzA9wWE0FYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9jSBVoc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF954606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9jSBVoc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781971F01568
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438377;
	bh=1vA4Lqbt7W1BcV/Ayh/JUiQgY90szZlW8gZXa19h/LU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D9jSBVoch1VGj/M5k+NZFibHnF0VZ5XSSKZ9Cg7D75U81JI7x+eoxbVMi9XjQTQPk
	 k2x5O0AHeTnr6WKh3c9X+v84dnCd35gbjYZf0QpBVhgTi+xJwVe9pvJe63MA57Rt+l
	 l4JQQaMl3PQMyS0Ztisx8vOrcwml8lC5VAk2xlRDaYJqWF2ZoMnKsDlrUIv1fiZzp/
	 ppFiicnkmx44vpknoK29Oz4JnPOYXWTRyfV3wicqUw1lLPtuErdBeWzAz7JqD6MHve
	 +ahv9jzG8owXUUsqJfqMSdG8NsHcPQNYCpbPgb4PzA+HZqg6EfEaFKyESU/F6bHofG
	 4AyvJgffosqMA==
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-53ec2cc397aso1232944b6e.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:26:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5YKzvbnzqt9Yp5EreU5D15M/WMvno4TF8T5JIYKyp1YqITC1zrnyr7i9wZkqx/FHFLoenZUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDGVdnOyxwxhzzm4ygxsh7uoyrmW6nfWY5IB3i3Q++W9IUEzfN
	3idz0t9/X3ypHMiIZqJIu63Vwytlw2tW+oo9u7MvHCV1oPlIAElKeMZsgR+nPbXJiJZmCmtRRUi
	erYK3V7/Mvjc+Twp76uo2uOHZdY4UA2Y=
X-Received: by 2002:a05:6808:17a3:b0:53b:ccda:fb8e with SMTP id
 5614622812f47-58242573bfcmr2106612b6e.23.1797438376758; Wed, 16 Dec 2026
 08:26:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216130234.222068-1-edumazet@kernel.org> <CADVnQymPja_3AYt7KkOz9=aA_BzjZiA68AuMqxhed4pfiyAR-w@mail.gmail.com>
In-Reply-To: <CADVnQymPja_3AYt7KkOz9=aA_BzjZiA68AuMqxhed4pfiyAR-w@mail.gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 17:26:05 +0100
X-Gmail-Original-Message-ID: <CAL4Wiir4A6=gL7R5qVgWy8dsm1Le=+_tMVRrLYs9bJ_54eEKjw@mail.gmail.com>
X-Gm-Features: Aa3M54rpA1A8mxzzUn1w8XltR51VZuqH62Q1Int_uHKehLs0jQ1WjBJb0T2V9mc
Message-ID: <CAL4Wiir4A6=gL7R5qVgWy8dsm1Le=+_tMVRrLYs9bJ_54eEKjw@mail.gmail.com>
Subject: Re: [PATCH net] tcp: do not grow skbs past sk_gso_max_size in tcp_write_xmit()
To: Neal Cardwell <ncardwell@google.com>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Manas <manas@hacktron.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 16:42, Neal Cardwell <ncardwell@google.com=
> a =C3=A9crit :
>
> On Wed, Dec 16, 2026 at 8:02=E2=80=AFAM Eric Dumazet <edumazet@kernel.org=
> wrote:
> >
> > TCP_SKB_CB(skb)->tcp_gso_segs is a 16bit field. This is fine as long
> > as skbs in the write queue are not bigger than GSO_MAX_SIZE, which is
> > 65535 * TCP_MIN_GSO_SIZE: Even if MSS shrinks to its minimal value
> > after the skb was built, tcp_set_skb_tso_segs() can not compute
> > more than 65535 segments.
> >
> > tcp_sendmsg() honors this through tcp_xmit_size_goal(), and
> > tcp_skb_shift() has an explicit check.
> >
> > However, tcp_write_xmit() can call tcp_grow_skb() to grow the skb
> > at the head of the write queue up to cwnd_quota * mss_now bytes,
> > where cwnd_quota is capped by tcp_tso_segs(). The later is only
> > bounded by sk_gso_max_segs: tcp_tso_autosize() returns at least
> > sysctl_tcp_min_tso_segs segments, and ca_ops->tso_segs() can return
> > anything, regardless of sk_gso_max_size.
> >
> > With a big MSS (loopback) and tcp_min_tso_segs set to 10, the head skb
> > can thus grow to 524288 bytes. If MSS is then lowered to 8 bytes
> > (TCP_REPAIR_OPTIONS setting mss_clamp to 48, timestamps and three
> > SACK blocks), tcp_set_skb_tso_segs() computes 65536 segments and
> > stores zero in tcp_gso_segs. The next tcp_write_xmit() then hits
> > BUG_ON(tcp_skb_pcount(skb) <=3D 1) in tcp_tso_should_defer(). [1]
> >
> > All of this can be done from an unprivileged user namespace,
> > tcp_min_tso_segs being a per netns sysctl.
> >
> > Even without the overflow, such skbs exceed the device gso_max_size
> > (or gso_ipv4_max_size) and have to be segmented in software.
> >
> > Cap the size tcp_write_xmit() wants to reach to sk_gso_max_size.
> > This is only done if more than one segment is wanted, because
> > sk_gso_max_size is not set for sockets that can not use GSO.
> >
> > Also add a DEBUG_NET_WARN_ON_ONCE() in tcp_set_skb_tso_segs()
> > to catch other offenders.
> >
> > The report came with a reproducer, but does not state how the issue
> > was discovered. I ran the reproducer in a VM (virtme-ng, unmodified
> > kernel, no error injection): without the tcp_write_xmit() change, it
> > triggers the new DEBUG_NET_WARN_ON_ONCE() then the BUG below. With
> > the full patch, the reproducer completes without any splat.
> > Kernel selftests were not run.
> >
> > [1]
> > kernel BUG at net/ipv4/tcp_output.c:2545!
> > Oops: invalid opcode: 0000 [#1] SMP NOPTI
> > CPU: 5 UID: 1000 PID: 880 Comm: poc Tainted: G        W           7.4.0=
-rc6+ #4797 PREEMPTLAZY
> > RIP: 0010:tcp_write_xmit+0xee2/0x19c0
> > Call Trace:
> >  <TASK>
> >  __tcp_push_pending_frames+0x37/0xd0
> >  do_tcp_setsockopt+0xd8f/0xee0
> >  do_sock_setsockopt+0xc2/0x1c0
> >  __sys_setsockopt+0x8f/0x100
> >  __x64_sys_setsockopt+0x1f/0x30
> >  do_syscall_64+0x91/0x550
> >  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> >  </TASK>
> >
> > Fixes: 8ee602c63520 ("tcp: try to send bigger TSO packets")
> > Reported-by: Manas <manas@hacktron.ai>
> > Signed-off-by: Eric Dumazet <edumazet@kernel.org>
> > ---
> >  net/ipv4/tcp_output.c | 12 +++++++++++-
> >  1 file changed, 11 insertions(+), 1 deletion(-)
> >
> > diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
> > index aebf26a86863b0d3cb33e4d09d3f5491c4046fa2..a69dd5bb8cfd277478232e4=
8e502ce06d84a7528 100644
> > --- a/net/ipv4/tcp_output.c
> > +++ b/net/ipv4/tcp_output.c
> > @@ -1824,6 +1824,8 @@ static int tcp_set_skb_tso_segs(struct sk_buff *s=
kb, unsigned int mss_now)
> >         }
> >         TCP_SKB_CB(skb)->tcp_gso_size =3D mss_now;
> >         tso_segs =3D DIV_ROUND_UP(skb->len, mss_now);
> > +       /* TCP_SKB_CB(skb)->tcp_gso_segs is 16 bits. */
> > +       DEBUG_NET_WARN_ON_ONCE(tso_segs > U16_MAX);
> >         tcp_skb_pcount_set(skb, tso_segs);
> >         return tso_segs;
> >  }
> > @@ -3084,7 +3086,15 @@ static bool tcp_write_xmit(struct sock *sk, unsi=
gned int mss_now, int nonagle,
> >                                 break;
> >                 }
> >                 cwnd_quota =3D min(cwnd_quota, max_segs);
> > -               missing_bytes =3D cwnd_quota * mss_now - skb->len;
> > +               limit =3D cwnd_quota * mss_now;
> > +               /* tcp_min_tso_segs or ca_ops->tso_segs() can ask for m=
ore
> > +                * than sk_gso_max_size bytes. Do not build such skbs:
> > +                * GSO_MAX_SIZE is 65535 * TCP_MIN_GSO_SIZE, so that
> > +                * tcp_gso_segs (16 bits) can not overflow if MSS shrin=
ks.
> > +                */
> > +               if (cwnd_quota > 1)
> > +                       limit =3D min(limit, sk->sk_gso_max_size);
> > +               missing_bytes =3D limit - skb->len;
> >                 if (missing_bytes > 0)
> >                         tcp_grow_skb(sk, skb, missing_bytes);
> >
> > --
> > 2.53.0
>
> Thanks, Eric! I ran this through an LLM and it came back with the
> following, which sounds plausible, so I will pass it along for
> discussion:
>
> ...the local cap drops limit below mss_now on default Linux loopback
> sockets and produces non-MSS-aligned TSO super-packets with runt tail
> segments when cwnd_quota * mss_now > sk->sk_gso_max_size. Enforcing
> the sk->sk_gso_max_size bound inside tcp_tso_segs() instead solves the
> crash, keeps TSO skbs MSS-aligned, fixes all callers consistently, and
> adds zero division overhead on the fast path.
>
> ...
>
> 1. Capping limit drops below mss_now on stock loopback and small
> gso_max_size devices
>
> The patch assumes sk->sk_gso_max_size is only unset or smaller than
> mss_now on sockets that cannot use GSO (cwnd_quota =3D=3D 1). In practice=
,
> GSO-capable sockets routinely have sk->sk_gso_max_size < mss_now,
> causing the new if (cwnd_quota > 1) branch to shrink limit below a
> single MSS.
>
> On default Linux loopback (lo), dev->mtu is 65,536 bytes and both
> dev->gso_max_size and dev->gso_ipv4_max_size remain at
> GSO_LEGACY_MAX_SIZE (65,536 bytes). Although gen_lo_setup() calls
> netif_set_tso_max_size(dev, GSO_MAX_SIZE), that helper raises
> dev->tso_max_size without increasing dev->gso_max_size or
> dev->gso_ipv4_max_size.
>
> When sk_dst_gso_max_size() computes max_size - (MAX_TCP_HEADER + 1),
> MAX_TCP_HEADER is at least 192 bytes (and 320 bytes on typical distro
> configs), leaving sk->sk_gso_max_size at 65,215 to 65,343 bytes.
> Meanwhile, mss_now on loopback is 65,464 to 65,496 bytes, so
> sk->sk_gso_max_size < mss_now holds by default on every stock loopback
> TCP connection.
>
> With default sysctl_tcp_min_tso_segs =3D 2, tcp_tso_autosize() evaluates
> bytes / mss_now =3D 0 and floors to 2 segments, so cwnd_quota is 2
> whenever cwnd allows. This creates an inversion: when cwnd_quota =3D=3D 1=
,
> limit is mss_now (65,484 bytes), but when cwnd_quota =3D=3D 2, limit drop=
s
> to sk->sk_gso_max_size (65,215 bytes).
>
> The same problem appears even more sharply via netlink. Because
> ifla_policy in net/core/rtnetlink.c permits IFLA_GSO_MAX_SIZE and
> IFLA_GSO_IPV4_MAX_SIZE down to MAX_TCP_HEADER + 1, a GSO-capable
> socket with sk->sk_gso_max_segs =3D=3D 65535 can have sk->sk_gso_max_size
> =3D=3D 0, making limit =3D 0 and disabling tcp_grow_skb() even for
> coalescing tiny writes toward 1 MSS. By contrast, tcp_xmit_size_goal()
> explicitly returns max(size_goal, mss_now) so single-segment
> coalescing always reaches mss_now.
>
> 2. Capping to raw sk->sk_gso_max_size produces non-MSS-aligned skbs
> and runt tail segments
>
> tcp_xmit_size_goal() always builds full write-queue skbs as exact
> integer multiples of mss_now (floor(sk->sk_gso_max_size / mss_now) *
> mss_now). Because sk->sk_gso_max_size subtracts MAX_TCP_HEADER + 1, it
> is almost never an exact multiple of mss_now.
>
> Whenever cwnd_quota * mss_now > sk->sk_gso_max_size >=3D mss_now, every
> full skb in sk_write_queue has skb->len < sk->sk_gso_max_size. With
> the patch, missing_bytes =3D sk->sk_gso_max_size - skb->len is strictly
> positive on every full skb, so tcp_grow_skb() pulls the non-MSS
> remainder out of next_skb.
>
> Standard Ethernet (1,500-byte MTU, mss_now =3D 1448, sk->sk_gso_max_size
> =3D 65215): tcp_sendmsg() builds 65,160-byte skbs (45 MSS). If
> sysctl_tcp_min_tso_segs > 45 or a ca_ops->tso_segs() callback requests
> more than 45 segments, missing_bytes is 55 bytes, causing
> tcp_grow_skb() to steal 55 bytes from next_skb on every skb.
> Loopback with 128 KiB gso_max_size (sk->sk_gso_max_size =3D 130751,
> mss_now =3D 65484): Even with default sysctl_tcp_min_tso_segs =3D 2, 2 *
> 65484 > 130751, so tcp_grow_skb() steals 65,267 bytes from the next
> 65,484-byte skb and leaves a 217-byte runt behind.
> Wire and GRO impact: Because tcp_mss_split_point() still receives the
> uncapped cwnd_quota, tso_fragment() does not trim the skb back to an
> MSS boundary. The sub-MSS tail segment is transmitted on the wire,
> forcing GRO to flush on the receiver in tcp_gro_receive() and
> cascading skb_shift() churn across subsequent skbs.
>
> 3. Moving the cap into tcp_tso_segs() fixes all callers cleanly
>
> The commit message accurately traces the root cause to tcp_tso_segs()
> ignoring sk->sk_gso_max_size, yet the patch leaves tcp_tso_segs()
> unchanged and caps only tcp_grow_skb(). Leaving max_segs uncapped
> affects three other consumers in net/ipv4/tcp_output.c:
>
> tcp_tso_should_defer() (line 2554): Checks if (limit >=3D max_segs *
> tp->mss_cache) goto send_now;. When max_segs * mss_cache >
> sk->sk_gso_max_size, TCP can unnecessarily defer an already full
> device-sized TSO skb while waiting for an unachievable window.
> tcp_mss_split_point() (lines 2364 and 3109): Computes max_len =3D
> mss_now * cwnd_quota. Pre-existing skbs larger than the current
> sk->sk_gso_max_size (for example after a route change to a
> lower-gso_max_size device) are not split to the new device limit and
> fall back to software GSO in net/core/dev.c.
> tcp_xmit_retransmit_queue() (lines 3805 and 3824): Calls
> tcp_tso_segs() specifically to cap retransmitted SACK-coalesced skbs.
> In addition, if a BPF ca_ops->tso_segs() returns a very large count at
> 64 KiB MSS (for example 33,000 segments), len =3D cur_mss * segs in
> __tcp_retransmit_skb() (line 3672) can overflow signed int and bypass
> fragmentation.
>
> Capping inside tcp_tso_segs() handles all callers, preserves MSS
> alignment, and avoids any extra division on the common fast path:
>
> static u32 tcp_tso_segs(struct sock *sk, unsigned int mss_now)
> {
>   const struct tcp_congestion_ops *ca_ops =3D inet_csk(sk)->icsk_ca_ops;
>   u32 tso_segs;
>
>   tso_segs =3D ca_ops->tso_segs ?
>     ca_ops->tso_segs(sk, mss_now) :
>     tcp_tso_autosize(sk, mss_now,
>       READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_min_tso_segs));
>   tso_segs =3D clamp_t(u32, tso_segs, 1, sk->sk_gso_max_segs);
>   if (unlikely(tso_segs > 1 &&
>                (u64)tso_segs * mss_now > sk->sk_gso_max_size))
>     tso_segs =3D max(sk->sk_gso_max_size / mss_now, 1U);
>   return tso_segs;
> }
>
> Key properties of this alternative:
>
> + Zero fast-path division: When tcp_tso_autosize() returns bytes /
> mss_now, bytes is already capped at sk->sk_gso_max_size, so
> (u64)tso_segs * mss_now <=3D sk->sk_gso_max_size and the division branch
> is not taken.
> + No division-by-zero risk: Even defensively, if mss_now =3D=3D 0,
> (u64)tso_segs * 0 > sk->sk_gso_max_size is guaranteed false because
> sk->sk_gso_max_size is unsigned.
> + Handles non-GSO and sk_gso_max_size < mss_now uniformly: Non-GSO
> sockets have sk->sk_gso_max_segs =3D=3D 1 (skipping the branch), and
> sockets with sk->sk_gso_max_size < mss_now (stock loopback or small
> netlink gso_max_size) cleanly return 1 so tcp_grow_skb() still
> coalesces up to a full mss_now.
> + Overflow-safe across mid-loop route changes: Even if
> tcp_transmit_skb() triggers a route rebuild that lowers
> sk->sk_gso_max_size inside the tcp_write_xmit() loop, the pre-loop
> max_segs already satisfies max_segs =3D=3D 1 || max_segs * mss_now <=3D
> old_sk_gso_max_size < GSO_MAX_SIZE, so tcp_gso_segs still cannot
> overflow.
>
> If this approach is adopted, the doc comment above u32
> (*tso_segs)(struct sock *sk, u32 mss_now) in include/net/tcp.h (line
> 1414) should also note clamping against sk->sk_gso_max_size. If the
> fix instead remains localized in tcp_write_xmit(), limit should at
> minimum be floored at mss_now and quantized down to a multiple of
> mss_now when capped by sk->sk_gso_max_size.
>
> 4. Strengthening the defensive assertion in tcp_set_skb_tso_segs()
>
> The new DEBUG_NET_WARN_ON_ONCE(tso_segs > U16_MAX) check is helpful,
> but it remains silent when an oversized skb is created at large MSS.
> For example, a 524,288-byte skb at 65,484-byte MSS yields tso_segs =3D 9
> and only triggers the warning if MSS later shrinks to 8 bytes.
>
> Changing the check to DEBUG_NET_WARN_ON_ONCE(skb->len > GSO_MAX_SIZE
> || tso_segs > U16_MAX) catches any future path that builds an skb past
> GSO_MAX_SIZE immediately at large MSS, while still catching any
> hypothetical mss_now < TCP_MIN_GSO_SIZE bug via tso_segs > U16_MAX.
> GSO_MAX_SIZE is already in scope in net/ipv4/tcp_output.c.
>
> ...
>
> Eric, WDYT?

Thanks Neal, this is a good review.

I wrongly assumed sk_gso_max_size was at least one MSS for sockets
having sk_gso_max_segs > 1.

sk_dst_gso_max_size() returns max_size - (MAX_TCP_HEADER + 1), so this
is not true on loopback with default settings (65215 here, for
an MSS of 65483), or if gso_max_size has been lowered.

The points about v1 building skbs that are not MSS aligned are
also correct.

I will send a V2 moving the limit to tcp_tso_segs():

static u32 tcp_tso_segs(struct sock *sk, unsigned int mss_now)
{
const struct tcp_congestion_ops *ca_ops =3D inet_csk(sk)->icsk_ca_ops;
u32 tso_segs;

tso_segs =3D ca_ops->tso_segs ?
ca_ops->tso_segs(sk, mss_now) :
tcp_tso_autosize(sk, mss_now,
READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_min_tso_segs));
tso_segs =3D clamp_t(u32, tso_segs, 1, sk->sk_gso_max_segs);

if (unlikely(tso_segs > 1 &&
    tso_segs * mss_now > sk->sk_gso_max_size))
tso_segs =3D max(sk->sk_gso_max_size / mss_now, 1U);

return tso_segs;
}

I do not think the (u64) cast is needed: tso_segs is at most
sk_gso_max_segs (u16) at this point, and MSS also fits in 16 bits.

One visible change: on loopback with default settings,
tcp_tso_segs() now returns 1 instead of 2 (tcp_min_tso_segs),
because 2 * MSS is bigger than sk_gso_max_size.
Since 8ee602c63520 we were building ~131KB skbs there, above
gso_ipv4_max_size, so this seems the right thing to do.
The price is a divide per tcp_tso_segs() call on loopback,
unless BIG TCP is enabled.

> 4. Strengthening the defensive assertion in tcp_set_skb_tso_segs()
>
> Changing the check to DEBUG_NET_WARN_ON_ONCE(skb->len > GSO_MAX_SIZE
> || tso_segs > U16_MAX) catches any future path that builds an skb past
> GSO_MAX_SIZE immediately at large MSS

Makes sense, I added this in V2 as well.

V2 survives the reproducer, and packetdrill tests results are
the same with or without the patch.

I have not looked at the __tcp_retransmit_skb() overflow claim
(len =3D cur_mss * segs), this could be a separate patch if confirmed.

Thanks !

pw-bot: cr
