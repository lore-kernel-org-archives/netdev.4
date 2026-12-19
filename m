Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674408;
	b=UMBbllPtwl81P14/QAz34OuZ//UH3+yqPhrqEzayfWxtR6QiYTPa+/WTxqYRafFx+T+A
	 04I4X+6SBk1OgU9V9S3T6+5D1gbRhji/1eY//xGh92eGa/947QLvQT6/YicF8ayg6llIC
	 m9/6HMQTYpO+xQZBbAjXAYCeemry9Tf3RZ75vvH0uRlGSPhIs91GN2LYwrf9p0eB6gjMc
	 kN5sDo2i6mtrQ/f6S0+Cr1gULLJS9zGSSEGGUWdxvD+FuN9dMOWeUxnVOY5xaey9zMA9W
	 mablbxf8GMuL1Xgiibhrgq4DcjgjI2Idi6WpoKKmIwSGjLD1KiLi7GzzzVZ9jym80VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ypuwiBESmLiYDRRikNLtyUSZVK2oM2MIKA6J6Bspbv4=;
	b=Hnp5xoM2EGKsKEhXjKtzLq4IEbUyselao7Vem0L4SNaF2C4p0t44fQlGNS0tYUccS66M
	 Aeez8uhqv9OE8M8BkP5DM0r1FhczshF6DR1ARlph1GWjWRyK9P5OEq+JV9M5ZVbEfI956
	 P0Yid6WOm7melNC2aRV37D0CmaM2ZWBR88fq0f7szRKD6YnF+ndsFoYyXdarrHt1Yv4EL
	 gDZPoBMmsGy0wP6G//L/YW3hOQ8gD5grhN931UPB5mSeSU7TVCzHxp3aPm/C0ve45ZL+Z
	 t+G5dW+hMMtSJFfnVTtXd245h9v4HszS8I9gQR/0zM0HHGXf6jkR8ammvylA0de0/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOUjuwvS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634F1606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOUjuwvS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A7D1F000D9;
	Sat, 19 Dec 2026 10:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674408;
	bh=ypuwiBESmLiYDRRikNLtyUSZVK2oM2MIKA6J6Bspbv4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cOUjuwvSglHzSMez/TTkdI3AUEJQ3iOxV7LxXJ0PODRTwtBAcf+dzhsEtvGs+oMWT
	 AtZQdW4A/LRf5O/JBtLamxVaU05jeVFFdCWazuSUG7s80pwpLA1wLRse+C2fbZwXWw
	 vWRj4h2ogOSefcdiGku3VImlXlOI9Z6Wlw4o8Qoq8yKYH2M8AugWbEFOSMh4Decfpl
	 36PwGYcXGySDeCEsmsWOIaCyNM0zfCu9ewmGYQj9/poIhzsNzbGqeb12NTm84NmON4
	 EYcFyYC1OWU9SyT/2kJ73CDolYEk/V2w/NllIr1Z2P15c27ZV/ra1oDC2peSsaClAo
	 gkKL/LPQ3n9SQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CA739302FE;
	Sat, 19 Dec 2026 10:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock
 select on Arria 10 and later
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179767440655.2245450.8322984275887968654.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 10:00:06 +0000
References: <20261213131847.1084001-1-jjc@jclark.com>
In-Reply-To: <20261213131847.1084001-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, dinguyen@kernel.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 muhammad.nazim.amirul.nazle.asmade@altera.com, matthew.gerlach@altera.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 13 Dec 2026 20:18:47 +0700 you wrote:
> On Arria 10, Stratix 10, Agilex 7 and Agilex 5, setting
> altr,f2h_ptp_ref_clk on an EMAC node does not switch its PTP reference
> clock to the FPGA: the PHC keeps counting the Clock Manager's clock.
> 
> This was found while developing an FPGA PTP clock design for a Terasic
> DE25-Nano (Agilex 5) using altr,f2h_ptp_ref_clk on gmac0: checking the
> driver against the HPS documentation and reading the System Manager
> registers on the board showed tsn_global (0x40) stayed 0 while bit 8 of
> tsn0 (0x44) was set instead.
> 
> [...]

Here is the summary with links:
  - [net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later
    https://git.kernel.org/netdev/net-next/c/a303a0bfdc0a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


