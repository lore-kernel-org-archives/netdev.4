Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421816;
	b=adHXgeWgpz1zL5WCUDPnU66Xm9hxv8+NA8EySpQoo43XSIuPkgYffSLl+YKNdaH2iTmj
	 9oHYnCWi3U5BVLT54UOmUob8Lvg9j8Pd0IP+PV1gbxDt1JnGhwqzyiiE5hVxTlIFsTK1T
	 USMlCCglQq+sZr/7GJIpVJivnnX9Sqns16H2AtArn+uZ4K9XslI1iDLs8g3/7CmKSn4qx
	 WCXfysdfAZ83jMYdXBtRsohAJolF0P1aU+teyFtoOCwN5Wg6o0vgGXHcvLiBUMYW1qlFj
	 ZASfIL3d18zY6skVIrfabRxdqYqM+3oyBww74jjXKrBMBIopERRD93aDA8Y/6q5TEIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421816;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7qnO+/hy/A0qqqEekEt1zYElJ9aOd8Jj3g2XIFJAI7E=;
	b=EwvhlvoiZB6sdAqCWyuZx7xMrxRqmr8cp1VEtWMOILjx+XEXUwQXmOePoxR+qpoyMkIY
	 3qEgI2Fx3U5qFza4scymhifi5LyhHoJtq7kIBZMXS+mUemUNGBRde75Q6ZGkdqndXdOwk
	 rUosvZL/mR4vMIQKWUvPDnLwvx1Pfl/g1MJtdzT/iBI6pl7OaXHzSUXi/6HpheSDw3tSM
	 B6dYWFYWuHz3jMV2sYhKWeV9oI5VE3jt2Wt12WpnBMgLokNaNOC6DHd6NJUG48ydRuEa1
	 fyF3Nfad92PWqMm7dbXzfABXr9JjOeOvJrV6KK25rOWKNkVRTVSSV4C6i+p6HUalLqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5xKkjkF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436F4606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5xKkjkF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7881F0156A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421816;
	bh=7qnO+/hy/A0qqqEekEt1zYElJ9aOd8Jj3g2XIFJAI7E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D5xKkjkFW3rKyB6PBL+KYBw9Tf8W69+7HGhrTqn92SPWqsEsc+6B4CymG84omS2ZZ
	 GhWiMPjr5OxCzCUjuYQ0vZyaHuvaqcjhMcQMfiVH1QT4p1kRX00r2gkdjCOhyCnpQn
	 Bw4nA3BomBnvPvkrDODMPzweQ8OVr5oSkg8h0FR3T/TL3BOQsXlXLVnM496kHDhA63
	 smn7aVd7BSp2nTMn62AdnaVPO/7qz8NucFutQJqWtw8Dd6UIl1qGCl323eP+2CvOlP
	 TK8yLbpu6akqDrLZeJmXL0PT/tEuYgW6wTuD1+GfaDdzi40gn0AoqwVFmKx8PT/Rqv
	 +uATLniNoYvkA==
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4af81963f35so1091006b6e.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:50:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHg5w0P/e7U31k4Ev/tm75TpMfrQll+Bn+R0CkmVSxEVVF+cpKOrfCABrI7Y/h9J2Vzu4d1VHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwDAK6NE2lv7hce6+V9LwljKDQKnOFUMtb62bs9vE5hPjoglcr
	iLNWwd8x1nblE5etqCvWxZq/3ByXewQtLQFLGzl3NUp0lRSVl6ROv9EmqmaW6aGmUsGLxt+IMT0
	aYqgq8TIQ5UTN3vYZIDmaA2/jn8+h0mA=
X-Received: by 2002:a05:6808:199c:b0:580:3c18:ff19 with SMTP id
 5614622812f47-581f1e36831mr2356404b6e.24.1797421815503; Wed, 16 Dec 2026
 03:50:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-7-kuniyu@google.com>
In-Reply-To: <20261216072809.1914227-7-kuniyu@google.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 12:50:04 +0100
X-Gmail-Original-Message-ID: <CAL4WiiqdA5qwGxDM8bGe1trfBBUK4Qjcsr1-S0fhig-jtPxToA@mail.gmail.com>
X-Gm-Features: Aa3M54q2GAR-y6Qcjc3AvK3H3K3jwcNIlorwGVLDB-Zvusu3OJq5JLu1Dnc-1h8
Message-ID: <CAL4WiiqdA5qwGxDM8bGe1trfBBUK4Qjcsr1-S0fhig-jtPxToA@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 6/6] selftest: tcp: Add test for reuseport score.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.co=
m> a =C3=A9crit :
>
> This test creates multiple listeners in 3 orders and checks if the
> highest-priority socket processes the connection requests by closing
> one by one.
>
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
>  tools/testing/selftests/net/.gitignore        |   1 +
>  tools/testing/selftests/net/Makefile          |   1 +
>  .../selftests/net/reuseport_priority.c        | 404 ++++++++++++++++++
>  3 files changed, 406 insertions(+)
>  create mode 100644 tools/testing/selftests/net/reuseport_priority.c
>
> diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selft=
ests/net/.gitignore
> index dfba4e133210..d43c137be290 100644
> --- a/tools/testing/selftests/net/.gitignore
> +++ b/tools/testing/selftests/net/.gitignore
> @@ -33,6 +33,7 @@ reuseport_bpf
>  reuseport_bpf_cpu
>  reuseport_bpf_numa
>  reuseport_dualstack
> +reuseport_priority
>  rxtimestamp
>  sctp_hello
>  sctp_ifwdtsn
> diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftes=
ts/net/Makefile
> index 5c9bec88f8cd..bd4bd32d1af4 100644
> --- a/tools/testing/selftests/net/Makefile
> +++ b/tools/testing/selftests/net/Makefile
> @@ -201,6 +201,7 @@ TEST_GEN_PROGS :=3D \
>         reuseport_bpf_cpu \
>         reuseport_bpf_numa \
>         reuseport_dualstack \
> +       reuseport_priority \
>         sk_bind_sendto_listen \
>         sk_connect_zero_addr \
>         sk_so_peek_off \
> diff --git a/tools/testing/selftests/net/reuseport_priority.c b/tools/tes=
ting/selftests/net/reuseport_priority.c
> new file mode 100644
> index 000000000000..5b13ba1bd0f3
> --- /dev/null
> +++ b/tools/testing/selftests/net/reuseport_priority.c
> @@ -0,0 +1,404 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Copyright 2025 Google LLC */

2026 ?
