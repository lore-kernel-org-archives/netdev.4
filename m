Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730819;
	b=gmbSzBNrm1eEf2kpw3KTTBKC3kPAeXqYoCVH06fDDo6+O+bYyN22eLt4C5O0SrMEBvhH
	 tus4uyZxtzfHRzndDnXykQ2zLnVVteJoq3HVDgyyFXoGs51RoY5ZFtmmgW2judkHwlmki
	 aSFXJNihaVqk6I+xGnEtdI2lEk3g6cRyQfiZ6a7BoYaPjM5W7AyXxcF6ehNpvVvj8Npmu
	 Fs/9y/uOY7FE4TwK28JmrtfPBkz9jAGZ6Q87Mj/hWGlvslGxtpgF4vpkLD8qR+4799UMs
	 VYv+b5TKZp3EjwbKQ2Pii2KUGLSpJSaBtOEkEadGtw5uqdMtElXTkkI31hlfcJE6XNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730819;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=e4pbTyWSc6eD8zvUHxustvjx//XrCOa+QB2R0K7UgXg=;
	b=L01qx1t8lCa/IwlBav7hlJ20z7m2CA45xnENvsq6iZiZkNYEprG2zXHRLwAPFbUFB9IE
	 Eppxvyl6d1dlhib2I8khL70zby0j55q+sAggQ8lulCys0YKI4TKWZJaut2qt6F3TtBD9l
	 Qehp/PpEnSGHrdW6aNCOH+Awla3mIh57IMb9kuzoGtq0AN5ShRK9giokav6rp8A8TULtC
	 fW24n0+yoMKQ1Q+mMVIgsjhDRcei5OfOZLNH3uP9Or/zQn0FbCHDyEWnzIj9jnJfX++zR
	 WkcMO1JfK74RzM4huks8bk8FRiY72YDp8ooNYZHF4oNKvQNg5blEVAw+OfAToeJfcrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD4gvJY5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6463D606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD4gvJY5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014BD1F000D9;
	Sun, 20 Dec 2026 01:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730819;
	bh=e4pbTyWSc6eD8zvUHxustvjx//XrCOa+QB2R0K7UgXg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DD4gvJY56j3YTq7xcBinvUjbIowXu1WIF9ILCETOVlY3aji51mZ/F0Ih+kmPGqSd+
	 HVhCkwoIv6fhxwoOQO9U8llpnjKvrAAR/91pbZoG4pJwNshVabj4v8onIAIGMVQJeU
	 XZ8zyFSqCE1mziKusCE0P49zgsBLRNvoq6gwgOvwGDd+gmj1iFS3tNUYXDr8rTUhhL
	 EVH0msdUyqzu70d26kUeGpVIgdoBIG1+1xZdsGOCiiYee6U9SdalOfU9uKbzdd0JDl
	 HlNqCywafu7wDaF9T1JIJ7H0PtQZLlcc0zNQTaOTTQT0l7sSTWQ0RTS1ezn0tfVhUD
	 ZmvtLrbKOJpgw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C6D39D5FDB;
	Sun, 20 Dec 2026 01:40:18 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: restore IPv6 operations when reconnecting a
 reused
 dual-stack socket
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773081750.2565756.9705810014859971395.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 01:40:17 +0000
References: <20261216155002.361760-1-edumazet@kernel.org>
In-Reply-To: <20261216155002.361760-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com,
 horms@kernel.org, netdev@vger.kernel.org, manas@hacktron.ai

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 16:50:02 +0100 you wrote:
> When a dual-stack AF_INET6 socket connects to an IPv4-mapped address,
> tcp_v6_connect() switches it to the mapped operations:
> 
> 	WRITE_ONCE(icsk->icsk_af_ops, &ipv6_mapped);
> 	sk->sk_backlog_rcv = tcp_v4_do_rcv;
> 	tp->af_specific = &tcp_sock_ipv6_mapped_specific;
> 
> [...]

Here is the summary with links:
  - [net] tcp: restore IPv6 operations when reconnecting a reused dual-stack socket
    https://git.kernel.org/netdev/net/c/a970e67a3d50

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


