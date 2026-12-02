Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181017;
	b=hJgudpxrfQiNi5H4RZZ9cTAp2rfqtgzAs76sanC/MNkjQopxIYUSVDEOWKEZLymw+AMy
	 XQipsIHAiyINzIw9mrZERcZhveJPCejevusKs50zOOmPu2HAfqg2tTpLc9r/nSmFqFIpx
	 /0J4aHh9hWATA9SZVP9fIxE8jRCHI7Qac7qUbOZ+7qEtRkQBFoYxDWK4+sM6qjgF1edD0
	 10Zz6vXwmp7G4GOKse3UJBajNqv4RvhpkT46/2SabDnUXIQuKY8UAUqFd9HfOiDLCAWDG
	 o8G9OiD/TA3O/kOkewqC3vpWWCTRxOvPYQuAyDmvT4xYFt4I0i08A0nuGep4UG+pnkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181017;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=gA8JFXi2oF8MGFdY3nP0kigzfkB2KYCR7eAcqdy+4V8=;
	b=AOQQW0Hrk2N66EStKZTYpUgwzEAiNAPOTeuPUnKEzWGSyU0L0YrJ1qFYo4qwYp1SoXG6
	 bIiWPvOfcxBHOxz0l/+gRI81nEi4wdPcZAgtopzFJcl5KFUJ8KSbpUPXGwfytxMIKhVSK
	 IbSLdXXmCo2mWMW72zdcsqBP1tvOBvQ8f9pmVTvyRBnjRn6rca4X/0TfLvOwgCakprg1K
	 UMB4J7YW78ND+P5XaFFKOnaV8oHztMAU5v/CwhtIDqBcpe9GkiKyKIrqnHwYvTHnUiG83
	 Je8bX4agwp7mucPkEGG+IizCJgEoEnQ+X8IxdOI4UlK1fEPlWGFy4oS8kGZJgNOi69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjxwBs8Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A862606A69F
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjxwBs8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33801F00931;
	Wed,  2 Dec 2026 03:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181017;
	bh=gA8JFXi2oF8MGFdY3nP0kigzfkB2KYCR7eAcqdy+4V8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MjxwBs8YAlvxY+25+3XYk9BZT1UlO1mKUtpdoR6TMaQgK4ll2PdbaXL/2oyc/FlUl
	 PAoTs0sjDgTxEGtyuUzNKqi3YeNo21RUzmqxNEUnalOQKgszfNomIpqgkTelnAvkOU
	 M5GHEkxVE+DCDCdVAG59tI9smDtOBC1oXoVtdQaG8u3J/GsLZmmUCKtbLi/dLbyPR1
	 FsXvIbASnAfDcSeZudXYme3BXpS7rj2Mm+2+NmgObHGMvqeqjRtFzschPpM8S7CS5y
	 3P7aAts9EdQ27oYU6T4MN4BdFraaxmyVd2r76I/D832FdenHKZJsCfWyNnGKsicJmq
	 AKuJ/8SFYFGJg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB94D380821E;
	Wed,  2 Dec 2026 03:10:16 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: phylink: fix function name in
 phylink_replay_link_end() kernel-doc
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618101549.1147029.7131999171989118396.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 03:10:15 +0000
References: <20261129160052.3424069-1-julius@bairaktaris.de>
In-Reply-To: <20261129160052.3424069-1-julius@bairaktaris.de>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: linux@armlinux.org.uk, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vladimir.oltean@nxp.com, ansuelsmth@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 29 Nov 2026 17:00:52 +0100 you wrote:
> The kernel-doc of phylink_replay_link_end() says that it must be called
> within the same rtnl_lock() critical section as a previous
> phylink_replay_link_start(). No such function exists. The helper that
> starts the replay is phylink_replay_link_begin(), and
> phylink_replay_link_end() warns when it is called without a prior
> phylink_replay_link_begin().
> 
> [...]

Here is the summary with links:
  - [net-next] net: phylink: fix function name in phylink_replay_link_end() kernel-doc
    https://git.kernel.org/netdev/net-next/c/4983929d45ec

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


