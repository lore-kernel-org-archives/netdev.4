Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352009;
	b=avBaVY+7P1MN6qOSNq2CSx9XFubdNp/3PLjFoisJUM/zARN/Yn95cegFKplDB2O9+5wC
	 RkmG0/j5th19WP7JIXCChuuueZNB+yLgmM+gZzdcfWH+pH7ZgIaZ5yz84rGtDedDkLSJB
	 0Th43ZFc+8IHipFl+W9/0ohvkr9MZHBybWcZfPR3++KQLbuHFXyOu6NXX1HYJLimsiUD6
	 R9RSJsWlkusVnbW7D66vAKmyr7PX1w7leMSjuY3/hQYUbaecB4co1a+6zVq+EfoeTt23W
	 cJE7fUiEC5+nhyAomsR+3SgM82gW0q2o4vlFH09HsQjiOZja2rz9kxBKyK1K78bKazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/qd8ww3nJXp0dI7a2TtIVhbsSDLtZLl+7mVA2W5LQJA=;
	b=wO6MkG1Tn/i5ZFwOO4i3lUJQNtkn/VRAAa+SndRcfHmunLOqJQbLwHz09PVNITzoR/4u
	 6FgCoorUZN0cDHQRjXI+IHSLKDdfXQ+8sVkxHHI/lVMJya4pT+5uZrVk2jMPmJEj9Rlt+
	 udeTBPURbSile4EMCFIXX3BAN8U6t+Dqtag2IutTFd7kEOw8qKvtwK+pPFnHUs4HsRser
	 L2dGh4XxKmav3/IJvpAa66/emmjL15576qCM5Puos/BuZXV5W25XTkdbkHTJmTNP9jPy4
	 u78j6gTcMsx2ePIQrUnLg1e4vBgN7RIQ5Rx/ieYHi3DLxUrY4EOKPL5x+w3AzvqALfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SI2m2L/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E4D606A322;
	Fri,  4 Dec 2026 02:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI2m2L/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01BD1F00897;
	Fri,  4 Dec 2026 02:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352008;
	bh=/qd8ww3nJXp0dI7a2TtIVhbsSDLtZLl+7mVA2W5LQJA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SI2m2L/xbLRuIxkrabYalyecRxim3lf7IfVTft2xXpuDnbWtFNHGUeaKEQZZez5Gk
	 iTqNJ/GaPNiF3ecYR0ToYCCXv7Q9Omaz6tvi6tSL6KBu81nsAj6/P5cY0WveU5Xsey
	 EPTuEezPtBv8cZur7z2g7gWNHWl7DpfxLX9jEcuawC5SNhoB7yeZJYQTbhvyysJPGL
	 yx2803a2ilqQ8BhGZiRhcVpYOwqkTrD2B7D4OfbHZtp1n3ray47QMBZ2ZhfpVLukfi
	 rjkE/DChauhWS7yoKERMelfAtdue6VaBGR6frI3kMYoGqj48WX8dlpClsZdEZGCN+/
	 lntcPzFJ4KlqQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B933924A6F;
	Fri,  4 Dec 2026 02:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v5 0/5] net: hix5hd2_gmac: Support fixed-link
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179635200765.779478.5238477765524710726.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 02:40:07 +0000
References: <20261127130729.1263920-1-mmyangfl@gmail.com>
In-Reply-To: <20261127130729.1263920-1-mmyangfl@gmail.com>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, shenjian15@huawei.com,
 shaojijie@huawei.com, devicetree@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 21:07:23 +0800 you wrote:
> Support MAC-to-MAC link on hix5hd2_gmac. Also add and support mdio child
> node to suppress warnings when fixed linked, as in macb.
> 
> v5:
>  - fix bus registration for in-band links
>  - check NULL for priv->bus on remove
> v4: https://lore.kernel.org/r/20261126005524.4156940-1-mmyangfl@gmail.com
>  - reword in dt bindings
>  - register MDIO bus manually
>  - skip disabled mdio child
> v3: https://lore.kernel.org/r/20261124002442.19414-1-mmyangfl@gmail.com
>  - use devm_*
>  - split mdio child node and fixed-link
> v2: https://lore.kernel.org/r/20261122230134.3366017-1-mmyangfl@gmail.com
>  - add mdio bus child node
> v1: https://lore.kernel.org/r/20261120031026.1371052-1-mmyangfl@gmail.com
> 
> [...]

Here is the summary with links:
  - [net-next,v5,1/5] net: hix5hd2_gmac: Use devm_ managed netdev and MDIO bus
    https://git.kernel.org/netdev/net-next/c/5ab0e8e68684
  - [net-next,v5,2/5] dt-bindings: net: hisilicon,hisi-gmac-v1: Add mdio bus child node
    https://git.kernel.org/netdev/net-next/c/78638eb25d04
  - [net-next,v5,3/5] net: hix5hd2_gmac: Use mdio child node for MDIO bus if it exists
    https://git.kernel.org/netdev/net-next/c/870d4d8b9e12
  - [net-next,v5,4/5] dt-bindings: net: hisilicon,hisi-gmac-v1: Allow fixed-link
    https://git.kernel.org/netdev/net-next/c/a4d772518ef2
  - [net-next,v5,5/5] net: hix5hd2_gmac: Support fixed-link
    https://git.kernel.org/netdev/net-next/c/6f266cb4425a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


