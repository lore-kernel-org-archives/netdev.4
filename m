Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771370;
	b=Tm8mENJfjikcPMqRV+47Z4N0JPhJQEuA28rGAAhfxg4ucD06z3Ot73RyfyPuv+JtmpqT
	 x9wq662LV1fTdWg7d0HGVLLlKmVY6kLfMttUNYeMIDzavE807CPVM/LDFM/7bJdZ88qyl
	 iSsvB2kPdFyXKuNxHgA3V5CJtc1DcIhfo8B9iL5PNZZRA9xvF3BsIxCPPLG6rIR9y82dg
	 0ud9osx/bR6npZoxwNLR8AaKsNRLQBwESdboAfcFHKTBM7WntEbd45LsUpzfF6vLdwNHl
	 guCLktm89k+jBQ0DRYBY6Yw98O+zGc/6MJ58VTerkJPSEcM36HXkzgczbbCzOM4Vvzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HwcMl9L87SdHIPXLvq/ee9UhrVr968/ywChst4rE6Ak=;
	b=Z4E0fEFwmZblhM18sANd0gNc39TMRgdp5W4N8MBsW21VkyKGFag+xye82ij387XrYNnM
	 fg66/xVoElh7jh7YOTwjeXa982Al7GRIXwRrV0lIYpTWWMHYThm5OogWKT9jxUy48j+sZ
	 W9iHIdTSwwTQn2zJacZKIWjM6M0g0CIo7TQJLPYgqXZZxrZViVS+1x6iMrnj0L++3Qvux
	 WOzNpqGw5eZMzpJyWOuyY+/9LCFlKIdqCWNRhQPi8oVG5qhli/ji1tC4wTJGkJFG+/vce
	 aqgRRaPnzeFzenQFyAY0mopy+ZFM28SYS+KDY4yxXxxIQbo1AqTf0Jf8yLtDRe30N3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=lVvxWRsD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51AC606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 23:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=lVvxWRsD
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57ed77076aaso116857b6e.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 15:09:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771367; cv=none;
        d=google.com; s=arc-20260327;
        b=L6+7gz/RO+jnksKiZesy5G9O91o03Jc6do8zy07aSESAa0DgH1r1RqYU1PxdgUJ34C
         5Tx5P356f4Dksm/Zlt46YytyLt9yYj8r1kVOT1a2YIAfMHkXfI1M2YBs9vHWAVf9WKH9
         oA2w3hMLShNDqSlvNs31cm3fecFV8r3Ij5QR6YPDfw6GytkNt1Gweo6ttfsDyKn3ACEe
         IpJgPiCcl7V803tTzmiKqpzeM8TwQUklr8LQMsGewpHhLu81aKo78vJGEPUES/y1UV1u
         XeTL8k/PrQS9fzHLplvY3JVpgfS6yzBEuhwgVzpCcfGw7G1EKf920fN8Uwhb/cgC3z3L
         G5iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=HwcMl9L87SdHIPXLvq/ee9UhrVr968/ywChst4rE6Ak=;
        fh=h/MsXUvJi5sVhusPjH6WQQyw4IH9IV5ow/NcXUzQ/v4=;
        b=lag96uSQ3NPFom9Q9J8AmS4zNVgba46xzTNm0x6Ew5AjvObSELReWB3oVsPOYgN0Jh
         s4pglAlaXIrQdHgwp/wPRrXStrTqlHUpMhTzHq9cv5oYYNG4xygyT1aWqXnIyrWRBjtK
         CSrHH/LTYEqt7jOqtpdFlR9hnfIjmvgShFY8dv/gvRGKyChnkYdfh+Rty9XIEOSzKhDr
         CluE6gTtBcA4zvUU5T9pZIk3YZzUKDpGRHn9+w+0l5n8qrVOnxaQPvgyUDHzTGgzrfJ4
         2JgrlUB96452n5uxtPC6DqLPgYKeQF3sZ8a55Xs8FoiI6qVOaDl7MLzGg9TgZyXw4ZB0
         YaqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796771367; x=1797376167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HwcMl9L87SdHIPXLvq/ee9UhrVr968/ywChst4rE6Ak=;
        b=lVvxWRsDJuVBRyYuB8oeRrwDGZPk9Of2iwhUTRZlJ8XpYW3eccPFEPGs2AJfJdhW4/
         y6e5vSLmEVz2lXD93UhHM1MqSimeTdMxqoKwkTF+cWKv2mbXpCSmaOJeFa9SLWE2DEmU
         8AofnupzEAasPy117Lk/XFvR734Zicv6kU9BvUfD5FphBbrPSaFGyfAPrNJi5NLQOvaL
         nsHfnbCfxEBXqAoJgMoA1OXsNn8S+RIuTYnQRDgr++9bOFZvNxc0e01kKAKcUYwOc2yM
         EAYgVlTNN+R2FAFtH8xL6JVfHeGpDuXa1p19zZTgE5APEVy+TZoPQ1S4dt+rUXztdW/6
         ZpsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771367; x=1797376167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwcMl9L87SdHIPXLvq/ee9UhrVr968/ywChst4rE6Ak=;
        b=fvaBB0k/GsOFq9K9Qx+DGzh75cDj/kLgJncXHaGRmdeSgEtMZVrUhlZDJEA8ZfxNvp
         ywcHcr9kTVjBftuavDd0FMc2+pQPSCKj7hs/DIcfEfOV7zmRBWz/DE3kMZfSqlxVUI/J
         heoF2k/stQhRk72ETdaSaOyQdTjFJuadRLWEmiugSW2c5pwyNDhFhwCyG0gu8H9DWbIS
         pW3l4F1eO4u2mG3iVR5Pv+E7J2vVJgStZ+bHhxNgis0S25llZ94nOdHZwJXJaUDkqbmf
         tkcOP2F3gNLIP6sNZ7DIcHVDhotZE22yIQLmTIfRXbvpmmSDm/OL0ZIbs7Qs/kyGS9vu
         0RLw==
