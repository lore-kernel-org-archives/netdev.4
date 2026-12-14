Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797279576;
	b=MhDYxBIuNUxMhY+9qUWBUhg7e14POtwr5eIXQ+BJ+U6uc/0dgbMS4T2hUUzQntXbhH/3
	 /lIwMvNHq1x3/C/IyCbzcw1s3hkxx7gG70vntkZP2qAkfBy36p0aI+jS8HsKM6436jZvw
	 njI6C/yTi6u9MSrpcThQHgLMwFH8O4RdUMLUCN8WJhURcBCGEziqHagZwVqmOKikVSzf7
	 8EL2cRGwc8feKpDuUZrPXYPrbvAbl1uR/USR7C/aQReYNEzLZme/SQULXeMKZ4cW7lllN
	 uowVX+SsPARxQikN0iAq3GwPKVoz8ckRZj+Xv4BBa0xGyEtmGQRQIJPFzJUUYaGZzZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O/YTMOU7x6ezlztgXEeoIs3DvBQLjnhMzde6in501Eg=;
	b=d+KTEb55MwDum03Q/Q7hs/HMJKU+8hHmWTZ8LJz+/ZHQ6dWfY+F/mxhiufjebX0rjnOz
	 5b1t82VSUcdRx9R6Rykv16X4JHe8qdcmIWLphA2iJVE7OGd3zciERFtk3AoaDD65qWG/k
	 sBHTjVzdJCATv0IDmp5l/WiwzvBJwx/PB8GzOQ5W3SbPXIxby0uwHHQ6g2XgdUPI+V3sD
	 PrV2FXmSnPrugtvxQJd6wY3Mu68mYFTES+NShNzz5WEVWszJSEf9LuNaFTPQY3rg4zeC7
	 eDujeqUBVOSMFIRu0g859FCVDMqd4UjYXz/kWLU5n6ksYAcADKVbhWlAoq6iy33sAPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xMaG/nfc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9B3606A31F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMaG/nfc
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so219397b3a.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 12:19:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797279574; cv=none;
        d=google.com; s=arc-20260327;
        b=rUdeD2SLfhBP0hp/j0eI8XFzqLdc5umDPo2pNl9b7pi0o6RbHkoItQJB1AhQLadxD5
         qfeqwqX1v5KCMdaMgC5iH87tk2z1PevEXwTPjVuOx2191P0aW9sKidbE9dF6KAfU2L4A
         NeUFWSbl6D3zfX8RwyQ2vLVWYr1bwBvhxftGRGwFFwwW24HOZgJoEQ+3mALE7isayNAS
         csF2WNRcsp2VomI3Ybuz2xbZEwteEyTT+mi47flvK7pkTVsps6i6RR5sy3jGs9plIVd/
         7yrfljYFoZNxs9AzjHggVQM/5qXvVd5KMo/dSdEKknAs9ock4yIwY7Am95LSfUPhbgug
         yj5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O/YTMOU7x6ezlztgXEeoIs3DvBQLjnhMzde6in501Eg=;
        fh=Jgp6rDjylgWg3hFmX6NLy2c3fCxpnT1swEOZxTLPH7o=;
        b=HTDgQBA5brfQYlT58FUDEwnBlpYTQXeHFBHVTgryXMS2VnDHJhuJ+OmtuEC1uNs8LQ
         oRuddFMiPCwtX5UDOaL6wti/dv71xpJcsdaf1o5y0Usd1LwoyPHpPu28OkPG7t5EBjb9
         +vDUPeQufk6O/XJoAKSGzbYWAibi/WUhHtWgi4v+SeD+LVR88Yiks0iipTqs+gAhG+2d
         CgtZnPCzSDdIbqcDnCZCFUZQWDpYAGDYMKggSxAb9D05tXqjWvzZEwS28mxXwK90CL2n
         ecj7KUP+FQOSzTIXc1IRZWmwKz9VwLM3HgKmpoQQTB0uNjXCXFxIw/yILkAnOqjiiV1Y
         /AgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797279574; x=1797884374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O/YTMOU7x6ezlztgXEeoIs3DvBQLjnhMzde6in501Eg=;
        b=xMaG/nfc8E0rtbazZFo0FNid8mZdJBLeg/3jsQHHoEBJ2WaKAh1/cBY/CWnbGD76+D
         CYJEgHT1Q8GHz1OQ94H/WUcBQBUuAADm5VNNvKophcuP+VxCMfj5CoWYyAeTBHFy94yT
         4wcQ8uKGVJv34YcMgF74uzSkQ2FGhkzlijCgmnwEnOgsep+evNQdzUiTTEwh/xWMsyKy
         satXC34WHJgpirXYLkutdOi7vYTRRMsjpgki+DoK9BAGalHcyUD1abNyVinxXqLiCvja
         OfUglbPwzKtN57DqiHZjc0hFDOfV707XHUOnKqwKNauuljacbodQz/KHu/Z4IkRoTUNC
         34Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279574; x=1797884374;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/YTMOU7x6ezlztgXEeoIs3DvBQLjnhMzde6in501Eg=;
        b=yE+SSDVk6LtiWWKyJhalTca1i2H+zgeWfH8s3H/HLZX0rRncp/EL9hWLNe3j1yN/mP
         nL+mXWb/IaFCzQBajSDmd+pl9yU2G3C9yfCgxCHOOgBfcZzdzOXlL/M7BtBQGchV4LfS
         JUiX9XK4zZNT/E4yHb6hsguTY2he6oCBbVXWI583dQwInUXI8/J567NmXXkdx6j/gNkR
         NCnfbgk5hUMX7xD0eYGdR1k2XMcMiHqu6JuAXXgWew2FrkF+AZRVp5qH/OYxlBOuiOBU
         jJiCOBNuM8SUBpZEao6tuz9Tqvx4mrX8eoWAAzFqbGhGyv66CwrNlxzUEIHPiUVqD1p9
         dr+A==
