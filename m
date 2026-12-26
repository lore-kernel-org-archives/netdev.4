Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328406;
	b=fBuAsrF8un2z9NyhLoa5RoY9VQgAT5sR/WHtm93nCgeXrdQ7fBL7sdyhhEH3Dvuqb1qu
	 +Va73ae9iFQfiU8vEwnNr8GWucjdN8WtEZ170i5l+7vgnFNBL+r4DeQGh7V5K3Sn6ld78
	 Nx57mjQAGyS23oJRcC7xNmHeeFNO3Ig2Y6jUGxViny/uICdJT4yKEbyWO1BvhUbB6G2En
	 IUZoBMkZO6okN6oBRYNmTlKnzkh9/rmJQc8qOddUStOM+sYuhW1vXzLfVjg3z0I1L2C4F
	 QkCH01HVHeeS2Ef3Vw61haL1Efj7cK1GjcIkxRwNiBKCDwaRlOqc81KTG0T5qAANiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nAO1kPXbfnW3VE2SiEShtbDQdT3ktQER6Jv59GxTeZM=;
	b=noxkWzJTSykpKXOmD3lmZ5vV8qyjc4AssTdTifL1XGcIcldkMrwYsqsHqPSSNqqWDOt0
	 mBTIgkI31THvb+nLL1Lg6wMfcLDRgwyT7WVEL7qQLpmzVmnV+GzoX61J7seRiIDFMP/vf
	 VZt+t4fCWem5Pr7DRhfaBmmWA5AqHfPEGrXQDM1xhXZ8HnNhJhb0Kh/jKD6AygODepRqG
	 CNI8bS4WYREv2a5rUtA7govud1wJdayOeYcjDsd+ZZagSDJ/9rAM0C3BSbfQam/lPg9my
	 bq6Uud0y8X/kEvPeX5QJxrQu0/OS6vdTIYNZQkSB1IHEfui3dYomdH4mJB0jcLETc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESQj0hx5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1C9606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESQj0hx5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC0F1F000D9;
	Sat, 26 Dec 2026 23:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798328406;
	bh=nAO1kPXbfnW3VE2SiEShtbDQdT3ktQER6Jv59GxTeZM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ESQj0hx5C1LDC/g9//SkHVa+E70bOkW7KIwNxvMh7FrVjmRq91b9n4zDGiDENXQjf
	 /EN948W8Qz5TK9E07sNdMWDpd+6TrfAb1r2Cpxjj7245ymbsBs/kAa9z1X6TE/4wxT
	 cS5Xevl2kw1CUtGaMOH4W5QfWjjIwkx7PA2pn3eJnHVucs5OUwh+IPAC8cRYy+TuBz
	 pocBNiNXtyFXvZuBXvIndlmeGPUOz9Q43SgrehRvbrbmWsEKbsVemWJ0ic5k1eyOgE
	 T3HbFcxgx7TH1nyJOos7EFkjxQT6VrgY8yaG9hxiY8jIEY60hTPcdIwSXZJoj9b+BI
	 AFq2ONW6BRkIQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CF6392653D;
	Sat, 26 Dec 2026 23:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net v3 1/2] ipv6: fix IPv6 route being linked to an IPv4
 nexthop
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832840479.1078237.9627735954405007971.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:40:04 +0000
References: <20261222023941.117998-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261222023941.117998-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, idosch@nvidia.com, dsahern@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kuniyu@google.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 10:39:38 +0800 you wrote:
> syzbot reported crashes consistent with this race [1] [2].
> 
> Since RTM_NEWROUTE does not hold RTNL anymore, a nexthop can be replaced
> with an IPv4 one after the route checked it and before the route is
> linked to it:
> 
>   CPU0 (RTM_NEWROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)
> 
> [...]

Here is the summary with links:
  - [net,v3,1/2] ipv6: fix IPv6 route being linked to an IPv4 nexthop
    https://git.kernel.org/netdev/net/c/76e08a536900
  - [net,v3,2/2] nexthop: fix NULL deref during IPv6 nexthop replace
    https://git.kernel.org/netdev/net/c/944e220802c2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


