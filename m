Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985812;
	b=E/8CVqNl+ONAYDIHJZDf9CUIXmxC7n4rFXCPsvEuRI30wrBUUqbUcxLn2B6W563AsY/Y
	 Fmbte8az7hiJ4QFGedacwOnHgr2gHW0q+xgXnx2aaSHDUiMsO363oGuktrdgcqZwTu0LW
	 KccGF1uTYC6tibjXDyzVwic44rVlXAZv5SmJhtXO0g8km6JovQyxk533fX04Sp1/pxPWp
	 RU+ucVFrCxgWSaDn6lfqETGTuJQZC/YF2EbRDxDHG90UHlAWhgKrm4j5WT5MhllScE5HI
	 MzXfrpiSEnBFcVxB9TXFYuha7QgLkqFnSg28W+h866FAyig+hO072eYP+uvdsqmy6mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3WwaW4Z0L31B2Dz1KYB3y40D3nQm5LAoq6wH0Kisjnc=;
	b=4v/Wn8BIeB5HCVthSJWon0aR5hPV1jO3dtRowC6RovRfopXw8g6EhaLAg2GyE3iflT/y
	 dGMBNRT37cHfd4UyBw/zE3JzqsdGDS4nVUNGV1DxPKdtYQ+LkhEPBGvvSqV3T2ZLyvYry
	 T1Jn/UWtBOk3AYvlL6Z1ttGB7l8YqbL5DSLVrNbbBqXrHCUehdgYlOOGwR5+nq3eACT/T
	 lvZTL/Lavif3FyZ9UasXOuS7LxOBc57OS/XFlwwMWnx6JUiIpJHfsCgw64AO7kyMYWU+x
	 ggZUdg6PBjezjYbMN/wuEIAXauPOGlUF0Gk2n+5Mmqd8Y7CSTdX1rNDR5WE7/jJ4dcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPg158pJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CBE606A33C
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPg158pJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009121F000DC;
	Wed, 23 Dec 2026 00:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985812;
	bh=3WwaW4Z0L31B2Dz1KYB3y40D3nQm5LAoq6wH0Kisjnc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MPg158pJmh5HdJkBJmhBOygd04vLD4KRvVA4GgR7jOsYT3MCYJL6hWKKVJUmZO9jb
	 DPAzPxkImH2JBGMGoGWfjmvXwtfaFhFS9t2Y6bm+0n+CI0l+zLNIOKpEGaO4ob3Sk3
	 OwnT0+fuhmj7EqDKzPyJnRb5LDNDPxpzXkVRWdBgYZswl8GC9/sn1fGbdO7I8YnWv5
	 vQV+TJ3czGYevEgZX/tPKfR1lgjvou7GsymTCPz8EMot2GgpMogP3yzPAw1B5d394M
	 zQuxrvi1nGHieuJ8mzpOfdTQsDCOE1a5N9s/pUzGDxVHLmtznkntoaUtvyQkFWpP4I
	 fDZc9UtBbfOFg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E283808236;
	Wed, 23 Dec 2026 00:30:11 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: qca8k: fix NULL PHY dereference on
 fixed-link
 user ports
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798581049.1371170.12030160225389644633.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:10 +0000
References: <20261221075319.1852612-1-stas2z@gmail.com>
In-Reply-To: <20261221075319.1852612-1-stas2z@gmail.com>
To: Alexey Golyshin <stas2z@gmail.com>
Cc: netdev@vger.kernel.org, ansuelsmth@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, yongzhao.derek@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 10:53:19 +0300 you wrote:
> While adding OpenWrt support for the Xiaomi MiWiFi Mesh D01, bringing
> up the PLC port triggered a NULL pointer dereference in
> phy_support_asym_pause(). Port 5 of the IPQ4019 switch connects to a
> QCA7550 over RGMII. To reproduce, describe port 5 as a user port
> named plc0 with a fixed-link subnode and run "ip link set plc0 up".
> No fault injection or driver instrumentation is needed.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: qca8k: fix NULL PHY dereference on fixed-link user ports
    https://git.kernel.org/netdev/net/c/a231457ae42b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


