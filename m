Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651210;
	b=ZPXXAk3ZiadgkPSlRi37BCH1deusEl1pcHnl6SdAa1Jc/rNNSp/dFj5EW2Ots/F3+TeH
	 GsVH6pZNCg5JpJIEZmSTrBjmqI6G2bclkBO0n+TS3mj6t+RGP9xmZfbxXs8alpl335HvP
	 myz07JkYJ/JiAU7CxIq4FZDZkzy65z3bbTMllSgSBDDTHl7+QAzwR7mIiKi+XL5PXrKnQ
	 CtEzHx6ruxEh0Ivcexg1Y0sefS2yW1k00gN+F3vB9eBSDedEN+MD8PqOvsOIY8jUiXraB
	 IQnSpzZlehqZxIy9TMd5s4thBCVD+D4inh3HXEwVqPl2ttS8OCiMNISAgBQJlHqGgIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Hw0Da7FS91MEIoF3Fs3MkBQt+CTjPfJoqNjjDs3IW58=;
	b=gp8OqxLvCzRHxAcC1i1HOkqrPMhDp0FCxtmdODJciGB9lnrz1JTXfn2WLm0Uqw+mcSLz
	 zvTAfVCI4UxBTcBWn5qLFIJu75KTDA9SM3qK6oS47hqmdh48LdnuDolu3yKrl+Y2TRKid
	 FkErGeSzM+DhiP/60PB8RJRCz1kKZ+RxYL/VLPHmuwlJiUtonLbE7ybM/Jr4LpibQ3IGV
	 s4CMQLYjROhLceh3uiZ4mYNl7GTjcRDk/T+7uS021MtMfGmTr8/pmz0gnYe0uoyKPm+9Z
	 qAupomFKG+BZGutbFho5Ch9/TjXwkjE1OAQsOscz7/eVhYsulGla/6fkZIBZLDXJwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaeY78uo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63666606A68C
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaeY78uo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CEC1F000CE;
	Wed, 30 Dec 2026 17:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651210;
	bh=Hw0Da7FS91MEIoF3Fs3MkBQt+CTjPfJoqNjjDs3IW58=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DaeY78uo5y8/rsRN1uW1ELxowxgk1c0HGZXCrjhQCPMa1m099uWNsg4UkuygZhave
	 8czR9Fd+zMsIeHgsv9lGZDhhjT+/UMw2eZw5cFx/T1zLwdPGhRoUoSRDqC60BeiqHk
	 jIN714umgI7J4XzdrzYuJkNHEsbykM6jUC0s/uCtKntdtyQzLMcAVUrI8t7mHQC1W+
	 swiWLp/ULyOJHPlk2thbgAeCathIuY7PVwERKa7KzFAoMwjZwFW2/3jpipEHKnW2BS
	 AGWH7uXNgrpHUZgfybEvOtcMYrOS1571Ne4TSb5TIpTBzEz4h7T5bU/fSAc4BSn03E
	 0K3WAKIgry5iA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F406B380820F;
	Wed, 30 Dec 2026 17:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2] octeontx2-af: npc: Fix lock order in the MCAM read
 and
 write handlers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865120853.3595695.14742667063781127217.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:20:08 +0000
References: <20261224125305.3896364-1-sashal@kernel.org>
In-Reply-To: <20261224125305.3896364-1-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: sgoutham@marvell.com, rkannoth@marvell.com, gakula@marvell.com,
 sbhatta@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkelam@marvell.com,
 sumang@marvell.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 07:53:05 -0500 you wrote:
> rvu_detach_rsrcs() takes mcam->lock with rvu->rsrc_lock held, and so does
> attach on cn20k. The two base steer rule handlers, and through
> npc_fixup_vf_rule() the two MCAM write handlers, call nix_get_nixlf() and
> so take rsrc_lock with mcam->lock held. A VF that reads its base rule, or
> a PF that writes a rule with the default action for one of its VFs, can
> deadlock the AF while a function is detached or reset.
> 
> [...]

Here is the summary with links:
  - [net,v2] octeontx2-af: npc: Fix lock order in the MCAM read and write handlers
    https://git.kernel.org/netdev/net/c/303361bf04e4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


