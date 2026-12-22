Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981617;
	b=YMIziJwrKh+ecy++cI0FsCI31i/qoBGYCsMqrTfFST4/bxY8VpZiXgbXOVDeYxS5W7Gc
	 cLKySi8b86e9DjihOfN7uzVvqGvmytVKVcRAz0zrUBbsVWAJXP6nDkN0emtgiaDHbz50t
	 4DSX3Sj4ZvUglldW3gq0+G0Dk0EyY+f76oLCYRHTSHuP2E3jmsNvkvXM/2h7gSNc9W0In
	 KX9g0YpaXraBopdGGq61V7FlFYSh9AMJ1LcjqIuuvutbIzPM2AW/vbA4b/gpEn9mBunxs
	 DWq0daH0cf50LLf/ws/3Ii4GyDn7H5aZPXw1z0H8mbgvE9tsWiBFIekbpMwx/IwfiXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981617;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4VsTg0ArhePHDfjbD+xn7uelhDyvp7R1FqaypbbW25g=;
	b=hCu2DhNE1qi0K9oHVL+zTUKqgPnp1FVbdNjYrk7pX8y7+GBTQLeP/F1Z5gXezczNBJFW
	 YQJ6kOWBuOR8J1MqWvqdozUf6OYJLcyu2kcf6QUpOWtKSF6ma2rqX6rOI/ekTNYNlmkUQ
	 pWOJ1BuF/xoc0GIMVJUgclFgo/5WR8IDbCkRMJLLV31Lufr7iJVCpV8wFZ5SVGJZtotlT
	 p7IuV6xiUYXVBzjFUtZbGUm47EyKo8MFqpAsae/hickdYmaNYXRgM0MMk38DtgdiMcsfg
	 r7To/zHrkdTwwJDlYQ6J6lUT9FCFKzBrVLrloRsZzDdQ2HHGBvuI9dn1+glSZk8lPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE0XwXcs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96D3606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE0XwXcs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79E7E1F000D9;
	Tue, 22 Dec 2026 23:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981617;
	bh=4VsTg0ArhePHDfjbD+xn7uelhDyvp7R1FqaypbbW25g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iE0XwXcs/UcEeQZbuK9iI2axxBtk+QhlKRtVRsp4+y7RBNsDp1NZ/nctpDZct+bUc
	 Q4baHO8ir6Ng/PSYIR2FrjpS5JKUwzFOPOxkvZTf51unuuhFZhqOgWwZym2pwvQty+
	 H7XIypEoJFdXAX8NU7t+dGKcXcoz/p5d5y/REQrEZYLmUm1RtQu8MKM/lTQHW+FTgo
	 PkdzOCNK29Nv+556FOszwr7yJiGPsZ2IJHOfPmx3awqufNoKqMNNQOG2HEByo1A6zd
	 oiaFK0toMvlJS+Y39dnae84eiz2gh0m7lJhyJCccl5dYX+utFiw1uKlRSG8QZEoDxq
	 v7g8rXEab8ICA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC1C3808236;
	Tue, 22 Dec 2026 23:20:17 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] net: stmmac: xgmac: fix flexible PPS outputs
 1-3
 before core 3.20
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798161599.1339459.1569750743692945759.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:15 +0000
References: <20261217120421.1533890-1-jjc@jclark.com>
In-Reply-To: <20261217120421.1533890-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 0x1207@gmail.com,
 fancer.lancer@gmail.com, jacob.e.keller@intel.com, Jose.Abreu@synopsys.com,
 lorenzo.bianconi@oss.qualcomm.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 19:04:19 +0700 you wrote:
> On XGMAC cores before 3.20, PPSEN0 switches all PPS outputs between
> fixed and flexible mode, while PPSEN1-3 are read-only 0. While PPSEN0
> is clear, every output carries the fixed mode signal (1 PPS after
> reset).
> 
> Patch 1 fixes enabling flexible PPS outputs 1-3 on these cores by
> clearing output 0's field and setting PPSEN0 when it is clear. Patch 2
> applies the same handling to the disable path, so disabling outputs 1-3
> after a MAC reset stops the fixed 1 PPS.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
    https://git.kernel.org/netdev/net/c/f81c3423e96e
  - [net,v2,2/2] net: stmmac: xgmac: fix disabling flexible PPS outputs 1-3 before core 3.20
    https://git.kernel.org/netdev/net/c/12a60aac04a9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


