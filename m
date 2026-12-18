Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589955;
	b=Gd1QW/pMqMxI7/xmpaZmzbRoOiKm9tMpexjs/YOgKuUyGMS5i0mO2fW//tiiE+IioYsj
	 qKEq/CyIR31BlQOhXKHBgKUD/5Z2rsdeTXK3kKGzwYborGG1cnyMkKBJnp9aKyg+ikk1U
	 /LR+YwsOlW2H744UE48XXvEla0rAnUsEvo6VfySCcDuEUTtjq1vGBSJCiY9qkXDhTcM4H
	 w2+lNZSpyp9vW5zJwHHtcLdoZG/rlWBDYz/aSZKZGHhdYomOeLvgdxlkwsq+UOIWBlXAV
	 VnO6W2HUwFWwM8iY0JuawZzTfSvZcSbpLXP1iJ08hYkRibqnQR4FQf78B94UEA+6GPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589955;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JsomRkxz3ULjF/vlX60C4KEIm+a/f9K8VCQ8hxL+m8A=;
	b=cdZlwOuCMLzznQa/d+AAneK5KSQIvbHnujpY/Ba1pv/HjZKcw3l5TL5PvUOKM9Ktr+vE
	 aSGUortoXy+EkBf+/t3q6YrPau6isSbJ1KvzO0Xcg0zVG3plRPggjpWVAMsSdGvj+FmQW
	 G5VjfO+RHSh8GSvwwiK9IPhFC7hTAuVVSId+6yfCX/5Grf1ls6F7fvwZ1BfGq4ggXENba
	 cAPpMf/hOcUX7Ys7R6NwKF/RVC5qUyTFFB8enE2UY1jjOXGezSjlOqASQGUxuoQ1H7D7u
	 qnHiIycccxqUKtHCkyeWhgMwtHBbjCP7zzqPmEk35IGKvEMK9tUQavGrLbqFPmxr3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA00dJqA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CB7606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA00dJqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9E51F000DD
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589954;
	bh=JsomRkxz3ULjF/vlX60C4KEIm+a/f9K8VCQ8hxL+m8A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oA00dJqA8mIVSbV9kADhWYhLLbyFz4PoozWg7pt5Er2zOy8xF85cu4wBPz3qoOXHC
	 G++dEy0KO/7Nefy2AQHg2YiTOOoWTlBv6paMPLONaGwZeDrCRcssbnNZ6oxx3bghPR
	 BW8PP+HZuAR8ajsm9b9ppAime5xhIFWQw9Q7yWQgDXX/WkYFhNpEGqzRWvyKFlIpFi
	 o9abwDW3mzQztcJpmMtwm9Lwr48lYzRFgr1RqNR70qkeJTQvjmUVEjrjuFN6TnhXgu
	 BqbhJrXv2QEkvQAcgQK6rFBbMX0WXfqpG8XacLZ2wV+hf74zLFBD4f8jPfdCaLplAw
	 +pXMs1KML36FA==
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4af81963f35so899104b6e.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:32:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE4HgrNDosp4w/GkOCp6fVryKkArpeS5QJVHSqYmvRbu7BAdLdu7xYPiMC11V4zxdE+aaDF+00=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI2APA+NN4SyNpbZkOQHTq1sOCZZuQcADhytoKyc5CIPMT3Tma
	R8qfpX3P+kSzYrGsXqTfJkbPNBqMOMgR0q3ffGq6p2A/fzMk9EyUAOy3nFQbGj3QX2hPNYpmSj3
	kuFYbmY/h3hz0eIgilLbGv+vaOZQxT7k=
X-Received: by 2002:a05:6808:250e:b0:4dc:1374:99ae with SMTP id
 5614622812f47-583c07c8676mr1226509b6e.56.1797589954030; Fri, 18 Dec 2026
 02:32:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216135517.262000-1-edumazet@kernel.org> <179755906699.3147.887600713031160111@kernel.org>
