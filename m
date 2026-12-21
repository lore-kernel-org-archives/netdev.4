Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869376;
	b=fldFtwQARZgyTWjTI/IKpcpDk0KR+TwWU3FRYp/llNAJlQMqG0VqEWIxsIU0f+UXtRB3
	 vcn+WnwRY6yyr0nzdZfTjfxtrMu0U5ccuBz//4UdkWaL/zioeuNGdjIb9AyUaOIGVLK/W
	 8RuWyJEdvijS3nCOq6/fiOz3aJyQm8GgIfqRGzZlcH7PX1Hw5tNmlNT5kqL8hRXwLV4ic
	 vcJc1JI6GPOuAQ0aiAb50I79a+3u12M2xtyY9Zu1UwXHTuZoB8gE8fAm7GG/eEjVQQmA5
	 Hn+etyG0IkwzaAep6WPQkAdMBtIdtA6T30wCYnS1Co81N1q6ogaxTo0Ae810o5hMVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869376;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pwtOcuVIbO1Z/k/N+CHGSue3XrCK1G2nu7/UcGUqJXw=;
	b=5VZJvf1QFPeOwp1c8MpwsdGzq8LcdZ8yMAeHIeYSABhbCpVP3eZwQfskMdFY8OZbuInF
	 Uhh/Txgf+0L8LUVfaEGRjipq3HyhE/0kOZGbTFsWzIvtyCpf4DY5aDRWAj0Y7SjyqFfX0
	 GodSE28NfWVZjSje+80tLSgcQwxQ89hnH1AAMuwnJaIRnnqnTe9dnsJA+whJiVNY4+7vD
	 YeRd4lYzUUXYsW5YXKD31WD5bBO+9soQVh6Eyphr5MnwnWadLPfHvcdrGu1elDl1dwkNA
	 j1dXeKza0bzjzKGdRvyI/G1fHGXfTDCNbsUFoVebDo+10IB0SvHWM9iOYRT0w9GUgNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDhiQ3pC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201C0606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDhiQ3pC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBD71F000DA
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869375;
	bh=pwtOcuVIbO1Z/k/N+CHGSue3XrCK1G2nu7/UcGUqJXw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nDhiQ3pClaGF4c1brWzi6fjYbVSZ2BEmYBds39GFIYsCEP9hhkIsrGF8uSHDqgDBd
	 rlvk0SqPsgMIkeLviaXoAL/C5SSizDZLhfAjM3rsM16oiXdq4EgLBSGBYROUriY02t
	 9ZqtBtUlJgBRp+GlavhpLYi3isrX8LB1YpQIbgYMSXEikcYPtWnK3hJTtKDlZ0CAFf
	 +Ub9yCiy2XOW2/YiX6p7htV0exqmOgmFexLhtuRcAFqBjg8EU2U8KcLrd1DMpsqaCX
	 Vvqguq9zZ2z5iQ+gNiFkE1xnONrN64BRaofVy5UfH1cvQy9WlSWCSqnT1SIpanwVd0
	 HD1ZP00FOJIRQ==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so3490356e87.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:09:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCJumI/bYS/ZoDw0NaS4NLCFTaHmGeeznOEoRDfqp0BBkPfSO9C9FWepuk1yClFFJYanJKEDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhREjVYWHW1bOqbwXDFpKElCPpf3sToIyoemQNhQAiHd7y+ANh
	L4UvSCxNXMMcOAxnkyJq2ii/4nhGlVlE6I29i/muJmhGjNA8P1zr1+qzmECEnD8UsYx4Fh6T2P2
	Ghcl5C3McVc2RXHT+SsdheDvnBP/psKY=
X-Received: by 2002:a05:6512:3e14:b0:5c5:6579:33ea with SMTP id
 2adb3069b0e04-5c580a58e5emr1789735e87.50.1797869374563; Mon, 21 Dec 2026
 08:09:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org> <20261220083434.6879bcf3@kernel.org>
In-Reply-To: <20261220083434.6879bcf3@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 21 Dec 2026 17:09:19 +0100
X-Gmail-Original-Message-ID: <CAD++jL=ZyRDuRcf4=6exyyJqcK1dtUokz5Uki0WqMGm+BJVarw@mail.gmail.com>
X-Gm-Features: Aa3M54pj4mkvX97iYbuAL2Jf84OrRIsvyHP5EWEwojVy0OUpUYlDM1VnTSIwul4
Message-ID: <CAD++jL=ZyRDuRcf4=6exyyJqcK1dtUokz5Uki0WqMGm+BJVarw@mail.gmail.com>
Subject: Re: [PATCH net-next v12 00/14] net: ethernet: cortina: Fix Gemini RX
 buffer management
To: Jakub Kicinski <kuba@kernel.org>
Cc: Hans Ulli Kroll <ulli.kroll@googlemail.com>, Willem de Bruijn <willemb@google.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Paolo Abeni <pabeni@redhat.com>, =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 5:34=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
> On Thu, 17 Dec 2026 10:39:16 +0100 Linus Walleij wrote:

> > The Gemini ethernet uses a custom software free queue shared by both
> > ports. Its page metadata, DMA mappings and fragment references are not
> > managed consistently as pages move through the free queue and RX queues=
.
>
> As much as I'd love to just apply this and move on - the findings on 7
> looks new and not obvious in the 10 sec that I spent looking at this.
> Since these are fixes feel free to switch to targeting net and you can
> keep posting during the merge window.

It's chill, I know the stress we all feel about the different patches flyin=
g.

I will comb over them in the coming days and see what I can do about the
new warnings.

Thanks Jakub!
Linus Walleij
