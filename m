Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734411;
	b=Uv7nKmWyi34HAA1aM1yAOuo6oQdKHQ2AoWZj5iAbbbWsaFyXjo2MgBB0aZK26tKrtdBS
	 OYCNIZbjQovVTn41gslNzq+iaQupmyQ8QkgYrUn89vN8CzOhtK6NIphYjxL4ZWaC2x147
	 7PSZYf/pyBF60zzz7g/zrnKpL4DoxYQG3PHEAfnIqF2imOu1pQUJhCUltaZLbo5aeAnen
	 Iz/FO0wOWNmR7gsAjnr+xgtAZ4IXBVM20djgjmXzkUtRMJ7PcndJAkgG6n9iSf3BtfcWH
	 DJGdD855PavKFMd+K75KxeSP/W0HNWxI6dCN3knHatHvMHqkZzeTnBxIqbB0LfTHPvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=F3bZy9cIHs4i0nM9wfiC6gL7o8ubPU1JJieGBwLUrec=;
	b=m00aXNHc9Rf3RdXtiES2hK9M7UTNWEzwdB7/fkIzBCJCVgGsuBB7gZLewyuNMVMENJUD
	 fPd7Y5GO9QHgVCF2IO0rZ6YpcJyE5pqjYa6FLZ2ZD8Bja4Z3TjURYSWdanY825Fxjkh2X
	 X4vrt56SWeNA3WBTt3nWP+19FcW/8fXl3E2A3rTGQnwNmNZ9anIGpvdjBgQ/y4NX6stvY
	 yPn0n0z1r0rUiWa7NqYJNmQYmXu28scNNjRP3qJ/PtwLZ/KFMIfwmvj3N3s+tJzeB6OLT
	 32YpXmt6SfbpPd1PkVPa+gAXP1C0WatjoAIQnm1NiwHiVjs/16TJTi/i2gZ2cdHl3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMQf8BZx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF09A606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMQf8BZx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB801F000D9;
	Sun, 20 Dec 2026 02:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734411;
	bh=F3bZy9cIHs4i0nM9wfiC6gL7o8ubPU1JJieGBwLUrec=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NMQf8BZxj8igyigi3VR47/B4qBlixcL0PkQrUPUcqtgxuYZwMgLUxpMWb6I1LyfcC
	 5AE1Jx5Pycy4nuysDEp0HJhJP5fBBxFyyZMng+yQVckosWMVsArT7cmEHOmoxgMsbi
	 xFCG6OBS5cL6RvAejdNLzFiz046csUUoK5wo8HMUaE8IeMgzwZiLKFDIMZC+mNqtJ9
	 /t2YLXjlq+3kzkwHaJMjMV3uFt3DE/dl7pMOncumc4Nrxeio1WxeBe7ISGZGoaybGK
	 e00/EIxSTxSleuajN4fYH8PRATbacpVYXY29KzmNKKRq3CoRE8eCaR76KgAm3B+7Hf
	 uG6VdWKLqOF8w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32C8439D5FE6;
	Sun, 20 Dec 2026 02:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: altera: Don't leak priv->rx_ring in
 free_skbufs()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773440983.2583897.2291444881783689202.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:40:09 +0000
References: <20261217144423.28133-1-tklauser@distanz.ch>
In-Reply-To: <20261217144423.28133-1-tklauser@distanz.ch>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: boon.khai.ng@altera.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 17 Dec 2026 15:44:23 +0100 you wrote:
> Free priv->rx_ring in free_skbufs() along with priv->tx_ring. Otherwise,
> each interface shutdown causes a leak of priv->rx_ring.
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
> ---
>  drivers/net/ethernet/altera/altera_tse_main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Here is the summary with links:
  - [net-next] net: altera: Don't leak priv->rx_ring in free_skbufs()
    https://git.kernel.org/netdev/net-next/c/6b19e0f7c44c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