In-Reply-To: <179755906699.3147.887600713031160111@kernel.org>
From: Eric Dumazet <edumazet@kernel.org>
Date: Fri, 18 Dec 2026 11:32:22 +0100
X-Gmail-Original-Message-ID: <CAL4WiirnctWNZHjJASh+82Mt7Or6A3LFs64qQ+2fLUS+sgecHg@mail.gmail.com>
X-Gm-Features: Aa3M54o_qSud2c6PrzE7bmi9xufhvKUQS7H_p2HXNgss4Ip1WUw7xHzWC9f2LeI
Message-ID: <CAL4WiirnctWNZHjJASh+82Mt7Or6A3LFs64qQ+2fLUS+sgecHg@mail.gmail.com>
Subject: Re: [PATCH net] tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, kuniyu@google.com, ncardwell@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, manas@hacktron.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 18 d=C3=A9c. 2026 =C3=A0 02:57, <netdev-bot+sashiko@kernel.org> a =
=C3=A9crit :
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] In tcp_recvmsg_locked() (net/ipv4/tcp.c), a blocking MSG_PEEK
>   recv() with a huge SO_PEEK_OFF can spin forever in the kernel without=
=E2=80=A6
>
> --
>
> tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value
>
> This commit stops tcp_recvmsg_locked() from triggering the "TCP recvmsg
> seq # bug" WARN when MSG_PEEK is used with a huge sk_peek_off. In that
> case peek_seq ends up 2^31 or more ahead of the head skb's seq. The WARN
> now only fires for !MSG_PEEK, and the code still breaks out of the queue
> walk.
>
> > diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> > index 80de376a9d2ef..d1a564884c728 100644
> > --- a/net/ipv4/tcp.c
> > +++ b/net/ipv4/tcp.c
> > @@ -2738,13 +2738,16 @@ static int tcp_recvmsg_locked(struct sock *sk, =
struct msghdr *msg, size_t len,
> >               skb_queue_walk(&sk->sk_receive_queue, skb) {
> >                       last =3D skb;
> >                       /* Now that we have two receive queues this
> > -                      * shouldn't happen.
> > +                      * shouldn't happen, unless MSG_PEEK is used
> > +                      * with a huge sk_peek_off.
> >                        */
> > -                     if (WARN(before(*seq, TCP_SKB_CB(skb)->seq),
> > -                              "TCP recvmsg seq # bug: copied %X, seq %=
X, rcvnxt %X, fl %X\n",
> > -                              *seq, TCP_SKB_CB(skb)->seq, tp->rcv_nxt,
> > -                              flags))
> > +                     if (before(*seq, TCP_SKB_CB(skb)->seq)) {
> > +                             WARN(!(flags & MSG_PEEK),
> > +                                  "TCP recvmsg seq # bug: copied %X, s=
eq %X, rcvnxt %X, fl %X\n",
> > +                                  *seq, TCP_SKB_CB(skb)->seq, tp->rcv_=
nxt,
> > +                                  flags);
> >                               break;
> > +                     }
>
> [Severity: High]
> Can a blocking MSG_PEEK recv() with a huge SO_PEEK_OFF spin in the kernel
> here without ever sleeping?

Yes, this is legitimate.

When the walk is aborted at the head skb, @last is the head, and
sk_wait_data() returns immediately if the receive queue holds more
than one skb, without sleeping nor updating @timeo.

I reproduced it in a VM: with 8 * 64KB queued, one byte consumed,
SO_PEEK_OFF set to INT_MAX and SO_RCVTIMEO set to one second, a
blocking recv(MSG_PEEK) spins until a signal is delivered.
As you noted, this predates the patch (one WARN per iteration).

>
> The commit message says the peek "behaves like any other peek past the
> available data" and that "There is no other consequence". That holds for
> the MSG_DONTWAIT reproducer. It is less clear for a blocking socket.
>
> With a partly read head skb and sk_peek_off at INT_MAX, this branch is
> taken on the first skb of the walk. The loop breaks with last pointing at
> the head skb.
>
> A normal peek past the data takes a different exit. It falls through to
> the "seq # bug 2" WARN and keeps walking, so last ends up as the queue
> tail.
>
> With copied =3D=3D 0, timeo > 0, no error, no shutdown and no pending sig=
nal,
> the code then reaches:
>
> tcp_recvmsg_locked() {
>     ...
>                         tcp_cleanup_rbuf(sk, copied);
>                         err =3D sk_wait_data(sk, &timeo, last);
>     ...
> }
>
> and sk_wait_data() waits on:
>
>         rc =3D sk_wait_event(sk, timeo, skb_peek_tail(&sk->sk_receive_que=
ue) !=3D skb, &wait);
>
> If the receive queue holds two or more skbs, tail !=3D head is already
> true. sk_wait_event() evaluates the condition before calling
> wait_woken(). The task does not sleep, timeo is not reduced, and the
> call returns 1.
>
> The MSG_PEEK race check that follows is false, because nothing changed:
>
>                 if ((flags & MSG_PEEK) &&
>                     (peek_seq - peek_offset - copied - urg_hole !=3D tp->=
copied_seq)) {
>
> So the code hits continue and repeats the same pass with the same state.
>
> The loop seems to end only on a signal, a socket error, a shutdown, or
> another reader consuming the head skb. SO_RCVTIMEO never expires because
> timeo is not reduced.
>
> On preempt=3Dnone kernels, nothing in this loop appears to call
> cond_resched(). Could this lead to soft lockup or RCU stall reports? An
> unprivileged local user could reach it like this:
>
>     queue at least two skbs on a loopback TCP pair
>     recv(s, buf, 1, 0);
>     setsockopt(s, SOL_SOCKET, SO_PEEK_OFF, &off /* INT_MAX */, ...);
>     recv(s, buf, 1, MSG_PEEK);   /* blocking */
>
> The spin already existed before this patch, but it printed a WARN on
> every pass. With the WARN removed for MSG_PEEK, the spin becomes silent.
>
> Would it be better to keep walking the queue in the MSG_PEEK case, so
> that last ends at the tail as on the normal past-data path?

This is what v2 does. With it, the same test returns -EAGAIN after
one second.

I prefer this to clamping the peek offset, which would change what a
blocking peek returns once more data is received.

pw-bot: cr

> Another
> option is to clamp the peek offset, instead of breaking at the head skb.
>
> >
> >                       offset =3D *seq - TCP_SKB_CB(skb)->seq;
> >                       if (unlikely(TCP_SKB_CB(skb)->tcp_flags & TCPHDR_=
SYN)) {
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261216135517.262000-1-edumazet%40kernel.org
