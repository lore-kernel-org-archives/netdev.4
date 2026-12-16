Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426730;
	b=soviORoHQYfw0SsRmli3zS97jLmkQvzVzmpcglrX+LoBWeA1l3DOBx4WTY5+ldNTSebd
	 XZtWmSOsjyNkg//vqR0sxnB4TdQaHR9qBcIiMfDKhOyCCipCgBeQtypiFya2ug9QWtDJc
	 Jl9IixhSK6NBfLTRYR/vT5UZDKYn7T2U6nSae5C/wrFU+uijDHTYY/qWxGonAeb3LZqY4
	 ztAvuvZmWKCtRHLs2N6Xd57+ieeMn/LxKnD6L6eZOKNzHCpYzxjX/ExdfU9UZKIq4duUn
	 3bxKZuJlSK8SSd+u9GiJ3fELrIVy5epbdJUQA8RU/vp/3uOslW8+Z570eCBU32axELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426730;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VlQl/DRr9Nbz+3D6ZhW4q6ssU6rSOaTefOslNKbJfZk=;
	b=mNnf3Pf1yqrZeHhYKiPl5jABFS9m1Dfk3DaBRIKUsCjGzzdSaFW+XXWIKaYm+yAuvG1o
	 C2zCGPsTDG0c3HO9HtpZPpk2IC4Lk48vNIOUwgYid/j46sbp8+L84r82v7oVykFzOsoJ4
	 iG3O3Vt3eC3v+9MrTJYJfYyM1L3Qo7GUEHpiQmny1Hq4MBdA2fzcbexWhDIAGvOWyEPY3
	 wArPNRTNY7IDJ+JsrCinTK+nNzdBL1n4/KHLdApWu6/L7494IhgIEqjEBNMF32Or6+ToV
	 4uy+Y4x8RkQOb4mC8dukSI0JsmJNvDCPyo/r/JjrouwGdsxg9AEUOMS2/y5oLzqMM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE4Q1ZOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1311B606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE4Q1ZOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E424F1F01566
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426729;
	bh=VlQl/DRr9Nbz+3D6ZhW4q6ssU6rSOaTefOslNKbJfZk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QE4Q1ZOFZClqt/7NExLdf0a9jafnreU5IT8oAPhFVmiW6qWARPVFLepUTJ+YsDfAZ
	 jO/GLCNQkH+oLWrrecAlQ139Ea6JtOQmh1pU+fR0laE5He6q91VsrQKBZIuiwTUSsV
	 xmF2Uzz8Ei4giqUX61gK+zQUWpW0biXH7FVKssOGo5LF035jGAs0REJ+Bk8Q+uGWkA
	 pBo0aMBaykwFLVr+JSyuxpg+nCzTtO749UNJUfjjRg+Ycw4jI+y61/HXj+ruvi/1l0
	 xfm0ET1Mc2Baqj8v9mjlrbsosVS66UKgAI0os6JLrqmy06hOLyv8OaxOp55ReXCj6O
	 HtEikyPieQoBQ==
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-720bbdbdbd2so185257eaf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:12:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXBtbTu0oN/6SC1dfa3UUXjujTTWGRaJHe3Yci8WRItsOej3U7fKPmSnH86qMloMyxRR7N8oc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIICjZA56VL+nexPXs7wg5GtqvyB0686FvY5Ge7DgE8WVw5W9V
	lcZ8Z/LZFhDgxHVFDaqDbK9aZHaN1ZcEZIcq2sQFfXpOH+9iqpL221NdHesQJCKct1J3YM6qJF1
	B7D9mePEcNh/zsRg57ZlpW+ol8uUpyzs=
X-Received: by 2002:a05:6820:c2c8:10b0:71b:d1db:4afb with SMTP id
 006d021491bc7-71ff5a08619mr1296132eaf.58.1797426729283; Wed, 16 Dec 2026
 05:12:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216123615.208371-1-edumazet@kernel.org> <DS4PR18MB988372494EBF64CFB6FA455D0CB75E2@DS4PR18MB988372.namprd18.prod.outlook.com>
In-Reply-To: <DS4PR18MB988372494EBF64CFB6FA455D0CB75E2@DS4PR18MB988372.namprd18.prod.outlook.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 14:11:58 +0100
X-Gmail-Original-Message-ID: <CAL4WiirkPNU_EpONQO1ffh1zw3dw0UG_xoX8hFfXFo+_uynKjw@mail.gmail.com>
X-Gm-Features: Aa3M54ptN_m2MEdQJKQwHKGWa0YmrLDaOvD6-ls5MQ1-1vNgwIXzgKxHkK9zOdg
Message-ID: <CAL4WiirkPNU_EpONQO1ffh1zw3dw0UG_xoX8hFfXFo+_uynKjw@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_grow()
To: "Bshara, Saeed [C]" <saeedb@amazon.com>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Simon Horman <horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Manas <manas@hacktron.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 14:04, Bshara, Saeed [C] <saeedb@amazon.co=
m> a =C3=A9crit :
>
>
>
> > -----Original Message-----
> > From: Eric Dumazet <edumazet@kernel.org>
> > Sent: Wednesday, December 16, 2026 2:36 PM
> > To: David S . Miller <davem@davemloft.net>; Jakub Kicinski
> > <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Willem de Bruijn
> > <willemb@google.com>; Kuniyuki Iwashima <kuniyu@google.com>; Neal
> > Cardwell <ncardwell@google.com>
> > Cc: Simon Horman <horms@kernel.org>; netdev@vger.kernel.org; Eric
> > Dumazet <edumazet@kernel.org>; Manas <manas@hacktron.ai>
> > Subject: [EXTERNAL] [PATCH net] tcp: fix divide by zero in tcp_rcvbuf_g=
row()
> >
> > CAUTION: This email originated from outside of the organization. Do not=
 click
> > links or open attachments unless you can confirm the sender and know th=
e
> > content is safe.
> >
> >
> >
> > Manas reported a divide error in tcp_rcvbuf_grow():
> >
> >   Oops: divide error: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN NOPTI
> >   RIP: 0010:tcp_rcv_space_adjust+0x352/0x9e0
> >   tcp_recvmsg_locked+0x1c72/0x2e70
> >   tcp_recvmsg+0x28f/0x780
> >
> > tcp_rcvbuf_grow() divides by the previous tp->rcvq_space.space value, w=
hich
> > can be zero. tcp_init_buffer_space() initializes it to min3(rcv_ssthres=
h,
> > rcv_wnd, TCP_INIT_CWND * advmss), and rcv_wnd can be zero at that point=
,
> > for instance when TCP_REPAIR_WINDOW was used on a socket in SYN_SENT
> > state.
> doesn't it apply on mptcp_rcvbuf_grow too?

I do not think so.

mptcp_rcv_space_init() already deals with a zero initial window:

msk->rcvq_space.space =3D min_t(u32, tp->rcv_wnd,
     TCP_INIT_CWND * tp->advmss);
if (msk->rcvq_space.space =3D=3D 0)
msk->rcvq_space.space =3D TCP_INIT_CWND * TCP_MSS_DEFAULT;

mptcp_rcv_space_adjust() is the only caller of mptcp_rcvbuf_grow(), and
it calls mptcp_rcv_space_init() first if msk->rcvspace_init is not set.

After that, msk->rcvq_space.space is only overwritten with @copied,
after the (copied <=3D msk->rcvq_space.space) test failed, so it can not
become zero.

The tcp_rcvbuf_grow() calls that MPTCP makes on its subflows are guarded
by "if (tcp_sk(ssk)->rcvq_space.space)", and are covered by this patch
anyway.

Thanks.