X-Forwarded-Encrypted: i=1; AL+hErE+rFtDZq1m1Ty9XKxqs1P5+5cxzKxW2o0GTTdU1rY8hEKc7zqOqaS3Ktr+9fYe6T9cYlJMLu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI53m6HAmUwAdblNZhslCr9yFvavm29uEfiGuFlEOaIoi05/Ns
	9AxOjFoFGMu1BLlPUjUe57WMYiH9MCrahV7ETw9C5m+PUVxau3ORZN9d2aOHi7D131US6bejHr8
	XHqt2NNRZq7lW7/nGMopRRFtbpN+tUkitg1wUk7M=
X-Gm-Gg: AZFdTZdvXlcr9iIBu6C7S1Lzd1u05RFzK0wbfoFV9MHu+PFLAE3c7KOX/qzi8lSHZoj
	5oCxO7lGgE7KcFjH3kXLFSNxzZzx0yHeVuCz9bgthw2LCH7EaFtPZx4zYMfj8nwMDsXlQc/ncte
	LdJ+hti/3kgC+GyL3ScLGhEobneK+RNzJsViEQQkC9AeSFICrFYCh3iw6UhoaMZ+OcOyboapEi/
	AgmvJGjvFXximpOG/k4TyYPrEx008mkSvJvfRoji1yNTn9pHkAug5TSCxAmt6/Jz0aSjACAO6hx
	YLrAOxSxDR1oWYABqqF3FsjwesTiUoHmveyDv9ApJqt1gEjyG4PEWdl2LfDDFij6nJ3ppXmKRy8
	VnnWngigNGcGKit/XEKLre/6gKGCn10KA4lUhQgHcF4rPnEHYbqTp1qO+3Cg3djhQlQZbs966fO
	vVLUfufMXfA8AZX1KS+2vVtiNl5Mz5pGWiWKw+
X-Received: by 2002:a17:90b:2d81:b0:3b0:9cc6:62ba with SMTP id
 98e67ed59e1d1-3b9314ac868mr85159a91.38.1797279574254; Mon, 14 Dec 2026
 12:19:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195516.1108605-1-ryosuke@ikotaslabs.com>
 <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com>
 <CAN2NGG4+_VQ-jUQ2rqjNZH659+drSzD_RKiTAm4Hrg9NGDt6eQ@mail.gmail.com> <CADvbK_fhqLUFnj_h68B8f9CifeA7X9w602JvLSj1Rrs173cPDw@mail.gmail.com>
