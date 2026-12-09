Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812789;
	b=sISg8ME/1zGVMscjjA572iXr5B04W8g3q31y3FEeCVBC96MT6vslYPFgEJmO8R5reDlz
	 +z4E2GYPX89J5+snvA2ioPCAJbnA/j4xYubopjR/cChwMPK2vdznxxMraoEWyp5K/79RH
	 Um5Oavi5y6vaXsvd1n8k8i3IBnebqFhvjnobqZo3BYe37oBMDbE3X9P4qihV7vPAkwZs8
	 q8rgj1Z/MCdRCavqK5ZkCIZvYU20ykgKnCyvRU9glrN0+SPoWH2j8Zxc/sPgSyNJk6sfJ
	 lKHq4hK0y3GnWmylQMFs9ZOdSUI+3Jy/3RJYcfSCKnIgRCDOJIlmgFlqs+j3veitL+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812789;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vST9edc3ltWuYh5/KP7fQb4ovzxB8+iCQjTydUPbQlI=;
	b=CgPK+8KP6BPsBH2U+genHzpje5hEK1KbbKu+PUWu49VHZ708rzHABe48yypcD+OI9egq
	 J+AmFKkz4jbmfnhPZsO/j4mx4HwH1kp7+swuiW7hopygZbW59YFuiWWD8Knc8BlrSTCWj
	 usAAK0ZIGBlfHqEQKq6/hs2TxNklRiYNjM4gHEJZlJvHmR4jKuK5xoeC0R/VrmYxLkM2Z
	 T9mMw6t3H/m4iaooeKfw+tgu/g9/l1JCEOW2e39IzU2ZSxOjnXpy1rv/MvUvqLJr9xGND
	 2AymPG5T2na6HauoxUkG8Nl4vvUod4+sKopSof/MrfnHm3ciwcStPqaXNj8aAVvftuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vzl0Dkxv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DE9606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vzl0Dkxv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908221F0092B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812789;
	bh=vST9edc3ltWuYh5/KP7fQb4ovzxB8+iCQjTydUPbQlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Vzl0Dkxvm8HfJRY4Nq26teR6K6ddD+HToApWepsPyp08rfuiY2D4rbDX0c9cePNdC
	 smd4TojoIJLpQEMq18X7LMfEpFUlzgKG/zBgAnBVPiDhlZI2Edr+/QWn7ekX5AX2OE
	 spxDX797sK3nYtTBgNAfHBc+bZGVyRgMTm0FM787xDE/TQqDxuQj5unC8vLL0dB28S
	 TL8+BznrRNCGhmEJh1e21lx+jtFmB2Dk6kTuBbmeaCBIl6Ouz0PvzNXT4m9MW6bn/H
	 ElWb+v0MYFDJAGZUt7o1XW3sAMbWCtXwu/n0XJNlcnceiFknTOAW8xZ3ao6DW2lJqN
	 C4gXbyr0HFyiA==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso562292e87.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:39:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOg4ygaiV6bPCuEAWjpx+njvP5W9tilAnS74sAwOUMmpFTOE/VGnjU2cVVbcUy855yi2N1ZVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjS7YGpgrj6JjuvxrjHtW4MNL+laibtlTKeruPFuw+yOyde6wC
	actFtpWvELr0tzgn+25s9Zk7iJ1snwjW9utbZDF2PCPPmfimqUrrotPCr1uiRHKlDqvFlfSUmrT
	nu62fqxB1grECd2T40RE56z8Jh+EW9qM=
X-Received: by 2002:a05:6512:3a87:b0:5c1:4e39:cc93 with SMTP id
 2adb3069b0e04-5c3b49f765fmr595713e87.6.1796812788386; Wed, 09 Dec 2026
 02:39:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-gemini-ethernet-fixes-3-v10-4-9edd2057429c@kernel.org> <179679900518.3148.6577043370276737063@kernel.org>
In-Reply-To: <179679900518.3148.6577043370276737063@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 11:39:34 +0100
X-Gmail-Original-Message-ID: <CAD++jL=QJhMUFeWiqeVwB6m+CFyUd4Nt=Q1QHeL=CEnBw45c1g@mail.gmail.com>
X-Gm-Features: Aa3M54pvAk3rMN8rnKNtlUks18wqJzoZMy_TrbWL7tvK-OIoTMuWkGSVNiyKX_w
Message-ID: <CAD++jL=QJhMUFeWiqeVwB6m+CFyUd4Nt=Q1QHeL=CEnBw45c1g@mail.gmail.com>
Subject: Re: [PATCH net-next v10 04/14] net: ethernet: cortina: Normalize free
 queue pointers on rebuild
To: netdev-bot+sashiko@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:50=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wrot=
e:

> - [Medium] The new floor `new_order =3D max_t(unsigned int, new_order,
>   fls(rptr))` in geth_resize_freeq() pins the descriptor order to the=E2=
=80=A6
(...)

> > @@ -1132,6 +1139,10 @@ static int geth_resize_freeq(struct gemini_ether=
net_port *port)
> >       }
> >
> >       new_order =3D min(15, ilog2(new_size - 1) + 1);
> > +     rptr =3D GET_RPTR(geth->base + GLOBAL_SWFQ_RWPTR_REG);
> > +     if (rptr >=3D BIT(15))
> > +             return -EIO;
> > +     new_order =3D max_t(unsigned int, new_order, fls(rptr));
>
> [Severity: Medium]
> With this floor, geth_setup_freeq() still sizes the page allocation from
> the same order:

This is fixed later in the patch series with a separate patch.

Yours,
Linus Walleij
