Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590606;
	b=LYnB5En0rssexB9Icsbl9enezMI3O3s1/ADRhG1C9OzEnpBImQt/Zggn3EGIJrtfThON
	 WhSs8tiJ9SWqEqANEIfe3QreAvFMRE6T8/c/intgBeDRrAjBAWsEJmOtQzu4wtaors6iW
	 ASMzvJczLh0tgYVTKFLsV2vHITMHAVDSLGH3lfB8EQTIikcAh7hr0ZFt3vJO08UiTHSIE
	 +ToHoLaytpgUfmERJHRLcp7pZXXUfI699ELx1kSZBYYhjX/YEJHDPI3XWYk1HNljNZeJJ
	 edGpTjOyXIU7TPBH6Q2Y5Yujlvai7UjYnSQ+a2ddMkxK5vEQzKLJ/he3EkpG5XNvQWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ybw3+wNrBSmo3IQjOnfD00g7KmTBdhYILBOL1lkJmHw=;
	b=OVxy3q2nKzW4XNfY2kRR0uKqFPI5V329YDymJM4hqAmDYIwrHWvbYLOb8L0hJNT434t5
	 mV+KKUHfs2tmsCfqH1fw+54DLGz3+cwYplBoS+yORwzHk2VbmQG+nFKCa6PVaCgKG9rQt
	 TCPKPP11dQV/UtOPrln6jnInCGNR+xH0tQrdQufdLx9MtKN01uvbmqnEV3rWfv1Auyc/7
	 XTKbJklHQbuYKjmJ76J5xPZa0RpZWGcGuK7Kjim8rooF0WzvTADniGK1Lw1iaAXGuaAKt
	 epSFMpPeaIfvSqJ/U+X+TvqevPZXhxMLvfi54I1bcN50b1EULQIOOmth770t6j/3DpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJvoOiOx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5ED606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJvoOiOx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4863F1F000DA;
	Wed, 30 Dec 2026 00:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798590606;
	bh=ybw3+wNrBSmo3IQjOnfD00g7KmTBdhYILBOL1lkJmHw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mJvoOiOxHahLs+A0Z4VsB1R9EbLVAPPOXgY+Vd9/j0dnyUZiXxqt4nEAzmxuItbsT
	 OH0hq2wiJRP9geAz1+i49l/G2R0tY3wBFZVpMv8RVCdF316hq2tOKeFbUzeTiVho5P
	 Q+HJmCChjdREUN2UPLAZ3enFMiKcZZ/34esckA5rDALqIAUBR9f35uqjucGQNdrfRe
	 LaM0/fyNN16YtpE7xo3mt4AyhCQ4kp95DI+zIgqRt8pAnsdjjRdJFNaBBfQI3oyZ2o
	 O0zCX///SPdqvOfHyA2WR/Ym134x/bPDoWJN0UOxhlwsmXrKtTz1LMG85Q4Il/4LjC
	 RKR/dfM5qgMdA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D350380820F;
	Wed, 30 Dec 2026 00:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net] udp: fix IPv4/IPv6 route type confusion in
 udp_sendmsg()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859060506.3128516.10635447914534340296.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 00:30:05 +0000
References: <20261219223215.43919-1-juanagusnicco@gmail.com>
In-Reply-To: <20261219223215.43919-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 17:32:15 -0500 you wrote:
> udpv6_sendmsg() passes a send without an address to udp_sendmsg() when
> an IPv4 datagram is corked on the socket, so that it is appended, but it
> checks the cork without the socket lock. If another thread sends the
> corked datagram first, udp_sendmsg() finds no cork and handles the send
> as one on a connected IPv4 socket: it uses the socket's cached route or
> caches its own, whatever the family of the socket and of the route.
> 
> [...]

Here is the summary with links:
  - [net] udp: fix IPv4/IPv6 route type confusion in udp_sendmsg()
    https://git.kernel.org/netdev/net/c/ab2887e0b85a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


