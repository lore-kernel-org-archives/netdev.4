Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481125;
	b=jhPEr7VSczMxBgVrSR0EiPMhE2PI4QGaVei8jNms0oZ4GBteUVV7mbmw3/9vqyH70rYp
	 S6f7C0nVvrBd+h1Xri+BibvnXOo9TLOz9XkB8wEmUBwaiV28gNpyHLwMm9G9H5Id/qgrH
	 XkyZNlDR8bEQ5dNVd8cG8aG6D/EWsGASjnkwqIh3M5X0OoFfT/r/kRaimlneixopEiHPM
	 dkzlLRgJSBzQYyUkh38NI2wvRFpEnHmlijlzXmz+kJNsVQ4g9ogEf+ig9vM3sJN+2DULV
	 6eEkB2kjcLPYN9l8IqsuTdQIhnqJ8eD6vt/Ia3q6jcipk2Xb9yTVlgdWjmHpTbVWVhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Azg0CdfUWg6iZFtniSgmvzYIvrInrWqHYBkX8R1NE4g=;
	b=aq+j4ecDX5qXzWiJyM9IMWqq3xs+0ZZekp0uPGOUQCaCkFj7yVv1s+diOSzSNJZj6FeJ
	 pbcXYZvwqPBpMg07mHqelV/snvTK8DLyOCL7FIvtyQGM98zVUyXSgGAUVDC+yblE2r6eJ
	 EH/8XOFhJViz0fG0JQGXp3OYlH02UN1u6sgcoAL6eRAC7CMYwh2FgGdVjZ4Rcr2qngL0U
	 ZOl23A7i0RFmO/W7NVnHpZTmcQZF4GCdprqR4R0L1UAMD66ekM0NgFl82Hu0d1mSdxkkJ
	 E4BVPuGq7yDrQVfoUuXelTANrlpcHB/BJl+5r6e1vY8s8VX49/hpDqWpPDz76ZVtkRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="n6Eo/d/4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB108606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB108606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n6Eo/d/4
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5cd9b3131so384496c88.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:18:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797481124; cv=none;
        d=google.com; s=arc-20260327;
        b=jBOZWuZc8uoZiuWP6i6Ng9XJ0mofVsRPs0c6BxohO4eihPL8tztVRHFvGhKTM3mWzK
         +U6fOQa8JI+9UXs6Kvr3MT0K8RxaVEPaib/TKBeymAKmjkOno1h9JM1VbZsBWTcTb9Mg
         zcMKNJMhLj81t+LZ+Mk96UT6ME+ER5DltUNF7b+U6WgeXpNBR4etanfdHeecGw1pKxYc
         D3oHSzuAHFePuSwsYOuPIR3nJTO27uewJEGpUmw6/tL2OiU3Z99UNjYupAgBBvKZym5g
         eeXsUuqvVuj61lbwtldzCprKR4digRKvgCKWVl8kpHLBfWPVrM7xzLn8jh8S/9Rdrl+f
         kh4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Azg0CdfUWg6iZFtniSgmvzYIvrInrWqHYBkX8R1NE4g=;
        fh=bEO1eDjqpLAu2qM4Pk3gR1PrX2lgmmtdlBtr1wiTjZs=;
        b=kCKB+dIHMLgRwkcN8xvFJCJ1vCDoZi1V9bLFVYRLEAeTgSIOn5ZF5Cd+T2XcEB5bXM
         zcdzhU6dmg0zz4b/57TVgKi8AQGFef7xiC2TbSQrd7w3Ax2RlhbLjZ10qSH7+nYC+3oY
         9x4w3QtgTx7J2P/L6oOCAGMGpCV557FjeIlLcISPOW2ft7iPnF5U8JtLsIsX64RL9frs
         Ux/VCMHQw2EcWGnTm44msC5dr1CB/1MkjVNcvNfNfPFjBW74jtqMru2Lg5CIpdCi6+bI
         BJZXsedqIIBxkkoVSnF/mC9UWWlyu00DOnEEtcl6acAwILS4J0AjrW2LBtwNyBWV528r
         iIHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797481124; x=1798085924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Azg0CdfUWg6iZFtniSgmvzYIvrInrWqHYBkX8R1NE4g=;
        b=n6Eo/d/4UlZuGTvPYI+L9SCqd1YDSxoPXVJbeDSyOHpNzVRg+8UTwC66RyPjUHZmX+
         g8qW8J04fZTd7+HnygeMMDOiwbrx4cU9hvfvq38BQGAHi0BMxwSvOa+nUhMqoJOdsgXJ
         uCfJTAndcuTmSYUDISKCZkUIF22YiqLwxqbHt8+C5mApx8L1KTqE3R/Jrl/dmiGsKmEy
         /wR4F8n6gJbBQt4sqV5k8dso1v0VEr5k3ndbBrKCQT8vNe8gJjuLjMQs07Yd1ne+AFeW
         c0nzDlXu7xVGbLO0InBdPdzTzQNlom9t982T/0v/lR7LzbbVmNUMuvnhDDxUiaOIAXWn
         6piw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481124; x=1798085924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Azg0CdfUWg6iZFtniSgmvzYIvrInrWqHYBkX8R1NE4g=;
        b=n1aG5Xv8zXZmvkq6wqm6G8jz3eLOXnCZohq4fnSgEX5/FmomSPVOyUvi3dvD3a2rUw
         KKO/xyIye0qiVfTClHc43wO9XOnsUAChDHUpQNZ8tZZnJr3IRR9cVvx0nWXXf13ADCga
         eUJwsWI88q3f8oSAaV44vXod7TL/r45ol+r8DUhc2T2PTFIuVdECIUv3EurZoL5XmUH+
         wGs3UmQN3Jb6j76PO1VDCiHatCztfcXm7YNqi4QQ1VPP8o89E25M5m6bJhRZINlnjWnH
         vxliqYsaW1eUc6ZkUdGEf+0/YHKAvR/0oMSJ64LRKP9929yKEWvSDgr1u0csdLFGjUJz
         XE3g==
