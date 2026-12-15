Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302086;
	b=KUUSp6yipyu3mI3A5jG4yiV8RGAk7aErmm116OueJKtw+9km5BwK35P4iXt8Zd9/je3j
	 IvxlrX20ash8jHD2wAufwinM4hLthXgzvV0TnboQQWBZmXyb5ZR0zRNSdA6f6I82vgVc5
	 VmiXPyCxYykeB6KUgapMX5M9NUOyGgfJmn3h8Pb9wMBzk/EXI/dIEYTtq0NQT0+0HDgZn
	 eRRZf7adSqg65uQk5BqpmG0fVE6uGHdNb8NWr42LBi/Nl/076ZS8+SCaMMyBWQgSAHLWq
	 djHKx5DyzfBUFFtZHoYRhGavMI2GSghnj5Zjlrvjq9JD9JoElsWGsw9qu7TvoOuQYCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
	b=a+0R+OBFu32cjMbGGR6K/EUFl7+PIzWhM5cr97dKfFwvDGvHiweOb+CvnBjStEdpn8ss
	 CQs3e22Osu8Xvdajju0xpxTOSGl99llZyi9AXSfEdssHLYG1meK1x0hFD0nQ2MPjzGTG6
	 l0mRrX/DtbVkt/9STFSSo/A0KAH4/u/geD9X+qd624rB5fOqSMyINjFwhKE3Y19W/9bI0
	 cez86vVZjs+mZcr420+d7IEWHd98qjlsaHP7trSuNEbygv70RCQ55kD1UqY4JdrkdG9C1
	 Qie28dtD4SDu4e/H7G5VZ+U2mfh9V7sRZQQl+CJTqoZKJz7khS6jQtBeJaQwkmOw2Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnuX5tZS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428BD606A329
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428BD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnuX5tZS
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso417891fa.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:34:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797302084; cv=none;
        d=google.com; s=arc-20260327;
        b=hd40ABw1FciEo/U4dNZY8TdNKLbjN67KrFysfwGYz4rPVNdGKxV8tnYmmeXssojcw5
         mZichtN2CSB6pZtjgySUQ5GI1yMyzJyUzS8iY7ncm7aGf8tw+J/sU3/yhvED3vP3rKut
         i7MJ+mb9hLQl/6GZKR90/83w1rYUtN2uz4sD12flJnR1bOvUNylSdyj2L4IoerS6K1bt
         tkHWpm6p3Mjs2dgfBiaQ6UrCTgTEDeJFKDm2NUWUl6AZDAldc8ZU5ur5cRu7dkgDFzuy
         /fKBoyR/kXqMLonyDujryK5tVGy4fzuyEaHmzNQ0k3x0N2VDac4yFWZbOdlLraXd81zB
         HeSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        fh=cWcK/Hdd7xK6v+aCO33OZqDQ2lYR/mFPwI8t+ZIKqn0=;
        b=Yjm+HfC+3uR5MTOkTDMRudn/JFaRn6glxzTd+kzyqi6eskac2AruwFo0thur/7jvto
         SjUXzC8LpRu+zRSXStlvfvD5Pwos4c6EV3c01liYpptTZTkebAqFUeIA/4gPmLARlEBA
         ELlbryBalU355oGZdy6EjnhsmYl4LD15R3VgPnR5GIVIOzG95vnr8m1AhGop4rWOmR12
         s33ey550UwkouaBtNnzXX/EhyDvCTc0+fIdWf2/gTj2Fo/mRl+B0oNlUzFEjYrKlNxNl
         bKHqDpsKpAJQsTz/kR9AOVYpGa9wb5gHlQo+Ojikb2TNOOU4pHct3SMDRdd4K++X7xt+
         el1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302084; x=1797906884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        b=HnuX5tZSPyseg41Lxi9mtD80oOp6PaJLTPN0RE0Yq8oWDdENlr3WaQikMRxwDzyfhU
         l82U5n3g7qKUX69lZP6SDsa/97F22whFL/aFr5RxoPI/ltE9XoiE2dvgA8tytVfU3rvl
         3QqdMeZjro7MlMm7KDsBV30N+4qbbJkb3/o+vyMUqa9XJnlFPamAwrG6jjAbHQErOLcX
         JFBPyCI3cunyjCQ5s58URNTdh8CjBFoauVdWsetu0OmT8lfSoMx3aEhEydFChPh+As2r
         hYiKmUh6KKyxGM5BlnH2ofVEH/5F1kjMTwdsM8PauZ7z5svgdF2LMc+pweUNjg34L7pX
         b3OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302084; x=1797906884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10uKqiGb16mZNr8mEMJ3jEZLC8cVOYahVEz8mnbU7iE=;
        b=H5VX/kZPv+x8dgEbyJ+r+IoORg5PL104lRzzqtesqF7sS24AFHbwgl5pczbs9HYu2v
         hgx2wzey2UPEotO4pzdWmjbi7AIf6Q2tKvWpYANubULH1crriqjonPULryWSLryTMVhx
         7kFenf50SW964LrrVCww/z9WznqdFFfxHxcMCZpeMthyLeNOZ5RxVviAHx/dtv/qh7eP
         QvBf9jTP8q03eUi57y5LfhB43UDmhlmOA5ulPFfgFIxxQwFhvTZULSQUB7AisYmwM1t5
         JXwsUvBw0bgQ3P1IqIXbksOQQIDPbmutRvuoEzEseEa2ayf1CwU5MKldpmxlrsc+7DMD
         kxsg==
