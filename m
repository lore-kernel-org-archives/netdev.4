Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531191;
	b=fsu6c+blBfIun8myEowszy46GgVH0h909XykFY75urK+83jvgB9q07YMznDnzUBDp5n7
	 mCBod0LLsDcDQZp5kHKyFKOWeuUX+WqCSOm/HZryYRD+hvI2t01Ki891ENk72wYeN/P0A
	 jo2GK8qKfffhbTHqPb7fgRdCrHGYtmlOGvS6xjdorJEGndBMOfdC60AudnyRfJycklavM
	 E8BCyYGi+9iY3VHC0ot2hQDjulqy4k2bL6YTrzFEp2JLGHMwmkF+E61nP2IPJP83zlGfM
	 o74oiDQiTeW1Ht7ba8VQN2hzfzbf8tnzd5mL/9F7cL7HqyKbRUkOpbPnrC5Ew06CKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531191;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RDVlMEJoixqNqVaZCesc2/01NEvjy9tP6xAE/4122vU=;
	b=qSnvakBYVcARRh4NtyB4KtPfgzI5zUpR5mPy4MIvOF8NXIj69RFa2+B8Tl89TQ8XJqHB
	 Mq3QqTSVtjXg5FanCyd1AYdCLaltcGiaXjMwYzTpdyVTtPD1eazIBE+518oCDch6CMw0V
	 jORgsr0Qq9PaHaW7999/n77Dtb22OxvG54zRTwbcQXpvHnJ/t6A/PjNZPFGzDPLQmrK83
	 A4xtqWwS8fyg5YfOecUHHi/pfNA+dMPlo75/jIuhBou2B9jEvjdsleLRkyeqW0L6zN0pB
	 B3XgbWjT/LB3ftbWegeGgG4rKCvYBwvXCti9WKok7mudHpxWCtKHOAG4V6sWW017z6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Owfv2Fdj;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC82A606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC82A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Owfv2Fdj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798531186; x=1798790386;
	bh=RDVlMEJoixqNqVaZCesc2/01NEvjy9tP6xAE/4122vU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Owfv2FdjSsl41qvliPWgTng/PnQXJinkpubemY6CR6i0Eh+WAdJFR6v1+empdWx3V
	 uBcP9a0+hjpv3qUiZPN/XG52UhkGRHb1UKClLwrEoblrTUqWKcdh+sFHcduBJqSzso
	 foqGjGboK2re5MUl17bsvu67w54/t2+zuao5uxo3AOAZbLkT2oO/IzgYiqWWXoV4p7
	 CA+g+8v/aqh26sVRcjCOFaFb+5iuadz8LURoGr/En56SKX+DTEWfJSr6ihzV7mZB+1
	 BJNjbABrhKP3KzwCcIkshJhXEgmWV7+zhnbkp79NXWK39TORapkvuvH/lCPZbt4WmM
	 oZp4uuSHwGn9g==
Date: Tue, 29 Dec 2026 07:59:39 +0000
To: netdev-bot+sashiko@kernel.org
From: miaomingc <miaomingc@proton.me>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org, dsahern@gmail.com, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/2] selftests: net: check IPv6 prefix route selection in fib_tests.sh
Message-ID: <ZyZplQ5NH-CYnkG7UcbJST8wXcbOVLYtROo8gSRmHCrmZE2aoz0BoCd0z_i33cMf6md68UP772arteW7f0uvA4rQEvMKeX2YP-Mm4O1ZyEM=@proton.me>
In-Reply-To: <179779046085.3147.16562281594383690975@kernel.org>
References: <20261217-fix-ipv6-prefix-route-type-v1-2-069e2edcc502@proton.me> <179779046085.3147.16562281594383690975@kernel.org>
Feedback-ID: 194061664:user:proton
X-Pm-Message-ID: 6134a14193d92a3f48be5e9e7750c1dec1301233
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

> Can this check run before the kernel has installed the local route?

Yes, I overlooked that the local route is installed asynchronously
even with IFA_F_NODAD set.

I'll use busywait() and log_test() for the route checks in v2,
as suggested by Ido, and limit set -e to the setup commands.

Thanks,
MiaoMing
