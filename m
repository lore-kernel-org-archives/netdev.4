Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732623;
	b=O0zAMDfOQuFZFOA5p2BTnT77CbynsekmZwZg//bhdHRYhYgaLCqWNnOz74xc8tet7SvC
	 3zo/Zvr3ovJkY6r81J0ZvS7Sfxf+XyFaPeGP4+/h4gIVnSKqqafpJrdREjiMem+TCXfrK
	 1S4rAFqWzIkyl7qA2EMcZX63htrHVdfvwuumnFUMnzSB4ZfgtM0mX4/OaZLpn97NOUIFE
	 RMVLJVRFUvLolx2vA+fZK7XqrEVUewTe+hupj8rdB3WZjpNqTpoKLybUR9gpGx6wv98Po
	 xFr3B7/nclDT4YzLoy6x02LOQ+YoQFbYDmyvSSPCpOcHZAhANZFmi+HaOykXrQ9sUnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732623;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hR9XwzGsDorj9Suj6xaY4vkhn1H0wLwudkTKERsNNvQ=;
	b=Cw5lSrp4uLc5LfWndEZSTjUcKnu7VnumBhaNlqEiJMKtVBQpSBqvG7Hi0TbwftoZnqID
	 FjuvmQ5hZLsGSQgPRWU8iGgejHWQoO0aBFqs5Id/r0D867r9gTEoDmsiTT1oW7ITB2B8Z
	 soM60TKYQe8OrZsoMk6eIKJ1WbEPDVchqObR8wxLBt4n1j+y+BQp6cgUxXxcSKXIPluDN
	 o9p+uMUQTJApfKpkAPuoLIkNjwG12o/oE59suFPuPczzzBMXGmD3G53QnaRsibdBge89+
	 P+mhaoqGCxhWt77NK4hFF1Sp8k+dsmTny3CUmy/JO/l2N0N7FQOFhoS6JZOXn1BKFnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GOWeUlf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26E0606A33C;
	Sun, 20 Dec 2026 02:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOWeUlf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7886F1F000DA;
	Sun, 20 Dec 2026 02:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797732623;
	bh=hR9XwzGsDorj9Suj6xaY4vkhn1H0wLwudkTKERsNNvQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GOWeUlf/gO04aZ/ZN9mOFHf+vVk+k44B+YYNzBjK/r9XBbD0Vq998Xj5Wz2/9BXvR
	 wsJswFbcqBr2G44wENKZ59oLuNjK4s90O4q/FuzxalKThyC/2MHOKIdnfXnnlSPuFO
	 FKMngeeb74j2G54U5Uu+dNRGMsux0PXsua6UgWeTwRkZfls8zckqJujDxMwAQuiulf
	 SXbat8IDngX8VBGP15oIQ0M3XPyh2v+c+pF3NAMg/OtUh4DEDSFHpuDPE5/YF0ZPv6
	 r71P9DD6jeNvGw9pSajld+f4UTzqYPTNTHJrHcD5lfYk0EqddX+2wcbPAcrckvKgEs
	 Fes7yYiIFmkHQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC0239D5FDB;
	Sun, 20 Dec 2026 02:10:23 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] ipv6: do not confirm the neighbour on
 ICMPv6 PMTU updates
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773262206.2575760.14652371262290156626.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:10:22 +0000
References: 
 <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
In-Reply-To: 
 <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, lucien.xin@gmail.com, netdev@vger.kernel.org,
 quic@lists.linux.dev

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 11:09:55 +0000 you wrote:
> This applies on its own and on top of Vladimir Vdovin's "ipv6: Cache
> pmtu for all paths of a multipath route" v6, which changes the
> exception handling in __ip6_rt_update_pmtu() but not the neighbour
> confirm.
> 
> ---
> Changes in v2:
> - Add 2/2: QUIC's ICMP PMTU handler confirms the neighbour the same
>   way (Sashiko). Not reachable in net-next until QUIC sockets can be
>   connected; tested with Xin Long's posted socket series applied.
> - 1/2 is unchanged.
> - Link to v1: https://patch.msgid.link/20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79@jamessawyer.co.uk
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] ipv6: do not confirm the neighbour on ICMPv6 PMTU updates
    https://git.kernel.org/netdev/net-next/c/a3fb2cb83d50
  - [net-next,v2,2/2] quic: do not confirm the neighbour on ICMP PMTU updates
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


