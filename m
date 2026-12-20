Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779408;
	b=prDF5J2/r0GkxwxF2dJu0M7w7eeYbHvO981QghodtcJZyQiIeByDuFdHPtZ+B0YRfZRb
	 8ZvP3NJ+E1PFQt0UBBjwkegLQf/o3a51EFANHtAHgS+KXb0fZqFtlmn/hWzkoJDdmke2c
	 ZOC+/4j7eqRAq56uA6uCHj4gCZZmwFxBeNUFTUuJn5SAlv/+jhReJNMyYgg+k8Uf8O3c4
	 yvAxlRWEMnt5BxPPyIdjG3jHOmLMUCRRR4bHI0zgiOGBuhthYMtO1ofC9Tc0ODHEl2QFS
	 dC/YhnKwkHG7KsttQdG25sGk5H17JKfPV3S+fhrZ4vAhtIdm8L6fmbw2CkOs+AgmG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dbxwJg01261iPC22cbmbfMu7roGNnmHTrTkbYgZTN6E=;
	b=Nnkgr1qooe+bH6zz8qZf9VJHgngNxs1xSSmS6IlBYC5H/li3GL0jypGYmlxYwhYTRokV
	 ZnGKLvTBbpJCOULQpttiS+Gqqsi1lk8jukRnzbkvnnC1Xr90kqWkp2FwUtPomfv5d8def
	 ogop4J2F92nUOjjBIEyHAAhucUuPN9x7MOxfCEavwl7EOxkxl6TbJ3ozq4985lHMxNYxV
	 3D+l0FWwCbYYFF5v+fPLWV+wM/wsCedU+z5ynXCSArMRF5LMum6jAPh0z6pj+PjNxM9jE
	 2rCgVJF/Og/0CojCJtO58/KadPEIamWScAfcKL48yG0N9q0fXHgL7ULJzRZkbgjgcQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYgNaRdn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BD1606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYgNaRdn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B91D71F000DA;
	Sun, 20 Dec 2026 15:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779407;
	bh=dbxwJg01261iPC22cbmbfMu7roGNnmHTrTkbYgZTN6E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oYgNaRdncQeiLVy78Dtny9cXJBBsCokyeEYG9NJuNWrmHrlikGLQpZCzg7jRsIZoM
	 UnQX4jPTMVdE36zg38B5R5QziPuHx+2yXyNHlhzrzaAkeD3RD/clac8Zp9UpkLNTzF
	 uT+3URmYrJcKc+JgN93GAGWE7IzMm/JjJBZjwfUBh9NPS9KL3bz0/uEtjthDT9kVyR
	 x3l6goEcz4i/OlVa9P26Pue4xdRT9/cm/XaH0Ef6dgz5hLr++iNJP7Lp5qUat3QLF4
	 uEz2x8jCos6kv130uEvvXqTJOrQ3UdhkWgSgAdigsasDAK/HR0uUlfetr4peqPvkmy
	 apFNH7Gy8zFQg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC7A3809A18;
	Sun, 20 Dec 2026 15:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] ipv4: do not let RTM_GETROUTE replies carry a
 stale
 skb->dev
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179777940651.2821431.13156348131748982027.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:10:06 +0000
References: <20261216182437.466120-1-edumazet@kernel.org>
In-Reply-To: <20261216182437.466120-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, dsahern@kernel.org, idosch@nvidia.com, horms@kernel.org,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 19:24:34 +0100 you wrote:
> RTM_GETROUTE requests with RTA_IIF store the input device in skb->dev,
> without holding a reference on it. Two paths then hand an skb still
> carrying this pointer to rtnl_unicast() after the RCU section has
> ended. netlink_unicast() runs the socket filter of the receiver, which
> can dereference skb->dev (SKF_AD_IFINDEX, SKF_AD_HATYPE,
> __sk_buff->ifindex) after the device has been freed.
> 
> [...]

Here is the summary with links:
  - [net,1/2] ipv4: do not leak RCU protected skb->dev in inet_rtm_getroute()
    https://git.kernel.org/netdev/net/c/8f1c606d6b1a
  - [net,2/2] ipmr: do not keep skb->dev in queued netlink route queries
    https://git.kernel.org/netdev/net/c/281e694ee7e6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


