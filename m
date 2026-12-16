Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392409;
	b=R5Ho0kx0TSXsAPm2IobKjnO+Y1XJJcy228CUMa1qWuelgu/RyyBRN8Vj+uvRdoD963sQ
	 ZA0R1uq6lBszXj4wh6HLaufgmdo08nosS8upD2zXAw4la+9zLLSZlsr3Hmko1swZ1xpzq
	 TXJWdRUoZMA8AF8nhMucoE1r/q6/mFVpOGpQ97tW1k1xqB1tC87bHwAIfvM6/JU3c6NBm
	 O/HcresAfQEX6IHG9MUfaRhRGpRJ5I83Ecf6uUTqFPHynTjrjFvlL72sPkuB7ztsjxZAf
	 l9XGDWwC4ov2FGAIUa5Ma0bi92/P6v8GxBAOxzoXIMacGG8CJ6Wr7d8I8dx/ls2xs4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GklRm60RAP+NUAubdsJPogM/rgeOuQoef8UpqwqSJBc=;
	b=18Zncmir6+qQ1DHytYa80dK6+T2uCDhZ6j96dDet4f7+v2AUPUxX5lsz/Z+ee0lBv3hB
	 C+ymeaYqwHocw7ivzN9EjwE/wSc6uYhlCxUxwBhTlmHWUXyZvxve7lHJSKY4Aapatd44I
	 X2EKmO5eD/5J4qzTRyKYDkvEurGcZgxbWzFROAzQfddk/uzimCIHdI5WZCSxabAiTL2z5
	 ROrxZeGTbClcS7eCBes3w3qIKW4p5YZZWMLpO+jchW3MxtyLE98uzqWdhvoVsdVZpyic+
	 5L98ASQYMgCpGzmG4vqqycSlqDMGEQViau5zoHqtmrG42cPZlTCKJoDl9RaowrwZF8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4wuwB69;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876D9606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4wuwB69
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E781F00936;
	Wed, 16 Dec 2026 03:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392409;
	bh=GklRm60RAP+NUAubdsJPogM/rgeOuQoef8UpqwqSJBc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N4wuwB69DTVsCURFIY2Qz84YF7InlXrir6GyJ9VQmgSjPyavJSu+ZZhfoVpSn2vAg
	 patcBxJeoYBQfWcQBD0F7u6EdCtHwEq6BzzhlnTRDfaKCrPZXuTIQ4AnhT9Fo9Ke4Q
	 2aPhAxRpA2+OAwiWTeZrNW4oKhb+FIbw/ywQA/0kx1uhE/AltnbtJh6uKhWNmAmp7A
	 0KtByz0T+gfY5oBw3S7nwbIJ8r7kp8VjMF9ei7f1mwds0/kV4yazFIQqMgyY6TbR9O
	 am0d9H1hTE3BUwMwBWiPlfonaotfaTWr9gp3bpsvqJ9sRL/v8vDNfHRTfX7PmBJbhw
	 kaNTtI84RC0ww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9C1392ED48;
	Wed, 16 Dec 2026 03:40:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739240765.837537.4570131286876213146.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 03:40:07 +0000
References: <20261211123621.939253-1-jjc@jclark.com>
In-Reply-To: <20261211123621.939253-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, zxyan0222@gmail.com,
 rohan.g.thomas@altera.com, muhammad.nazim.amirul.nazle.asmade@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 19:36:21 +0700 you wrote:
> From: Zxyan Zhu <zxyan0222@gmail.com>
> 
> On Agilex 5, PTP_SYS_OFFSET_PRECISE can time out if an external
> timestamp channel is enabled or disabled while it runs, or while the MAC
> is sending many packets with hardware timestamps. It can also report
> success with a device time that is not from its own snapshot, if a
> channel is enabled or disabled while it runs. This has been the case
> since commit fd8c4f645496 ("net: stmmac: socfpga: Add hardware
> supported cross-timestamp"). Found in a local Sashiko review of the
> XGMAC external timestamp series.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
    https://git.kernel.org/netdev/net-next/c/ae7f8a02ab65

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


