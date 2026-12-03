Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286272;
	b=14QVQ2CgXgFJs6GKQtkvuc1lxAqxLiZ51ZFgbKvP0236528caDa3JdNcVyqG1mLYU053
	 Zq4WVG5ommXcoZFIvPJl1pl9sFkPtgKtZN/8Mpaa82UFA3SbKEb/UBgMRqB+j1g9R4Ruh
	 kO7EbYNVvPlAXHnxyHcuVdDYspYlq9oqXdjhCfF4y0LlM5QvtauWo321/V6eTINbP2H7w
	 LoBVxdnPsq5x3vo5+AvSpE7Tew554MfVaavLBGxYfVuJ8bgVPZ0/sl3LXsp6YI6hFayYy
	 unijPiuhEbz/wgLkEs4OlWZtS9gMg8mWV/qCIvpSUHUS5S5ADRdPwwY+v7/z1JpVzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286272;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8lctGH7PPy3HqPTQLhJ0u2I8hP+cUrj6LNcl6S9mcEs=;
	b=EKyzVXrv/w1MJDmXbSukD0mjVRZ3gYaogy4A8ctyYN73UIWhGRhOuAwHrq70etUZ6I62
	 jrDGzFGmnDof/NDXwf8mBfHSZqnHaWG3/R01JkBaSjABcqMoNHBxtCPyVbGsdu01w8+2F
	 sI4csUApJL2rG+2FAhCS6Biied6/e2hF7TBD27BNvT22eHj4KK48KlNynCG6eGt6hHvXG
	 7g/+hJINkZsLKxFYyKBtRfuskexjTb8ik50nNA3D6e0cXnzZVyH12udXBZ8PvB77w3cA/
	 JileReJKYpBAm8u8ZrKXW8JbVaPVxkXGq0/v03Y2idUFt0eIgvoGKWFIU401x6OZ+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXzS2vSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944F2606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXzS2vSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F37B1F00924
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286272;
	bh=8lctGH7PPy3HqPTQLhJ0u2I8hP+cUrj6LNcl6S9mcEs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OXzS2vSD6Dp5xVNBadYEGOfjiScAsLVimMGGqQHn0hM1xLz28101bLI+BjVdGItbs
	 iqM9ALaA50AXF/Exvd4CT3e4pEQ5PQmLx1w1q16B0LK1yDGnkcEc4xvJwaGIxIdMzI
	 q0uVabgGWLbi6d2uF2HRC9TDXrKRduzrSFj+OYHomuNxkWN2VwMTN8fvONEOyAX7r7
	 tGiOSeTis5Vxt2LJGpogcOFhUgyVhmto3LnzBDjK4DR2SP9uB0C3DWnYXENeuFWUy1
	 ybQPoeiCPx2KvxgMaII6lzCorovw1Nod+E3jeJZs8x41tGqaW+OIclcyqVnLurLp10
	 Y3RuwS+J8Au2Q==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3683680edso2187034e87.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 00:24:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFh72y8bKcuMqiHwbdPELEnxDfMfPWbp4dTov+bsoC2gXxzsa1XbE78u7d/OwFG0TbFtQlIVX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uloBhtrIT9qp0xSooOij/NXwTg+t3nxiNzw3kdzssgRqT197H
	kwDqoFDX6EYU9jFgu0g+ilKiE8Syn4LMA6CP8kdAwgWIxYE8KkbeuXr5z2Dvm/Jhf9w6T/ohHGp
	bShLkdRQFIxuwBjX3m3fFuBtnsSTJ17g=
X-Received: by 2002:a05:6512:318e:b0:5c1:5a83:4285 with SMTP id
 2adb3069b0e04-5c1bc89ad5emr14517579e87.60.1796286270843; Thu, 03 Dec 2026
 00:24:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com>
 <7252b836-e375-4550-90c9-b0e3ab7fbb6d@lunn.ch> <179564372798.5.10006827612276789857@gmail.com>
In-Reply-To: <179564372798.5.10006827612276789857@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:24:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=DtpyBEo0JZB7ki1xfDCHK8LAfxB7ECPQLT08Nv7zU+w@mail.gmail.com>
X-Gm-Features: Aa3M54orIWFII6VmMC299NYBuxryT_0POzcFa7CxXRYWmHPZBhQLoHy6ypn0AQ8
Message-ID: <CAD++jL=DtpyBEo0JZB7ki1xfDCHK8LAfxB7ECPQLT08Nv7zU+w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 0/7] net: cortina: CS7542 wired IPv4 hardware
 flowtable offload
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King <linux@armlinux.org.uk>, 
	Christian Marangi <ansuelsmth@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 10:55=E2=80=AFPM Fil Dunsky <filipp.dunsky@gmail.co=
m> wrote:

> The proposed CS7542 Ethernet driver exposes two full Ethernet netdevs,
> eth1 and eth0, despite sharing the DMA engine. Those are the conduits
> for the external QCA8337.

The existing gemini driver has the same characteristics so this is an
indication that the two hardwares are actually somewhat related,
it also has the same characteristic of building up descriptors in
memory.

Yours,
Linus Walleij
