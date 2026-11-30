Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055019;
	b=LYEBTBH3w7R4da9j1d/UvDJuHkyGTgms/5Klb1JqVY0w78CCoEQkgg7Ve5Cm9RfuDBxx
	 khbQNixaImQTQdNe+hglWa0ozkWq9QFdoh4CO8zw9wwxRDlkoYZ6YiA3C9+M918HDUtdn
	 jldJ3B+YeC2bQm56MzmOZMcOQSpjccIU5M0AFQahlwIUBYb2HbG11abzfjKZo0dc/da+9
	 5ctb6P9mVYDjUoMOJVBffaOPE3p2u2y2yw4wzXC0cfCVIzVS+s84jz9dMYgbuf7QaMygG
	 Arb83NBTVAfEYrMigfzXbkVxFdTFask467fOvzHTaW2PZ1VKyWz+Oh8sBOwD3fr8Cwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055019;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=66Qy4eEkTaoCzQY+L2AvxLCfHPgyx6ghPPvFT/2Vpf8=;
	b=VDDbKL2YeRP+y7ppYN45mv3Be0VMMZL7ITPxpGvE2S4YyM8GsP3gaZu5i+P8G0peYP4A
	 iA/P7L6rQl9T4qc3CZpxy9cpK77QjxR44mlI/iYVCFlQDKhccgMQIzw6NxmdMXTpg6yxY
	 ejMsE52qrREiGEMTzPkiZq4f+rUAa5FUI+YWvsGu61OiNhzPgXjgFTIuGQrqSfEHn+e7d
	 MV3Lgxl/ZmJAot5SR9Gt6OYwEsXU1xWLBkMk6xspSG49gd4Wmv8+YOxPvJ7CzNBiwZEiI
	 pnK1wjbgyZ2t9XHa3l9IUDZrheCCKVnNgFycVbm+RvB2WwhhzE7KQvu7NnvXma8UVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOMSXu39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE38606A68B
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOMSXu39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6C21F00919;
	Mon, 30 Nov 2026 16:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055018;
	bh=66Qy4eEkTaoCzQY+L2AvxLCfHPgyx6ghPPvFT/2Vpf8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UOMSXu39Mh/GbkUb6A5AELiYbo1oxVVjtGz+uKI1cuIjIQRc2lqzAnLm22z4EhRjE
	 3yTRCZHm6keuAP2oG4n0UXFCWIYkmxvwBTbzRSbqtWJUsO26mkwjR9HTW8J5rETYqw
	 dBQ6Mn/X1ZoGFb6uVinbGVw+mJlanCTy0AqfzQQGp0TtbQedSH4scCwpv9FdjaeL1O
	 o99oMIPTKRvdHxwR6+hKBpsDibZVdDq+AcRINKQGy4Nyz50XVO0dZPCG7L8MJsrZh5
	 wmVqy+i4vJMWG7AB19STb3Zyo5qv3kDGbl+Lt/i7N7aSJqjwDzPephbSiYVc3ELFtk
	 5cBzyDR30Zz2g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7170639E4DAB;
	Mon, 30 Nov 2026 16:10:18 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: fq_pie: clear memory_usage and flow
 backlog in
 fq_pie_reset()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605501699.3403811.6862151874785785087.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:16 +0000
References: <20261123184602.386372-1-edumazet@kernel.org>
In-Reply-To: <20261123184602.386372-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 jhs@mojatatu.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 19:46:02 +0100 you wrote:
> fq_pie_reset() frees all queued packets but does not update
> q->memory_usage, which is only decremented in fq_pie_qdisc_dequeue().
> 
> After each reset of a non-empty qdisc (dev_deactivate(), parent purge),
> the memory_usage reported in tc statistics is too high, and once it
> exceeds memory_limit the overmemory counter is incremented for every
> enqueued packet.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
    https://git.kernel.org/netdev/net/c/911e929f07d3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


