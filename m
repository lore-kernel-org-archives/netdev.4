Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556816;
	b=xzEVT0JUc5VkVLqSopz+AFhGweGMBLhe8dMwjBDzIBUxY7kMMFp2na8nUjC8WVWfJzHd
	 3suGChFrID7qr1jpGDZTKlY+ZFNbNXLiXyj9fa5/RtApC7P40/JIbu/klZIQ91MXSkVEt
	 zMDqzdlVJKVESMKSX0iKxz6RHVAKfVNzOYTH8GluMVA5FN/G4kMgBRbDVuwXgt4qAb2aG
	 ke7BifvfItA0yfeZeY+lkx4Kx/2p1u3LDwq4QO2nSkJSbunrvenmG67/6XZM+amN2Ih9g
	 16QX1YGmou59kflTueu0Q0s7/RF+GZHfCqQrAnJLO5lCLv7ojUA5u/DuhmTTGzJ4W1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556816;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ySCN6fNAa1BdBn/YueXqPUH6wKHq+lIfctnGNhocER8=;
	b=qJoEqLmKpexDiqqHN/3kDF47Ih4M6fMfYeTCvsikuEDJL5U8GdHPVkdQiHXPtQp0XAYL
	 3Ydkt5aOVtKA16HtpE1/2aPGcvTEQqNraNWKTf/k247CnMP/E8/npsOYJ5a0vcvNdSiY7
	 zNu0uw6/eBwAW6Fg/HO2Vj6rRFgFHFZeKkyzI0Aw4nMbi+Ym1aSBAw/quzsl6ovkHcmr4
	 DUUVzhOL5VFn+ASFsyVRympv1Tyb/5ZswhaXnr6xKjIatqLdP9ciRPnTFgkAorC7k+WZL
	 TEhxEvX5QnESxpl40J+Y+yY3j1GFAZInpP3qzmyVsc0b1n8qlSH7gP9e9VelX8OSYeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGg5TI5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05F8606A332;
	Fri, 18 Dec 2026 01:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGg5TI5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778FC1F000D9;
	Fri, 18 Dec 2026 01:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556816;
	bh=ySCN6fNAa1BdBn/YueXqPUH6wKHq+lIfctnGNhocER8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PGg5TI5XIacKF+PDN77SgqaHjhP7QJ6/V01RpaZ8etKjRUgB7SoLcuf6xl+ZifTa5
	 Vw8RM6Iy3HsF3frXlki39/BTfSArEysjceftTE4AlIPdY7tmr/EHNIVxZUiTACbIHq
	 fQz7195pzuzkxJzcoyMnenap4nRQ201VnTrHEWC1oKXql+j1Tcsr6l7vJBYmoJxeyk
	 xbHoDr42YapWAoAraEnKVao5L4u2D/vg674vKIx+d8nnzTwqUxXuONRUPQQcB5vT5E
	 mu0T03ftsODJb8huibYFqEsrRIxwOpcL3el6p1p+Ci1wSZdIaOSv3FGC3c7d991HEW
	 heqLM3PWdg/0w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB98380823D;
	Fri, 18 Dec 2026 01:20:16 +0000 (UTC)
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
Subject: Re: [GIT PULL] wireless-next-2026-12-17
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179755681525.826645.13059105208630664718.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 01:20:15 +0000
References: <20261217153701.218782-3-johannes@sipsolutions.net>
In-Reply-To: <20261217153701.218782-3-johannes@sipsolutions.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: netdev@vger.kernel.org, linux-wireless@vger.kernel.org

Hello:

This pull request was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 16:35:20 +0100 you wrote:
> Hi,
> 
> So I didn't have a pull request from Miri the other day
> because there were some minor issues and I neglected to
> tell her, that's (mostly) on me. I also threw in a few
> maintainer file updates now, a regulatory fix and - for
> laughs - a retrocomputing fix for AARP from Ben.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] wireless-next-2026-12-17
    https://git.kernel.org/netdev/net-next/c/ee770889061f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


