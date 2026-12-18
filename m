Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631811;
	b=Ba/WS19bIEbam8Megg/oej/TFRWW4SkOBiqfrajwRVs/yTAgrW+rKi6hBVylfmpbb+dD
	 GSNn3HF1brXpe5IY61o5Xl8CkG+zMQkGznx8ywI51+iRvNb24rPGJ7UupfKAz2Y9etFSo
	 V7CKCfTEw2orpb/zXyZ6Pv0UdU8dWkEruxdHHmnS6nU6rbEPZcIxqvsH+MxR9qyr7DyKW
	 EsYQiKIJVBqXwH5vbLKE5vgQp1SDWS7rizB8gWT2d3gtVT/7A/q3U99nEzJdJjZEE0imp
	 E9s6lbe0saSjsCHDx/VOaoDPKbJhQmvh99lKe1nrLOgQFwx9Qe+RM8PEJB6gO4evrxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Rn6LB48K22lXNSVo4LmB8kwazn/MaPhuqx5DrXqouzQ=;
	b=J4+jNvq8qjFB1RpzukjGiwisUqkYFub/UbwnNE43P6pQXN+Ms6ERsE6LDvDJRcFEzm4I
	 7zlV+p0Bk54ySf5Qz9fr7WiaaksjnM1Z8hMCR73dWrruQw8VK0NcYZ1tm3K+uZsrPJh+D
	 Z/ez4L2/I0Erf7ew9Vvr6PsaNxz6aZRoxb9tbn8XEM96Qa5ZQL2eQzfpMsO7XrHNwMGfw
	 jyflwVK4E9DbQOWqB9I8zmACENlYH/q+WauaDdWh0j9BgDiuJLS7d0UdZXslQ1KDb4bIj
	 r+F+LUBk+iwyxEIYS2gJdVaImNGlJUzBNyHeS1K3ICRuno0vpG0/DsY9FNtK9lQeG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwJ18Lck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9790A606A334
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwJ18Lck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9C81F000D9;
	Fri, 18 Dec 2026 22:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631811;
	bh=Rn6LB48K22lXNSVo4LmB8kwazn/MaPhuqx5DrXqouzQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GwJ18Lckij6eTkjR/77DKiYMrAzPyz0rv5yN4vIQS7bmlefxYZWebJYmrfjUARJNi
	 myOh6VEPwuq8r0gZ8rDxF8HLSvRIp1UJ0JO7LCK32ebRSlc0DN4U4Dzbuo6MEXBusH
	 au9U7aMrUbihIikWE5MHh1ow+8SNzK/NByp0Es6cJ8SDDGhxdU4ZwLWHPbxUQ0vGkE
	 Hrd39XKpusSp9xcuE3KpOWzDCevLR7pmx8SWGiTU5oF3QvIRdsVbczs4ZtIYeURU5I
	 Fj1kH2jmcUknelij8N9I/O0vuRIl/WfsUN9nLKxhOgNlhZcUCbyLRz8X7BzMs2NZOp
	 aT+JnY9Z5aKkg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AE8392ED5A;
	Fri, 18 Dec 2026 22:10:11 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net: phylink: minor fixup to PCS handling
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763180974.1981821.12011162646757522070.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 22:10:09 +0000
References: <20261212181250.1371335-1-ansuelsmth@gmail.com>
In-Reply-To: <20261212181250.1371335-1-ansuelsmth@gmail.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: linux@armlinux.org.uk, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vladimir.oltean@nxp.com, rmk+kernel@armlinux.org.uk, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 19:12:37 +0100 you wrote:
> This micro series try to fix some very corner case with PCS handling
> on stop and replay scenario.
> 
> They were reported by sashiko while working on the PCS series
> and confirmed by code analysis. Very hard that these happens
> but they are cleanup worth to fix.
> 
> [...]

Here is the summary with links:
  - [net,1/2] net: phylink: prevent PCS polling from restarting during stop
    https://git.kernel.org/netdev/net/c/7e4a85b8e54a
  - [net,2/2] net: phylink: honor the disable state during link replay
    https://git.kernel.org/netdev/net/c/14c5f61f93ac

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


