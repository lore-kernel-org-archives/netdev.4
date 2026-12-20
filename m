Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786608;
	b=afM/81gWo6A84IUgxmt8DAULh7BMUjLV6U/9+zP+EdPrlNNetw8Qpb4/Y1LhXomeVxRs
	 KVOXIoX+bBmko/Mf4+21LOz0zYGEDq/2Jy1LDwcbQ2KqZsGmi9IvIR1pQyUx+SYdoc3ml
	 hPz1Ki/fXeSGQqSbK+TGDynN2Fz9tWBWO4WGXGx92T0ubugPN8INvNkEcbc404m+2rMT5
	 Sokg+YZ1eruuxZLoYOnNLqrc5CZQfKlB1zdsLNdDCedQNo73DaHzqkiuNtbESX3BwOxiy
	 /3bz0PPz39bMRbQCfZuWfIhpaRurLDTmVtg8WO22W2wTFeSEvnhcbpH0kcn9Yo62Egg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=D2W6wEWlDgimtzznoPlfAFqcj8WoPrTdPHrX2wxxHtM=;
	b=kD1/SrCzYb7iBiAEZbCJ6D+i9qYitXMc4c1w5xi3yps+6qbJF7MzuPel6jHNLoprl+BT
	 kmJ1y7TPGM0NAXYkDNfYytOeO+HDR+rkFpb3NIAma4VwmWJ2deM6pu825t+mxg7QxJxrH
	 OCD2joyMlCvLpw8rX46urJR4jT17fIPCV7wAG1DO4OpscTTI3FTzNEcX3l79lIv1VHDVl
	 0h0BIC1wouYI7mn8DwS1Z8Ws3q9jT43bT1WscGMHD4NltmS98KbsMi0HCMr0PyAA8HJgm
	 2WWxY8XPSO94WuJVQcD3dIHh2Z37DMqGV8mITPZ5PIPDCOnUNUyCZTPwiFIRx6kY/HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKlp+Eic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40D1606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKlp+Eic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F201F000DA;
	Sun, 20 Dec 2026 17:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797786607;
	bh=D2W6wEWlDgimtzznoPlfAFqcj8WoPrTdPHrX2wxxHtM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YKlp+Eic8cv13GEv9tHCEj4feKqIYqmpYY9FgQeZgjp5hQxsnc9HOpt3EhJyEmPJ3
	 JTbHUd9+S6JODjM0+94ikfDA+mqkCCkEP0wdUCZBsJfqsekRWCMu1/H2l9ryftIbJd
	 MyPrbs9p+Jxy4lqrw12QgqB6JybRjZk3WJhFe6sNsFKFOETqNc1U1ouQJ4Bjj6iRWZ
	 8X+mD/O0+zgb+pQScj8YnM1f2AcjLDpKSHL+aNtEnWdr1+/fG97gGKr+apNYhQ0p2S
	 IJHtaq8VPeqbPIrv5D4mVbZ/Ipu4z9lZmo8vdg9AfcnruyS8gg7jm1QtV5vEYW+B6T
	 0tZrNP2VMEr+w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC033AA9434;
	Sun, 20 Dec 2026 17:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/3] net: stmmac: xgmac: deliver external
 timestamp events
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778660651.2867260.3312369318210403894.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 17:10:06 +0000
References: <cover.1797505982.git.jjc@jclark.com>
In-Reply-To: <cover.1797505982.git.jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 18:14:52 +0700 you wrote:
> On an XGMAC core, external timestamp events are not delivered after
> being enabled with the PTP_EXTTS_REQUEST ioctl. There are two causes.
> The interrupt handler reads the timestamp status register at the GMAC4
> address, and the timestamp interrupt is never enabled. Patch 1 fixes
> the first, and patch 3 fixes the second.
> 
> But a local Sashiko review of the fix for the second revealed a further
> problem, which was confirmed by testing. With patches 1 and 3 alone,
> with ptp4l transmitting and an external timestamping channel enabled,
> the XGMAC timestamp interrupt fired continuously, a CPU stalled for
> about 20 seconds, and the TX watchdog reset the adapter. This is
> because a TX timestamp waiting in the MAC holds the interrupt asserted
> until it is read. So patch 2 makes the interrupt handler collect TX
> timestamps and hold them for the TX path.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
    https://git.kernel.org/netdev/net-next/c/a291cd00a5aa
  - [net-next,v2,2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
    https://git.kernel.org/netdev/net-next/c/dba080d5164b
  - [net-next,v2,3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
    https://git.kernel.org/netdev/net-next/c/e443faf58315

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


