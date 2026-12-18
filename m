Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558924;
	b=jWD1MMbQpBvxcDL+s9vuvXiirjQx3jEQATOyXM/qtLVLESDoMLWtcXyTpqJ8Hg3G3ah/
	 8Iifg6T+nWVsh7pU1bXi8DOqPTJ4HdyrZJPsiqkUYL5VgOtwjaskMiDQ1ew/cOx5yzVj+
	 Qy7biizJiIMm8vm7J72selwrBDIvSuvaZUimLP3q7mfB0AlrCBHynwro2ZI2JCsL6mZZW
	 s3JnLXhiXeaSChslN8wR9I4CJgGOHQpXmkshkbg0jDVs1BnMpRbKMOoxvFhFTu8wqIkBH
	 z3P5Kidvw6kjrqi8xiDch3favboihRqj/f0ZS9Q5SdN2bV2bBHQWDKaAFyDfWvN+JUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=toroseFEhkMKbtKyDLqzi1Q8l87YiPLem2+eH25QmCA=;
	b=KiI3r2FrxalrIjE0u6diu6Vs8WUkoD7sJVwxkWQx3AxgxYJ/J3w7KfqvuhSn3KUyggqV
	 pUW+MFkrpC7Gue30z1a8YB+/+UKEhoMuYBorTH8pEaqzL/XqmjK4BLjwEX8OtH1U1B0cb
	 2a5pLGt3Kb8QnaWL1I/zDcL7yNDyeaQLXMEDQKrzCwG6TgmdWBj6fIvqs95Kf/Rj25R8a
	 +CN2b69G++/lkrBnUwrWN2S5MO5ko8HfRDo3HQADlCjumRRbOmzx3nVnOwJrKn6/51RM+
	 W5chsQBvZDCwlLAyKO07cKFh6ePi/8qiKjCCJIkRkPLVC9chIPSKNxnI/SlpofiF4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y7QUgNmL;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE340606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE340606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y7QUgNmL
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso1378601a12.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797558923; x=1798163723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=toroseFEhkMKbtKyDLqzi1Q8l87YiPLem2+eH25QmCA=;
        b=Y7QUgNmLNwSpKz1eF9NSE0LrKCr1KNrNsBN5PzyGnUDhciL90EAjWUd471rANZtJhS
         PzKNuDOj6qiaTcV7VyZYMJvgDP/QCiIkW2E7I+0Z394ObpHfPWW3j4U1CnEUkP9EJegP
         iYmhBYMrdJxtvMS78kxw84RkawqJpN+LjJZy30UKZH0J2KGqNeCJ2AxvB5ohrlZ5D/Ib
         SbFmK5b6WuYGOcFHAmJ1KxS2D81y1ybdJKeR2iltDgrSMzx2fQDgxmsdO1oTdlRMlQER
         g0wAseMTL2k7qAkJETa1XviS3AjM1C0hLHrvMZVyzoiZbHvAbeIlbLBuAwQjj5vu+29S
         7k5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558923; x=1798163723;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=toroseFEhkMKbtKyDLqzi1Q8l87YiPLem2+eH25QmCA=;
        b=pdIbtPf2woaNSWgxmqleMXjtyCP1HftNIKPxYCLQLOPfudLmHogHH4t8C5eJp20u5x
         jlMcd6siz0qjfxQOxoMCTaED+wBd8K96KTntsVZ1X2gcJzkU4Se+dK7s8kQla5YQH0gV
         xm7wfnsGx5Dyve2zZ9+dIAoEEIn6mcGTutQWL6eEG8AFAultaR1TNlmoKSwqaSXMxx4z
         EpPhCGYriFkwZ6xmkkRpQxQMoc/U5QipJS03fM6lPYo1vkTeQQfOuWDaj0guRM+wAzW1
         p74NVhLZX5Z23z0vIFr/HgRP3Rj6gU3SCE+QItuMc0zQSEdl+s3ujiK32ZRnnRHPfgR8
         jWNg==
