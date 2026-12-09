Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793612;
	b=TPXOBDLmimC0n/YTUvOncaUPdfMRQp/TXPSS28r7SOYSxor71WXK8/8A0PCRYh25U2XQ
	 SQ0BT+/jmJhYjNsR1RMZGH/Gu6PLukakLiAwZUw1gS35c+i7MYLEyE4YrQ5B/5cZ5x6HD
	 OATUgU+h2+4pPY6WNHiCleysGWXIHsis0CEE96tAKQjjKbn2EVmMt+dDKuSqefsgLNjSP
	 ooOBgcpomX5dI/UPHIb6/dhM9eHUHrLxATHoBjwUDogMUBaGLjdNDiDiOmcZ7FAXHuvr6
	 TXb0MKZ7KOmbvd02/HN9ar2sN9Kh0ZoWd9rsJAoA7wQjZie7cHe0+secdQP0RXQSwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793612;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LA6TQvX9pVmjzXtDY3IyCPn81qDUWaTwvLXgq4mLXXE=;
	b=LF+dZu60/JBJBzUDgMh/IhnrfAYcX7N/I4So49z0bAlaynycCGtQp83cAtlv0ZK/X/TA
	 RTOBFz/65x9DdrBlhSfStLpbVZefqOkYfeAgMiW1UdrBH2hT5CiD9VcVrZfeMMPFivE3k
	 qusuTeiX4w++KE0xs+fN90cubbmw53O2BSIk/WPcoJTpFivbpmg/x9vNfqJhxKcC5d/J7
	 nBOA13TN/+T4qPai4jmXi3ZOOBUp4h89SeFMAFLzysnICTbE6+moelVYzMnelidGyaDkS
	 7iB06LZZxgOhNWxzFNnE/DyFAmn32oj3sFxlyubggqLb5Z61hG/nzuMrRMjsOX3VCJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSoRA5v1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E23606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSoRA5v1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD86E1F00A11;
	Wed,  9 Dec 2026 05:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793611;
	bh=LA6TQvX9pVmjzXtDY3IyCPn81qDUWaTwvLXgq4mLXXE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oSoRA5v1UWUAyDBlBXlA74N46Grm65r/iTPl3sihysCR+npFbzc2W9Xk8sfZgBUhK
	 RAGTeNJ8E+1fw3FjutizoO73RHcExrkPZ86dPhnsR3VfGG+LH8j79AYcWJnmgBy7BC
	 DCcdg73jPsTLelinARMBeZ9ZjUEpvIQXEJISma0hlFHJFS/gAcdPAVLRxUYmMawVzB
	 pUHGdjNaH1HEtctZAFu7EDM9H41QpNq8Qd+p1A1GAwpcOzvLzXkNu3FhQiD09vF1GL
	 +ttE1fIqETPU+B2+Fff1MI1ZCvBazESuD73mcMzXe9bwzq50MQmtL+1Wg7FmWlPyJw
	 zJQ22OserhkHg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D233808236;
	Wed,  9 Dec 2026 05:20:11 +0000 (UTC)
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
Subject: Re: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679361039.1636849.14829357390372792331.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:10 +0000
References: <20261205112906.1410872-1-kuniyu@google.com>
In-Reply-To: <20261205112906.1410872-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kuni1840@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 20:28:54 +0900 you wrote:
> When SYN processing races with shutdown() for a listener
> transitioning to TCP_CLOSE followed by listen(), skb could be
> put into the backlog and processed later.
> 
> Since the cited commit, tcp_add_backlog() calls tcp_cleanup_skb()
> and strips skb_dst(skb) to avoid costly refcounting.
> 
> [...]

Here is the summary with links:
  - [v1,net] tcp: Don't queue skb to listener's backlog.
    https://git.kernel.org/netdev/net/c/5fa1d7b4f529

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