X-Forwarded-Encrypted: i=1; AL+hErHAzCUzfyB8ceD4b/8AZVErRhrIsLgJlj9naQrF9SDvLevQMKuxrWsYrc1oyTBx6kTRjxXaJyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHU2zftAJzPlMNkewf73huBKicKHlHzMZuOvyfJuqt6p1EjPPf
	SAxUhcO4Ymg4TJRfoh1C6mkVA7HwZZM6qg37SyDdQ+IqrZiwaTCW9zhM4h2IG3mmLcOdj9GCmhl
	C0mUbLI7uDEzmeKfnsERNTuINGGXneSLXZ/1sSJ/5
X-Gm-Gg: AZFdTZcmTq3tiMOoEAU1MbYwnIW1TWpm7KozDOjOd3D6687P8klGZMABxKdkIVQBDxb
	FVVxxJLI1hLq40pOf3BdoujYrjkdq12TNRw08pBUGkq2h5g5K66fjZjBtvfgPicoicEMrlv7E3r
	c5d9JhWp21Cxbtf46li6uTdEleB7Ct3eHiRoUDDMFwk4tfHedmKI3sTo7oKRzRJEJNjumpxSqIV
	JTSRGzTa3ba4LflIAdcvxJw1+/J0KWRsYczEwvALw5agAJaoLkOWKuZN/KgR+7sZfay7r0siFDM
	yVM1Zu8W/+2Sf9HnqhY+jA2dtTjKrUXowh5o6hbpMSK1kYUtKyzmoptNcOkxEX1IsFgM+xuhjGj
	9KOEf4LLnrXH8kp6mKj3+McaYDSFYcm0T8nqoIVLqiKtBwd0y75BaH+J/CJ2oOmAgwF0vT4PIwD
	YtWGtlKpR/SE//50NReTEGyua13B2sxibko59/3R307ny6riNTtXBVyQ5KE/KBF1JsII1OWw==
