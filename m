Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730871;
	b=qCPTHFeKfZBhU4FjioCx0HcHn9lnYGWwgaLY3V4sfVYqsJhaDubgpRLMMQl2ZuJl3XXe
	 T5xeFyiyrKW19SdeJ0LS9xHQ6Ri6HAy7Vf3SSALaw8l9hvUpw6I2QD5FpIWBh6dx6W+xi
	 YhWmLLMugJy+GBpdAQGE64P2ty6X+djrLWTOUa0AQahGX7a5TT5JHPz4GNhG1YSJnfJ+y
	 Af4PMRm3AVEKLFiaokLaDa4YDCc6k5j5wvOlVScDr4Qt1FqyWOQ8WdCzObrmTB4tYjYCh
	 v7C6UTukCqqnyWVE1+ERENWi9mrPcOgqNzIL7gTDHHhN4YPFMFimn9JhEJos0bCjwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730871;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1ad6aLye/L+NqV3oTQ0HDoeWuoQrF9favWdUSQbcgMc=;
	b=S7rkQDvG8h9LLANCAgtthMRmNcdUC5Z15a0XEfKYL8+wVkfXmGYyQKmCdAxvXg5Wcq+4
	 pn+oclsFo9AJ+1QE5lAVTryxE/a3idqsU6N+7M6d0QJCrkJ4HHl4Y9pj8K45byRHObLpy
	 xFYkiY1TnhNqyRCoxi0SirKpNXn77I+rWt57dTtCsUcWeEgfilRq92MBxCKbHpZIiaZZf
	 AE2tbPebMgR0BiltsxAIYC1ol4jLl+5X/LzfhOQEoB0IpvOztl16p/BgxBzuK+ZEb1sgX
	 +LO6zSto9izVOC/uB6LWzCLbFOG3dme/Iop9pIfzLn+FAVbKP5T2/yH4sRw5/Ae8A0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+hKan88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65353606A33F;
	Sun, 20 Dec 2026 01:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+hKan88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9961F008B4;
	Sun, 20 Dec 2026 01:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730871;
	bh=1ad6aLye/L+NqV3oTQ0HDoeWuoQrF9favWdUSQbcgMc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=E+hKan88zCryvUsEbPqI+V0ORiCXD/bVDhYniam2HVN5Xp97Sk50HO3IpO7PYuWm3
	 YU6Ehh6UB/As//kiPqTk1Ty5UHHHnVkyPLVj6dz6HAVRWp7y3Ri1ZIQmyZOTtNT+Pw
	 EJBEsW95t7xitafJEaqAgGOPy4kvL9krEAj9lE5YEoRhxtaZWy6QnzJDOMCAAkNoBH
	 W6lJKifF0j9OGTg5QE2tXwua8iMAsiyOgockCk6I+LNzuadLc2PTMB5E2XXWoEAB/z
	 zRKU6co5Wox3OFt1i0GGChekWKrpkZcLn5T6cJkPtnk9Ai0hLfiRO711n/61mpDOxL
	 EhEUnPC+t1Z8w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A9239D5FDB;
	Sun, 20 Dec 2026 01:41:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] docs: net: fix claim about ndo_features_check
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773086986.2565756.2906528150345499508.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 01:41:09 +0000
References: <20261216173313.3128589-1-mmyangfl@gmail.com>
In-Reply-To: <20261216173313.3128589-1-mmyangfl@gmail.com>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 linux-doc@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 17 Dec 2026 01:33:09 +0800 you wrote:
> ndo_features_check is not called for every skb that reaches
> ndo_start_xmit: pktgen in start_xmit mode and teql call it directly,
> netpoll calls ndo_features_check but ignores its result except for VLAN
> tag insertion, and skbs produced by software GSO segmentation are not
> checked again.
> 
> The statement "called for each skb" read as if ndo_start_xmit is
> guaranteed to receive a checked skb. Fix the statement.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] docs: net: fix claim about ndo_features_check
    https://git.kernel.org/netdev/net-next/c/02b027cfb3ba

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


