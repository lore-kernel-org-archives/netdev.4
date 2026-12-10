Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943409;
	b=4IyhzS3JIJw4MtrYJXdS7AJkHJmpAxLgvD85iJSJ9HurxSoMNaOcw8A+7a8rIp72LAHg
	 0gX0sQ+JK0m2HbLLykXBZcGOhySVVSAx9SN8ugxBz1v5HFAcy5w9tjGvibXNgHKrUM1Ex
	 YTsbCMIxsxe090xUeY294X0O8vQ9NZRvsu0GP40M32qfMJ7IcI0nuaoJnVAfOWtidqK0F
	 QflHOh+FtSEY6x/mixNeoaJlx/xB825CXiqTZTng4DfjmFkUIytyo0fJ7RCMXAZjwbQ2l
	 J7qhSGm4LjjItuXEAuQwF6c3ZO1G4znK6VGhs8rUX5mLdLhKSa+93VlOq4zlXAlXP/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943409;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r7w/FQKKB70QqHS+egxYkvHnBL2runldk5tiwcQIQ5s=;
	b=gGU2u8tmjbNMROq2zZl77VX8DH88nd4WrvAMX328o+wRu//CSv7A5+KvgcOBnvdwQ0/a
	 A7TKp/wdj861J4mUol263/eb6jA2Y5YyMqv86tiuLspixNkf0IATSc16ccgJCzfvFHcWa
	 qN9oVcBP5F3vM8xJEk9eFl/kRd4Fy2+CMVKikPQrT+tot63f+ZnePoulyKrixyhb37fKy
	 srFtEnAXY+8mb6cAOerqtaVnF+rgGHd32C1W07RccfE5hNGE1b48QT6gl0cRxYzPeX3l+
	 FQEk7tIvxk32K5i6axRqgB76ikQ6DlmBaCEkBRnlfwfSBW4TT6fGWc01H7WlCbQ2lUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m321qajs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F244606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m321qajs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 194191F00A15
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943409;
	bh=r7w/FQKKB70QqHS+egxYkvHnBL2runldk5tiwcQIQ5s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=m321qajsvq/6IvobxqhkRZcoDq4Oi2a3gvpVSnrMkEsHhyvt9cN1ZImXVKZ9lkAMR
	 oOABlVy5yxtH664eMTFEFAkOh/+1/lR8FcwcRRDat53NQXeyXlPh6fL1aZWAj/RwGm
	 RVc05gXSIKljphglHC7uJ2A9ie9LNtyqYZMDUZOB90oRHSwBZHOoH8myzPC+1FNUTo
	 LnFDGZgdKZbPAvf/8RXhjM7i5OAL8Gx98lop7P3ZfR5A+dfsno29tVhMgaFT0QiPHZ
	 JD1UwHZHqlZOkvifZLkvz11SAScxk+TQRApnwOXGSSgi+wI6NPRdP6OaqtWiJdFsI/
	 2BAznVqC3+HhA==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so264820e87.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:56:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHklpNmyQg2DZVacHBHakVhf+003Mtr9EnuVGqiAPDp8yd/ixnTJfuWAU9pqEUCtwZ0qv+b5+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1U+vC6gUehCQ1cCpBh/LTQQkcQ8hzMmdjDaZAPet46XvBwn0y
	yIQm1RmtuNt3hFD3GcNm8fPPKErhn9Es12s3ulx42W1eB4sPuz17kCpz/Wv9mxrLJdXPuJLV0Ga
	Or8Q/aosM9Fjp7eC9iscWuAzAsF6YFtk=
X-Received: by 2002:a05:6512:118f:b0:5c3:a7a8:7a76 with SMTP id
 2adb3069b0e04-5c505561c5dmr139474e87.39.1796943407880; Thu, 10 Dec 2026
 14:56:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
 <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com> <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
In-Reply-To: <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:56:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=amcRugWKSQBSfSTZ3rvS8Kd+JYjvRx6KRu9_J-r-fVg@mail.gmail.com>
X-Gm-Features: Aa3M54q8FvxWCjE_p2ii0u6O3P7lwHg6er9rMG--BUO4Qly4DAJM76zION6RosE
Message-ID: <CAD++jL=amcRugWKSQBSfSTZ3rvS8Kd+JYjvRx6KRu9_J-r-fVg@mail.gmail.com>
Subject: Re: [PATCH net-next v12 2/3] net: cortina: Add CS7542 CPU network datapath
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: filipp.dunsky@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:01=E2=80=AFPM Philipp Zabel <p.zabel@pengutronix.d=
e> wrote:

> > +config CS7542_ETHERNET
> > +     tristate "Cortina CS7542 network engine"
> > +     depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> > +     depends on RESET_CONTROLLER
>
> What is going on here?

To me that looks like what comes out after a few buildbots have run their
otherworldly randconfigs and reported build errors because
this doesn't compile on UM Linux (which has no IOMEM)
and x86 (which has no OF) etc etc.

Yours,
Linus Walleij