X-Received: by 2002:a05:7023:d218:10b0:1ba:87f8:19bb with SMTP id
 a92af1059eb24-1bc09e490b1mr486403c88.10.1797481123248; Wed, 16 Dec 2026
 20:18:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116021845.2533130-1-kuniyu@google.com> <20261116021845.2533130-2-kuniyu@google.com>
 <20261207.eZafai1quo7i@digikod.net> <20261216.uoTo9iaTh6la@digikod.net>
In-Reply-To: <20261216.uoTo9iaTh6la@digikod.net>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Wed, 16 Dec 2026 20:18:30 -0800
X-Gm-Features: Aa3M54ovlfamQ8TW0YRTy7Iuu-6MJD8NTLgd3-3Yircm8jln5EwlEEZLYiVQ5ms
Message-ID: <CAAVpQUCow1cmfXe2QmKQm1HOcdJhgpwej+BFQ6TAxjBapFooOg@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 1/4] selftests: landlock: Replace MSG_OOB with O_ASYNC+F_SETSIG.
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Jakub Kicinski <kuba@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:30=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <mic@digi=
kod.net> wrote:
>
> This patch is still in linux-next and it's conflicting with another one.
> Could you please fix this patch (see my review), either directly in the
> commit or with a new version?

Sorry I missed the previous email.

The patch is in net-next.git and the commit is immutable, so
I think it has to be resolved when merging -next trees in the
upcoming merge window.

https://lore.kernel.org/netdev/axbkdiViBS-9B7YH@sirena.org.uk/


