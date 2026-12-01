Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154608;
	b=RudQ8FNqENWl0oo3iLZsRzomdLMkoM9G2YWQrIdOUR7aSWEDDxns/VPcpQdjpusEwdw/
	 badcVg8XVyoNM9JBpy6SAgIZgXjmFO5CQiGsePkP2QEgvMcZ9moBWSPxH5jHhHMWSLUHE
	 qHrmtYFc1ujJMiJLy/xTV9Norh0httrSCHr/4FZ1PTaRCpPxOeuSYWjQ2HOouExUPUwBu
	 aLq2+o30EdugPjxp0j0rhBfAHNQt9/bmuKRNR+CShDyVaEt1Z3kzvhxJbWkhj/QNZSDH0
	 1iXfBhblUbUc6p8+C5KlApuVAK/gZlsM6QkEROG/6peODqshghcycdFceDnWREqasWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3dtfRZa33wBShhV1ba5vJTlIjDsx4qqEWnm8qXHWINA=;
	b=kpx2e0mHpup6JRhkG0IhWwfM01eJgP7nhCLas/RnkVKqr5o9ApDcLjiIvjlY36sZu68q
	 3RRmS8sx+Dbf1NUNvpu54nzUtoHpjYVlWbaunppSXER2Mbu8SdLF4069GLdm3PQXiv0d4
	 92Rw1+344QoZXtxbb6lkHyHeiFyYsELPtQGJZlYcwl5qxoQUSE2f3RdP0/XJt+umMuGbP
	 1F4BwOC7L9wfU2wr4X0T+XzLKJuloHFaoGp+T+ynWGXf45cmOjFHmL36ZuvaE19v+Ajbx
	 +XaKBVeMyofx88WbRrp3RLVOohehcMxADHWFX7oD1uQB1uQeKoiuspWmTmCL4TROC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deZcyu5K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26544606A686
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deZcyu5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EE11F0092F;
	Tue,  1 Dec 2026 19:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154608;
	bh=3dtfRZa33wBShhV1ba5vJTlIjDsx4qqEWnm8qXHWINA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=deZcyu5KqrNNLFd2osIz8SLYS+d9x+rBmlN/HYc9GKwRNcXeK0EVO5orKvF0it/kE
	 HG571NTlYnXeUjiPbNwLLXtD/KtxJ0zNVuQ/2fmJNtcQiOZ0+ZT184ONPVWAMR9J6i
	 PSoTv6JSNJcvFbtEm0Pw6ZttlMvaIeEGGG8XVES6Jvn+IiItJj0yjSgqXERBlBunbe
	 BVg/K+1OrMBsrZfEQDiESQFWPuNbJr9g7XCnHZWOevBrEYu5jl1Zioghf9F+yFQn2v
	 whXnscsHig0q6EYmfsPL4e9iEKfTamU6vqfKCcDp7cp3cf8P+cVGlDWFP40EOo3LKA
	 3WeIUGjXNgk2Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB7C9380821E;
	Tue,  1 Dec 2026 19:50:07 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] iproute_lwtunnel: stop encap xfrm parsing at an
 unknown word
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179615460649.972312.17942531542777473113.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 19:50:06 +0000
References: <20261124060141.3393569-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261124060141.3393569-1-dave.seddon.ca@gmail.com>
To: dave seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, stephen@networkplumber.org, dsahern@kernel.org,
 eyal.birger@gmail.com

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Mon, 23 Nov 2026 22:01:41 -0800 you wrote:
> parse_encap_xfrm() consumes every word after "encap xfrm" and drops the
> route options that follow without an error:
> 
>   ip route add 198.51.100.0/24 dev lo encap xfrm if_id 7 table 100 metric 7
> 
> adds the route to table main with no metric. Break at the first unknown
> word, as the other encap parsers do.
> 
> [...]

Here is the summary with links:
  - [iproute2] iproute_lwtunnel: stop encap xfrm parsing at an unknown word
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=0cb93905b49d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


