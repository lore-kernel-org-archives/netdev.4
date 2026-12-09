Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812889;
	b=0sSaMBvxN6+jeSi7mhnKLp444am+dSO1AQ/viEDLVsh6Gh3LX+UQg8oI2BelOQ5TdLE2
	 FRrlRY43peCqhwPXR5/nCSpap32M8PWN2ndLAx5UKoyNmt9YjAkuNJrV4TniOzf0w8UqZ
	 7OU9xv12bZqDumCA9DPVG7WVQSYgAdXs1IvVIHG6QUpmI2VyivtNT6HKdcIeXXEQvNw8u
	 XFxJXwtJJX3x+zQzSh9J3qr6ij8QQ3M8Jwiq/Zpr4Sibe+4z48duVVEobQg2Pcl4gpcP9
	 8GZxVJjA5ujvZ/R3TnyAAP0BymXSdqycz6jnyjbjEeQZh0TasPZQ1wCmVFkFUKkp1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812889;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u6Tg5d/6mW6eECZd9DrwO/CXcFEOnMAg1vJ1NqRvhVw=;
	b=HOu1vPl42OQQJ2/TAVtmcBI3Izz7sCxEygrNTnNQEaTQ+0v9tQ9zFVmsyRpQTSWQ9ksp
	 NUrSYlFvJ6+QyplSdSJSDIlD8Hw2N2jQQT4PnIBr05uRKVqkC9xlacooK9OR22ylJb1k4
	 3kOLduOb546XHgtimsTvNCm/AO20J9qePjLt78g6OMY1lU7SNvUS9kMDu3KvydocY5Pdu
	 +0o+7B1cs9puQAqi3+XWpUqUHgI6GMWU6lhy3bJUhRLFEiTamKrQgfmCf7NWlMBdauPjI
	 P+c/L6j+VuaXqwNIY29i7qM3srYJtrSnmb1VAEq/hNb7WZyncJIOJ4H5GfWUdFFTHMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yco0XFqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E367606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yco0XFqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EEC81F00A07
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812889;
	bh=u6Tg5d/6mW6eECZd9DrwO/CXcFEOnMAg1vJ1NqRvhVw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Yco0XFqqUTvXM4vN52OI6nzs7JbZh2HPVeQEM744S8bQUQwp4xmi4mJJFOcAhAbWr
	 oApMP8Qah98qG+xPye4ZcPs6Go40LQj83zUHb42wXAEF8NBb7ZkrqXamkz5O8ChyNJ
	 mI3hzVhqb960QjlkiyZ2nTmpqaHsEiG3Mx2Z66fPC/xs6+7sf3sescxSlJAU8QFRsr
	 bQvJKFm2blMLQy9gbS9LKQ/FjEJ7btjrcAM4Otbg99w4fLNW6k3LAok7Z6DbWGiEcx
	 3UjPL4AJ2vDrFODXqn8EIDJaidz+I1I4PWFUzve1VuR1reN40R+oUHg1Cxx9xSfTVx
	 qATKxXCWa6n1A==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so5721721fa.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:41:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHO1Lh6SqLPgk8rqc/Yf3i/9ASyAYr5TocghNoR3iUvwbOSIr7SJcrvU+k5b7HINUs0sBKbIhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBYjJ8MPCTwsT0GpFJ+eCI+lOGtuNzUt5mvE6W0oocvi9HGVZk
	pt1fFOuKT3TeR+Y8XxNxpuYJQZA/GaPEJEaGZEA9O1kMLzehSBaggBYEbNr8fpqrv8+4DmJi61q
	p+g4edvFqG2MI/eczM680hEpnS/48t/0=
X-Received: by 2002:a05:6512:3d16:b0:5c1:5746:9c3a with SMTP id
 2adb3069b0e04-5c3b4bab522mr520721e87.62.1796812887969; Wed, 09 Dec 2026
 02:41:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-gemini-ethernet-fixes-3-v10-7-9edd2057429c@kernel.org> <179679900785.3148.17603681748506276586@kernel.org>
In-Reply-To: <179679900785.3148.17603681748506276586@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 11:41:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLnDDR4JYeqbK4p1JjZoNUqSiSamzdJzrj=6HE57S9i6GQ@mail.gmail.com>
X-Gm-Features: Aa3M54pweMbWcZOXP1zhoz_6QL-6s6qV3dfdbLu-L-l53m_5ac8GS9POMt-Yts4
Message-ID: <CAD++jLnDDR4JYeqbK4p1JjZoNUqSiSamzdJzrj=6HE57S9i6GQ@mail.gmail.com>
Subject: Re: [PATCH net-next v10 07/14] net: ethernet: cortina: Preserve
 in-flight free queue pages
To: netdev-bot+sashiko@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:50=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wrot=
e:

> - [Medium] Leaked page slots add up with nothing to reclaim them while a
>   port is up, so they can eventually stop free-queue refill for good and=
=E2=80=A6

This is fixed separately later in the patch series.

> - [Medium] geth_resize_freeq() now tears down and rebuilds the shared
>   SWFQ on every open while the peer port is down, even when the geometry=
=E2=80=A6

This is fixed separately later in the patch series.

> - [Medium] net: cortina: geth_setup_freeq() rebuilds freeq with
>   GFP_ATOMIC on open

This is fixed separately later in the patch series.

> - [Medium] net: cortina: high-order kzalloc_objs() for freeq_pages in
>   geth_setup_freeq()

This is fixed separately later in the patch series.

Yours,
Linus Walleij
