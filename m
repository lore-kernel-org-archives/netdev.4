Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868018;
	b=Kl1MCIb+egjgJFUuefMFHFmc7ZaBqsaMgT8Oxh/GbCaLiChhWi3Il9/jqU1RY7XDjG7q
	 7jUFAReYqBq+4iw21bmfL2rbkI/lRRN1lYxAJklltY5/takgdLiaxDlu7slKHz+JZ7swd
	 W9VFyeZWKwNG25znTU4nLxefVbF3zYuyJ3Yxeh8bhLIZEJr3DcblAOyiCh6yDOV55ai1y
	 OzrTW7VmTO80ZEtcmjzK2W0/zqLygcgwx/rTK7mjm1AjLYeimZjYtt3qwutlUCAeclK6+
	 3yZQFwPb6Y5istlUd2207N87xtswXrVzHub57Q7KTT1ZOR4pUC8MSuf+XX/wFAJcCxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=PDdtjMdOMNqjH3pzsAilQ3FpF9Ebx2Kam6MKC5faMEo=;
	b=UHlNzigZekt/VMdSQSwRZrioL8iwpmls+5fLzm6aUc04Fv+KIlbZobAsAq3jvABijCxK
	 e80mrwqtgcKjSmpxn9p//fwlIyQ2R+wBpAnsd4yZSQxkJzk4M9jyF5ty1NZ/B2E3nWp9n
	 2keGXuT4tPe2LpOw3BAlyqPA1thLLH5hjlTffa9sDvtu0/PPxbByHmQMUkTXZ/72Mw2NO
	 hFV1egsRERDs5y/V0ntjwDSPHudFYbRsMyxxhJyNi1RIhnRrOAg7zs84zhHCwDOEfEnbN
	 1D1ezzhwjYtI+e9m2xTRXiWbUE+iGkJ7TONK3pzOkkSS71QIqDu0kPwhQo9H4ObQ7IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvbp+Zlw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96C2606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvbp+Zlw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 726A21F0092B;
	Thu, 10 Dec 2026 02:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868018;
	bh=PDdtjMdOMNqjH3pzsAilQ3FpF9Ebx2Kam6MKC5faMEo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Dvbp+ZlwdEtzwJuDqkhQzh3FhU6xLx/jG6K3y0OqKCy8NTAjwi4GdgpYROFOEFVA6
	 0dbLKFL7xHuVticZ/d448ncg7Vi4QE5ijrsnUg/KgXLT3sZM887iJ0IxjVo56kWsmR
	 BdMvSKAPabmI1TTlrgnDao+cLiquDe5LxCbpzLCHnW9s0SndlK0pAKAL5Sdl/PFYh9
	 UhFECfQ7fkuckvJ9blQe8gKdnn9Bu3nDeVjd5naUwBL3Yb1hOM7nG+72lrliTr9rxh
	 dbJ/nBJUR77mXSbDrtlBgw/xtfhRVOh8x53zAq/HtRpYYzyT6t4YsbFE8YFSwmLwl5
	 cClg7okoz7hrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A9E380AA52;
	Thu, 10 Dec 2026 02:00:18 +0000 (UTC)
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
Subject: Re: [PATCH net v3 0/2] tipc: reject invalid use cases in
 connection-oriented client/server communication
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686801689.2759726.12998415688092341377.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:16 +0000
References: <20261207051503.97059-1-tung.quang.nguyen@est.tech>
In-Reply-To: <20261207051503.97059-1-tung.quang.nguyen@est.tech>
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 12:14:04 +0700 you wrote:
> Patch 1 rejects implicit connection using service-range sent from a
> connection-oriented socket to a connection-oriented server.
> 
> Patch 2 rejects SYN sent from a connection-oriented socket to a
> connectionless server.
> 
> v3:
> - Patch 1: Correct the patch title (SYN -> implicit connection). Correct step 2
>   in reproduction steps in changelog (remove "client that binds to service
>   range").
> - Patch 2: Correct step 2 in production steps in changelog (remove "client that
>   binds to service address"). Replace msg_connected(hdr) with msg_is_syn(hdr)
>   and use msg_type(hdr) to get message type in while loop.
> 
> [...]

Here is the summary with links:
  - [net,v3,1/2] tipc: reject implicit connection using service-range sent from connection-oriented socket
    https://git.kernel.org/netdev/net/c/c6a428a9770d
  - [net,v3,2/2] tipc: reject SYN sent from a connection-oriented socket to a datagram server
    https://git.kernel.org/netdev/net/c/9cb17d13b7c6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


