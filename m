Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658407;
	b=TULRdfon8KlEbz4Yc80mK7jbIRmIdEI6BE4YK/PXemgyEPMyAdy1TSvlrmouZH1Ex5N3
	 itmkVoMko1TwVhzU6eTe1bAWuOn8xTIDxNKM8CSf+aEfJsGJ0gN2QbiuUbxNSwroWXQ9S
	 LahaDx2kLZYxEsV2J7LHTcfu0TF6uv2jJIz/BJ1bQlxx3Of57KL5ugk0v+loAtf3NvLn7
	 j+MeBzGRPBMB4+/36/BjzxYif4uy2Cjzeq1s2gPIfNP8fDCxEAOuqcOr+TaeIhWvc7goj
	 QrV6nSEsyKqLGpsBO5cOURxmrtXo0JrwJN2YHVqziQyC6Lm7hiWokOKlChB3P4I7J+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=a8vm7ysTjjLPdEnJNL8In2tAwCmopBQ3hff6NpqPJHU=;
	b=arRFv9kys/1EnM0C8snicH8e181n3EM5D/7+xoIwAdq07wc2dzIZz3lmEEchkFQd8EWr
	 faUuw1jwH3gCk77NPTXe0ZCjRHy/TOVQag0qi9qdfgLKxuEpWR20VGCc/joonOrgjhpiY
	 TbfVzhVgBAzMqQaj/9Ih91dUJDQCdZFgOD0bPp9t+TpMOwFIUdv733DHwXpooO+B6+fDM
	 8bPbCafj1aRlTls/uYFutBTW/O7IoTZAbMiLAbDZF4evLLD/KnmhJYP17BtstrN1Qiub8
	 JmuYg5OSBM8MsO+YlWQ9O6ownFpyOPxc4S74Y6nz67p3LLPdtT54sjhfsFDsG8x2y7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOb8sz8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD05E606A690
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOb8sz8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9CE1F000E4;
	Wed, 30 Dec 2026 19:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658407;
	bh=a8vm7ysTjjLPdEnJNL8In2tAwCmopBQ3hff6NpqPJHU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WOb8sz8eE/rrp/AzZtcP1IBsYYlQCMjRZrkiQw908zv9WadU20ViiKjZWtqZtZUVh
	 F33okjt6gs4QRyiVFfywOEWu19xmUtvx6+iS3mnxILrWmraY5xtcBXS/ICyaO0557b
	 evppADLoUHltQKDu6q6iQv2VaJjrsXqBDkY8RnYqoUclPPugJHXVqvcY3dxuYBTQGC
	 j7INxu8xdNPOfzQWXREw+E70+GklJgb/4eyemsjm+Gd1lTQzxFgL0aRVZPZMqmKakw
	 n5G/cJrp5y3yrDVcuxgF1m4wfJvnaysANvASOZ+YpL7FWX8WKDK/84YPKwwvBvpDIE
	 kb2M5AE9QfkBQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C94380820F;
	Wed, 30 Dec 2026 19:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net v4 1/2] net: bound IPv6 checksum extension-header
 walks
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865840603.3642763.13318648738353060557.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:20:06 +0000
References: <20261225103919.2552792-1-shawnq1@163.com>
In-Reply-To: <20261225103919.2552792-1-shawnq1@163.com>
To: Shawn Shao <shawnq1@163.com>
Cc: netdev@vger.kernel.org, chunjie.zhu@citrix.com, xuanqiang.luo@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, xen-devel@lists.xenproject.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 25 Dec 2026 10:39:19 +0000 you wrote:
> A code review found that skb_checksum_setup_ipv6() did not bound its
> extension-header walk. A nonlinear skb with a long chain can cause repeated
> pull-tail work before the packet is rejected.
> 
> Keep the walk within IP6_MAX_EXT_HDRS_CNT. The existing -EPROTO path
> rejects a chain that does not reach a transport header.
> 
> [...]

Here is the summary with links:
  - [net,v4,1/2] net: bound IPv6 checksum extension-header walks
    https://git.kernel.org/netdev/net/c/9b1ed5751a0a
  - [net,v4,2/2] net: test IPv6 checksum extension-header limit
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


