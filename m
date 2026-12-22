Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983408;
	b=3N7QdxxL/yyaV8Ox5Z/hjsAIQ7Eqb6nBjQE1GlyNvD/Mg7qc0C4rhdJ9SbU1D6wLkh0s
	 TG0N7zq3816qTCeHa4ts5cHlsJpmcUnmanvy4iuWq7S9f7Kn7QC+r3PebZtBvd+1zr2LC
	 WY7Vs6RJ9CGdfdE6+VShaH2SF3/5gYaZazozaKCreTuCjJfcPe89sN3sC572C8SstHvIH
	 YO5XPBggUwluIJK4MNu0BkzllDqQvWJdGo60KlgzDrSzrVlV2mo0XH9NfjBTfbSCbLKD8
	 ifHTNNpyqJLuUjcUDubjKSM9nSjZwXl8hCDVdO+yaTdFzvAAI0VrpTG8cCaPVzrQvaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lhPf/dO2wOYUkw3UZvrN0ge7HMUeX4xFCwWqJWhwm1M=;
	b=OWGU8RxO1Z6tGQDnF8YgvAIBrmsna269oDLyDjFirkLLb0uu6424To8+9p7TrVlAOMOU
	 qBFrP9ORk2wWUAmx2LWkDb2wbbWLdwQqNCJYGLLSQ93ygSgPukWpeDSBirGVb41iDmfjj
	 pril2VsxrhQYiG01VT5mcfKp6c9SrMgU5nZ08SsHS69cRmTRY8A/rAtmbl7gn0hJyQ3wM
	 eJs8qBfvn/wlbzam5+WWZQf3nFkrGnGcrzKZuIg2g9UcYFcRuWe+tLap7Rs53q2gVPN48
	 0fZMG42YQPjNm45UE5ouY5jTABWMWH2E26DcJliJwHINSC2gUz6u5FxaVwJyo7Mpe4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1xDP1ma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F90C606A33B
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1xDP1ma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6771F000DA;
	Tue, 22 Dec 2026 23:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983408;
	bh=lhPf/dO2wOYUkw3UZvrN0ge7HMUeX4xFCwWqJWhwm1M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=K1xDP1ma7oo5W+dbcrV7YkJzH3myRov1jAbGlf3V+RZIC8S9t7erJlrBEpJLJ8NjB
	 j0jRSFTpDCiViqb3BSi+QXVdVG6eescF40HXxWsXqPHgo78VdtedbdrQIkg3GjOwIg
	 oAxiSyf7JGg6pBpMn2uJtOMHQwm3hu2KQvJvSvgIcqHg9oHQ3c0QxMz8CCiE4woUdf
	 LCvXjXTjMIDgx9Fzjy9QgAWfYxZ28KquQZdgDwd4pRPNw2+gOhzy3puxHonV3Fc5dA
	 WR1vNK2lj85/JbCBuxrY7Qw0NYhTtSo2EIhrzwHO5DDotM8ZNoAjoklZl9b6mCjgk6
	 dvD8fZvESwCZQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB3C3808236;
	Tue, 22 Dec 2026 23:50:08 +0000 (UTC)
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
Subject: Re: [PATCH] net: octeontx2: Unmap PF-AF mailbox when first init fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798340699.1351173.1004420656998324855.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:50:06 +0000
References: 
 <bxuWygdYV7CttB94KQSbelm0T47aqk9igbRQv37V0auH9OgSVmy0oSs4FBzl0IwHpfNN1yNcCcVjQTRwfGesUADV9P1BThMdbHG65tnCyjQ=@proton.me>
In-Reply-To: 
 <bxuWygdYV7CttB94KQSbelm0T47aqk9igbRQv37V0auH9OgSVmy0oSs4FBzl0IwHpfNN1yNcCcVjQTRwfGesUADV9P1BThMdbHG65tnCyjQ=@proton.me>
To: Minwoo Choi <binast.c@proton.me>
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com,
 sbhatta@marvell.com, bbhushan2@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, amakarov@marvell.com, cjacob@marvell.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 13:48:46 +0000 you wrote:
> The PF-AF mailbox mapping is stored in mbox->mbox.hwbase only after
> otx2_mbox_setup() succeeds. If the first otx2_mbox_init() fails,
> otx2_pfaf_mbox_destroy() cannot see the local hwbase pointer and the
> ioremap_wc() mapping leaks.
> 
> Unmap the local mapping on that error path. CN20K uses an offset within
> pf->reg_base instead of a separate ioremap, so leave it alone.
> 
> [...]

Here is the summary with links:
  - net: octeontx2: Unmap PF-AF mailbox when first init fails
    https://git.kernel.org/netdev/net/c/1c8f63913019

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


