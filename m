Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796783017;
	b=HdEQbIwcOta24BMiJ6XP9wdtVLayndoQ3ff5uThfgqcFyp1iTf/9eWQSHq46T6tK+Xgq
	 Jb3za3WK0AJJvuLIUb5stu//M2+xYnBlkosdCeOzyqYeJGLR7BOHgRQXMiEfv5TEIpWPe
	 FwOrCAfx//FyA0tWX1m+AI0w8KqQT4X4VQ8hMnjtZ8VhdpkP6li+pmMvnee4gqPKr9izC
	 GW4Ql/rPeEuRvQNv7v27Xuq1JiwVwro1W21EI9/NBgdg9SYFunWJdr2cHW/aQOXck5mS1
	 tABdUl98t97xfc4KnMhd+6OQDZ7clUIGMr/FboE4DMINYzqNSCBCdvoVo2QoZNHnKNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XRCGgOMdy9v7aFikj51RfCMztaMIRPG5dSBbbT5dyYo=;
	b=1rRvZSMC33FpuzPY5PzYhEDkTDftWpRlL5M+4I9rfwbIfJmhWxztc3m0yvILTmxQkTWC
	 KDgGF5Qn3c0Sbhgxnebh1N6lf7hwIeVuJ1y7jrj4CYhFaw182VLeFVdbcJYO6m61rpscW
	 MMYGe6PKj72g3KcqSh7jNM8UXQOu8OGqGLGIdTjzlUO3LHkF9tayqnYEN5IHa5HLCWmqd
	 kqNv40A5Ky+oer7HErwLJgBrQxcHrlFVc0oTZDTKDssk5zYSozErOCWcn2qRGwo8WUr2+
	 qD4RaxO3/iYmtiPJ8nQLaFTo0x1uVbUinGudMpKQ0O73npwkGHeZnSlEafsS6XcK/yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7lWTdQd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6800D606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6800D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7lWTdQd
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so328881a91.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:23:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796783015; cv=none;
        d=google.com; s=arc-20260327;
        b=D/ny5Pjc3EE61FjdvwOhhBXZI1qj/24SAMEzi84/ahUmcxVAHgG4BMgInfz3osQtqR
         z7cXFWEtm1nVJPk8rR/IxoznmWJL8hEZCko+y3Cl60V36oPvFDalHxuIHdJ2HSgcUl3o
         E8EH2eBcvhvzSpmeUIsFXZkzkNUrDNu23B0vE2md1GQeZxuwz7eMmdcMjz/QG20q+lb1
         e7+a99a8dHNuWmyPyjAL1DJ/oKdSO0QFM7t4EjPHOD4h2sYapXbMHJfyqR5VyMYhl3qk
         WPbqul9l4Sx+U+O9uW6R23mebJJ7alHxIwERpkmwG4yQeNDmeDomUdaSTJ/qf8pj9a8R
         dJzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XRCGgOMdy9v7aFikj51RfCMztaMIRPG5dSBbbT5dyYo=;
        fh=K51njScuJxkbct4PDmpzuFkRSutVegOh9ccxkDnOfYM=;
        b=rPFDnsznOr1pVpRAKU0+B7zSlypL3aotcmMxL32OKgKbgdAdtS1ZejYWUzuzMk7tq1
         f0FjuTRBQOivrBMV6KL0UpHx1AFRa1sCrhn+swM+8Q1bDRLmc5XBtHgggyTKJpCBYTOx
         pWdji6R2xaDFGyTlt8QITMdVl28KMyi0SFurWWSsbeqEZiwRnxm+l5oO16SetnsDcVS4
         TR/jUfcB5GYVW3yOzsA8isKjuQDgw7ULbTcBxLMmYtt7aPI+deh8/1/bisTuv8wpCSe0
         n3ATFa3ZNnG/H0icqggxR9vbCJ330FSoHju+6Q2yD+M8LWhNrspxNJ46Ufw9W9JCimoc
         yxZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783015; x=1797387815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XRCGgOMdy9v7aFikj51RfCMztaMIRPG5dSBbbT5dyYo=;
        b=a7lWTdQdRegdNqoiI6wwSc4Eea1PUKFW1eTUgLbUzTdyxE7fB/fRN7mdX6OuP1NVHm
         /pZ6RnZ+Ln8RzPkcta+TDnfqJNdADgydJgfKj/GY9aNmWo/f/3H/QC4Hb0rY6phCeJmk
         D+BrOxYoxAq11IKxRckttimRJMLWZD4jP0vUCVlVVF2Z7GuNREp5dfcBYdYv4ywW4fSn
         tu/dWvac12LEK5KeCS5EFEK7NQZ953sDV0tVshLytkL8+4Fu2kWLjAejGpp7oEhFrkUO
         UgS8hWplwCnavBvGAH33eZlMt0Sou8xSe9jocJrLaBQXWrAqH16wBtRw/jvpHUbiSGRO
         8rbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783015; x=1797387815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRCGgOMdy9v7aFikj51RfCMztaMIRPG5dSBbbT5dyYo=;
        b=qgz1JZDWMQTXVSoIXl4cbNCdj7/d7d0CyeIWQ5lflr9Do06ngL1ulz2hFtnEivMHgX
         3IOFjgNDQGt3PFEPhcoba0wN9H1rikh0vlV/UWWkswEsIJWvtzvHGPQqM9oWHxDkLmGz
         x3Yw5XL7JN3cSn714dmmABd7g8spaMTZFWbLiP5AFVCzlabbUIeIZnU6YzUL3pah2Txy
         CJDqsVtdZVwEhudJyTpBQo5886UWuppjXXovskfcQgv3L2hsMdjX/rg2ixFguQUzJ7N5
         SYf5QrMkKsl1+GSvjYyjb4EZZldsTXq/oU+SblweZfyyfGjjdbolVtFHV/ap6/Jx8RVO
         GvPQ==
