Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868011;
	b=0NQ+eMSjCM9biAOxbIFqYjcOAsON7Tn5EcZcpQxUVguCZiAo3cwLEgtvef8/YzNElmPi
	 b2YkUQDr4jSu5mE3QaigF3yoaH8Fzh3WUdOK1SPWRWzFZldhuwmiXRCrd+LFaoEj/WQnl
	 mXlbrFxthOirl9AZG0UEZetJX+O3I2qCz3YmQQlIjHl6MXQ6BNRbjCvZ+dzzQAnFEc355
	 2IttBntoKz2nA2JBHM0aCdUs5IZH2BwVMx7NktfoIMO4+GM0q+8h1v97NLMjl1VvYkIr1
	 aJN4/rM889H70tlzpXZoULZsyvzxBn5l4e+dbkqp8Z7fMNI//okjfnA5PBXPNT5EpEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3CQmELlW4pMXYj7re6jNQLQn/RNu6lqMAM84PsbeHsk=;
	b=1HGbxfdUG9Yd9vKtq3/u6EgBfj577WmXDpZC1xGia5tbs7HLraYI2zWk2H+ke9Ys6E5+
	 bEcDedvibamoHOG+Wel9sh8tpimhVs5hdLJL2hNJHULbjpZwWUQUq2hpEw8MDm5U5txfm
	 IrB7klu6c2PxACBiRym1MbW/KuDGWVWdbdVLaXfodBOVaE0GnCf19L1Gza4s2AyqwFnlx
	 x3O+zvbRbfmTtGNrm4AQwKEqD1DjxIPH7wavNMLn5XEZIh/yLUX76OIYHWwSZZ2yeT+m0
	 hyEkYIjhXIamzSaAt7HhVCwjhToCLU5Ax5AYPwVxUZdiIUzx9DH+LK2vfSCB7GsSyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDsT41Ij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B980606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDsT41Ij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFAE21F00936;
	Thu, 10 Dec 2026 02:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868010;
	bh=3CQmELlW4pMXYj7re6jNQLQn/RNu6lqMAM84PsbeHsk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gDsT41IjoGMeq+Vux/2GzVOXWWYHLEuLXiw7qTwzO8fsL1OwziFFju1/t/89lYd5L
	 ic557SOPNs5fEdFK04H1ZuyAViDZIc6lmzYvyrWgswmrDx85FTY6Oh4Ve/NLKRv0ux
	 YSUosuY3G9OPXrEHXPNtiGtEkd2+tFGpeFE7OOBxCPyp6hD/CqOIjcxTo3n5JzZUEC
	 028bjovt9nUj6KetM5hJwDQUYgoLPU266TExWNReeF/AC3tvFmiFD/DZsCLx2gSDEC
	 RSjKqEZOBu/5mYNouGTi4JITDvBN6npuzoz20Oz4dbSEL7jo8fbZxWwdvdePCHUAAJ
	 BOZeY6APiaKhw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id C4B61380AA52;
	Thu, 10 Dec 2026 02:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] ipv6: rpl: fix skb->csum and unclone the skb
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686800939.2759726.15578601858023016189.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:09 +0000
References: <20261206184514.38-1-andrea.mayer@uniroma2.it>
In-Reply-To: <20261206184514.38-1-andrea.mayer@uniroma2.it>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, dsahern@kernel.org, idosch@nvidia.com,
 horms@kernel.org, netdev@vger.kernel.org, kuniyu@google.com,
 alex.aring@gmail.com, stefano.salsano@uniroma2.it, benquike@gmail.com,
 dickson.wu@certik.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 19:45:11 +0100 you wrote:
> This series fixes two issues in ipv6_rpl_srh_rcv(), which processes the
> RPL Source Routing Header (SRH) of a received packet:
>  - With CHECKSUM_COMPLETE, skb->csum is not updated correctly when the
>    SRH is rewritten and when the Hop Limit is decremented. This was
>    introduced by commit 8610c7c6e3bd ("net: ipv6: add support for rpl sr
>    exthdr").
>  - The packet data is modified without first uncloning the skb. An
>    AF_PACKET socket on the ingress device can then read the modified
>    packet. This is a regression from commit a2f4c143d76b ("ipv6: rpl:
>    Fix Route of Death."), in v6.4.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
    https://git.kernel.org/netdev/net/c/173237d180cf
  - [net,v2,2/2] ipv6: rpl: unclone the skb before modifying the packet
    https://git.kernel.org/netdev/net/c/322fe17ee64e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


