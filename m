Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651209;
	b=zgz1FWE4UGWCy/NOE1X3hFeQ73/SkX7PH/Mm//sQhU1K0IBgxm8tBp6AEn37lUCa10E5
	 7T+6acgFqDfL6HoY8p23NXCk2qqs0DQveGG+tsn932kFDSMSCH2Qqsic8NDxOTHFV0GSW
	 Oy4zB45aAWK+36/FShM7F+bbEmm27LOe2Js/aU5tKE70AgD8Ml/huTLUSHPIWVulnix6p
	 Gb0kQ2z+u1oHq8NItu4QRA8pcOVsRkk6O9T6TmIRNIhd9eJiwvYzC7sZMZACs4rhyPzjo
	 atur5xejD4eOcrtVjP/ur56HGBsr42I4860YYz0QMs71wnvF2DxX7HU7dppkq8w0zdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RC9dJrzeN9Az0Y/bndoTyC4hhJBwHsIY0LLO+Lod0Fk=;
	b=zRAHyOKjYaEeaV2wpjtaM0dh/bEL7pEG3fslzaPt1Nw5ut6kwTTho/cO90Keo83cXa3+
	 62TbrYJocR1Ytje79AP/yOmeHDcgDmiLcAlM97KUd/cIIFUpCeHt2u3RwYdDS79RHSZjD
	 1PiZ+b4yMRwe/ofuqZzv7+ciDnBdJu4rm4vrx/HjLgUJ8A32qYNI2cKzvsB2m+VpJ/QJn
	 4kEGEQrl78zpoNvl8p39j7Y9RZyhccqSHRWvqKTD7QCZkEGRZEKOHQvkIpqrMrNreRiYL
	 PGjcM9eSqWc0qPvFs1oibaNr6MBrbx6PCI/55UWl+vBQ5oupUmaZ+Bla20ILnzVQ2zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEnqaeD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05809606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEnqaeD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840E31F000C2;
	Wed, 30 Dec 2026 17:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651208;
	bh=RC9dJrzeN9Az0Y/bndoTyC4hhJBwHsIY0LLO+Lod0Fk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XEnqaeD1MsEQ+/pNyzYm5dKuYb+62MPS1eRUH0J3HjRCS4ebOx2g4dX30oLTJN+/i
	 xArKgULRzTu+6bK0vfxhKS6Dt2AQKxE2KzTEm7Y/wcVnPJ66nbCRWmspfxlsUGXVu1
	 BvL2UGu+ZY9zImhyIYMEpo1EYruWU5lvOigdoSd4qG3c207ooPbfvwQQs/gCgHExUG
	 yPTCqBj8pNKLO85FJxhzMbTTh8gwTfnvXybH3qsk3yWfWpS2CF2iGFL4vX5/BsxuiN
	 8Beln7ifmzEBlcztUb/dNoVqNrqEUGDTGor1jMn0Yznbawn9parjoukfikIbMY1IRo
	 OxBEdwH/N5QIg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C87380820F;
	Wed, 30 Dec 2026 17:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net v4 0/2] ipv6: drop encapsulated packets when no source
 address is available
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865120728.3595695.6789120327108109890.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:20:07 +0000
References: <20261223171930.7695-1-justin.iurman@gmail.com>
In-Reply-To: <20261223171930.7695-1-justin.iurman@gmail.com>
To: Justin Iurman <justin.iurman@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrea.mayer@uniroma2.it, liuhangbin@kylinos.cn

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 18:19:28 +0100 you wrote:
> Both ioam6 and seg6 (encap modes) lwtunnels select the source address of
> the outer IPv6 header with ipv6_dev_get_saddr() when no tunnel source is
> configured, but ignore its return value. When no usable address is
> available (e.g. none configured yet in the L3 domain, or only tentative
> ones), the outer source address is left untouched:
>  - ioam6: it keeps the source address copied from the inner header,
>    which may belong to another node for in-transit traffic;
>  - seg6: the outer header has just been pushed, so it holds whatever
>    stale bytes were in the skb headroom.
> 
> [...]

Here is the summary with links:
  - [net,v4,1/2] ioam6: drop the packet if no outer source address is available
    https://git.kernel.org/netdev/net/c/362572d57089
  - [net,v4,2/2] seg6: drop the packet if no outer source address is available
    https://git.kernel.org/netdev/net/c/92517a85bacb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


