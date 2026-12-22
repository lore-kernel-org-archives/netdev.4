Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977408;
	b=nt5kZbK6PbArtXAjhzHmJO27pd3ey/zoSmRF7ORJDn2ChSr4gf5UuuJzr1ApZlMkrW/q
	 f0ih2hulvaED8iguqgWnRvVJ8XmoJ4oxOphoy5ny16g12PoKzDLvKjfG4L32vdq+LzPPt
	 DBHGXbVLDNesLVgTIMjmTXV1PUIggv1eN3GqV0JFBHBmLrZCNF07GegQBFPxvA+lhztgM
	 52p3N/7SobkH52AkhqkgiXu8qQ+svwLJEwwUWJ3PT52RQ/ho0b9DO2QhMV4IboeINP+nD
	 vjZoO/dDK2KWT3/vgKErCcTeQpaj74OE8Z+3p11/qZoUUq3xylejy2w8fHzYHX5+A0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=f5JSla08rO6lyT2y8OItDTaYskTlxerSyj9azyWGSPs=;
	b=vVrKaX5QBjI2YCFE/f8nN3fz8TIQ4YyITzxMyxxv/SGtui7AzqyvzxSzybwM5D6RvwjS
	 Ny8tNXGQP3lGq8RNmc7VpRYfas8iYnjirwUa6K1L2+n4u4dB0QmC00uCF21mv2cQLn6fz
	 DPB27fEA+kyw2e9LAl9c1X03RNhfi+55YmMLRo9dX/yb/L+vSN1mLPZbc0/JstpefT0YE
	 3hVLCMlWl+QTdn370MePfpRtrTu7X9zWQgD0IHWtE1B0rQ6vFwZj/M9GfEVcOR0vdDD9t
	 faiX1o58K10UrasjZX14mekkQDuJkbieEeOLJxLo6aKkSeaq2SHy1v1iHRqwtgE9tuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeAQrAmC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEAD606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeAQrAmC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36E21F000D9;
	Tue, 22 Dec 2026 22:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977408;
	bh=f5JSla08rO6lyT2y8OItDTaYskTlxerSyj9azyWGSPs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YeAQrAmCvEhKi3nehlOiHMpduYT1f+KPCllzx/p1JkqXy8fEG17cgi3DsZuOuDsDW
	 gjuRp+lLrhFyr47BmGzti3kUrp2hGbPHVDfzUm3O586/UnhjwVsS5eA/AvDlAs0x7J
	 Ae6aaDgCmPrJwS+aNQwzOthV4olhbk5foutkUr7eDXRqMslV1WrZ5znSsUt2ISCP2e
	 CkhPHXqvGiVmhyv9a7aOYPW/588sxvMxzLNAsblsZG5tGIhUzOwsvBhJoNyXY5ZmPu
	 nbZ63ZmfSok0inZ0C45tz7tqFrNqT81KXj7tG0flklxneYz5XAFMm5pDyG3zDM+luX
	 0aNKTXRJKPNVA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E9B3808236;
	Tue, 22 Dec 2026 22:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] dpaa2: assorted fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797740675.1311904.10222329420264108293.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:10:06 +0000
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
In-Reply-To: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 chleroy@kernel.org, linuxppc-dev@lists.ozlabs.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 18:52:43 +0200 you wrote:
> This series contains three unrelated fixes for the DPAA2 Ethernet and
> switch drivers.
> 
> The first patch fixes the dpaa2-switch interrupt handler, which passed
> an uninitialized stack variable to the dpsw_get_irq_status(). The value
> is also used as input by the MC firmware, so the stack contents decided
> which IRQ events were cleared.
> 
> [...]

Here is the summary with links:
  - [net,1/3] dpaa2-switch: initialize the status variable with zero
    https://git.kernel.org/netdev/net/c/ffc99c21915a
  - [net,2/3] dpaa2-eth: determine the needed headroom after skb_unclone_full()
    https://git.kernel.org/netdev/net/c/666d5b819e2a
  - [net,3/3] dpaa2-eth: increase the timeouts for QBMan software portal commands
    https://git.kernel.org/netdev/net/c/e753a0966003

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


