Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303006;
	b=QeWb/2H+2by3iOWv5qtxxvKTHBME/jVQhmCTdWjQREpqBIrjlGFvRODxWhgnUxV/ZJIv
	 yRZuySYeb475ihEAPQOImK+2vqRa2aB31XMoqOKOETa/3W4IbMHhLqJ9aNP5eDpW3uT5H
	 CxUo/SbVqy2RHggMQnr9Q+X4RW9iDlGVpecx8E8rBXsIv2NQJyda16fJvRScTb6o5Miy+
	 gsFZALEs7lhu//yybhFN1OcTkxBOouu6AemIpYfp+k/aShGe11H4bSWal4NDacFklAVMu
	 tabJsbnWOuuLlhtCxE23U89vA9hVN4VI9wzqhLZKUcO1FIBAKd5hBizKLoBjYz28pSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lHyI62a5jWtWuERYQFeo6D9kf7GhEWjenMYtH1Rkkxk=;
	b=TWLSHe3CjeTpW+Cu3yn8yBz10W1CNnGs2mVQ8Ko8KvhSNJSDJ+FRazHc2GsX5iz+L/Tm
	 2bZM+DcINtpsQe/elW7XpLK35jN9bXrWoieHHb3p5C1Z2ftsPXX6HHYisgS35YlSb89Xd
	 dy+fF7lYXRWaHJezzt9NVQGZ0QdnJMOGSN+OYR8ZUwkSGbu+pJcYXCl1P2hZ6tO8Fbhos
	 8Ai3YtPxgN2eVbB+CM9dWDUtrr/FSF+WxT5OS9uZeWOD3fG4a2hVNbWkaD4gmqqFpB+U8
	 wp6lt7u60qplLbfzURUzX8HOkQUfCW57SK7yshiPJYWrW8QoBnw7vQKvDah/gk218Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YU4nrny/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E4F606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU4nrny/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BD41F00936;
	Tue, 15 Dec 2026 02:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303006;
	bh=lHyI62a5jWtWuERYQFeo6D9kf7GhEWjenMYtH1Rkkxk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YU4nrny/1Oceh4+XoSHjn7GSA/2rtxscKxI5paMRwHxIlD1YbU3o/t4/Erx021bXp
	 0pWD44In0vSqH5hhggLNN/ACWXJrutHvbK3tumCQayMcgSKJjxJmaENNxHzOUj0byZ
	 cmTqPU177Fo/Pl23B0CzrmvYPAunFsvUyFqJCyC+shy4OTiFzgtSmmhYdf9twJz/Nq
	 jBTq0zxLAAV4Chg4zj1I7NNZ6HhESA94+YGfg/06A5z3NchG7x8iU3EEzoltwD3ApG
	 fV/i5/egVcnLUM6VTTFl4nc3sabCzwF6JPr7jX4BANBaDRXZblTqk3KY4lHU69HhaY
	 /sI24ThhTRKtA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59ABD3805CDB;
	Tue, 15 Dec 2026 02:50:06 +0000 (UTC)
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
Subject: Re: [PATCH v2 net] tcp: Fix MTU probe with zerocopy or devmem skb.
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730300515.3814665.755948438155718687.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:50:05 +0000
References: <20261209033521.2368394-1-kuniyu@google.com>
In-Reply-To: <20261209033521.2368394-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, kuni1840@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 12:35:17 +0900 you wrote:
> When tcp_mtu_probe() creates a new MTU probe, it allocates a
> new skb with tcp_stream_alloc_skb() and clones payload to it
> with tcp_clone_payload().
> 
> However, it does not clone uarg nor propagate skb->unreadable.
> Also, tcp_clone_payload() compares skb_frag_page() when merging
> adjacent frags, which returns NULL for every net_iov frag.
> 
> [...]

Here is the summary with links:
  - [v2,net] tcp: Fix MTU probe with zerocopy or devmem skb.
    https://git.kernel.org/netdev/net/c/5ba85acbb577

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