X-Forwarded-Encrypted: i=1; AL+hErEDHax/cXzE0CVnxYpDSTIuyNXqyp2h3xwxe+YFBNvvpx5AVoeGgR6ugzrJW6G8cDO2KsXNdek=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaivTTYNfwehB4uPoihfmjyfr64FjtU80aHaj7lYlGPmyNiPqh
	8iGYdNsczHOxTX2NWNQUMhDptOoy5qjKeOlciHQ0GV1jZIKv9UADr0iL5fVN4+kaccXbMF/O6Iv
	NDD+ANg==
X-Received: from pgzz9.prod.google.com ([2002:a05:6a02:6829:b0:ce3:cbb8:ae46])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:820d:b0:41c:d3a2:4d9f
 with SMTP id adf61e73a8af0-429e8d99753mr4079907637.32.1797558922938; Thu, 17
 Dec 2026 17:55:22 -0800 (PST)
Date: Fri, 18 Dec 2026 10:55:22 +0900
In-Reply-To: <CAL4Wiio_NcbqgkUPL9bjkMwOhTjJ7RfXfrbXNvq4ffkdhB8yug@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-4-kuniyu@google.com>
 <CAL4Wiio_NcbqgkUPL9bjkMwOhTjJ7RfXfrbXNvq4ffkdhB8yug@mail.gmail.com>
Message-ID: <aySSSpq_f3BqKVwl@google.com>
Subject: Re: [PATCH v1 net-next 3/6] tcp: Forbid SO_BINDTODEVICE and
 SO_BINDTOIFINDEX for SO_REUSEPORT listener.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 12:11:15 +0100, Eric Dumazet wrote:
> Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.=
com> a =C3=A9crit :
> >
> > SO_BINDTODEVICE and SO_BINDTOIFINDEX can change sk->sk_bound_dev_if
> > even on a SO_REUSEPORT listener.
> >
> > inet_reuseport_add_sock() groups listeners that have the same
> > sk->sk_bound_dev_if, and reuseport_select_sock() distributes
> > incoming packets across all listeners in the group.
> >
> > Since TCP does not implement sk->sk_prot->rehash(), changing
> > sk->sk_bound_dev_if after listen() leaves the socket in the old
> > group with a mismatched device.
> >
> > In addition, the following patches will assign a score to each
> > reuseport group based on sk->sk_bound_dev_if and sort the groups
> > in lhash2, which requires sk->sk_bound_dev_if to remain immutable
> > while listening.
> >
> > Let's forbid changing sk->sk_bound_dev_if for SO_REUSEPORT
> > listeners.
> >
> > As done for SO_REUSEPORT, we still allows setting the same ifindex.
>=20
> Nit: s/we still allows/we still allow/

will fix it.

>=20
> >
> > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> > ---
> >  net/core/sock.c | 7 +++++++
> >  1 file changed, 7 insertions(+)
> >
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 1d5dfdb911a2..26d69057886a 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -645,6 +645,13 @@ static int sock_bindtoindex_locked(struct sock *sk=
, int ifindex)
> >         if (ifindex < 0)
> >                 return -EINVAL;
> >
> > +       if (ifindex =3D=3D sk->sk_bound_dev_if)
> > +               return 0;
>=20
> This early return applies to all protocols, and skips the
> sk_dst_reset() we used to do when the same ifindex was set again.
>=20
> Probably harmless, but this is a side effect outside of TCP that the
> changelog does not mention. Either say so, or keep the early return
> local to the TCP reuseport listener case.

Exactly, I'll mention that in changelog.

Thanks !

>=20
>=20
>=20
> > +
> > +       if (sk_is_tcp(sk) && sk->sk_state =3D=3D TCP_LISTEN &&
> > +           rcu_access_pointer(sk->sk_reuseport_cb))
> > +               return -EBUSY;
> > +
> >         /* Paired with all READ_ONCE() done locklessly. */
> >         WRITE_ONCE(sk->sk_bound_dev_if, ifindex);
> >
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
