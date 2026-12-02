Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229615;
	b=SxFg2zy0rea/DPjdCr49aNynlqwCYYQv/nRT4B15XBR2/IfWQbqPxJ3V9M/3IuXrgUgx
	 6iTRlHPAZAqWadaSMvPdPoyTjs1Ufz/R8DuI465p95zHtCYOss9WCnMUbbD2rq63GbvQd
	 A+rMAdAXNCcJBF4xH7nb2IgtTUrlv9MNK+7AIYHTKPVRXAz7pcyxB/MMTwt0SFrMXCel7
	 QlvdTfKpnluJWeuzU4Rc3B3v2UnutlVyipf7GOoGKXzfpp4tF75Z4vbEUARpm6qHkP1i5
	 BikT3AdS4HUHhF3y8/PvuX/O/fyMtoicgY4byRDquG2PP2E8fjVqHMr1I1jA2UWBaxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229615;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dNbdVyMnpT4PZxrEEsXNznPKC7rXefIwVWCnrpjo7Co=;
	b=KTyAhg2H9zkG5exr0Ad2fP2WMAq3vdk1HG4Cj9magVCJDsqzFHpW4X1EOvEL3fnl7Rgp
	 tikMDjUjqIJ+Hj2/wQ+OaGbQLFPs0Mke8YDRrh6D19lDE6wQuBdVNPowHpIzWlwrq/fPc
	 Ts/IfIuqEfCQJEYRjrqst+gHMASe9UOgpJBvHCkiG0HJs1sf8GWNx1gYlOw5y40i9PHnJ
	 7znCf9N9ra/QCdogw6lNx2MBju1p84BRJ8VzXqXtcH69iBLELsxIwcjEqPiw//pzpSti+
	 24aN8ELOQp/nWn2eQlT+KPnJU/fXwmz/QjdAq8FIx3NMwps4ZYKk5CQmQJHpQ5ATKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF+ElF8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A80606A32F
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF+ElF8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B611F0092F;
	Wed,  2 Dec 2026 16:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229615;
	bh=dNbdVyMnpT4PZxrEEsXNznPKC7rXefIwVWCnrpjo7Co=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oF+ElF8r3MSTeuCtYUiTvx7QsDP5lajkQO3FM3G8CxB1yJQNaKuOJJb1pmuoZeh1A
	 UBiSjde2aNXQjzeOJo45HxmrKlwwzeCIbWETh2lFlYlWaiZogBm4IFMZYWJhQKQ6bj
	 c0X9FKvpOcOaMxiosFiTj/nd5rbAdaHBLfwczFCe+0GVWaj2c0M/dCt3qMvJ6NhwY9
	 dAsiv9+XzCw7MWwVZZKJJtbuOxsKccszgjO8WrY2bc1VcmNB9S0x3GtqspXZai/8f8
	 j4hXG9Ufbl2+4Q3lpqRlOFqDCo9yHnE+3WL64Zqygj41YpzHftXdJSTG1smKUp5jxO
	 W/ZGbh8bpEShw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB7E63808236;
	Wed,  2 Dec 2026 16:40:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH iproute2-next 00/10] fix shadowed variable warnings
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179622961349.2048714.3904959372413915215.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 16:40:13 +0000
References: <20261130184752.545119-1-stephen@networkplumber.org>
In-Reply-To: <20261130184752.545119-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This series was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Mon, 30 Nov 2026 10:47:01 -0800 you wrote:
> Shadowed variables cause bugs. Fix the ones already in the tree, then
> turn on -Wshadow so new ones don't get in.
> 
> Stephen Hemminger (10):
>   xfrm: rename shadowed SA direction local
>   ip address: rename the shadowed parameter of ipaddr_reset_filter()
>   lib: rename parameters that shadow globals
>   xfrm: rename local netlink handles that shadow the global rth
>   tc: rename and drop shadowing locals
>   ip: rename and drop shadowing locals
>   ifstat: rename shadowing local
>   bridge, devlink, rdma: rename shadowing locals
>   ss: fix shadowed variable warnings
>   Makefile: enable shadowed variable warnings
> 
> [...]

Here is the summary with links:
  - [iproute2-next,01/10] xfrm: rename shadowed SA direction local
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=b71517b9fbd1
  - [iproute2-next,02/10] ip address: rename the shadowed parameter of ipaddr_reset_filter()
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=0591210f1188
  - [iproute2-next,03/10] lib: rename parameters that shadow globals
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=132fad2e121f
  - [iproute2-next,04/10] xfrm: rename local netlink handles that shadow the global rth
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=16acf5a03a9a
  - [iproute2-next,05/10] tc: rename and drop shadowing locals
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=54be381f73e6
  - [iproute2-next,06/10] ip: rename and drop shadowing locals
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=c188a75a59b8
  - [iproute2-next,07/10] ifstat: rename shadowing local
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=3df7c4f317f1
  - [iproute2-next,08/10] bridge, devlink, rdma: rename shadowing locals
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=0044b54dac02
  - [iproute2-next,09/10] ss: fix shadowed variable warnings
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=d01e6a772ad2
  - [iproute2-next,10/10] Makefile: enable shadowed variable warnings
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=a1518840a86c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


