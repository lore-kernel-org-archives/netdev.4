Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702512;
	b=geGHKxWwmUktob3J08DJtgGm4KxdKqVWUfc33j/WzDw/gYNFgBKseKwZCox5E1d/ObMM
	 vBEKlpgz3I8u+qaifdwvKW6KdldbFpc0fti/MLipc+I/QbEt1b+pG755WfdUD5SaJbbeL
	 mWXnhxtVc0vh0w0DSmwmEA+XilPCOZrYN+tj6wJ1Vlwh3bfmfvjezJVBsckyIN7L9qV0i
	 JMXvelYs0+G0P+f1BKGl01wKDfh76lOwxHovmPIw9xeD7I1WPj2hOhPHl2qg8FW2xYkyP
	 PcIW8muDcAFKHQSEZoNwR6+FYMt0ooqxKDqAEkFfRsyRmF9QPJrLQwZJ/iout1V0QTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702512;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1532OIONyfD9v2jJeqKxsQBcntarIQ0eBUYWW060uow=;
	b=r3UyECcK4Wk6LucV0PRzPRk9P4lzT735rnGCV9M1vxivBzAlXFRL1jsUK7C8GKjxessY
	 9PTkQi09ooOyVMxHx2YpRumJpqgrclTXnmC8e8L4G8olADWIX3L2iZ1soTyUn4P3TtaQv
	 Nnlrw7TjmChexZ7EMETS6RioQLmcO7G6UwBrKv4s+PR4l4Iqp0gDV2XEN6atJMgqs/i4L
	 iZrf2RRzH21ZBx1IpGJaTU3AW9H7al7w32nhrAnSWJKfiyUaWyyb9ovU1EJ7zY0jbo9O4
	 II9qiL/3D3kur4ntToTDXi1OES7upto5aRSW4sWp2T5p63gmen6sLgiCqV4vwIMOrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzjFfsy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2615606A33A
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzjFfsy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3061F000DA
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702512;
	bh=1532OIONyfD9v2jJeqKxsQBcntarIQ0eBUYWW060uow=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SzjFfsy5yHy+vMrSRlWfwY1NNMiwvQXKdRycnGGvFqxub1FF/y2V3i4/qyJ95GTzN
	 0F3Q3QrdpZGCRUQ/kioJQPazCj3B3tJeuJ7NfIu16nvpi3YXyLiFO6uUwYPOQEV3ar
	 ww2UIx+5TtV3lCVj6P6n8heyK/0g3TF6RTou1BNtxj4lous+w1fUVu40yeBJ0MH8h4
	 s8c/MMWkGN5tO0FXfOy8kfBYz3DlJBCpFnX1//zg49/yCYBjpCcb9nKfmrDykujDP9
	 2clFn7Lg2nZrbEuWESUm5hrorCESURR1yIihg/9lQ1vsQ+lZjcXCVRqwz2pV8P68v2
	 TcyLk5p7izdHQ==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3bcc2169730so20080781fa.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:48:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHO6i19AULagQAJDAZwgb8Z90ldyFoGZ7sXZnC5zV0s2utK3sTbG3iQeBsDRrmtslm3Wm4UM+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh7P9kaxRLePrVh+TbTB6e56dUrg3fiWdjYDPi7KPsur1Q4Lnc
	rDVzEpAw/tvZpU/ZVV3Tdteg3fu7q7fxQK7mbSo9ETj9pufzUyTRoPAh3ezkNIOnZbN9oYTxl3d
	Tj6FartOb/BWqcHfomjPRl254DGrcLHc=
X-Received: by 2002:a05:6512:4042:b0:5c5:80b8:cf1d with SMTP id
 2adb3069b0e04-5c580b8d115mr316663e87.37.1797702511313; Sat, 19 Dec 2026
 09:48:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-rtl8366rb-vlan-15plus-fix-v1-1-381fcd7cb924@kernel.org> <179755192017.3147.5145435231037114195@kernel.org>
In-Reply-To: <179755192017.3147.5145435231037114195@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 19 Dec 2026 18:48:18 +0100
X-Gmail-Original-Message-ID: <CAD++jLktEdEeggokQGQMapw7v4BjdPqy810_UY+vRTwUb498BQ@mail.gmail.com>
X-Gm-Features: Aa3M54rh9uBEDVgfsbYZ_ZUAFgmxyf8L7vZkXrYgk-sp5x3zM4j-rW5hObTr3JA
Message-ID: <CAD++jLktEdEeggokQGQMapw7v4BjdPqy810_UY+vRTwUb498BQ@mail.gmail.com>
Subject: Re: [PATCH net-next] net: dsa: realtek: rtl8366rb: accept the first
 VID above 15
To: netdev-bot+sashiko@kernel.org
Cc: luizluca@gmail.com, alvin.sipraga@analog.com, andrew@lunn.ch, 
	olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, f.fainelli@gmail.com, idosch@nvidia.com, 
	kurt@linutronix.de, vladimir.oltean@nxp.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sashiko,

On Fri, Dec 18, 2026 at 12:58=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:

> - [Medium] The fix goes only to net-next, but the bug it fixes is in net,
>   mainline and stable.

You are right, but this code has been moved in net-next and will
right now cause merge problems and havoc for no good reason.
This patch only applies on net-next.

Also the merge window is imminent, so the patch will be upstream
soon enough and can be backported for stable from there.

Delaying the merge over this will however move us into the
v7.5 merge window and then it will indeed be net material.

> - [Low] The patch works around rtl8366rb_is_vlan_valid() instead of
>   fixing it, so the driver now has two different VID rules.

This however is a very relevant comment and should probably
not be low since it makes the patch much more elegant,
I will respin, for net-next.

Yours,
Linus Walleij