X-Forwarded-Encrypted: i=1; AL+hErHYNCDPUdGzK0nsrV2TgiJoW1erPKabx2XtDtBaJ7IEuN2/LVuVkHjDLTx6Th9EjF2VJAsWpC8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FNkoxBs5zH7lxtXdz/9KdZt7xrtdb07qNMKo8waF8VgGeyBeE
	+tVXAusB5ZkA7hpTJtLju+qlxVTTlgI+Bo77pp/dqbGJ3bLJDS+5RSuoscv5a7uE8ykMJk7zQIH
	T7UxJ+3N1mgmnV5HlvfyRKXWdkS3JL4F0li92pd/crek=
X-Gm-Gg: AZFdTZfENxvSiQq2b3KApqrpdUJk9tW8ZLgFHLRWvwJ4OlwMQdHBL7v+vRc+DjpDTP8
	TxrHdtkLAS2Otv7TvScUe581qsz6wMtbN3YdXzN8FHmNhyt34knDRbn/8cZvtBbxBsHQ26rbKX2
	+bq867GqtB2EfnQmZo0ZOO1GAtLYSTNXT8973VUeZUmFeAfgOazR+H9PwM/WtLBwRIhbZ4frX7b
	r+QsZ4lUC3xXnBHzGxMLiSpMZY73YpPGClgchy88tN1hftIuXlHK/oPJzk1Dd37jafvWb8aADan
	cnyErGcZGS+R/jUoCOTo8w2PhzbKwKpZmnJL9o6JO+GaeawHmDnhRLJpOcEQ7tDg2jTS8I8Bc8B
	jq9rIeZUdZoDqr6pZtReZHLZkDD3LN7Rg16uPgzEL+N0thJBUOTviD8O9ndStrjkwCcLJKVwF1R
	q5MYb25b0M9Nn1JvxsvYNqW7UtmzxIURBGQ7RyDcDYX/EhVlBW9vYg5JXYdv3n1abH5opsWTVaR
	5zzih1Dx6VB
X-Received: by 2002:a05:6808:4fde:b0:568:2816:33bc with SMTP id
 5614622812f47-57f93eacf38mr755203b6e.66.1796771367615; Tue, 08 Dec 2026
 15:09:27 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:09:27 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: ryosuke@ikotaslabs.com
In-Reply-To: <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com>
References: <20261207195516.1108605-1-ryosuke@ikotaslabs.com> <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com>
Date: Tue, 8 Dec 2026 15:09:27 -0800
X-Gm-Features: Aa3M54qJWyE7cLMHuXczX0qDr8eEdKA9yr44Xp8IRSUxVnQ6bK2FEt5QHLREKM4
Message-ID: <CAN2NGG4+_VQ-jUQ2rqjNZH659+drSzD_RKiTAm4Hrg9NGDt6eQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: only roll back unused implicit associations on
 send errors
To: Xin Long <lucien.xin@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Yudai Fujiwara <yudai@ikotaslabs.com>, Satoki Tsuji <satoki@ikotaslabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Xin,

Thanks for the suggestion. I tested it on 13781efe819f (x86-64, KASAN
and lockdep) in three builds with the same .config: the unmodified
base, the base with everything from your mail (the CLOSED check and
both ESRCH cleanups), and the posted patch.

Your version fixes the reported case. With two senders to the same
destination, where the second queues a record and the association is
established before the first send times out, the association survived
the timeout in 3/3 runs (base 0/3, posted patch 3/3).

