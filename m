Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984009;
	b=DmMxLmwFKhd+bON+nzsCXOYHQrsLWh0DN+XOazIC/iwUkj0UpZfx69E0akzK61h58L/C
	 4YRUxqjTDOBZ1lMMFcuxmjDLUrMfesAIG0tx1QUlnZ7QnxlCYS8u8SsLzbzFYiu6WYZ72
	 ABHEMVvYAvrzlLqmpTVAsygwJJ1Hbh7wskFIJ47u4oHsESS2ynwDbgaH1SVgu9Ac1UeMy
	 bViniTbb6ynmsCzEjaY4FZcXoylu5JRxE2UvgISiN8fRZNTGfI/siABOfWBjaR7wD5rpQ
	 IIbJgKI2TPdWjRDXi2Kkth2H8WyL7rHz0l6HUsWzHd22wlr8YCyVCKJoiqGBK+gA0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=r9ZAgyjvrB1Xqebcp58mXAcUZww1bOTKBIqeGdrpC6Y=;
	b=Q4V2Q6vQZBzvRi2ZthJrVfp2dZNbOPfo6liHKJwueHD2djMGIWBX82WM3KHgN9MBdQts
	 92zbJoKyXTMxvvKlzdmHXPOIodqLDfUzaXms3VT5DURosjCpF9uDeemycAiVzCC3b0DPQ
	 0kWux7LlM/JkIeynTJXm2VH4C1eqvWNzLx6VVIlwVnAsyTJ9RImJZ6XyvYJqE2ybsFSzz
	 2Ou4L554BpYIbJ0r+DiMYbvM2vmDtUq0rgOHGV3FGQZZTs8Fs+DH3tTS/Ia4/6lGnO552
	 4A3vcajj2/rmFOM6tjcvuo4vQwUZBSigffuyu/m+xaaVVQ+Lc+UDS0ndmaJg1MAtfDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gz/Dq16d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D269606A33B
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gz/Dq16d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6BE1F000DA;
	Wed, 23 Dec 2026 00:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984008;
	bh=r9ZAgyjvrB1Xqebcp58mXAcUZww1bOTKBIqeGdrpC6Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gz/Dq16dCJePItLq5swTeaVZgFXdKmYke7qNusdB6yMk+LMpG1wF/TePomB/avAxP
	 1nYe10pDS4zP+2JG92W8tw9w+E1prGZVR/kCEvf/NoYtI8dyJ4BzfmzJFN4Re89lGM
	 DAlXhxJviK4g4TxF4c+C+gr3xbPQUukNGUKGI5Gl3kPrR6WyDNTEkGNCiERkdneT96
	 4kNyZI9mOavSI7salQ7bCWMnJ1GBuZ0tTadI3JbLjtC54arXDOS2AxITEU+tZPG1p3
	 3YkWtrK2m+LTo8UYJeHt+r8qNcasbuRcYZVoSWjLmoO623FmRU8lojauzVTMU41EKT
	 oLTPcfhBGA8nA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC483808236;
	Wed, 23 Dec 2026 00:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net v3] tcp_metrics: replace reclaimed entries under RCU
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798400728.1355307.7188772349225417453.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:00:07 +0000
References: <20261219002655.12016-1-parri.andrea@gmail.com>
In-Reply-To: <20261219002655.12016-1-parri.andrea@gmail.com>
To: Andrea Parri <parri.andrea@gmail.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, kuniyu@google.com,
 horms@kernel.org, jakub@cloudflare.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 01:26:54 +0100 you wrote:
> tcp_metrics_hash is shared by all network namespaces, and its readers
> hold only rcu_read_lock().  When a chain grows past
> TCP_METRICS_RECLAIM_DEPTH, tcpm_new() reuses the oldest entry in place:
> it stores the new tcpm_net, then the addresses and the metrics, and
> clears the TCP Fast Open state last.
> 
> A lookup running meanwhile can match the entry on its new namespace and
> addresses, and a TCP_METRICS_CMD_GET dump on its new namespace, while
> reading fields of the old entry, which may be in another namespace.
> READ_ONCE()/WRITE_ONCE() on tcpm_net cannot make the whole record change
> at once.
> 
> [...]

Here is the summary with links:
  - [net,v3] tcp_metrics: replace reclaimed entries under RCU
    https://git.kernel.org/netdev/net/c/c2db7ff6d88e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


