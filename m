Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814609;
	b=yaugIV2MOH8mTb4NyXiPndAZEzv+APiuIWKUquhDNOzUHV953JjKYDHE4QyygOQ62omn
	 1NrrmWJ/F685eH1qgP1yKljmiwQ+8ZXc0xrZR7Pd0km7w6drMtg4PFaDxBp101linnQ6a
	 KZ8pZ1ek+COrdlF1VLEFhIZAJvjUjBT/Esk6PdFpelzbz4el1BVsYRA1McaaCzlPmQJCC
	 +EPdB5e5Bz2CxjFvOYJaMCDAUqGbv85OD1bXiY2C54qHShIkGkWczx7ZYxWjOc94M9Nmz
	 h2pBs2UffFWfmus2jkgCUeCQvzuJG1VpEUV9C7enTn5xXJZLkOS8oJ5q5IkYXpX4Yxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rPvqbI5BLP4B0YeFPCColU+cbT0vBUF7anutaUZNHig=;
	b=kuTbF84f221xSiV+IEvNFuoosqsF/sZx7o1rIwpeTb1GcRd57xEr/uoMZbwvbHLeBVCg
	 /b3qiQHD096JzNXLfDs6scTIjBerpe+ytIeAAPTRELOicydFmDDMt+Evf6NtUGlUgdzYx
	 oTjP7MZwd1u6IpWRngXs3Mhf4xcAB8u66LXF9/m6WOeavfOIPupMnFVhbnUE2y96nxeJp
	 W/Wbc/pCGj4qb9VQjdtFiSbPOFEekOXyG2Fm7H70m5E9eqrOgSTQv9mjDaCMt35Za7bAg
	 fX8fSub90UGmYyKACyA8OiUWdWF7GtcUAXWduPNN7ergrGSDy/82jRozfOZzyvKN0MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Arz1Z8rw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6936F606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Arz1Z8rw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263361F00936;
	Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814609;
	bh=rPvqbI5BLP4B0YeFPCColU+cbT0vBUF7anutaUZNHig=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Arz1Z8rw5CJ29WxgwMUAHP2q0e4kplfqCXHr8IZIStWFQBONrYvU+WYfiGGD2Nk8L
	 WKP1o8UDdSXQ4RhN1BB+5C2DC0vKKY+IDPsumApM9lqQuyu8g7l/BH1QdqsT5eg2wS
	 LWLtWN6G6gZFW3C5LA2kdRGl3b5J7XsLW4Mx+r/ntCsbi6vQ2AwR/az9Eke00e708f
	 Imt+v2f5WkV74XKLpB/OknAM97hgm0TQqyqNFyonpeF3CqskS25+kxH+sEOv18ePMI
	 04ZW1UfmelxT79iheP80GRCNyHKJFqvpz8vd0Jid73joWEuVvxQpYOkXKw0thpT2PR
	 At0OQdpOZtV+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CBE93808236;
	Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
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
Subject: Re: [PATCH] octeontx2-af: Fix partial NPA health reporter cleanup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179681460764.1805531.9402645545720175116.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 11:10:07 +0000
References: <20261201141259.2945040-1-202635561@mail.sdu.edu.cn>
In-Reply-To: <20261201141259.2945040-1-202635561@mail.sdu.edu.cn>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: sgoutham@marvell.com, rkannoth@marvell.com, gakula@marvell.com,
 sbhatta@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 george.cherian@marvell.com, jerinj@marvell.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 22:12:59 +0800 you wrote:
> NPA health reporter setup allocates a container and an event context
> before creating the individual reporters. If setup fails before the
> RAS reporter is created, teardown skips the container and leaks the
> allocations and any reporters already created.
> 
> Unwind failed setup before registering NPA interrupts. Destroy the
> reporters that were created, free the event context and container,
> and clear the container pointer so the outer teardown can skip it.
> Return the original setup error.
> 
> [...]

Here is the summary with links:
  - octeontx2-af: Fix partial NPA health reporter cleanup
    https://git.kernel.org/netdev/net-next/c/6c31585fe795

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


