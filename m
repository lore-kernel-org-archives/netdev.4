Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798598245;
	b=PCnQ/EtZaC1d/DuxK6MLIDagnFnsGKW1n4TUGRYZQTGRPOxzIXmgKNJrQLJtQpi0PowM
	 0gSg0teMsjOaA6ib39gyZo9TbKjQ2NW5sAcrCnV2oiYE11EVX4fj1vAkfzKv9miTMp2QX
	 Ea2aMwmtT5hJxa0ueBpSTTNBk8LGGIakbu/0mfsEKKJ3C2wsP6/xBHfVIGJbQjTk8wgum
	 Wzhq4lQlIgN8XJG1IJG+0PEEmgA5KVl6x6R0/1bGsl8JKTg4Jl+hDFjFQluVO8GCLtdYA
	 8flXFdNUhf7t1rhZvC6YoGB9o+37VWBHHgYjdxsLokSZMuy3sLOlev8K/I5drvxIDlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
	b=2+Q+vVfXVERd9D/mxdKtiYn70ifzLpsTkpSmYSV+QA2Ec941DIN3yNDztKTKxYS6piUi
	 UxuTKEyKgOy8/lx+wQubsnlFKbXxP5GB4P6w/ljOv42uNLnaMTx4Tw8rZmXChoH//tPYe
	 z5aDJCDI6Izu9HPD/2vdTznkOb2qChKRcMdpHz84wHrNiCg1RhqL+U++Jzo/1ICLviUXw
	 YVyIaDv7RFnjcdXBNTlf/H8n+92cq2U7AHrwGHL+OGG/Bz9xPpE0kI9yRMSuVHlwKn+aT
	 +sKTVzR3keqEQRtx78eIy7DsoT9SpzUe1YfjmSndo2FW1zD1s9GrIJdPklGoElSA1Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwitDaZl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B351D606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B351D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwitDaZl
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2028617f8f.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:37:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798598243; cv=none;
        d=google.com; s=arc-20260327;
        b=LSD+cgBuO1zDHteQZSjElV/HBZbspc4P7B9Z53CyJ7TWSzhUj7ZChVFX/O4bWcfui3
         YnPXzFuGva2+NXJB5K5yUOUsErufcjwrfZCmL73aWqvrCk6l4V0w1NhraFfsbecabk+6
         aUJ8gzMcVhNeQCroq5a7j9WsQn7sBX8fMM9msPww1pYvFm60/B4n3MAsnYvOY2w/VHeJ
         aBsVIKpXbb8FtQtMhMgVK95hPrJMkaGmr+FI8DCM6cZLef9R+u/XyliltPSlrea1+j4w
         9EdKg/ueI1rYWQZopH/z9+5TEb6Mb/8ICtJO25A3sdFcQbbQtdikZ8DDu/YcnhFbgkBl
         EYmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        fh=tR2LEjhTVQ8hi10Oxy1fVMNx/9cgPowDtEDhZIzGCFc=;
        b=gIyKFmP4wEDVEWXzgbIInF8nrrLJq1m05S180colpqeHFyBMmtoh7PdbkL3c1Ehedq
         ozGP+sfJ56jfYJ4WqggYU7ciSa0F+x/GG9RRHPuSdWAHfEuC6j52phMyb0vjOOGOeKn8
         9/kDs2UTj37o44B3BDuMCC2dtVCPNuYJCq/X7/6X/QwLdfa/ZEEQneoOkb7uQzuLL4Wx
         RP3lN3b8C63ldhqzss2FxNGjfFkDhwOjttn9M9IVDWidIjzckcVcuNaxecVs3+Zvazts
         fZ6z3PxL3Z10yw+jA3Lj/N6oAMXCkiE1xgQqEAt34C947Tj8M9RxwgqPXu6B11/bXTpd
         peqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598243; x=1799203043; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        b=uwitDaZlnfizxqroGUoKYPftMeJYOZD7uWpJ6PfkEhVt3iPeTqAlBYW/Dc6yjhNewg
         rgvS5djYUIjb7OndFdnUiS8IfUouJHbrGsSSYrSoEb7HVUneMCxCeFunay/A3W8hnpo7
         tvZamoCisgucn+ajPl+d/OXS9V/VlUZIBS+n6nMVxT2bQ8jDmPHAG+AoOW6942eXcQ7Z
         Ck+KKV9Vx18vH9vPtkiU8C0OSTLjMFlELlaEomqT8dRaUoJEz7dLd6JBaXFtlcCWV8db
         VarCIoDL1UigjZ8dRE8IdSPx7NmY2iSDoextZtvAhFS+Xejhnk1Be2YYYsuK2NInXK1V
         Smiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598243; x=1799203043;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        b=pCT3okZx900n/M78DJGOPpSZ7u7MetRJQ6SRtbdgPq60rkc0KnUaVzSghJlniF186L
         4peVIt7WNkEmrByweRQtZp+mFKXRHdK3GhQswm+ZfsUVrTLUqwO29P09YrbPnujwJbU0
         WDkIMgaGr+LXPbZGyLFg4Qkb5qBTzQt1tfX9HFXehJD5Jh2QhlPOfFt6U1lPqU8487ME
         LTaYqMjRrOi3wADoD5f0xTtRziWniaOEMz6qMFz/35Ic/F89DDkrgfqQPw0bJ2yBd0va
         x45y8QIJRzgd+zewn3GG+igLMu9mEN3w8jc9D6kfjEjlYJuwa3XJXuOs3fpzqdIx54DT
         y0Hw==