In-Reply-To: <CADvbK_fhqLUFnj_h68B8f9CifeA7X9w602JvLSj1Rrs173cPDw@mail.gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 14 Dec 2026 15:19:21 -0500
X-Gm-Features: Aa3M54rdwI9YG0VN-FENbIg0nfdCFeI9O6KahsNXKOqU5ww_NC2ng5uulGAYQ0A
Message-ID: <CADvbK_dPaWBWdm7xTHTbQD6TPaVZO0srLWwPC2toR7G5HwUPEw@mail.gmail.com>
Subject: Re: [PATCH net] sctp: only roll back unused implicit associations on
 send errors
To: ryosuke@ikotaslabs.com
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Yudai Fujiwara <yudai@ikotaslabs.com>, Satoki Tsuji <satoki@ikotaslabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:23=E2=80=AFPM Xin Long <lucien.xin@gmail.com> wrot=
e:
>
> On Tue, Dec 8, 2026 at 6:09=E2=80=AFPM <ryosuke@ikotaslabs.com> wrote:
> >
> > Hi Xin,
> >
> > Thanks for the suggestion. I tested it on 13781efe819f (x86-64, KASAN
> > and lockdep) in three builds with the same .config: the unmodified
> > base, the base with everything from your mail (the CLOSED check and
> > both ESRCH cleanups), and the posted patch.
> >
> > Your version fixes the reported case. With two senders to the same
> > destination, where the second queues a record and the association is
> > established before the first send times out, the association survived
> > the timeout in 3/3 runs (base 0/3, posted patch 3/3).
> >
> > The interleaving cleanup also looks fine. With intl_enable=3D1, an
> > interrupted handshake wait returns EINTR instead of ESRCH. The
> > association stays usable if the peer completes the handshake, and is
> > reclaimed by the T1 timer if the peer does not respond. I tried both
> > orders of the two senders.
> >
> > No KASAN or lockdep reports appeared on any build.
> >
> Hi, Ryosuke
>
> Thanks for the testing and analysis.
>
> > Two cases behave differently from the posted patch. Both are IPv4
> > loopback as UID 65534 with intl_enable=3D0 and sndbuf_policy=3D0, and e=
ach
> > result was the same in 3/3 runs per build.
> >
> > 1) First send fails after ASSOCIATE
> >
> > sctp_sendmsg_to_asoc() calls sctp_primitive_ASSOCIATE() before
> > sctp_datamsg_from_user(), so the association has already left CLOSED
> > when the copy fails. On a new SOCK_SEQPACKET socket with no
> > association, a single one-byte sendto() from an unreadable buffer
> > returns EFAULT on all builds. With your version the listener still
> > accepted the association and sent a 41-byte record back, which
> > recvfrom() on the original socket returned intact with the right
> > address and port. On the base and with the posted patch the
> > association is removed: the peer address lookup returned EINVAL and
> > the listener did not become readable within two seconds.
> >
>
> I think this is acceptable, since EFAULT and ENOMEM are very rare cases.
> Even if this happens, it won't stop users from calling sendmsg() again
> to send the messages.
>
> Unless Marcelo has different opinions?
>
> > 2) Another send waiting on the same CLOSED association
> >
> > Two sends wait for send-buffer space on the same new association,
> > still CLOSED. A signal interrupts the creator, which returns EINTR
> > while the other send is still waiting. On the base and with your
> > version the destination lookup returns EINVAL right away. With the
> > posted patch the association is still there (ID still 0). I then made
> > room in the buffer and sent another one-byte record to the same
> > destination to wake writers. That record arrived on every build. The
> > waiting send returned ESRCH on the base, timed out with EAGAIN with
> > your version, and succeeded with the posted patch, with its own record
> > delivered too.
> >
>
> We can avoid this by not applying the improvement of ESRCH clean ups
> at the time.
>
> Thanks.
>
> > The second case already fails on mainline, and your version changes
> > its errno from ESRCH to EAGAIN. The first is a change from mainline: a
> > failed sendto() now leaves an established association behind. The
> > initiating_sends counter in the posted patch is there for these two
> > cases.
> >
> > If both are acceptable to you, your version is the much smaller fix.
> > Which would you prefer for net?
> >