X-Forwarded-Encrypted: i=1; AL+hErGEBXUNDYSC3BLtpG3Gmb4HidfupgKPbskWl2AcbrFgdOwgMAUzQ3iZhIlAg072ZHviWYVEyAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSLjMi74ixdYxoIiIh3i/HAEwhcg8G1Mhl8LNuA1AW8ZQCheGP
	pMyJbwXJs0esqO8XyvhreTVPD70pto3yDEHKvRZ01ZbHauZw6IyRhVF1k2n4F4WuJmPR2IXKyMw
	VnCDYwDiw4CSGG7eEJvGbF9/xobK1BKo=
X-Gm-Gg: AZFdTZdMqpk+4MS8DfBzJiFkDt/m2T0/dwtRBFntT1005Tf9l/AOtx880vrFo0aLRCN
	Gz6EDV5R+bwY/njdpPjO77jYfWS5zYRy/pvJAUFfxvDnLNvtaiKRFQ49XKYM1ODpUVqYQKLvwzD
	v4srTYvlsmNo4aHIOFcKEwfZsO3/gtVCHZKczKg3RLGtepYGMs8/Uvd/GlEZJNcpqoHkUw4VhA/
	VfmKAH5RmdIqsvImxsLQ7eIfK6CD7GJRH/AUo4FqUsUQz11xGOzRF3Oy0Sbyj52P/dpY+mpU+Jg
	Sj6ytypbPsPjwKWUBgl3HYGKIjEqJlUsaCIRfYmWS3HBgL7RVCNG+9y/efmATcGsiUxfM2H2WTq
	p/Ap+jJTOhgXMk8/HC4G+Uk9ihuZWd0CyCvSCiWh7WiDg1ZLmXhZK1Ac8gHJUGo0QdoVgWD0T9h
	j0Nbvc+rd80WNnWwCxre+m++He29B4Eakv3TF3WZ5DeWzn7NoM/NlCTHVnQA==
X-Received: by 2002:a17:90b:2689:b0:3ac:ffb8:183b with SMTP id
 98e67ed59e1d1-3b86f4e5982mr1620813a91.51.1796783014628; Tue, 08 Dec 2026
 18:23:34 -0800 (PST)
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
 <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com> <CAN2NGG4+_VQ-jUQ2rqjNZH659+drSzD_RKiTAm4Hrg9NGDt6eQ@mail.gmail.com>
In-Reply-To: <CAN2NGG4+_VQ-jUQ2rqjNZH659+drSzD_RKiTAm4Hrg9NGDt6eQ@mail.gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 8 Dec 2026 21:23:23 -0500
X-Gm-Features: Aa3M54qUo2R72SgqegP5PMSksPivgtez7C1eDdI_XUm8wKIOEgpkE3bUUnVUvbA
Message-ID: <CADvbK_fhqLUFnj_h68B8f9CifeA7X9w602JvLSj1Rrs173cPDw@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 6:09=E2=80=AFPM <ryosuke@ikotaslabs.com> wrote:
>
> Hi Xin,
>
> Thanks for the suggestion. I tested it on 13781efe819f (x86-64, KASAN
> and lockdep) in three builds with the same .config: the unmodified
> base, the base with everything from your mail (the CLOSED check and
> both ESRCH cleanups), and the posted patch.
>
> Your version fixes the reported case. With two senders to the same
> destination, where the second queues a record and the association is
> established before the first send times out, the association survived
> the timeout in 3/3 runs (base 0/3, posted patch 3/3).
>
> The interleaving cleanup also looks fine. With intl_enable=3D1, an
> interrupted handshake wait returns EINTR instead of ESRCH. The
> association stays usable if the peer completes the handshake, and is
> reclaimed by the T1 timer if the peer does not respond. I tried both
> orders of the two senders.
>
> No KASAN or lockdep reports appeared on any build.
>
Hi, Ryosuke

Thanks for the testing and analysis.