X-Forwarded-Encrypted: i=1; AL+hErGfBQMbsJ2oQtThkQbfBxYV7+vY502xPjnYoT0PPbOsu8BjP7hxnCGYTxVGERz4TVu31EcO7D8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLlj+U208/4uVMeqOVKNrzzkSSULARNxqjIvdmCsuYx+9nr9WL
	Vbi41M3MYMLR3PSHuPQNQvLD5Dkm2npCAhNn/pJJtZGFgWOy/6L8SZgcIVWXWd9usMtIdj8hGyB
	vPtCSThnVSN5MpcCNPfYiYBkl7mgA9ts=
X-Gm-Gg: AZFdTZdeKY+vgVyCitJeZG5Hv1YuhJbpwiIUYWquhb8pqXQyO7HUfAoIQ9rsF40W9XC
	qj2rDXwPOxqzeJCtB+QuXw/RnCUF0I61Kt/9dUJ65PUgsI6vMRtB2peKTXeorAYEOGdwX68EMhu
	j46OVUUREzZyLvqSG2fNJ7/+bQuT3I4eQVr5iwRI19D/wtyphaFhghwWWKNFWAxbDOyM6eA757o
	d3sdyHZyDWYByTtVRByPd+JdXoC7pdc4PIErLfuIVd1FggtcYaB+co1QevCxBgrTx7TCT8PMyON
	DmmQnwlxDy9Uvm/7UcJkXab1x1Zz9tpp1gIkKHy/hZBjmmue7Ovh+I3J3b6aPE+AHWGWQX3wnRT
	KxOrd2YbsoE94YFGtepn+Ql68AU9alY3Ywsciq+mz9MMajKLPpgfqRubJBfq3VYBpEVCIa7/DYf
	IbskJvTmBjSwLhnZgfquw=
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id
 ffacd0b85a97d-4effe7bd73cmr37883684f8f.28.1798598242894; Tue, 29 Dec 2026
 18:37:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com> <20261228165453.1e4c3a61@kernel.org>
In-Reply-To: <20261228165453.1e4c3a61@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Wed, 30 Dec 2026 10:37:10 +0800
X-Gm-Features: Aa3M54q1Aa9Dg8CW20NQiOWM_FTOSX2xsLxl97PvKL13_KGnepw_BaEPaqrQZPw
Message-ID: <CAGdLfDc0LkayUpfe33QyCfzL2eGb-z7EOMWshXH4hQNxiL8BzA@mail.gmail.com>
Subject: Re: [PATCH] net: phy: qt2025: request firmware before starting the MCU
To: Jakub Kicinski <kuba@kernel.org>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Trevor Gross <tmgross@umich.edu>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jakub,

> Presumably it was running (boot code) already before we started
> try to load the prod FW. Entirely unclear to me what you are fixing
> exactly.

My concern is that the MCU is explicitly released from reset
during probe(), but is not put back into reset if the firmware
request fails.

For example, when the firmware is missing:

    phy_probe()
      -> qt2025::probe()
        -> Assert MCU reset
        -> Configure registers
        -> Release MCU reset
        -> Request firmware (-ENOENT)
      -> phy_device_reset(phydev, 1)
        -> mdio_device_reset()
          -> No reset GPIO or reset controller
          -> Return without resetting the PHY

The TN40xx driver does not appear to provide either reset
resource for the QT2025. Therefore, the PHY core's error path
does not appear to reset the MCU in this configuration.

Moving the firmware request before the first register write
avoids this situation regardless of the initial MCU state.

> and you even CC stable so you apparently think this is a major
> user-impacting bug? Please explain in the commit message.

I haven't verified whether leaving the MCU in this state causes
any user-visible issues. I shouldn't have included the stable
tag without confirming that.

Thanks for your feedback.

Best regards,
Shengqiang
