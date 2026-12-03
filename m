Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301006;
	b=rQy/pO3ctsZxw/adIIBqp2sg0fNYE2YcR/AAD2sa9MHvqsrnIoPX1g32YBZJQH6zN5xD
	 wZwuOfEpkmeHlxtsCN0IDkHMUjxU8RMeUB3edQx96VdMj9rZr57cuX+qxIlTpo4hxZWLL
	 yOruDaXkYg4H4AipvU4OCnYsbXYkPQJ7RUGvyS06gL5wk805kuUGy8sJ8FKumnm9WTSLH
	 Vll5qdqL4yEh7PrV1Z0QF4Gp4wzlwB5o4dgUdMW6dMVygcxAdfKsn0Ey19c75raqdjTqk
	 qdVH3iD0D90mTbv4MQScpy7bgBDwdw9UXZKHRldkTHb+MbRqFq8pChcWivlhULmTTnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=e9pkB0v32pg3dSzece6aPa6mmJLelkhy/YrH4ayjY7A=;
	b=ZrosEJkDSvTma9Bvlmcp/G+lyodEq200Me039y+u8gtywn1/R1hhxhW1XBxYaSUYfsOr
	 1LHhYUXo97biWFgXKud+ENbimhpMpoGOgLtU+2YcAZYXeBy9GedWLP8NtBdQd+AJ31ioB
	 7HP+wGabYDP5sln4Dm9cqS+vhSTJf2xVT9azUqHQYQg/4ulFir2/xGs2pJ1fDySEKsUIx
	 iD4mKPVAyHnU0MrXApO9wDaLRQKu9PAjKnRBF2YCiBi0bVkFUoAA8/F73Z+6bsob79+Dj
	 wAqKwbSkCVA3qFKiPRlyD7R2DDvc9VzGYEIB5QN23djRqMtYoLhS0IIpmmXfxyNjTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmh5YDsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E84606A334
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmh5YDsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A061F00893;
	Thu,  3 Dec 2026 12:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301006;
	bh=e9pkB0v32pg3dSzece6aPa6mmJLelkhy/YrH4ayjY7A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lmh5YDslaW3OgquKQKCQFAOVpLtO3N/Ih5TVhLJR/yyVU6izKAH2SEbbLHBRkkrvd
	 SbcpAwDbYwMwtYaleF1Bkcy3aEiCpJ0mbljeQyy86wuEVw6piuAKWf9oI9avD3fHRr
	 Gamm5p5Wc8Xy9q/+wLB9jXRIj3vgS7s2vXXz7jHIc128yYeAB2KUH7FIfTMWG7NABW
	 mZAlTtfPia6abUUVDWp9FeMVNuhBKHeyIZeMPWgce0/UQ8HamokAzspFY/G7Y41MNT
	 XshWMr6XLQQEhAXz+B/cFUe/QVXjRxoIInjL/Lf4pCKPXk52N8AtjVrPPt9UC3cxGV
	 b+nS6z6JGY3zg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3484338068E3;
	Thu,  3 Dec 2026 12:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net] rxrpc: Fix kvec overflow when padding a path-MTU
 probe
 ACK
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179630100500.2590008.6324574525103450634.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 12:30:05 +0000
References: <20261125071652.56790-1-juny24602@gmail.com>
In-Reply-To: <20261125071652.56790-1-juny24602@gmail.com>
To: Jun Yang <juny24602@gmail.com>
Cc: dhowells@redhat.com, marc.dionne@auristor.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org, junvyyang@tencent.com,
 corvus@tencent.com, stable@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 25 Nov 2026 15:16:38 +0800 you wrote:
> From: Jun Yang <junvyyang@tencent.com>
> 
> rxrpc_send_ACK() pads a PMTUD PING ACK out to call->peer->pmtud_trial +
> sizeof(struct rxrpc_wire_header) by appending one PAGE_SIZE zeropage kvec
> per page.  The table it fills is call->local->kvec[], sized
> 1 + RXRPC_MAX_NR_JUMBO == 47 entries so that it can also hold a
> maximum-size jumbo DATA packet.  rxrpc_alloc_ack() has already used three
> entries, so only 44 zeropage entries fit, and the loop has no upper
> bound: a probe larger than 44 * PAGE_SIZE writes past the end of the
> rxrpc_local allocation.
> 
> [...]

Here is the summary with links:
  - [net] rxrpc: Fix kvec overflow when padding a path-MTU probe ACK
    https://git.kernel.org/netdev/net/c/90ae4042bd9f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


