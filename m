Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702606;
	b=LVKjM9kxCkMq+AVh+PHovchsJga8sA5X2Ei+QaSz89eeXLT0h8EvatcctauChRflTP+j
	 lfJaaUsZ1CDGNEzTbiC2bpN/7VtDyTMwah4W33FaiU/HdSAUlTizB6I8t27F4w4abXNdF
	 /bgJWCZyWE6hd0xkGTwi3CAeLL/dNvt34P20wecZcDJbvGVsmV1KNxB4ivzVP5ru/eU9h
	 t0kg5usxU5YO4aj57yVqniWdAhu93iQ5ilT4vWJm+fk8+zYa7FwltH5GD8df3S7As2Obb
	 14lS9FupyaUnKObWkwW9pQ+oISU97rXd+RBGnBbL2jFPkxdkFg1NeeQC7XBwvoJGE4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=n5PQyMQlDoldq4n6kJnLIfk6vJg2DfPD2A3eXShLNv0=;
	b=Bjgp5zhD06TtGFTtuMUOZuIszbhuryqHHeeVtzJ6mHifG2wCDhQN2mHGjOj+Bw/tCtPL
	 l9KEVdIX6f0XgUvyx7yJlLX/JcU+S0mpy0aSu5o3yD55wrq+88mdBdvKBBkcvZa60tb9D
	 qhd1FMUwHfP1ifK7yAg+8LQwF2XCqx+pOouG+hG5Apk/8kgyZPZ7BNEyRpT8iYEdS6Jyp
	 WznwMtfowCOTk4Dp1sFQxHiFbbmqPbJJjaolZBra3F+IchhSCYY+T3ZZgXw5S/9zx1SQR
	 6hZk7zDSPo5uQkse+nqSl+ltCb2fn5Ka9iWo8TOYYgoRn1zte80aSwjkRJlyiPg9Kpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bIs9/mLX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F074606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIs9/mLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009551F000DC;
	Sat, 19 Dec 2026 17:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702606;
	bh=n5PQyMQlDoldq4n6kJnLIfk6vJg2DfPD2A3eXShLNv0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bIs9/mLXTs9dwyStcmmUI9HOBkpBHHxUfx5G4nfazbeHN9YKf73cKQRwWNHvkt6xF
	 pJpauZ6dwzjk9My82jTsqukgSOjuIjCr1rp6Fhl4oBNtEyvg8/2c1uTDVZTsKTkN7l
	 EF3iFtPZr58doGEOmyn3n8X11Fr23iPRHIYfkvKsGSyqUtwSgrnIfaQKw9IsuI13lk
	 rIKLVX2SOhKdR9Le66IWP3w4F6K/atdEdZzUH7f/P9ahVQZKVbT3uwxUbJ3UDWBEz4
	 hDxkUTt+fOymT1qhuZ/jnaVgs2Q7aoi6HmgFQVsD7oDoYSa0iQYd/Zy6FVIMrGiJyK
	 8M1dtO63ADzhQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DD039D0C3A;
	Sat, 19 Dec 2026 17:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: altera: Remove unused link state fields
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770260475.2416650.13565900723011110910.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:50:04 +0000
References: <20261217143643.19287-1-tklauser@distanz.ch>
In-Reply-To: <20261217143643.19287-1-tklauser@distanz.ch>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: boon.khai.ng@altera.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, maxime.chevallier@bootlin.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 15:36:43 +0100 you wrote:
> Remove oldspeed, oldduplex and oldlink from altera_tse_private. These
> fields are no longer read or written since commit fef2998203e1 ("net:
> altera: tse: convert to phylink").
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
> ---
>  drivers/net/ethernet/altera/altera_tse.h | 3 ---
>  1 file changed, 3 deletions(-)

Here is the summary with links:
  - [net-next] net: altera: Remove unused link state fields
    https://git.kernel.org/netdev/net-next/c/f5e10f79fe73

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


