Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541207;
	b=YOUWZpFvw894QESHYQKmcEWcVgtw8SZab47bpeNdPHtQxmdP//JIncMBwBr4fPFjUeNJ
	 ZC7ZFPOcfafCUxvsXe8IVRoGWusSyVrwk0EwL1Uv7HRV13ZQe5asjgn+ki7ZOBUvb+azo
	 6gYf+OAhJClD1w7D+ZNV61FD0t0yyU9hfvmqj1jS17zEwLwYBlHO4cLJacptro6/RP1GE
	 5EM2g7Ew0sALbN2cGSCcaT74h3US9kAzUsSJbGEtnLPls2LpDkKDjjpnv2Vfx6pTLDfFe
	 GqdanqI9NeAntqAgM8N9prJ49lLxjGdttRg6WsNU/Rjll8sBC9KM2JKqRx6pgr2odKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=w+cfDCR4QkM0/ZSg+Wwc0ieincl5yiHxF/S0+ORnjl4=;
	b=Rbh/pJL0GUsh9C7ZsHPNAEccoSB2DNdsMlRb0e0J17hJDdhQmnwLXC1WGsGgp7mOKY7Q
	 Yuq9cgx1YOlK+xARxLt5neBN4T92Y8AClVs7B+e/ES5+u+lvU7UdaB7JztTi3aBc3ktLr
	 OyQXtEhOk6QNRd0fO6ED/ML5fidv0YjYJsuyMZ4QREKOsh+OTAuNAv3GSPs2DqOj7QJ6b
	 wg/PFU7EvH5N1/5jxCPQILCzE15TJgZjDtHW4omBilpnF65h9W4EuzxeRbDAUwQBrP7L+
	 /8YnJkSdnyWQpNP0Ynwd1nF96Ux7cLhKY+p5TnFtax83WYwcKYwvk3nsmui1GMxf7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3P9aoZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C3C606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3P9aoZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD9F1F000D9;
	Thu, 17 Dec 2026 21:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541207;
	bh=w+cfDCR4QkM0/ZSg+Wwc0ieincl5yiHxF/S0+ORnjl4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U3P9aoZGt0DUUGQkYLL/8y7R8Vu5ru7MeGa1E7UUJqJwtnLaoOWwFcpNsyDUUrGSV
	 J0yb+YJV1vpJ/KtYSB7I4M8LXZ2vBCHGTxpZB6zXE0h7aDqbu1auG8L2bRsIIP/fWY
	 cJjoVhuW4SiQley0J73p4YPIjMCziRm0EdvO5vMjujmma5Ic8OgJmLWPWe29pYKteR
	 KlB/n1lq+se/KeCssmxNDQ+6zlzKRk7Vdbfyz1NWZ0Fh1WajdmFAnenZnxKhoEHH0y
	 cN29j0lC7nw1n18ZPsP0m60Fz18AFKKmAaA8buhnvKz2VrJfjXxPMuub3veFuC712a
	 cEJZNvyDIkWSw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 330E5380823D;
	Thu, 17 Dec 2026 21:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] tipc: fix memory leak in tipc_node_xmit()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754120574.709237.6883041265748842629.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:00:05 +0000
References: <20261215072335.137323-1-tung.quang.nguyen@est.tech>
In-Reply-To: <20261215072335.137323-1-tung.quang.nguyen@est.tech>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 14:23:08 +0700 you wrote:
> The following memory leak can occur, as identified during code inspection:
> 
> tipc_node_xmit()
>  tipc_link_xmit(le->link, list, &xmitq)
>   ...
>   _skb = skb_clone(skb, GFP_ATOMIC);
>   if (!_skb) {
>    ...
>    __skb_queue_purge(list);
>    return -ENOBUFS;
>   }
> 
> [...]

Here is the summary with links:
  - [net,v2] tipc: fix memory leak in tipc_node_xmit()
    https://git.kernel.org/netdev/net/c/f1dc90163e7e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


