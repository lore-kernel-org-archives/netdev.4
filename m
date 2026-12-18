Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630008;
	b=UMTQL0lu/JF07kGxZUq8WtiJBivvDVV6jsbjGa0axcCjO2kDQEzWuJqAHTviiwRMx9jh
	 qa6g3ekf1SHYXYjZwoEAj5hbEAADPMuwlE+ZC6J2GLrTumuBj7fjkZUdbA0jAM91fpDnW
	 nFSn1jMzbUooKDLOaAS/bLZOP7BwD4DIBgvQftJic+CmkfvTJpbUkeLltKvJwNhJZMqA4
	 qKoGFIelmXcEqvsodjI61PaUtdrTJeGFMD3a537ToCioPvFmW0pZvwH6j+K133ncfvQBJ
	 j1fjt67tT+O/hcY3AFRigXTF+8noL81tlAv7Y4lefOSXlZ25FGTuHqWrqg+vimpk/SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=muThJ7AP1tLpDD2fukR5gnhfj61vy+J0Kx/EenDXkc0=;
	b=XATmsnW6sxSyLFpNRkNtP6/mPqtRnAr0iZLUjdS/3Xul98sA84Odkawcs1idHamzrDbG
	 z/Del+OOnis+Xm3jDJqaIRJWnqIUPLMIhJe5YTxqI9CT0Ve8e729mSbtrjKSfUmTnQyXd
	 /K3nQ3+SmEpFA5TyVZtWcKNEj8p2bquO9cycGcEd1sWre9gv791kJZv3X+nVN5V3iuhu8
	 E4vylT+W3jh1DkPrMoj/roz2n7bjlPiPuHcUozkKO297FQkWv8bTsZGpo1VH3DDZG++NU
	 zv7EeizbLsmWmBn5ZsfIp9Irug4p70eV6vjlfLf6a5Dvrhr+QOQb12dUTWf1FoDDS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8UBRNUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE24606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8UBRNUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79C71F000DA;
	Fri, 18 Dec 2026 21:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630007;
	bh=muThJ7AP1tLpDD2fukR5gnhfj61vy+J0Kx/EenDXkc0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g8UBRNUP0ibjjVRLd8ph3VdU31QDIykOxvTwRSMuBukFCGhYV8+ASckiaEmK92Wo3
	 RWl/ZZmFoz8sb39uuASf+QdMkoJLFi4GkF4XCZRlwm3j3Y4mGjkNWvlmGl/5rRMDXv
	 4dV8AbK7KBrCdLfrGg7XFEtSuok+LRBTambw6j9twpJZtU3VHzZnaylRGcxJu2tpCN
	 81H0z82DHPE7tuYfeFyXCX2INfsf8QqdwTMirDb1JvEbyADZGIlKmVICepYKKxik4G
	 d7HEtDWgulsbIAOXnnJndnSYR5Bw8Vb5+QgxmO6xBsExLi0uJdYjvnOdxAUoJb8pUS
	 uQZH4rBHsBXKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBEB392ED58;
	Fri, 18 Dec 2026 21:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/2] sfc: drop siena support and remove falcon
 driver
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763000650.1970512.9911744601892131464.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 21:40:06 +0000
References: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
In-Reply-To: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
To: Andy Moreton <andy.moreton@amd.com>
Cc: alex.austin@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-net-drivers@amd.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 9 Dec 2026 11:05:04 +0000 you wrote:
> Vendor support for SFN4000 series adapters ended in 2014, and for
> SFN5000/SFN6000 series adapters in 2021.
> 
> We do not have these boards in our lab, and do not build or test
> these drivers. Drop support for them.
> 
> The second patch removes the sfc/falcon driver. It appears that
> there are few or no users.
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] MAINTAINERS: drop support for sfc/falcon and sfc/siena
    https://git.kernel.org/netdev/net-next/c/cca6a501dbbe
  - [net-next,2/2] sfc: delete sfc/falcon driver
    https://git.kernel.org/netdev/net-next/c/2a4321497305

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


