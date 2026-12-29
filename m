Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532383;
	b=sdgVB67X/qKxbN0sxgvF2QYip4kMx+71QlnaN2jpXflPAwKqjxt5/Sv+DH69FUWuO3nj
	 nJEThoIABM/3G8JhZtbhzqdP6hmeeS9jSIPF9hhcddxLGptprYr+XwMjM7hMUSb++CrRd
	 xDi7Dn08dfeboWOMIJbFFMh4FMxQsiuhEraGwQpFJrIkM5gELqBCGNsCP/Ode1SqFylGV
	 jEEE5S8djMIu35RnsaEn8TlkrcP9HW4OybG1BoLIhIYkVTY3c/YHgoHpQNv2NlffJJLUW
	 wYaJMKIUDORKrtiTKMZQChiBbWgyuCW0DHDYjGXHcx8yGeOHOs6HjdHHcex0IHvKWFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532383;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eHPmzd5wk/gWAjfdiC2RlxNqEMegXw6RW5dJ802BiYA=;
	b=HokZwNlIgoZSy3P08M9A7GyFWMevv9nKT064ozB+CCdq6HKWKv7FLIavhwjKY5yreBkJ
	 +W5NpC5rQtkyEL+SBWgenJ8Uglbu25lf7NcXS8712C6Y1MnwaPqqL+iSp1cnuvujkzF5e
	 bRlMLWNimctwmdrPZ5rBfrf3Md3/DP8ohRNP2MzHJtUKuByg8G8zZ2Ab/wWqUQW79mNET
	 OEaE50ijbPq50dKjVH+nf3n9sG9yKPZTZiy4GkoguTOoATNAql+7Z3QuSj7Vxqbf5F448
	 MW/2fzpJ7cWLuDd72rLqPoK0ZuRt7iN2TRjkoBSkcPdOpPGosUJ7fW9ZYObsDfUu6OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ztts4wllcjecvi6kroaw6uy3la.protonmail2 header.b=JhohA8VE;
	arc=none smtp.remote-ip=79.135.106.104
Received: from mail-106104.protonmail.ch (mail-106104.protonmail.ch [79.135.106.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A3F606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A3F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ztts4wllcjecvi6kroaw6uy3la.protonmail2 header.b=JhohA8VE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=ztts4wllcjecvi6kroaw6uy3la.protonmail2; t=1798532380;
	x=1798791580; bh=eHPmzd5wk/gWAjfdiC2RlxNqEMegXw6RW5dJ802BiYA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JhohA8VEW0oaBejiAcKnJajMkGxOnMNvENduBDzTynTXg4q670ydDi3gUvmwFMBHt
	 OF2US4rZ3XiGv5Z0d8YUeu1RfeduqxeNPpzN4RPqI6veb/3+mzjwBxGuq8I00XaD4u
	 KVafalY3wMtcqFKRv/1o4D7Uwq//l9YyFJa6LlkH+vivcTSzU8FrBYDHzf10GyrFgX
	 x+Bw++3i7AoIHrpXNVi07JLZGFK0D3rkh2yBZZF1ZtpQ9JUjh0IUr6HjEh3oTwCHOu
	 j5UN0tfxkuCo3ecD9kunooPMr6y1u3C2UiH6kHhaqH+nja2HmyZrxazI9AJWi4poXG
	 wSxXOssRLbVfw==
Date: Tue, 29 Dec 2026 08:19:35 +0000
To: Ido Schimmel <idosch@nvidia.com>
From: miaomingc <miaomingc@proton.me>
Cc: David Ahern <dsahern@kernel.org>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, David Ahern <dsahern@gmail.com>, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/2] selftests: net: check IPv6 prefix route selection in fib_tests.sh
Message-ID: <ZWwUu-VwsDYCQBBnXusUfnO7DyI2Yut1vBi5FCkPUrahrzWAjuiAkU2XDAd7Ohx-vZF0JZNI_dA_P9u8pdYVRl7xC-CW8EerEguEIySgj34=@proton.me>
In-Reply-To: <20261224165602.GB2673981@shredder>
References: <20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502@proton.me> <20261217-fix-ipv6-prefix-route-type-v1-2-069e2edcc502@proton.me> <20261224165602.GB2673981@shredder>
Feedback-ID: 194061664:user:proton
X-Pm-Message-ID: 7f12140c7844c4da7986908837429991ab5aeee5
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> Given we're only going to test with VRF, fold this function into
> ipv6_prefix_route_test().

Makes sense. I'll drop the non-VRF case and fold the helper into
ipv6_prefix_route_test().

> 'set -e / set +e' should only cover the setup commands.

Agreed. I'll use busywait() and log_test() for the route checks
and limit set -e to the setup commands.

I've also replied to the Sashiko review separately.

Thanks for the review!

MiaoMing
