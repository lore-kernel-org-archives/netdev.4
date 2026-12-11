Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027018;
	b=bbmMfpEGYBSYpgyjZnO6IMDOpjNqBYJQymNSkG6Pzu0/0AYTTnR2+612gbLcVdOfR/fl
	 423muTLEDrkUXZRu+eK9G6f/clupjd4MCRzSPyulaSzCjMG43OtdXBe2DHrRbDJ0Tcaye
	 IAkK1RPSpK01vZMz+ems8i3+BspFNpQl0z7kcMJ+3UIiSHrvzEegE/4CLMLA38TWkf4rr
	 HOlqnKrDNBkLdLCb6k0zhNqLS3vnN7TLLr9nReCB6wRBlJrAvgKAvuM0mDdZ05PY4MOfD
	 bnyiqxA36sDeC+ncWEDzEKXm/0z8tFimV+N+nMQI9XLLApQFYjmmM9oio8Z/82tAKQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=t//pRx8P2dgdXgZRefDoFFgaZnarELQy4tXJHsA3fa0=;
	b=rz8R0uYI/83ysmUrFWXWiASzRQEr+mvGflBqn+hGVYth5kLjX9U6rBEnEOrA530VQ85a
	 W5HokS8bW30kRUNBtt/A3OZ+wgESjqKKUcOleyfeZPXC0lCeRAE/arpDBqyBNwMYlWxex
	 3B/ds6+lQREbaHqBxC25rG7gMuaW4ywjIVpC+4Fvfbk6zt5H/kes4srDPkaMin51qMLkP
	 3Z3wfHVTPkCLnbHGZnyKnBHXcUAZvLV9/n7hBdy+HTAiLjPkqHC7a3KKKsBG+QnYbBALi
	 f8Je8yClIz1aRkZ27LetN5is8tebbRUbja78HyXGzBx+XXIVSGQyecUdmr9D9gNknpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UENlsrv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F585606A336
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UENlsrv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB971F01565;
	Fri, 11 Dec 2026 22:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027017;
	bh=t//pRx8P2dgdXgZRefDoFFgaZnarELQy4tXJHsA3fa0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UENlsrv+9vG+Idz+GAYkQHb3GHrosXkiKbiTVZqa6IANitwEe0THgMH2vB1tihxrC
	 3hTev+6uEIpCNp+N0L25+Nfg+xOKflxC4DwZpPye4t+cy8UtJCDDdRs+S4zGKnjWp3
	 TMO3sEHs1Y1Mv+V6xbx/fobLNfrdSl5CfbVjjkG3Rg3RoGj2SIWM1GjUAbz6H6EXm2
	 9izWXxOWaFNKqHSjMVUFHmglO0U76x41pmKca5Y7t4RHg2l2zmBtdPI3TmdKwiJC23
	 IvaiuKcz1bxhscACDKgEYk9MtIXmvbcgCKITf+IIOE3IVQG5sXtdd/6i8N+1IHxcNb
	 +BtEBDVhCXU4w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CF63808236;
	Fri, 11 Dec 2026 22:10:17 +0000 (UTC)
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
Subject: Re: [PATCH net] netdevsim: Fix race when toggling psample
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702701640.976783.14677175665347728606.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:16 +0000
References: <20261206163029.238173-1-idosch@nvidia.com>
In-Reply-To: <20261206163029.238173-1-idosch@nvidia.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
 rahul.priolkar@asu.edu

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 18:30:29 +0200 you wrote:
> Nothing serializes writes to the psample "enable" debugfs file. Two
> concurrent writers can both pass the is_active check and either take two
> references on the psample group or drop the reference twice. The latter
> results in a use-after-free [1] when the group is still in use by
> others.
> 
> Fix by serializing enable / disable operations with a dedicated mutex.
> The devlink instance lock cannot be used as the debugfs files are
> removed while it is held.
> 
> [...]

Here is the summary with links:
  - [net] netdevsim: Fix race when toggling psample
    https://git.kernel.org/netdev/net-next/c/1bdab97e6ec8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