> Two cases behave differently from the posted patch. Both are IPv4
> loopback as UID 65534 with intl_enable=3D0 and sndbuf_policy=3D0, and eac=
h
> result was the same in 3/3 runs per build.
>
> 1) First send fails after ASSOCIATE
>
> sctp_sendmsg_to_asoc() calls sctp_primitive_ASSOCIATE() before
> sctp_datamsg_from_user(), so the association has already left CLOSED
> when the copy fails. On a new SOCK_SEQPACKET socket with no
> association, a single one-byte sendto() from an unreadable buffer
> returns EFAULT on all builds. With your version the listener still
> accepted the association and sent a 41-byte record back, which
> recvfrom() on the original socket returned intact with the right
> address and port. On the base and with the posted patch the
> association is removed: the peer address lookup returned EINVAL and
> the listener did not become readable within two seconds.
>

I think this is acceptable, since EFAULT and ENOMEM are very rare cases.
Even if this happens, it won't stop users from calling sendmsg() again
to send the messages.

Unless Marcelo has different opinions?

> 2) Another send waiting on the same CLOSED association
>
> Two sends wait for send-buffer space on the same new association,
> still CLOSED. A signal interrupts the creator, which returns EINTR
> while the other send is still waiting. On the base and with your
> version the destination lookup returns EINVAL right away. With the
> posted patch the association is still there (ID still 0). I then made
> room in the buffer and sent another one-byte record to the same
> destination to wake writers. That record arrived on every build. The
> waiting send returned ESRCH on the base, timed out with EAGAIN with
> your version, and succeeded with the posted patch, with its own record
> delivered too.
>

We can avoid this by not applying the improvement of ESRCH clean ups
at the time.

Thanks.

> The second case already fails on mainline, and your version changes
> its errno from ESRCH to EAGAIN. The first is a change from mainline: a
> failed sendto() now leaves an established association behind. The
> initiating_sends counter in the posted patch is there for these two
> cases.
>
> If both are acceptable to you, your version is the much smaller fix.
> Which would you prefer for net?
>
> Thanks,
> Ryosuke
>
>
> On Tue, 08 Dec 2026 11:38:58 -0500, Xin Long <lucien.xin@gmail.com> wrote=
:
> > On Mon, Dec 7, 2026 at 2:55=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikotas=
labs.com> wrote:
> > >
> > > An addressed send can create an association and wait for send buffer
> > > space with the socket lock dropped. Its peer transport is already
> > > visible to other senders. If another sender queues a record before
> > > the creating send fails, rollback tears down an association that can
> > > still have receive events on the socket. With message interleaving, a
> > > peer can also deliver data before the initiating send copies its reco=
rd.
> > >
> >
> > Hi, Ryosuke,
> >
> > Can you try fixing by rolling back only a still-unused implicit
> > association in sctp_sendmsg()? like changing the check under the
> > 'if (new)' branch to:
> >
> >                 if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.d=
ead &&
> >                     sctp_state(asoc, CLOSED))
> >                         sctp_association_free(asoc);
> >
> >
> > Also, as it's checking !asoc->base.dead with the fix, as a improvement =
you can
> > delete these ESRCH returns for already dead asoc in sctp_sendmsg_to_aso=
c():
> >
> > @@ -1886,15 +1886,11 @@ static int sctp_sendmsg_to_asoc(struct
> > sctp_association *asoc,
> >                 if (asoc->ep->intl_enable) {
> >                         timeo =3D sock_sndtimeo(sk, 0);
> >                         err =3D sctp_wait_for_connect(asoc, transport, =
&timeo);
> > -                       if (err || sk->sk_shutdown & RCV_SHUTDOWN) {
> > -                               err =3D -ESRCH;
> > +                       if (err || asoc->base.dead)
> >                                 goto err;
> > -                       }
> >                         err =3D sctp_sendmsg_check_stream(asoc, sinfo);
> > -                       if (err) {
> > -                               err =3D -ESRCH;
> > +                       if (err)
> >                                 goto err;
> > -                       }
> >                 } else {
> >                         wait_connect =3D true;
> >                 }
> >
> > and in sctp_wait_for_sndbuf():
> > @@ -9340,11 +9341,10 @@ static int sctp_wait_for_sndbuf(struct
> > sctp_association *asoc,
> >         for (;;) {
> >                 prepare_to_wait_exclusive(&asoc->wait, &wait,
> >                                           TASK_INTERRUPTIBLE);
> > -               if (asoc->base.dead)
> > -                       goto do_dead;
> >                 if ((!*timeo_p) || (transport && transport->dead))
> >                         goto do_nonblock;
> > -               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_=
PENDING)
> > +               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_=
PENDING ||
> > +                   asoc->base.dead)
> >                         goto do_error;
> >                 if (signal_pending(current))
> >                         goto do_interrupted;
> > @@ -9374,10 +9374,6 @@ static int sctp_wait_for_sndbuf(struct
> > sctp_association *asoc,
> >
> >         return err;
> >
> > -do_dead:
> > -       err =3D -ESRCH;
> > -       goto out;
> > -
> >  do_error:
> >         err =3D -EPIPE;
> >         goto out;
> >
> > Thanks.
