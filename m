Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129010;
	b=pmD6dW0FINx5XiltfYvZdXMx7lApLlOPNsd74vIT7y99aveWtZpbjyRY5v0lOEwNEIa/
	 dRwBDkoHXNymqx1t8Tfv94TEX/iM6JmEaTRisOHDQUDcwofqTBTt4vbAFGnVIdr8fCfR8
	 s7kJ9WHMMxZfJ5gzRhYrAbNo3EZou2QZB+NK+L+AOmVq4dfupWrO/0vJLry/iuXMvIOzd
	 SqEtIOPZC3puPNgRmy23a80LtqTAyBoMzC/F03XTMLXP4Q/iKmPjBjwThO4krOG6tqPx3
	 Kzyk408D0o9+TyzQ2/jM8oCI4vOwyuz3JDUmbJd4GqVrS88Y95jesYI4WsO+fPnmMkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cYSk00tOgYgQTfC2f2zCc/iM9um/rNHNAa56qcUfmy8=;
	b=tsjPgpM1p+L3iNhbNP2dcW1gFooehgZNecBqi9eln2pbghgB9GiX9S5/gCyNkOpFqBf2
	 zBIFcym3NKMz+yH/cRpdknFbx7koZZN3wmYubZdntMT87bxFBLkD6e6MmzyxSIxjB+fyY
	 4Tqv0Bsq87VeKh2RmAdUi47M+QIZDkIuxmYSl40Z9JljBVSBAspY8tKQX5AnQa7AvgtdW
	 pGIuxZWhEQ7X8wBDNZ8tuqroPiQa3ecE7oK3ZjIF6f8Evdua3JJQBo8BCVpzLCkgxc8Tw
	 1TNrUO7ANR25qWcl2ioISzBScuPhXMSqHaeSte44L6Dyqjw6E+NRY6mCqm/4WMbObUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y8N/tABz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4F8606A336
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8N/tABz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 688391F01562;
	Sun, 13 Dec 2026 02:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129010;
	bh=cYSk00tOgYgQTfC2f2zCc/iM9um/rNHNAa56qcUfmy8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Y8N/tABzSTYE7rX1RzQ7X4xyB7VMK1eZ+ogAQUJ1f12dTL6Y08ul2YsIlOGxR8q37
	 7Cnb/6gJpEsCt52ZyBvp25Rqy5dk5Qu0PHChec9+sYGCmcIfZEmP1uEUbgD+lJT7xz
	 jJKAq6eBGJqjVtzByzy/F8ShNDN5fTXZ76H2Ozka8bUFH5lm14xqlURBzxIoTXa+wM
	 MgkHClhBCb3eppJv6uSQ4IL0pXZ5LD8YPcKSFu2uYx1s5Iw2ept5/x4stEGsoXd5kz
	 bcTqGWuUe5cwN1DxEYWXN5NOcuitCQWxZP4T2agmOVdKNHNQVx+6tVxlNqRNLZLeuz
	 9njkJgL319Y8Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C093808236;
	Sun, 13 Dec 2026 02:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: stmmac: enable the XGMAC CSR parity checker
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179712900914.1592911.2220139850601437810.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 02:30:09 +0000
References: <20261207080058.1529334-1-zxyan0222@gmail.com>
In-Reply-To: <20261207080058.1529334-1-zxyan0222@gmail.com>
To: Zxyan Zhu <zxyan0222@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 16:00:58 +0800 you wrote:
> DWC_xgmac protects the safety-relevant control registers with parity:
> parity is generated for each write to the protected CSRs and validated
> on application reads and on a periodic safety read.  A mismatch is
> reported through the CPI bit of MAC_DPP_FSM_Interrupt_Status, which
> the driver already logs when it handles MAC safety interrupts.
> 
> The feature is selected by DWCXG_ASP_ALL, so it is present in every
> ASP configuration that reaches this point (0x1/0x2/0x3); the EASP-only
> configuration (ASP 0x4) has already returned above.
> 
> [...]

Here is the summary with links:
  - [net-next] net: stmmac: enable the XGMAC CSR parity checker
    https://git.kernel.org/netdev/net-next/c/e944fe7062b1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


