Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693415;
	b=1C3OOT8r5PaLBeoFSYE3F+s51Bz6DiVmyMl45SveBwcrgWiUuGGvwvojXlP+RDrOdaTZ
	 zGUjo8iTeWCmeC7chIy5phchOZwkN2FVBoCLhj0DYKY1ipq7wDJ6YG9YBsHhHBSyHUBud
	 W61JA4bvMMVgIflt3CPX8d6KoUxa9HAhUROs4d+pnlA0wpGDueXownaQJS9yo9Rt2CLjQ
	 EfvddECn1IwghanYoRFwd2yAK6cwmnhE+7njjI+A94cg64HbASQXnd30072XbIoPeZLRY
	 KVGkZKjBXJ+RAG4jcv3WBsP/KRzjNjBVkWdKcSOfeLJTh0DaXpkWojeq01/oiRSg9zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693415;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+eX2FwuKdNE3Ji6yO+v+RJ1kxxe8o3z5KxQKms86cp8=;
	b=LtMXXCwOdMd5FWNUYgqzLKyEca3l1VMWqWlKl84JsplBXhYLGKJn7iUzIun6w6/VoylU
	 oAJrKh6m712v++SxmjG49vxpgEoOiZNhFTzlqGM9H7GEj7lgPRff66YXDgNdVlubir5F+
	 ijnliJsjSU/yMStlt9pXUI3P5nR/yayD1xF5aWoriUnAMGKV8vvkOZFx7DREBQozo7yCy
	 IflKOY8E+WBJNSU/tZWUB2eUdHFxsbKrsGmvwaCcwCM/Nz+v22Fr2ukVsoH9b9sgSXDqO
	 VpI/GwIM42Im07yaq5xh3JulI2/ISoFSP95n1hDvpXiS5KLfAYnJVpWBRck5pn4zTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0VhaJy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1745606A33B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0VhaJy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64BDC1F00A11;
	Tue,  8 Dec 2026 01:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693415;
	bh=+eX2FwuKdNE3Ji6yO+v+RJ1kxxe8o3z5KxQKms86cp8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=B0VhaJy2rO7nBYSx9Goc2UA+62soRdzMa1CTatFiPFYVx/jQ0ji28w8vqai+2sDbO
	 EYq+Dj86/YDX0ayxu6yNzisy49zB40MfwrObrDykOpbzRLEJ+TnthCVqm9z9VAal1v
	 Zbzt47fQhfNLwaPiK6DqsAuz9mp9P8ckYrmXwRgLcyNAhd3tmhcYbXKw3owUh1biim
	 EE4XvIvjWmbOqBThhB0PCpo3ylBw1jSY6YyPUaEK5n0J4nGp0E/nf++ePevjMy1TEy
	 DkLIMkBfvIbaYRk9CM7wjKuUAKN9UjlePCdqRtcr5IP88yVm+RfhQLU5jDcCtDCNww
	 MlGAiSP/+8ZkQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B123800466;
	Tue,  8 Dec 2026 01:30:15 +0000 (UTC)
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
Subject: Re: [PATCH net] net: cirrus: ep93xx: fix the probe error path
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669341390.393359.17512882995492990218.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 01:30:13 +0000
References: <20261201-s2p-v04-v1-1-23946f9466c9@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-v04-v1-1-23946f9466c9@mbzuai.ac.ae>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: hsweeten@visionengravers.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, linux@roeck-us.net,
 miquel.raynal@bootlin.com, linusw@kernel.org, krzk@kernel.org,
 jeff@garzik.org, buytenh@wantstofly.org, andriy.shevchenko@linux.intel.com,
 vkoul@kernel.org, nikita.shubin@maquefel.me, arnd@arndb.de,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 01 Dec 2026 02:57:25 +0400 you wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> ep93xx_eth_probe() maps the registers before it looks up the PHY and
> allocates the net_device. The early returns for a missing "phy-handle"
> or "reg" do not unmap them. The error path calls ep93xx_eth_remove(),
> which does nothing when the allocation failed, and does not unmap the
> registers when reserving the memory region failed, because the mapping
> is stored in the private data only after that.
> 
> [...]

Here is the summary with links:
  - [net] net: cirrus: ep93xx: fix the probe error path
    https://git.kernel.org/netdev/net-next/c/24db371f0ed1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


