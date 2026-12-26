Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323007;
	b=PoI/yyFGG5AB1DsCnRNDbttNf58HjivJZeei8/CxWrSzwKQiky5TT88pq5mwcGcV76Cp
	 J4ACihogJFsxd+MjV1aMBgnUQe53nEPmmdTYffWd7z/RVGYheRgLP6OwnD1aTX0JXvDYE
	 FQ8OE4bHw8ocKKPzpUH/HAUFCxEKOMJ7Y/R5AnrJoYEpSgQX6AYfyBFnYMQmAEm7jb9/s
	 /qA3BdR8DfpzYJcrV2ziB+4jVp1Dn5xjQNwROyGM52x1pLRGids6uvJqj9BgKzKGvB1DT
	 vU30abROlrgeBRkxvhuTdYpf1G2rsSoYLuLPr9zr6cc7mEDBiiclOhR6IaYTpDOILTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=oiwuN5KjoqjSrFMhXfrf+KuAHpKHc3c238H7GvLuC+Q=;
	b=elR/GMQ2oMjSqetz1+du0g3Ge8cZ5OszhE4BNlc5iOD2MDRWp2kOMXSb4xLu3yBaSc1B
	 yG9eLGh9soG4SgKj6V98sgBjFMu6kz1f7fi3q1RNh4VRIaMM7DXxj79iu8V6JMcwRcv6K
	 kpK1I/C6+8qvrTGvuxtyw+VVUtYZCUB9OPlWpKX9RrGsL/Mk12pIeAAS/t1bqyo+ljOXj
	 UrozEPqQfGfjM1feRZ1iD68jT/E0kWZEEnFHgcav/zStYkIMCZj9Hilw/zg6kGkQtHvMZ
	 QsgQboYeWdBxYDMgs+0+PSKgwDRxYvRbysSYtetySC8SqoruLTbw4BQjYgfql9TBmyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASbL5GQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F566606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 22:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASbL5GQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 487B11F000DA;
	Sat, 26 Dec 2026 22:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798323007;
	bh=oiwuN5KjoqjSrFMhXfrf+KuAHpKHc3c238H7GvLuC+Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ASbL5GQNMOfcnOckwNv/OYyIrZWuK2lG+w2pgbXKAd+i4zx8lOfDxh0i9b341mmvP
	 Vb2p24ejfWQjP9nIt7ezIf/Wkxz8aHIAoQYOnL1krQIRTriK7wKBwuDUpCOzpxoH14
	 dH2o9KpJs0odmyHxbOP5zKgQL3SNC1zHvERASDI9urtn3gysV9OyLDsAiwOrD2JtSC
	 d3htmZmKsDVclY44jYiBgYfX39+bYGUy3X+2ON+A8u8tHMxRbBYtfJ10dIOtmltfe5
	 VxqyZ6IjQociFY0CIVqjj2CqnsHUD+SuXVexYccEoWicis9Cw3ZGw5fi22aUJuJyRe
	 zNWVlHrcKg0WQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D30A392653C;
	Sat, 26 Dec 2026 22:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net v3 0/2] ipv6: rpl: fix the in-place SRH rebase
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832300579.1052560.15041537647502259583.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 22:10:05 +0000
References: <20261223075054.406709-1-a0yami@mailbox.org>
In-Reply-To: <20261223075054.406709-1-a0yami@mailbox.org>
To: Qing Ming <a0yami@mailbox.org>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, alex.aring@gmail.com, benquike@gmail.com,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 15:50:52 +0800 you wrote:
> ipv6_rpl_srh_rcv() drops extension headers before the RPL header when it
> rebuilds a packet for the next segment.  Patch 1 preserves that header
> chain so IP6CB offsets remain valid.  Patch 2 separately fixes the
> overlap between the MAC header move and the header-chain copy.  Hui
> Peng reported the overlap when the RPL header shrinks [1].  Ordering
> the two copies according to the direction of the move covers the
> reverse overlap when the RPL header grows.
> 
> [...]

Here is the summary with links:
  - [net,v3,1/2] ipv6: rpl: preserve the header chain across the in-place SRH rebase
    https://git.kernel.org/netdev/net/c/48baa185e85e
  - [net,v3,2/2] ipv6: rpl: fix the MAC header overlap during the SRH rebase
    https://git.kernel.org/netdev/net/c/dda539ff442f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


