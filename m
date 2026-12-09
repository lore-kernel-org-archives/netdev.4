Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836311;
	b=0VFQbm4XikWw5v3YehSI8jYweDVXQ8+bC4pdRdq86xYlvCkqRra9pWKiNYb9Y+A3HbJ+
	 1f7jChPwJJosksIdRjeeXNh7WxUFCHyxzRsYGl6LgUKZHUTUQylrxk0rjb1yz2sZbPiM/
	 g9bdPuStjItmzMMG/0oUM0Xl1qztBU8+lGp0hC6bbLruPL4SVQBY/drQ2grGX90flDgi3
	 s4x28I1MFAx4YAhX3+6kPrZ18t4qTAz5j9Q/Vh+wcp7gyFp8ylUawpPKAn8I6sSZic0EZ
	 85z6uqDjuzuUSbFxQlcgBG/aCRat9E9JRc3/8g5x7ZL6S0ljchtgqou8qd65U8DTuqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836311;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ECSFEzWuDrBiNsL4JLKZfdM0e9errRNJZlle+iBf/gI=;
	b=VUay2kb66AWgnRGA9aTxCgWGy8oc5WM2I/aTaP6RFy9Af1q3ZrBH0tsFWsf7eOK3mknr
	 Fixq6OgwIuokd0mYOFm9wGx5AGBzuVtG+FQCWUbikSHuJEIta243S9W27L3FPg84Rjojs
	 QiufmN5NOdSD/9p/ZkhaCZI13TTiAPwKX61p/yScMkdqGRAa/VqRl8+aVwa4E+u/y4YvV
	 NtpeCuGUh+l0fqd9IaMJ6YSGOwrTgMsnEyqst6+2BD9LxzKucR7HADLBWTQqeg1EeTSfn
	 fdgz7wZ+tIg4huGLnny1aOfZHWU5Ffr4INCAwPqGSKnCEU+0EGni8WFt07ry+a8clRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mOuzo/or";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D4C606A681
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOuzo/or
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 726421F00A1B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836311;
	bh=ECSFEzWuDrBiNsL4JLKZfdM0e9errRNJZlle+iBf/gI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mOuzo/oruC/bT6vB63QtHp7yix5/wQeqYxtvojXHCrY5fPQEG501vMFqrBHsI/elE
	 Ipa/tAE9QlOJxuSi6flEHJMuxGDc42OZEdiJ4TODe6KMruSWlfnGT8Am7/CYRrAvdI
	 wVRQdN/FInZA/+hTlRvQ1iS4LGYOfSa9hMgusg3NycwGWuUxBBGoqAsB5Ljs2CYzu2
	 tF3L6UL5fZuvnhE/mc8dVmBPvXZT9nTw943Agy5Ca1jPmGyWRpQloRn6+z5tQ/gvCC
	 WqxqyPrNbwjfy1u7hjntiHLaAnIveFZwN0CPKF93ri67qP4NBz03pLz0DoLLxcCoaM
	 UUoZjmCu6vpSg==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b00804c30aso454531fa.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 09:11:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHltG2Z6x1wZBMsouVW5bxjfTPjgounNDaW2O8+gfwiF+O9D4hYe8VZUNe6vv5Xc0lTxrlfl4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+M0RmlcLGty51sNJT+5q5Us7puqNfbNUiS/VjK4iujcOTIlqk
	o9lPYfFD1lKXXOvb867pKgSoInO6sqOS4HEQKinJE5eo1btJr4io7AiplwdrI6pAG0liUjmUyI4
	gXSM0GOazF9n51iOqO6aITN6lqXwPczo=
X-Received: by 2002:a05:6512:3e0e:b0:5c3:a0db:76dc with SMTP id
 2adb3069b0e04-5c4218dd0d2mr15560e87.17.1796836310209; Wed, 09 Dec 2026
 09:11:50 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de>
In-Reply-To: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 18:11:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkEwRDTjaTQS9OxFE0QTarWZbw9W2krHZVTEdkxc40ZuQ@mail.gmail.com>
X-Gm-Features: Aa3M54oH5OmsJTulp_O4r9aYUz-UNU_mw_bkqdJXtauvLoXXBrmTJEG7g0Ypsgw
Message-ID: <CAD++jLkEwRDTjaTQS9OxFE0QTarWZbw9W2krHZVTEdkxc40ZuQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 0/2] net: dsa: realtek: rtl8365mb: offload ETS
 strict priority
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Luiz Angelo Daros de Luca <luizluca@gmail.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	=?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:23=E2=80=AFPM Oleksij Rempel <o.rempel@pengutroni=
x.de> wrote:

> This series adds strict priority egress scheduling to the rtl8365mb
> switch ports.

The series:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
