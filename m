Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006612;
	b=p/AhsxgQh4I4iUBMdK70i3xGwPpna+HRhoMMvgXkq4Br01CmsOyraslQu+XWo/Cx3FLi
	 USkXRY8DYDjXZZjZuiVFWawClOcVPQbALWQjNnJvjem/1zoYKSA3IjsWdFOhafFuD9Djf
	 Jx3nLxDDw7RBuElnNv081mYmkcmdrNO/nzgtLSUYLNsBCW/VbgP++8iZhkRqgBXzixRyI
	 muHoDtdbmCQhqikif+/i2dAW/ssK6t5UjOuAwMOEVbMTWQVs9KffWpLv0dlRxHrte0ccv
	 rdfLo+jMw8+hv+B6QOEg48HKD/ZwYjpn8mcRIxID9YpfA5l71NsFJdIC2xJBIMu1JQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006612;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vJlW5x3klwHHx9hyKOkfJ4aCNVGzHi6NtuEblMaE0z8=;
	b=GfamH/qsSeRBm7YyYoHm9tSGxeB6oyYV/2+TZ1b8eq+3+lCpsgdgXKz9IrKAI7isLSAD
	 LIPafsVEJ7MbBKrpv422zTv6hvpENWTx8OUMndOOrhO8TN/zsGbMkTagmAV5hw6/QSYmh
	 8TAVXR9EXqJlvAyQaQxPj0DpqhaEqxIq+3wWlq2ErxZyvkJ2H/zxzJrNJEYf/xIKSxYvW
	 RN597S9XoUH9e2vjGY+USih5rMThU7Ho/zbfdENcyiWY4vQs//njv+TTFy7TxPblfXaqB
	 0Scw1jVgOIsLlaJesQ8fHCADurL0dNljN6+L38ccnR/imsKXtba+FziMeXthoif7U1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YE1CWKfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8310F606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YE1CWKfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2653F1F01566;
	Fri, 11 Dec 2026 16:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006612;
	bh=vJlW5x3klwHHx9hyKOkfJ4aCNVGzHi6NtuEblMaE0z8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YE1CWKfnTEEDi0XuRpyW8WuUkneSFszF73QavaVmLGcL0ZqDz28gVds10pQNW3d9h
	 msUAcfTV/g4+RY8g+EF9nHICvccWzyJ8frF59oly+/WBN9TRQryIhCoAbKOpX9NTRt
	 UBWWO3/kkwBfaiRfirkxaAzmL/2s9Yp7RRtWgfKRTYnf3rkzr9u6NEwgYg53xSDPxg
	 21o+7EW6ZuWDGrHswW+6EdD3+OkOXPWEggcoBtfyGL+mvhZc0VEs8Qg7F+sJIPMIPJ
	 3Rw+fo88NQzL1yhuWh3trNFP4F1LfZaqRsWgxb603BWSG/QtM0bBHlr+Pr2k+1DCMf
	 bdCNyfutSrdJg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC96391B055;
	Fri, 11 Dec 2026 16:30:12 +0000 (UTC)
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
Subject: Re: [PATCH net] netdevsim: fix use-after-free of skb in
 nsim_napi_rx()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700661089.784872.11599387956530008360.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:30:10 +0000
References: <20261206-b4-netdevsim-rx-uaf-v1-1-d314e4a9b303@gmail.com>
In-Reply-To: <20261206-b4-netdevsim-rx-uaf-v1-1-d314e4a9b303@gmail.com>
To: SeungJong Ha <engineer.jjhama@gmail.com>
Cc: kuba@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, leitao@debian.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 06 Dec 2026 20:40:11 +0900 you wrote:
> nsim_napi_rx() reads the skb's queue_mapping after skb_queue_tail()
> has queued it on the peer's RX queue, where the peer's NAPI poll may
> already have dequeued and freed it on another CPU.
> 
> With AF_PACKET senders on one device, threaded NAPI on its peer and a
> 2 ms udelay() after skb_queue_tail() to widen the window, KASAN
> reports it within seconds:
> 
> [...]

Here is the summary with links:
  - [net] netdevsim: fix use-after-free of skb in nsim_napi_rx()
    https://git.kernel.org/netdev/net-next/c/36c60eb4eb0d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


