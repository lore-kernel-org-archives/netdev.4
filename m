Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360428;
	b=sKeT3QH/wE6BHm7oY5XuclfrfGhzWjv7L8lZIDysvVX5QYuvYLlBj+SOUfqnGJtplGe9
	 Mp1eBKEyXrZA5gK4amiNNvl+wAZv8fRQ3DdtWvo4qVZ8QDNZlSY043FxIZZG7/qc5LNVz
	 mQzH0k4rCSCS0NtyeDw9zUFFmtcW1xkaUcB/CyNW9juTQbWriYcTXeMB78HliKDYCmxVa
	 oZHUQvnfopxqoVRtdvrMd8BVgMoopr6wQ3K++qfAUi09kIaDUZSVdXnwGglkqwuvLSx0J
	 Oy3aCxmPjQw58lokhdFGCyQ/TKC+kDmbmLN4dbUy6+xXU/5ffz+2WY4+VC4IVDktX5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360428;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hp2Z07rK0N7u7NRmpWHKFovFjRG44zJ4p7PQDai/cAo=;
	b=eYK5OoYvTE31vU9icUnE57TIkV0imVs93saWFKzfvQZQZ7A0tix3Uy6J6IQOveCf85b+
	 iRU+14/jcJ4kkm5BslxCanMN2rMTl+JBj9DL5i3oGE07xzFOQiMOlbMDjNPaw7RDv6sWe
	 vIfqXcKY7FjVPPLP9KqvzsAFvW3/cZ1c1mDkYjThVh7/QevyuH1sjGpUNr19qCl3JYwPw
	 WCCvC7bXXckmJkz19Rh5Y7w+jRw+sjIHxlKPvdu4TeA/Yjah8sKf0nufiyKyW4JEA0OKA
	 HA03uqQR0I4UjepBUuGCbvst0Fi5wfA0ve2kMUvcC9OQo6VWhH1W5NqCTgKz5rI3ehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojNsKhj9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF06660A262B
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojNsKhj9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15571F00931;
	Fri,  4 Dec 2026 05:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360427;
	bh=hp2Z07rK0N7u7NRmpWHKFovFjRG44zJ4p7PQDai/cAo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ojNsKhj9/2kn+jJYYpim0D1sf6rKdJsrtWsvmf2W9luHRHnH4PnomQ76+qCSWKp1s
	 DzkGMz3jRZFQ9+vtOy36EHA+L9MDXFxHGNaXuykdpgdbqYLHYlilZog9XupGD0Nwfp
	 dAAz/DFCKW/RQk0TLSF0dN+WX92c0kl2Mn425zzmdy+uSYe/w5bXaxDCNSiDw+uShN
	 J9+Ng5J2i8UA9zxulFG/Izcjf77Pk1visLThtmo4zLNRSxb6VC+5leb+92f4/mQm9s
	 g1BDqmpKuZqLnjTdYj6v/sFz7/tpocvF03Ql37gUZ2UtdtgNqgUyqobe1bYmxhS8Xd
	 RGcQ2cb/ZyLUQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C8F3924A7A;
	Fri,  4 Dec 2026 05:00:27 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: use dev_net_rcu() in __hw_addr_changed()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636042614.834438.3963970686254512965.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:26 +0000
References: <20261128083639.1404522-1-yuyanghuang@google.com>
In-Reply-To: <20261128083639.1404522-1-yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: davem@davemloft.net, aleksandr.loktionov@intel.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, sdf.kernel@gmail.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 28 Nov 2026 17:36:39 +0900 you wrote:
> Commit 646cb8868bd2 ("net: add a generation counter for dev->mc
> changes") bumps a per netns counter on every dev->mc change, and finds
> the netns with dev_net(). Not all callers hold RTNL, so this read can
> race with __dev_change_net_namespace() updating dev->nd_net. At worst
> the old netns gets the bump, which is harmless, but the read is still
> lockless and should be marked as such.
> 
> [...]

Here is the summary with links:
  - [net-next] net: use dev_net_rcu() in __hw_addr_changed()
    https://git.kernel.org/netdev/net-next/c/04d969487f83

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


