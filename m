Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491661;
	b=AhuCdxXYKKq+X2leeIZysArkTwcxYVKSU0WHndovsVyNtBcS10/TE3/GeMyKT4rCR9OY
	 8i88qDOUHybv2rGp+XjekV/1wswv9T4zFCR8o3rWM8nNiljTUbbfCYPY9GmQdKf2tOjQK
	 5modIPt+kLHahTelDgtuHwozzbaYLoWx55JZ9H456mVhYs04i0UoI+TSVrqmQiTgQ0P4f
	 X8tmsKwfNv+sr8rw7dydjXFpp7+68GBUtAl4ey0HcYcyslage/wOK0Trxl1uzPnN01F3m
	 Vi7uq5KNkzZCawyJpjO7asXNVtZ3GkoXglTvE5p9KjYd1k34elHX9eQL4EBAhrIKgZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491661;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LPnQk+W4qLG2ZQxAcgp6s2Ie2Jg5J9yx57eIPCCIaX8=;
	b=uBHrCMhnagRT8qg4lUkN/wVnky3WZjWBjQq+yM8G2hC+g2NAW+5vqtmYuq9KeHap5ZBQ
	 ma37izIPa2UAsESu8UcAorc62F7iuN2Owbu5/UKLkT3gEaAwN1nyMh8pQxYILR+DI74Qb
	 KUalJbtxFd9BiX1AINOAlwM/DWMynfI/NMAb/gbjesEVqyOs6Sg/6f6h5+h0gfKGs2Sai
	 0r1yjOFNYXTgXyAMiv4j3gwtOahA0vSCr/XmBTBDnli75UOGqwgdoC+mJKDsjqHm6LkYw
	 m9VZBhWmZnOp8ziDgN9HltXidncKefKvQFpnhPsZba+vxDm+S4zeTmfusBOGOQ4VJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACnGFdsR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EA6606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACnGFdsR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1CE1F000E8
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491661;
	bh=LPnQk+W4qLG2ZQxAcgp6s2Ie2Jg5J9yx57eIPCCIaX8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ACnGFdsRCJqsOgb6BVPHVC7OCO+JN0I8j+yqd9pWiaEwVIBdbdZt2deBuFwT2dhyv
	 MXWdQfnBIcMmdzPx/BC+RgyXQD+2Wac9tSPl3qGIdq/3gxNMhKup0PAebzfyc9OQxZ
	 bhwKQ0aw6MmlA/lNKAiAlO9iPDp+iPvZT/5vETUuBLAnzEWSJJIC+biA86GU03rU8i
	 kw7np6ZwPf4SnGNVjXFvRQvb1DPVqb7N7iHEKURxvKfn2YhvRi2UGie9dfEPYRmTco
	 lH8g8pwZvX1BYWTp4UJ4ebDzYfPqvXBCuUVImIgiYk2996n75bUwzZyaHswiZsN4WD
	 45JTalPtFZiFg==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5c2c93c16so3437976e87.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:01:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSZVwVd+6s46Zykm1mOGtv0jyVhvfCIc7//7Q3SYWImQZc4brwVO8gjlR7OBxMIHZnuriTc5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfWillyPDZ/7OFSY6IKBZD6d8AHDTBdBuY9a1a/h4sqdfQTVIJ
	uwbH9qiay1RA+pr4C5VvrsErMYBbs6gkFgiql7mwyIO2a6xpGOx7XUNSZStWlhgXkdtvbYIUG6I
	sBeOzSpjO9bINirBTIdwP+3Q3NiC8H6A=
X-Received: by 2002:a05:6512:10c4:b0:5c5:6492:e50e with SMTP id
 2adb3069b0e04-5c5a3d2c017mr4983928e87.46.1798491660002; Mon, 28 Dec 2026
 13:01:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-rtl8366rb-vlan-15plus-fix-v3-1-b827cf544aa7@kernel.org>
In-Reply-To: <20261228-rtl8366rb-vlan-15plus-fix-v3-1-b827cf544aa7@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 28 Dec 2026 22:00:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLkH9-fgc4N=cTLEGpFgLoQKXcyX09Oi1wtxGq=PSaXyKA@mail.gmail.com>
X-Gm-Features: Aa3M54q-985XJPPPALwCp86aen17kw3JunEJ-F2ndgIG97R2ak6ayamIn8G6OiA
Message-ID: <CAD++jLkH9-fgc4N=cTLEGpFgLoQKXcyX09Oi1wtxGq=PSaXyKA@mail.gmail.com>
Subject: Re: [PATCH net v3] net: dsa: realtek: rtl8366rb: accept the first VID
 above 15
To: Linus Walleij <linusw@kernel.org>, Luiz Angelo Daros de Luca <luizluca@gmail.com>, 
	=?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Ido Schimmel <idosch@nvidia.com>, 
	Kurt Kanzenbach <kurt@linutronix.de>
Cc: Vladimir Oltean <vladimir.oltean@nxp.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 8:35=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:

> With no VLAN configured since boot, adding VID 100 to a VLAN-filtering
> bridge with vlan_default_pvid=3D0 fails with "VLAN ID not valid". Adding =
VID
> 2 first allows VID 100 to be added afterwards.
>
> The VLAN-add callback validates against the 16-entry member-table limit
> while vlan4k_enabled is false, before enabling the 4K lookup table. Membe=
r
> configuration indexes are not the limit on the VID accepted by the lookup
> table that the callback is about to enable.
>
> Make rtl8366rb_is_vlan_valid() validate against the full 4096-entry VID
> range regardless of whether 4K lookup is enabled. The sixteen member
> configuration slots limit table indexes, not the VIDs stored in them.
> Use this common rule in VLAN addition and the VLAN/PVID setters, and
> remove the now-unused private-data argument. Out-of-range values are
> still rejected before changing hardware.
>
> Verified on DIR-685 hardware.
>
> Fixes: b7a9e0da2d1c ("net: switchdev: remove vid_begin -> vid_end range f=
rom VLAN objects")
> Signed-off-by: Linus Walleij <linusw@kernel.org>

I missed review comments and tags on v2, sorry. I will
look over it and resend tomorrow.

Yours,
Linus Walleij