Marcelo seems on vacation until next year.

Please go ahead with small change in sctp_sendmsg() only:

                if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.dead =
&&
                    sctp_state(asoc, CLOSED))
                        sctp_association_free(asoc);

Thanks.

> > Thanks,
> > Ryosuke
> >
> >
> > On Tue, 08 Dec 2026 11:38:58 -0500, Xin Long <lucien.xin@gmail.com> wro=
te:
> > > On Mon, Dec 7, 2026 at 2:55=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikot=
aslabs.com> wrote:
> > > >
> > > > An addressed send can create an association and wait for send buffe=
r
> > > > space with the socket lock dropped. Its peer transport is already
> > > > visible to other senders. If another sender queues a record before
> > > > the creating send fails, rollback tears down an association that ca=
n
> > > > still have receive events on the socket. With message interleaving,=
 a
> > > > peer can also deliver data before the initiating send copies its re=
cord.
> > > >
> > >
> > > Hi, Ryosuke,
> > >
> > > Can you try fixing by rolling back only a still-unused implicit
> > > association in sctp_sendmsg()? like changing the check under the
> > > 'if (new)' branch to:
> > >
> > >                 if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base=
.dead &&
> > >                     sctp_state(asoc, CLOSED))
> > >                         sctp_association_free(asoc);
> > >
> > >
> > > Also, as it's checking !asoc->base.dead with the fix, as a improvemen=
t you can
> > > delete these ESRCH returns for already dead asoc in sctp_sendmsg_to_a=
soc():
> > >
> > > @@ -1886,15 +1886,11 @@ static int sctp_sendmsg_to_asoc(struct
> > > sctp_association *asoc,
> > >                 if (asoc->ep->intl_enable) {
> > >                         timeo =3D sock_sndtimeo(sk, 0);
> > >                         err =3D sctp_wait_for_connect(asoc, transport=
, &timeo);
> > > -                       if (err || sk->sk_shutdown & RCV_SHUTDOWN) {
> > > -                               err =3D -ESRCH;
> > > +                       if (err || asoc->base.dead)
> > >                                 goto err;
> > > -                       }
> > >                         err =3D sctp_sendmsg_check_stream(asoc, sinfo=
);
> > > -                       if (err) {
> > > -                               err =3D -ESRCH;
> > > +                       if (err)
> > >                                 goto err;
> > > -                       }
> > >                 } else {
> > >                         wait_connect =3D true;
> > >                 }
> > >
> > > and in sctp_wait_for_sndbuf():
> > > @@ -9340,11 +9341,10 @@ static int sctp_wait_for_sndbuf(struct
> > > sctp_association *asoc,
> > >         for (;;) {
> > >                 prepare_to_wait_exclusive(&asoc->wait, &wait,
> > >                                           TASK_INTERRUPTIBLE);
> > > -               if (asoc->base.dead)
> > > -                       goto do_dead;
> > >                 if ((!*timeo_p) || (transport && transport->dead))
> > >                         goto do_nonblock;
> > > -               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOW=
N_PENDING)
> > > +               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOW=
N_PENDING ||
> > > +                   asoc->base.dead)
> > >                         goto do_error;
> > >                 if (signal_pending(current))
> > >                         goto do_interrupted;
> > > @@ -9374,10 +9374,6 @@ static int sctp_wait_for_sndbuf(struct
> > > sctp_association *asoc,
> > >
> > >         return err;
> > >
> > > -do_dead:
> > > -       err =3D -ESRCH;
> > > -       goto out;
> > > -
> > >  do_error:
> > >         err =3D -EPIPE;
> > >         goto out;
> > >
> > > Thanks.