>
> Regards,
>  Micka=C3=ABl
>
> On Mon, Dec 07, 2026 at 10:14:15PM +0100, Micka=C3=ABl Sala=C3=BCn wrote:
> > On Mon, Nov 16, 2026 at 02:18:18AM +0000, Kuniyuki Iwashima wrote:
> > > AF_UNIX will drop MSG_OOB support.
> > >
> > > scoped_signal_test.c uses MSG_OOB in fown.sigurg_socket and
> > > trace_fown.deny_scope_fown to trigger SIGURG and exercise
> > > security_file_send_sigiotask().
> > >
> > > The same hook can be exercised via send_sigio() with a plain send()
> > > by setting O_ASYNC and F_SETSIG with SIGURG on recv_socket.
> > >
> > > Let's replace MSG_OOB with O_ASYNC and F_SETSIG so that the tests
> > > do not depend on CONFIG_AF_UNIX_OOB.
> > >
> > > Note that with O_ASYNC set on recv_socket, closing client_socket
> > > while recv_socket is still open also triggers SIGURG for POLL_HUP
> > > in unix_release_sock(), which would emit an extra
> > > landlock_deny_scope_signal trace event in
> > > trace_fown.deny_scope_fown.  Thus, the child waits for the parent
> > > to close recv_socket via pipe_parent before closing client_socket.
> > >
> > > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> >
> > Looks good to me but please use the "selftests/landlock:" subject
> > prefix.
> >
> > > ---
> > > Cc: "Micka=C3=ABl Sala=C3=BCn" <mic@digikod.net>
> > > Cc: "G=C3=BCnther Noack" <gnoack@google.com>
> > > Cc: linux-security-module@vger.kernel.org
> > > ---
> > >  tools/testing/selftests/landlock/config       |  1 -
> > >  .../selftests/landlock/scoped_signal_test.c   | 55 ++++++++---------=
--
> > >  2 files changed, 22 insertions(+), 34 deletions(-)
> > >
> > > diff --git a/tools/testing/selftests/landlock/config b/tools/testing/=
selftests/landlock/config
> > > index 5568d7a4b2d7..fb617c1a4ce3 100644
> > > --- a/tools/testing/selftests/landlock/config
> > > +++ b/tools/testing/selftests/landlock/config
> > > @@ -1,4 +1,3 @@
> > > -CONFIG_AF_UNIX_OOB=3Dy
> > >  CONFIG_AUDIT=3Dy
> > >  CONFIG_CGROUPS=3Dy
> > >  CONFIG_CGROUP_SCHED=3Dy
> > > diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/=
tools/testing/selftests/landlock/scoped_signal_test.c
> > > index 259cdcc8aa5c..c4c365007370 100644
> > > --- a/tools/testing/selftests/landlock/scoped_signal_test.c
> > > +++ b/tools/testing/selftests/landlock/scoped_signal_test.c
> > > @@ -405,24 +405,6 @@ static int setup_signal_handler(int signal)
> > >     return sigaction(SIGURG, &sa, NULL);
> > >  }
> > >
> > > -/*
> > > - * MSG_OOB might be disabled in the kernel via the CONFIG_AF_UNIX_OO=
B
> > > - * switch, so this function can be used for probing for its availabi=
lity.
> > > - */
> > > -static bool has_af_unix_oob(void)
> > > -{
> > > -   bool available =3D false;
> > > -   int sp[2];
> > > -
> > > -   if (socketpair(AF_UNIX, SOCK_STREAM, 0, sp) =3D=3D 0) {
> > > -           available =3D (send(sp[0], ".", 1, MSG_OOB) =3D=3D 1);
> > > -           close(sp[0]);
> > > -           close(sp[1]);
> > > -   }
> > > -
> > > -   return available;
> > > -}
> > > -
> > >  /* clang-format off */
> > >  FIXTURE(fown) {};
> > >  /* clang-format on */
> > > @@ -473,8 +455,8 @@ FIXTURE_TEARDOWN(fown)
> > >  }
> > >
> > >  /*
> > > - * Sending an out of bound message will trigger the SIGURG signal
> > > - * through file_send_sigiotask.
> > > + * Sending a message to a socket with O_ASYNC will trigger
> > > + * the SIGURG signal through file_send_sigiotask.
> > >   */
> > >  TEST_F(fown, sigurg_socket)
> > >  {
> > > @@ -485,9 +467,6 @@ TEST_F(fown, sigurg_socket)
> > >     int pipe_parent[2], pipe_child[2];
> > >     pid_t child;
> > >
> > > -   if (!has_af_unix_oob())
> > > -           SKIP(return, "CONFIG_AF_UNIX_OOB / MSG_OOB not available"=
);
> > > -
> > >     memset(&server_address, 0, sizeof(server_address));
> > >     set_unix_address(&server_address, 0);
> > >
> > > @@ -521,14 +500,14 @@ TEST_F(fown, sigurg_socket)
> > >              */
> > >             ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > >             /* May signal itself. */
> > > -           ASSERT_EQ(1, send(client_socket, ".", 1, MSG_OOB));
> > > -           EXPECT_EQ(0, close(client_socket));
> > > +           ASSERT_EQ(1, send(client_socket, ".", 1, 0));
> > >             ASSERT_EQ(1, write(pipe_child[1], ".", 1));
> > >             EXPECT_EQ(0, close(pipe_child[1]));
> > >
> > >             /* Waits for the message to be received. */
> > >             ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > >             EXPECT_EQ(0, close(pipe_parent[0]));
> > > +           EXPECT_EQ(0, close(client_socket));
> > >
> > >             if (variant->sandbox_setown =3D=3D SANDBOX_BEFORE_SETOWN)=
 {
> > >                     ASSERT_EQ(0, signal_received);
> > > @@ -560,20 +539,22 @@ TEST_F(fown, sigurg_socket)
> > >             create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> > >
> > >     /*
> > > -    * Sets the child to receive SIGURG for MSG_OOB.  This uncommon u=
se is
> > > +    * Sets the child to receive SIGURG.  This uncommon use is
> > >      * a valid attack scenario which also simplifies this test.
> > >      */
> > >     ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
> > > +   ASSERT_EQ(0, fcntl(recv_socket, F_SETSIG, SIGURG));
> > > +   ASSERT_EQ(0, fcntl(recv_socket, F_SETFL, O_ASYNC));
> > >
> > >     if (variant->sandbox_setown =3D=3D SANDBOX_AFTER_SETOWN)
> > >             create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> > >
> > >     ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > >
> > > -   /* Waits for the child to send MSG_OOB. */
> > > +   /* Waits for the child to send data. */
> > >     ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));
> > >     EXPECT_EQ(0, close(pipe_child[0]));
> > > -   ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, MSG_OOB));
> > > +   ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, 0));
> > >     EXPECT_EQ(0, close(recv_socket));
> > >     EXPECT_EQ(0, close(server_socket));
> > >     ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > > @@ -1085,11 +1066,15 @@ TEST_F(trace_fown, deny_scope_fown)
> > >              */
> > >             ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > >             /* Triggers the asynchronous SIGURG to this file owner. *=
/
> > > -           ASSERT_EQ(1, send(client_socket, ".", 1, MSG_OOB));
> > > -           EXPECT_EQ(0, close(client_socket));
> > > +           ASSERT_EQ(1, send(client_socket, ".", 1, 0));
> > >             ASSERT_EQ(1, write(pipe_child[1], ".", 1));
> > >             EXPECT_EQ(0, close(pipe_child[1]));
> > >
> > > +           /* Waits for the message to be received. */
> > > +           ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > > +           EXPECT_EQ(0, close(pipe_parent[0]));
> > > +           EXPECT_EQ(0, close(client_socket));
> > > +
> > >             _exit(0);
> >
> > Could you use _exit(_metadata->exit_code) here, as in G=C3=BCnther's
> > child-exit cleanup? See
> > https://patch.msgid.link/20261104-selftests-refactor-v2-2-c52f23f7ce33@=
gmail.com
> >
> > >             return;
> > >     }
> > > @@ -1114,19 +1099,23 @@ TEST_F(trace_fown, deny_scope_fown)
> > >             create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> > >
> > >     /*
> > > -    * Sets the child to receive SIGURG for MSG_OOB.  This uncommon u=
se is a
> > > +    * Sets the child to receive SIGURG.  This uncommon use is a
> > >      * valid attack scenario which also simplifies this test.
> > >      */
> > >     ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
> > > +   ASSERT_EQ(0, fcntl(recv_socket, F_SETSIG, SIGURG));
> > > +   ASSERT_EQ(0, fcntl(recv_socket, F_SETFL, O_ASYNC));
> > >
> > >     ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > >
> > > -   /* Waits for the child to send MSG_OOB. */
> > > +   /* Waits for the child to send data. */
> > >     ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));
> > >     EXPECT_EQ(0, close(pipe_child[0]));
> > > -   ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, MSG_OOB));
> > > +   ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, 0));
> > >     EXPECT_EQ(0, close(recv_socket));
> > >     EXPECT_EQ(0, close(server_socket));
> > > +   ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > > +   EXPECT_EQ(0, close(pipe_parent[1]));
> >
> > G=C3=BCnther's FD cleanup closes pipe_parent[1] earlier.  Git keeps tha=
t
> > close without a conflict, but then this final write fails with EBADF.
> > The close in your patch is already in the right place so I'll tweak the
> > patch in my -next tree for that.  See
> > https://patch.msgid.link/20261104-selftests-refactor-v2-15-c52f23f7ce33=
@gmail.com
> >
> > >
> > >     ASSERT_EQ(child, waitpid(child, &status, 0));
> > >     ASSERT_TRUE(WIFEXITED(status));
> > > --
> > > 2.56.0.611.g1030f0b940-goog
> > >
> > >
