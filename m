Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514410;
	b=SnCga2BxPU5cnalpeaaGBvEOALCdgPLaZxXg1uKcWi5VmN5a7Z4xlu/dEYAWpAfMNNGc
	 zyH3VqTkLj9Scmjm0NPSp79snOmVuxtbio7HW/qJhUYh1qnVbeI/1OeHbZksYfyHatum3
	 l8todW0ugFle79kLQYyrzZrG/0hLwOO11OMtNYqbwf1kiJ2YVdLMBNSasJ1Ruz4SYM4VU
	 0LG4wM/MzHoSPxmlrz7WTXalwr8SbcimKs3MzukosjBF4cJmn6AIUwQrSjWbOrdzidrh6
	 RrN/DNTf8mUCrAuvfW0FSuntsDZKoFB9gyyoGnLbayoN6vTRV/oqR3Z+40rXghDLWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Z0um0j9gITKvlsheOJ+0ZYR58hlY2Rt3F5wrVz06G+g=;
	b=5flbdFhk6GWW9WoGx2p27hzj0kjuyjyi1An69Nl99hTadLlCragd7IFkvAmc+MvyEayx
	 pFr2ph2FFkIjdbLTXxTs2zLpWJ6+qt0RWYzodgko14hMKQLTq/n+Nk1LOt0Dfc9+962Mc
	 u1bEoELhGw6VLusi8hcUI7ArJEVit2dbRs+FFILOYt+Wg0mizqkW9wNwv53cJdr60pVFW
	 kVAN/YKQWJjlvaovpTp2VLNI9vkB2UXB9E2cwX0YsYMqMAiULLxIqwXqsOUe6I3cScriG
	 0ravRpMRZsQf22fqw+VA9rSvO5UnlSTW7impbEJmn/54pK64x4BPtUae+Lc2X5l5S0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGV2HE5T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65479606A68D
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGV2HE5T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A08E1F000D9;
	Tue, 29 Dec 2026 03:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798514410;
	bh=Z0um0j9gITKvlsheOJ+0ZYR58hlY2Rt3F5wrVz06G+g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lGV2HE5T3y+E6Tz66MKi6RWGcasqiNuKPx8bFzCjhUJiaG31J0puCqiRePK7N2IAR
	 cngv7NgCNbN3n2piyy2bW6zDEW3GsCQBvAHTdycH+tq3AbmUQQk+2UznP8ChSVc0B9
	 s01v1CgbDzNJLmrq5Hqsu7LZcw6+a36X3lZzIrUEwU2f8zZsEqEaYhhA2FCeTKvEPM
	 oL+D4+qsicTi3dQ8eDvDWd7hUrjLv5XJ8U99RQWQK17UYH4hnwhW5B7zZDZKZkLRsl
	 EueCgUEe0PszfrEFvHo7GaGQ6g4jrRfqs/FhWTBbL+JOS/XH7vuIcg9rFfMj8NCn9s
	 zhsk9Ayznf43Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D6D393106A;
	Tue, 29 Dec 2026 03:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] inet, tcp: fix two IPv4/IPv6 type confusions
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851440853.2143782.2220510232326014156.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 03:20:08 +0000
References: <20261220041408.79968-1-juanagusnicco@gmail.com>
In-Reply-To: <20261220041408.79968-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ncardwell@google.com, kuniyu@google.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 19 Dec 2026 23:14:06 -0500 you wrote:
> Fixes two type confusion bugs in inet_match() and tcp_v6_err().
> 
> I found both during an LLM-based audit for type confusion bugs
> in core networking.
> 
> Juan Agustin Niccolini (2):
>   inet: fix IPv4/IPv6 type confusion in established lookups
>   tcp: fix IPv4/IPv6 type confusion on ICMPv6 errors
> 
> [...]

Here is the summary with links:
  - [net,1/2] inet: fix IPv4/IPv6 type confusion in established lookups
    https://git.kernel.org/netdev/net/c/9fc835710ec0
  - [net,2/2] tcp: fix IPv4/IPv6 type confusion on ICMPv6 errors
    https://git.kernel.org/netdev/net/c/06cf503ceb9b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


