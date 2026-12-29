Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510809;
	b=aZ0Hft6aD3ObCZ+37xMYM0jQ8y/8mw+r5KmFHresT+rhKG08wfSAPgzgasSv5+JLyqyZ
	 uQJKWlGch8HQkBMGWvYDW0UrzLfSf7FbAQSg5GInBCr5i2UDUbvBlEt3k7EaThwy692oz
	 1iYRL4z9pm8I/WolcwX2RsC/vi7EokuzxR8tB5/NJcX++UmKBxgtYihfVp/8px9taibF5
	 lrvu6l5ml7k98aCnkDgJs+efTFERo0XS0MZuuOYrIkJzQVVgcM9UNVDIgyFZOCAIMbyPV
	 Zvz6vgJ761RFNN3lEjuh7iIaevDMzTuGXc2+tZbitfJuV8Ntsf0pVu7r/E+A8Wnvh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3tWxmTmzqW8swRD+qARHw/2xWirkAemtmAFqR2yhRg4=;
	b=EbhFDBLBiADVW2FS9Uc9Rfb29osgbO61Hm6Wdjs/dsrO+nw0EYUxzE8r8ezsEFjrxqEp
	 LclsOhny75wEjwtpwnBqcLctXELYndeKH9ubtXA1gM0RrO1MBJOvJz71lxfo6eJ//DU8T
	 Y7Iu8w626BV/sHX5BIehuBy/c3VH+vlmgZ9aODq7OjjGC5fhCjDsV5bupA1s0DkLhqSCJ
	 TJ6eZvyIm5g33pbl339o2qPfznwoInnCdTADhml931OwQfzKwv1l7Dz5dg8Bw6TjBaTA7
	 RRW72Xn8P+IHHB2F6vTvHsXvXp8zY1XMt3XIwpp0MjEQEuiZEk4fSK8ZpDukRXk+VYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTKg0Ft7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A05606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTKg0Ft7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13A21F000D9;
	Tue, 29 Dec 2026 02:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510808;
	bh=3tWxmTmzqW8swRD+qARHw/2xWirkAemtmAFqR2yhRg4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cTKg0Ft70I9BOUeONcc0pCmXqkx4LIpy9vyulxdBrl7fdjv21t6G6HzKEncaTeCj5
	 +MvQucXHUy+BybrqPJ7exIcDDNQ2wZnlFrFQIeDrTEE2WUg036n4c9vmtCpPA/uwMk
	 R0q6PT9WdDkX/28KzXOgQfACffIT51EZCq6p+4xhbG7U4i+fyetMkoo0hwL82L+UWv
	 7TyoTIeJWTBDGT5/YUVIzmw7gWP9ppwHK/kudhm3UjgV5/vtcLTZWpwxU9VxsDSvZ0
	 dyxUgusurIs0xDNg0gSrSsA3QtcSea9Vzj1zd0PmuO7yBL6oH5cmjnEk3pfaT9FKf1
	 bYs15Y+CtG4pw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6DE2393106A;
	Tue, 29 Dec 2026 02:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/3] net: xilinx: axienet: Fix teardown after
 failed
 MDIO setup and open
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851080754.2124538.9433615621854240939.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 02:20:07 +0000
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
In-Reply-To: <20261217122704.3807004-1-suraj.gupta2@amd.com>
To: Gupta@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	Suraj <suraj.gupta2@amd.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, radhey.shyam.pandey@amd.com,
 michal.simek@amd.com, linux@armlinux.org.uk, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 17:57:01 +0530 you wrote:
> This series fixes teardown bugs in the AXI Ethernet driver when MDIO
> setup or ndo_open fails. They came up in the review of the XXV 10G/25G
> support series [1] and are split out of it so that they can go to net
> and stable.
> 
> Patch 1 guards the MDIO teardown in axienet_remove(). A failed
> axienet_mdio_setup() leaves lp->mii_bus NULL while probe carries on, so
> unbinding the device dereferences NULL in mdiobus_unregister().
> 
> [...]

Here is the summary with links:
  - [net,v2,1/3] net: xilinx: axienet: Fix NULL deref on remove after MDIO setup failure
    https://git.kernel.org/netdev/net/c/147e8a2b8845
  - [net,v2,2/3] net: xilinx: axienet: Check device reset result in ndo_open
    https://git.kernel.org/netdev/net/c/2ea8f69f3359
  - [net,v2,3/3] net: xilinx: axienet: Unwind reset state on ndo_open failure
    https://git.kernel.org/netdev/net/c/178135a27fdd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


