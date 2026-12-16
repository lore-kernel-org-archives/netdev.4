Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419575;
	b=2bjfu4wkaLIKt0J6+nyW99zs94fiWJfMm27DdednkpiF8xMqW4OmV+rrHgx0GCUAf5EJ
	 ifXrcSoRMuHCKu6jln1wouW34cUsChJVAuSqoGALiv0gXRiNbjrPtAreYbHWiC2cR8rqf
	 ogZqB8/9jH+kJywzzNhAcdqSt/k3YpGbIridnKnYC0+8o7dfUviifHVf/miGcXA9sHLUj
	 O1KJ7beVlsk8mZ8quEc0BzkD4CfQR/PjbFCbNihP/UoG/tovoZE/h6zoJ9kdiyHtYEalo
	 xOkVCCUTW3WQWJ9hLWeXDJG3xWuIcY1E4qPxTcnyQQJdhH7BJ9KvigqiMRzWMX66KQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419575;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nZnh4XqN/q/ghiVO9dSS/Qk6UB7A4zvCUzp/k0BnqPY=;
	b=Jg5DeopVh8ra+i0qnmtX00Uj3QPGFLGXjh5DJrMdGGMAV65793wdsDOwlc0aE8wI87ir
	 cRPb+6LzQWMbOOvvHZ7ekUaGAc6/JX0hTzcbCVQgLNX5l+Qxk8v99Tber/0pWIZvDiBk/
	 0uePFCEcScHH5f+4tCo+OqE5XcKqdt3YSJdbFJuE3b3tiIA2wGMzgw8j9K6r+piAwk1Ak
	 GkXRzH3yt6OjFVDNGOogXb3uw3Lo1mdx9CEq91RIQ83lk7BT2vSF5IF5Aibs6OUJkkJ5w
	 zrHtEB7AkmXbxg8NJul4mhx1nBocH5edgPoOQ7m9wWxj997e/ofaGPIr7vqdjl0GY8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRackebA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D0C606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRackebA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4729E1F01572
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419575;
	bh=nZnh4XqN/q/ghiVO9dSS/Qk6UB7A4zvCUzp/k0BnqPY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DRackebAc6gv6gXNOEX7qWEG8nwO/4DelX8SpjQab+eiA9k9yEvTvhr+rFLDXR53X
	 O8BVR4rRT9AH5EQPz7Fo+BGM4/npRWiXFcvb9/+MWgcfpLbmrHeddyS2+cgNLOF+PR
	 F5joRT8SR7XZlHSz4kSitoPxK5mk4NNWw1oLFkNzEnTI+YhXJELmOdN/GFxI07L6pb
	 yuAXWI6Yb0bqzEvMB8vyZIys//zWwS2hNY8+/a1cLUR3xKwQfZ8JeJFP6EmcVJ/xYz
	 BCoK1e7bS654uJdKRpnolxVQ9MvImemTQ9dOLN39iz+5P5tFeqA7iyWGiUgps112v9
	 JTtw24/ZRN8jw==
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4d7034a99a9so1304706b6e.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:12:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEqim/zgqBfkdIYGpaJnKKczsxFRXYjf4b8FX34uEFC1MXpanNyT0JxVEmne86JUZrhD+YSCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsXLO6xFT7BgUWBKq7rursvCNIk3vp1kzEu3yCmvHHZfeMNrup
	3w645wv6ksss68dUbgZgg1xg+X98yaAheu4TPLMcYU0Toare13YpgdF+evKf7xmK7uabkzcvcNA
	pHumxtlbI1fbOgHQJ9QgxZSV0/5746Lw=
X-Received: by 2002:a05:6808:6616:b0:580:46ff:b881 with SMTP id
 5614622812f47-582425e102dmr1418616b6e.28.1797419574629; Wed, 16 Dec 2026
 03:12:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-5-kuniyu@google.com>
In-Reply-To: <20261216072809.1914227-5-kuniyu@google.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 12:12:43 +0100
X-Gmail-Original-Message-ID: <CAL4WiiqybjJq125h4ier2BvoNNcDmfbuH3FEARXmUm04u-43nQ@mail.gmail.com>
X-Gm-Features: Aa3M54pvPThwBdpzIvcsnHh0Fqx8hoky53qL9FpaHJPLH1-HwkIjrRk46KE86Ac
Message-ID: <CAL4WiiqybjJq125h4ier2BvoNNcDmfbuH3FEARXmUm04u-43nQ@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 4/6] tcp: Define priority for reuseport attributes.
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
> inet_lhash2_lookup() / inet6_lhash2_lookup() calls compute_score()
> to calculate scores for listeners in lhash2 to choose the best one.
>
> However, compute_score() does not define clear priority for each
> attribute.
>
> For example, the score is incremented when address family matches
> or sk->sk_incoming_cpu matches.
>
> The next patch will sort listeners in lhash2 by score in the
> descending order.
>
> Let's define the clear priority for each attribute.

The changelog reads like a refactor, but this changes which listener
is selected.

Before this patch, for an IPv4 packet:

  sk1: AF_INET6 (v4-mapped), bound to a device, cpu mismatch -> score 2
  sk2: AF_INET, no device, sk_incoming_cpu match             -> score 3

sk2 wins. After the patch sk1 wins, since the ifindex bit outranks
both the family and the cpu bits.

I think the new behavior is the right one, but please describe it in
the changelog, since this is user visible.