The interleaving cleanup also looks fine. With intl_enable=3D1, an
interrupted handshake wait returns EINTR instead of ESRCH. The
association stays usable if the peer completes the handshake, and is
reclaimed by the T1 timer if the peer does not respond. I tried both
orders of the two senders.

No KASAN or lockdep reports appeared on any build.

Two cases behave differently from the posted patch. Both are IPv4
loopback as UID 65534 with intl_enable=3D0 and sndbuf_policy=3D0, and each
result was the same in 3/3 runs per build.

1) First send fails after ASSOCIATE

sctp_sendmsg_to_asoc() calls sctp_primitive_ASSOCIATE() before
sctp_datamsg_from_user(), so the association has already left CLOSED
when the copy fails. On a new SOCK_SEQPACKET socket with no
association, a single one-byte sendto() from an unreadable buffer
returns EFAULT on all builds. With your version the listener still
accepted the association and sent a 41-byte record back, which
recvfrom() on the original socket returned intact with the right
address and port. On the base and with the posted patch the
association is removed: the peer address lookup returned EINVAL and
the listener did not become readable within two seconds.

2) Another send waiting on the same CLOSED association

Two sends wait for send-buffer space on the same new association,
still CLOSED. A signal interrupts the creator, which returns EINTR
while the other send is still waiting. On the base and with your
version the destination lookup returns EINVAL right away. With the
posted patch the association is still there (ID still 0). I then made
room in the buffer and sent another one-byte record to the same
destination to wake writers. That record arrived on every build. The
waiting send returned ESRCH on the base, timed out with EAGAIN with
your version, and succeeded with the posted patch, with its own record
delivered too.

The second case already fails on mainline, and your version changes
its errno from ESRCH to EAGAIN. The first is a change from mainline: a
failed sendto() now leaves an established association behind. The
initiating_sends counter in the posted patch is there for these two
cases.

If both are acceptable to you, your version is the much smaller fix.
Which would you prefer for net?

Thanks,
Ryosuke


On Tue, 08 Dec 2026 11:38:58 -0500, Xin Long <lucien.xin@gmail.com> wrote:
> On Mon, Dec 7, 2026 at 2:55=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikotasla=
bs.com> wrote:
> >
> > An addressed send can create an association and wait for send buffer
> > space with the socket lock dropped. Its peer transport is already
> > visible to other senders. If another sender queues a record before
> > the creating send fails, rollback tears down an association that can
> > still have receive events on the socket. With message interleaving, a
> > peer can also deliver data before the initiating send copies its record=
.
> >
>
> Hi, Ryosuke,
>
> Can you try fixing by rolling back only a still-unused implicit
> association in sctp_sendmsg()? like changing the check under the
> 'if (new)' branch to:
>
>                 if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.dea=
d &&
>                     sctp_state(asoc, CLOSED))
>                         sctp_association_free(asoc);
>
>
> Also, as it's checking !asoc->base.dead with the fix, as a improvement yo=
u can
> delete these ESRCH returns for already dead asoc in sctp_sendmsg_to_asoc(=
):
>
> @@ -1886,15 +1886,11 @@ static int sctp_sendmsg_to_asoc(struct
> sctp_association *asoc,
>                 if (asoc->ep->intl_enable) {
>                         timeo =3D sock_sndtimeo(sk, 0);
>                         err =3D sctp_wait_for_connect(asoc, transport, &t=
imeo);
> -                       if (err || sk->sk_shutdown & RCV_SHUTDOWN) {
> -                               err =3D -ESRCH;
> +                       if (err || asoc->base.dead)
>                                 goto err;
> -                       }
>                         err =3D sctp_sendmsg_check_stream(asoc, sinfo);
> -                       if (err) {
> -                               err =3D -ESRCH;
> +                       if (err)
>                                 goto err;
> -                       }
>                 } else {
>                         wait_connect =3D true;
>                 }
>
> and in sctp_wait_for_sndbuf():
> @@ -9340,11 +9341,10 @@ static int sctp_wait_for_sndbuf(struct
> sctp_association *asoc,
>         for (;;) {
>                 prepare_to_wait_exclusive(&asoc->wait, &wait,
>                                           TASK_INTERRUPTIBLE);
> -               if (asoc->base.dead)
> -                       goto do_dead;
>                 if ((!*timeo_p) || (transport && transport->dead))
>                         goto do_nonblock;
> -               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_PE=
NDING)
> +               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_PE=
NDING ||
> +                   asoc->base.dead)
>                         goto do_error;
>                 if (signal_pending(current))
>                         goto do_interrupted;
> @@ -9374,10 +9374,6 @@ static int sctp_wait_for_sndbuf(struct
> sctp_association *asoc,
>
>         return err;
>
> -do_dead:
> -       err =3D -ESRCH;
> -       goto out;
> -
>  do_error:
>         err =3D -EPIPE;
>         goto out;
>
> Thanks.
