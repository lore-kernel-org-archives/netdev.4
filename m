Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179411;
	b=dSoQRiCrFUxGtSAS/pRhF6934f9q9V+BI1+WUw8V5P1XPWe5IJkuIJT9Ty0Sxtcwvcfp
	 BIGH/zBzkdlBLWWYAc5QT06vDcuOqm0LCJfJRGONatCEIrTRcNlR1+N3zpOxeNSHXKkbS
	 Gl8seqO8oaNQmUVJqEGYZl797f/yaFxAUeGT7yvLgMzRJVJkCATHIcNHeW+DUTUJtmiuF
	 NNFFbGTVhmQmLl4FTTkfkWbGJS6AGRzaaeEAx9t5mYIX9yCD1TCOPKNeRpHBVTd1VBhuS
	 uyWlLJLwjS4fAQ363a9qGkJBQQF7Al90n0MDP9F45OU19a0andzj+pfLFCQRBs1+Qkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2xd/+fm51wFnZJU4ufslfhhkpVbuNLAAGh68tVoljyY=;
	b=HC/J1c2sLetQxpHMloPm/JLLR89aBMQv0G4v+PqgwGnQmH/fXvlznNPc7wYmsp0csqIU
	 VahAgV7vnkOE/72GtbhJvBd3p+XAGXaIYKN62T1qhuI9SEIhMH4kKkpXy43NI6py3VgZT
	 H1REbVKIriyNZf72/bzmzBvCE6Bsu25KGN2ZHEmuzdE46YDnUEL1FXCDoCQ6mWN5eE9JU
	 vnW3cmHHEQut9lq+DkniTjPpUq4uMSzlh9hQ2ZZtCOm2vnH28Eh9g9rIoxap+QHuo0sI+
	 WzWHiua1LhoSj6msV4NGShzdpfguuYxeOoinX3wWCefs2+MhHA7RnPSIn3uAavw+sdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjpifC7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1EC606A330
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 16:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjpifC7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A181F01562;
	Sun, 13 Dec 2026 16:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179411;
	bh=2xd/+fm51wFnZJU4ufslfhhkpVbuNLAAGh68tVoljyY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mjpifC7D1yTPLNyaUIwTXYKGIbxx7UainNyz/+nERRzD59VD0exkQ4szVP79/dgMa
	 PGN1C8QMmw6uBoW1vIn8AdQFsFgzrc2GFDQDVtaA3YYGrZh210T1x+8QxVREFIi92c
	 xMiGTy4pZI+2Q4ajx0G58maFGZIaIq3jX7kHywUZla/8bYAEWUo9d7n0S7A8+ApjVr
	 w9Pt3lZbzeXJ4ZG9jxvVYArKk7CaQGE5rAL4irC2GVSTRlX66H9Brmcq+nvvC1+5PR
	 0qc6gSN7cT2iLHBS2zCWNLAPnp/Jp0WkmwVGmyer8bedPar84QZQEZdHYcIbAlXjqZ
	 VmXGPdM1972DQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96E793808236;
	Sun, 13 Dec 2026 16:30:11 +0000 (UTC)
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
Subject: Re: [PATCH net] net/ncsi: lock the channel queue while selecting a TX
 channel
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179717941015.1885899.14926598184113302420.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 16:30:10 +0000
References: <179664975203.59020.15320931917946647738@jaeyeong.cc>
In-Reply-To: <179664975203.59020.15320931917946647738@jaeyeong.cc>
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: sam@mendozajonas.com, fercerpav@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 07 Dec 2026 13:22:34 +0000 you wrote:
> ncsi_channel_is_tx() walks channel_queue without ndp->lock or an RCU
> read-side critical section.  Writers remove entries with list_del_init()
> under ndp->lock.  If a writer removes the entry currently being visited,
> its next pointer becomes self-referential and the configuration worker
> can loop forever, stopping NC-SI configuration.
> 
> Protect both channel_queue walks with ndp->lock and use the regular list
> iteration helpers while the lock is held.
> 
> [...]

Here is the summary with links:
  - [net] net/ncsi: lock the channel queue while selecting a TX channel
    https://git.kernel.org/netdev/net-next/c/3b6d37f73f89

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


