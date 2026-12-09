Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793615;
	b=3GqwBa/co05u5JuaZYQ3etYTf5J5JI2KNTCBb8hfrz0X6wAsIZeYwnQOsZBncHv6tg0L
	 dP2mFSJtQ5SwmZZtPpok70bhv+x5oBZr1voir5jdpQLOOMYT+j44NSGV7dE6pvXwyi2HK
	 yLf0nJEAnz76v2xPxVv/5UTr1vLgF8dflfaBDsFUlm5hp8APD/a5Iqe0dHOsjW84N9O6m
	 wlo8joX6H+PxmRt65DTLknm4JMa+V9yDc2OhdzFpxMBGxjvZpOWKLLLrcuG7aH4jOGAqa
	 LHhW9qNmFLbrIQ/DGcW0twwWGMURPEjUDUvyg+Dq7PHWALed5boO6X8Y8qA4xqT8OsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793615;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cUkQfMNFujAUhfye7vBXcpyFgJFbYRjQBmLGtM4asxQ=;
	b=3H3BPap6xRRlesMbbNKkggH12yY/fDc2i2gM0xFzbIrMMeucCjVSYYsqqVoAjvUUn/0G
	 IwChyAZCSvq0SjLY+xTduVnMs8iQFhhwQTrcd4KwTRz942jVHKkRAay+9yiTQsay1ZqRq
	 cuLQUVFl/CY7q+Ud8O4j6mJLb+b+654j0lTwNzXjetu19E8mYpo0Lq6yQGqBjcqGR6Ysa
	 zXLrugP7LH/Rw5aMk+QW+NEwhKDqMQCVmGxXOLd2WN+nP6nzI8MN/SVWDKP2TuPrLkn/K
	 WapbSjQayRQGVAgMoMXFm9OSn/sOXQBBl1ErjOLuUwDJsGnuxPkMEk0nr3OWdRPNu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB5E0cRc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D02E606A68F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB5E0cRc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E006D1F00936;
	Wed,  9 Dec 2026 05:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793614;
	bh=cUkQfMNFujAUhfye7vBXcpyFgJFbYRjQBmLGtM4asxQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LB5E0cRcR16b4QtuvWoeGxP1g4lHO0lTUvyQDpf8qr9ayqEDocWp4djBTpESLb3lE
	 GpDzs9OjJt+tAN3iSywpyU3hWdo/zbj92+Q5nBgpThYSELWN5Kj56PlZSQ4nsjiGjY
	 qocRFR1pZ1FbOVwtIRsaxmmr1vGd8NQVTp+OVRevMFgE4EWdX8p+W5Zfy9/LCrDk6q
	 SA8WKTL3CNkM9ewy2jZKRm2NCNT5DUiav/ikZBsTF0A02D5xKAAyAB2GMGtr3CO5nh
	 +5RmVBg2U0ddqYFrd+ZWWNueyJzhssqUWP4Mkw5OfW271DiHp1SmoY5FTOJqbAg1B8
	 cFldrJEa7ijtw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B113808236;
	Wed,  9 Dec 2026 05:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net] net: sparx5/lan969x: don't report host FDB entries to
 the bridge
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679361339.1636849.5206936219896035431.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:13 +0000
References: <20261204-sparx5-host-fdb-report-v1-1-6fb6ec0f9b5f@microchip.com>
In-Reply-To: <20261204-sparx5-host-fdb-report-v1-1-6fb6ec0f9b5f@microchip.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 UNGLinuxDriver@microchip.com, casper.casan@gmail.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, kees+treewide@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 4 Dec 2026 13:35:18 +0100 you wrote:
> Since commit 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for
> managing fdb entries"), the driver handles the FDB events of every
> netdev in the system. The entries of a netdev that is not a sparx5 port
> are trapped to the CPU as host entries, and, like port entries,
> reported back to the bridge with SWITCHDEV_FDB_ADD_TO_BRIDGE on that
> netdev.
> 
> [...]

Here is the summary with links:
  - [net] net: sparx5/lan969x: don't report host FDB entries to the bridge
    https://git.kernel.org/netdev/net/c/8a1263432522

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


