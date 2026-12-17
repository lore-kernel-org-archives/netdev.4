Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525681;
	b=tDLCwkcrN9mN1lm/faRz9+cBhxxHa+6WnUC0BJEINBTmVHubxZ/h6tT9Wb42guI6WtXq
	 68YJO0oQkEaEm3qBSayjMJ4wGEyP2qQoNLsCoZbPa3ml1nlcSqEPYJdca2jMBanotbb92
	 zZ45PCF4WYuLmRkbu+h32e8ac38eiPprhsMtMGDyob0OPqHpNco0r3GCYl7U/xnWpODUd
	 yArTWSVtXrpsWZO1txECo/R6/3MOp33lbWQl9b/s63i4HXpr4KKy3zgK+WN79Y/lBn7f/
	 dybN646hlsCS7NC71S5HeV32+QBr0PAgMXM3kEa6iRK/NXdM477l8i9XHNi+8etLowA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525681;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q5LM5OhjtbWL0oeHKyN5amFpsIWz3ZMzsdVrdqfq7z8=;
	b=rPp8+ivQQkMrUcDzUIyw/WtJbUucdv4bw/U7e2eFYbjErpjrNhj7zENNmDcPqIndkESK
	 5f8YMIFMrqqs2hXoTLCr7b12EfxKXy45qW20xNJlTqnKdDPUC+KPTn0ittXwEkEzBzCq5
	 nY9o4x3oATMVW9WncxWf2dESizu9Ak+RP7WAN5BJJ59wifKYsOViDK47iQYVe3j6fsP+L
	 sXMX4awOTB1ppWnY5xDvAlh5ghLGd3kuL1V1o8/D9cbEIduB0NR7cjHjrhopUXM67x2XH
	 xspb3JmLJUuGXnZkTI03unU7Rq2qIS51hfokFfROmaJKvKlyEjWJ25H1TQ6w3/7MxHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOYkQmjX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4E5606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOYkQmjX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27B01F000E7
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525680;
	bh=Q5LM5OhjtbWL0oeHKyN5amFpsIWz3ZMzsdVrdqfq7z8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cOYkQmjXwrgmog+BEesOYRgkiX9QzONhkaFh24wdUUxY/pEl464weoB5bxTiZwEk5
	 HAItXTx6yfP5hUnkyKlevVtmWnAuQKMR6g5jox4gQBMCjtAuYJhzlvVJqdXMiYHq1l
	 ZwzwnU9bBj4qvg2W9hwPxO2bgSFJWy/4fppdQ6UFEjzUBmXHjZyRH/FngcKFerP8Ct
	 75FjjZe5kf9Fo3DBMB9b//nY99soOWmO4v/gZCKp3PIpB4jEYwNMbCvUn/sQCLiAlN
	 RAOzMEENLFLYv4cQNY0f4+z8pQl1nRKRFYT42Sj5vjaW34HREPiQnOR712uzw62uub
	 sKVKnOGDwoodQ==
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-499f20c7054so540703fac.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:41:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFnzlev8cmwqTZpqlfm++T2O6x7idyYgY96JErB3BmFK/cpTM3DxeREB4R7iXH9Kc0Pc/UxME8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJG8n+zPpIBFYrsG4l8OXKp3OIO44PCYURKH/OBOcholXX9YG5
	WzIsCas8tERLJKbKgxbf/CDdodTMpbCluy0VZtSUzAydKvav2GEliDdaSVeGlV7Lo2WkVgnLjXm
	VG396FXBjaCjCxclLee9MXfeuY9uLWXI=
X-Received: by 2002:a05:6870:c2a5:b0:507:c7:6ef0 with SMTP id
 586e51a60fabf-50c89278d4emr1667757fac.5.1797525679992; Thu, 17 Dec 2026
 08:41:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216155002.361760-1-edumazet@kernel.org> <179752383812.3147.6699854147280056147@kernel.org>
