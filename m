Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314613;
	b=Lo/PM760uidO5xCs3OtVIqUNRHpSXm2Fg6a7PXozRckZSULldm+J706BH33WzD9EG9e+
	 raULy9onHMAsqSCw8drxnmZ4YZmJ9SmYap/JQV4E65dcn1ANuZECxXUX6lERoL6B81u7J
	 /xKL0IE+/0aTEhnw+IbgDSx7TYpEspGlQLMOvEDyiJnpC9SafXADn3nvzpgNRnxQSdtll
	 eoiTmZIaBk9q0LYM/9NfZHF6WzIecb3nKPZ80BIRkzx3zBs1QEdzqMDhEX3zjebPmK58x
	 lnZrbw6DczBjp2B5C3TcLgJ8MrRjhFdnXuZ9VwLBQ+KTdZsrPnueGczCUofP3DvqW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=b9L8ZUan8rqkapnrALV0ayRNXwc//RjU3XpyOhtlxvs=;
	b=fe7518+6iAGO+KPwB/rM4c5l4nlxeg9LMzOse3CxIlvFfKYkAEbdohDoFsHU1bvcDgtg
	 SFEfA4tB/FLqoTxbkTK2ThE22bQoV9PTZJngiB0bj8Ik1lHzbsj1uUknw78aNpwuIIT8u
	 EvmRVHnenepCz7MO9RSmY/R7enamWtLLapybZyTUSh4oEwhFPjlWnWSKmGgJKae1pAZRA
	 LeDhKtaB9hijCdTxLguvlk1l8snSQqIfc6hAFTqaEwGmIyzCwsWrC14TagA6SFi6ivAwk
	 aelYNL7Em7+avgiMSlMrwbqvtClFPco9+CZ288hmfSSot7rjD92zeHaUFlN/xwwReNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mALp/oqz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34F7606A69B
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mALp/oqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460BE1F000E4;
	Sat, 26 Dec 2026 19:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314613;
	bh=b9L8ZUan8rqkapnrALV0ayRNXwc//RjU3XpyOhtlxvs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mALp/oqzK8yAqGDCLGQkf0n/x2WDvnK6hv26rko+kGCTvRXIxEaGkiUWh9ixmTPJQ
	 Db28wA/1MzQnulPzZWi2V2UUnfUlXxOL7k04WP1mxEeSDXLdL1Vy/YvY1e/MyJIaWd
	 EYmo3ksYBZcrZvn/rJz3srxNneC3tzEPByEL8mIEPaRIxD37f6fwPUTNbo4D/WvHFO
	 hhLyN6Cjo1QXdR8Y9kwrO8WrDTOS2gcm+hdwfH0sbaLK5oeaHLMvjcKcvkeOh0xmGh
	 aZ963vcWxrxFBwrWl3K1Pay27LrObO1t/AiJXJQKVHsMNAiZGZ6k1HHWbpXg8LpcDT
	 v5Hci1ahcdWiA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D10339253DF;
	Sat, 26 Dec 2026 19:50:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/sched: act_nat: release goto_ch chain
 reference on
 kzalloc
 failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831461180.1012555.11492795878753917532.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:50:11 +0000
References: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>
In-Reply-To: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>
To: Inanna Malick <inanna@recursion.wtf>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, pctammela@mojatatu.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 13:35:57 -0800 you wrote:
> In tcf_nat_init(), tcf_action_check_ctrlact() looks up or creates the
> target chain and acquires a goto_ch reference via tcf_chain_get_by_act()
> when parm->action specifies TC_ACT_GOTO_CHAIN.
> 
> If the subsequent kzalloc_obj(*nparm) allocation fails, tcf_nat_init()
> jumps directly to release_idr: and returns -ENOMEM without calling
> tcf_action_set_ctrlact() or dropping goto_ch, leaking the goto_ch chain
> reference (and keeping the chain pinned on block->chain_list).
> 
> [...]

Here is the summary with links:
  - [net,v2] net/sched: act_nat: release goto_ch chain reference on kzalloc failure
    https://git.kernel.org/netdev/net/c/409ba6ae4f65

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


