Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659016;
	b=DTr+ws2hsIKVXMUNWcjaYaYLFPM+Ds2dp1EGjCgFZB7jMJnvk77taBJ97JzDFEG9N+2d
	 gewlDzvqTtYfGDq4Kzl0UvBBJXZAuWtJwzFn9QPTTqQUGl9fyVQ1Z691kdDe4KPWZ0vlG
	 BiVUHJ21QZMswpdHO+qlopfnTFYe1rB/uc6Dv5Z5Cz+pc/5T0iXd/S/2nfR2WaCxKQxGn
	 Px6+NT+Avj1pUHIk6iGUbnuE0NLnFbnqD/jab2hMKfuKr3FdMtoSqjqTjDQm6swTLcQZe
	 LZ+V+i7v5p0sZZ5DNZF0ZiOjVTkheH27Ksi2BUlZC22QTAJksQOlGFjpceRJbmULqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dDwkm8Cf7oz9s5X0UjpumDyPVXxQ/ZPvNGmAwdDYJq4=;
	b=zMqaTJObM/WBMdBfOBDOSeV1OKakuWczUUEIm52lncZ/51/7kt+BTvA8C71FdsBB9iPe
	 PBZmNYMTMWuzARS8J7A0yxUkm7DC4hThaw2gxjkHuCwm3R09b+qkSJUBK+eUKYivkJ/IS
	 Rr21GDoix92T79kWpNgVzJWdt06qAgg+DcbsPzk2pS5xrWrni3CHzlCRH/3pT5RmuHKAi
	 YeYOakrqDMO6lT6F8eBhtTlFQdsjrfEIeYPBZf2F/tkGjqkviTlB3s1OUQMOF4zqz8eQI
	 LZoQLYH/cSrB341WFkvtIFE17GNR2k8UPjuqJW3s4Wl0wINtiWAGBbpWslLFo1BHNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8A3ZTmL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A48606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8A3ZTmL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430901F000DB;
	Wed, 30 Dec 2026 19:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659016;
	bh=dDwkm8Cf7oz9s5X0UjpumDyPVXxQ/ZPvNGmAwdDYJq4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j8A3ZTmLxdP9RCQKWloEvnT+OUP7+77gxyolfaFL5AfuWyLUuYOZ5BSFDBVylnLcb
	 ZsDcgF4PRLJKeoPdPg/iIm6wQxE58pxeOG5XymmxltN/Kf9Jodxto7KIrN4yIiduk1
	 YZkn/SL4mKUTOpZ7w8OiCEL/kMpVaddG5tHbhgUH9ozYsF7+X8YnR79dtT+drE8GVv
	 hIWk9521A6tvlbLgLBj9RNJGqMWXCnE88jqSKutWZ6CcKe5WbXQJzzNNo/L6Pjpw1L
	 aJWFQmJfEZxRxZ+fZE/+tESh32dg3leYDFQe8DROT4zgJ0gTG+NWobdiujqdsRhv3F
	 dNtE1+j0FWTnw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CF1E380820F;
	Wed, 30 Dec 2026 19:30:16 +0000 (UTC)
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
Subject: Re: [PATCH net v2] sock_diag: add missing netlink_net_capable() check
 for
 SOCK_DESTROY
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865901478.3646847.2590636663295384736.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:14 +0000
References: <179812661787.534350.11514455391684247176@gmail.com>
In-Reply-To: <179812661787.534350.11514455391684247176@gmail.com>
To: Asterios P <asteriosp98721@gmail.com>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, willemb@google.com, davem@davemloft.net, kuba@kernel.org,
 horms@kernel.org, ncardwell@google.com, lorenzo@google.com,
 jiayuan.chen@linux.dev

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 17:36:57 +0200 you wrote:
> SOCK_DESTROY ("ss -K") lets a process with CAP_NET_ADMIN close sockets
> that belong to other processes. sock_diag_destroy() checks this with
> ns_capable(), which only looks at the process that sends the request.
> The netlink socket may have been opened by a different process with
> fewer privileges, and that one is not checked.
> 
> Use netlink_net_capable(), which looks at both. Commit 90f62cf30a78
> ("net: Use netlink_ns_capable to verify the permisions of netlink
> messages") fixed the same problem in other netlink code. The check needs
> the request skb, so pass it to sock_diag_destroy(). The target socket is
> always looked up in the netns of the request, so the user namespace that
> is checked stays the same.
> 
> [...]

Here is the summary with links:
  - [net,v2] sock_diag: add missing netlink_net_capable() check for SOCK_DESTROY
    https://git.kernel.org/netdev/net/c/7778b2c26cd1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