In-Reply-To: <179752383812.3147.6699854147280056147@kernel.org>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 17:41:08 +0100
X-Gmail-Original-Message-ID: <CAL4WiirD7fLTcE8t6caQ=5zJr-b5bJxRKu91A5T0cbaY5fhuGA@mail.gmail.com>
X-Gm-Features: Aa3M54rDnke5PYfSLY2bI6NwXqzluX7r9UzV7BDtKh5X_HabvD4aPHmxnrWnbjk
Message-ID: <CAL4WiirD7fLTcE8t6caQ=5zJr-b5bJxRKu91A5T0cbaY5fhuGA@mail.gmail.com>
Subject: Re: [PATCH net] tcp: restore IPv6 operations when reconnecting a
 reused dual-stack socket
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, kuniyu@google.com, ncardwell@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, manas@hacktron.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 17:10, <netdev-bot+sashiko@kernel.org> a =
=C3=A9crit :
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 1 =C2=B7 High: 0 (1) =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Critical] The fix is incomplete.
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the same bug
>   class (an IPv6 skb processed by tcp_v4_do_rcv()/tcp_v4_send_reset() on=
=E2=80=A6
>
> --
>
> tcp: restore IPv6 operations when reconnecting a reused dual-stack socket
>
> This patch makes the native IPv6 branch of tcp_v6_connect() restore
> ipv6_specific, tcp_v6_do_rcv and tcp_sock_ipv6_specific. Before it, a
> dual-stack socket could do a mapped connect, an AF_UNSPEC disconnect and
> then a native IPv6 reconnect, and still keep the AF_INET receive path.
> IPv6 segments then reached tcp_v4_send_reset(), and __ip_options_echo()
> wrote past a stack buffer.
>
> > diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
> > index 4ffb91952f6cd..3d6bf5768d1af 100644
> > --- a/net/ipv6/tcp_ipv6.c
> > +++ b/net/ipv6/tcp_ipv6.c
> > @@ -258,6 +258,23 @@ static int tcp_v6_connect(struct sock *sk, struct =
sockaddr_unsized *uaddr,
> >               return err;
> >       }
> >
> > +     /* A socket that was connected to an IPv4-mapped address and then
> > +      * disconnected keeps the mapped (AF_INET) operations: tcp_discon=
nect()
> > +      * does not restore them, and the mapped block above only reverts=
 them
> > +      * on the tcp_v4_connect() error path.  Reconnecting to a native =
IPv6
> > +      * address must therefore restore the IPv6 operations, otherwise =
an
> > +      * IPv6 skb is processed by tcp_v4_do_rcv() / tcp_v4_send_reset()=
,
> > +      * confusing IPv6 header bytes for IPv4 options.
> > +      * Paired with READ_ONCE() in tcp_(get|set)sockopt().
> > +      */
> > +     WRITE_ONCE(icsk->icsk_af_ops, &ipv6_specific);
>
> [Severity: Critical]
>
> Does this cover every way a reused socket can leave the mapped state? The
> ops are only restored when the socket reconnects to a native IPv6 address=
.
> What happens if the socket goes through listen() instead?
>
> socket(AF_INET6, SOCK_STREAM)    /* IPV6_V6ONLY off */
> connect(::ffff:a.b.c.d)          /* ipv6_mapped, tcp_v4_do_rcv */
> connect(AF_UNSPEC)               /* tcp_disconnect() keeps them */
> listen()
>

Thanks for the review, but this Critical is a false positive: that
listen() cannot succeed.

The analysis of the child-init path is correct in isolation -- the native
branch of tcp_v6_syn_recv_sock() does not reset icsk_af_ops /
sk_backlog_rcv / af_specific, unlike tcp_v6_mapped_child_init(). But it
only matters if a listener can end up in the mapped state in the first
place, and the

connect() + connect(AF_UNSPEC) + listen()

transition is already rejected, independently of this patch, by commit
8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash and
lhash2.").

Walking the proposed sequence with that guard in place:

1) ipv6_mapped is only *kept* after a successful tcp_v4_connect(); the
   mapped block of tcp_v6_connect() restores ipv6_specific on the
   tcp_v4_connect() error path. A successful mapped connect() means the
   socket was inserted into ehash by inet_hash_connect(). So "socket in
   mapped ops" implies "socket was ehashed".

2) connect(AF_UNSPEC) -> tcp_disconnect() -> tcp_set_state(sk, TCP_CLOSE).
   In tcp_set_state(), sk_prot->unhash(sk) runs *before*
   inet_sk_state_store(), so inet_unhash() records

inet_csk(sk)->unhashed_state =3D sk->sk_state;

   while sk_state is still the old state, i.e. TCP_ESTABLISHED, not
   TCP_CLOSE.

3) listen() -> inet_csk_listen_start() -> sk->sk_prot->hash() ->
   inet_hash(), which rejects

if (unlikely(inet_csk(sk)->unhashed_state &&
    inet_csk(sk)->unhashed_state !=3D TCP_LISTEN))
return -EINVAL;

   unhashed_state =3D=3D TCP_ESTABLISHED here, so inet_hash() returns -EINV=
AL,
   inet_csk_listen_start() moves the socket back to TCP_CLOSE and
   propagates the error, and listen() fails.

A mapped listener therefore cannot be created, so there is no parent for
tcp_v6_syn_recv_sock() to clone ipv6_mapped / tcp_v4_do_rcv into a native
child. The two states are mutually exclusive: you cannot hold the mapped
ops and simultaneously have unhashed_state in {0, TCP_LISTEN}.

This patch deliberately targets a different, still-reachable transition:

connect(::ffff:...) + connect(AF_UNSPEC) + connect(<native v6>)

That is ehash -> ehash, with no listen() involved, so 8cc3aef0cb19 does
not apply (its __inet_hash_connect() guard only rejects
unhashed_state =3D=3D TCP_LISTEN). That is the sequence in the original rep=
ort
and is what this change fixes.

The [High] note about the lockless tcp_v6_rcv() lookup racing a concurrent
disconnect()+mapped connect() is a separate, pre-existing issue that this
patch does not claim to address; I'll follow up on that one independently
(keeping sk_backlog_rcv =3D tcp_v6_do_rcv for AF_INET6 in both modes looks
like the right direction, since it self-dispatches ETH_P_IP skbs).

So no respin on account of the Critical.

Thanks,
Eric
