Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582007;
	b=ztKcjIkcxxySQLkSZSJgHpy7aKsqvLY0bx3MQ0br3ufDC67N6XkxjIDqmwPDr2t2jXjU
	 eIhGdyedj9a/RC/cVo2mHnwUxu5sOPgeAEdpqxqdvRM6uJU3+5oWkW+xAWuAxBQK25BvF
	 rIMvYdMs6ShPAk1xiDCAjKswd8OSjsTfVbCP6L6/nIaLW3NdfysMLUS94I65ypCYR6bBg
	 mLNIA3KPosWWxFgpfeYS72F5el0cF2sK4n9X9zatLVs7Nxb04xgSlNme3Em+V5EQq2P66
	 jYNJJ+gB/OUnPDGoSoVsV5a/dWMc2AuWuz1aNNIHHaRnXZ193pPU4pvCCB1ptW4jC7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UOYwqtetrZy/CW5Sv354fqigFCTzhSvlYTfXS88Kl58=;
	b=IpNNk0OdtIfcvRSTczG94z/WYAVdGgVjGvKK0Z2gHDCCFMAOMBib9qPDgUesbavP7jQj
	 aII1UHIyVLvrlqBB5TAGQdFoZHYo2X1RyQLHkw9F5u4YclTQRLujurPFp8Z1XttH110HQ
	 Q2Dw5ITHkPdV68MWrv4uMmlW70rYcYheiXs4k5ADYkBUNX4qw0fwoOPNabiZ6cWZSVxza
	 ffGTOobQbzFUOcShMiG1UYTkLzckDjvuWbgmZ6R5L+0jIuU9iMRpmzWXPhamoqyHMcD2A
	 0X8WvppIJLuA4+D4XXJR4VltvaGCJkodawq7Wobjh714N6m91ZSyWRmY2qZHIxQ5ulQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZxmYw99;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9676606A699;
	Fri, 18 Dec 2026 08:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZxmYw99
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2721F000DA;
	Fri, 18 Dec 2026 08:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582007;
	bh=UOYwqtetrZy/CW5Sv354fqigFCTzhSvlYTfXS88Kl58=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MZxmYw99w4zfx8D2+wlcLCojpnquLzSV6quXDK0aiDwy1pJVB58z+gDh635Zs03+B
	 2fKJRBW03rBC+WuemFmN5CutYqUdRjgPWL9o0/SDBn6eafNkld8N39R6hllq189aQI
	 suLr2gzbUZgpAHgA0sIhIf52WjdSR8ZnZ/Nl3Sq6BP3NK0DgRbJeD/XU0RzUfNf8kv
	 u71FV/TcjnsEyqoFFy3X9G0EsWFoz38qqkk66D4TPWSMmCrwEWztFwL09HZL57J+9A
	 HgicNffLMQivio2RHK0KQBn62eCfCJVX9oQmb6oylyrywTwOsbmWOP5JhxoQgSwqQx
	 DLAn8mvzKc03w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B52380823D;
	Fri, 18 Dec 2026 08:20:07 +0000 (UTC)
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
Subject: Re: [PATCH ipsec 0/2] xfrm: fix BEET mode output writing past
 skb->tail
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179758200575.993820.6909624016005281029.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 08:20:05 +0000
References: <20261210001648.1707-1-z2ad0nam@gmail.com>
In-Reply-To: <20261210001648.1707-1-z2ad0nam@gmail.com>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, kaber@trash.net, jookos@gmail.com

Hello:

This series was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Thu, 10 Dec 2026 09:16:46 +0900 you wrote:
> Hi,
> 
> These two patches fix two ways in which BEET mode output places the
> AH or ESP header too far forward, so that ah_output(), ah6_output()
> or esp6_output() can write past skb->tail. Patch 1 makes AH reserve
> the same BEET header room that ESP reserves. Patch 2 drops IPv4
> packets that reach a BEET state with an IPv6 selector, which reserved
> no room for them.
> 
> [...]

Here is the summary with links:
  - [1/2] xfrm: ah: reserve room for the BEET mode headers
    https://git.kernel.org/klassert/ipsec/c/9ea43dfdf7da
  - [2/2] xfrm: beet: refuse IPv4 packets on states with an IPv6 selector
    https://git.kernel.org/klassert/ipsec/c/8436a3db9a9f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


