Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329612;
	b=JOLu44dDK7w1Pr/l6FrloKh+ILeIDn0OsYlI6OuGNNn+S4q5K9LihQqxFrjmD6ij80YR
	 O5T8DFiuoIYZWctrqGvZ6OvihS2Ilow2HKYPr50pDB56ibQtefrcRw0AZbZPGyGI+jKJQ
	 qKQgvMKPXSF9hf15JcQGBmViUT/HzZ0K6skYBk6ZRsRc3FvbAEuNf1uA2+ACORybxg2a5
	 UpG9PDdplYASzHaPafwsSvHzHksfovnqULzkP8GaVaMZQi4Dr94oc7sMgwnqeA4inpD7V
	 7+GqNsdi2Wh7VXaB9IUSU0uocPwfk5a1CtJ8q5uDgEcLOsUSD1pJlH7YIGYcTHXZGfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329612;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DDKYdR23RISB+kYbVaSbZSBOuYr2N/irWQl+IUGgKKo=;
	b=sv9xKg8gfrtnM3jGVmJtI6hhQXVWXZZVZSWuxFgagjap/GjZCR4F+M7mX8QhmiSbXMxa
	 mEISgp2yuGMoxknARNNzbAz/5uwdYR/poRVjLP4ZxtWMx9Rw9HkV0YaM+6HPdgGJFiwxV
	 0WbZcLxFPteUrdCmNOiJEG/+/X054uTDFpaQw3eKAb0+Nsji3Zk+mAXWlf/H4kZlZmH7u
	 GS0Hi5fi+BE4bZyajofokg6noA9tU8ogwW6tfD/3eC0YrthZB0zxEf9myM3SBRHFJwU3r
	 f/X07jvIs2H+1wDmfvMD4omHp4gskB9Ub4ueFOyTWXvlMA9C7P/JyKyq3Fnk4uPOHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPAl+KhJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D4A606A329
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPAl+KhJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A31B11F01569
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329611;
	bh=DDKYdR23RISB+kYbVaSbZSBOuYr2N/irWQl+IUGgKKo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CPAl+KhJ/+QCe9H/s0Pikz8yxkecWKIEBtcWTGvKV81fVkUPWYwwcLLhYkYpFKgmq
	 YhtwB9F1ih5GayfFMyXSInrsbwKxRobulBXIdjrqarqVFHA3TxPNW8Ob8rQqtvp1sH
	 mu+hd3mJtmoJOOcIsSqzbVg7FDMH5KoTukzvpqar3aWSGPO1Geg/nKsX55PlppxBMA
	 PhirkO1ZBgMPbme+xeTreKvy03knGsfZbSZ67dfqX+MHXX+pq3+o7l2XaDZiVXflrV
	 ju0wxAJ5nRcJZaYsh3MjhIO6gKq+RVF2UUgnUzJWmgsMaoIHgBWk2FksPnBsFOOi0b
	 051zo+MMbjeww==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so322779e87.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:13:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrBWSsqSycHHDBqgMKsYNnUGLEji9+LxXgVSTCocW0DciOBGFo4dfSC68cANMT4I10JE4aTZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUx6ZQKVN5q/DgVO01wjGXvbYBy3oKZob9WG8PorRk0NycoNHM
	CoRNZWcggDs+5EnGsGp7DtWJ+67TPy2bu1b6saL+O2yS9vUBSSRB5cyqJLRX147J8BE0w406oeF
	4f4J5e+/RuYH9J17enNdCkWMxctAfpJE=
X-Received: by 2002:a05:6512:3445:b0:5c3:253a:4530 with SMTP id
 2adb3069b0e04-5c53f4c1d80mr428079e87.34.1797329610372; Tue, 15 Dec 2026
 02:13:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org>
 <CAD++jLnEAs4e4k-wExtDjEkZLvB7ARS2UmSObWe6K_m_A9iwBA@mail.gmail.com>
 <willemb.3778a78534494@google.com> <willemb.33fe5148b812a@google.com>
In-Reply-To: <willemb.33fe5148b812a@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 15 Dec 2026 11:13:18 +0100
X-Gmail-Original-Message-ID: <CAD++jLkxk0cTL=v2t7jCQ8j6WT29z7wU2z5d3+xCc_nNhWxuHQ@mail.gmail.com>
X-Gm-Features: Aa3M54pPciAoY3AYNHP620wLRc2uMDQSvXtuKeZsEJ3or3RoPe9mhEAWnTmQ7z8
Message-ID: <CAD++jLkxk0cTL=v2t7jCQ8j6WT29z7wU2z5d3+xCc_nNhWxuHQ@mail.gmail.com>
Subject: Re: [PATCH net-next v10 00/14] net: ethernet: cortina: Fix Gemini RX
 buffer management
To: Willem de Bruijn <willemb@google.com>
Cc: Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Willem,

On Fri, Dec 11, 2026 at 10:57=E2=80=AFPM Willem de Bruijn <willemb@google.c=
om> wrote:

> > Six Sashiko Medium findings remain unaddressed at Patch
> > 14/14: in Patch 2/14 Gemini uses external mdio-gpio (not built-in MDIO)=
,
> > so please bound -EPROBE_DEFER to reach irq_only and defer
> > register_netdevice() until both ports publish; in Patch 7/14 are the
> > four issues (slot exhaustion logging/handling, GFP_KERNEL fill on open,
> > kvzalloc_objs for freeq_pages, and skipping full SWFQ teardown on
> > unchanged open) resolved by Patches 8-14?
>
> The four issues seem to be present still at 14.
>
> A bit more concrete, to consider (may be wrong):
>
> Switch freeq_pages to kvzalloc_objs()/kvfree(), pass GFP_KERNEL for
> geth_setup_freeq() fills, avoid gratuitous full SWFQ teardown/rebuild on
> unchanged open (or verify DMA quiescence), and address/log slot-pool
> exhaustion.

OK point, I have tried my best to rework this in v11, sorry for not
responding to this mail when sending it out.

The -EPROBE_DEFER business should be solved at least,
let's see what Sashiko feels about this.

Yours,
Linus Walleij
