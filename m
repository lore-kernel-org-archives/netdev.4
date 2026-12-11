Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028813;
	b=MXvKpP8Qt3hhkRlkQRuyVLW1EDhVg2ZGboJ/8mlZWrtT74oQeqfaYCwWr+ZJwW/9hhJy
	 d+kl8BOf+kwDqHpUAo05DJOwpTd5tyLyO3EuRCyfymmKeLgjqy7t+GWf4hiIemaWt5zJD
	 BdGVlJtrC7hx+u2T7sLEWjX/Cu2dCSuW6DSRT58Q/zKlVoroF735+Hy4BZSgrQackml/C
	 Xs2ROAteilc58OQ+yyx0pJCCYvjLq6BO9b/RObYXqliHL8w1IN73geyJG+99E9t6THs0C
	 g8PU2rliSTC9GZI3sj8dMnHnjto4Oj3gAPgGUX/UPU3akCOdJMSVoASzxBbz1fHkxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028813;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tMKkw+fmxpMxW/CEgvYiFgIlbhcA2/GLaZJuamhwiE8=;
	b=Sl1ri9Rg2mQc/nnRiqOjK2xpXY1ZTCrBJ/3YdLGEFwcIU3YbJ5H1rsdfgtcE2Xty6+GJ
	 ST+3yS4jIwNxElXXG76JetqCBTh9bqkw1xYCilDlEz6t+a5IwvJi9sFqTRY6WLCenDcMX
	 XneVW3VXl5yhKiMd23cto0bGFq3HRC22QqTE1kCkBHV1QsCEu0ON0em0FrZs/EG3eC9Jr
	 zOtzT3cpZdyYm0Rw+qPJDV6ambenHOGq/cvj0y9wOm3i6KBV0vRh8ok3T08/2dAUS83jE
	 p7+H2ICAq//70ooguUto3qkn76zBGIp/IDfBUyGTz4A49vJOxdQnWzYKqbAkrMA3hgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kY43UiZh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F769606A336
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kY43UiZh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A3D1F01563;
	Fri, 11 Dec 2026 22:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028813;
	bh=tMKkw+fmxpMxW/CEgvYiFgIlbhcA2/GLaZJuamhwiE8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kY43UiZhHLIvjZQs4Vfto3Fc5DjY5KUzzSb9RqdvykWmFuJPX9myK3D0G0GYv9mGg
	 Y4ZLuHq8JrhkFmzyyFgRxBEZj0EGeHwgxHhG8oHX+IDee/YcMkFwCi+jBZFR7HUKf7
	 hMAZhewl6DlMt8iXhkiYakX1adrX2U2Xss3TpbYRgsVLWveqQzw/I9Hfp1jtF2xIRl
	 aOnERw6uKU/BUg9dlzEKBM/i/dJL5plgxwT5da4U9mXxV6VHFU/xawkBpQEqF6Psbe
	 KH7rtqJuX/a62x1VTlmQbl1I45qnudJzg5/gcbMrO42SXdRjXKHBNwlMtcFVlbK7ih
	 fsmLw20Agn1tQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CABB3808236;
	Fri, 11 Dec 2026 22:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net] net: stmmac: update dev->mtu before reopening
 interface
 on MTU change
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702881164.989612.13038147935477312391.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:40:11 +0000
References: <20261208145747.2358314-1-wens@kernel.org>
In-Reply-To: <20261208145747.2358314-1-wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 ansuelsmth@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 22:57:47 +0800 you wrote:
> When changing the MTU on a running interface, stmmac_change_mtu() tears
> down and reopens the device via __stmmac_open() before updating dev->mtu.
> __stmmac_open() calls stmmac_core_init() (e.g. dwmac1000_core_init()),
> which inspects dev->mtu to program MAC jumbo frame control bits such as
> GMAC_CONTROL_2K and GMAC_CONTROL_JE. Because dev->mtu still holds the old
> value at that point, jumbo frame bits are not updated until the interface
> is bounced down and up again.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: update dev->mtu before reopening interface on MTU change
    https://git.kernel.org/netdev/net-next/c/82560a7ce5dd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


