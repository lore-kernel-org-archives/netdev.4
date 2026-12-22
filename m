Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973209;
	b=qCCoBGTAy5Z14bHsk5gqghGgJuE9Ry27FK2T6wGbybFbBkWhcevFtw9/UP8agQ77TFDX
	 MuCvLTuGJtuVw8Gv52IXYMTR+oxey4rJZGqhpxmFCOYjjNf5R6T+7ArJvLfM3fjzqCqV1
	 SE2DsXrMLvgSq5Had1ZtHPAQhvzxbsScnIWqFmk+19wXiH5Ys2hsKn7pLC1MVou1z85Wv
	 2wm21p0AWhO9M/4zpgH/XhmWaGCL9kgJ8bmgYcj6RW5FnqwewgiaRM+Z6oT4HYFduG5fc
	 4bbLAu43IR4+/iruaL7gVyPDFxxxQaQQY2FtlhAS9Re6Oi1vpjmkA+ZaLzl3UwB1feQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UEFsK2dJI8kKb1qQDWs6nXFCnYsg2amdBFrEdr3pZMc=;
	b=T9hi9Gss1vlwUJbj2X36uSqb1lEfEsrGHfvuNlHHW7kg0pFAjuh47iek5yYbv/lOsd2m
	 K01RahQU+XuLRrAZbrFGgajSa930CdfB1rEirg41+GbMwmRDibEKc/NREZtL05+4pp2Q+
	 DIlTns2+ZycqiuPPGM1NRCokpuv7imFjdDXyg9hxIfy+EfFQlbg2HUJ6SWHeWoZF7UB8/
	 L7MYGQ3OGUHFqCWeC+5Uotn+aICfHMqsUB5Te1fnzF/Coq39bFpE21Ns2Dl8Zoh5vNUkU
	 G3KwR9dogGwH6RknfdWDIOYi7TmDATfYaKBtGas9VBu43g5El99bQLuzZReQGNncWcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KR2wwrhU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7CA606A681
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KR2wwrhU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05C81F000DB;
	Tue, 22 Dec 2026 21:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973209;
	bh=UEFsK2dJI8kKb1qQDWs6nXFCnYsg2amdBFrEdr3pZMc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KR2wwrhUqOtm9WzSN5LQW9rHEgCAc7MC3rO3DC8u1iG32fFBuOi1mv1ApwBVJibO6
	 K4NPH57bP41SfrX6XPDIWV1ztMl0QRorD/tYmyhbWebl8QzZneqFlL0BUdian0IPsU
	 8mAbxqG3KiwFb0tqoNZpTmPQXUFqNrEtuKXliXL4PKKkG/XGgs2yxLT5bGeNn2ivyI
	 E/5JrnfJZL4XbmOVEQ2Qs7ssslnYfwmwqJYknXBw/Sxm83XcxfKNPyl1iOIWZdZFQy
	 5OK62Eca2PLlyvgIJ4tUTC4bzZUDR6DXhKmKY7CIjdaJVjzcwAvxSff4z3w7k4qSbZ
	 YgyFSwzLgY7cg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E067F3808236;
	Tue, 22 Dec 2026 21:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net] devlink: rate: Destroy nodes children first in
 devl_rate_nodes_destroy()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797320749.1264422.9629285630263770396.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:00:07 +0000
References: <20261214155559.2704596-1-cjubran@nvidia.com>
In-Reply-To: <20261214155559.2704596-1-cjubran@nvidia.com>
To: Carolina Jubran <cjubran@nvidia.com>
Cc: jiri@resnulli.us, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dlinkin@nvidia.com, vladbu@nvidia.com, cratiu@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 17:55:59 +0200 you wrote:
> Drivers call devl_rate_nodes_destroy() on teardown. It first unsets the
> parent of all rate objects associated with the devlink instance being
> removed, then deletes all rate nodes.
> 
> Unsetting the parent of a node with children fails, leaving rate nodes
> behind.
> 
> [...]

Here is the summary with links:
  - [net] devlink: rate: Destroy nodes children first in devl_rate_nodes_destroy()
    https://git.kernel.org/netdev/net/c/fe6f624b7ae2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


