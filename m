Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352013;
	b=nM9/PqU6YitCaJwX49PyiciRFyb8o/yKIHedQQ70j1nTib6vZxo8HPmD+ZsPWcHDR7Jw
	 XIZkCbhX8F9exTrBMKXCs3jkJXJXsNHtQibWu2stz/eoVvqYxozAho7lN5uAQqZ+vYzC+
	 R/529MpXWWCDE8yilCzgb7TmqbFCVM8T2LzXiLKGIqjvxAkyO+mLye0O+Yzu66DvxOvX9
	 M6obhiire0m4n4wFyJcJxmz84S/9eNJ1l5M154nh6H9CWnR5+hg5GJjBRqRn7YTHCn1yy
	 1DpnZgSJedB7FeOrocueoBh9mg/ZDLBMHpB8upqWPOm0LwLHG8+KH4V2eg4UMY0ON1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=bcPu7UI9bkhMozEV+VFi04/nBWj+RISw/krv/+CKV+o=;
	b=tiKPzIl5VuzA959ppxXOAnApJZIqhtvzwIKj0B9xvXkPp6aaxJIgZQp/PMFlGrwKGjX2
	 kItkpdV69MCYRdQP75sLgzGgZczp4J9zWQ3i9GlCkaxexmzAMNDlI8XOpTkEcYI7Fo10W
	 SLUQve/Hw92d3yGnhFtZS4xXeh+eFJYeixSC09Y9e1LRuG7UqcNf778izTtR9g7lAY6c1
	 roif/Hk4pFrBUx45MBvRP3MS1LPppf7YAW2kFu5boZG0yW8e6EMDp2AlPTZBQrPeUtAbA
	 P9GrwDiNZWeEGRKW0IRVElA0JDNC4fEyijQRDRaE+DEXOYDReq66DNqAsdvvwZmsrKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8ZJT91i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945EA606A333
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8ZJT91i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A38A1F000CE;
	Fri,  4 Dec 2026 02:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352013;
	bh=bcPu7UI9bkhMozEV+VFi04/nBWj+RISw/krv/+CKV+o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=T8ZJT91iZQAcTvVJbd+kZZQUc5m0rg+fVu9i/sEOQefQkhDiBozA/9BKWyGlpfZxh
	 zUV+GlQxgN9Ob1b6nKsTMmcKp9FJBttnEuOYLeq4x+rbRjc2rFge4L2zh63I0NABtR
	 DaqWe3wk60BLbTSRt1iDj5jS8exunBofuKck3tt5mIfNJOuPOr57q9WTTihRPJy0b5
	 k9dxRevUJn64UjWqWCRKye0Pd56A88FUgObUQSRppIBQTX0hdTv6Dg8D9wNCvpY7Z0
	 hNnonFumVBevgY4JDf6cKrgWRg8W+qv0FjwIYFQ5O5Geki3tMufJQM/pFKcrL2ksTC
	 99ppxpFuxbtPQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA3E3924A6F;
	Fri,  4 Dec 2026 02:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net] net: wwan: iosm: clear the MUX pointer after freeing
 the
 MUX
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179635201165.779478.7058128616399429781.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 02:40:11 +0000
References: <20261201145553.14624-1-davidlwesten@gmail.com>
In-Reply-To: <20261201145553.14624-1-davidlwesten@gmail.com>
To: David Westen <davidlwesten@gmail.com>
Cc: netdev@vger.kernel.org, loic.poulain@oss.qualcomm.com,
 ryazanov.s.a@gmail.com, johannes@sipsolutions.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 m.chetan.kumar@intel.com, mail@maciej.szmigiero.name

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 06:55:53 -0800 you wrote:
> ipc_imem_cleanup() frees the MUX but leaves ipc_imem->mux pointing at
> it, so closing a netdev that is still up uses the freed MUX:
> 
>   BUG: KASAN: slab-use-after-free in ipc_mux_close_session
>   Call Trace:
>    ipc_mux_close_session
>    ipc_wwan_link_stop
>    __dev_close_many
>    wwan_unregister_ops
>    ipc_wwan_deinit
>    ipc_imem_cleanup
>    ipc_pcie_remove
> 
> [...]

Here is the summary with links:
  - [net] net: wwan: iosm: clear the MUX pointer after freeing the MUX
    https://git.kernel.org/netdev/net-next/c/162373b54c7c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


