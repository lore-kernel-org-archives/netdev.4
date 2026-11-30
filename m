Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010638;
	b=UaltVnpYG7JXfAkNTGnZ23Bv0UimKKbmVz6qp1BmXy4FDrRaFhSKeQiAhnqrb6hDPptU
	 uGnGcFyyc0IjkMOWfWtqFFZ9Trgop7bOR5/4vhCqpdPwAXGjZqOcArX2TGNQWXNV8XxFM
	 VhvQeQlbXk3uFEpfNe7dofDY8zzhAuuLWAcuREt1Pi+eFdLAWG9ijT0bYW82hLk9dg3e1
	 /E98M3EYTt9fsFn0dM/abrsANixeFE4uoPBJDnKkbhaAAHGVYvUzqSTWBhAa8CwWbiyI4
	 aSDyA9C/avBgd9BTLFU5oeFFy7oVUGXfS4+HYf+l3Ufjp2dmK5h8IfTdF+OkdQCB2WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010638;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=A5951Te20045i8PPLH7uNCxlxeWEACsOSD4mFwpGlv4=;
	b=zGv4/ZxMwDekN155d5IupR4iCWevEQqMDXLTck+Fq7pTpgFJ+17rNrnDd5naozOYwfVq
	 zqOeCIxllqq0P+Bd+Jucke7n2mp/f6L6sM/THrWLWH4rwgTbWpuTZUu3qT8jld/UbgUUk
	 hHMTRkvXNnbxevU4MFiA3Uv7zxsOhNWlwTvKIJUlZdX3Up6O/6emQ9X6jM6aoz7Tw4sLq
	 y80NS5VZQWsz2P23EhZ/k5pQNeH4NUF6JXD8j2CUQZXCwFSboM7NH/fx1Xby6UGEiaH4k
	 OQCttObZvlGdmeBh8yNyvusIDkgldBt0VlRwqtLIilqIPkmIAIMaWlCUH6KLsBsiNYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYlGOTva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E50606A32F
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYlGOTva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4203A1F00925;
	Mon, 30 Nov 2026 03:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010638;
	bh=A5951Te20045i8PPLH7uNCxlxeWEACsOSD4mFwpGlv4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HYlGOTvapDVZ1A0FRWgIPhEL1yyMkuQZF8rHXXt2lqDfzycob/Us5H1dJ7sXAJdn6
	 zEk7TwGakMwsV23uS6zv4arOozaSsLpVK/mzAxoPhjJ6OlCfwY2UNw2FOaMpshwT/P
	 5zPAgWXBJ+9yyFw+unxES3jKqhg6zthJrCvojVZup0wgxZ6wT0gFJZ4cppb3jVmvm7
	 Gs5qorCbx+NlbGbp23A/vTkxjkwjzvo6lgEmbhlACIsA4hHppZ+z5/kY+aeaGBXwN6
	 9e66xZvSLs0zzheOsp2Z0l+R2/z49F+wo4zdIMd3uMFBZ4zbssPui/6hFyWXxCQJE8
	 1sjhYzVkq3ZDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3460D392EA7F;
	Mon, 30 Nov 2026 03:50:38 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv6: keep the prefix route of an address with an
 infinite lifetime
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601063674.3033121.5331535284239018256.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:36 +0000
References: <179552079832.1290967.7922979459179290523@gmail.com>
In-Reply-To: <179552079832.1290967.7922979459179290523@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, thaller@redhat.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 22:04:10 +0900 you wrote:
> When an address is deleted or gets IFA_F_NOPREFIXROUTE,
> check_cleanup_prefix_route() keeps the prefix route alive as long as
> another address on the same prefix needs it. For an address that is
> not IFA_F_PERMANENT it sets the route to expire with that address:
> 
> 	lifetime = addrconf_timeout_fixup(ifa->valid_lft, HZ);
> 	if (time_before(*expires, ifa->tstamp + lifetime * HZ))
> 		*expires = ifa->tstamp + lifetime * HZ;
> 
> [...]

Here is the summary with links:
  - [net] ipv6: keep the prefix route of an address with an infinite lifetime
    https://git.kernel.org/netdev/net-next/c/71fd3a0dd8ec

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