X-Forwarded-Encrypted: i=1; AL+hErEuESnPgnrFFarLx5hjLtH6zlcOhg76QY6JmeRSSRM5wGY+K0PGOt0Q65krBnErILpJgarAsHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+duqJUWOGlZX2j3dj3OlkUWq0UpqET1Sjl66vir2MGvlmYvIH
	qIULcpFC1lUwPxA2eh26NUb37ucF+KV371OfF0V6n210AJp/DJif2iFHh5OO2f2vvUd6+kDE/W6
	lz9+GfewnjEECVMeUtTqGQCBc0EXyWO0=
X-Gm-Gg: AZFdTZeKxZ3VwHNUQY5Weg6OAM9lxuPA1aXV0NFRCc1U36lwvtcVWOQp7wQPae/FFwT
	xYFtycDYDQzVQHvXjhFTeWMFa2GVXRpJPujILU7oIB1ogsKvvHOaWR5KQeoyze2TWqHlfwvccr7
	WDy2BcFAKQyhTS1Ur0QkxwRbbECM/nSGCbti/RJgsvgt3YCU99Rr8AmgGAEYkxK6+hdpzWS/WqB
	BHhN0BwDXh7GlIY/5juRar21dZTU142F2brjvDzZlpJUwQsmxLSKwRxZ00lnVBISCZBul+X8lO+
	QZM5eV28bAH3DvdxylV5IwZwH7bjsLKKmx4cH19yKEgMugpI33keMY58F+AhDberIp65JrMVHHI
	cuNNLp67LqwsQRYneVxBkGZ3D3rKYDXnap3GN/3mYwRAYKoYb0rbYtumVyFjIp9YbXfTCxWa+CG
	HSESUEqtXiWRdkkLnfsR2h0nOwRtoIZ+txTlZr4CiIDMuU2D6QDvC4pEmCxEenOytZ4kUz2jYOd
	flV2UbzQubQT4jsAB0gKA9rw/PZyW8G8yTDsDUZ11UA+DlSGCpthK3qqvdy+543spuWkQ9+
X-Received: by 2002:a05:6512:2382:b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c53e903abdmr306930e87.2.1797302084195; Mon, 14 Dec 2026
 18:34:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213001621.353-1-kylesonfon@gmail.com> <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
 <CAH5fLgh4KLsRCXBZmgQbfbuJtStThjVDag3fFyi6oLOProrF3w@mail.gmail.com> <c9a97ce7-3ac4-4674-9323-258bf17bfbf5@lunn.ch>
In-Reply-To: <c9a97ce7-3ac4-4674-9323-258bf17bfbf5@lunn.ch>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 03:34:30 +0100
X-Gm-Features: Aa3M54ojn-WOcZRjBOwfv12F6AK7gpAafjMJygjvPo2Dg3kjU6nlxqW7oycv924
Message-ID: <CANiq72kTWC-NJ1p3_kUZ6j_dau0BLmvrzymHes_NqtKDyHgEng@mail.gmail.com>
Subject: Re: [PATCH net-next] rust: net: phy: mark trivial C wrappers as inline
To: Andrew Lunn <andrew@lunn.ch>
Cc: Alice Ryhl <aliceryhl@google.com>, Kyle Stanfield <kylesonfon@gmail.com>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Miguel Ojeda <ojeda@kernel.org>, netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Trevor Gross <tmgross@umich.edu>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:02=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> From what you are saying, the using compilation unit can see into the
> provider compilation unit, see that the function is inline, and so
> inlines it in the user compilation unit? The linker is not involved.

Yeah, the Rust compiler generates something on the fly (the metadata,
in the form of `.rmeta` files) that you could think of as the
equivalent of "C headers", and some things are kept there (e.g. the
bodies of `#[inline]` functions) so that they can be inlined into
other translation units later on.

Cheers,
Miguel
